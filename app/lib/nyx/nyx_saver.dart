import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import '../ui/format.dart';
import 'nyx_accordion.dart' show NyxSubHeader;
import 'nyx_theme.dart';
import 'nyx_widgets.dart';

/// NyxonFX Data Saver, the Firefox front hop, WireGuard files and the
/// sign-up pages' proxy, in the Go core (core/mobile/saver.go, fronthop.go,
/// public.go, signup_proxy.go) through the Android app's channel nyx/saver
/// (NyxSaver.kt). Every call is safe off Android and on a build without the
/// channel: it answers null or "nothing happened".
abstract final class NyxSaverApi {
  static const _channel = MethodChannel('nyx/saver');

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

  static Map<String, Object?> _object(String? s) {
    if (s == null) return const {};
    try {
      final j = jsonDecode(s);
      return j is Map<String, Object?> ? j : const {};
    } on FormatException {
      return const {};
    }
  }

  static Future<Map<String, Object?>> settings() async =>
      _object(await _call<String>('settings'));

  static Future<Map<String, Object?>> setSettings(
    Map<String, Object?> changes,
  ) async => _object(
    await _call<String>('setSettings', {'json': jsonEncode(changes)}),
  );

  static Future<SaverSummary?> usage() async {
    final s = await _call<String>('usage');
    return s == null ? null : SaverSummary.parse(_object(s));
  }

  static Future<void> resetUsage() => _call<bool>('resetUsage');

  /// {"mode": auto|relay|warp|public, "active": relay|warp|public}.
  static Future<Map<String, Object?>> frontHop() async =>
      _object(await _call<String>('frontHop'));

  /// True when the Firefox engine runs and must restart to apply [mode].
  static Future<bool> setFrontHop(String mode) async =>
      await _call<bool>('setFrontHop', {'mode': mode}) ?? false;

  static Future<bool> wireGuardSupported() async =>
      await _call<bool>('wireguardSupported') ?? false;

  /// The wg:// link of a WireGuard .conf; throws its reason when the core
  /// cannot read it, null without the engine.
  static Future<String?> wireGuardLink(String conf, String name) async {
    if (!Platform.isAndroid) return null;
    try {
      return await _channel.invokeMethod<String>('wireguardLink', {
        'conf': conf,
        'name': name,
      });
    } on MissingPluginException {
      return null;
    }
  }

  /// The sign-up pages' proxy ("127.0.0.1:port"), or null when no public
  /// config can carry it.
  static Future<String?> signupProxyOpen() async {
    final a = await _call<String>('signupProxyOpen');
    return a == null || a.isEmpty ? null : a;
  }

  static Future<void> signupProxyClose() => _call<bool>('signupProxyClose');
}

/// Bytes up and down.
class SaverBytes {
  const SaverBytes(this.up, this.down);
  final int up;
  final int down;
  int get total => up + down;

  static SaverBytes parse(Object? j) => j is Map
      ? SaverBytes(
          (j['up'] as num?)?.toInt() ?? 0,
          (j['down'] as num?)?.toInt() ?? 0,
        )
      : const SaverBytes(0, 0);
}

/// A day's or a month's use: through the tunnel (international) and
/// direct (domestic), with the estimate of what the direct bytes saved.
class SaverPeriod {
  const SaverPeriod(this.tunnel, this.direct, this.saved);
  final SaverBytes tunnel;
  final SaverBytes direct;
  final int saved;

  static SaverPeriod parse(Object? j) => j is Map
      ? SaverPeriod(
          SaverBytes.parse(j['tunnel']),
          SaverBytes.parse(j['direct']),
          (j['saved_bytes'] as num?)?.toInt() ?? 0,
        )
      : const SaverPeriod(SaverBytes(0, 0), SaverBytes(0, 0), 0);
}

class SaverSummary {
  const SaverSummary(this.today, this.month);
  final SaverPeriod today;
  final SaverPeriod month;

  static SaverSummary parse(Map<String, Object?> j) => SaverSummary(
    SaverPeriod.parse(j['today']),
    SaverPeriod.parse(j['month']),
  );
}

/// 1.2 GB, 340 MB, 12 KB.
String saverBytes(int b) {
  const units = ['B', 'KB', 'MB', 'GB', 'TB'];
  var v = b.toDouble();
  var i = 0;
  while (v >= 1024 && i < units.length - 1) {
    v /= 1024;
    i++;
  }
  final text = v >= 100 || i == 0 ? v.toStringAsFixed(0) : v.toStringAsFixed(1);
  return '$text ${units[i]}';
}

/// Settings › Servers: Data Saver (off by default) and the Firefox front
/// hop (Relay by default), Android only.
class DataSaverSettingsGroup extends StatefulWidget {
  const DataSaverSettingsGroup({super.key});

  @override
  State<DataSaverSettingsGroup> createState() => _DataSaverSettingsGroupState();
}

