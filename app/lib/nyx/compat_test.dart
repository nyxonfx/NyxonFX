import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:material_ui/material_ui.dart';

import '../app_info.dart';
import 'public_tunnel.dart';

/// NyxonFX: the compatibility test ("تست سازگاری"). Which services open
/// through which public config, built on the per-config service test
/// (service_test.dart, core publicbox.ServiceTest): the core's CompatTest
/// (core/internal/publicbox/compat.go) checks one route at a time; this
/// file runs the routes step by step, tries an alternate route for what
/// failed, ranks the routes per service by stability, latency and success,
/// keeps the results in memory with their time (access can change), and
/// keeps only a small quality history (time, average latency, share of
/// services that answered). No account, credential, traffic content or
/// config link is stored or put in the shared report.
///
/// The UI is compat_test_ui.dart.

/// A service's state, as the panel shows it: always an icon and a word,
/// never a color alone.
enum CompatStatus {
  /// ✅ Reachable.
  ok,

  /// ⚠️ Slow or unstable (slow answer, or some destinations failed).
  slow,

  /// × Failed (no answer, or the service refuses this exit country).
  failed,

  /// ◌ Being tested now.
  testing,

  /// — Not tested yet.
  untested,

  /// ? Unknown: it cannot be checked directly, or the route carried
  /// nothing.
  unknown,
}

/// How good a state is, for ranking routes per service.
int compatRank(CompatStatus s) => switch (s) {
  CompatStatus.ok => 3,
  CompatStatus.slow => 2,
  CompatStatus.unknown => 1,
  _ => 0,
};

/// The groups the panel lists services in.
enum CompatGroup {
  video,
  searchAi,
  messengers,
  social,
  work,
  stores,
  news,
  custom,
}

/// One service the test checks: its own destinations (the first is the
/// main one), the Android app it stands for, and whether it is one of the
/// important ones (quick and low-data runs check only those).
@immutable
class CompatServiceDef {
  const CompatServiceDef({
    required this.id,
    required this.name,
    required this.group,
    required this.urls,
    this.package = '',
    this.important = false,
    this.checkable = true,
  });

  final String id;
  final String name;
  final CompatGroup group;
  final List<String> urls;
  final String package;
  final bool important;

  /// False for a service HTTP cannot check: its result is "unknown".
  final bool checkable;

  Map<String, Object?> toCore({bool light = false}) => {
    'id': id,
    'urls': light && urls.isNotEmpty ? [urls.first] : urls,
    if (!checkable) 'check': 'none',
  };

  Map<String, Object?> toJson() => {'id': id, 'name': name, 'url': urls.first};
}

