import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../app_settings.dart';
import '../l10n/app_localizations.dart';
import 'nyx_backdrops.dart';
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

String presetName(AppLocalizations l, NyxPreset p) => switch (p) {
  NyxPreset.cyberCyan => l.nyxPresetCyberCyan,
  NyxPreset.neonViolet => l.nyxPresetNeonViolet,
  NyxPreset.toxicGreen => l.nyxPresetToxicGreen,
  NyxPreset.hotMagenta => l.nyxPresetHotMagenta,
  NyxPreset.solarGold => l.nyxPresetSolarGold,
  NyxPreset.iceBlue => l.nyxPresetIceBlue,
};

String hexOf(Color c) =>
    '#${(c.toARGB32() & 0xFFFFFF).toRadixString(16).padLeft(6, '0').toUpperCase()}';

Color? parseHex(String s) {
  final t = s.trim().replaceFirst('#', '');
  if (!RegExp(r'^[0-9a-fA-F]{6}$').hasMatch(t)) return null;
  return Color(0xFF000000 | int.parse(t, radix: 16));
}

String styleName(AppLocalizations l, NyxStyle s) => switch (s) {
  NyxStyle.midnightTeal => l.nyxStyleMidnightTeal,
  NyxStyle.neon3d => l.nyxStyleNeon3d,
  NyxStyle.aurora => l.nyxStyleAurora,
  NyxStyle.obsidian => l.nyxStyleObsidian,
  NyxStyle.eclipse => l.nyxStyleEclipse,
};

String paletteName(AppLocalizations l, NyxPalette p) => switch (p.id) {
  'midnightTeal' => l.nyxPaletteMidnightTeal,
  'auroraViolet' => l.nyxPaletteAuroraViolet,
  'obsidianMagenta' => l.nyxPaletteObsidianMagenta,
  'limeVolt' => l.nyxPaletteLimeVolt,
  'eclipseGold' => l.nyxPaletteEclipseGold,
  'sunsetCoral' => l.nyxPaletteSunsetCoral,
  'crimsonPulse' => l.nyxPaletteCrimsonPulse,
  'oceanBlue' => l.nyxPaletteOceanBlue,
  'arcticFrost' => l.nyxPaletteArcticFrost,
  _ => p.id,
};

/// Themes & Colors: a live preview, the styles (whole looks), the color
/// palettes (the neon presets, curated palettes, a custom color), AMOLED
/// black, Dynamic color, and the glass. The launcher icon follows the
/// preset (any other color takes the nearest preset's icon).
class ThemesPage extends StatelessWidget {
  const ThemesPage({super.key, required this.settings});

