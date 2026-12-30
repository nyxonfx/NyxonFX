package com.arman.firefoxvpn

import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.content.Context
import android.content.Intent
import android.content.pm.ServiceInfo
import android.net.ConnectivityManager
import android.net.Network
import android.net.NetworkCapabilities
import android.net.NetworkRequest
import android.net.VpnService
import android.os.Build
import android.os.Handler
import android.os.Looper
import android.util.Log
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodChannel
import org.json.JSONObject
import java.util.Locale
import java.util.concurrent.Executors

/**
 * NyxonFX: the VPN for public configs (VLESS, VMess, Trojan, Shadowsocks,
 * Hysteria2, TUIC). The Go core runs sing-box (core/internal/publicbox) with
 * a local SOCKS5 inbound on 127.0.0.1 and the chosen config as its outbound;
 * this service runs hev-socks5-tunnel (Tun2Socks) on the VPN's device,
 * pointed at that inbound. Switching configs restarts sing-box only, on the
 * same port, so the VPN and the tunnel stay up. This app is left out of the
 * VPN, so sing-box's own connections go straight out.
 *
 * Separate from CoreService (the Firefox 50GB VPN): only one of the two runs;
 * starting either stops the other.
 */
class PublicVpnService : VpnService() {
    private val main = Handler(Looper.getMainLooper())
    private var tunnelUp = false
    private var shownText: String? = null
    private var networkCallback: ConnectivityManager.NetworkCallback? = null

    @Volatile
    private var destroyed = false