/// The built-in services, by group.
const compatDefaultServices = <CompatServiceDef>[
  CompatServiceDef(
    id: 'youtube',
    name: 'YouTube',
    group: CompatGroup.video,
    package: 'com.google.android.youtube',
    important: true,
    urls: ['https://www.youtube.com/', 'https://i.ytimg.com/generate_204'],
  ),
  CompatServiceDef(
    id: 'tiktok',
    name: 'TikTok',
    group: CompatGroup.video,
    package: 'com.zhiliaoapp.musically',
    important: true,
    urls: ['https://www.tiktok.com/', 'https://m.tiktok.com/'],
  ),
  CompatServiceDef(
    id: 'google',
    name: 'Google',
    group: CompatGroup.searchAi,
    package: 'com.android.chrome',
    important: true,
    urls: [
      'https://www.google.com/generate_204',
      'https://www.gstatic.com/generate_204',
    ],
  ),
  CompatServiceDef(
    id: 'chatgpt',
    name: 'ChatGPT',
    group: CompatGroup.searchAi,
    package: 'com.openai.chatgpt',
    important: true,
    urls: ['https://chatgpt.com/', 'https://cdn.oaistatic.com/'],
  ),
  CompatServiceDef(
    id: 'gemini',
    name: 'Gemini',
    group: CompatGroup.searchAi,
    package: 'com.google.android.apps.bard',
    urls: ['https://gemini.google.com/'],
  ),
  CompatServiceDef(
    id: 'claude',
    name: 'Claude',
    group: CompatGroup.searchAi,
    package: 'com.anthropic.claude',
    urls: ['https://claude.ai/'],
  ),
  CompatServiceDef(
    id: 'telegram',
    name: 'Telegram',
    group: CompatGroup.messengers,
    package: 'org.telegram.messenger',
    important: true,
    urls: ['https://web.telegram.org/', 'https://telegram.org/'],
  ),
  CompatServiceDef(
    id: 'whatsapp',
    name: 'WhatsApp',
    group: CompatGroup.messengers,
    package: 'com.whatsapp',
    important: true,
    urls: ['https://web.whatsapp.com/', 'https://www.whatsapp.com/'],
  ),
  CompatServiceDef(
    id: 'signal',
    name: 'Signal',
    group: CompatGroup.messengers,
    package: 'org.thoughtcrime.securesms',
    urls: ['https://signal.org/', 'https://chat.signal.org/'],
  ),
  CompatServiceDef(
    id: 'instagram',
    name: 'Instagram',
    group: CompatGroup.social,
    package: 'com.instagram.android',
    important: true,
    urls: ['https://www.instagram.com/', 'https://i.instagram.com/'],
  ),
  CompatServiceDef(
    id: 'x',
    name: 'X',
    group: CompatGroup.social,
    package: 'com.twitter.android',
    urls: ['https://x.com/', 'https://abs.twimg.com/'],
  ),
  CompatServiceDef(
    id: 'facebook',
    name: 'Facebook',
    group: CompatGroup.social,
    package: 'com.facebook.katana',
    urls: ['https://www.facebook.com/'],
  ),
  CompatServiceDef(
    id: 'github',
    name: 'GitHub',
    group: CompatGroup.work,
    package: 'com.github.android',
    urls: ['https://github.com/', 'https://api.github.com/'],
  ),
  CompatServiceDef(
    id: 'gdrive',
    name: 'Google Drive',
    group: CompatGroup.work,
    package: 'com.google.android.apps.docs',
    urls: ['https://drive.google.com/'],
  ),
  CompatServiceDef(
    id: 'zoom',
    name: 'Zoom',
    group: CompatGroup.work,
    package: 'us.zoom.videomeetings',
    urls: ['https://zoom.us/'],
  ),
  CompatServiceDef(
    id: 'playstore',
    name: 'Google Play',
    group: CompatGroup.stores,
    package: 'com.android.vending',
    urls: ['https://play.google.com/store', 'https://play.googleapis.com/'],
  ),
  CompatServiceDef(
    id: 'steam',
    name: 'Steam',
    group: CompatGroup.stores,
    package: 'com.valvesoftware.android.steam.community',
    urls: ['https://store.steampowered.com/'],
  ),
  CompatServiceDef(
    id: 'bbc',
    name: 'BBC',
    group: CompatGroup.news,
    package: 'bbc.mobile.news.ww',
    urls: ['https://www.bbc.com/'],
  ),
  CompatServiceDef(
    id: 'wikipedia',
    name: 'Wikipedia',
    group: CompatGroup.news,
    package: 'org.wikipedia',
    urls: ['https://www.wikipedia.org/'],
  ),
];

/// Quick or full.
enum CompatMode { quick, full }

/// One destination of a service through one route.
@immutable
class CompatDest {
  const CompatDest({
    required this.host,
    required this.status,
    required this.delayMs,
    this.code = 0,
    this.reason = '',
    this.localDns = '',
  });

  final String host;
  final CompatStatus status;
  final int delayMs;
  final int code;
  final String reason;
  final String localDns;
}

/// One service through one route.
@immutable
class CompatOutcome {
  const CompatOutcome({
    required this.id,
    required this.status,
    this.delayMs = -1,
    this.reason = '',
    this.dests = const [],
  });

  final String id;
  final CompatStatus status;
  final int delayMs;

