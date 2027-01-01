import 'dart:io' show Platform;

import 'package:dynamic_color/dynamic_color.dart';
import 'package:material_ui/material_ui.dart';

import 'nyx_layout.dart';
import 'nyx_look.dart';

/// The neon presets of the Themes page. Each has a launcher icon of its
/// own: [alias] is its `<activity-alias>` in AndroidManifest.xml and
/// NyxBridge.kt, [asset] its in-app logo (tool/nyx/nyx_icons.py).
enum NyxPreset {
  cyberCyan(Color(0xFF00E5FF), 'IconCyan', 'cyan'),
  neonViolet(Color(0xFF8B3DFF), 'IconViolet', 'violet'),
  toxicGreen(Color(0xFF39FF88), 'IconGreen', 'green'),
  hotMagenta(Color(0xFFFF2E88), 'IconMagenta', 'magenta'),
  solarGold(Color(0xFFFFB547), 'IconGold', 'gold'),
  iceBlue(Color(0xFF7FD8FF), 'IconIce', 'ice');

  const NyxPreset(this.color, this.alias, this.file);

  final Color color;
  final String alias;
  final String file;

  String get asset => 'assets/nyx/logo_$file.webp';

  static NyxPreset byName(String name) =>
      NyxPreset.values.asNameMap()[name] ?? NyxPreset.cyberCyan;

  /// The preset nearest to [c], for the launcher icon of a custom color:
  /// Android can show only icons built into the app. Hue counts most (a
  /// dark or pale shade of a color is still that color), then lightness.
  static NyxPreset nearest(Color c) {
    final target = HSVColor.fromColor(c);
    double distance(NyxPreset p) {
      final h = HSVColor.fromColor(p.color);
      var dh = (h.hue - target.hue).abs();
      if (dh > 180) dh = 360 - dh;
      // A grey has no hue to speak of: lightness decides.
      final weight = target.saturation < 0.15 ? 0.1 : 1.0;
      return weight * dh / 180 +
          0.35 * (h.saturation - target.saturation).abs() +
          0.25 * (h.value - target.value).abs();
    }

    return NyxPreset.values.reduce(
      (a, b) => distance(a) <= distance(b) ? a : b,
    );
  }
}

/// What a theme paints behind the pages: charcoal matte with a fine
/// diagonal texture and a soft glow of the accent, painted once.
enum NyxBackdrop { matte }

/// How a theme draws the power button: a glowing ring.
enum NyxPowerLook { ring }

/// The NyxonFX themes. Each is a whole look: the base and cards, the
/// accent and its partner, and whether it is light. Every page draws
/// through NyxGlass, NyxBackground and NyxPowerButton, which read the
/// chosen theme's [NyxSpec] (NyxLook.spec), so no page has its own.
enum NyxStyle {
  /// Charcoal matte with electric teal-cyan (the default).
  nxTeal(
    accent: Color(0xFF22E5CF),
    partner: Color(0xFF0E9E95),
    baseTop: Color(0xFF1B2225),
    baseBottom: Color(0xFF0C1012),
    cardTop: Color(0xFF283033),
    cardBottom: Color(0xFF1A2023),
  ),

  /// Graphite with warm gold.
  nxGold(
    accent: Color(0xFFE7B85A),
    partner: Color(0xFFB07A26),
    baseTop: Color(0xFF26272B),
    baseBottom: Color(0xFF131416),
    cardTop: Color(0xFF323337),
    cardBottom: Color(0xFF232427),
  ),

  /// Near black with violet and magenta.
  nxViolet(
    accent: Color(0xFFA95BFF),
    partner: Color(0xFFE040FB),
    baseTop: Color(0xFF17131F),
    baseBottom: Color(0xFF08070C),
    cardTop: Color(0xFF221D2C),
    cardBottom: Color(0xFF15121B),
  ),

  /// Light: off-white and very light grey, dark text, a deep violet
  /// accent (white text on it) with teal as its partner.
  nxLight(
    accent: Color(0xFF6236E0),
    partner: Color(0xFF0E8F87),
    baseTop: Color(0xFFF6F7FA),
    baseBottom: Color(0xFFE7EAF0),
    cardTop: Color(0xFFFFFFFF),
    cardBottom: Color(0xFFF1F3F7),
    light: true,
  ),