    /** Keeps the notification on the running config, and ends a dead tunnel. */
    private val watch = object : Runnable {
        override fun run() {
            if (destroyed || !on) return
            if (tunnelUp && Tun2Socks.runs(OWNER) && Tun2Socks.ended()) {
                Log.e(TAG, "the tunnel ended; turning the public VPN off")
                stop(this@PublicVpnService)
                return
            }
            // The Firefox VPN, ending, stopped the shared library after this
            // one took it over: set the tunnel up again.
            if (tunnelUp && !Tun2Socks.runs(OWNER) && !CoreService.on && !startTunnel()) {
                stop(this@PublicVpnService)
                return
            }
            val text = statusText()
            if (text != shownText) {
                shownText = text
                getSystemService(NotificationManager::class.java).notify(NOTIFICATION_ID, notification(text))
            }
            main.postDelayed(this, POLL_MS)
        }
    }

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        if (intent?.action == ACTION_STOP) {
            shutDown()
            return START_NOT_STICKY
        }
        // Restarted by the system with no intent: nothing to resume.
        if (intent == null || intent.action != ACTION_START) {
            if (!on) stopSelf()
            return START_NOT_STICKY
        }
        startInForeground()
        on = true
        lastError = null
        starting = true
        ConnectWidget.updateAll(this)
        val uri = intent.getStringExtra(EXTRA_URI) ?: ""
        val outbound = intent.getStringExtra(EXTRA_OUTBOUND) ?: ""
        val auto = intent.getBooleanExtra(EXTRA_AUTO, false)
        val country = intent.getStringExtra(EXTRA_COUNTRY) ?: ""
        worker.execute {
            val error = try {
                init(this)
                if (auto) mobile.Mobile.publicStartAuto(country) else mobile.Mobile.publicStart(uri, outbound)
                null
            } catch (e: Exception) {
                e.message ?: e.javaClass.simpleName
            }
            main.post {
                starting = false
                ConnectWidget.updateAll(this)
                if (destroyed) return@post
                if (error != null) {
                    Log.w(TAG, "the public config did not start: $error")
                    lastError = error
                    // A switch that failed leaves the tunnel with nothing
                    // behind it: the VPN goes too, rather than hold traffic.
                    shutDown()
                    return@post
                }
                if (!tunnelUp && !startTunnel()) {
                    shutDown()
                    return@post
                }
                main.removeCallbacks(watch)
                main.post(watch)
                watchNetwork()
            }
        }
        return START_STICKY
    }

    /** Sets up the VPN device and runs the tunnel to the local inbound on it. */
    private fun startTunnel(): Boolean {
        if (prepare(this) != null) {
            lastError = "vpn_denied"
            return false
        }
        return try {
            val config = mobile.Mobile.publicTunConfig(MTU)
            val builder = Builder()
                .setSession(getString(R.string.app_name))
                .setMtu(MTU)
                .addAddress("172.19.0.1", 30)
                .addRoute("0.0.0.0", 0)
                // hev-socks5-tunnel answers DNS sent here with addresses that
                // stand for names, and hands the names to sing-box.
                .addDnsServer("172.19.0.2")
                .addAddress("fdfe:dcba:9876::1", 126)
                .addRoute("::", 0)
            // NyxonFX Smart Split Tunneling (NyxAdvanced.kt, off by default):
            // the per-app list's "only these apps" applies here too. Android
            // takes either an allow list or a deny list, never both.
            var allowed = 0
            for (pkg in NyxAdvanced.publicAllowedApps(this)) {
                if (runCatching { builder.addAllowedApplication(pkg) }.isSuccess) allowed++
            }
            if (allowed == 0) {
                builder.addDisallowedApplication(packageName)
                // NyxonFX Data Saver: Iranian apps go around the VPN (off by default).
                for (pkg in NyxSaver.excludedApps(this) + NyxAdvanced.publicBypassApps(this)) {
                    if (pkg != packageName) runCatching { builder.addDisallowedApplication(pkg) }
                }
            }
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) builder.setMetered(false)
            val tun = builder.establish() ?: return false
            if (!Tun2Socks.start(config, tun, OWNER)) {
                lastError = "the tunnel did not start"
                return false
            }
            tunnelUp = true
            true
        } catch (e: Throwable) { // An Error too: the native library may not load.
            Log.e(TAG, "the public VPN did not start", e)
            lastError = e.message ?: e.toString()
            false
        }
    }

    /** Follows the phone's network (not a VPN) as the underlying one, and its DNS. */
    private fun watchNetwork() {
        if (networkCallback != null) return
        val callback = object : ConnectivityManager.NetworkCallback() {
            override fun onAvailable(network: Network) {
                val connectivity = getSystemService(ConnectivityManager::class.java)
                if (connectivity.getNetworkCapabilities(network)?.hasTransport(NetworkCapabilities.TRANSPORT_VPN) == true) return
                setUnderlyingNetworks(arrayOf(network))
                val dns = connectivity.getLinkProperties(network)?.dnsServers
                    ?.mapNotNull { it.hostAddress }?.joinToString(",") ?: ""
                worker.execute { runCatching { mobile.Mobile.publicInit(dataDir(this@PublicVpnService), dns) } }
            }

            override fun onLost(network: Network) {
                setUnderlyingNetworks(null)
            }
        }
        try {
            val connectivity = getSystemService(ConnectivityManager::class.java)
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
                val request = NetworkRequest.Builder()
                    .addCapability(NetworkCapabilities.NET_CAPABILITY_INTERNET)
                    .addCapability(NetworkCapabilities.NET_CAPABILITY_NOT_VPN)
                    .build()
                connectivity.registerBestMatchingNetworkCallback(request, callback, main)
            } else {
                connectivity.registerDefaultNetworkCallback(callback)
            }
            networkCallback = callback
        } catch (e: Exception) {
            Log.w(TAG, "watching the network failed", e)
        }
    }

    private fun stopWatchingNetwork() {
        val callback = networkCallback ?: return
        networkCallback = null
        runCatching { getSystemService(ConnectivityManager::class.java).unregisterNetworkCallback(callback) }
    }

    /** Ends the tunnel, sing-box and this service. */
    private fun shutDown() {
        main.removeCallbacks(watch)
        stopWatchingNetwork()
        Tun2Socks.stopIf(OWNER)
        tunnelUp = false
        on = false
        worker.execute { runCatching { mobile.Mobile.publicStop() } }
        stopForeground(STOP_FOREGROUND_REMOVE)
        stopSelf()
    }

    override fun onRevoke() {
        shutDown()
    }

    override fun onDestroy() {
        destroyed = true
        main.removeCallbacks(watch)
        getSystemService(NotificationManager::class.java).cancel(NOTIFICATION_ID)
        stopWatchingNetwork()
        if (tunnelUp) {
            Tun2Socks.stopIf(OWNER)
            tunnelUp = false
            worker.execute { runCatching { mobile.Mobile.publicStop() } }
        }
        on = false
        ConnectWidget.updateAll(this)
        super.onDestroy()
    }

    /** The notification's line: flag, country, config, delay. */
    private fun statusText(): String {
        val s = runCatching { JSONObject(mobile.Mobile.publicStatus()) }.getOrNull()
            ?: return getString(R.string.notification_connecting)
        if (!s.optBoolean("running")) return getString(R.string.notification_connecting)
        val code = s.optString("country")
        val place = if (code.length == 2) {
            "${CoreService.flag(code)}  ${Locale.Builder().setRegion(code).build().displayCountry}"
        } else {
            ""
        }
        val delay = s.optInt("delay_ms", -1)
        return listOf(place, s.optString("name"), if (delay > 0) "$delay ms" else "")
            .filter { it.isNotBlank() }
            .joinToString("  ·  ")
    }

    private fun startInForeground() {
        val manager = getSystemService(NotificationManager::class.java)
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            manager.createNotificationChannel(
                NotificationChannel(CHANNEL, getString(R.string.notification_channel), NotificationManager.IMPORTANCE_LOW)
                    .apply { setShowBadge(false) },
            )
        }
        val text = getString(R.string.notification_connecting)
        shownText = text
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.UPSIDE_DOWN_CAKE) {
            startForeground(NOTIFICATION_ID, notification(text), ServiceInfo.FOREGROUND_SERVICE_TYPE_SPECIAL_USE)
        } else {
            startForeground(NOTIFICATION_ID, notification(text))
        }
    }

    private fun notification(text: String): Notification {
        val open = PendingIntent.getActivity(
            this, 10, Intent(this, MainActivity::class.java).addFlags(Intent.FLAG_ACTIVITY_SINGLE_TOP),
            PendingIntent.FLAG_IMMUTABLE,
        )
        val stop = PendingIntent.getService(
            this, 11, Intent(this, PublicVpnService::class.java).setAction(ACTION_STOP),
            PendingIntent.FLAG_IMMUTABLE,
        )
        val builder = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            Notification.Builder(this, CHANNEL)
        } else {
            @Suppress("DEPRECATION")
            Notification.Builder(this)
        }
        return builder
            .setSmallIcon(R.drawable.ic_stat_logo)
            .setContentTitle(getString(R.string.app_name))
            .setContentText(text)
            .setContentIntent(open)
            .setOngoing(true)
            .setOnlyAlertOnce(true)
            .addAction(Notification.Action.Builder(null, getString(R.string.notification_stop), stop).build())
            .build()
    }

    companion object {
        private const val TAG = "NyxPublicVpn"
        private const val OWNER = "public"
        private const val ACTION_START = "com.arman.firefoxvpn.PUBLIC_START"
        private const val ACTION_STOP = "com.arman.firefoxvpn.PUBLIC_STOP"
        private const val EXTRA_URI = "uri"
        private const val EXTRA_OUTBOUND = "outbound"
        private const val EXTRA_AUTO = "auto"
        private const val EXTRA_COUNTRY = "country"
        private const val CHANNEL = "public"
        private const val NOTIFICATION_ID = 2
        private const val MTU = 1500
        private const val POLL_MS = 3000L

        /** One thread for the core's calls, which may block on the network. */
        private val worker = Executors.newSingleThreadExecutor()

        /** The channel's calls run beside the start/stop thread. */
        private val testers = Executors.newCachedThreadPool()

        @Volatile
        var on = false
            private set

        @Volatile
        var starting = false
            private set

        @Volatile
        var lastError: String? = null
            private set

        fun dataDir(context: Context): String = CoreService.dataDir(context).absolutePath

        /** The phone's DNS servers (not a VPN's), comma separated. */
        private fun phoneDns(context: Context): String {
            val connectivity = context.getSystemService(ConnectivityManager::class.java) ?: return ""
            return runCatching {
                connectivity.activeNetwork?.let { connectivity.getLinkProperties(it) }?.dnsServers
                    ?.mapNotNull { it.hostAddress }?.joinToString(",") ?: ""
            }.getOrDefault("")
        }

        fun init(context: Context) {
            mobile.Mobile.publicInit(dataDir(context), phoneDns(context))
        }

        /** Runs [uri] (or the pool's best when [auto]); the Firefox VPN goes first. */
        fun start(context: Context, uri: String, outbound: String, auto: Boolean, country: String) {
            if (CoreService.on) CoreService.turnOff(context)
            val intent = Intent(context, PublicVpnService::class.java)
                .setAction(ACTION_START)
                .putExtra(EXTRA_URI, uri)
                .putExtra(EXTRA_OUTBOUND, outbound)
                .putExtra(EXTRA_AUTO, auto)
                .putExtra(EXTRA_COUNTRY, country)
            starting = true
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                context.startForegroundService(intent)
            } else {
                context.startService(intent)
            }
        }

        fun stop(context: Context) {
            if (!on && !starting) return
            context.startService(Intent(context, PublicVpnService::class.java).setAction(ACTION_STOP))
        }

        /** CoreService.turnOn calls this: the Firefox VPN takes over. */
        fun stopIfRunning(context: Context) {
            if (on || starting) stop(context)
        }

        /**
         * Channel nyx/tunnel (app/lib/nyx/public_tunnel.dart): available,
         * start, startAuto, stop, status, pool, settings, setSettings, delay,
         * test, batchTest, serviceTest, compatTest, refresh.
         */
        fun bind(context: Context, messenger: BinaryMessenger) {
            val app = context.applicationContext
            val ui = Handler(Looper.getMainLooper())
            MethodChannel(messenger, "nyx/tunnel").setMethodCallHandler { call, result ->
                fun later(work: () -> Any?) {
                    testers.execute {
                        val value = runCatching { init(app); work() }
                        ui.post {
                            value.fold(
                                { result.success(it) },
                                { result.error("core", it.message ?: it.toString(), null) },
                            )
                        }
                    }
                }
                when (call.method) {
                    "available" -> result.success(true)
                    "start", "startAuto" -> {
                        if (VpnService.prepare(app) != null) {
                            result.error("vpn_denied", "the VPN is not allowed yet", null)
                        } else {
                            try {
                                start(
                                    app,
                                    call.argument<String>("uri") ?: "",
                                    call.argument<String>("outbound") ?: "",
                                    call.method == "startAuto",
                                    call.argument<String>("country") ?: "",
                                )
                                result.success(true)
                            } catch (e: Exception) {
                                result.error("start_failed", e.message, null)
                            }
                        }
                    }
                    "stop" -> {
                        stop(app)
                        result.success(null)
                    }
                    "status" -> later {
                        JSONObject(mobile.Mobile.publicStatus())
                            .put("vpn", on)
                            .put("starting", starting)
                            .put("service_error", lastError ?: "")
                            .toString()
                    }
                    "pool" -> later { mobile.Mobile.publicPool() }
                    "settings" -> later { mobile.Mobile.publicSettings() }
                    "setSettings" -> later { mobile.Mobile.publicSetSettings(call.argument<String>("json") ?: "{}") }
                    "delay" -> later { mobile.Mobile.publicDelay() }
                    "test" -> later { mobile.Mobile.publicTest(call.argument<String>("uri") ?: "") }
                    "serviceTest" -> later {
                        mobile.Mobile.publicServiceTest(
                            call.argument<String>("uri") ?: "",
                            call.argument<String>("services") ?: "",
                        )
                    }
                    "compatTest" -> later {
                        mobile.Mobile.publicCompatTest(
                            call.argument<String>("uri") ?: "",
                            call.argument<String>("services") ?: "[]",
                            call.argument<String>("options") ?: "",
                        )
                    }
                    "batchTest" -> later { mobile.Mobile.publicBatchTest(call.argument<String>("uris") ?: "[]") }
                    // NyxonFX Advanced features (core/mobile/advanced.go).
                    "probe" -> later {
                        mobile.Mobile.publicProbe(
                            call.argument<String>("uri") ?: "",
                            (call.argument<Number>("samples") ?: 5).toInt(),
                        )
                    }
                    "speedTest" -> later {
                        mobile.Mobile.publicSpeedTest(
                            call.argument<String>("uri") ?: "",
                            (call.argument<Number>("bytes") ?: 0).toLong(),
                        )
                    }
                    "chainLink" -> later {
                        mobile.Mobile.publicChainLink(
                            call.argument<String>("entry") ?: "",
                            call.argument<String>("exit") ?: "",
                            call.argument<String>("name") ?: "",
                        )
                    }
                    "refresh" -> later {
                        mobile.Mobile.publicRefresh()
                        true
                    }
                    else -> result.notImplemented()
                }
            }
        }
    }
}
