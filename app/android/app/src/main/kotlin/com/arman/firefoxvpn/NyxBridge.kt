package com.arman.firefoxvpn

import android.Manifest
import android.app.Activity
import android.app.NotificationManager
import android.app.StatusBarManager
import android.appwidget.AppWidgetManager
import android.content.ActivityNotFoundException
import android.content.ComponentName
import android.content.Intent
import android.content.pm.PackageManager
import android.graphics.drawable.Icon
import android.net.Uri
import android.net.VpnService
import android.os.Build
import android.os.PowerManager
import android.provider.Settings
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.common.MethodChannel.Result

/**
 * NyxonFX's own native calls, on channel "nyx/android", kept apart from the
 * upstream "app/android" channel so upstream changes merge cleanly:
 *
 * - the launcher icon that follows the theme (one <activity-alias> per
 *   preset in AndroidManifest.xml; exactly one is enabled at a time),
 * - the first-run permissions (VPN, notifications, battery optimization),
 * - the Samsung Edge panel guide (there is no public API to add an app to
 *   the Edge panel; this only opens Samsung's own settings),
 * - support links (Telegram, Gmail) and a few system settings pages.
 */
class NyxBridge(private val activity: Activity, messenger: BinaryMessenger) {
    private val channel = MethodChannel(messenger, CHANNEL)
    private var pendingVpn: Result? = null

    init {
        channel.setMethodCallHandler { call, result ->
            try {
                when (call.method) {
                    "setIcon" -> result.success(setIcon(call.argument<String>("alias") ?: DEFAULT_ALIAS))
                    "currentIcon" -> result.success(currentIcon())
                    "isSamsung" -> result.success(Build.MANUFACTURER.equals("samsung", ignoreCase = true))
                    "openEdgePanelSettings" -> result.success(openEdgePanelSettings())
                    "permissions" -> result.success(permissions())
                    "requestVpn" -> requestVpn(result)
                    "requestNotifications" -> {
                        requestNotifications()
                        result.success(null)
                    }
                    "requestIgnoreBattery" -> result.success(requestIgnoreBattery())
                    "openVpnSettings" -> result.success(start(Intent(Settings.ACTION_VPN_SETTINGS)))
                    "openNotificationSettings" -> result.success(openNotificationSettings())
                    "requestAddTile" -> result.success(requestAddTile())
                    "requestPinWidget" -> result.success(requestPinWidget())
                    "shareText" -> result.success(shareText(call.argument<String>("text") ?: ""))
                    "openTelegram" -> result.success(openTelegram(call.argument<String>("domain") ?: "nyxonfx"))
                    "openEmail" -> result.success(
                        openEmail(
                            call.argument<String>("to") ?: "",
                            call.argument<String>("subject") ?: "",
                        ),
                    )
                    "clearCache" -> result.success(clearCache())
                    else -> result.notImplemented()
                }
            } catch (e: Exception) {
                result.error("nyx_failed", e.message, null)
            }
        }
    }

    // ---------------------------------------------------------------- icon

    /**
     * Enables the alias [alias] (".IconCyan" etc., by its short name) and
     * disables every other one. The new one is enabled before the others go,
     * so there is never a moment without a launcher entry. DONT_KILL_APP
     * keeps the running app (and the VPN service) alive.
     */
    private fun setIcon(alias: String): String {
        val wanted = if (alias in ALIASES) alias else DEFAULT_ALIAS
        val pm = activity.packageManager
        pm.setComponentEnabledSetting(
            component(wanted),
            PackageManager.COMPONENT_ENABLED_STATE_ENABLED,
            PackageManager.DONT_KILL_APP,
        )
        for (other in ALIASES) {
            if (other == wanted) continue
            pm.setComponentEnabledSetting(
                component(other),
                PackageManager.COMPONENT_ENABLED_STATE_DISABLED,
                PackageManager.DONT_KILL_APP,
            )
        }
        return wanted
    }