  /// Neutral dark for OLED: true black behind, near-black cards, a cool
  /// ice-blue accent.
  nxDark(
    accent: Color(0xFF7CC8FF),
    partner: Color(0xFF8A93A3),
    baseTop: Color(0xFF0B0C0E),
    baseBottom: Color(0xFF000000),
    cardTop: Color(0xFF16171A),
    cardBottom: Color(0xFF0B0C0E),
  ),

  /// Black with fiery gold and an orange ember glow.
  nxFireGold(
    accent: Color(0xFFFFB627),
    partner: Color(0xFFFF5A1F),
    baseTop: Color(0xFF1C1209),
    baseBottom: Color(0xFF060403),
    cardTop: Color(0xFF2A1C10),
    cardBottom: Color(0xFF160E07),
  ),

  /// The user's own (Themes › Custom): its colors come from the look
  /// (NyxLook.spec); these are NX Teal's, for a fallback.
  custom(
    accent: Color(0xFF22E5CF),
    partner: Color(0xFF0E9E95),
    baseTop: Color(0xFF1B2225),
    baseBottom: Color(0xFF0C1012),
    cardTop: Color(0xFF283033),
    cardBottom: Color(0xFF1A2023),
  );

  const NyxStyle({
    required this.accent,
    required this.partner,
    required this.baseTop,
    required this.baseBottom,
    required this.cardTop,
    required this.cardBottom,
    this.light = false,
  });

  /// The theme's accent: rings, icons, the chosen card's rim.
  final Color accent;

  /// The second color of its glows (the violet theme's magenta).
  final Color partner;

  /// The page behind everything, top to bottom.
  final Color baseTop;
  final Color baseBottom;

  /// A card's matte fill, its lit top-left to its bottom-right.
  final Color cardTop;
  final Color cardBottom;

  /// A light theme: dark text on light surfaces.
  final bool light;

  NyxBackdrop get backdrop => NyxBackdrop.matte;
  NyxPowerLook get power => NyxPowerLook.ring;

  /// Cards stand upright.
  bool get skewed => false;
  double get radiusScale => 0.9;
  double get border => 1.0;
  double get glow => this == nxFireGold ? 0.75 : (light ? 0.35 : 0.55);

  /// The preset themes of the Themes page, in order.
  static const presets = [
    nxTeal,
    nxGold,
    nxViolet,
    nxLight,
    nxDark,
    nxFireGold,
  ];

  /// The whole look of a preset (custom: NX Teal's; see NyxLook.spec).
  NyxSpec get spec => NyxSpec(
    accent: accent,
    partner: partner,
    baseTop: baseTop,
    baseBottom: baseBottom,
    cardTop: cardTop,
    cardBottom: cardBottom,
    light: light,
    radiusScale: radiusScale,
    glow: glow,
  );

  /// Any other saved name (the older styles) is NX Teal.
  static NyxStyle byName(String name) =>
      NyxStyle.values.asNameMap()[name] ?? NyxStyle.nxTeal;
}

/// A theme's colors and shape, whether a preset's (NyxStyle.spec) or the
/// user's custom one (NyxLook.spec).
@immutable
class NyxSpec {
  const NyxSpec({
    required this.accent,
    required this.partner,
    required this.baseTop,
    required this.baseBottom,
    required this.cardTop,
    required this.cardBottom,
    this.light = false,
    this.radiusScale = 0.9,
    this.glow = 0.55,
    this.border = 1.0,
    this.layout = NyxLayout.classic,
    this.tertiary,
    this.ink,
    this.inkMuted,
  });

  /// The layout this look belongs to (Classic for the NX themes).
  final NyxLayout layout;

  /// A designed layout's third color (the aurora's blue, the HUD's mint);
  /// the partner when there is none.
  final Color? tertiary;

  /// A designed layout's text and secondary text; null keeps the NX inks.
  final Color? ink;
  final Color? inkMuted;

  Color get third => tertiary ?? partner;

  final Color accent;
  final Color partner;
  final Color baseTop;
  final Color baseBottom;
  final Color cardTop;
  final Color cardBottom;
  final bool light;

