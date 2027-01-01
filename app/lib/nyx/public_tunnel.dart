import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'nyx_tools.dart';
import 'public_configs.dart';
import 'remote_config.dart';
import 'service_test.dart';

/// The engine for public configs: sing-box in the Go core
/// (core/internal/publicbox, core/mobile/public.go), run by the Android
/// app's PublicVpnService (channel nyx/tunnel). The VPN's tun2socks points
/// at sing-box's local inbound; switching configs restarts sing-box only,
/// so the VPN stays up.
///
/// Every call is safe off Android and on a build without the channel:
/// [available] is false there and the rest answer "nothing happened".
abstract final class PublicTunnel {
  static const _channel = MethodChannel('nyx/tunnel');

  static Future<T?> _call<T>(
    String method, [
    Map<String, Object?>? args,
  ]) async {
    if (!Platform.isAndroid) return null;
    try {
      return await _channel.invokeMethod<T>(method, args);
    } on MissingPluginException {
      return null;
    } on PlatformException {
      return null;
    }
  }

  static bool? _available;

  /// Whether this build carries the engine (Android with the channel).
  static Future<bool> available() async =>
      _available ??= await _call<bool>('available') ?? false;

  /// Starts the VPN through [config], or switches to it when the VPN runs
  /// already. Throws a [PlatformException] when Android has not allowed
  /// the VPN (code vpn_denied) or the service did not start; false when
  /// there is no engine.
  static Future<bool> start(PublicConfig config) async {
    if (!await available()) return false;
    return await _channel.invokeMethod<bool>('start', {
          'uri': config.uri,
          'outbound': jsonEncode(config.toSingBoxOutbound()),
        }) ??
        false;
  }

  /// Starts (or switches to) a pool config by its link.
  static Future<bool> startUri(String uri) async {
    if (!await available()) return false;
    return await _channel.invokeMethod<bool>('start', {'uri': uri}) ?? false;
  }

  /// Starts with the pool's fastest config, in [country] first.
  static Future<bool> startAuto({String country = ''}) async {
    if (!await available()) return false;
    return await _channel.invokeMethod<bool>('startAuto', {
          'country': country,
        }) ??
        false;
  }

  static Future<void> stop() => _call<void>('stop');

  static Future<PublicStatus> status() async {
    final s = await _call<String>('status');
    return s == null ? const PublicStatus() : PublicStatus.parse(s);
  }

  static Future<PublicPool> pool() async {
    final s = await _call<String>('pool');
    return s == null ? const PublicPool() : PublicPool.parse(s);
  }

  /// The engine's settings (publicbox.Settings) as a JSON object.
  static Future<Map<String, Object?>> settings() async {
    final s = await _call<String>('settings');
    if (s == null) return const {};
    final j = jsonDecode(s);
    return j is Map<String, Object?> ? j : const {};
  }

  /// Merges [changes] into the engine's settings; answers them as saved.
  static Future<Map<String, Object?>> setSettings(
    Map<String, Object?> changes,
  ) async {
    final s = await _call<String>('setSettings', {'json': jsonEncode(changes)});
    if (s == null) return const {};
    final j = jsonDecode(s);
    return j is Map<String, Object?> ? j : const {};
  }

  /// The running config's delay now, through it: ms, or -1.
  static Future<int> delay() async => await _call<int>('delay') ?? -1;

  /// A real test of [uri] through sing-box: ms, or -1.
  static Future<int> test(String uri) async =>
      await _call<int>('test', {'uri': uri}) ?? -1;

  /// Real tests of [uris], a few at a time: ms or -1 each, in order; null
  /// without the engine.
  static Future<List<int>?> batchTest(List<String> uris) async {
    final s = await _call<String>('batchTest', {'uris': jsonEncode(uris)});
    if (s == null) return null;
    final j = jsonDecode(s);
    if (j is! List) return null;
    return [
      for (final r in j)
        r is Map && r['delay_ms'] is num ? (r['delay_ms'] as num).toInt() : -1,
    ];
  }

  /// Gemini, ChatGPT, Claude, YouTube, Instagram, Telegram and Google
  /// through [uri] on its own (service_test.dart); null without the engine
  /// or when the config cannot be read.
  static Future<List<ServiceResult>?> serviceTest(String uri) async {
    final s = await _call<String>('serviceTest', {'uri': uri});
    if (s == null) return null;
    try {
      return ServiceResult.parseList(s);
    } on FormatException {
      return null;
    }
  }