    /** The alias enabled now: its own setting, else the manifest's default. */
    private fun currentIcon(): String {
        val pm = activity.packageManager
        for (alias in ALIASES) {
            val state = pm.getComponentEnabledSetting(component(alias))
            if (state == PackageManager.COMPONENT_ENABLED_STATE_ENABLED) return alias
        }
        // Nothing set yet: the manifest enables the default alone.
        return DEFAULT_ALIAS
    }

    /**
     * An alias of MainActivity. The class name is in the Kotlin namespace
     * (com.arman.firefoxvpn), the package is the application id: the two
     * differ since the application id is NyxonFX's own.
     */
    private fun component(alias: String) =
        ComponentName(activity.packageName, "${MainActivity::class.java.name.substringBeforeLast('.')}.$alias")

    // ---------------------------------------------------------- edge panel

    /**
     * Opens Samsung's Edge panel settings, where the user adds NyxonFX to
     * the Apps panel themselves. Tries Samsung's own screens first, then the
     * Display settings (Edge panels is listed there), then Settings.
     * Answers which one opened: "edge", "display", "settings", or "none".
     */
    private fun openEdgePanelSettings(): String {
        for (cls in EDGE_ACTIVITIES) {
            val intent = Intent().setClassName(EDGE_PACKAGE, cls)
            if (start(intent)) return "edge"
        }
        activity.packageManager.getLaunchIntentForPackage(EDGE_PACKAGE)?.let {
            if (start(it)) return "edge"
        }
        if (start(Intent(Settings.ACTION_DISPLAY_SETTINGS))) return "display"
        if (start(Intent(Settings.ACTION_SETTINGS))) return "settings"
        return "none"
    }

    // --------------------------------------------------------- permissions

    private fun permissions(): Map<String, Boolean> {
        val power = activity.getSystemService(PowerManager::class.java)
        val notifications = activity.getSystemService(NotificationManager::class.java)
        return mapOf(
            "vpn" to (VpnService.prepare(activity) == null),
            "notifications" to (notifications?.areNotificationsEnabled() ?: true),
            "battery" to (power?.isIgnoringBatteryOptimizations(activity.packageName) ?: true),
        )
    }

    /** Asks Android for the VPN permission; answers whether it is granted. */
    private fun requestVpn(result: Result) {
        val consent = VpnService.prepare(activity)
        if (consent == null) {
            result.success(true)
            return
        }
        pendingVpn?.success(false)
        pendingVpn = result
        try {
            activity.startActivityForResult(consent, VPN_REQUEST)
        } catch (e: ActivityNotFoundException) {
            pendingVpn = null
            result.success(false)
        }
    }

    /** MainActivity hands over the answer to [requestVpn]. */
    fun onVpnResult(resultCode: Int) {
        val result = pendingVpn ?: return
        pendingVpn = null
        result.success(resultCode == Activity.RESULT_OK)
    }