  /// Corner radius, times the card's own (0.4 sharp to 1.6 round).
  final double radiusScale;

  /// Neon glow strength (0 none to 1.5 strong).
  final double glow;
  final double border;

  NyxBackdrop get backdrop => NyxBackdrop.matte;
  NyxPowerLook get power => NyxPowerLook.ring;
  bool get skewed => false;

  /// Body text and secondary text on this theme's cards.
  Color get text => ink ?? (light ? NyxColors.inkText : NyxColors.darkText);
  Color get muted =>
      inkMuted ?? (light ? NyxColors.inkMuted : NyxColors.darkMuted);

  /// A hairline: white on dark cards, ink on light ones.
  Color get hairline => switch (layout) {
    NyxLayout.neonGlass => Colors.white.withValues(alpha: 0.09),
    NyxLayout.amoledPulse => accent.withValues(alpha: 0.22),
    NyxLayout.dynamicAurora => Colors.white.withValues(alpha: 0.06),
    NyxLayout.earthOrbit => Colors.white.withValues(alpha: 0.055),
    NyxLayout.mintShield ||
    NyxLayout.protonCore ||
    NyxLayout.emberOrbit => Colors.white.withValues(alpha: 0.07),
    NyxLayout.daylight => const Color(0xFF1E2433).withValues(alpha: 0.09),
    NyxLayout.classic =>
      light
          ? const Color(0xFF1A2030).withValues(alpha: 0.12)
          : Colors.white.withValues(alpha: 0.07),
  };

  @override
  bool operator ==(Object other) =>
      other is NyxSpec &&
      other.accent == accent &&
      other.partner == partner &&
      other.baseTop == baseTop &&
      other.baseBottom == baseBottom &&
      other.cardTop == cardTop &&
      other.cardBottom == cardBottom &&
      other.light == light &&
      other.radiusScale == radiusScale &&
      other.glow == glow &&
      other.border == border &&
      other.layout == layout &&
      other.tertiary == tertiary &&
      other.ink == ink &&
      other.inkMuted == inkMuted;

  @override
  int get hashCode => Object.hash(
    accent,
    partner,
    baseTop,
    baseBottom,
    cardTop,
    cardBottom,
    light,
    radiusScale,
    glow,
    border,
    layout,
    tertiary,
    ink,
    inkMuted,
  );
}

/// The phone's wallpaper color (Material You), read once at start on
/// Android 12 and newer; null where there is none.
abstract final class NyxDynamic {
  static final color = ValueNotifier<Color?>(null);
  static bool _loaded = false;

  static Future<void> load() async {
    if (_loaded || !Platform.isAndroid) return;
    _loaded = true;
    try {
      final palette = await DynamicColorPlugin.getCorePalette();
      // Tone 80: the primary of a dark Material You scheme.
      if (palette != null) color.value = Color(palette.primary.get(80));
    } on Object {
      // Older Android or no plugin: the toggle stays hidden.
    }
  }
}

/// The deep space behind every page, and the text colors. [text] and
/// [muted] follow the current theme: light ink on dark themes, dark ink
/// on light ones (set by the app as it builds the theme, [useLight]).
abstract final class NyxColors {
  static const space = Color(0xFF0B0E10);
  static const navy = Color(0xFF14191C);
  static const deep = Color(0xFF1D2427);
  static const darkText = Color(0xFFECF3F3);
  static const darkMuted = Color(0xFF93A2A5);

  /// Dark ink for light themes: 15:1 and 5.6:1 on white, 13.6:1 and
  /// 4.9:1 on NX Light's darkest card.
  static const inkText = Color(0xFF151A22);
  static const inkMuted = Color(0xFF545E6C);

  static bool _light = false;
  static Color? _ink;
  static Color? _inkMuted;

  /// Whether the current theme is light.
  static bool get light => _light;

  /// Switches [text] and [muted] to a light (or dark) theme's. Returns
  /// whether they changed.
  static bool useLight(bool light) {
    if (light == _light) return false;
    _light = light;
    return true;
  }

  /// The app's own spec (the chosen theme) and the one a scope on screen
  /// stands in with ([scopeSpec]); the scope's wins while it is set.
  static NyxSpec? _base;
  static NyxSpec? _scoped;

