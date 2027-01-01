import 'package:material_ui/material_ui.dart';

import 'nyx_look.dart';

/// The layouts of Themes › Layouts: the whole screen's design. Classic is
/// the NX themes' look; the designed ones follow the design boards in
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
  dynamicAurora,

  /// Muted slate-blue, soft neumorphic cards, a dark planet with a rim of
  /// light and thin numerals; no neon.
  earthOrbit,

  /// Pure black, rounded dark-grey cards and a glowing mint power button
  /// on a dotted world.
  mintShield,

  /// Proton Secure Core, the app's main design: near-black charcoal under
  /// an emerald aurora and faint wireframe mountains, cards with glowing
  /// metallic corner brackets, and the connect button as a glass-dome
  /// emerald orb with an atom ring. Built on Mint Shield's pieces.
  protonCore,

  /// Ember Orbit: pure black round a molten-orange glow, copper corner
  /// brackets, a molten-amber orb in three atom orbits with the servers as
  /// hexagon badges on a constellation ring. Built on Proton Secure Core.
  emberOrbit,

  /// Daylight, the light layout: white cards on a soft lavender-to-mint
  /// sky, teal accents and dark slate text; a big teal power button over
  /// a faint dotted world. Also what "Follow system" shows while the phone
  /// is in light mode.
  daylight;

  static NyxLayout byName(String name) =>
      NyxLayout.values.asNameMap()[name] ?? NyxLayout.protonCore;

  /// The app's main design: a new install's layout, and the look of the
  /// Firefox and Public Configs homes.
  static const main = protonCore;

  /// The designed layouts, in the order of the Themes page. Classic and
  /// AMOLED Pulse are no longer offered (a saved choice of either loads as
  /// [main]); their code stays for the pieces other layouts share.
  static const designed = [
    protonCore,
    neonGlass,
    dynamicAurora,
    earthOrbit,
    mintShield,
    emberOrbit,
    daylight,
  ];

  bool get isClassic => this == classic;

  /// Mint Shield and the layout built on it (Proton Secure Core): black
  /// cards, the mint pill tabs and bar, the server cards and place list.
  bool get isMint =>
      this == mintShield ||
      this == protonCore ||
      this == emberOrbit ||
      this == daylight;

  /// The layouts whose cards wear glowing metallic corner brackets.
  bool get isBracketed => this == protonCore || this == emberOrbit;

  /// The tokens of the boards: corner radii in logical pixels.
  double get cardRadius => switch (this) {
    classic => 22,
    neonGlass => 24,
    amoledPulse => 14,
    dynamicAurora => 28,
    earthOrbit => 24,
    mintShield => 24,
    protonCore => 24,
    emberOrbit => 24,
    daylight => 24,
  };

  /// A small tile (a stat, a location card).
  double get tileRadius => switch (this) {
    classic => 18,
    neonGlass => 18,
    amoledPulse => 10,
    dynamicAurora => 26,
    earthOrbit => 18,
    mintShield => 20,
    protonCore => 20,
    emberOrbit => 20,
    daylight => 20,
  };

  /// A button or a field.
  double get controlRadius => switch (this) {
    classic => 16,
    neonGlass => 15,
    amoledPulse => 6,
    dynamicAurora => 18,
    earthOrbit => 16,
    mintShield => 18,
    protonCore => 18,
    emberOrbit => 18,
    daylight => 18,
  };

  /// The bottom bar.
  double get navRadius => switch (this) {
    classic => 24,
    neonGlass => 32,
    amoledPulse => 14,
    dynamicAurora => 28,
    earthOrbit => 26,
    mintShield => 30,
    protonCore => 30,
    emberOrbit => 30,
    daylight => 30,
  };

  /// A chip or a tag.
  double get chipRadius => switch (this) {
    classic => 12,
    neonGlass => 999,
    amoledPulse => 4,
    dynamicAurora => 10,
    earthOrbit => 999,
    mintShield => 999,
    protonCore => 999,
    emberOrbit => 999,
    daylight => 999,
  };

  /// The face of the big numerals (the timer, the stats): Latin only; a
  /// Persian digit falls back to Vazirmatn ([layoutFallback]).
  String? get numberFont => switch (this) {
    classic => null,
    neonGlass => 'SpaceGrotesk',
    amoledPulse => 'JetBrainsMono',
    dynamicAurora => 'Sora',
    earthOrbit => 'Sora',
    mintShield => 'Sora',
    protonCore => 'Sora',
    emberOrbit => 'Sora',
    daylight => 'Sora',
  };

  /// The face of titles in English (Persian keeps Vazirmatn).
  String? get displayFont => switch (this) {
    classic => null,
    neonGlass => 'SpaceGrotesk',
    amoledPulse => null,
    dynamicAurora => 'Sora',
    earthOrbit => 'Sora',
    mintShield => 'Sora',
    protonCore => 'Sora',
    emberOrbit => 'Sora',
    daylight => 'Sora',
  };

  /// The weight of the timer's digits on the boards.
  FontWeight get numberWeight => switch (this) {
    classic => FontWeight.w600,
    neonGlass => FontWeight.w600,
    amoledPulse => FontWeight.w300,
    dynamicAurora => FontWeight.w800,
    earthOrbit => FontWeight.w300,
    mintShield => FontWeight.w300,
    protonCore => FontWeight.w300,
    emberOrbit => FontWeight.w300,
    daylight => FontWeight.w300,
  };

  /// The color combinations of this layout, the first its default.
  List<NyxLayoutPalette> get palettes => switch (this) {
    classic => const [],
    neonGlass => neonGlassPalettes,
    amoledPulse => amoledPulsePalettes,
    dynamicAurora => dynamicAuroraPalettes,
    earthOrbit => earthOrbitPalettes,
    mintShield => mintShieldPalettes,
    protonCore => protonCorePalettes,
    emberOrbit => emberOrbitPalettes,
    daylight => daylightPalettes,
  };

  /// The palette [id] of this layout, or its first.
  /// A home mode's own combination ([auroraModePalettes]) is found too,
  /// though the Themes page does not offer it.
  NyxLayoutPalette palette(String? id) =>
      palettes.where((p) => p.id == id).firstOrNull ??
      (this == dynamicAurora
          ? auroraModePalettes.where((p) => p.id == id).firstOrNull
          : null) ??
      palettes.first;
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

