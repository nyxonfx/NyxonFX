import 'dart:io' show Platform;

import 'package:dynamic_color/dynamic_color.dart';
import 'package:material_ui/material_ui.dart';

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

/// The three NyxonFX themes. Each is a whole look: the matte charcoal
/// base and cards, the accent and its partner. Every page draws through
/// NyxGlass, NyxBackground and NyxPowerButton, which read the chosen
/// theme, so no page has its own.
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
  );

  const NyxStyle({
    required this.accent,
    required this.partner,
    required this.baseTop,
    required this.baseBottom,
    required this.cardTop,
    required this.cardBottom,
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

  NyxBackdrop get backdrop => NyxBackdrop.matte;
  NyxPowerLook get power => NyxPowerLook.ring;

  /// Cards stand upright.
  bool get skewed => false;
  double get radiusScale => 0.9;
  double get border => 1.0;
  double get glow => 0.55;

  /// Any other saved name (the older styles) is NX Teal.
  static NyxStyle byName(String name) =>
      NyxStyle.values.asNameMap()[name] ?? NyxStyle.nxTeal;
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

/// The deep space behind every page.
abstract final class NyxColors {
  static const space = Color(0xFF0B0E10);
  static const navy = Color(0xFF14191C);
  static const deep = Color(0xFF1D2427);
  static const text = Color(0xFFECF3F3);
  static const muted = Color(0xFF93A2A5);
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

  /// Cards never lean in the three NX themes.
  bool get is3d => false;

  /// The accent the whole UI follows: the theme's own.
  Color get accent => styleValue.accent;

  /// The launcher icon's preset when the icon follows the theme: the
  /// nearest to the theme's accent.
  NyxPreset get iconPreset => NyxPreset.nearest(accent);

  /// [s], with nothing of an older look left over.
  NyxLook withStyle(NyxStyle s) => copyWith(
    style: s.name,
    clearCustom: true,
    amoled: false,
    dynamicColor: false,
  );
}

/// The look and its accent for the widgets below it.
class NyxScope extends InheritedWidget {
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
  bool updateShouldNotify(NyxScope old) =>
      old.accent != accent ||
      old.look.toJson().toString() != look.toJson().toString();
}

/// A readable color on [accent]: the charcoal or white with the higher
/// contrast ratio (WCAG). The three NX accents (teal, gold, violet) all
/// take the charcoal: each is at least 4.5:1 against it.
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

/// The dark glass theme for [accent], with [font] (Vazirmatn for Persian).
/// With [amoled], pure black behind everything.
ThemeData nyxThemeData(
  Color accent, {
  String? font,
  bool amoled = false,
  NyxStyle style = NyxStyle.nxTeal,
}) {
  final scheme =
      ColorScheme.fromSeed(
        seedColor: accent,
        brightness: Brightness.dark,
      ).copyWith(
        primary: accent,
        onPrimary: onAccent(accent),
        secondary: accent,
        surface: amoled ? Colors.black : style.cardBottom,
        onSurface: NyxColors.text,
        onSurfaceVariant: NyxColors.muted,
        surfaceContainerLowest: amoled ? Colors.black : NyxColors.space,
        surfaceContainerLow: amoled
            ? const Color(0xFF050608)
            : style.baseBottom,
        surfaceContainer: amoled ? const Color(0xFF08090C) : style.cardBottom,
        surfaceContainerHigh: amoled
            ? const Color(0xFF0C0E12)
            : Color.lerp(style.cardBottom, style.cardTop, 0.5)!,
        surfaceContainerHighest: amoled
            ? const Color(0xFF111318)
            : style.cardTop,
        outline: accent.withValues(alpha: 0.55),
        outlineVariant: Colors.white.withValues(alpha: 0.12),
      );
  final base = ThemeData(
    colorScheme: scheme,
    brightness: Brightness.dark,
    fontFamily: font,
    scaffoldBackgroundColor: amoled ? Colors.black : style.baseBottom,
  );
  return base.copyWith(
    cardTheme: CardThemeData(
      elevation: 0,
      color: Colors.white.withValues(alpha: 0.05),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(color: accent.withValues(alpha: 0.35)),
      ),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      foregroundColor: NyxColors.text,
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: amoled ? const Color(0xFF07080B) : style.cardBottom,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
        side: BorderSide(color: accent.withValues(alpha: 0.5)),
      ),
    ),
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith(
        (s) => s.contains(WidgetState.selected) ? Colors.white : null,
      ),
      trackColor: WidgetStateProperty.resolveWith(
        (s) => s.contains(WidgetState.selected) ? accent : null,
      ),
    ),
    sliderTheme: SliderThemeData(
      activeTrackColor: accent,
      thumbColor: accent,
      inactiveTrackColor: Colors.white.withValues(alpha: 0.15),
      overlayColor: accent.withValues(alpha: 0.2),
    ),
    snackBarTheme: SnackBarThemeData(
      backgroundColor: amoled ? const Color(0xFF0C0E12) : style.cardTop,
      contentTextStyle: const TextStyle(color: NyxColors.text),
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: accent.withValues(alpha: 0.5)),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white.withValues(alpha: 0.05),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: Colors.white.withValues(alpha: 0.15)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: Colors.white.withValues(alpha: 0.15)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: accent, width: 1.6),
      ),
    ),
  );
}