  /// The compatibility test through [uri] on its own (compat_test.dart):
  /// the core's JSON answer, or null without the engine or when the config
  /// cannot be read.
  static Future<String?> compatTest(
    String uri,
    String servicesJson,
    String optionsJson,
  ) => _call<String>('compatTest', {
    'uri': uri,
    'services': servicesJson,
    'options': optionsJson,
  });

  /// Fetches the public sources and tests them again, in the background.
  static Future<void> refresh() => _call<bool>('refresh');
}

/// What the engine runs now.
@immutable
class PublicStatus {
  const PublicStatus({
    this.vpn = false,
    this.running = false,
    this.starting = false,
    this.auto = false,
    this.name = '',
    this.uri = '',
    this.country = '',
    this.delayMs = -1,
    this.switches = 0,
    this.error = '',
    this.refreshing = false,
    this.poolSize = 0,
    this.refreshedAt,
    this.rxBytes = -1,
    this.txBytes = -1,
  });

  /// The app's bytes received and sent since the phone started (Android's
  /// TrafficStats for this app); -1 where the engine does not say.
  final int rxBytes;
  final int txBytes;

  /// The VPN service is on.
  final bool vpn;

  /// sing-box runs a config.
  final bool running;
  final bool starting;

  /// Chosen from the pool (and switched automatically).
  final bool auto;
  final String name;
  final String uri;
  final String country;
  final int delayMs;
  final int switches;
  final String error;
  final bool refreshing;
  final int poolSize;
  final DateTime? refreshedAt;

  bool get connected => vpn && running;

  static PublicStatus parse(String s) {
    try {
      final j = jsonDecode(s);
      if (j is! Map<String, Object?>) return const PublicStatus();
      String str(String k) => j[k] is String ? j[k]! as String : '';
      final serviceError = str('service_error');
      return PublicStatus(
        vpn: j['vpn'] == true,
        running: j['running'] == true,
        starting: j['starting'] == true,
        auto: j['auto'] == true,
        name: str('name'),
        uri: str('uri'),
        country: str('country'),
        delayMs: j['delay_ms'] is num ? (j['delay_ms']! as num).toInt() : -1,
        switches: j['switches'] is num ? (j['switches']! as num).toInt() : 0,
        error: serviceError.isNotEmpty ? serviceError : str('error'),
        refreshing: j['refreshing'] == true,
        poolSize: j['pool_size'] is num ? (j['pool_size']! as num).toInt() : 0,
        refreshedAt: DateTime.tryParse(str('refreshed_at')),
        rxBytes: j['rx_bytes'] is num ? (j['rx_bytes']! as num).toInt() : -1,
        txBytes: j['tx_bytes'] is num ? (j['tx_bytes']! as num).toInt() : -1,
      );
    } on FormatException {
      return const PublicStatus();
    }
  }
}

/// One tested config of the pool.
@immutable
class PoolEntry {
  const PoolEntry({
    required this.uri,
    required this.name,
    required this.protocol,
    required this.country,
    required this.delayMs,
  });

  final String uri;
  final String name;
  final String protocol;
  final String country;
  final int delayMs;
}

/// The engine's pool: the best few working public configs per exit
/// country, fastest first.
@immutable
class PublicPool {
  const PublicPool({this.countries = const {}, this.updatedAt});

  final Map<String, List<PoolEntry>> countries;
  final DateTime? updatedAt;

  int get count => countries.values.fold(0, (n, l) => n + l.length);

  /// Every config, fastest first.
  List<PoolEntry> get fastest =>
      [for (final l in countries.values) ...l]
        ..sort((a, b) => a.delayMs.compareTo(b.delayMs));

  /// Countries by their fastest config.
  List<String> get order {
    int best(String c) => countries[c]!
        .map((e) => e.delayMs)
        .fold(1 << 30, (a, b) => a < b ? a : b);
    return countries.keys.toList()..sort((a, b) => best(a).compareTo(best(b)));
  }