  /// Switches [text] and [muted] to [spec]'s (a designed layout has inks
  /// of its own). Returns whether they changed.
  static bool useSpec(NyxSpec spec) {
    _base = spec;
    return _apply();
  }

  /// A part of the app shown in a look of its own (the Firefox and Proton
  /// homes in Dynamic Aurora) takes its inks while it is on screen; null
  /// gives the app's own back. Returns whether they changed.
  static bool scopeSpec(NyxSpec? spec) {
    _scoped = spec;
    return _apply();
  }

  /// The spec a scope stands in with, if any.
  static NyxSpec? get scoped => _scoped;

  static bool _apply() {
    final spec = _scoped ?? _base;
    if (spec == null) return false;
    final changed = useLight(spec.light);
    if (spec.ink == _ink && spec.inkMuted == _inkMuted) return changed;
    _ink = spec.ink;
    _inkMuted = spec.inkMuted;
    return true;
  }

  static Color get text => _ink ?? (_light ? inkText : darkText);
  static Color get muted => _inkMuted ?? (_light ? inkMuted : darkMuted);
  static const good = Color(0xFF39FF88);
  static const warn = Color(0xFFFFB547);
  static const bad = Color(0xFFFF4D6D);
  static const telegram = Color(0xFF2AABEE);
  static const gmail = Color(0xFFEA4335);
  static const firefox = Color(0xFFFF7139);
  static const firefoxViolet = Color(0xFF9059FF);
}

/// Each Settings section's own color: its beveled rim, icon badge and
/// rows' icons.
abstract final class NyxSectionColors {
  static const connection = Color(0xFF00E5FF);
  static const security = Color(0xFF9B5CFF);
  static const network = Color(0xFF8FD8FF);
  static const antiFilter = Color(0xFF39FF88);
  static const servers = Color(0xFF1FE5D2);
  static const appearance = Color(0xFFFF2BD6);
  static const tools = Color(0xFFFFB547);
  static const data = Color(0xFFFF7A59);
  static const about = Color(0xFFC9D3DD);
}

/// The home's mode accents: Firefox 50GB (orange to violet) and Proton
/// (purple, lavender).
abstract final class NyxModeColors {
  static const firefox = Color(0xFFFF7139);
  static const firefoxViolet = Color(0xFF9059FF);
  static const proton = Color(0xFF6D4AFF);
  static const protonLavender = Color(0xFFB3A2FF);
}

extension NyxLookColors on NyxLook {
  NyxPreset get presetValue => NyxPreset.byName(preset);

  NyxStyle get styleValue => NyxStyle.byName(style);

  /// The chosen theme's whole look: a preset's, or the custom one built
  /// from the look's own settings.
  NyxSpec get spec => !layoutValue.isClassic
      ? layoutSpec(this)
      : styleValue == NyxStyle.custom
      ? customSpec(this)
      : styleValue.spec;

  /// Whether the chosen theme is light.
  bool get isLight => spec.light;

  /// Cards never lean in the NX themes.
  bool get is3d => false;

  /// The accent the whole UI follows: the theme's own.
  Color get accent => spec.accent;

  /// The launcher icon's preset when the icon follows the theme: the
  /// nearest to the theme's accent.
  NyxPreset get iconPreset => NyxPreset.nearest(accent);

  /// [s], with nothing of an older look left over. The custom theme's
  /// settings stay, so choosing Custom again brings them back.
  NyxLook withStyle(NyxStyle s) =>
      copyWith(style: s.name, amoled: false, dynamicColor: false);
}