  /// The core's reason (compat.go): timeout, dns, tls, refused,
  /// server_error, region, rate_limited, not_checkable, dest_failed,
  /// route_failed, slow, partial; or the app's own (no_engine, no_routes).
  final String reason;
  final List<CompatDest> dests;
}

CompatStatus _status(Object? s) => switch (s) {
  'ok' => CompatStatus.ok,
  'slow' => CompatStatus.slow,
  'blocked' || 'fail' => CompatStatus.failed,
  _ => CompatStatus.unknown,
};

int _int(Object? v, [int d = -1]) => v is num ? v.toInt() : d;
String _str(Object? v) => v is String ? v : '';

/// One route (a public config) and what it carried.
class CompatRoute {
  CompatRoute({
    required this.index,
    required this.uri,
    required this.name,
    required this.protocol,
    required this.country,
    required this.ok,
    required this.delayMs,
    required this.lossPct,
    required this.samples,
    required this.encryption,
    required this.testedAt,
    this.error = '',
    Map<String, CompatOutcome>? services,
  }) : services = services ?? {};

  /// 1-based: "Route 2".
  final int index;
  final String uri;
  final String name;
  final String protocol;
  final String country;
  final bool ok;
  final int delayMs;
  final int lossPct;
  final int samples;
  final String encryption;
  final DateTime testedAt;
  final String error;
  final Map<String, CompatOutcome> services;

  /// The core's answer for [uri].
  static CompatRoute? parse(
    String s, {
    required int index,
    required String uri,
    String name = '',
    String country = '',
    DateTime? now,
  }) {
    final Object? j;
    try {
      j = jsonDecode(s);
    } on FormatException {
      return null;
    }
    if (j is! Map) return null;
    final r = j['route'];
    if (r is! Map) return null;
    final out = CompatRoute(
      index: index,
      uri: uri,
      name: name,
      protocol: _str(r['protocol']),
      country: country,
      ok: r['ok'] == true,
      delayMs: _int(r['delay_ms']),
      lossPct: _int(r['loss_pct'], 100),
      samples: _int(r['samples'], 0),
      encryption: _str(r['encryption']),
      error: _str(r['error']),
      testedAt:
          DateTime.tryParse(_str(j['tested_at']))?.toLocal() ??
          now ??
          DateTime.now(),
    );
    final list = j['services'];
    if (list is List) {
      for (final e in list) {
        if (e is! Map || e['id'] is! String) continue;
        final dests = e['dests'];
        out.services[e['id'] as String] = CompatOutcome(
          id: e['id'] as String,
          status: _status(e['state']),
          delayMs: _int(e['delay_ms']),
          reason: _str(e['reason']),
          dests: [
            if (dests is List)
              for (final d in dests)
                if (d is Map)
                  CompatDest(
                    host: _str(d['host']),
                    status: _status(d['state']),
                    delayMs: _int(d['delay_ms']),
                    code: _int(d['code'], 0),
                    reason: _str(d['reason']),
                    localDns: _str(d['local_dns']),
                  ),
          ],
        );
      }
    }
    return out;
  }

  /// How many services answered (ok or slow).
  int get answered => services.values
      .where(
        (o) => o.status == CompatStatus.ok || o.status == CompatStatus.slow,
      )
      .length;

  /// The protocol as people write it, with Reality when it has it:
  /// "VLESS-Reality", "Trojan", "Hysteria2".
  String get label {
    final p = switch (protocol) {
      'vless' => 'VLESS',
      'vmess' => 'VMess',
      'trojan' => 'Trojan',
      'shadowsocks' || 'ss' => 'Shadowsocks',
      'hysteria2' || 'hy2' => 'Hysteria-2',
      'tuic' => 'TUIC',
      'wireguard' => 'WireGuard',
      '' => 'Config',
      _ => protocol.toUpperCase(),
    };
    final e = switch (encryption) {
      'reality' => '-Reality',
      'tls' when protocol != 'trojan' => '-TLS',
      _ => '',
    };
    return [
      p + e,
      if (country.isNotEmpty && country != 'ZZ') country,
    ].join('-');
  }

