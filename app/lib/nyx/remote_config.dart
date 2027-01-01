import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:material_ui/material_ui.dart';

import '../app_info.dart';
import '../l10n/app_localizations.dart';
import '../ui/widgets.dart';
import 'nyx_theme.dart';
import 'nyx_widgets.dart';

/// Where the remote config is published (`remote/config.json` in the
/// repository) and its CDN mirror. A build may name others.
const remoteConfigUrl = String.fromEnvironment(
  'REMOTE_CONFIG_URL',
  defaultValue: 'https://raw.githubusercontent.com/nyxonfx/NyxonFX/main/remote/config.json',
);
const remoteConfigMirror = String.fromEnvironment(
  'REMOTE_CONFIG_MIRROR',
  defaultValue:
      'https://cdn.jsdelivr.net/gh/nyxonfx/NyxonFX@main/remote/config.json',
);

/// The email-request relay (docs/relay/email-request-worker) built into
/// the app, used until `emailRequestUrl` in the remote config names the
/// deployed one. The placeholder host means "not deployed yet": the form
/// then offers Telegram instead of sending.
const emailRequestDefaultUrl = String.fromEnvironment(
  'EMAIL_REQUEST_URL',
  defaultValue:
      'https://nyxonfx-email-request.YOUR-SUBDOMAIN.workers.dev/request',
);

/// Whether [url] is a relay address the app may post to: https, not the
/// placeholder.
bool emailRequestUrlUsable(String url) {
  final u = Uri.tryParse(url);
  return u != null &&
      u.isScheme('https') &&
      u.host.isNotEmpty &&
      !url.contains('YOUR-SUBDOMAIN');
}

/// The schema this app reads; a file with another one is ignored.
const remoteConfigSchema = 1;

/// The public-config engine's values from the remote config. Read by the
/// public-config engine (the sing-box branch) through
/// `RemoteConfig.instance.public`; the defaults are the engine's own.
@immutable
class RemotePublic {
  const RemotePublic({
    this.sources = defaultSources,
    this.switchMs = 200,
    this.refreshMin = 45,
    this.perCountry = 8,
  });

  /// Public, community-run subscription lists: the engine's built-in ones
  /// (core/internal/publicbox DefaultSources), which it also fetches from
  /// their CDN copies and GitHub proxies.
  static const defaultSources = [
    'https://raw.githubusercontent.com/MatinGhanbari/v2ray-configs/main/subscriptions/v2ray/super-sub.txt',
    'https://raw.githubusercontent.com/barry-far/V2ray-Config/main/Sub1.txt',
    'https://raw.githubusercontent.com/mahdibland/V2RayAggregator/master/sub/sub_merge.txt',
    'https://raw.githubusercontent.com/MatinGhanbari/v2ray-configs/main/subscriptions/v2ray/all_sub.txt',
    'https://raw.githubusercontent.com/barry-far/V2ray-Config/main/All_Configs_Sub.txt',
    'https://raw.githubusercontent.com/ALIILAPRO/v2rayNG-Config/main/sub.txt',
    'https://raw.githubusercontent.com/MhdiTaheri/V2rayCollector/main/sub/mix',
    'https://raw.githubusercontent.com/mahdibland/V2RayAggregator/master/Eternity.txt',
    'https://raw.githubusercontent.com/roosterkid/openproxylist/main/V2RAY_BASE64.txt',
    'https://raw.githubusercontent.com/Pawdroid/Free-servers/main/sub',
    'https://raw.githubusercontent.com/AriyanMLZM/github-v2ray-configs/main/All/All_Configs_Sub.txt',
  ];

  /// The built-in list before 1.0.27 (defaultSources without its last
  /// source): a remote file that still carries it stands for the built-in
  /// one too.
  static List<String> get previousDefaultSources =>
      defaultSources.sublist(0, defaultSources.length - 1);

  /// The list older remote files carry: taken as the built-in one too, so
  /// such a file does not hold the engine to it.
  static const legacyDefaultSources = [
    'https://raw.githubusercontent.com/mahdibland/V2RayAggregator/master/sub/sub_merge.txt',
    'https://raw.githubusercontent.com/mahdibland/V2RayAggregator/master/Eternity.txt',
    'https://raw.githubusercontent.com/MatinGhanbari/v2ray-configs/main/subscriptions/v2ray/all_sub.txt',
    'https://raw.githubusercontent.com/MatinGhanbari/v2ray-configs/main/subscriptions/v2ray/super-sub.txt',
    'https://raw.githubusercontent.com/ALIILAPRO/v2rayNG-Config/main/sub.txt',
    'https://raw.githubusercontent.com/Pawdroid/Free-servers/main/sub',
    'https://raw.githubusercontent.com/roosterkid/openproxylist/main/V2RAY_BASE64.txt',
    'https://raw.githubusercontent.com/barry-far/V2ray-Config/main/Sub1.txt',
  ];

