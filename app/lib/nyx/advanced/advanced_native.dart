import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';

/// The phone's own network under any VPN (NyxAdvanced.kt).
class NetworkInfo {
  const NetworkInfo({this.type = 'none', this.ssid = '', this.vpn = false});

  /// wifi, cellular, ethernet, other or none.
  final String type;

  /// The Wi-Fi's name; empty when it is not Wi-Fi or Android hides it
  /// (no location permission, or location turned off).
  final String ssid;

  /// Some VPN is up.
  final bool vpn;

  bool get wifi => type == 'wifi';
  bool get cellular => type == 'cellular';
  bool get online => type != 'none';

  /// Tells one network from another for change detection.
  String get key => '$type|$ssid';

  static NetworkInfo parse(String? s) {
    if (s == null) return const NetworkInfo();
    try {
      final j = jsonDecode(s);
      if (j is! Map<String, Object?>) return const NetworkInfo();
      return NetworkInfo(
        type: j['type'] is String ? j['type']! as String : 'none',
        ssid: j['ssid'] is String ? j['ssid']! as String : '',
        vpn: j['vpn'] == true,
      );
    } on FormatException {
      return const NetworkInfo();
    }
  }
}

/// Channel nyx/advanced (NyxAdvanced.kt). Every call is safe off Android
/// and on a build without the channel: it answers "nothing".
abstract final class NyxAdvancedApi {
  static const _channel = MethodChannel('nyx/advanced');

  static Future<T?> _call<T>(String method, [Map<String, Object?>? a]) async {
    if (!Platform.isAndroid) return null;
    try {
      return await _channel.invokeMethod<T>(method, a);
    } on MissingPluginException {
      return null;
    } on PlatformException {
      return null;
    }
  }

  static Future<NetworkInfo?> network() async {
    final s = await _call<String>('network');
    return s == null ? null : NetworkInfo.parse(s);
  }

  static Future<bool> hasLocation() async =>
      await _call<bool>('hasLocation') ?? false;

  /// Asks for the location permission (only for the Wi-Fi's name); true
  /// when it is already there.
  static Future<bool> requestLocation() async =>
      await _call<bool>('requestLocation') ?? false;

  static Future<bool> notify(String title, String body) async =>
      await _call<bool>('notify', {'title': title, 'body': body}) ?? false;

  /// Package → Android's category (game, video, audio, ...).
  static Future<Map<String, String>> appCategories() async {
    final m = await _call<Map<Object?, Object?>>('appCategories');
    return {for (final e in (m ?? const {}).entries) '${e.key}': '${e.value}'};
  }

  static Future<bool> splitPublic() async =>
      await _call<bool>('splitPublic') ?? false;

  static Future<void> setSplitPublic(bool on) =>
      _call<bool>('setSplitPublic', {'on': on});
}

/// A config's quality over several requests (core publicbox.Probe).
class ProbeResult {
  const ProbeResult({
    this.samples = const [],
    this.medianMs = -1,
    this.jitterMs = 0,
    this.lossPct = 100,
    this.score = -1,
    this.error = '',
  });

  final List<int> samples;
  final int medianMs;
  final int jitterMs;
  final int lossPct;

  /// Lower is better; -1 unusable.
  final int score;
  final String error;

  bool get usable => score >= 0;

  static ProbeResult parse(String? s) {
    if (s == null) return const ProbeResult(error: 'no engine');
    try {
      final j = jsonDecode(s);
      if (j is! Map<String, Object?>) return const ProbeResult();
      int n(String k, int d) => j[k] is num ? (j[k]! as num).toInt() : d;
      return ProbeResult(
        samples: [
          for (final x in (j['samples'] as List<Object?>? ?? const []))
            if (x is num) x.toInt(),
        ],
        medianMs: n('median_ms', -1),
        jitterMs: n('jitter_ms', 0),
        lossPct: n('loss_pct', 100),
        score: n('score', -1),
        error: j['error'] is String ? j['error']! as String : '',
      );
    } on FormatException {
      return const ProbeResult();
    }
  }
}

/// One download through a config (core publicbox.SpeedTest).
class SpeedResult {
  const SpeedResult({
    this.bytes = 0,
    this.millis = 0,
    this.mbps = 0,
    this.latencyMs = -1,
    this.error = '',
  });

  final int bytes;
  final int millis;
  final double mbps;
  final int latencyMs;
  final String error;

  bool get ok => error.isEmpty && bytes > 0;

  static SpeedResult parse(String? s) {
    if (s == null) return const SpeedResult(error: 'no engine');
    try {
      final j = jsonDecode(s);
      if (j is! Map<String, Object?>) return const SpeedResult(error: '?');
      return SpeedResult(
        bytes: j['bytes'] is num ? (j['bytes']! as num).toInt() : 0,
        millis: j['millis'] is num ? (j['millis']! as num).toInt() : 0,
        mbps: j['mbps'] is num ? (j['mbps']! as num).toDouble() : 0,
        latencyMs: j['latency_ms'] is num
            ? (j['latency_ms']! as num).toInt()
            : -1,
        error: j['error'] is String ? j['error']! as String : '',
      );
    } on FormatException {
      return const SpeedResult(error: '?');
    }
  }
}

/// The advanced calls of the public configs' engine (channel nyx/tunnel,
/// PublicVpnService.kt; core/mobile/advanced.go).
abstract final class AdvancedTunnel {
  static const _channel = MethodChannel('nyx/tunnel');

  static Future<T?> _call<T>(String method, Map<String, Object?> a) async {
    if (!Platform.isAndroid) return null;
    try {
      return await _channel.invokeMethod<T>(method, a);
    } on MissingPluginException {
      return null;
    } on PlatformException {
      return null;
    }
  }

  /// [uri] measured with [samples] requests; '' for the running config.
  static Future<ProbeResult> probe(String uri, {int samples = 5}) async =>
      ProbeResult.parse(
        await _call<String>('probe', {'uri': uri, 'samples': samples}),
      );

  /// Downloads up to [bytes] through [uri] ('' for the running config).
  static Future<SpeedResult> speedTest(
    String uri, {
    int bytes = 10 << 20,
  }) async => SpeedResult.parse(
    await _call<String>('speedTest', {'uri': uri, 'bytes': bytes}),
  );
}