/// The custom theme of [look]: its accent (kept readable: at least 3:1
/// against its cards, WCAG for icons and rims), light or dark, how deep
/// the background is, the corner radius and the glow.
NyxSpec customSpec(NyxLook look) {
  final picked = Color(look.customAccent ?? NyxLook.defaultCustomAccent);
  final t = look.customShade.clamp(0.0, 1.0);
  final light = look.customLight;
  Color tint(Color c, double k) => Color.lerp(c, picked, k)!;
  final Color baseTop, baseBottom, cardTop, cardBottom;
  if (light) {
    // 0: soft grey, 1: bright white.
    baseTop = tint(Color.lerp(const Color(0xFFE6E9EE), Colors.white, t)!, 0.03);
    baseBottom = tint(
      Color.lerp(const Color(0xFFD9DDE4), const Color(0xFFF1F3F6), t)!,
      0.04,
    );
    cardTop = Colors.white;
    cardBottom = tint(
      Color.lerp(const Color(0xFFECEFF3), const Color(0xFFF7F8FA), t)!,
      0.02,
    );
  } else {
    // 0: soft charcoal, 1: pure black (OLED).
    baseTop = tint(
      Color.lerp(const Color(0xFF262B31), const Color(0xFF070708), t)!,
      0.04 * (1 - t),
    );
    baseBottom = Color.lerp(const Color(0xFF14171A), Colors.black, t)!;
    cardTop = tint(
      Color.lerp(const Color(0xFF30363C), const Color(0xFF141517), t)!,
      0.03,
    );
    cardBottom = Color.lerp(
      const Color(0xFF20252A),
      const Color(0xFF0A0B0C),
      t,
    )!;
  }
  final accent = readableAccent(picked, cardBottom);
  final hsl = HSLColor.fromColor(accent);
  return NyxSpec(
    accent: accent,
    partner: hsl.withHue((hsl.hue + 35) % 360).toColor(),
    baseTop: baseTop,
    baseBottom: baseBottom,
    cardTop: cardTop,
    cardBottom: cardBottom,
    light: light,
    radiusScale: look.customRadius,
    glow: look.customGlow,
  );
}

