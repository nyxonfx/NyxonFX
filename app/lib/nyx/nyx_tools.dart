import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../app_settings.dart';
import '../core/android_core.dart';
import '../core/core_controller.dart';
import '../l10n/app_localizations.dart';
import '../ui/bypass_apps_page.dart';
import '../ui/format.dart';
import '../ui/widgets.dart';
import 'nyx_look.dart';
import 'nyx_theme.dart';
import 'nyx_widgets.dart';
import 'public_configs.dart';

/// NyxonFX's own tool settings (ping, auto-update): nyx-prefs.json in the
/// data folder, apart from the core's config and app-settings.json.
class NyxPrefs extends ChangeNotifier {
  NyxPrefs._();

  static final instance = NyxPrefs._();

  static const defaultTestUrl = 'https://www.gstatic.com/generate_204';

  /// The auto-update choices, in minutes; 0 is off.
  static const updateChoices = [0, 5, 15, 30, 60];

  File? _file;

  /// Where a real-delay test goes once public configs can carry traffic.
  /// TODO(nyxonfx): used by the engine's delay test; TCP ping ignores it.
  String testUrl = defaultTestUrl;
  int timeoutMs = 4000;

  /// Minutes between subscription updates while the app is open; 0 off.
  int autoUpdateMinutes = 0;

  /// The user has read and accepted the account notice (shown once before
  /// the first Firefox sign-in).
  bool accountNoticeOk = false;

  /// The launcher icon the user chose (NyxAppIcon's name), or 'auto' to
  /// follow the theme.
  String appIcon = 'nx';

  /// The public engine's settings the user changed in Settings; the remote
  /// config's defaults leave these alone.
  Set<String> publicKeys = {};

  /// Public configs that connected and answered before (newest first):
  /// Smart Activate tries them first.
  List<String> goodConfigs = [];

  /// Rotate exit: minutes between moves to another fast public config
  /// while connected; 0 is off.
  int rotateMinutes = 0;
  static const rotateChoices = [0, 5, 10, 30];

  /// Iran emergency mode: when nothing connects, Smart Activate tries the
  /// anti-filter methods in turn (smart_portal.dart).
  bool emergency = false;

  Future<void> load(String dataDir) async {
    _file = File('$dataDir${Platform.pathSeparator}nyx-prefs.json');
    try {
      final j = jsonDecode(await _file!.readAsString());
      if (j is Map<String, Object?>) {
        if (j['test_url'] case final String u when u.isNotEmpty) testUrl = u;
        if (j['timeout_ms'] case final int t) timeoutMs = t.clamp(500, 20000);
        if (j['auto_update_minutes'] case final int m
            when updateChoices.contains(m)) {
          autoUpdateMinutes = m;
        }
        accountNoticeOk = j['account_notice_ok'] == true;
        if (j['app_icon'] case final String i when i.isNotEmpty) appIcon = i;
        if (j['public_keys'] case final List<Object?> k) {
          publicKeys = k.whereType<String>().toSet();
        }
        if (j['good_configs'] case final List<Object?> g) {
          goodConfigs = g.whereType<String>().take(maxGoodConfigs).toList();
        }
        if (j['rotate_minutes'] case final int m
            when rotateChoices.contains(m)) {
          rotateMinutes = m;
        }
        emergency = j['emergency'] == true;
      }
    } on FileSystemException {
      // Defaults.
    } on FormatException {
      // A torn file: defaults.
    }
    notifyListeners();
  }

  Map<String, Object?> toJson() => {
    'test_url': testUrl,
    'timeout_ms': timeoutMs,
    'auto_update_minutes': autoUpdateMinutes,
    if (accountNoticeOk) 'account_notice_ok': true,
    'app_icon': appIcon,
    if (publicKeys.isNotEmpty) 'public_keys': publicKeys.toList()..sort(),
    if (goodConfigs.isNotEmpty) 'good_configs': goodConfigs,
    if (rotateMinutes != 0) 'rotate_minutes': rotateMinutes,
    if (emergency) 'emergency': true,
  };

