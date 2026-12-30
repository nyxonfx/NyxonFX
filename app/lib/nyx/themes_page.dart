import 'package:material_ui/material_ui.dart';

import '../app_settings.dart';
import '../l10n/app_localizations.dart';
import 'nyx_app_icon.dart';
import 'nyx_layout.dart';
import 'nyx_layout_picker.dart';
import 'nyx_look.dart';
import 'nyx_palette.dart';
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
  NyxStyle.nxLight => l.nyxThemeLight,
  NyxStyle.nxDark => l.nyxThemeDark,
  NyxStyle.nxFireGold => l.nyxThemeFireGold,
  NyxStyle.custom => l.nyxThemeCustom,
};

String styleHint(AppLocalizations l, NyxStyle s) => switch (s) {
  NyxStyle.nxTeal => l.nyxThemeTealHint,
  NyxStyle.nxGold => l.nyxThemeGoldHint,
  NyxStyle.nxViolet => l.nyxThemeVioletHint,
  NyxStyle.nxLight => l.nyxThemeLightHint,
  NyxStyle.nxDark => l.nyxThemeDarkHint,
  NyxStyle.nxFireGold => l.nyxThemeFireGoldHint,
  NyxStyle.custom => l.nyxThemeCustomHint,
};

/// Themes: the six NX themes (NX Teal by default), Custom with its own
/// settings and a live preview, the text size and Full effects. The
/// launcher icon follows the theme when it is set to Auto.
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
        final classic = look.layoutValue.isClassic;
        return ListView(
          padding: const EdgeInsets.fromLTRB(16, 6, 16, 110),
          children: [
            LayoutSection(settings: settings),
            if (classic) ...[
              Padding(
                padding: const EdgeInsetsDirectional.only(start: 4, bottom: 12),
                child: Text(
                  l.nyxThemesHint,
                  style: TextStyle(color: NyxColors.muted, height: 1.4),
                ),
              ),
              for (final st in [...NyxStyle.presets, NyxStyle.custom])
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: ThemeCard(
                    style: st,
                    spec: st == NyxStyle.custom ? customSpec(look) : st.spec,
                    name: styleName(l, st),
                    hint: styleHint(l, st),
                    selected: st == current,
                    onTap: () => applyLook(settings, look.withStyle(st)),
                  ),
                ),
              if (current == NyxStyle.custom) ...[
                const SizedBox(height: 4),
                CustomThemePanel(settings: settings),
              ],
            ],
            const SizedBox(height: 6),
            NyxGroup(
              title: l.nyxSecAppearance,
              children: [
                _TextSizeRow(settings: settings),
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

/// One theme: a small static preview (its base, a card and the power
/// ring in its accent), its name and what it is like.
class ThemeCard extends StatelessWidget {
  const ThemeCard({
    super.key,
    required this.style,
    required this.spec,
    required this.name,
    required this.hint,
    required this.selected,
    required this.onTap,
  });

  final NyxStyle style;
  final NyxSpec spec;
  final String name;
  final String hint;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final a = spec.accent;
    final preview = Container(
      width: 92,
      height: 112,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [spec.baseTop, spec.baseBottom],
        ),
        border: Border.all(
          color: spec.light
              ? const Color(0x1F1A2030)
              : Colors.white.withValues(alpha: 0.08),
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: spec.cardBottom,
              border: Border.all(color: a, width: 3.5),
              boxShadow: [
                BoxShadow(
                  color: a.withValues(alpha: 0.2 + 0.4 * spec.glow.clamp(0, 1)),
                  blurRadius: 14,
                ),
              ],
            ),
            child: Icon(Icons.power_settings_new_rounded, color: a, size: 22),
          ),
          const SizedBox(height: 10),
          Container(
            width: 64,
            height: 16,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(6 * spec.radiusScale),
              gradient: LinearGradient(colors: [spec.cardTop, spec.cardBottom]),
              border: Border.all(color: a.withValues(alpha: 0.35)),
            ),
            alignment: AlignmentDirectional.centerStart,
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: Container(
              width: 26,
              height: 3,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(2),
                color: spec.text.withValues(alpha: 0.7),
              ),
            ),
          ),
        ],
      ),
    );
    return Semantics(
      selected: selected,
      button: true,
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
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          name,
                          style: TextStyle(
                            color: NyxColors.text,
                            fontSize: 17,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      if (style == NyxStyle.custom) ...[
                        const SizedBox(width: 6),
                        Icon(Icons.palette_outlined, size: 17, color: a),
                      ],
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    hint,
                    style: TextStyle(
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
              color: selected ? NyxScope.of(context).accent : NyxColors.muted,
            ),
          ],
        ),
      ),
    );
  }
}

/// Themes › Custom: the accent (swatches and a full picker), light or
/// dark, the background's depth, card opacity, corners and glow, with a
/// live preview. Every change applies at once and is saved with the look.
class CustomThemePanel extends StatelessWidget {
  const CustomThemePanel({super.key, required this.settings});