  /// The switch limit and configs per country older remote files carry:
  /// taken as "the engine's own" (200 ms, 8), not as a choice.
  static const legacySwitchMs = 330, legacyPerCountry = 5;

  final List<String> sources;

  /// A config slower than this (ms) is switched away from.
  final int switchMs;

  /// Minutes between refreshes of the pool.
  final int refreshMin;

  /// The best configs kept per country.
  final int perCountry;

  /// Reads `public`; each value out of range keeps its default.
  static RemotePublic fromJson(Object? j) {
    if (j is! Map<String, Object?>) return const RemotePublic();
    int pick(Object? v, int lo, int hi, int def) =>
        v is int && v >= lo && v <= hi ? v : def;
    final raw = j['sources'];
    final sources = raw is List
        ? [
            for (final s in raw)
              if (s is String &&
                  s.length < 500 &&
                  (Uri.tryParse(s)?.isScheme('https') ?? false))
                s,
          ]
        : const <String>[];
    return RemotePublic(
      sources: sources.isEmpty ? defaultSources : List.unmodifiable(sources),
      switchMs: pick(j['switch_ms'], 50, 5000, 200),
      refreshMin: pick(j['refresh_min'], 5, 1440, 45),
      perCountry: pick(j['per_country'], 1, 50, 8),
    );
  }
}

/// A notice the remote config asks for: a major update, an announcement or
/// maintenance. [key] is remembered once dismissed, so each shows once.
@immutable
class RemoteNotice {
  const RemoteNotice({
    required this.key,
    required this.kind,
    required this.titleFa,
    required this.titleEn,
    required this.bodyFa,
    required this.bodyEn,
    this.url = '',
  });

  final String key;

  /// update, announcement, or maintenance.
  final String kind;
  final String titleFa;
  final String titleEn;
  final String bodyFa;
  final String bodyEn;
  final String url;

  String title(String lang) => lang == 'fa'
      ? (titleFa.isEmpty ? titleEn : titleFa)
      : (titleEn.isEmpty ? titleFa : titleEn);
  String body(String lang) => lang == 'fa'
      ? (bodyFa.isEmpty ? bodyEn : bodyFa)
      : (bodyEn.isEmpty ? bodyFa : bodyEn);
}

/// Whether version [a] ("1.2.3") is newer than [b].
bool versionNewer(String a, String b) {
  List<int> parts(String v) => [
    for (final p in v.trim().replaceFirst(RegExp('^v'), '').split('.'))
      int.tryParse(RegExp(r'^\d+').stringMatch(p) ?? '') ?? 0,
  ];
  final x = parts(a), y = parts(b);
  for (var i = 0; i < 3; i++) {
    final p = i < x.length ? x[i] : 0, q = i < y.length ? y[i] : 0;
    if (p != q) return p > q;
  }
  return false;
}

/// A checked remote config: null when [j] is not one this app reads.
@visibleForTesting
Map<String, Object?>? validRemoteConfig(Object? j) {
  if (j is! Map<String, Object?>) return null;
  if (j['schema'] != remoteConfigSchema) return null;
  for (final k in ['update', 'public', 'announcement', 'maintenance']) {
    final v = j[k];
    if (v != null && v is! Map<String, Object?>) return null;
  }
  return j;
}

