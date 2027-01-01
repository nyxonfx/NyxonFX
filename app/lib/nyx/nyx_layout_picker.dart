import 'package:material_ui/material_ui.dart';

import '../app_settings.dart';
import '../l10n/app_localizations.dart';
import 'nyx_layout.dart';
import 'nyx_layout_art.dart';
import 'nyx_layout_home.dart';
import 'nyx_look.dart';
import 'nyx_theme.dart';
import 'nyx_widgets.dart';
import 'themes_page.dart' show applyLook;

/// A layout's name and what it is like.
String layoutName(AppLocalizations l, NyxLayout x) => switch (x) {
  NyxLayout.classic => l.nyxLayoutClassic,
  NyxLayout.neonGlass => l.nyxLayoutNeonGlass,
  NyxLayout.amoledPulse => l.nyxLayoutAmoledPulse,
  NyxLayout.dynamicAurora => l.nyxLayoutDynamicAurora,
  NyxLayout.earthOrbit => l.nyxLayoutEarthOrbit,
  NyxLayout.mintShield => l.nyxLayoutMintShield,
  NyxLayout.protonCore => l.nyxLayoutProtonCore,
  NyxLayout.emberOrbit => l.nyxLayoutEmberOrbit,
  NyxLayout.daylight => l.nyxLayoutDaylight,
};

String layoutHint(AppLocalizations l, NyxLayout x) => switch (x) {
  NyxLayout.classic => l.nyxLayoutClassicHint,
  NyxLayout.neonGlass => l.nyxLayoutNeonGlassHint,
  NyxLayout.amoledPulse => l.nyxLayoutAmoledPulseHint,
  NyxLayout.dynamicAurora => l.nyxLayoutDynamicAuroraHint,
  NyxLayout.earthOrbit => l.nyxLayoutEarthOrbitHint,
  NyxLayout.mintShield => l.nyxLayoutMintShieldHint,
  NyxLayout.protonCore => l.nyxLayoutProtonCoreHint,
  NyxLayout.emberOrbit => l.nyxLayoutEmberOrbitHint,
  NyxLayout.daylight => l.nyxLayoutDaylightHint,
};

/// A color combination's name.
String paletteName(AppLocalizations l, String id) => switch (id) {
  'violetMagenta' => l.nyxPalVioletMagenta,
  'cyberBlue' => l.nyxPalCyberBlue,
  'roseGold' => l.nyxPalRoseGold,
  'emerald' => l.nyxPalEmerald,
  'sunset' => l.nyxPalSunset,
  'magentaViolet' => l.nyxPalMagentaViolet,
  'mint' => l.nyxPalMint,
  'cyan' => l.nyxPalCyan,
  'amber' => l.nyxPalAmber,
  'red' => l.nyxPalRed,
  'auroraViolet' => l.nyxPalAurora,
  'northern' => l.nyxPalNorthern,
  'ocean' => l.nyxPalOcean,
  'flame' => l.nyxPalFlame,
  'candy' => l.nyxPalCandy,
  'slateTeal' => l.nyxPalSlateTeal,
  'slateViolet' => l.nyxPalSlateViolet,
  'graphite' => l.nyxPalGraphite,
  'midnightBlue' => l.nyxPalMidnightBlue,
  'warmAsh' => l.nyxPalWarmAsh,
  'aqua' => l.nyxPalAqua,
  'lime' => l.nyxPalLime,
  'violet' => l.nyxPalViolet,
  'northernGreen' => l.nyxPalNorthernGreen,
  'emeraldIce' => l.nyxPalEmeraldIce,
  'jade' => l.nyxPalJade,
  'toxicLime' => l.nyxPalToxicLime,
  'arcticTeal' => l.nyxPalArcticTeal,
  'ember' => l.nyxPalEmber,
  'copper' => l.nyxPalCopper,
  'lava' => l.nyxPalLava,
  'solarGold' => l.nyxPalSolarGold,
  'roseEmber' => l.nyxPalRoseEmber,
  'daylightTeal' => l.nyxPalDaylightTeal,
  'daylightOcean' => l.nyxPalOcean,
  'daylightLilac' => l.nyxPalDaylightLilac,
  'daylightForest' => l.nyxPalDaylightForest,
  'daylightCoral' => l.nyxPalDaylightCoral,
  _ => l.nyxPalWallpaper,
};

/// Themes › Layouts: a tile per layout with a small live preview; under a
/// designed one, its color combinations, a live preview, AMOLED black,
/// Dynamic color, the glass's transparency and blur (and AMOLED Pulse's
/// depth). Every change applies at once and is saved with the look.
class LayoutSection extends StatelessWidget {
  const LayoutSection({super.key, required this.settings});