  /// A short id of the config that says nothing about it: FNV-1a of the
  /// link, 8 hex digits.
  String get shortId => compatShortId(uri);

  /// "Stable" when nothing was lost; "unstable" when some was.
  bool get stable => ok && lossPct == 0;
}

String compatShortId(String s) {
  var h = 0x811c9dc5;
  for (final c in utf8.encode(s)) {
    h ^= c;
    h = (h * 0x01000193) & 0xffffffff;
  }
  return h.toRadixString(16).padLeft(8, '0');
}

/// Routes for one service, best first: by its state there, then the
/// route's stability (loss), then latency.
List<CompatRoute> rankRoutesFor(String id, Iterable<CompatRoute> routes) {
  int delay(CompatRoute r) {
    final d = r.services[id]?.delayMs ?? -1;
    return d > 0 ? d : (r.delayMs > 0 ? r.delayMs + 100000 : 1 << 30);
  }

  final list = [
    for (final r in routes)
      if (r.services.containsKey(id)) r,
  ];
  list.sort((a, b) {
    final s =
        compatRank(b.services[id]!.status) - compatRank(a.services[id]!.status);
    if (s != 0) return s;
    final l = a.lossPct.compareTo(b.lossPct);
    if (l != 0) return l;
    return delay(a).compareTo(delay(b));
  });
  return list;
}

/// The routes overall, best first: working, more services answered, less
/// lost, faster.
List<CompatRoute> rankRoutes(Iterable<CompatRoute> routes) {
  final list = routes.toList();
  list.sort((a, b) {
    if (a.ok != b.ok) return a.ok ? -1 : 1;
    final s = b.answered.compareTo(a.answered);
    if (s != 0) return s;
    final l = a.lossPct.compareTo(b.lossPct);
    if (l != 0) return l;
    int d(CompatRoute r) => r.delayMs > 0 ? r.delayMs : 1 << 30;
    return d(a).compareTo(d(b));
  });
  return list;
}

/// One point of the quality history: when, the average latency of the
/// services that answered (ms, -1 none) and the share that answered (%).
@immutable
class CompatPoint {
  const CompatPoint(this.at, this.avgMs, this.successPct);

  final DateTime at;
  final int avgMs;
  final int successPct;

  Map<String, Object?> toJson() => {
    't': at.toUtc().millisecondsSinceEpoch ~/ 1000,
    'ms': avgMs,
    'ok': successPct,
  };

  static CompatPoint? fromJson(Object? j) {
    if (j is! Map || j['t'] is! num) return null;
    return CompatPoint(
      DateTime.fromMillisecondsSinceEpoch((j['t'] as num).toInt() * 1000),
      _int(j['ms']),
      _int(j['ok'], 0),
    );
  }
}

/// The candidate routes: the connected config first, then the pool's
/// fastest.
@immutable
class CompatCandidate {
  const CompatCandidate(this.uri, {this.name = '', this.country = ''});
  final String uri;
  final String name;
  final String country;
}

Future<List<CompatCandidate>> _defaultCandidates(int n) async {
  final out = <CompatCandidate>[];
  final seen = <String>{};
  final st = PublicEngine.instance.status;
  if (st.running && st.uri.isNotEmpty) {
    out.add(CompatCandidate(st.uri, name: st.name, country: st.country));
    seen.add(st.uri);
  }
  final pool = await PublicTunnel.pool();
  for (final e in pool.fastest) {
    if (out.length >= n) break;
    if (seen.add(e.uri)) {
      out.add(CompatCandidate(e.uri, name: e.name, country: e.country));
    }
  }
  return out;
}

/// What the test is doing, for the progress line.
enum CompatStep { idle, checking, route, alternate, done }

/// The compatibility test's state and runner.
class CompatTester extends ChangeNotifier with WidgetsBindingObserver {
  CompatTester._();

