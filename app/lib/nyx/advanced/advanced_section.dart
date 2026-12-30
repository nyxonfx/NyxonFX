import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../core/core_controller.dart';
import '../../l10n/app_localizations.dart';
import '../nyx_accordion.dart';
import '../nyx_theme.dart';
import '../public_configs.dart';
import 'advanced_native.dart';
import 'advanced_prefs.dart';
import 'killswitch/kill_switch_page.dart';
import 'killswitch/network_guard.dart';
import 'multihop/multihop.dart';
import 'privacy/privacy_report.dart';
import 'profiles/profiles.dart';
import 'speedtest/speed_test_page.dart';
import 'split/smart_split.dart';
import 'stealth/stealth.dart';

/// Settings › Advanced features: opt-in modules, every one off until the
/// user turns it on. Code lives in `app/lib/nyx/advanced/<module>/`; a
/// module that is off starts nothing.
abstract final class AdvancedFeatures {
  /// At start: reads the switches, then starts only what is on.
  static Future<void> boot(
    String dataDir,
    CoreController core,
    PublicConfigStore store, {
    String language = '',
  }) async {
    await AdvancedPrefs.instance.load(dataDir);
    // Network Lock's notification in the app's language (English for a
    // language without these strings yet).
    try {
      final code = language.isNotEmpty
          ? language.split('_').first
          : WidgetsBinding.instance.platformDispatcher.locale.languageCode;
      localizeGuard(lookupAppLocalizations(Locale(code)));
    } on FlutterError {
      localizeGuard(lookupAppLocalizations(const Locale('en')));
    }
    NetworkGuard.instance.sync(core);
    unawaited(runAutoSelect(store));
  }
}

/// The accordion section in Settings.
class AdvancedFeaturesSection extends StatelessWidget {
  const AdvancedFeaturesSection({
    super.key,
    required this.core,
    required this.store,
    required this.push,
    required this.android,
  });

  final CoreController core;
  final PublicConfigStore store;
  final void Function(String title, Widget Function() page) push;
  final bool android;

  Future<void> _toggle(BuildContext context, AdvancedModule m, bool on) async {
    final prefs = AdvancedPrefs.instance;
    switch (m) {
      case AdvancedModule.stealth:
        await StealthMode.setOn(core, on);
      case AdvancedModule.smartSplit:
        // The per-app list stays as the user made it; only its reach to
        // public configs is this module's.
        if (!on) await NyxAdvancedApi.setSplitPublic(false);
      default:
        break;
    }
    await prefs.setModule(m, on);
    if (m == AdvancedModule.killSwitch) NetworkGuard.instance.sync(core);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    localizeGuard(l);
    final modules =
        <(AdvancedModule, IconData, String, String, Widget Function())>[
          if (android)
            (
              AdvancedModule.killSwitch,
              Icons.gpp_maybe_outlined,
              l.nyxAdvKill,
              l.nyxAdvKillHint,
              () => KillSwitchPage(core: core),
            ),
          (
            AdvancedModule.speedTest,
            Icons.speed_rounded,
            l.nyxAdvSpeed,
            l.nyxAdvSpeedRowHint,
            () => SpeedTestPage(store: store),
          ),
          (
            AdvancedModule.profiles,
            Icons.tune_rounded,
            l.nyxAdvProfiles,
            l.nyxAdvProfilesHint,
            () => ProfilesPage(core: core),
          ),
          if (android)
            (
              AdvancedModule.smartSplit,
              Icons.call_split_rounded,
              l.nyxAdvSplit,
              l.nyxAdvSplitHint,
              () => const SmartSplitPage(),
            ),
          (
            AdvancedModule.stealth,
            Icons.visibility_off_outlined,
            l.nyxAdvStealth,
            l.nyxAdvStealthHint,
            () => const StealthPage(),
          ),
          (
            AdvancedModule.multiHop,
            Icons.alt_route_rounded,
            l.nyxAdvHop,
            l.nyxAdvHopRowHint,
            () => MultiHopPage(store: store),
          ),
          (
            AdvancedModule.privacyReport,
            Icons.privacy_tip_outlined,
            l.nyxAdvPrivacy,
            l.nyxAdvPrivacyHint,
            () => PrivacyReportPage(core: core),
          ),
        ];
    return ListenableBuilder(
      listenable: AdvancedPrefs.instance,
      builder: (context, _) => NyxAccordion(
        icon: Icons.science_outlined,
        title: l.nyxAdvSection,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
            child: Text(
              l.nyxAdvSectionHint,
              style: TextStyle(color: NyxColors.muted, fontSize: 12.5),
            ),
          ),
          for (final (m, icon, title, hint, page) in modules)
            _ModuleRow(
              icon: icon,
              title: title,
              subtitle: hint,
              on: AdvancedPrefs.instance.isOn(m),
              onToggle: (v) => _toggle(context, m, v),
              onOpen: () => push(title, page),
            ),
        ],
      ),
    );
  }
}

/// A module: its switch, and (when on) a tap opens its page.
class _ModuleRow extends StatelessWidget {
  const _ModuleRow({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.on,
    required this.onToggle,
    required this.onOpen,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final bool on;
  final ValueChanged<bool> onToggle;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final accent = NyxScope.of(context).accent;
    return ListTile(
      dense: true,
      visualDensity: VisualDensity.compact,
      leading: Icon(icon, color: on ? accent : NyxColors.muted),
      title: Text(
        title,
        style: TextStyle(fontSize: 15.5, color: NyxColors.text),
      ),
      subtitle: Text(subtitle, style: TextStyle(color: NyxColors.muted)),
      onTap: on ? onOpen : () => onToggle(true),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (on) Icon(Icons.chevron_right_rounded, color: NyxColors.muted),
          Switch(value: on, onChanged: onToggle),
        ],
      ),
    );
  }
}