  final AppSettings settings;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final look = settings.look;
    final current = look.layoutValue;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsetsDirectional.only(start: 4, bottom: 4),
          child: Text(
            l.nyxLayouts,
            style: TextStyle(
              color: NyxColors.text,
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsetsDirectional.only(start: 4, bottom: 12),
          child: Text(
            l.nyxLayoutsHint,
            style: TextStyle(color: NyxColors.muted, height: 1.4, fontSize: 13),
          ),
        ),
        LayoutBuilder(
          builder: (context, box) {
            final w = (box.maxWidth - 12) / 2;
            return Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                for (final x in NyxLayout.designed)
                  SizedBox(
                    width: w,
                    child: _LayoutTile(
                      layout: x,
                      look: look,
                      selected: x == current,
                      onTap: () => applyLook(settings, look.withLayout(x)),
                    ),
                  ),
              ],
            );
          },
        ),
        const SizedBox(height: 12),
        // Follow system: Daylight while the phone is in light mode, the
        // chosen layout otherwise.
        NyxGroup(
          title: l.nyxFollowSystem,
          children: [
            NyxRow(
              icon: Icons.brightness_auto_rounded,
              title: l.nyxFollowSystem,
              subtitle: l.nyxFollowSystemHint,
              toggle: look.followSystem,
              onToggle: (v) =>
                  applyLook(settings, look.copyWith(followSystem: v)),
            ),
          ],
        ),
        const SizedBox(height: 4),
        if (!current.isClassic) _LayoutControls(settings: settings),
      ],
    );
  }
}

/// One layout: a miniature of its home (its sky, its power button and a
/// bar of its glass) in its chosen colors, the name and a line on it.
class _LayoutTile extends StatelessWidget {
  const _LayoutTile({
    required this.layout,
    required this.look,
    required this.selected,
    required this.onTap,
  });

