import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';

import 'public_configs.dart';

/// The engine for public configs: where a VLESS, VMess, Trojan,
/// Shadowsocks, Hysteria2 or TUIC config would carry the phone's traffic.
///
/// TODO(nyxonfx): not in this build. The Go core (core/, gomobile's
/// mobile package) carries only the Firefox (Mozilla VPN) proxy today. The
/// plan in docs/NYXONFX_PUBLIC_CONFIGS.md: build sing-box into the core
/// with a local SOCKS inbound and the selected config as its outbound
/// ([PublicConfig.toSingBoxOutbound]), and point the VPN's tun2socks at
/// that SOCKS port instead of the Firefox proxy's. The calls below are the
/// interface the UI already uses: channel nyx/tunnel, methods "available",
/// "start" ({"outbound": JSON}) and "stop". Until the core answers them,
/// [available] is false and the UI says so instead of pretending to
/// connect.
abstract final class PublicTunnel {
  static const _channel = MethodChannel('nyx/tunnel');

  static Future<bool> available() async {
    if (!Platform.isAndroid) return false;
    try {
      return await _channel.invokeMethod<bool>('available') ?? false;
    } on MissingPluginException {
      return false;
    } on PlatformException {
      return false;
    }
  }

  /// Starts the tunnel through [config]; false when there is no engine.
  static Future<bool> start(PublicConfig config) async {
    if (!await available()) return false;
    try {
      return await _channel.invokeMethod<bool>('start', {
            'outbound': jsonEncode(config.toSingBoxOutbound()),
            'uri': config.uri,
          }) ??
          false;
    } on PlatformException {
      return false;
    }
  }

  static Future<void> stop() async {
    if (!await available()) return;
    try {
      await _channel.invokeMethod<void>('stop');
    } on PlatformException {
      // Already stopped.
    }
  }
}