  static final instance = CompatTester._();

  /// The core call; a fake in tests.
  @visibleForTesting
  static Future<String?> Function(String uri, String services, String options)
  runner = PublicTunnel.compatTest;

  /// The candidate routes; a fake in tests.
  @visibleForTesting
  static Future<List<CompatCandidate>> Function(int n) candidates =
      _defaultCandidates;

  // ------------------------------------------------------------ settings

  File? _prefsFile;
  File? _historyFile;
  CompatMode mode = CompatMode.quick;

  /// Low-data mode: few destinations, one route and its alternate.
  bool lowData = false;

  /// Test by itself every 30 minutes while the app is open, and when the
  /// connection drops or slows down.
  bool autoTest = false;

  /// Move to a clearly better route by itself (else it is offered).
  bool autoSwitch = false;

  /// Animations of the panel (on unless the system or the user turns them
  /// off).
  bool animations = true;

  final Set<String> disabled = {};
  final List<CompatServiceDef> custom = [];

  /// Every service, built-in and the user's own, enabled or not.
  List<CompatServiceDef> get allServices => [
    ...compatDefaultServices,
    ...custom,
  ];

  /// The services this run checks.
  List<CompatServiceDef> servicesFor(CompatMode m, {bool? low}) {
    final enabled = [
      for (final s in allServices)
        if (!disabled.contains(s.id)) s,
    ];
    if (low ?? lowData) {
      return enabled.where((s) => s.important).take(5).toList();
    }
    if (m == CompatMode.quick) {
      final imp = enabled.where(
        (s) => s.important || s.group == CompatGroup.custom,
      );
      return imp.toList();
    }
    return enabled;
  }

  // ------------------------------------------------------------- results

  final List<CompatRoute> routes = [];
  final Map<String, CompatStatus> _live = {};
  final Map<String, String> _reasons = {};
  final List<CompatPoint> history = [];
  DateTime? lastRun;
  CompatMode? lastMode;
  bool running = false;
  CompatStep step = CompatStep.idle;
  int stepIndex = 0, stepTotal = 0;

  /// A clearly better route than the connected one, offered to the user
  /// (or taken, with [autoSwitch]).
  CompatRoute? suggestion;

  /// The route taken by itself after the last run ([autoSwitch]).
  CompatRoute? switchedTo;

  /// Results older than this may have changed: the panel says so.
  static const staleAfter = Duration(minutes: 30);

  bool get stale =>
      lastRun != null && DateTime.now().difference(lastRun!) > staleAfter;

  /// A service's state now: testing while it runs, else its best route's.
  CompatStatus statusOf(String id) {
    final live = _live[id];
    if (live != null) return live;
    final best = bestRouteFor(id);
    return best?.services[id]?.status ?? CompatStatus.untested;
  }

  /// Why [id] is not ok: the best route's reason, or the app's own.
  String reasonOf(String id) {
    final best = bestRouteFor(id);
    return best?.services[id]?.reason ?? _reasons[id] ?? '';
  }

  int delayOf(String id) => bestRouteFor(id)?.services[id]?.delayMs ?? -1;

  CompatRoute? bestRouteFor(String id) {
    final r = rankRoutesFor(id, routes);
    return r.isEmpty ? null : r.first;
  }

  /// The routes that carry [id] (ok or slow), best first.
  List<CompatRoute> suitableRoutesFor(String id) => [
    for (final r in rankRoutesFor(id, routes))
      if (compatRank(r.services[id]!.status) >= 2) r,
  ];

  CompatServiceDef? serviceById(String id) =>
      allServices.where((s) => s.id == id).firstOrNull;

  // ---------------------------------------------------------------- run

