import 'package:material_ui/material_ui.dart';

import 'nyx_look.dart';

/// The layouts of Themes › Layouts: the whole screen's design. Classic is
/// the NX themes' look; the other three follow the design boards in
/// 04_ui_mockups/variants_ref. Each has its own color combinations
/// ([NyxLayoutPalette]), and every page reads the chosen one through
/// NyxSpec.layout.
enum NyxLayout {
  /// The NX themes (NX Teal and the others, and Custom).
  classic,

  /// Glassmorphism violet panels, a dotted globe behind a glowing ring.
  neonGlass,

  /// True-black HUD: thin neon line-art, tick-mark rings, mono numerals.
  amoledPulse,

  /// Aurora gradients, bold type and Material You shapes.
  dynamicAurora;

  static NyxLayout byName(String name) =>
      NyxLayout.values.asNameMap()[name] ?? NyxLayout.neonGlass;

  /// The designed layouts, in the order of the Themes page.
  static const designed = [neonGlass, amoledPulse, dynamicAurora];

  bool get isClassic => this == classic;

  /// The tokens of the boards: corner radii in logical pixels.
  double get cardRadius => switch (this) {
    classic => 22,
    neonGlass => 24,
    amoledPulse => 14,
    dynamicAurora => 28,
  };

  /// A small tile (a stat, a location card).
  double get tileRadius => switch (this) {
    classic => 18,
    neonGlass => 18,
    amoledPulse => 10,
    dynamicAurora => 26,
  };

  /// A button or a field.
  double get controlRadius => switch (this) {
    classic => 16,
    neonGlass => 15,
    amoledPulse => 6,
    dynamicAurora => 18,
  };

  /// The bottom bar.
  double get navRadius => switch (this) {
    classic => 24,
    neonGlass => 32,
    amoledPulse => 14,
    dynamicAurora => 28,
  };

  /// A chip or a tag.
  double get chipRadius => switch (this) {
    classic => 12,
    neonGlass => 999,
    amoledPulse => 4,
    dynamicAurora => 10,
  };

  /// The face of the big numerals (the timer, the stats): Latin only; a
  /// Persian digit falls back to Vazirmatn ([layoutFallback]).
  String? get numberFont => switch (this) {
    classic => null,
    neonGlass => 'SpaceGrotesk',
    amoledPulse => 'JetBrainsMono',
    dynamicAurora => 'Sora',
  };

  /// The face of titles in English (Persian keeps Vazirmatn).
  String? get displayFont => switch (this) {
    classic => null,
    neonGlass => 'SpaceGrotesk',
    amoledPulse => null,
    dynamicAurora => 'Sora',
  };

  /// The weight of the timer's digits on the boards.
  FontWeight get numberWeight => switch (this) {
    classic => FontWeight.w600,
    neonGlass => FontWeight.w600,
    amoledPulse => FontWeight.w300,
    dynamicAurora => FontWeight.w800,
  };

  /// The color combinations of this layout, the first its default.
  List<NyxLayoutPalette> get palettes => switch (this) {
    classic => const [],
    neonGlass => neonGlassPalettes,
    amoledPulse => amoledPulsePalettes,
    dynamicAurora => dynamicAuroraPalettes,
  };

  /// The palette [id] of this layout, or its first.
  NyxLayoutPalette palette(String? id) =>
      palettes.where((p) => p.id == id).firstOrNull ?? palettes.first;
}

/// The fonts a designed layout's numerals and titles fall back to: Persian
/// letters and digits in Vazirmatn, never a missing-glyph box.
const layoutFallback = ['Inter', 'Vazirmatn'];

/// One color combination of a layout: its accent, the partner of its
/// gradients and glows, a third color (the aurora's blue, the HUD's mint)
/// and a light ink for filled cards.
@immutable
class NyxLayoutPalette {
  const NyxLayoutPalette(
    this.id,
    this.accent,
    this.partner,
    this.tertiary, {
    this.ink = const Color(0xFFF0E6FF),
  });

  final String id;
  final Color accent;
  final Color partner;
  final Color tertiary;

  /// Text and the light fill of a chosen card.
  final Color ink;
}

/// Neon Glass: violet and magenta (the board's), cyber blue, rose gold,
/// emerald and sunset.
const neonGlassPalettes = [
  NyxLayoutPalette(
    'violetMagenta',
    Color(0xFFA970FF),
    Color(0xFFFF4FCB),
    Color(0xFF4F8BFF),
  ),
  NyxLayoutPalette(
    'cyberBlue',
    Color(0xFF4F8BFF),
    Color(0xFF22E5FF),
    Color(0xFFA970FF),
    ink: Color(0xFFE6F0FF),
  ),
  NyxLayoutPalette(
    'roseGold',
    Color(0xFFF0A07A),
    Color(0xFFFF6FA8),
    Color(0xFFFFD39A),
    ink: Color(0xFFFFEDE4),
  ),
  NyxLayoutPalette(
    'emerald',
    Color(0xFF2EE6A0),
    Color(0xFF22C3FF),
    Color(0xFFB7FF6A),
    ink: Color(0xFFE4FFF4),
  ),
  NyxLayoutPalette(
    'sunset',
    Color(0xFFFF8A4C),
    Color(0xFFFF4F8B),
    Color(0xFFFFC24F),
    ink: Color(0xFFFFEDE2),
  ),
];

