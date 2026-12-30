package com.arman.firefoxvpn

import android.content.Context
import android.os.Handler
import android.os.Looper
import android.util.Log
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodChannel
import java.util.concurrent.Executors

/**
 * NyxonFX: Data Saver, the Firefox front hop, WireGuard files and the
 * sign-up pages' proxy (core/mobile/saver.go, fronthop.go, public.go,
 * signup_proxy.go), on channel "nyx/saver" (app/lib/nyx/nyx_saver.dart).
 * Every call runs off the UI thread; a failure answers an error, never a
 * crash.
 */
object NyxSaver {
    private const val TAG = "NyxSaver"
    private val worker = Executors.newSingleThreadExecutor()

    /** The packages Data Saver leaves out of the public VPN (empty when off). */
    fun excludedApps(context: Context): List<String> = runCatching {
        PublicVpnService.init(context)
        @Suppress("DEPRECATION")
        val installed = context.packageManager.getInstalledApplications(0).joinToString("\n") { it.packageName }
        mobile.Mobile.saverExcludedApps(installed, context.packageName).lines().filter { it.isNotBlank() }
    }.getOrElse {
        Log.w(TAG, "excluded apps", it)
        emptyList()
    }

    fun bind(context: Context, messenger: BinaryMessenger) {
        val app = context.applicationContext
        val ui = Handler(Looper.getMainLooper())
        MethodChannel(messenger, "nyx/saver").setMethodCallHandler { call, result ->
            fun later(work: () -> Any?) {
                worker.execute {
                    val value = runCatching { PublicVpnService.init(app); work() }
                    ui.post {
                        value.fold(
                            { result.success(it) },
                            { result.error("core", it.message ?: it.toString(), null) },
                        )
                    }
                }
            }
            val dir = PublicVpnService.dataDir(app)
            when (call.method) {
                "settings" -> later { mobile.Mobile.saverSettings() }
                "setSettings" -> later { mobile.Mobile.saverSetSettings(call.argument<String>("json") ?: "{}") }
                "usage" -> later { mobile.Mobile.saverUsage() }
                "resetUsage" -> later { mobile.Mobile.saverResetUsage(); true }
                "frontHop" -> later { mobile.Mobile.frontHopState(dir) }
                "setFrontHop" -> later { mobile.Mobile.frontHopSet(dir, call.argument<String>("mode") ?: "relay") }
                "wireguardSupported" -> later { mobile.Mobile.publicWireGuardSupported() }
                "wireguardLink" -> later {
                    mobile.Mobile.publicWireGuardLink(call.argument<String>("conf") ?: "", call.argument<String>("name") ?: "")
                }
                "signupProxyOpen" -> later { mobile.Mobile.signupProxyOpen() }
                "signupProxyClose" -> later { mobile.Mobile.signupProxyClose(); true }
                "signupProxyNext" -> later { mobile.Mobile.signupProxyNext() }
                else -> result.notImplemented()
            }
        }
    }
}