  Future<void> run({CompatMode? mode}) async {
    if (running) return;
    final m = mode ?? this.mode;
    final low = lowData;
    final services = servicesFor(m, low: low);
    running = true;
    lastMode = m;
    routes.clear();
    _reasons.clear();
    suggestion = null;
    switchedTo = null;
    for (final s in allServices) {
      _live[s.id] = services.contains(s)
          ? CompatStatus.testing
          : CompatStatus.untested;
    }
    step = CompatStep.checking;
    stepIndex = 0;
    stepTotal = 0;
    notifyListeners();
    try {
      final routesMax = low ? 1 : (m == CompatMode.quick ? 3 : 5);
      final cands = await candidates(routesMax + (low ? 1 : 2));
      if (cands.isEmpty) {
        final available = await PublicTunnel.available();
        for (final s in services) {
          _reasons[s.id] = available ? 'no_routes' : 'no_engine';
          _live[s.id] = CompatStatus.unknown;
        }
        return;
      }
      final options = jsonEncode({
        'light': low,
        'dns': m == CompatMode.full && !low,
        'samples': low ? 2 : (m == CompatMode.quick ? 3 : 5),
        'timeout_ms': low ? 6000 : 8000,
      });
      final main = cands.take(routesMax).toList();
      stepTotal = main.length;
      for (var i = 0; i < main.length; i++) {
        step = CompatStep.route;
        stepIndex = i + 1;
        notifyListeners();
        await _testRoute(main[i], i + 1, services, options, low);
      }
      // An alternate route for what failed or could not be judged.
      final weak = [
        for (final s in services)
          if (compatRank(_bestStatus(s.id)) <= 1) s,
      ];
      if (weak.isNotEmpty && cands.length > main.length) {
        step = CompatStep.alternate;
        notifyListeners();
        await _testRoute(
          cands[main.length],
          main.length + 1,
          weak,
          options,
          low,
        );
      }
      for (final s in services) {
        _live.remove(s.id);
        if (bestRouteFor(s.id) == null) {
          _reasons[s.id] ??= 'dest_failed';
          _live[s.id] = CompatStatus.unknown;
        }
      }
    } finally {
      for (final s in services) {
        if (_live[s.id] == CompatStatus.testing) _live.remove(s.id);
      }
      lastRun = DateTime.now();
      running = false;
      step = CompatStep.done;
      _record(services);
      await _maybeSwitch();
      notifyListeners();
    }
  }

  CompatStatus _bestStatus(String id) =>
      bestRouteFor(id)?.services[id]?.status ?? CompatStatus.unknown;

  Future<void> _testRoute(
    CompatCandidate c,
    int index,
    List<CompatServiceDef> services,
    String options,
    bool low,
  ) async {
    String? answer;
    try {
      answer = await runner(
        c.uri,
        jsonEncode([for (final s in services) s.toCore(light: low)]),
        options,
      );
    } on Object {
      answer = null;
    }
    final r = answer == null
        ? null
        : CompatRoute.parse(
            answer,
            index: index,
            uri: c.uri,
            name: c.name,
            country: c.country,
          );
    if (r != null) {
      routes.add(r);
      // Each service shows its best route as soon as one answered for it.
      for (final s in services) {
        if (compatRank(_bestStatus(s.id)) >= 2) _live.remove(s.id);
      }
    }
    notifyListeners();
  }

  // ------------------------------------------------------- after a run

  void _record(List<CompatServiceDef> services) {
    if (services.isEmpty || routes.isEmpty) return;
    var answered = 0, sum = 0, n = 0;
    for (final s in services) {
      final best = bestRouteFor(s.id)?.services[s.id];
      if (best == null) continue;
      if (compatRank(best.status) >= 2) {
        answered++;
        if (best.delayMs > 0) {
          sum += best.delayMs;
          n++;
        }
      }
    }
    history.add(
      CompatPoint(
        lastRun ?? DateTime.now(),
        n == 0 ? -1 : sum ~/ n,
        answered * 100 ~/ services.length,
      ),
    );
    final cutoff = DateTime.now().subtract(const Duration(days: 7));
    history.removeWhere((p) => p.at.isBefore(cutoff));
    while (history.length > 500) {
      history.removeAt(0);
    }
    unawaited(_saveHistory());
  }

