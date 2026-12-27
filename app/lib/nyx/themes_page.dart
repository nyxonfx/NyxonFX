import 'package:material_ui/material_ui.dart';

import '../app_settings.dart';
import '../l10n/app_localizations.dart';
import 'nyx_app_icon.dart';
import 'nyx_look.dart';
import 'nyx_platform.dart';
import 'nyx_theme.dart';
import 'nyx_tools.dart';
import 'nyx_widgets.dart';

/// Applies [look] and, when the icon follows the theme and its icon
/// changed, the launcher icon.
void applyLook(AppSettings settings, NyxLook look) {
  final before = NyxAppIcon.forLook(settings.look);
  settings.update(look: look);
  final after = NyxAppIcon.forLook(look);
  if (NyxPrefs.instance.appIcon == 'auto' && after != before) {
    NyxPlatform.setIconAlias(after.alias);
  }
}

/// A preset's name (the launcher icons keep their preset names).
String presetName(AppLocalizations l, NyxPreset p) => switch (p) {
  NyxPreset.cyberCyan => l.nyxPresetCyberCyan,
  NyxPreset.neonViolet => l.nyxPresetNeonViolet,
  NyxPreset.toxicGreen => l.nyxPresetToxicGreen,
  NyxPreset.hotMagenta => l.nyxPresetHotMagenta,
  NyxPreset.solarGold => l.nyxPresetSolarGold,
  NyxPreset.iceBlue => l.nyxPresetIceBlue,
};

/// A theme's name.
String styleName(AppLocalizations l, NyxStyle s) => switch (s) {
  NyxStyle.nxTeal => l.nyxThemeTeal,
  NyxStyle.nxGold => l.nyxThemeGold,
  NyxStyle.nxViolet => l.nyxThemeViolet,
};

String styleHint(AppLocalizations l, NyxStyle s) => switch (s) {
  NyxStyle.nxTeal => l.nyxThemeTealHint,
  NyxStyle.nxGold => l.nyxThemeGoldHint,
  NyxStyle.nxViolet => l.nyxThemeVioletHint,
};

/// Themes: the three NX themes (NX Teal by default) and Full effects.
/// The launcher icon follows the theme when it is set to Auto.
class ThemesPage extends StatelessWidget {
  const ThemesPage({super.key, required this.settings});

  final AppSettings settings;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return ListenableBuilder(
      listenable: settings,
      builder: (context, _) {
        final look = settings.look;
        final current = look.styleValue;
        return ListView(
          padding: const EdgeInsets.fromLTRB(16, 6, 16, 110),
          children: [
            Padding(
              padding: const EdgeInsetsDirectional.only(start: 4, bottom: 12),
              child: Text(
                l.nyxThemesHint,
                style: const TextStyle(color: NyxColors.muted, height: 1.4),
              ),
            ),
            for (final st in NyxStyle.values)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: ThemeCard(
                  style: st,
                  name: styleName(l, st),
                  hint: styleHint(l, st),
                  selected: st == current,
                  onTap: () => applyLook(settings, look.withStyle(st)),
                ),
              ),
            const SizedBox(height: 6),
            NyxGroup(
              title: l.nyxSecAppearance,
              children: [
                NyxRow(
                  icon: Icons.auto_awesome_outlined,
                  title: l.nyxFullEffects,
                  subtitle: l.nyxFullEffectsHint,
                  toggle: look.fullEffects,
                  onToggle: (v) =>
                      settings.update(look: look.copyWith(fullEffects: v)),
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}

/// One theme: a small static preview (its base, a matte card and the
/// power ring in its accent), its name and what it is like.
class ThemeCard extends StatelessWidget {
  const ThemeCard({
    super.key,
    required this.style,
    required this.name,
    required this.hint,
    required this.selected,
    required this.onTap,
  });

  final NyxStyle style;
  final String name;
  final String hint;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final a = style.accent;
    final preview = Container(
      width: 92,
      height: 112,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [style.baseTop, style.baseBottom],
        ),
        border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: style.cardBottom,
              border: Border.all(color: a, width: 3.5),
              boxShadow: [
                BoxShadow(color: a.withValues(alpha: 0.45), blurRadius: 14),
              ],
            ),
            child: Icon(Icons.power_settings_new_rounded, color: a, size: 22),
          ),
          const SizedBox(height: 10),
          Container(
            width: 64,
            height: 16,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(6),
              gradient: LinearGradient(
                colors: [style.cardTop, style.cardBottom],
              ),
              border: Border.all(color: a.withValues(alpha: 0.35)),
            ),
          ),
        ],
      ),
    );
    return Semantics(
      selected: selected,
      button: true,
      child: NyxScope(
        look: NyxLook(style: style.name),
        child: NyxGlass(
          selected: selected,
          onTap: onTap,
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              preview,
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: const TextStyle(
                        color: NyxColors.text,
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      hint,
                      style: const TextStyle(
                        color: NyxColors.muted,
                        fontSize: 12.5,
                        height: 1.35,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                selected
                    ? Icons.check_circle_rounded
                    : Icons.radio_button_unchecked_rounded,
                color: selected ? a : NyxColors.muted,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
