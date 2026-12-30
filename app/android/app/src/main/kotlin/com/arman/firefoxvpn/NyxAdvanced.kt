package com.arman.firefoxvpn

import android.Manifest
import android.app.Activity
import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.content.Context
import android.content.Intent
import android.content.pm.ApplicationInfo
import android.content.pm.PackageManager
import android.net.ConnectivityManager
import android.net.NetworkCapabilities
import android.net.wifi.WifiManager
import android.os.Build
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodChannel
import org.json.JSONObject

/**
 * NyxonFX Advanced features (app/lib/nyx/advanced/), on channel
 * "nyx/advanced", kept apart from the other channels so a disabled module
 * costs nothing:
 *
 * - network: the phone's own network under any VPN (Wi-Fi with its name,
 *   mobile data, Ethernet) for Network Lock. The Wi-Fi name needs the
 *   location permission (Android's rule since 8.1), asked only when the
 *   user turns Network Lock's Wi-Fi list on; nothing is sent anywhere.
 * - notify: Network Lock's "untrusted network" warning.
 * - appCategories: Android's own app category (game, video, audio, ...)
 *   for Smart Split Tunneling's presets.
 * - setSplitPublic: the per-app list (CoreService's) also applies to the
 *   public configs' VPN (PublicVpnService), off by default.
 */
class NyxAdvanced(private val activity: Activity, messenger: BinaryMessenger) {
    private val channel = MethodChannel(messenger, CHANNEL)

    init {
        channel.setMethodCallHandler { call, result ->
            try {
                when (call.method) {
                    "network" -> result.success(network(activity).toString())
                    "hasLocation" -> result.success(hasLocation(activity))
                    "requestLocation" -> result.success(requestLocation())
                    "notify" -> result.success(
                        notify(call.argument<String>("title") ?: "", call.argument<String>("body") ?: ""),
                    )
                    "appCategories" -> result.success(appCategories(activity))
                    "splitPublic" -> result.success(splitPublic(activity))
                    "setSplitPublic" -> {
                        prefs(activity).edit().putBoolean(SPLIT_PUBLIC, call.argument<Boolean>("on") == true).apply()
                        result.success(true)
                    }
                    else -> result.notImplemented()
                }
            } catch (e: Exception) {
                result.error("nyx_failed", e.message, null)
            }
        }
    }

    private fun requestLocation(): Boolean {
        if (hasLocation(activity)) return true
        activity.requestPermissions(
            arrayOf(Manifest.permission.ACCESS_FINE_LOCATION, Manifest.permission.ACCESS_COARSE_LOCATION),
            LOCATION_REQUEST,
        )
        return false
    }