  final AppSettings settings;

  void _set(NyxLook look) => applyLook(settings, look);

  Future<void> _more(BuildContext context, NyxLook look) async {
    final l = AppLocalizations.of(context);
    final controller = ValueNotifier<Color>(
      Color(look.customAccent ?? NyxLook.defaultCustomAccent),
    );
    final picked = await showModalBottomSheet<Color>(
      context: context,
      isScrollControlled: true,
      backgroundColor: look.spec.cardBottom,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  ValueListenableBuilder(
                    valueListenable: controller,
                    builder: (_, c, _) => Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: c,
                        border: Border.all(color: NyxColors.muted, width: 1),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ValueListenableBuilder(
                      valueListenable: controller,
                      builder: (_, c, _) => NyxHexColorField(
                        color: c,
                        onChanged: (v) => controller.value = v,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              NyxPalette(controller: controller),
              const SizedBox(height: 14),
              NyxButton(
                label: l.nyxPaletteUse,
                icon: Icons.check_rounded,
                onPressed: () => Navigator.of(context).pop(controller.value),
              ),
            ],
          ),
        ),
      ),
    );
    controller.dispose();
    if (picked != null) {
      _set(settings.look.copyWith(customAccent: picked.toARGB32()));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final look = settings.look;
    final spec = customSpec(look);
    final picked = Color(look.customAccent ?? NyxLook.defaultCustomAccent);
    final adjusted = spec.accent != picked;
    Widget slider(
      String title,
      double value,
      double min,
      double max,
      ValueChanged<double> onChanged,
    ) => Padding(
      padding: const EdgeInsets.fromLTRB(12, 6, 12, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(title, style: TextStyle(color: NyxColors.text, fontSize: 14.5)),
          Slider(
            value: value.clamp(min, max),
            min: min,
            max: max,
            onChanged: onChanged,
          ),
        ],
      ),
    );
    return NyxGroup(
      title: l.nyxCustomTheme,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
          child: CustomThemePreview(spec: spec, opacity: look.glassOpacity),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 4, 12, 8),
          child: Text(
            l.nyxCustomAccent,
            style: TextStyle(color: NyxColors.text, fontSize: 14.5),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              for (final c in nyxSwatches)
                _Swatch(
                  color: Color(c),
                  selected: picked.toARGB32() == c,
                  onTap: () => _set(look.copyWith(customAccent: c)),
                ),
              _Swatch(
                color: null,
                selected: !nyxSwatches.contains(picked.toARGB32()),
                tooltip: l.nyxCustomMoreColors,
                onTap: () => _more(context, look),
              ),
            ],
          ),
        ),
        if (adjusted)
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
            child: Text(
              l.nyxCustomAdjusted(
                look.customLight ? l.nyxCustomDarker : l.nyxCustomLighter,
              ),
              style: TextStyle(color: NyxColors.muted, fontSize: 12),
            ),
          ),
        Padding(
          padding: const EdgeInsets.fromLTRB(8, 14, 8, 4),
          child: NyxSegmented(
            index: look.customLight ? 1 : 0,
            items: [
              (Icons.dark_mode_outlined, l.nyxCustomDark),
              (Icons.light_mode_outlined, l.nyxCustomLight),
            ],
            onChanged: (i) => _set(look.copyWith(customLight: i == 1)),
          ),
        ),
        slider(
          look.customLight ? l.nyxCustomDepthLight : l.nyxCustomDepthDark,
          look.customShade,
          0,
          1,
          (v) => _set(look.copyWith(customShade: v)),
        ),
        slider(
          l.nyxCustomCards,
          look.glassOpacity,
          NyxLook.minOpacity,
          NyxLook.maxOpacity,
          (v) => _set(look.copyWith(glassOpacity: v)),
        ),
        slider(
          l.nyxCustomCorners,
          look.customRadius,
          NyxLook.minRadius,
          NyxLook.maxRadius,
          (v) => _set(look.copyWith(customRadius: v)),
        ),
        slider(
          l.nyxCustomGlow,
          look.customGlow,
          0,
          NyxLook.maxGlow,
          (v) => _set(look.copyWith(customGlow: v)),
        ),
        NyxRow(
          icon: Icons.restart_alt_rounded,
          title: l.nyxCustomReset,
          onTap: () => _set(
            look.copyWith(
              customAccent: NyxLook.defaultCustomAccent,
              customLight: false,
              customShade: 0.5,
              customRadius: 0.9,
              customGlow: 0.55,
              glassOpacity: 0.65,
            ),
          ),
        ),
      ],
    );
  }
}

/// A color swatch of the custom theme; [color] null is "More colors".
class _Swatch extends StatelessWidget {
  const _Swatch({
    required this.color,
    required this.selected,
    required this.onTap,
    this.tooltip,
  });

  final Color? color;
  final bool selected;
  final VoidCallback onTap;
  final String? tooltip;