    private fun requestNotifications() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU &&
            activity.checkSelfPermission(Manifest.permission.POST_NOTIFICATIONS) != PackageManager.PERMISSION_GRANTED
        ) {
            activity.requestPermissions(arrayOf(Manifest.permission.POST_NOTIFICATIONS), NOTIFICATIONS_REQUEST)
        } else {
            openNotificationSettings()
        }
    }

    private fun openNotificationSettings(): Boolean =
        start(
            Intent(Settings.ACTION_APP_NOTIFICATION_SETTINGS)
                .putExtra(Settings.EXTRA_APP_PACKAGE, activity.packageName),
        ) || start(appDetails())

    /** The system's "allow running in the background" prompt. */
    private fun requestIgnoreBattery(): Boolean {
        @Suppress("BatteryLife") // A VPN must keep running in the background.
        val ask = Intent(Settings.ACTION_REQUEST_IGNORE_BATTERY_OPTIMIZATIONS)
            .setData(Uri.parse("package:${activity.packageName}"))
        return start(ask) ||
            start(Intent(Settings.ACTION_IGNORE_BATTERY_OPTIMIZATION_SETTINGS)) ||
            start(appDetails())
    }

    private fun appDetails() =
        Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS)
            .setData(Uri.parse("package:${activity.packageName}"))

    /** Android 13+: the system dialog that adds the Quick Settings tile. */
    private fun requestAddTile(): Boolean {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.TIRAMISU) return false
        val bar = activity.getSystemService(StatusBarManager::class.java) ?: return false
        bar.requestAddTileService(
            ComponentName(activity, QuickTile::class.java),
            activity.getString(R.string.app_name),
            Icon.createWithResource(activity, R.drawable.ic_stat_logo),
            activity.mainExecutor,
        ) { }
        return true
    }

    /**
     * Android 8+: asks the launcher to add the home-screen widget
     * (ConnectWidget). False when the launcher cannot pin widgets; the user
     * then adds it from the launcher's widget list.
     */
    private fun requestPinWidget(): Boolean {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) return false
        val manager = activity.getSystemService(AppWidgetManager::class.java) ?: return false
        if (!manager.isRequestPinAppWidgetSupported) return false
        return manager.requestPinAppWidget(ComponentName(activity, ConnectWidget::class.java), null, null)
    }

    /** Android's share sheet with [text] (a public config's link). */
    private fun shareText(text: String): Boolean {
        if (text.isEmpty()) return false
        val send = Intent(Intent.ACTION_SEND)
            .setType("text/plain")
            .putExtra(Intent.EXTRA_TEXT, text)
        return start(Intent.createChooser(send, null))
    }

    // ------------------------------------------------------------- support

    /** Telegram's app on @[domain]; else t.me in the browser. */
    private fun openTelegram(domain: String): Boolean {
        val app = Intent(Intent.ACTION_VIEW, Uri.parse("tg://resolve?domain=$domain"))
        return start(app) || start(Intent(Intent.ACTION_VIEW, Uri.parse("https://t.me/$domain")))
    }

    /** Gmail's compose screen; else any mail app. */
    private fun openEmail(to: String, subject: String): Boolean {
        val uri = Uri.parse("mailto:$to?subject=${Uri.encode(subject)}")
        val gmail = Intent(Intent.ACTION_SENDTO, uri)
            .setPackage(GMAIL)
            .putExtra(Intent.EXTRA_EMAIL, arrayOf(to))
            .putExtra(Intent.EXTRA_SUBJECT, subject)
        if (start(gmail)) return true
        val any = Intent(Intent.ACTION_SENDTO, uri)
            .putExtra(Intent.EXTRA_EMAIL, arrayOf(to))
            .putExtra(Intent.EXTRA_SUBJECT, subject)
        return start(any)
    }

    // --------------------------------------------------------------- cache

    /** Deletes the app's cache folder; answers the bytes freed. */
    private fun clearCache(): Long {
        val dir = activity.cacheDir ?: return 0
        val size = dir.walkBottomUp().filter { it.isFile }.sumOf { it.length() }
        dir.listFiles()?.forEach { it.deleteRecursively() }
        return size
    }

    private fun start(intent: Intent): Boolean =
        try {
            activity.startActivity(intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK))
            true
        } catch (e: ActivityNotFoundException) {
            false
        } catch (e: SecurityException) {
            false
        }

    companion object {
        const val CHANNEL = "nyx/android"
        const val VPN_REQUEST = 21
        private const val NOTIFICATIONS_REQUEST = 22
        private const val GMAIL = "com.google.android.gm"
        private const val EDGE_PACKAGE = "com.samsung.android.app.cocktailbarservice"
        private val EDGE_ACTIVITIES = listOf(
            "$EDGE_PACKAGE.cocktailsettings.EdgePanels",
            "$EDGE_PACKAGE.cocktailsettings.EdgeScreenSettingsMain",
            "$EDGE_PACKAGE.settings.EdgePanels",
        )

        /**
         * The launcher aliases in AndroidManifest.xml. The picker's (the NX
         * shield, the four NX artworks, and teal, gold and violet for Auto)
         * and the retired ones, still disabled here when another is chosen.
         */
        val ALIASES = listOf(
            "IconNX", "IconHex", "IconNeon", "IconHalo", "IconSilver",
            "IconTeal", "IconGold", "IconViolet",
            "IconCyan", "IconGreen", "IconMagenta", "IconIce", "IconObsidian",
        )
        const val DEFAULT_ALIAS = "IconNX"
    }
}