  /// The connected route compared with the best: a clearly better one
  /// (more services answer, or as many and a quarter faster) is offered,
  /// or taken with [autoSwitch].
  Future<void> _maybeSwitch() async {
    final st = PublicEngine.instance.status;
    if (!st.connected || routes.length < 2) return;
    final ranked = rankRoutes(routes);
    final best = ranked.first;
    final current = routes.where((r) => r.uri == st.uri).firstOrNull;
    if (current == null || best.uri == current.uri) return;
    final better =
        best.answered > current.answered ||
        (best.answered == current.answered &&
            best.delayMs > 0 &&
            current.delayMs > 0 &&
            best.delayMs * 4 < current.delayMs * 3);
    if (!better) return;
    if (autoSwitch) {
      switchedTo = best;
      try {
        await PublicEngine.instance.connectUri(best.uri);
      } on Object {
        switchedTo = null;
        suggestion = best;
      }
    } else {
      suggestion = best;
    }
  }

  /// A report safe to share: states, latencies and protocols, never a
  /// config link, server address or anything about the user.
  String safeReport({
    required String Function(CompatStatus) statusText,
    required String Function(String reason) reasonText,
  }) {
    final b = StringBuffer()
      ..writeln('NyxonFX $appVersion — compatibility test')
      ..writeln(
        'Time: ${(lastRun ?? DateTime.now()).toUtc().toIso8601String()} · '
        'mode: ${(lastMode ?? mode).name}${lowData ? ' · low data' : ''}',
      )
      ..writeln(
        'VPN: ${PublicEngine.instance.status.connected ? 'connected' : 'off'}',
      )
      ..writeln();
    for (final s in allServices) {
      final st = statusOf(s.id);
      if (st == CompatStatus.untested) continue;
      final best = bestRouteFor(s.id);
      final ms = delayOf(s.id);
      final reason = reasonOf(s.id);
      b.writeln(
        [
          '${s.name}: ${statusText(st)}',
          if (ms > 0) '$ms ms',
          if (best != null) 'route ${best.index}',
          if (st != CompatStatus.ok && reason.isNotEmpty) reasonText(reason),
        ].join(' · '),
      );
    }
    if (routes.isNotEmpty) {
      b
        ..writeln()
        ..writeln('Routes:');
      for (final r in rankRoutes(routes)) {
        b.writeln(
          'Route ${r.index}: ${r.label} · '
          '${r.delayMs > 0 ? '${r.delayMs} ms' : '—'} · loss ${r.lossPct}% · '
          '${r.encryption.split(':').first} · ${r.answered} ok',
        );
      }
    }
    return b.toString().trimRight();
  }

  // -------------------------------------------------------- persistence

  Future<void> load(String dir) async {
    final sep = Platform.pathSeparator;
    _prefsFile = File('$dir${sep}nyx-compat.json');
    _historyFile = File('$dir${sep}nyx-compat-history.json');
    try {
      final j = jsonDecode(await _prefsFile!.readAsString());
      if (j is Map) applyPrefs(j);
    } on Object {
      // Defaults.
    }
    try {
      final j = jsonDecode(await _historyFile!.readAsString());
      if (j is List) {
        history
          ..clear()
          ..addAll(j.map(CompatPoint.fromJson).whereType<CompatPoint>());
      }
    } on Object {
      // No history yet.
    }
    notifyListeners();
  }

  @visibleForTesting
  void applyPrefs(Map<Object?, Object?> j) {
    mode = j['mode'] == 'full' ? CompatMode.full : CompatMode.quick;
    lowData = j['low_data'] == true;
    autoTest = j['auto_test'] == true;
    autoSwitch = j['auto_switch'] == true;
    animations = j['animations'] != false;
    disabled
      ..clear()
      ..addAll(
        (j['disabled'] is List ? j['disabled'] as List : const [])
            .whereType<String>(),
      );
    custom.clear();
    final c = j['custom'];
    if (c is List) {
      for (final e in c) {
        if (e is! Map) continue;
        final s = customService(
          _str(e['name']),
          _str(e['url']),
          id: _str(e['id']),
        );
        if (s != null) custom.add(s);
      }
    }
  }