/// The notices [config] asks this app (version [current]) to show, those
/// in [seen] left out.
@visibleForTesting
List<RemoteNotice> remoteNotices(
  Map<String, Object?> config,
  String current,
  Set<String> seen,
) {
  String str(Map<String, Object?> m, String k) =>
      m[k] is String ? (m[k]! as String).trim() : '';
  final out = <RemoteNotice>[];
  if (config['maintenance'] case final Map<String, Object?> m) {
    final id = str(m, 'id');
    final n = RemoteNotice(
      key: 'maintenance:$id',
      kind: 'maintenance',
      titleFa: str(m, 'title_fa'),
      titleEn: str(m, 'title_en'),
      bodyFa: str(m, 'message_fa'),
      bodyEn: str(m, 'message_en'),
      url: str(m, 'url'),
    );
    if (id.isNotEmpty && (n.bodyFa.isNotEmpty || n.bodyEn.isNotEmpty)) {
      out.add(n);
    }
  }
  if (config['announcement'] case final Map<String, Object?> a) {
    final id = str(a, 'id');
    final n = RemoteNotice(
      key: 'announcement:$id',
      kind: 'announcement',
      titleFa: str(a, 'title_fa'),
      titleEn: str(a, 'title_en'),
      bodyFa: str(a, 'body_fa'),
      bodyEn: str(a, 'body_en'),
      url: str(a, 'url'),
    );
    if (id.isNotEmpty && (n.bodyFa.isNotEmpty || n.bodyEn.isNotEmpty)) {
      out.add(n);
    }
  }
  if (config['update'] case final Map<String, Object?> u) {
    final latest = str(u, 'latest');
    if (u['major'] == true &&
        latest.isNotEmpty &&
        versionNewer(latest, current)) {
      out.add(
        RemoteNotice(
          key: 'update:$latest',
          kind: 'update',
          titleFa: '',
          titleEn: '',
          bodyFa: str(u, 'notes_fa'),
          bodyEn: str(u, 'notes_en'),
          url: str(u, 'url'),
        ),
      );
    }
  }
  return [
    for (final n in out)
      if (!seen.contains(n.key)) n,
  ];
}

/// The remote config: fetched at start and every few hours from GitHub
/// (jsDelivr when that fails), the last good copy kept in the data folder.
/// Any failure keeps the cached copy or the built-in defaults, silently;
/// nothing here blocks the start or throws.
class RemoteConfig extends ChangeNotifier {
  RemoteConfig._();

  static final instance = RemoteConfig._();

  static const _every = Duration(hours: 4);

  Map<String, Object?> _config = const {};
  RemotePublic _public = const RemotePublic();
  final _seen = <String>{};
  File? _cache;
  File? _seenFile;
  Timer? _timer;
  bool _started = false;

  /// The public-config engine's values (defaults until a good copy came).
  RemotePublic get public => _public;

  /// The email-request relay: `emailRequestUrl` of the remote config when
  /// it is a usable https address, else the built-in one.
  String get emailRequestUrl {
    final v = _config['emailRequestUrl'];
    return v is String && emailRequestUrlUsable(v.trim())
        ? v.trim()
        : emailRequestDefaultUrl;
  }

  /// The whole checked file, for values this build does not know yet.
  Map<String, Object?> get raw => _config;

  /// The notices not dismissed yet.
  List<RemoteNotice> get notices => remoteNotices(_config, appVersion, _seen);

  /// Loads the cached copy, then fetches in the background. Under
  /// `flutter test` only the cache is read.
  Future<void> start(String dataDir) async {
    if (_started) return;
    _started = true;
    final sep = Platform.pathSeparator;
    _cache = File('$dataDir${sep}nyx-remote-config.json');
    _seenFile = File('$dataDir${sep}nyx-remote-seen.json');
    try {
      final seen = jsonDecode(await _seenFile!.readAsString());
      if (seen is List) _seen.addAll(seen.whereType<String>());
    } on Object {
      // None seen yet.
    }
    try {
      _apply(jsonDecode(await _cache!.readAsString()));
    } on Object {
      // No cache: the defaults.
    }
    if (Platform.environment.containsKey('FLUTTER_TEST')) return;
    unawaited(refresh());
    _timer = Timer.periodic(_every, (_) => unawaited(refresh()));
  }

  bool _apply(Object? j) {
    final valid = validRemoteConfig(j);
    if (valid == null) return false;
    _config = valid;
    _public = RemotePublic.fromJson(valid['public']);
    notifyListeners();
    return true;
  }

  /// Fetches the file; true when a good copy came.
  Future<bool> refresh() async {
    for (final url in [remoteConfigUrl, remoteConfigMirror]) {
      try {
        final text = await _fetch(url);
        final j = jsonDecode(text);
        if (_apply(j)) {
          try {
            await _cache?.writeAsString(text, flush: true);
          } on FileSystemException {
            // Kept for this run.
          }
          return true;
        }
      } on Object {
        // The mirror, or the cached copy.
      }
    }
    return false;
  }

