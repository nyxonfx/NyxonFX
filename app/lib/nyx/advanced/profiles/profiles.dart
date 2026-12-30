import 'dart:io';

import 'package:material_ui/material_ui.dart';

import '../../../core/core_controller.dart';
import '../../../l10n/app_localizations.dart';
import '../../nyx_saver.dart';
import '../../nyx_theme.dart';
import '../../nyx_tools.dart';
import '../../nyx_widgets.dart';
import '../../public_tunnel.dart';
import '../advanced_prefs.dart';

/// One tap, a bundle of the settings the app already has: DNS, TLS
/// fragmentation, WARP, Iranian sites direct, the connection type and the
/// public configs' switch thresholds. Nothing new is invented here.
enum NyxProfile {
  privacy('privacy'),
  speed('speed'),
  streaming('streaming'),
  gaming('gaming');

  const NyxProfile(this.id);

  final String id;

  static NyxProfile? byId(String id) =>
      values.where((p) => p.id == id).firstOrNull;
}

/// What a profile sets. Pure data, for tests.
@immutable
class ProfileBundle {
  const ProfileBundle({
    required this.dns,
    required this.helloSplit,
    required this.warp,
    required this.iranDirect,
    required this.connectionType,
    required this.publicEngine,
  });

  /// The core's DNS servers (`dns.servers`), as Settings › DNS's presets.
  final List<String> dns;

  /// `network.hello_split`: off, auto, first-byte, sni, record.
  final String helloSplit;

  /// WARP as the automatic fallback (`warp_enabled`, not always, not only).
  final bool warp;

  /// Iranian sites direct (routing region ir + Data Saver).
  final bool iranDirect;

  /// vpn (whole device), selected, proxy; null leaves the user's own
  /// (Smart split's app list keeps working with the other profiles).
  final String? connectionType;

  /// The public configs' engine settings (nyx-public-settings.json).
  final Map<String, Object> publicEngine;
}

const _quad9 = [
  'https://9.9.9.9/dns-query',
  'https://149.112.112.112/dns-query',
];
const _cloudflare = ['https://1.1.1.1/dns-query', 'https://1.0.0.1/dns-query'];

ProfileBundle bundleOf(NyxProfile p) => switch (p) {
  // Everything through the tunnel, a no-logs resolver, no extra party.
  NyxProfile.privacy => const ProfileBundle(
    dns: _quad9,
    helloSplit: 'auto',
    warp: false,
    iranDirect: false,
    connectionType: 'vpn',
    publicEngine: {'auto_switch': true, 'max_delay_ms': 400},
  ),
  // Domestic sites direct, the fastest resolver, quick switches.
  NyxProfile.speed => const ProfileBundle(
    dns: _cloudflare,
    helloSplit: 'auto',
    warp: true,
    iranDirect: true,
    connectionType: null,
    publicEngine: {
      'auto_switch': true,
      'max_delay_ms': 200,
      'slow_checks': 3,
      'fail_checks': 2,
    },
  ),
  // Steady over fast: a config is kept through short slow spells, so a
  // video does not stall on a switch.
  NyxProfile.streaming => const ProfileBundle(
    dns: _cloudflare,
    helloSplit: 'auto',
    warp: true,
    iranDirect: true,
    connectionType: null,
    publicEngine: {
      'auto_switch': true,
      'max_delay_ms': 600,
      'slow_checks': 6,
      'fail_checks': 3,
      'cooldown_sec': 180,
    },
  ),
  // Low delay first: a config over 150 ms is left soon.
  NyxProfile.gaming => const ProfileBundle(
    dns: _cloudflare,
    helloSplit: 'auto',
    warp: true,
    iranDirect: true,
    connectionType: null,
    publicEngine: {
      'auto_switch': true,
      'max_delay_ms': 150,
      'slow_checks': 2,
      'fail_checks': 2,
      'cooldown_sec': 45,
    },
  ),
};

/// Whether the core's [config] and the engine's [engine] settings still
/// hold what [b] set (the user may have changed one since).
bool bundleMatches(
  ProfileBundle b,
  Map<String, Object?> config,
  Map<String, Object?> engine,
) {
  Object? at(List<String> path) {
    Object? v = config;
    for (final k in path) {
      if (v is! Map) return null;
      v = v[k];
    }
    return v;
  }

  final dns = [
    for (final s in (at(['dns', 'servers']) as List<Object?>? ?? const []))
      '$s',
  ];
  final split = '${at(['network', 'hello_split']) ?? ''}';
  final iran =
      at(['routing', 'enabled']) == true && at(['routing', 'region']) == 'ir';
  if (dns.join(',') != b.dns.join(',')) return false;
  if ((split.isEmpty ? 'auto' : split) != b.helloSplit) return false;
  if ((at(['network', 'warp_enabled']) == true) != b.warp) return false;
  if (iran != b.iranDirect) return false;
  if (engine.isNotEmpty) {
    for (final e in b.publicEngine.entries) {
      if (engine[e.key] != e.value) return false;
    }
  }
  return true;
}