  static PublicPool parse(String s) {
    try {
      final j = jsonDecode(s);
      if (j is! Map<String, Object?>) return const PublicPool();
      final c = j['countries'];
      final out = <String, List<PoolEntry>>{};
      if (c is Map<String, Object?>) {
        c.forEach((code, list) {
          if (list is! List) return;
          final entries = [
            for (final e in list)
              if (e is Map<String, Object?> && e['uri'] is String)
                PoolEntry(
                  uri: e['uri']! as String,
                  name: e['name'] is String ? e['name']! as String : '',
                  protocol: e['protocol'] is String
                      ? e['protocol']! as String
                      : '',
                  country: code,
                  delayMs: e['delay_ms'] is num
                      ? (e['delay_ms']! as num).toInt()
                      : -1,
                ),
          ]..sort((a, b) => a.delayMs.compareTo(b.delayMs));
          if (entries.isNotEmpty) out[code] = entries;
        });
      }
      return PublicPool(
        countries: out,
        updatedAt: j['updated_at'] is String
            ? DateTime.tryParse(j['updated_at']! as String)
            : null,
      );
    } on FormatException {
      return const PublicPool();
    }
  }
}

/// The emoji flag of a two-letter country code; a globe for "ZZ" (unknown).
String countryFlag(String code) {
  if (code.length != 2) return '🌐';
  final c = code.toUpperCase();
  final a = c.codeUnitAt(0), b = c.codeUnitAt(1);
  if (a < 65 || a > 90 || b < 65 || b > 90 || c == 'ZZ') return '🌐';
  return String.fromCharCodes([0x1F1E6 + a - 65, 0x1F1E6 + b - 65]);
}

/// The engine's state for the UI: polls the status while someone listens.
class PublicEngine extends ChangeNotifier {
  PublicEngine._();

  static final instance = PublicEngine._();

  PublicStatus status = const PublicStatus();
  PublicPool pool = const PublicPool();
  bool available = false;

  /// A start or stop the user asked for and the engine has not shown yet.
  bool busy = false;

  /// When this app first saw the engine connected (the usage summary's
  /// connected time); null while it is not.
  DateTime? connectedSince;

  /// The speed down and up while connected, in bytes a second, from the
  /// last two polls' byte counts; null when unknown.
  int? downRate;
  int? upRate;
  DateTime? _bytesAt;
  Timer? _timer;
  int _listeners = 0;
  DateTime? _poolAt;

  @override
  void addListener(VoidCallback listener) {
    super.addListener(listener);
    if (_listeners++ == 0) _startPolling();
  }

  @override
  void removeListener(VoidCallback listener) {
    super.removeListener(listener);
    if (--_listeners == 0) {
      _timer?.cancel();
      _timer = null;
    }
  }

  void _startPolling() {
    unawaited(poll());
    _timer = Timer.periodic(const Duration(seconds: 2), (_) => poll());
  }

  Future<void> poll() async {
    available = await PublicTunnel.available();
    if (!available) return;
    // Pings become real tests through each config.
    PublicConfigStore.realTest ??= (c) => PublicTunnel.test(c.uri);
    final s = await PublicTunnel.status();
    final poolDue =
        _poolAt == null ||
        DateTime.now().difference(_poolAt!) > const Duration(seconds: 20) ||
        s.poolSize != pool.count ||
        (status.refreshing && !s.refreshing);
    if (!s.connected) {
      connectedSince = null;
    } else if (!status.connected || connectedSince == null) {
      connectedSince = DateTime.now();
    }
    final now = DateTime.now();
    final at = _bytesAt;
    if (s.connected && s.rxBytes >= 0 && status.rxBytes >= 0 && at != null) {
      final ms = now.difference(at).inMilliseconds;
      if (ms > 200) {
        downRate = ((s.rxBytes - status.rxBytes).clamp(0, 1 << 40) * 1000 / ms)
            .round();
        upRate = ((s.txBytes - status.txBytes).clamp(0, 1 << 40) * 1000 / ms)
            .round();
      }
    } else if (!s.connected || s.rxBytes < 0) {
      downRate = null;
      upRate = null;
    }
    _bytesAt = now;
    status = s;
    if (poolDue) {
      pool = await PublicTunnel.pool();
      _poolAt = DateTime.now();
    }
    if (busy && !s.starting) busy = false;
    notifyListeners();
  }