  static const maxGoodConfigs = 10;

  /// Puts [uri] first among the saved good configs.
  Future<void> rememberGood(String uri) async {
    if (uri.isEmpty || (goodConfigs.isNotEmpty && goodConfigs.first == uri)) {
      return;
    }
    goodConfigs = [
      uri,
      ...goodConfigs.where((u) => u != uri),
    ].take(maxGoodConfigs).toList();
    await update();
  }

  /// Forgets [uri] (it failed a fresh test).
  Future<void> forgetGood(String uri) async {
    if (!goodConfigs.contains(uri)) return;
    goodConfigs = goodConfigs.where((u) => u != uri).toList();
    await update();
  }

  void fromJson(Map<String, Object?> j) {
    if (j['test_url'] case final String u when u.isNotEmpty) testUrl = u;
    if (j['timeout_ms'] case final int t) timeoutMs = t.clamp(500, 20000);
    if (j['auto_update_minutes'] case final int m
        when updateChoices.contains(m)) {
      autoUpdateMinutes = m;
    }
  }

  /// Remembers that the user set the public engine's [keys] themselves.
  Future<void> markPublicKeys(Iterable<String> keys) async {
    if (publicKeys.containsAll(keys)) return;
    publicKeys = {...publicKeys, ...keys};
    await update();
  }

  Future<void> update({
    String? testUrl,
    int? timeoutMs,
    int? autoUpdateMinutes,
    bool? accountNoticeOk,
    String? appIcon,
    int? rotateMinutes,
    bool? emergency,
  }) async {
    this.rotateMinutes = rotateMinutes ?? this.rotateMinutes;
    this.emergency = emergency ?? this.emergency;
    this.testUrl = testUrl ?? this.testUrl;
    this.timeoutMs = (timeoutMs ?? this.timeoutMs).clamp(500, 20000);
    this.autoUpdateMinutes = autoUpdateMinutes ?? this.autoUpdateMinutes;
    this.accountNoticeOk = accountNoticeOk ?? this.accountNoticeOk;
    this.appIcon = appIcon ?? this.appIcon;
    notifyListeners();
    final f = _file;
    if (f == null) return;
    try {
      await f.parent.create(recursive: true);
      await f.writeAsString(jsonEncode(toJson()), flush: true);
    } on FileSystemException {
      // Kept for this run.
    }
  }
}

String autoUpdateLabel(AppLocalizations l, int minutes) =>
    minutes == 0 ? l.nyxOff : l.nyxEveryMinutes(minutes);

// ------------------------------------------------------------ clean IP

/// Cloudflare's published IPv4 ranges (https://www.cloudflare.com/ips-v4).
const cloudflareRanges = [
  '173.245.48.0/20',
  '103.21.244.0/22',
  '103.22.200.0/22',
  '103.31.4.0/22',
  '141.101.64.0/18',
  '108.162.192.0/18',
  '190.93.240.0/20',
  '188.114.96.0/20',
  '197.234.240.0/22',
  '198.41.128.0/17',
  '162.158.0.0/15',
  '104.16.0.0/13',
  '104.24.0.0/14',
  '172.64.0.0/13',
  '131.0.72.0/22',
];