/// Applies [p]: the core's settings in one save, then Iranian sites
/// direct, the connection type (Android) and the public engine.
Future<void> applyProfile(
  BuildContext context,
  CoreController core,
  NyxProfile p,
) async {
  final b = bundleOf(p);
  await core.editSettings((config) {
    Map<String, Object?> sub(String k) => switch (config[k]) {
      final Map<String, Object?> m => m,
      _ => config[k] = <String, Object?>{},
    };
    sub('dns')['servers'] = b.dns;
    final net = sub('network');
    net['hello_split'] = b.helloSplit;
    net['warp_enabled'] = b.warp;
    net['warp_always'] = false;
    net['warp_only'] = false;
  });
  if (b.iranDirect) {
    await applyIranBypass(core);
  } else {
    await turnOffIranBypass(core);
  }
  await NyxSaverApi.setSettings({'enabled': b.iranDirect});
  final type = b.connectionType;
  if (type != null && Platform.isAndroid && context.mounted) {
    await setConnectionType(context, type);
  }
  if (await PublicTunnel.available()) {
    await PublicTunnel.setSettings(b.publicEngine);
    await NyxPrefs.instance.markPublicKeys(b.publicEngine.keys);
  }
  await AdvancedPrefs.instance.edit((x) => x.activeProfile = p.id);
}

/// Settings › Advanced features › One-click profiles.
class ProfilesPage extends StatefulWidget {
  const ProfilesPage({super.key, required this.core});

  final CoreController core;

  @override
  State<ProfilesPage> createState() => _ProfilesPageState();
}

class _ProfilesPageState extends State<ProfilesPage> {
  /// The active profile still matches the settings; null while unknown.
  bool? _intact;
  NyxProfile? _busy;

  @override
  void initState() {
    super.initState();
    _check();
  }

  Future<void> _check() async {
    final active = NyxProfile.byId(AdvancedPrefs.instance.activeProfile);
    if (active == null) return;
    try {
      final config = await widget.core.settings();
      final engine = await PublicTunnel.settings();
      if (mounted) {
        setState(
          () => _intact = bundleMatches(bundleOf(active), config, engine),
        );
      }
    } on Object {
      // The core is not there: shown as applied.
    }
  }

  Future<void> _apply(AppLocalizations l, NyxProfile p) async {
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _busy = p);
    try {
      await applyProfile(context, widget.core, p);
      messenger.showSnackBar(
        SnackBar(content: Text(l.nyxAdvProfileApplied(_name(l, p)))),
      );
      _intact = true;
    } on Object catch (e) {
      messenger.showSnackBar(SnackBar(content: Text('$e')));
    }
    if (mounted) setState(() => _busy = null);
  }

  static String _name(AppLocalizations l, NyxProfile p) => switch (p) {
    NyxProfile.privacy => l.nyxAdvProfilePrivacy,
    NyxProfile.speed => l.nyxAdvProfileSpeed,
    NyxProfile.streaming => l.nyxAdvProfileStreaming,
    NyxProfile.gaming => l.nyxAdvProfileGaming,
  };

  static String _hint(AppLocalizations l, NyxProfile p) => switch (p) {
    NyxProfile.privacy => l.nyxAdvProfilePrivacyHint,
    NyxProfile.speed => l.nyxAdvProfileSpeedHint,
    NyxProfile.streaming => l.nyxAdvProfileStreamingHint,
    NyxProfile.gaming => l.nyxAdvProfileGamingHint,
  };

  static IconData _icon(NyxProfile p) => switch (p) {
    NyxProfile.privacy => Icons.shield_moon_outlined,
    NyxProfile.speed => Icons.rocket_launch_outlined,
    NyxProfile.streaming => Icons.live_tv_rounded,
    NyxProfile.gaming => Icons.sports_esports_outlined,
  };

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final accent = NyxScope.of(context).accent;
    final active = AdvancedPrefs.instance.activeProfile;
    final muted = TextStyle(color: NyxColors.muted, fontSize: 12.5);
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
      children: [
        for (final p in NyxProfile.values)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: NyxGlass(
              skew: -0.03,
              tilt: false,
              selected: active == p.id,
              color: accent,
              onTap: _busy == null ? () => _apply(l, p) : null,
              child: Row(
                children: [
                  Icon(_icon(p), color: accent, size: 30),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Flexible(
                              child: Text(
                                _name(l, p),
                                style: TextStyle(
                                  color: NyxColors.text,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                            if (active == p.id) ...[
                              const SizedBox(width: 8),
                              Text(
                                _intact == false
                                    ? l.nyxAdvProfileChanged
                                    : l.nyxAdvProfileActive,
                                style: TextStyle(
                                  color: _intact == false
                                      ? NyxColors.muted
                                      : accent,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(_hint(l, p), style: muted),
                      ],
                    ),
                  ),
                  if (_busy == p)
                    const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                ],
              ),
            ),
          ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6),
          child: Text(l.nyxAdvProfileNote, style: muted),
        ),
      ],
    );
  }
}