/// AMOLED Pulse: magenta and violet (the board's), mint, cyan, amber, red.
const amoledPulsePalettes = [
  NyxLayoutPalette(
    'magentaViolet',
    Color(0xFFA96BFF),
    Color(0xFFFF2BD6),
    Color(0xFF33FFB4),
    ink: Color(0xFFE0CFFF),
  ),
  NyxLayoutPalette(
    'mint',
    Color(0xFF33FFB4),
    Color(0xFF22E5FF),
    Color(0xFFA96BFF),
    ink: Color(0xFFD6FFF0),
  ),
  NyxLayoutPalette(
    'cyan',
    Color(0xFF22D8FF),
    Color(0xFF4F8BFF),
    Color(0xFF33FFB4),
    ink: Color(0xFFD4F6FF),
  ),
  NyxLayoutPalette(
    'amber',
    Color(0xFFFFB547),
    Color(0xFFFF6A3D),
    Color(0xFF33FFB4),
    ink: Color(0xFFFFEBCC),
  ),
  NyxLayoutPalette(
    'red',
    Color(0xFFFF4D6D),
    Color(0xFFFF9F43),
    Color(0xFF33FFB4),
    ink: Color(0xFFFFD9DF),
  ),
];

/// Dynamic Aurora: violet, magenta and blue (the board's), northern green,
/// ocean, flame and candy.
const dynamicAuroraPalettes = [
  NyxLayoutPalette(
    'auroraViolet',
    Color(0xFFC3A1FF),
    Color(0xFFFF4FCB),
    Color(0xFF4F7BFF),
    ink: Color(0xFFEFE4FF),
  ),
  NyxLayoutPalette(
    'northern',
    Color(0xFF52F2B8),
    Color(0xFF4F7BFF),
    Color(0xFFB98CFF),
    ink: Color(0xFFDDFFF1),
  ),
  NyxLayoutPalette(
    'ocean',
    Color(0xFF6CCBFF),
    Color(0xFF4F6BFF),
    Color(0xFF3DF5E0),
    ink: Color(0xFFDDF3FF),
  ),
  NyxLayoutPalette(
    'flame',
    Color(0xFFFF9A5C),
    Color(0xFFFF4F6D),
    Color(0xFFFFC24F),
    ink: Color(0xFFFFE9DC),
  ),
  NyxLayoutPalette(
    'candy',
    Color(0xFFFF8ADF),
    Color(0xFF9C7BFF),
    Color(0xFF7AE7FF),
    ink: Color(0xFFFFE6F7),
  ),
];

/// The four tones Material You draws from the wallpaper's [seed]: the
/// accent itself, a partner a third of the wheel on, a tertiary the other
/// way and a pale ink.
NyxLayoutPalette dynamicPalette(Color seed) {
  final hsl = HSLColor.fromColor(seed);
  Color turn(double deg, {double? s, double? l}) => hsl
      .withHue((hsl.hue + deg) % 360)
      .withSaturation((s ?? hsl.saturation).clamp(0.0, 1.0))
      .withLightness((l ?? hsl.lightness).clamp(0.0, 1.0))
      .toColor();
  final accent = turn(0, s: hsl.saturation.clamp(0.45, 1.0), l: 0.74);
  return NyxLayoutPalette(
    'dynamic',
    accent,
    turn(60, s: 0.85, l: 0.64),
    turn(-60, s: 0.8, l: 0.62),
    ink: turn(0, s: 0.6, l: 0.93),
  );
}

extension NyxLookLayout on NyxLook {
  NyxLayout get layoutValue => NyxLayout.byName(layout);

  /// The chosen palette's id of [l] (its first when none was chosen).
  String paletteIdOf(NyxLayout l) => l.palette(layoutPalettes[l.name]).id;

  /// This look with [l] chosen; its palette is the one chosen before.
  NyxLook withLayout(NyxLayout l) => copyWith(layout: l.name);

  /// This look with [paletteId] chosen for the current layout.
  NyxLook withLayoutPalette(String paletteId) => copyWith(
    layoutPalettes: {...layoutPalettes, layout: paletteId},
    dynamicColor: false,
  );
}