  Future<T> _busy<T>(Future<T> Function() f) async {
    busy = true;
    notifyListeners();
    try {
      return await f();
    } on Object {
      busy = false;
      notifyListeners();
      rethrow;
    } finally {
      unawaited(Future<void>.delayed(const Duration(milliseconds: 600), poll));
    }
  }

  Future<bool> connect(PublicConfig c) => _busy(() => PublicTunnel.start(c));

  Future<bool> connectUri(String uri) =>
      _busy(() => PublicTunnel.startUri(uri));

  Future<bool> connectAuto({String country = ''}) =>
      _busy(() => PublicTunnel.startAuto(country: country));

  Future<void> disconnect() => _busy(PublicTunnel.stop);

  bool _warmed = false;

  /// Once per start of the app: the saved pool shows at once (it is read
  /// with the first poll), and when it is empty or older than the engine's
  /// refresh interval the sources are fetched and tested again in the
  /// background, so the list fills by itself and nobody has to search.
  Future<void> warmUp() async {
    if (_warmed) return;
    _warmed = true;
    try {
      if (!await PublicTunnel.available()) return;
      final s = await PublicTunnel.status();
      final saved = await PublicTunnel.pool();
      pool = saved;
      _poolAt = DateTime.now();
      status = s;
      notifyListeners();
      final settings = await PublicTunnel.settings();
      final every = settings['refresh_min'] is num
          ? (settings['refresh_min']! as num).toInt()
          : 45;
      final at = saved.updatedAt;
      final stale =
          at == null ||
          DateTime.now().difference(at) > Duration(minutes: every);
      if ((saved.count == 0 || stale) && !s.refreshing) await refresh();
    } on Object {
      // Offline or no engine: the next refresh is the user's or the timer's.
    }
  }

  Future<void> refresh() async {
    await PublicTunnel.refresh();
    await Future<void>.delayed(const Duration(milliseconds: 300));
    await poll();
  }
}

/// The engine settings that take the remote config's values (remote
/// config.json `public`): each one the user has not set in Settings
/// ([userKeys]) and that differs from [current]. When the remote file
/// keeps the default sources the engine uses its own built-in list.
Map<String, Object?> remotePublicChanges(
  RemotePublic remote,
  Map<String, Object?> current,
  Set<String> userKeys,
) {
  // An older remote file's values (330 ms, 5 per country, the old list)
  // stand for "the engine's own", not for a choice.
  final switchMs = remote.switchMs == RemotePublic.legacySwitchMs
      ? const RemotePublic().switchMs
      : remote.switchMs;
  final perCountry = remote.perCountry == RemotePublic.legacyPerCountry
      ? const RemotePublic().perCountry
      : remote.perCountry;
  final builtIn =
      listEquals(remote.sources, RemotePublic.defaultSources) ||
      listEquals(remote.sources, RemotePublic.previousDefaultSources) ||
      listEquals(remote.sources, RemotePublic.legacyDefaultSources);
  final want = <String, Object?>{
    'max_delay_ms': switchMs,
    'refresh_min': remote.refreshMin,
    'per_country': perCountry,
    // The default list is the engine's built-in one (empty here).
    'sources': builtIn ? const <String>[] : remote.sources,
  };
  final changes = <String, Object?>{};
  for (final MapEntry(:key, :value) in want.entries) {
    if (userKeys.contains(key)) continue;
    final now = current[key] ?? (value is List ? const <Object?>[] : null);
    final same = value is List
        ? now is List && listEquals(now.cast<Object?>(), value)
        : now == value;
    if (!same) changes[key] = value;
  }
  return changes;
}

/// Applies the remote config's public-engine values as defaults, silently.
/// Off Android, before the engine answers, or on any failure: nothing.
Future<void> syncRemotePublicDefaults() async {
  try {
    if (!await PublicTunnel.available()) return;
    final current = await PublicTunnel.settings();
    if (current.isEmpty) return;
    final changes = remotePublicChanges(
      RemoteConfig.instance.public,
      current,
      NyxPrefs.instance.publicKeys,
    );
    if (changes.isNotEmpty) await PublicTunnel.setSettings(changes);
  } on Object {
    // The engine's own settings stay.
  }
}