/// The look of a designed layout: its palette (or the wallpaper's four
/// tones with Dynamic color), its base and cards (pure black with AMOLED),
/// its corners and glow.
NyxSpec layoutSpec(NyxLook look) {
  final layout = look.layoutValue;
  final seed = look.dynamicColor ? NyxDynamic.color.value : null;
  final p = seed != null
      ? dynamicPalette(seed)
      : layout.palette(look.layoutPalettes[layout.name]);
  final a = p.accent;
  final amoled =
      (look.amoled || layout == NyxLayout.amoledPulse) &&
      layout != NyxLayout.daylight;
  Color tint(Color c, double k) => Color.lerp(c, a, k)!;
  final (
    Color baseTop,
    Color baseBottom,
    Color cardTop,
    Color cardBottom,
  ) = switch (layout) {
    NyxLayout.neonGlass =>
      amoled
          ? (
              tint(const Color(0xFF050308), 0.06),
              Colors.black,
              tint(const Color(0xFF110D18), 0.06),
              tint(const Color(0xFF09070D), 0.04),
            )
          : (
              tint(const Color(0xFF120A22), 0.16),
              tint(const Color(0xFF05030B), 0.05),
              tint(const Color(0xFF1C1430), 0.12),
              tint(const Color(0xFF0E0A18), 0.08),
            ),
    NyxLayout.amoledPulse => (
      tint(const Color(0xFF040306), 0.05),
      Colors.black,
      tint(const Color(0xFF0A080E), 0.04),
      const Color(0xFF040305),
    ),
    // Earth Orbit: the board's slate, barely touched by the accent.
    NyxLayout.earthOrbit =>
      amoled
          ? (
              tint(const Color(0xFF0A0C10), 0.02),
              Colors.black,
              tint(const Color(0xFF1A1D23), 0.03),
              tint(const Color(0xFF14171C), 0.02),
            )
          : (
              tint(const Color(0xFF1E222A), 0.02),
              const Color(0xFF161A21),
              tint(const Color(0xFF2A2F38), 0.03),
              tint(const Color(0xFF252A33), 0.02),
            ),
    // Proton Secure Core: near-black charcoal with a breath of emerald,
    // charcoal cards.
    // Daylight: lavender into mint behind white cards.
    NyxLayout.daylight => (
      const Color(0xFFEAE6FB),
      const Color(0xFFDDF3EC),
      Colors.white,
      const Color(0xFFF8FAFC),
    ),
    // Ember Orbit: pure black with a warm breath, smoked cards.
    NyxLayout.emberOrbit => (
      tint(const Color(0xFF0A0604), 0.03),
      Colors.black,
      tint(const Color(0xFF1A1310), 0.03),
      tint(const Color(0xFF120D0B), 0.02),
    ),
    NyxLayout.protonCore =>
      amoled
          ? (
              tint(const Color(0xFF040807), 0.03),
              Colors.black,
              tint(const Color(0xFF121816), 0.03),
              tint(const Color(0xFF0C110F), 0.02),
            )
          : (
              tint(const Color(0xFF08110E), 0.04),
              const Color(0xFF050807),
              tint(const Color(0xFF141C19), 0.035),
              tint(const Color(0xFF0E1412), 0.025),
            ),
    // Mint Shield: pure black, dark-grey cards.
    NyxLayout.mintShield => (
      tint(const Color(0xFF060708), 0.03),
      Colors.black,
      const Color(0xFF1C1E20),
      const Color(0xFF161819),
    ),
    _ =>
      amoled
          ? (
              tint(const Color(0xFF060409), 0.06),
              Colors.black,
              tint(const Color(0xFF14111A), 0.085),
              tint(const Color(0xFF0B0910), 0.085),
            )
          : (
              tint(const Color(0xFF1A0E33), 0.12),
              tint(const Color(0xFF07050E), 0.04),
              tint(const Color(0xFF1A1622), 0.14),
              tint(const Color(0xFF110E18), 0.085),
            ),
  };
  final muted = switch (layout) {
    NyxLayout.earthOrbit => Color.lerp(p.ink, const Color(0xFF8E97A4), 0.5)!,
    NyxLayout.mintShield => Color.lerp(p.ink, const Color(0xFF8B9094), 0.5)!,
    NyxLayout.protonCore => Color.lerp(p.ink, const Color(0xFF7F9890), 0.5)!,
    NyxLayout.emberOrbit => Color.lerp(p.ink, const Color(0xFF9C8F86), 0.5)!,
    NyxLayout.daylight => const Color(0xFF545D70),
    _ => Color.lerp(p.ink, const Color(0xFF8C8399), 0.55)!,
  };
  return NyxSpec(
    // Daylight's teal also stands 3:1 on the pale sky behind the cards.
    accent: layout == NyxLayout.daylight
        ? readableAccent(readableAccent(a, cardBottom), baseBottom)
        : readableAccent(a, cardBottom),
    partner: p.partner,
    tertiary: p.tertiary,
    baseTop: baseTop,
    baseBottom: baseBottom,
    cardTop: cardTop,
    cardBottom: cardBottom,
    radiusScale: layout.cardRadius / 22,
    glow: switch (layout) {
      NyxLayout.neonGlass => 0.8,
      NyxLayout.amoledPulse => 1.0,
      NyxLayout.earthOrbit => 0.2,
      NyxLayout.mintShield ||
      NyxLayout.protonCore ||
      NyxLayout.emberOrbit ||
      NyxLayout.daylight => 0.9,
      _ => 0.5,
    },
    light: layout == NyxLayout.daylight,
    layout: layout,
    ink: p.ink,
    inkMuted: muted,
  );
}

/// [accent], darkened (on a light [card]) or lightened (on a dark one)
/// just enough to stand 3:1 against [card].
Color readableAccent(Color accent, Color card) {
  if (contrastRatio(accent, card) >= 3) return accent;
  final lightCard = card.computeLuminance() > 0.4;
  var hsl = HSLColor.fromColor(accent);
  for (var i = 0; i < 40 && contrastRatio(hsl.toColor(), card) < 3; i++) {
    final l = hsl.lightness + (lightCard ? -0.025 : 0.025);
    hsl = hsl.withLightness(l.clamp(0.0, 1.0));
  }
  return hsl.toColor();
}

/// The look and its accent for the widgets below it. A dialog or sheet
/// opened below a scope keeps its look (an InheritedTheme), so a home
/// mode's own look reaches its pop-ups too; a section's tint does not.
class NyxScope extends InheritedTheme {
  const NyxScope({
    super.key,
    required this.look,
    this.tint,
    required super.child,
  });

  final NyxLook look;

  /// A color that stands in for the accent below this scope (a settings
  /// section's own color, a home mode's accent); null follows [look].
  final Color? tint;

  Color get accent => tint ?? look.accent;