  final NyxLayout layout;
  final NyxLook look;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final mini = layout.isClassic
        ? look.copyWith(layout: 'classic')
        : look.withLayout(layout);
    final spec = mini.spec;
    final scope = NyxScope.of(context);
    final preview = ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: SizedBox(
        height: 132,
        child: NyxScope(
          look: mini,
          child: Stack(
            fit: StackFit.expand,
            children: [
              CustomPaint(
                painter: layout.isClassic
                    ? _ClassicSky(spec)
                    : NyxLayoutSkyPainter(
                        layout: layout,
                        accent: spec.accent,
                        partner: spec.partner,
                        tertiary: spec.third,
                        baseTop: spec.baseTop,
                        baseBottom: spec.baseBottom,
                        amoled: mini.amoled,
                      ),
              ),
              Column(
                children: [
                  const SizedBox(height: 10),
                  Expanded(
                    child: IgnorePointer(
                      child: layout.isClassic
                          ? Center(
                              child: Container(
                                width: 60,
                                height: 60,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: spec.cardBottom,
                                  border: Border.all(
                                    color: spec.accent,
                                    width: 4,
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: spec.accent.withValues(alpha: 0.5),
                                      blurRadius: 16,
                                    ),
                                  ],
                                ),
                                child: Icon(
                                  Icons.power_settings_new_rounded,
                                  color: spec.accent,
                                  size: 26,
                                ),
                              ),
                            )
                          : FittedBox(
                              child: NyxLayoutPower(
                                on: true,
                                busy: false,
                                onTap: null,
                                size: 150,
                              ),
                            ),
                    ),
                  ),
                  _miniBar(spec),
                  const SizedBox(height: 8),
                ],
              ),
            ],
          ),
        ),
      ),
    );
    return Semantics(
      selected: selected,
      button: true,
      label: layoutName(l, layout),
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Colors.white.withValues(alpha: 0.04),
            border: Border.all(
              color: selected
                  ? scope.accent
                  : Colors.white.withValues(alpha: 0.08),
              width: selected ? 2 : 1,
            ),
            boxShadow: [
              if (selected)
                BoxShadow(
                  color: scope.accent.withValues(alpha: 0.35),
                  blurRadius: 18,
                  spreadRadius: -6,
                ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              preview,
              Padding(
                padding: const EdgeInsets.fromLTRB(6, 8, 4, 2),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        layoutName(l, layout),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: NyxColors.text,
                          fontWeight: FontWeight.w700,
                          fontSize: 14,
                        ),
                      ),
                    ),
                    Icon(
                      selected
                          ? Icons.check_circle_rounded
                          : Icons.radio_button_unchecked_rounded,
                      size: 18,
                      color: selected ? scope.accent : NyxColors.muted,
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(6, 0, 4, 4),
                child: Text(
                  layoutHint(l, layout),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: NyxColors.muted,
                    fontSize: 11,
                    height: 1.3,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// A miniature bottom bar in the layout's shape.
  Widget _miniBar(NyxSpec spec) {
    final r = BorderRadius.circular(
      (spec.layout.isClassic ? 10 : spec.layout.navRadius) * 0.45,
    );
    return Container(
      height: 18,
      margin: const EdgeInsets.symmetric(horizontal: 14),
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        borderRadius: r,
        color: switch (spec.layout) {
          NyxLayout.amoledPulse => Colors.black,
          NyxLayout.mintShield ||
          NyxLayout.protonCore ||
          NyxLayout.emberOrbit => const Color(0xFF111314),
          NyxLayout.daylight => Colors.white,
          _ => spec.cardBottom.withValues(alpha: 0.8),
        },
        border: Border.all(color: spec.hairline),
      ),
      child: Row(
        children: [
          Container(
            width: 34,
            decoration: BoxDecoration(
              borderRadius: r,
              gradient: LinearGradient(
                colors: switch (spec.layout) {
                  // A raised slate tile; a lit mint pill.
                  NyxLayout.earthOrbit => [
                    Color.lerp(spec.cardTop, spec.accent, 0.35)!,
                    Color.lerp(spec.cardTop, spec.accent, 0.2)!,
                  ],
                  NyxLayout.mintShield ||
                  NyxLayout.protonCore ||
                  NyxLayout.emberOrbit ||
                  NyxLayout.daylight => [
                    spec.accent,
                    Color.lerp(spec.accent, Colors.white, 0.2)!,
                  ],
                  _ => [spec.accent, spec.partner],
                },
              ),
              boxShadow: [
                if (spec.layout.isMint)
                  BoxShadow(
                    color: spec.accent.withValues(alpha: 0.6),
                    blurRadius: 8,
                  ),
              ],
            ),
          ),
          for (var i = 0; i < 3; i++)
            Expanded(
              child: Center(
                child: Container(
                  width: 6,
                  height: 6,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: spec.muted.withValues(alpha: 0.6),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _ClassicSky extends CustomPainter {
  const _ClassicSky(this.spec);

  final NyxSpec spec;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    canvas.drawRect(
      rect,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [spec.baseTop, spec.baseBottom],
        ).createShader(rect),
    );
  }

  @override
  bool shouldRepaint(_ClassicSky old) => old.spec != spec;
}

/// The chosen designed layout's controls.
class _LayoutControls extends StatelessWidget {
  const _LayoutControls({required this.settings});

  final AppSettings settings;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final look = settings.look;
    final layout = look.layoutValue;
    final chosen = look.paletteIdOf(layout);
    final wallpaper = NyxDynamic.color.value;
    final spec = look.spec;
    Widget slider(
      String title,
      String value,
      double v,
      double min,
      double max,
      ValueChanged<double> onChanged,
    ) => Padding(
      padding: const EdgeInsets.fromLTRB(14, 8, 12, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(color: NyxColors.text, fontSize: 14.5),
                ),
              ),
              Text(
                value,
                textDirection: TextDirection.ltr,
                style: TextStyle(
                  color: spec.accent,
                  fontWeight: FontWeight.w600,
                  fontFamily: layout.numberFont,
                  fontFamilyFallback: layoutFallback,
                ),
              ),
            ],
          ),
          Slider(
            value: v.clamp(min, max),
            min: min,
            max: max,
            onChanged: onChanged,
          ),
        ],
      ),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        NyxGroup(
          title: l.nyxLayoutColors,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 6, 8, 10),
              child: _LayoutPreview(look: look),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(6, 4, 6, 8),
              child: Wrap(
                alignment: WrapAlignment.spaceAround,
                spacing: 4,
                runSpacing: 12,
                children: [
                  for (final p in layout.palettes)
                    _PaletteSwatch(
                      palette: p,
                      name: paletteName(l, p.id),
                      selected: !look.dynamicColor && p.id == chosen,
                      onTap: () =>
                          applyLook(settings, look.withLayoutPalette(p.id)),
                    ),
                  if (wallpaper != null)
                    _PaletteSwatch(
                      palette: dynamicPalette(wallpaper),
                      name: l.nyxPalWallpaper,
                      selected: look.dynamicColor,
                      onTap: () => applyLook(
                        settings,
                        look.copyWith(dynamicColor: true),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
        NyxGroup(
          title: layoutName(l, layout),
          children: [
            NyxRow(
              icon: Icons.contrast_rounded,
              title: l.nyxLayoutAmoled,
              subtitle: l.nyxLayoutAmoledHint,
              toggle: look.amoled,
              onToggle: (v) => applyLook(settings, look.copyWith(amoled: v)),
            ),
            NyxRow(
              icon: Icons.wallpaper_rounded,
              title: l.nyxLayoutDynamic,
              subtitle: wallpaper == null
                  ? l.nyxLayoutDynamicNone
                  : l.nyxLayoutDynamicHint,
              toggle: wallpaper != null && look.dynamicColor,
              onToggle: wallpaper == null
                  ? null
                  : (v) => applyLook(settings, look.copyWith(dynamicColor: v)),
            ),
            if (layout == NyxLayout.amoledPulse)
              NyxRow(
                icon: Icons.view_in_ar_rounded,
                title: l.nyxLayoutDepth,
                subtitle: l.nyxLayoutDepthHint,
                toggle: look.depth3d,
                onToggle: (v) => applyLook(settings, look.copyWith(depth3d: v)),
              ),
            slider(
              l.nyxLayoutGlass,
              '${((1 - look.glassOpacity) * 100).round()}%',
              // Transparency: the slider's right is clearer glass.
              NyxLook.maxOpacity + NyxLook.minOpacity - look.glassOpacity,
              NyxLook.minOpacity,
              NyxLook.maxOpacity,
              (v) => applyLook(
                settings,
                look.copyWith(
                  glassOpacity: NyxLook.maxOpacity + NyxLook.minOpacity - v,
                ),
              ),
            ),
            slider(
              l.nyxLayoutBlur,
              look.blur.round().toString(),
              look.blur,
              0,
              NyxLook.maxBlur,
              (v) => applyLook(settings, look.copyWith(blur: v)),
            ),
            if (!look.fullEffects)
              Padding(
                padding: const EdgeInsets.fromLTRB(14, 0, 14, 10),
                child: Text(
                  l.nyxLayoutBlurHint,
                  style: TextStyle(color: NyxColors.muted, fontSize: 12),
                ),
              ),
          ],
        ),
      ],
    );
  }
}

/// A color combination: a pie of its three colors in a ring when chosen,
/// its name under it.
class _PaletteSwatch extends StatelessWidget {
  const _PaletteSwatch({
    required this.palette,
    required this.name,
    required this.selected,
    required this.onTap,
  });

  final NyxLayoutPalette palette;
  final String name;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final p = palette;
    return Semantics(
      button: true,
      selected: selected,
      label: name,
      child: GestureDetector(
        onTap: onTap,
        child: SizedBox(
          width: 70,
          child: Column(
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 160),
                width: 50,
                height: 50,
                padding: const EdgeInsets.all(3),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: selected ? NyxColors.text : Colors.transparent,
                    width: 2,
                  ),
                ),
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: SweepGradient(
                      colors: [
                        p.accent,
                        p.accent,
                        p.partner,
                        p.partner,
                        p.tertiary,
                        p.tertiary,
                        p.ink,
                        p.ink,
                      ],
                      stops: const [0, 0.4, 0.4, 0.7, 0.7, 0.9, 0.9, 1],
                    ),
                    boxShadow: [
                      if (selected)
                        BoxShadow(
                          color: p.accent.withValues(alpha: 0.5),
                          blurRadius: 14,
                        ),
                    ],
                  ),
                  child: selected
                      ? const Icon(
                          Icons.check_rounded,
                          color: Colors.white,
                          size: 20,
                          shadows: [Shadow(blurRadius: 6)],
                        )
                      : null,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                name,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: selected ? NyxColors.text : NyxColors.muted,
                  fontSize: 11,
                  height: 1.2,
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The live preview of the chosen layout and colors: its power button,
/// "Protected" with a line of body text, and a Connect button, on a card
/// of its glass.
class _LayoutPreview extends StatelessWidget {
  const _LayoutPreview({required this.look});

  final NyxLook look;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final spec = look.spec;
    return NyxGlass(
      selected: false,
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          IgnorePointer(
            child: SizedBox(
              width: 78,
              height: 78,
              child: FittedBox(
                child: NyxLayoutPower(
                  on: true,
                  busy: false,
                  onTap: null,
                  size: 160,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l.nyxCustomPreviewTitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: NyxColors.text,
                    fontWeight: FontWeight.w800,
                    fontSize: 15,
                    fontFamily: spec.layout.displayFont,
                    fontFamilyFallback: layoutFallback,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  l.nyxCustomPreviewBody,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(color: NyxColors.muted, fontSize: 11.5),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 112),
            child: NyxButton(
              filled: true,
              label: l.nyxCustomPreviewButton,
              onPressed: () {},
            ),
          ),
        ],
      ),
    );
  }
}