    private fun notify(title: String, body: String): Boolean {
        val manager = activity.getSystemService(NotificationManager::class.java) ?: return false
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU &&
            activity.checkSelfPermission(Manifest.permission.POST_NOTIFICATIONS) != PackageManager.PERMISSION_GRANTED
        ) {
            return false
        }
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            manager.createNotificationChannel(
                NotificationChannel(NOTIFY_CHANNEL, "Network Lock", NotificationManager.IMPORTANCE_DEFAULT),
            )
        }
        val open = PendingIntent.getActivity(
            activity, 30, Intent(activity, MainActivity::class.java).addFlags(Intent.FLAG_ACTIVITY_SINGLE_TOP),
            PendingIntent.FLAG_IMMUTABLE,
        )
        val builder = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            Notification.Builder(activity, NOTIFY_CHANNEL)
        } else {
            @Suppress("DEPRECATION")
            Notification.Builder(activity)
        }
        manager.notify(
            NOTIFY_ID,
            builder.setSmallIcon(R.drawable.ic_stat_logo)
                .setContentTitle(title)
                .setContentText(body)
                .setStyle(Notification.BigTextStyle().bigText(body))
                .setContentIntent(open)
                .setAutoCancel(true)
                .build(),
        )
        return true
    }

    companion object {
        const val CHANNEL = "nyx/advanced"
        const val LOCATION_REQUEST = 7311
        private const val NOTIFY_CHANNEL = "nyx_network_lock"
        private const val NOTIFY_ID = 7312
        private const val PREFS = "nyx_advanced"
        private const val SPLIT_PUBLIC = "split_public"

        private fun prefs(context: Context) = context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)

        fun hasLocation(context: Context) =
            context.checkSelfPermission(Manifest.permission.ACCESS_FINE_LOCATION) == PackageManager.PERMISSION_GRANTED

        /** The per-app list applies to the public configs' VPN too. */
        fun splitPublic(context: Context) = prefs(context).getBoolean(SPLIT_PUBLIC, false)

        /**
         * With [splitPublic] on and the per-app list in "only these apps"
         * mode: the installed apps that use the public VPN (this one never).
         * Empty otherwise: every app does, as before.
         */
        fun publicAllowedApps(context: Context): List<String> {
            if (!splitPublic(context) || !CoreService.routingEnabled(context)) return emptyList()
            if (CoreService.appMode(context) != CoreService.MODE_INCLUDE) return emptyList()
            return installed(context, CoreService.appSet(context, CoreService.ONLY) - context.packageName)
        }

        /** With [splitPublic] on: the apps the per-app list leaves out. */
        fun publicBypassApps(context: Context): List<String> {
            if (!splitPublic(context) || !CoreService.routingEnabled(context)) return emptyList()
            if (CoreService.appMode(context) == CoreService.MODE_INCLUDE) return emptyList()
            return installed(context, CoreService.appSet(context, CoreService.BYPASS) - context.packageName)
        }

        private fun installed(context: Context, packages: Set<String>): List<String> =
            packages.filter {
                runCatching { context.packageManager.getApplicationInfo(it, 0) }.isSuccess
            }

        /** The phone's network under any VPN: {"type", "ssid", "ssid_known", "vpn"}. */
        fun network(context: Context): JSONObject {
            val cm = context.getSystemService(ConnectivityManager::class.java)
            var type = "none"
            var vpn = false
            if (cm != null) {
                @Suppress("DEPRECATION")
                for (n in cm.allNetworks) {
                    val caps = cm.getNetworkCapabilities(n) ?: continue
                    if (caps.hasTransport(NetworkCapabilities.TRANSPORT_VPN)) {
                        vpn = true
                        continue
                    }
                    if (!caps.hasCapability(NetworkCapabilities.NET_CAPABILITY_INTERNET)) continue
                    val t = when {
                        caps.hasTransport(NetworkCapabilities.TRANSPORT_WIFI) -> "wifi"
                        caps.hasTransport(NetworkCapabilities.TRANSPORT_ETHERNET) -> "ethernet"
                        caps.hasTransport(NetworkCapabilities.TRANSPORT_CELLULAR) -> "cellular"
                        else -> "other"
                    }
                    // Wi-Fi wins over mobile data: the phone uses it when both are up.
                    if (type == "none" || t == "wifi" || (t == "ethernet" && type != "wifi")) type = t
                }
            }
            var ssid = ""
            if (type == "wifi" && hasLocation(context)) {
                runCatching {
                    val wifi = context.applicationContext.getSystemService(WifiManager::class.java)
                    @Suppress("DEPRECATION")
                    val raw = wifi?.connectionInfo?.ssid ?: ""
                    if (raw != WifiManager.UNKNOWN_SSID && raw != "<unknown ssid>") {
                        ssid = raw.removeSurrounding("\"")
                    }
                }
            }
            return JSONObject()
                .put("type", type)
                .put("ssid", ssid)
                .put("ssid_known", ssid.isNotEmpty())
                .put("vpn", vpn)
        }

        /** Package → Android's category: game, audio, video, image, social, news, maps, productivity. */
        fun appCategories(context: Context): Map<String, String> {
            val out = HashMap<String, String>()
            if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) return out
            @Suppress("DEPRECATION")
            for (info in context.packageManager.getInstalledApplications(0)) {
                val c = when (info.category) {
                    ApplicationInfo.CATEGORY_GAME -> "game"
                    ApplicationInfo.CATEGORY_AUDIO -> "audio"
                    ApplicationInfo.CATEGORY_VIDEO -> "video"
                    ApplicationInfo.CATEGORY_IMAGE -> "image"
                    ApplicationInfo.CATEGORY_SOCIAL -> "social"
                    ApplicationInfo.CATEGORY_NEWS -> "news"
                    ApplicationInfo.CATEGORY_MAPS -> "maps"
                    ApplicationInfo.CATEGORY_PRODUCTIVITY -> "productivity"
                    else -> null
                } ?: continue
                out[info.packageName] = c
            }
            return out
        }
    }
}
