import 'dart:io';

import 'package:flutter/services.dart';

import 'nyx_theme.dart';

/// NyxonFX's native calls (android/.../NyxBridge.kt, channel nyx/android).
/// Every call is safe off Android and on an older build without the
/// channel: it answers the "nothing happened" value.
abstract final class NyxPlatform {
  static const _channel = MethodChannel('nyx/android');

  static Future<T?> _call<T>(
    String method, [
    Map<String, Object?>? args,
  ]) async {
    if (!Platform.isAndroid) return null;
    try {
      return await _channel.invokeMethod<T>(method, args);
    } on PlatformException {
      return null;
    } on MissingPluginException {
      return null;
    }
  }

  /// Shows [preset]'s launcher icon (its activity-alias) and hides the
  /// others. Android may take a few seconds to update the launcher.
  static Future<void> setIcon(NyxPreset preset) => setIconAlias(preset.alias);

  /// Shows the launcher icon of activity-alias [alias] (IconCyan …
  /// IconObsidian) with the same safe switch as [setIcon].
  static Future<void> setIconAlias(String alias) =>
      _call<String>('setIcon', {'alias': alias});

  static bool? _samsung;

  /// A Samsung phone, which has the Edge panel.
  static Future<bool> isSamsung() async =>
      _samsung ??= await _call<bool>('isSamsung') ?? false;

  /// Opens Samsung's Edge panel settings, or the display settings, or
  /// Settings: "edge", "display", "settings", or "none".
  static Future<String> openEdgePanelSettings() async =>
      await _call<String>('openEdgePanelSettings') ?? 'none';

  /// Which permissions the app has: vpn, notifications, battery (running
  /// in the background without battery optimization).
  static Future<NyxPermissions> permissions() async {
    final m = await _call<Map<Object?, Object?>>('permissions');
    if (m == null) return const NyxPermissions(true, true, true);
    return NyxPermissions(
      m['vpn'] == true,
      m['notifications'] == true,
      m['battery'] == true,
    );
  }

  /// Android's VPN permission dialog; true once allowed.
  static Future<bool> requestVpn() async =>
      await _call<bool>('requestVpn') ?? !Platform.isAndroid;

  static Future<void> requestNotifications() => _call('requestNotifications');

  static Future<bool> requestIgnoreBattery() async =>
      await _call<bool>('requestIgnoreBattery') ?? false;

  /// Android's VPN settings, where Always-on VPN and "Block connections
  /// without VPN" (the system's kill switch) are.
  static Future<bool> openVpnSettings() async =>
      await _call<bool>('openVpnSettings') ?? false;

  static Future<bool> openNotificationSettings() async =>
      await _call<bool>('openNotificationSettings') ?? false;

  /// Android 13+: asks to add the Quick Settings tile; false before 13.
  static Future<bool> requestAddTile() async =>
      await _call<bool>('requestAddTile') ?? false;

  /// Android 8+: asks the launcher to add the home-screen widget; false
  /// where the launcher cannot (the user adds it from its widget list).
  static Future<bool> requestPinWidget() async =>
      await _call<bool>('requestPinWidget') ?? false;

  /// Android's share sheet with [text] (a config link).
  static Future<bool> shareText(String text) async =>
      await _call<bool>('shareText', {'text': text}) ?? false;

  /// The Telegram app on @[domain], else t.me in the browser.
  /// False off Android: the caller opens the web link itself.
  static Future<bool> openTelegram(String domain) async =>
      await _call<bool>('openTelegram', {'domain': domain}) ?? false;

  /// Gmail's compose screen to [to], else any mail app.
  static Future<bool> openEmail(String to, String subject) async =>
      await _call<bool>('openEmail', {'to': to, 'subject': subject}) ?? false;

  /// Empties the app's cache folder; the bytes freed.
  static Future<int> clearCache() async => await _call<int>('clearCache') ?? 0;
}

class NyxPermissions {
  const NyxPermissions(this.vpn, this.notifications, this.battery);

  final bool vpn;
  final bool notifications;
  final bool battery;
}