/// [count] random addresses from [ranges], each range weighted by size.
List<String> sampleAddresses(
  List<String> ranges,
  int count, {
  math.Random? random,
}) {
  final r = random ?? math.Random();
  final blocks = <(int, int)>[];
  var total = 0;
  for (final cidr in ranges) {
    final parts = cidr.split('/');
    final ip = parts[0].split('.').map(int.parse).toList();
    final bits = int.parse(parts[1]);
    final base = (ip[0] << 24) | (ip[1] << 16) | (ip[2] << 8) | ip[3];
    final size = 1 << (32 - bits);
    blocks.add((base, size));
    total += size;
  }
  final out = <String>{};
  while (out.length < count) {
    var pick = r.nextInt(total);
    for (final (base, size) in blocks) {
      if (pick < size) {
        // Not the network or broadcast address of a /24.
        final a = base + pick;
        if ((a & 0xff) == 0 || (a & 0xff) == 255) break;
        out.add(
          '${a >> 24 & 0xff}.${a >> 16 & 0xff}.${a >> 8 & 0xff}.${a & 0xff}',
        );
        break;
      }
      pick -= size;
    }
  }
  return out.toList();
}

/// Scans Cloudflare addresses for the quickest TCP connection on port 443
/// from this network. Socket I/O is asynchronous, so the scan never holds
/// the UI; [cancel] stops it between connections.
class CleanIpScan extends ChangeNotifier {
  final results = <(String, int)>[];
  int tried = 0;
  int total = 0;
  bool running = false;
  bool _cancelled = false;

  Future<void> start({
    int count = 300,
    int parallel = 24,
    int timeoutMs = 1500,
  }) async {
    if (running) return;
    running = true;
    _cancelled = false;
    results.clear();
    tried = 0;
    final queue = sampleAddresses(cloudflareRanges, count);
    total = queue.length;
    notifyListeners();
    Future<void> worker() async {
      while (queue.isNotEmpty && !_cancelled) {
        final ip = queue.removeLast();
        final ms = await tcpPing(
          ip,
          443,
          timeout: Duration(milliseconds: timeoutMs),
        );
        tried++;
        if (ms >= 0) {
          results
            ..add((ip, ms))
            ..sort((a, b) => a.$2.compareTo(b.$2));
          if (results.length > 20) results.removeLast();
        }
        notifyListeners();
      }
    }

    await Future.wait([for (var i = 0; i < parallel; i++) worker()]);
    running = false;
    notifyListeners();
  }

  void cancel() {
    _cancelled = true;
    notifyListeners();
  }

  @override
  void dispose() {
    _cancelled = true;
    super.dispose();
  }
}

/// The clean IP scanner page: scan, the quickest addresses, copy one or
/// put it in the chosen config.
class CleanIpPage extends StatefulWidget {
  const CleanIpPage({super.key, required this.store});

  final PublicConfigStore store;

  @override
  State<CleanIpPage> createState() => _CleanIpPageState();
}

class _CleanIpPageState extends State<CleanIpPage> {
  final _scan = CleanIpScan();

  @override
  void dispose() {
    _scan.dispose();
    super.dispose();
  }