  Map<String, Object?> prefsJson() => {
    'mode': mode.name,
    'low_data': lowData,
    'auto_test': autoTest,
    'auto_switch': autoSwitch,
    'animations': animations,
    'disabled': disabled.toList()..sort(),
    'custom': [for (final s in custom) s.toJson()],
  };

  Future<void> savePrefs() async {
    notifyListeners();
    _syncAuto();
    try {
      await _prefsFile?.writeAsString(jsonEncode(prefsJson()), flush: true);
    } on FileSystemException {
      // Kept for this run.
    }
  }

  Future<void> _saveHistory() async {
    try {
      await _historyFile?.writeAsString(
        jsonEncode([for (final p in history) p.toJson()]),
        flush: true,
      );
    } on FileSystemException {
      // Kept for this run.
    }
  }

  /// A service of the user's own: a name and an https address. Null when
  /// either is not usable.
  static CompatServiceDef? customService(
    String name,
    String url, {
    String id = '',
  }) {
    final n = name.trim();
    final u = Uri.tryParse(url.trim());
    if (n.isEmpty ||
        n.length > 40 ||
        u == null ||
        !u.isScheme('https') ||
        u.host.isEmpty) {
      return null;
    }
    return CompatServiceDef(
      id: id.isNotEmpty ? id : 'custom-${compatShortId(u.toString())}',
      name: n,
      group: CompatGroup.custom,
      urls: [u.toString()],
    );
  }

  bool addCustom(String name, String url) {
    final s = customService(name, url);
    if (s == null || allServices.any((e) => e.id == s.id)) return false;
    custom.add(s);
    unawaited(savePrefs());
    return true;
  }

  void removeCustom(String id) {
    custom.removeWhere((s) => s.id == id);
    unawaited(savePrefs());
  }

  void setEnabled(String id, bool on) {
    on ? disabled.remove(id) : disabled.add(id);
    unawaited(savePrefs());
  }

  // ------------------------------------------------------- auto testing

  Timer? _every;
  bool _started = false;
  bool _foreground = true;
  bool _wasConnected = false;
  DateTime? _lastAuto;

  /// Starts the automatic tests ([autoTest]): every 30 minutes while the
  /// app is in the foreground, and when the connection drops or slows
  /// down; at most once every 10 minutes, never while hidden.
  void start() {
    if (_started) return;
    _started = true;
    WidgetsBinding.instance.addObserver(this);
    PublicEngine.instance.addListener(_engineChanged);
    _syncAuto();
  }

  void _syncAuto() {
    if (!_started) return;
    _every?.cancel();
    _every = null;
    if (!autoTest) return;
    _every = Timer.periodic(const Duration(minutes: 30), (_) => _auto());
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _foreground = state == AppLifecycleState.resumed;
  }

  void _engineChanged() {
    final st = PublicEngine.instance.status;
    final dropped = _wasConnected && !st.connected && !st.starting;
    final slow = st.connected && st.delayMs > 1500;
    _wasConnected = st.connected;
    if (dropped || slow) _auto();
  }

  void _auto() {
    if (!autoTest || !_foreground || running) return;
    final last = _lastAuto;
    if (last != null &&
        DateTime.now().difference(last) < const Duration(minutes: 10)) {
      return;
    }
    _lastAuto = DateTime.now();
    unawaited(run(mode: CompatMode.quick));
  }

  @visibleForTesting
  void resetForTest() {
    routes.clear();
    _live.clear();
    _reasons.clear();
    history.clear();
    disabled.clear();
    custom.clear();
    lastRun = null;
    lastMode = null;
    running = false;
    suggestion = null;
    switchedTo = null;
    mode = CompatMode.quick;
    lowData = false;
    autoTest = false;
    autoSwitch = false;
    animations = true;
    step = CompatStep.idle;
  }
}