/// Earth Orbit: muted teal on slate (the board's), slate violet, graphite,
/// midnight blue and warm ash; soft tones, never neon.
const earthOrbitPalettes = [
  NyxLayoutPalette(
    'slateTeal',
    Color(0xFF5FC8B8),
    Color(0xFF9B8CFF),
    Color(0xFFFF8A3D),
    ink: Color(0xFFE4E8EE),
  ),
  NyxLayoutPalette(
    'slateViolet',
    Color(0xFF9B8CFF),
    Color(0xFF5FC8B8),
    Color(0xFFFF8A3D),
    ink: Color(0xFFE6E4F2),
  ),
  NyxLayoutPalette(
    'graphite',
    Color(0xFFB7C0CC),
    Color(0xFF7FA6C9),
    Color(0xFFFF8A3D),
    ink: Color(0xFFE8EAED),
  ),
  NyxLayoutPalette(
    'midnightBlue',
    Color(0xFF6FA8FF),
    Color(0xFF9B8CFF),
    Color(0xFFFF8A3D),
    ink: Color(0xFFE2E9F4),
  ),
  NyxLayoutPalette(
    'warmAsh',
    Color(0xFFD9B98C),
    Color(0xFFC79B8C),
    Color(0xFFFF8A3D),
    ink: Color(0xFFEEE8E0),
  ),
];

/// Mint Shield: mint (the board's) with coral and gold, aqua, lime, violet
/// and amber; all on black.
const mintShieldPalettes = [
  NyxLayoutPalette(
    'mint',
    Color(0xFF2EE6B8),
    Color(0xFFFF6B5A),
    Color(0xFFF5B942),
    ink: Color(0xFFF2F5F4),
  ),
  NyxLayoutPalette(
    'aqua',
    Color(0xFF34D6F0),
    Color(0xFFFF6B5A),
    Color(0xFFF5B942),
    ink: Color(0xFFF0F5F7),
  ),
  NyxLayoutPalette(
    'lime',
    Color(0xFFA6EB3C),
    Color(0xFFFF6B5A),
    Color(0xFFF5B942),
    ink: Color(0xFFF3F6EE),
  ),
  NyxLayoutPalette(
    'violet',
    Color(0xFFA98BFF),
    Color(0xFFFF6B5A),
    Color(0xFFF5B942),
    ink: Color(0xFFF3F1F8),
  ),
  NyxLayoutPalette(
    'amber',
    Color(0xFFFFB547),
    Color(0xFFFF6B5A),
    Color(0xFF2EE6B8),
    ink: Color(0xFFF7F3EC),
  ),
];