  Future<void> _apply(String ip) async {
    final l = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final c = widget.store.selected;
    final ok = c != null && await widget.store.replaceHost(c, ip);
    messenger.showSnackBar(
      SnackBar(content: Text(ok ? l.nyxIpApplied(c.name) : l.nyxIpNotApplied)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final accent = NyxScope.of(context).accent;
    return ListenableBuilder(
      listenable: _scan,
      builder: (context, _) => ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
        children: [
          Text(
            l.nyxCleanIpHint,
            style: const TextStyle(color: NyxColors.muted),
          ),
          const SizedBox(height: 14),
          NyxButton(
            filled: !_scan.running,
            icon: _scan.running ? Icons.stop_rounded : Icons.radar_rounded,
            label: _scan.running ? l.nyxStop : l.nyxStartScan,
            onPressed: _scan.running ? _scan.cancel : () => _scan.start(),
          ),
          if (_scan.total > 0) ...[
            const SizedBox(height: 12),
            LinearProgressIndicator(
              value: _scan.total == 0 ? 0 : _scan.tried / _scan.total,
              color: accent,
              backgroundColor: Colors.white.withValues(alpha: 0.1),
            ),
            const SizedBox(height: 6),
            Text(
              ltr('${_scan.tried} / ${_scan.total}'),
              textAlign: TextAlign.center,
              style: const TextStyle(color: NyxColors.muted, fontSize: 12),
            ),
          ],
          const SizedBox(height: 12),
          for (final (ip, ms) in _scan.results)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: NyxGlass(
                skew: -0.06,
                tilt: false,
                glow: 0.4,
                padding: const EdgeInsets.fromLTRB(14, 4, 4, 4),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        ip,
                        textDirection: TextDirection.ltr,
                        style: const TextStyle(
                          color: NyxColors.text,
                          fontWeight: FontWeight.w600,
                          fontFamily: 'Inter',
                        ),
                      ),
                    ),
                    Text(
                      l.nyxMs(ms),
                      style: TextStyle(
                        color: accent,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    IconButton(
                      tooltip: l.nyxCopy,
                      icon: const Icon(Icons.copy_rounded, size: 20),
                      onPressed: () async {
                        await Clipboard.setData(ClipboardData(text: ip));
                        if (context.mounted) {
                          ScaffoldMessenger.of(
                            context,
                          ).showSnackBar(SnackBar(content: Text(l.nyxCopied)));
                        }
                      },
                    ),
                    IconButton(
                      tooltip: l.nyxApplyToConfig,
                      icon: const Icon(Icons.input_rounded, size: 20),
                      onPressed: widget.store.selected == null
                          ? null
                          : () => _apply(ip),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

// --------------------------------------------------------------- Iran

/// Common Iranian apps that should go directly, not through the VPN: by
/// package name, or a prefix ending in ".". The user edits the result in
/// the per-app list. Upstream's own region list (the core's, for the
/// routing region "ir") is checked as well (CoreService.suggest).
const iranianAppPresets = [
  'ir.mservices.market', // Myket
  'com.farsitel.bazaar', // Cafe Bazaar
  'ir.divar',
  'com.snapp.', // Snapp, Snapp Food, ...
  'cab.snapp.',
  'ir.mci.ecareapp', // MyMCI
  'ir.mtn.irancell', // MyIrancell
  'com.myirancell',
  'ir.resaneh1.iptv', // Rubika
  'ir.eitaa.messenger', // Eitaa
  'ir.nasim', // Bale
  'ai.bale.',
  'com.tapsi.', // Tapsi
  'taxi.tap30.',
  'ir.digikala',
  'com.digikala.',
  'ir.shaparak.', // Shaparak payments
  'com.sibche.aspardproject.app', // Asan Pardakht
  'com.ada.', // Ada (Sadad)
  'ir.bmi.', // Bank Melli
  'com.bpm.', // Bank Pasargad
  'com.samanpr.', // Saman Bank
  'mob.banking.', // Mellat
  'com.tosantechno.', // Tejarat / Refah mobile banks
  'ir.ayandehbank.',
  'ir.tejaratbank.',
  'com.parsian.',
  'ir.bankmellat.',
  'ir.mellatbank.',
  'com.mydigipay.', // Digipay
  'ir.efarda.', // Hamrah-e Aval services
  'ir.',
];

bool matchesPreset(String package) => iranianAppPresets.any(
  (p) => p.endsWith('.') ? package.startsWith(p) : package == p,
);

/// Bypass Iran: the core sends Iran's sites and addresses directly
/// (routing region "ir", upstream's), and the phone's Iranian apps skip the
/// VPN (the per-app bypass list, upstream's). Answers how many apps were
/// added to the bypass list.
Future<int> applyIranBypass(CoreController core) async {
  await core.editSettings((config) {
    final routing = switch (config['routing']) {
      final Map<String, Object?> m => m,
      _ => config['routing'] = <String, Object?>{},
    };
    routing['enabled'] = true;
    routing['region'] = 'ir';
  });
  if (!Platform.isAndroid) return 0;
  final apps = await AndroidCore.installedApps();
  final r = await AndroidCore.appRouting();
  // All apps but the bypassed ones use the VPN.
  r.onlyChosen = false;
  var added = 0;
  for (final app in apps) {
    if (matchesPreset(app.package) && !r.bypass.contains(app.package)) {
      r.bypass.add(app.package);
      r.declined.remove(app.package);
      added++;
    }
  }
  added += r.checkSuggested(apps.map((a) => a.package));
  await AndroidCore.setAppRouting(r, apply: true);
  await AndroidCore.setRoutingEnabled(true);
  await AndroidCore.loadRouting();
  return added;
}

Future<void> turnOffIranBypass(CoreController core) =>
    core.editSettings((config) {
      final routing = config['routing'];
      if (routing is Map<String, Object?> && routing['region'] == 'ir') {
        routing['enabled'] = false;
      }
    });

/// The per-app list (upstream's page).
Widget perAppPage() => const BypassAppsPage();

// --------------------------------------------------------- connection

/// The connection type: the whole phone (VPN), selected apps (VPN), or
/// proxy only, as upstream's mode switch sets them.
Future<void> setConnectionType(BuildContext context, String type) async {
  if (type == 'proxy') {
    await runShowingErrors(context, () => AndroidCore.setMode('proxy'));
    return;
  }
  if (AndroidCore.mode.value != 'vpn') {
    await runShowingErrors(context, () => AndroidCore.setMode('vpn'));
  }
  if (!context.mounted) return;
  if (type == 'selected') {
    await runShowingErrors(context, () async => AndroidCore.onlySelectedApps());
  } else {
    // All apps: the bypass list still applies (Bypass Iran), as upstream.
    final r = await AndroidCore.appRouting();
    if (r.onlyChosen) {
      r.onlyChosen = false;
      await AndroidCore.setAppRouting(r, apply: true);
    }
    await AndroidCore.setRoutingEnabled(r.bypass.isNotEmpty);
    await AndroidCore.loadRouting();
  }
}

String connectionType() {
  if (AndroidCore.mode.value == 'proxy') return 'proxy';
  return AndroidCore.appRoutingMode.value == 'selected' ? 'selected' : 'vpn';
}

// ------------------------------------------------------------- backup

/// NyxonFX's own data as one JSON text: the look, the tool settings, the
/// public configs and subscriptions. The VPN settings and Firefox accounts
/// have upstream's backup (Accounts › more).
String exportNyxData(AppSettings settings, PublicConfigStore store) =>
    const JsonEncoder.withIndent('  ').convert({
      'nyxonfx_backup': 1,
      'look': settings.look.toJson(),
      'prefs': NyxPrefs.instance.toJson(),
      'configs': store.toJson(),
    });

/// Restores what [exportNyxData] wrote; false when [text] is not one.
Future<bool> importNyxData(
  String text,
  AppSettings settings,
  PublicConfigStore store,
) async {
  final Object? j;
  try {
    j = jsonDecode(text);
  } on FormatException {
    return false;
  }
  if (j is! Map<String, Object?> || j['nyxonfx_backup'] != 1) return false;
  settings.update(look: NyxLook.fromJson(j['look']));
  if (j['prefs'] case final Map<String, Object?> p) {
    NyxPrefs.instance.fromJson(p);
    await NyxPrefs.instance.update();
  }
  if (j['configs'] case final Map<String, Object?> c) {
    final links = [
      for (final x in (c['configs'] as List<Object?>? ?? const []))
        if (x is Map<String, Object?> && x['uri'] is String)
          x['uri']! as String,
    ];
    final subs = [
      for (final x in (c['subscriptions'] as List<Object?>? ?? const []))
        if (x is Map<String, Object?> && x['url'] is String)
          x['url']! as String,
    ];
    if (links.isNotEmpty) await store.import(links.join('\n'));
    for (final url in subs) {
      try {
        await store.import(url);
      } on Exception {
        // Offline: the configs above are back; the subscription can be
        // added again later.
      }
    }
  }
  return true;
}