  final AppSettings settings;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return ListenableBuilder(
      listenable: Listenable.merge([settings, NyxDynamic.color]),
      builder: (context, _) {
        final look = settings.look;
        final accent = look.accent;
        final fromWallpaper = look.wallpaper != null;
        final style = look.styleValue;
        return ListView(
          padding: const EdgeInsets.fromLTRB(16, 6, 16, 24),
          children: [
            _PreviewCard(look: look),
            const SizedBox(height: 20),
            _SectionTitle(l.nyxStyles),
            SizedBox(
              height: 150,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: NyxStyle.values.length,
                separatorBuilder: (_, _) => const SizedBox(width: 12),
                itemBuilder: (context, i) {
                  final st = NyxStyle.values[i];
                  return _StyleCard(
                    look: look
                        .withStyle(st)
                        .copyWith(dynamicColor: look.dynamicColor),
                    name: styleName(l, st),
                    selected: st == style,
                    onTap: () => applyLook(settings, look.withStyle(st)),
                  );
                },
              ),
            ),
            const SizedBox(height: 20),
            _SectionTitle(l.nyxColorPalettes),
            _SubTitle(l.nyxNeonPresets),
            GridView.count(
              crossAxisCount: 3,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 1.15,
              children: [
                for (final p in NyxPreset.values)
                  _PresetTile(
                    preset: p,
                    name: presetName(l, p),
                    selected:
                        !fromWallpaper &&
                        look.customAccent == null &&
                        look.presetValue == p,
                    onTap: () => applyLook(
                      settings,
                      look.copyWith(
                        preset: p.name,
                        clearCustom: true,
                        dynamicColor: false,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 14),
            _SubTitle(l.nyxCuratedPalettes),
            GridView.count(
              crossAxisCount: 3,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 1.15,
              children: [
                for (final p in NyxPalette.values)
                  _PaletteChip(
                    palette: p,
                    name: paletteName(l, p),
                    selected: !fromWallpaper && look.palette == p.id,
                    onTap: () => applyLook(
                      settings,
                      look.withPalette(p).copyWith(dynamicColor: false),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 16),
            NyxGlass(
              skew: -0.06,
              tilt: false,
              selected: false,
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
              onTap: () => _pickCustom(context),
              child: Row(
                children: [
                  const _HueWheel(size: 46),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      l.nyxCustomColor,
                      style: const TextStyle(
                        color: NyxColors.text,
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: accent.withValues(alpha: 0.6)),
                    ),
                    child: Text(
                      hexOf(accent),
                      textDirection: TextDirection.ltr,
                      style: TextStyle(color: accent, fontFamily: 'Inter'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: accent,
                      boxShadow: [BoxShadow(color: accent, blurRadius: 12)],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            NyxGroup(
              title: l.nyxDisplay,
              children: [
                NyxRow(
                  icon: Icons.speed_rounded,
                  title: l.nyxFullEffects,
                  subtitle: l.nyxFullEffectsHint,
                  toggle: look.fullEffects,
                  onToggle: (v) =>
                      settings.update(look: look.copyWith(fullEffects: v)),
                ),
                NyxRow(
                  icon: Icons.contrast_rounded,
                  title: l.nyxAmoled,
                  subtitle: l.nyxAmoledHint,
                  toggle: look.amoled,
                  onToggle: (v) =>
                      settings.update(look: look.copyWith(amoled: v)),
                ),
                // Only where the phone has wallpaper colors (Android 12+).
                if (NyxDynamic.color.value != null)
                  NyxRow(
                    icon: Icons.wallpaper_rounded,
                    title: l.nyxDynamicColor,
                    subtitle: l.nyxDynamicColorHint,
                    toggle: look.dynamicColor,
                    onToggle: (v) =>
                        applyLook(settings, look.copyWith(dynamicColor: v)),
                  ),
              ],
            ),
            NyxGroup(
              title: l.nyxGlass,
              children: [
                _SliderRow(
                  icon: Icons.layers_rounded,
                  label: l.nyxGlassOpacity,
                  value: look.glassOpacity,
                  min: NyxLook.minOpacity,
                  max: NyxLook.maxOpacity,
                  shown: '${(look.glassOpacity * 100).round()}%',
                  onChanged: (v) =>
                      settings.update(look: look.copyWith(glassOpacity: v)),
                ),
                _SliderRow(
                  icon: Icons.blur_on_rounded,
                  label: l.nyxBlurStrength,
                  value: look.blur,
                  min: 0,
                  max: NyxLook.maxBlur,
                  shown: '${look.blur.round()}',
                  onChanged: (v) =>
                      settings.update(look: look.copyWith(blur: v)),
                ),
                // Leaning and tilting is 3D Neon's.
                if (style.skewed)
                  NyxRow(
                    icon: Icons.view_in_ar_rounded,
                    title: l.nyx3dDepth,
                    toggle: look.depth3d,
                    onToggle: (v) =>
                        settings.update(look: look.copyWith(depth3d: v)),
                  ),
                if (!look.fullEffects)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
                    child: Text(
                      l.nyxEffectsOnlyFull,
                      style: const TextStyle(
                        color: NyxColors.muted,
                        fontSize: 12.5,
                      ),
                    ),
                  ),
                NyxRow(
                  icon: Icons.auto_awesome_rounded,
                  title: l.nyxAnimatedBackground,
                  toggle: look.animatedBackground,
                  onToggle: (v) => settings.update(
                    look: look.copyWith(animatedBackground: v),
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }

  Future<void> _pickCustom(BuildContext context) async {
    final picked = await showDialog<Color>(
      context: context,
      builder: (_) => _ColorPickerDialog(initial: settings.look.accent),
    );
    if (picked == null) return;
    applyLook(
      settings,
      settings.look.copyWith(
        customAccent: picked.toARGB32(),
        clearPalette: true,
        dynamicColor: false,
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsetsDirectional.only(start: 4, bottom: 10),
    child: Text(
      text,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.4,
        color: NyxColors.text,
      ),
    ),
  );
}

class _SubTitle extends StatelessWidget {
  const _SubTitle(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsetsDirectional.only(start: 4, bottom: 8),
    child: Text(
      text,
      style: const TextStyle(
        fontSize: 13.5,
        fontWeight: FontWeight.w600,
        color: NyxColors.muted,
      ),
    ),
  );
}

/// The chosen style and palette in small: its sky, a glass card with the
/// power button, and the launcher icon that goes with the color.
class _PreviewCard extends StatelessWidget {
  const _PreviewCard({required this.look});

  final NyxLook look;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final style = look.styleValue;
    final accent = look.accent;
    final radius = BorderRadius.circular(24 * style.radiusScale);
    final iconNote = look.customAccent == null && look.wallpaper == null
        ? l.nyxIconFollowsTheme
        : l.nyxIconNearest(presetName(l, look.iconPreset));
    return Semantics(
      label: l.nyxPreview,
      // Painted once and kept: nothing in it moves.
      child: RepaintBoundary(
        child: Container(
          height: 236,
          decoration: BoxDecoration(
            borderRadius: radius,
            border: Border.all(color: accent.withValues(alpha: 0.55)),
            boxShadow: [
              BoxShadow(
                color: accent.withValues(alpha: 0.25 * style.glow),
                blurRadius: 24,
                spreadRadius: -4,
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: radius,
            child: Stack(
              fit: StackFit.expand,
              children: [
                CustomPaint(
                  painter: NyxSkyPainter(
                    backdrop: style.backdrop,
                    accent: accent,
                    partner: style.partner,
                    amoled: look.amoled,
                    t: 0.3,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(14),
                  child: Row(
                    children: [
                      Expanded(
                        flex: 11,
                        child: IgnorePointer(
                          child: NyxGlass(
                            skew: -0.08,
                            tilt: false,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 10,
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const NyxWordmark(size: 15),
                                const SizedBox(height: 4),
                                // A still icon: the preview never animates.
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 10,
                                  ),
                                  child: Container(
                                    width: 64,
                                    height: 64,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: NyxColors.good,
                                        width: 2,
                                      ),
                                      color: NyxColors.good.withValues(
                                        alpha: 0.12,
                                      ),
                                    ),
                                    child: const Icon(
                                      Icons.power_settings_new_rounded,
                                      color: NyxColors.good,
                                      size: 34,
                                    ),
                                  ),
                                ),
                                Text(
                                  l.nyxPreviewProtected,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    color: NyxColors.text,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        flex: 9,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const NyxLogo(size: 76),
                            const SizedBox(height: 10),
                            Text(
                              styleName(l, style),
                              textAlign: TextAlign.center,
                              maxLines: 2,
                              style: TextStyle(
                                color: accent,
                                fontWeight: FontWeight.w700,
                                fontSize: 14.5,
                                shadows: [
                                  Shadow(
                                    color: accent.withValues(alpha: 0.6),
                                    blurRadius: 10,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              iconNote,
                              textAlign: TextAlign.center,
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: NyxColors.muted,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// The base colors of each style's sky, top to bottom: the style cards
/// show them as a still gradient (a thumbnail), not the live sky.
List<Color> skyColors(NyxBackdrop b) => switch (b) {
  NyxBackdrop.space => const [NyxColors.deep, NyxColors.navy, NyxColors.space],
  NyxBackdrop.midnight => const [
    Color(0xFF0C2B4D),
    Color(0xFF071B36),
    Color(0xFF030B1A),
  ],
  NyxBackdrop.aurora => const [
    Color(0xFF170B3B),
    Color(0xFF0C0726),
    Color(0xFF05040F),
  ],
  NyxBackdrop.obsidian => const [
    Color(0xFF0C0C12),
    Color(0xFF07070B),
    Color(0xFF030305),
  ],
  NyxBackdrop.eclipse => const [
    Color(0xFF0D0906),
    Color(0xFF060403),
    Color(0xFF000000),
  ],
};

/// A style to choose: a still thumbnail of its sky and a glass sample, in
/// its palette. Cheap to draw: plain gradients, no painter, no blur.
class _StyleCard extends StatelessWidget {
  const _StyleCard({
    required this.look,
    required this.name,
    required this.selected,
    required this.onTap,
  });

  /// The look with this style (and its palette).
  final NyxLook look;
  final String name;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final style = look.styleValue;
    final accent = look.accent;
    final radius = BorderRadius.circular(18);
    final sky = look.amoled
        ? const [Color(0xFF050505), Colors.black, Colors.black]
        : skyColors(style.backdrop);
    final sample = BorderRadius.circular(14 * style.radiusScale);
    return Semantics(
      button: true,
      selected: selected,
      label: name,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: 112,
          decoration: BoxDecoration(
            borderRadius: radius,
            border: Border.all(
              color: selected ? accent : Colors.white.withValues(alpha: 0.15),
              width: selected ? 2 : 1,
            ),
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: sky,
            ),
          ),
          child: ClipRRect(
            borderRadius: radius,
            child: Stack(
              fit: StackFit.expand,
              children: [
                // The style's two glows, as still radial washes.
                DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: RadialGradient(
                      center: const Alignment(-0.7, -0.6),
                      radius: 0.9,
                      colors: [
                        accent.withValues(alpha: 0.28),
                        accent.withValues(alpha: 0),
                      ],
                    ),
                  ),
                ),
                DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: RadialGradient(
                      center: const Alignment(0.8, 0.7),
                      radius: 0.9,
                      colors: [
                        style.partner.withValues(alpha: 0.22),
                        style.partner.withValues(alpha: 0),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 14, 12, 10),
                  child: Column(
                    children: [
                      Expanded(
                        child: Transform(
                          alignment: Alignment.center,
                          transform: Matrix4.skewX(style.skewed ? -0.12 : 0),
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              borderRadius: sample,
                              color: Colors.white.withValues(alpha: 0.08),
                              border: Border.all(
                                color: accent.withValues(alpha: 0.7),
                                width: 1.2 * style.border,
                              ),
                            ),
                            child: Center(
                              child: Icon(
                                Icons.power_settings_new_rounded,
                                color: accent,
                                size: 30,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        name,
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: NyxColors.text,
                          fontWeight: FontWeight.w600,
                          fontSize: 12.5,
                          height: 1.15,
                        ),
                      ),
                    ],
                  ),
                ),
                if (selected)
                  PositionedDirectional(
                    top: 6,
                    end: 6,
                    child: Icon(
                      Icons.check_circle_rounded,
                      size: 18,
                      color: accent,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// A curated palette: its swatch, glowing, and its name.
class _PaletteChip extends StatelessWidget {
  const _PaletteChip({
    required this.palette,
    required this.name,
    required this.selected,
    required this.onTap,
  });

  final NyxPalette palette;
  final String name;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = palette.color;
    return NyxGlass(
      skew: -0.14,
      tilt: false,
      color: c,
      glow: selected ? 1 : 0.7,
      selected: selected,
      onTap: onTap,
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [c, palette.partner],
              ),
              border: Border.all(color: Colors.white.withValues(alpha: 0.6)),
              boxShadow: [
                BoxShadow(color: c.withValues(alpha: 0.7), blurRadius: 10),
              ],
            ),
          ),
          const SizedBox(height: 6),
          Text(
            name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w600,
              color: selected ? onAccent(c) : NyxColors.text,
            ),
          ),
        ],
      ),
    );
  }
}

class _PresetTile extends StatelessWidget {
  const _PresetTile({
    required this.preset,
    required this.name,
    required this.selected,
    required this.onTap,
  });

  final NyxPreset preset;
  final String name;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => NyxGlass(
    skew: -0.14,
    tilt: false,
    color: preset.color,
    glow: selected ? 1 : 0.7,
    selected: selected,
    onTap: onTap,
    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.asset(
            preset.asset,
            width: 34,
            height: 34,
            errorBuilder: (_, _, _) =>
                Icon(Icons.shield_rounded, color: preset.color, size: 30),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          name,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w600,
            color: selected ? onAccent(preset.color) : NyxColors.text,
          ),
        ),
      ],
    ),
  );
}

class _SliderRow extends StatelessWidget {
  const _SliderRow({
    required this.icon,
    required this.label,
    required this.value,
    required this.min,
    required this.max,
    required this.shown,
    required this.onChanged,
  });

  final IconData icon;
  final String label;
  final double value;
  final double min;
  final double max;
  final String shown;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    final accent = NyxScope.of(context).accent;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 6, 12, 0),
      child: Column(
        children: [
          Row(
            children: [
              Icon(icon, color: accent, size: 20),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  label,
                  style: const TextStyle(color: NyxColors.text),
                ),
              ),
              Text(
                shown,
                textDirection: TextDirection.ltr,
                style: TextStyle(color: accent, fontWeight: FontWeight.w600),
              ),
            ],
          ),
          Slider(
            value: value.clamp(min, max),
            min: min,
            max: max,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}

/// A small color wheel, for the custom color's button.
class _HueWheel extends StatelessWidget {
  const _HueWheel({required this.size});

  final double size;

  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    decoration: const BoxDecoration(
      shape: BoxShape.circle,
      gradient: SweepGradient(
        colors: [
          Color(0xFFFF0000),
          Color(0xFFFFFF00),
          Color(0xFF00FF00),
          Color(0xFF00FFFF),
          Color(0xFF0000FF),
          Color(0xFFFF00FF),
          Color(0xFFFF0000),
        ],
      ),
    ),
  );
}

/// Any color: a hue ring to drag, saturation and brightness sliders, and
/// the hex code to type.
class _ColorPickerDialog extends StatefulWidget {
  const _ColorPickerDialog({required this.initial});

  final Color initial;

  @override
  State<_ColorPickerDialog> createState() => _ColorPickerDialogState();
}

class _ColorPickerDialogState extends State<_ColorPickerDialog> {
  late HSVColor _hsv = HSVColor.fromColor(widget.initial);
  late final _hex = TextEditingController(text: hexOf(widget.initial));

  Color get _color => _hsv.toColor();

  void _set(HSVColor hsv) => setState(() {
    _hsv = hsv;
    _hex.text = hexOf(hsv.toColor());
  });

  void _hueAt(Offset local, double size) {
    final c = Offset(size / 2, size / 2);
    final d = local - c;
    var deg = math.atan2(d.dy, d.dx) * 180 / math.pi;
    if (deg < 0) deg += 360;
    _set(_hsv.withHue(deg));
  }

  @override
  void dispose() {
    _hex.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    const size = 200.0;
    return AlertDialog(
      title: Text(l.nyxCustomColor),
      content: SizedBox(
        width: 300,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              GestureDetector(
                onPanDown: (d) => _hueAt(d.localPosition, size),
                onPanUpdate: (d) => _hueAt(d.localPosition, size),
                child: SizedBox.square(
                  dimension: size,
                  child: CustomPaint(
                    painter: _HueRingPainter(hue: _hsv.hue),
                    child: Center(
                      child: Container(
                        width: 84,
                        height: 84,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: _color,
                          boxShadow: [BoxShadow(color: _color, blurRadius: 22)],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  const Icon(Icons.water_drop_outlined, size: 20),
                  Expanded(
                    child: Slider(
                      value: _hsv.saturation,
                      onChanged: (v) => _set(_hsv.withSaturation(v)),
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  const Icon(Icons.brightness_6_outlined, size: 20),
                  Expanded(
                    child: Slider(
                      value: _hsv.value,
                      min: 0.2,
                      onChanged: (v) => _set(_hsv.withValue(v)),
                    ),
                  ),
                ],
              ),
              TextField(
                controller: _hex,
                textDirection: TextDirection.ltr,
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.tag_rounded),
                ),
                onChanged: (v) {
                  final c = parseHex(v);
                  if (c != null) setState(() => _hsv = HSVColor.fromColor(c));
                },
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(MaterialLocalizations.of(context).cancelButtonLabel),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(_color),
          child: Text(MaterialLocalizations.of(context).okButtonLabel),
        ),
      ],
    );
  }
}

class _HueRingPainter extends CustomPainter {
  _HueRingPainter({required this.hue});

  final double hue;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = (Offset.zero & size).deflate(14);
    canvas.drawArc(
      rect,
      0,
      2 * math.pi,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 24
        ..shader = SweepGradient(
          colors: [
            for (var h = 0; h <= 360; h += 60)
              HSVColor.fromAHSV(
                1,
                h % 360 == 0 && h > 0 ? 0 : h.toDouble(),
                1,
                1,
              ).toColor(),
          ],
        ).createShader(rect),
    );
    final a = hue * math.pi / 180;
    final c = rect.center + Offset(math.cos(a), math.sin(a)) * rect.width / 2;
    canvas.drawCircle(
      c,
      13,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3
        ..color = Colors.white,
    );
  }

  @override
  bool shouldRepaint(_HueRingPainter old) => old.hue != hue;
}