class _DataSaverSettingsGroupState extends State<DataSaverSettingsGroup> {
  bool _enabled = false;
  bool _heavy = false;
  String _hop = 'relay';

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final s = await NyxSaverApi.settings();
    final h = await NyxSaverApi.frontHop();
    if (!mounted) return;
    setState(() {
      _enabled = s['enabled'] == true;
      _heavy = s['heavy_apps'] == true;
      final mode = h['mode'];
      if (mode is String) _hop = mode;
    });
  }

  Future<void> _set(Map<String, Object?> changes) async {
    final s = await NyxSaverApi.setSettings(changes);
    if (!mounted) return;
    setState(() {
      _enabled = s['enabled'] == true;
      _heavy = s['heavy_apps'] == true;
    });
  }

  String _hopLabel(AppLocalizations l, String m) => switch (m) {
    'auto' => l.nyxHopAuto,
    'warp' => l.nyxHopWarp,
    'public' => l.nyxHopPublic,
    _ => l.nyxHopRelay,
  };

  Future<void> _pickHop() async {
    final l = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final picked = await showDialog<String>(
      context: context,
      builder: (dialog) => SimpleDialog(
        title: Text(l.nyxFrontHop),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 8),
            child: Text(
              l.nyxFrontHopHint,
              style: const TextStyle(color: NyxColors.muted, fontSize: 13),
            ),
          ),
          for (final (m, hint) in [
            ('auto', l.nyxHopAutoHint),
            ('relay', l.nyxHopRelayHint),
            ('warp', l.nyxHopWarpHint),
            ('public', l.nyxHopPublicHint),
          ])
            ListTile(
              leading: Icon(
                m == _hop
                    ? Icons.radio_button_checked_rounded
                    : Icons.radio_button_off_rounded,
              ),
              title: Text(_hopLabel(l, m)),
              subtitle: Text(hint),
              onTap: () => Navigator.of(dialog).pop(m),
            ),
        ],
      ),
    );
    if (picked == null || picked == _hop) return;
    final restart = await NyxSaverApi.setFrontHop(picked);
    if (!mounted) return;
    setState(() => _hop = picked);
    messenger.showSnackBar(
      SnackBar(
        content: Text(restart ? l.nyxFrontHopRestart : l.nyxFrontHopSaved),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        NyxSubHeader(l.nyxDataSaver),
        NyxRow(
          icon: Icons.savings_outlined,
          title: l.nyxDataSaver,
          subtitle: l.nyxDataSaverHint,
          toggle: _enabled,
          onToggle: (v) => _set({'enabled': v}),
        ),
        if (_enabled)
          NyxRow(
            icon: Icons.cloud_sync_outlined,
            title: l.nyxDataSaverHeavy,
            subtitle: l.nyxDataSaverHeavyHint,
            toggle: _heavy,
            onToggle: (v) => _set({'heavy_apps': v}),
          ),
        NyxRow(
          icon: Icons.restart_alt_rounded,
          title: l.nyxDataSaverReset,
          onTap: () async {
            await NyxSaverApi.resetUsage();
            if (context.mounted) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(l.nyxDataSaverResetDone)));
            }
          },
        ),
        NyxSubHeader(l.nyxFrontHop),
        NyxRow(
          icon: Icons.alt_route_rounded,
          title: l.nyxFrontHop,
          value: _hopLabel(l, _hop),
          onTap: _pickHop,
        ),
      ],
    );
  }
}

/// The home's usage card: domestic (direct) and international (tunnel)
/// bytes today and this month, and the saved estimate with its caveat.
/// Polls while it is on screen.
class DataSaverCard extends StatefulWidget {
  const DataSaverCard({super.key});

  @override
  State<DataSaverCard> createState() => _DataSaverCardState();
}

class _DataSaverCardState extends State<DataSaverCard> {
  SaverSummary? _sum;
  bool _enabled = false;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    if (!Platform.isAndroid) return;
    _poll();
    _timer = Timer.periodic(const Duration(seconds: 30), (_) => _poll());
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Future<void> _poll() async {
    final s = await NyxSaverApi.settings();
    final u = await NyxSaverApi.usage();
    if (!mounted) return;
    setState(() {
      _enabled = s['enabled'] == true;
      _sum = u;
    });
  }

  @override
  Widget build(BuildContext context) {
    final sum = _sum;
    if (sum == null) return const SizedBox.shrink();
    final l = AppLocalizations.of(context);
    final accent = NyxScope.of(context).accent;
    Widget cell(String label, int bytes, Color color) => Expanded(
      child: Column(
        children: [
          Text(
            ltr(saverBytes(bytes)),
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w700,
              color: color,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(color: NyxColors.muted, fontSize: 12),
          ),
        ],
      ),
    );
    final m = sum.month;
    return Padding(
      padding: const EdgeInsets.only(top: 14),
      child: NyxGlass(
        skew: -0.04,
        bevel: 0.5,
        glow: 0.5,
        padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Icon(Icons.savings_outlined, color: accent, size: 20),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    l.nyxUsageMonth,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      color: NyxColors.text,
                    ),
                  ),
                ),
                Text(
                  _enabled ? l.nyxDataSaverOn : l.nyxDataSaverOff,
                  style: TextStyle(
                    color: _enabled ? NyxColors.good : NyxColors.muted,
                    fontSize: 12.5,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                cell(l.nyxUsageDomestic, m.direct.total, NyxColors.good),
                cell(l.nyxUsageInternational, m.tunnel.total, NyxColors.text),
                cell(
                  l.nyxUsageSaved,
                  m.saved,
                  m.saved > 0 ? accent : NyxColors.muted,
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              l.nyxUsageCaveat,
              style: const TextStyle(color: NyxColors.muted, fontSize: 11.5),
            ),
          ],
        ),
      ),
    );
  }
}