  static Future<String> _fetch(String url) async {
    final client = HttpClient()..connectionTimeout = const Duration(seconds: 8);
    try {
      final req = await client
          .getUrl(Uri.parse(url))
          .timeout(const Duration(seconds: 10));
      req.headers.set(HttpHeaders.userAgentHeader, 'NyxonFX/$appVersion');
      final res = await req.close().timeout(const Duration(seconds: 15));
      if (res.statusCode != 200) throw HttpException('${res.statusCode}');
      final bytes = <int>[];
      await for (final chunk in res.timeout(const Duration(seconds: 15))) {
        bytes.addAll(chunk);
        if (bytes.length > 256 * 1024) throw const HttpException('too big');
      }
      return utf8.decode(bytes);
    } finally {
      client.close(force: true);
    }
  }

  /// Remembers [n] as dismissed.
  Future<void> dismiss(RemoteNotice n) async {
    _seen.add(n.key);
    notifyListeners();
    try {
      await _seenFile?.writeAsString(jsonEncode(_seen.toList()), flush: true);
    } on FileSystemException {
      // Shown again next start at worst.
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}

/// Shows the first notice not dismissed yet as a 3D glass dialog; at most
/// one at a time.
bool _showing = false;
Future<void> showRemoteNotice(BuildContext context) async {
  final notices = RemoteConfig.instance.notices;
  if (_showing || notices.isEmpty) return;
  final n = notices.first;
  final l = AppLocalizations.of(context);
  final lang = Localizations.localeOf(context).languageCode;
  final title = switch (n.kind) {
    'update' => n.title(lang).isEmpty ? l.nyxRemoteUpdate : n.title(lang),
    'maintenance' =>
      n.title(lang).isEmpty ? l.nyxRemoteMaintenance : n.title(lang),
    _ => n.title(lang).isEmpty ? l.nyxRemoteNews : n.title(lang),
  };
  final icon = switch (n.kind) {
    'update' => Icons.system_update_rounded,
    'maintenance' => Icons.engineering_rounded,
    _ => Icons.campaign_rounded,
  };
  _showing = true;
  try {
    await showGeneralDialog<void>(
      context: context,
      barrierDismissible: true,
      barrierLabel: MaterialLocalizations.of(context).closeButtonLabel,
      barrierColor: Colors.black54,
      transitionDuration: const Duration(milliseconds: 320),
      transitionBuilder: (context, a, _, child) {
        final t = Curves.easeOutCubic.transform(a.value);
        return Opacity(
          opacity: a.value,
          child: Transform(
            alignment: Alignment.center,
            transform: Matrix4.identity()
              ..setEntry(3, 2, 0.0012)
              ..rotateX((1 - t) * 0.5)
              ..scaleByDouble(0.9 + 0.1 * t, 0.9 + 0.1 * t, 1, 1),
            child: child,
          ),
        );
      },
      pageBuilder: (dialog, _, _) {
        final accent = NyxScope.of(context).accent;
        return NyxScope(
          look: NyxScope.of(context).look,
          child: SafeArea(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(22),
                child: Material(
                  type: MaterialType.transparency,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 460),
                    child: NyxGlass(
                      skew: -0.04,
                      padding: const EdgeInsets.fromLTRB(20, 18, 20, 14),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Icon(icon, size: 40, color: accent),
                          const SizedBox(height: 10),
                          Text(
                            title,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: NyxColors.text,
                              fontSize: 19,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          if (n.body(lang).isNotEmpty) ...[
                            const SizedBox(height: 10),
                            Flexible(
                              child: SingleChildScrollView(
                                child: Text(
                                  n.body(lang),
                                  style: TextStyle(
                                    color: NyxColors.muted,
                                    height: 1.5,
                                  ),
                                ),
                              ),
                            ),
                          ],
                          const SizedBox(height: 16),
                          Row(
                            children: [
                              Expanded(
                                child: NyxButton(
                                  label: l.nyxRemoteLater,
                                  onPressed: () => Navigator.of(dialog).pop(),
                                ),
                              ),
                              if (n.url.startsWith('https://')) ...[
                                const SizedBox(width: 10),
                                Expanded(
                                  child: NyxButton(
                                    filled: true,
                                    icon: n.kind == 'update'
                                        ? Icons.download_rounded
                                        : Icons.open_in_new_rounded,
                                    label: n.kind == 'update'
                                        ? l.nyxRemoteDownload
                                        : l.nyxRemoteOpen,
                                    onPressed: () {
                                      Navigator.of(dialog).pop();
                                      openLink(context, n.url);
                                    },
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  } finally {
    _showing = false;
    await RemoteConfig.instance.dismiss(n);
  }
}