  static NyxScope of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<NyxScope>() ??
      const NyxScope(look: NyxLook(), child: SizedBox.shrink());

  @override
  Widget wrap(BuildContext context, Widget child) =>
      NyxScope(look: look, child: child);

  @override
  bool updateShouldNotify(NyxScope old) =>
      old.accent != accent ||
      old.look.spec != look.spec ||
      old.look.toJson().toString() != look.toJson().toString();
}

/// A readable color on [accent]: the charcoal or white with the higher
/// contrast ratio (WCAG). The dark themes' accents (teal, gold, violet,
/// ice blue, fire gold) take the charcoal, each at least 4.5:1 against
/// it; NX Light's deep violet takes white.
Color onAccent(Color accent) {
  final l = accent.computeLuminance();
  final dark = NyxColors.space.computeLuminance();
  final onDark = (l + 0.05) / (dark + 0.05);
  final onWhite = 1.05 / (l + 0.05);
  return onDark >= onWhite ? NyxColors.space : Colors.white;
}

/// The WCAG contrast ratio of [a] and [b], 1 to 21.
double contrastRatio(Color a, Color b) {
  final la = a.computeLuminance(), lb = b.computeLuminance();
  final hi = la > lb ? la : lb, lo = la > lb ? lb : la;
  return (hi + 0.05) / (lo + 0.05);
}

/// The NX glass theme for [accent], with [font] (Vazirmatn for Persian),
/// in [spec]'s colors: dark, or light with dark text.
ThemeData nyxThemeData(
  Color accent, {
  String? font,
  bool amoled = false,
  NyxSpec? spec,
}) {
  final st = spec ?? NyxStyle.nxTeal.spec;
  final lay = st.layout;
  // A designed layout's controls take its own corners (the boards' tokens).
  final control = lay.isClassic ? 14.0 : lay.controlRadius.clamp(4.0, 24.0);
  final light = st.light;
  final text = st.text;
  final muted = st.muted;
  final line = light
      ? const Color(0xFF1A2030).withValues(alpha: 0.16)
      : Colors.white.withValues(alpha: 0.15);
  final fill = light
      ? Colors.white.withValues(alpha: 0.7)
      : Colors.white.withValues(alpha: 0.05);
  final scheme =
      ColorScheme.fromSeed(
        seedColor: accent,
        brightness: light ? Brightness.light : Brightness.dark,
      ).copyWith(
        primary: accent,
        onPrimary: onAccent(accent),
        secondary: accent,
        surface: amoled ? Colors.black : st.cardBottom,
        onSurface: text,
        onSurfaceVariant: muted,
        surfaceContainerLowest: amoled
            ? Colors.black
            : (light ? Colors.white : NyxColors.space),
        surfaceContainerLow: amoled ? const Color(0xFF050608) : st.baseBottom,
        surfaceContainer: amoled ? const Color(0xFF08090C) : st.cardBottom,
        surfaceContainerHigh: amoled
            ? const Color(0xFF0C0E12)
            : Color.lerp(st.cardBottom, st.cardTop, 0.5)!,
        surfaceContainerHighest: amoled ? const Color(0xFF111318) : st.cardTop,
        outline: accent.withValues(alpha: 0.55),
        outlineVariant: light
            ? const Color(0xFF1A2030).withValues(alpha: 0.12)
            : Colors.white.withValues(alpha: 0.12),
      );
  final base = ThemeData(
    colorScheme: scheme,
    brightness: light ? Brightness.light : Brightness.dark,
    fontFamily: font,
    scaffoldBackgroundColor: amoled ? Colors.black : st.baseBottom,
  );
  return base.copyWith(
    cardTheme: CardThemeData(
      elevation: 0,
      color: fill,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(
          lay.isClassic ? 18 : lay.tileRadius,
        ),
        side: BorderSide(
          color: lay.isClassic ? accent.withValues(alpha: 0.35) : st.hairline,
        ),
      ),
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      foregroundColor: text,
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: amoled ? const Color(0xFF07080B) : st.cardBottom,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(lay.cardRadius),
        side: BorderSide(
          color: accent.withValues(alpha: lay.isClassic ? 0.5 : 0.3),
        ),
      ),
    ),
    switchTheme: _switchTheme(st, accent),
    sliderTheme: SliderThemeData(
      activeTrackColor: accent,
      thumbColor: st.layout == NyxLayout.amoledPulse ? st.text : accent,
      inactiveTrackColor: line,
      overlayColor: accent.withValues(alpha: 0.2),
      trackHeight: st.layout == NyxLayout.dynamicAurora ? 6 : null,
    ),
    snackBarTheme: SnackBarThemeData(
      backgroundColor: amoled ? const Color(0xFF0C0E12) : st.cardTop,
      contentTextStyle: TextStyle(color: text),
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(control),
        side: BorderSide(color: accent.withValues(alpha: 0.5)),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: fill,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(control),
        borderSide: BorderSide(color: line),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(control),
        borderSide: BorderSide(color: line),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(control),
        borderSide: BorderSide(color: accent, width: 1.6),
      ),
    ),
  );
}

