import 'package:material_ui/material_ui.dart';

import '../../../core/core_controller.dart';
import '../../../l10n/app_localizations.dart';
import '../../nyx_theme.dart';
import '../../nyx_widgets.dart';
import '../../public_tunnel.dart';
import '../advanced_prefs.dart';

/// The Firefox engine's settings Stealth mode sets (network.*), and what.
const stealthCore = <String, Object>{
  // Splits the server name (SNI) across TCP packets, every time.
  'hello_split': 'sni',
  // WARP as the automatic fallback when Mozilla is blocked.
  'warp_enabled': true,
  'warp_always': false,
  'warp_only': false,
};

/// Stealth mode: one switch for the anti-filtering options that already
/// exist. Firefox 50GB: TLS fragmentation of the server name and WARP as
/// the fallback (the core's own settings; ECH stays automatic where the
/// relay's name publishes a key). Public configs: sing-box's TLS
/// fragmentation on the running config (core publicbox/stealth.go), from
/// the next connect. Off puts back what the user had before.
abstract final class StealthMode {
  static Future<void> setOn(CoreController core, bool on) async {
    final prefs = AdvancedPrefs.instance;
    try {
      await core.editSettings((config) {
        final net = switch (config['network']) {
          final Map<String, Object?> m => m,
          _ => config['network'] = <String, Object?>{},
        };
        if (on) {
          final snap = <String, Object?>{
            for (final k in stealthCore.keys)
              if (net.containsKey(k)) k: net[k],
          };
          // A second "on" keeps the first snapshot (the user's own values).
          if (prefs.stealthSnapshot.isEmpty) prefs.stealthSnapshot = snap;
          net.addAll(stealthCore);
        } else {
          for (final k in stealthCore.keys) {
            if (prefs.stealthSnapshot.containsKey(k)) {
              net[k] = prefs.stealthSnapshot[k];
            } else {
              net.remove(k);
            }
          }
        }
      });
    } on Object {
      // The core is not there; the public part still applies.
    }
    if (await PublicTunnel.available()) {
      await PublicTunnel.setSettings({'stealth': on});
    }
    await prefs.edit((p) {
      if (!on) p.stealthSnapshot = {};
    });
  }
}

/// Settings › Advanced features › Stealth mode: what the switch does.
class StealthPage extends StatelessWidget {
  const StealthPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final accent = NyxScope.of(context).accent;
    final muted = TextStyle(color: NyxColors.muted, fontSize: 12.5);
    Widget item(IconData icon, String title, String body) => ListTile(
      dense: true,
      leading: Icon(icon, color: accent),
      title: Text(title, style: TextStyle(color: NyxColors.text)),
      subtitle: Text(body, style: muted),
    );
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
      children: [
        NyxGroup(
          title: l.nyxAdvStealthFirefox,
          children: [
            item(Icons.content_cut_rounded, l.tlsFragment, l.nyxAdvStealthFrag),
            item(Icons.cloud_outlined, l.warp, l.nyxAdvStealthWarp),
            item(Icons.lock_outline_rounded, 'ECH', l.nyxAdvStealthEch),
          ],
        ),
        NyxGroup(
          title: l.nyxAdvStealthPublic,
          children: [
            item(
              Icons.content_cut_rounded,
              l.tlsFragment,
              l.nyxAdvStealthPublicFrag,
            ),
            item(
              Icons.info_outline_rounded,
              l.nyxAdvStealthUnchanged,
              l.nyxAdvStealthUnchangedHint,
            ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6),
          child: Text(l.nyxAdvStealthNote, style: muted),
        ),
      ],
    );
  }
}