/// Proton Secure Core: Northern Green (the board's emerald into teal)
/// first, then emerald ice, jade, toxic lime and arctic teal; all on
/// near-black charcoal.
const protonCorePalettes = [
  northernGreenPalette,
  NyxLayoutPalette(
    'emeraldIce',
    Color(0xFF3DF2A6),
    Color(0xFF5EE7FF),
    Color(0xFF19C37D),
    ink: Color(0xFFE2FFF4),
  ),
  NyxLayoutPalette(
    'jade',
    Color(0xFF19C37D),
    Color(0xFF2BE3C4),
    Color(0xFF8CF5C0),
    ink: Color(0xFFDDF8EC),
  ),
  NyxLayoutPalette(
    'toxicLime',
    Color(0xFF9CF03C),
    Color(0xFF2BE38B),
    Color(0xFF14C9B0),
    ink: Color(0xFFF0FFE2),
  ),
  NyxLayoutPalette(
    'arcticTeal',
    Color(0xFF22E0D0),
    Color(0xFF2BE38B),
    Color(0xFF6FA8FF),
    ink: Color(0xFFDDFBF8),
  ),
];

/// Ember Orbit: molten orange into amber (the board's) first, then
/// copper, lava red, solar gold and rose ember; all on black.
const emberOrbitPalettes = [
  NyxLayoutPalette(
    'ember',
    Color(0xFFFF7A1A),
    Color(0xFFFFB347),
    Color(0xFFFF4D1A),
    ink: Color(0xFFFFF1E6),
  ),
  NyxLayoutPalette(
    'copper',
    Color(0xFFE08A4F),
    Color(0xFFFFC08A),
    Color(0xFFB8643A),
    ink: Color(0xFFFBEFE6),
  ),
  NyxLayoutPalette(
    'lava',
    Color(0xFFFF5A36),
    Color(0xFFFF9A3D),
    Color(0xFFFFC94D),
    ink: Color(0xFFFFEDE8),
  ),
  NyxLayoutPalette(
    'solarGold',
    Color(0xFFFFB627),
    Color(0xFFFFD98A),
    Color(0xFFFF7A1A),
    ink: Color(0xFFFFF6E2),
  ),
  NyxLayoutPalette(
    'roseEmber',
    Color(0xFFFF7A6B),
    Color(0xFFFFB38A),
    Color(0xFFFF4D6D),
    ink: Color(0xFFFFEEEA),
  ),
];

/// Daylight: teal (#14A89A into #2BC9B4, the board's) first, then ocean,
/// lilac, forest and coral; dark slate text on white cards.
const daylightPalettes = [
  NyxLayoutPalette(
    'daylightTeal',
    Color(0xFF14A89A),
    Color(0xFF2BC9B4),
    Color(0xFF7C6CF2),
    ink: Color(0xFF1E2433),
  ),
  NyxLayoutPalette(
    'daylightOcean',
    Color(0xFF2B7FD9),
    Color(0xFF4FB3F0),
    Color(0xFF14A89A),
    ink: Color(0xFF1E2433),
  ),
  NyxLayoutPalette(
    'daylightLilac',
    Color(0xFF7C5CE6),
    Color(0xFFA98BFF),
    Color(0xFF14A89A),
    ink: Color(0xFF1E2433),
  ),
  NyxLayoutPalette(
    'daylightForest',
    Color(0xFF2E9B57),
    Color(0xFF5BC47E),
    Color(0xFF2B7FD9),
    ink: Color(0xFF1E2433),
  ),
  NyxLayoutPalette(
    'daylightCoral',
    Color(0xFFE2574C),
    Color(0xFFFF8A7A),
    Color(0xFF14A89A),
    ink: Color(0xFF1E2433),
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

/// Dynamic Aurora's combinations that belong to a home mode, not to the
/// Themes page: Northern Green, the aurora borealis's green into teal,
/// which the Proton VPN home wears.
const auroraModePalettes = [northernGreenPalette];

/// Proton VPN's Dynamic Aurora: aurora-borealis green (#2BE38B) with a
/// teal-green partner and a deeper green third.
const northernGreenPalette = NyxLayoutPalette(
  'northernGreen',
  Color(0xFF2BE38B),
  Color(0xFF14C9B0),
  Color(0xFF19C37D),
  ink: Color(0xFFDDFFEF),
);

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