/// The switches: the NX themes' white thumb on the accent; Neon Glass the
/// same in its violet; AMOLED Pulse a lavender thumb on a magenta-lit
/// track; Dynamic Aurora Material You's dark thumb with a check.
SwitchThemeData _switchTheme(NyxSpec st, Color accent) {
  bool on(Set<WidgetState> s) => s.contains(WidgetState.selected);
  switch (st.layout) {
    case NyxLayout.amoledPulse:
      return SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith(
          (s) => on(s) ? st.text : st.muted,
        ),
        trackColor: WidgetStateProperty.resolveWith(
          (s) => on(s) ? st.partner.withValues(alpha: 0.55) : Colors.black,
        ),
        trackOutlineColor: WidgetStateProperty.resolveWith(
          (s) => on(s) ? st.partner : st.hairline,
        ),
      );
    case NyxLayout.dynamicAurora:
      return SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith(
          (s) => on(s) ? const Color(0xFF1A1030) : st.muted,
        ),
        trackColor: WidgetStateProperty.resolveWith(
          (s) => on(s) ? accent : accent.withValues(alpha: 0.14),
        ),
        trackOutlineColor: WidgetStateProperty.resolveWith(
          (s) => on(s) ? accent : Colors.transparent,
        ),
        thumbIcon: WidgetStateProperty.resolveWith(
          (s) =>
              on(s) ? Icon(Icons.check_rounded, size: 16, color: accent) : null,
        ),
      );
    case NyxLayout.earthOrbit:
      // Soft and raised: a pale thumb on a muted track.
      return SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith(
          (s) => on(s) ? st.text : st.muted,
        ),
        trackColor: WidgetStateProperty.resolveWith(
          (s) => on(s)
              ? accent.withValues(alpha: 0.55)
              : Colors.black.withValues(alpha: 0.25),
        ),
        trackOutlineColor: WidgetStateProperty.resolveWith(
          (s) => on(s) ? Colors.transparent : st.hairline,
        ),
      );
    case NyxLayout.mintShield ||
        NyxLayout.protonCore ||
        NyxLayout.emberOrbit ||
        NyxLayout.daylight:
      // The mint track with a black thumb.
      return SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith(
          (s) => on(s)
              ? (st.light ? Colors.white : const Color(0xFF0B0D0E))
              : st.muted,
        ),
        trackColor: WidgetStateProperty.resolveWith(
          (s) => on(s)
              ? accent
              : (st.light ? const Color(0xFFD9DEE6) : const Color(0xFF232628)),
        ),
        trackOutlineColor: WidgetStateProperty.resolveWith(
          (s) => on(s) ? accent : Colors.transparent,
        ),
      );
    case NyxLayout.neonGlass:
      return SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith(
          (s) => on(s) ? Colors.white : st.muted,
        ),
        trackColor: WidgetStateProperty.resolveWith(
          (s) => on(s) ? accent : Colors.white.withValues(alpha: 0.06),
        ),
        trackOutlineColor: WidgetStateProperty.resolveWith(
          (s) => on(s) ? accent : st.hairline,
        ),
      );
    case NyxLayout.classic:
      return SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith(
          (s) => on(s) ? Colors.white : null,
        ),
        trackColor: WidgetStateProperty.resolveWith(
          (s) => on(s) ? accent : null,
        ),
      );
  }
}