  @override
  Widget build(BuildContext context) {
    final c = color;
    final ring = NyxColors.text;
    Widget dot = AnimatedContainer(
      duration: const Duration(milliseconds: 160),
      width: 38,
      height: 38,
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: selected ? ring : Colors.transparent,
          width: 2,
        ),
      ),
      child: DecoratedBox(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: c,
          gradient: c == null
              ? const SweepGradient(
                  colors: [
                    Color(0xFFFF383C),
                    Color(0xFFFFCC00),
                    Color(0xFF34C759),
                    Color(0xFF22E5CF),
                    Color(0xFF007AFF),
                    Color(0xFFCB30E0),
                    Color(0xFFFF383C),
                  ],
                )
              : null,
        ),
        child: c == null
            ? const Icon(Icons.add_rounded, color: Colors.white, size: 18)
            : selected
            ? Icon(Icons.check_rounded, color: onAccent(c), size: 18)
            : null,
      ),
    );
    dot = Semantics(
      button: true,
      selected: selected,
      label: tooltip,
      child: GestureDetector(onTap: onTap, child: dot),
    );
    return tooltip == null ? dot : Tooltip(message: tooltip, child: dot);
  }
}

/// The custom theme's live preview: its page, a card with a title and
/// body text in its ink, a filled button and the power ring.
class CustomThemePreview extends StatelessWidget {
  const CustomThemePreview({
    super.key,
    required this.spec,
    required this.opacity,
  });

  final NyxSpec spec;
  final double opacity;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final a = spec.accent;
    final r = 16 * spec.radiusScale;
    final glow = spec.glow.clamp(0.0, 1.5);
    return Container(
      height: 150,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18 * spec.radiusScale),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [spec.baseTop, spec.baseBottom],
        ),
        border: Border.all(color: spec.hairline),
      ),
      child: Row(
        children: [
          Container(
            width: 74,
            height: 74,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: spec.cardBottom,
              border: Border.all(color: a, width: 4),
              boxShadow: [
                BoxShadow(
                  color: a.withValues(alpha: 0.45 * glow),
                  blurRadius: 22 * glow,
                ),
              ],
            ),
            child: Icon(Icons.power_settings_new_rounded, color: a, size: 32),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(r),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    spec.cardTop.withValues(alpha: 0.55 + 0.45 * opacity),
                    spec.cardBottom.withValues(alpha: 0.55 + 0.45 * opacity),
                  ],
                ),
                border: Border.all(
                  color: Color.lerp(
                    spec.hairline,
                    a.withValues(alpha: 0.5),
                    glow.clamp(0.0, 1.0) * 0.5,
                  )!,
                ),
                boxShadow: [
                  BoxShadow(
                    color: spec.light
                        ? const Color(0x1F1A2030)
                        : const Color(0x80000000),
                    offset: const Offset(0, 6),
                    blurRadius: 14,
                    spreadRadius: -4,
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l.nyxCustomPreviewTitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: spec.text,
                      fontWeight: FontWeight.w700,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    l.nyxCustomPreviewBody,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(color: spec.muted, fontSize: 11.5),
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: a,
                      borderRadius: BorderRadius.circular(
                        10 * spec.radiusScale,
                      ),
                    ),
                    child: Text(
                      l.nyxCustomPreviewButton,
                      style: TextStyle(
                        color: onAccent(a),
                        fontWeight: FontWeight.w700,
                        fontSize: 12.5,
                      ),
                    ),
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

/// The text size slider (every theme): 85 % to 130 %, in steps of 5,
/// with a sample in the chosen size. From FlClashX's text scale setting.
class _TextSizeRow extends StatelessWidget {
  const _TextSizeRow({required this.settings});

  final AppSettings settings;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final look = settings.look;
    final k = look.textScale;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 12, 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Icon(
                Icons.format_size_rounded,
                color: NyxScope.of(context).accent,
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  l.nyxTextSize,
                  style: TextStyle(fontSize: 15.5, color: NyxColors.text),
                ),
              ),
              Text(
                '${(k * 100).round()}%',
                textDirection: TextDirection.ltr,
                style: TextStyle(
                  color: NyxScope.of(context).accent,
                  fontWeight: FontWeight.w600,
                ),
              ),
              if (k != 1.0)
                IconButton(
                  tooltip: l.nyxTextSizeReset,
                  icon: Icon(Icons.restart_alt_rounded, color: NyxColors.muted),
                  onPressed: () =>
                      settings.update(look: look.copyWith(textScale: 1.0)),
                ),
            ],
          ),
          Slider(
            value: k,
            min: NyxLook.minTextScale,
            max: NyxLook.maxTextScale,
            divisions: 9,
            onChanged: (v) => settings.update(
              look: look.copyWith(textScale: (v * 20).round() / 20),
            ),
          ),
          Text(
            l.nyxTextSizeHint,
            style: TextStyle(color: NyxColors.muted, fontSize: 12.5),
          ),
        ],
      ),
    );
  }
}
