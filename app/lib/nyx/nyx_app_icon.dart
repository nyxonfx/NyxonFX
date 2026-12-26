import 'package:material_ui/material_ui.dart';

import '../app_settings.dart';
import '../l10n/app_localizations.dart';
import 'nyx_look.dart';
import 'nyx_platform.dart';
import 'nyx_theme.dart';
import 'nyx_tools.dart';
import 'nyx_widgets.dart';

/// The launcher icons: the 3D NFX tiles (tool/nyx/nyx_icons_3d.py), each
/// an activity-alias in AndroidManifest.xml.
enum NyxAppIcon {
  nx('IconNX'),
  cyan('IconCyan'),
  teal('IconTeal'),
  violet('IconViolet'),
  green('IconGreen'),
  magenta('IconMagenta'),
  gold('IconGold'),
  ice('IconIce'),
  obsidian('IconObsidian');

  const NyxAppIcon(this.alias);

  final String alias;

  String get asset => 'assets/nyx/icon_$name.webp';

  static NyxAppIcon? byName(String name) => NyxAppIcon.values.asNameMap()[name];

  /// The icon that follows [look]: Midnight Teal's palette has its own;
  /// otherwise the preset nearest to the accent.
  static NyxAppIcon forLook(NyxLook look) {
    if (look.wallpaper == null && look.palette == 'midnightTeal') return teal;
    return switch (look.iconPreset) {
      NyxPreset.cyberCyan => cyan,
      NyxPreset.neonViolet => violet,
      NyxPreset.toxicGreen => green,
      NyxPreset.hotMagenta => magenta,
      NyxPreset.solarGold => gold,
      NyxPreset.iceBlue => ice,
    };
  }

  String label(AppLocalizations l) => switch (this) {
    nx => l.nyxIconNX,
    cyan => l.nyxPresetCyberCyan,
    teal => l.nyxIconTeal,
    violet => l.nyxPresetNeonViolet,
    green => l.nyxPresetToxicGreen,
    magenta => l.nyxPresetHotMagenta,
    gold => l.nyxPresetSolarGold,
    ice => l.nyxPresetIceBlue,
    obsidian => l.nyxIconObsidian,
  };
}

/// The icon the launcher shows now: the chosen one, or the theme's.
NyxAppIcon currentAppIcon(NyxLook look) =>
    NyxAppIcon.byName(NyxPrefs.instance.appIcon) ?? NyxAppIcon.forLook(look);

/// The label of the current choice, for the Settings row.
String appIconLabel(AppLocalizations l) =>
    NyxAppIcon.byName(NyxPrefs.instance.appIcon)?.label(l) ?? l.nyxAppIconAuto;

/// Settings › Appearance › App icon: Auto (follows the theme) and the
/// eight 3D icons as tiles.
class AppIconPage extends StatelessWidget {
  const AppIconPage({super.key, required this.settings});

  final AppSettings settings;

  Future<void> _pick(String choice) async {
    await NyxPrefs.instance.update(appIcon: choice);
    final icon = NyxAppIcon.byName(choice) ?? NyxAppIcon.forLook(settings.look);
    await NyxPlatform.setIconAlias(icon.alias);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return ListenableBuilder(
      listenable: NyxPrefs.instance,
      builder: (context, _) {
        final chosen = NyxPrefs.instance.appIcon;
        final auto = NyxAppIcon.byName(chosen) == null;
        return ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
          children: [
            _IconTile(
              asset: NyxAppIcon.forLook(settings.look).asset,
              label: l.nyxAppIconAuto,
              selected: auto,
              wide: true,
              onTap: () => _pick('auto'),
            ),
            const SizedBox(height: 14),
            GridView.count(
              crossAxisCount: 3,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 0.82,
              children: [
                for (final icon in NyxAppIcon.values)
                  _IconTile(
                    asset: icon.asset,
                    label: icon.label(l),
                    selected: chosen == icon.name,
                    onTap: () => _pick(icon.name),
                  ),
              ],
            ),
            const SizedBox(height: 14),
            Text(
              l.nyxAppIconHint,
              style: const TextStyle(color: NyxColors.muted, fontSize: 12.5),
            ),
          ],
        );
      },
    );
  }
}

class _IconTile extends StatelessWidget {
  const _IconTile({
    required this.asset,
    required this.label,
    required this.selected,
    required this.onTap,
    this.wide = false,
  });

  final String asset;
  final String label;
  final bool selected;
  final bool wide;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final accent = NyxScope.of(context).accent;
    final image = DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.55),
            offset: const Offset(0, 8),
            blurRadius: 14,
            spreadRadius: -4,
          ),
        ],
      ),
      child: Image.asset(asset, width: wide ? 56 : 68, height: wide ? 56 : 68),
    );
    final name = Text(
      label,
      maxLines: 2,
      textAlign: wide ? TextAlign.start : TextAlign.center,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        color: NyxColors.text,
        fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
        fontSize: wide ? 15.5 : 12.5,
      ),
    );
    final check = Icon(
      selected ? Icons.check_circle_rounded : Icons.circle_outlined,
      size: 20,
      color: selected ? accent : NyxColors.muted,
    );
    return NyxGlass(
      skew: -0.06,
      tilt: false,
      glow: selected ? 1 : 0.4,
      onTap: onTap,
      padding: wide
          ? const EdgeInsets.fromLTRB(12, 10, 14, 10)
          : const EdgeInsets.fromLTRB(6, 10, 6, 8),
      child: wide
          ? Row(
              children: [
                image,
                const SizedBox(width: 14),
                Expanded(child: name),
                check,
              ],
            )
          : Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                image,
                const SizedBox(height: 6),
                name,
                const SizedBox(height: 2),
                check,
              ],
            ),
    );
  }
}
