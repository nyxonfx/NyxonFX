import 'package:material_ui/material_ui.dart';

import '../app_settings.dart';
import '../l10n/app_localizations.dart';
import 'nyx_look.dart';
import 'nyx_platform.dart';
import 'nyx_theme.dart';
import 'nyx_tools.dart';
import 'nyx_widgets.dart';

/// The launcher icons, each an activity-alias in AndroidManifest.xml: the
/// NX shield (the main icon), four NX artworks (tool/nyx/
/// nyx_launcher_icons.py) and the teal, gold and violet 3D tiles that Auto
/// picks for a theme (tool/nyx/nyx_icons_3d.py).
enum NyxAppIcon {
  nx('IconNX'),
  hex('IconHex'),
  neon('IconNeon'),
  halo('IconHalo'),
  silver('IconSilver'),
  teal('IconTeal'),
  gold('IconGold'),
  violet('IconViolet');

  const NyxAppIcon(this.alias);

  final String alias;

  String get asset => 'assets/nyx/icon_$name.webp';

  static NyxAppIcon? byName(String name) => NyxAppIcon.values.asNameMap()[name];

  /// Icons that left the picker (cyan, green, magenta, ice, obsidian):
  /// their aliases stay in the manifest, so the launcher keeps them until
  /// [migrate] moves the choice to the NX shield.
  static const retired = {'cyan', 'green', 'magenta', 'ice', 'obsidian'};

  /// A saved choice as it is now: 'auto' or one of the icons; a retired
  /// or unknown name is the NX shield.
  static String migrate(String saved) =>
      saved == 'auto' || byName(saved) != null ? saved : nx.name;

  /// The icon that follows [look]'s theme (Auto): teal, gold or violet for
  /// those themes, gold for Fire Gold, violet for Light, the NX shield for
  /// Dark, and for a custom theme the one nearest its accent.
  static NyxAppIcon forLook(NyxLook look) => switch (look.styleValue) {
    NyxStyle.nxTeal => teal,
    NyxStyle.nxGold || NyxStyle.nxFireGold => gold,
    NyxStyle.nxViolet || NyxStyle.nxLight => violet,
    NyxStyle.nxDark => nx,
    NyxStyle.custom => _nearest(look.accent),
  };

  static NyxAppIcon _nearest(Color c) {
    final hue = HSVColor.fromColor(c).hue;
    double gap(double h) {
      final d = (h - hue).abs();
      return d > 180 ? 360 - d : d;
    }

    // Teal 173°, gold 40°, violet 270°.
    final options = {teal: 173.0, gold: 40.0, violet: 270.0};
    return options.entries
        .reduce((a, b) => gap(a.value) <= gap(b.value) ? a : b)
        .key;
  }

  String label(AppLocalizations l) => switch (this) {
    nx => l.nyxIconNX,
    hex => l.nyxIconHex,
    neon => l.nyxIconNeon,
    halo => l.nyxIconHalo,
    silver => l.nyxIconSilver,
    teal => l.nyxIconTeal,
    gold => l.nyxPresetSolarGold,
    violet => l.nyxPresetNeonViolet,
  };
}

/// Moves a retired icon choice to the NX shield, once, at start: the
/// saved choice and the launcher's alias.
Future<void> migrateAppIcon() async {
  final saved = NyxPrefs.instance.appIcon;
  final now = NyxAppIcon.migrate(saved);
  if (now == saved) return;
  await NyxPrefs.instance.update(appIcon: now);
  await NyxPlatform.setIconAlias(NyxAppIcon.nx.alias);
}

/// The icon the launcher shows now: the chosen one, or the theme's.
NyxAppIcon currentAppIcon(NyxLook look) =>
    NyxAppIcon.byName(NyxPrefs.instance.appIcon) ?? NyxAppIcon.forLook(look);

/// The label of the current choice, for the Settings row.
String appIconLabel(AppLocalizations l) =>
    NyxAppIcon.byName(NyxPrefs.instance.appIcon)?.label(l) ?? l.nyxAppIconAuto;

/// Settings › Appearance › App icon: Auto (follows the theme) and the
/// icons as tiles, the NX shield first.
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
              style: TextStyle(color: NyxColors.muted, fontSize: 12.5),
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
            color: Colors.black.withValues(
              alpha: NyxColors.light ? 0.16 : 0.55,
            ),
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
