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

/// What a style paints behind the pages (NyxBackground).
enum NyxBackdrop {
  /// Deep navy, stars and a drifting glow of the accent (3D Neon).
  space,

  /// Midnight blue, soft diagonal light rays and floating particles.
  midnight,

  /// Deep violet with flowing ribbons of the accent and its partner.
  aurora,

  /// Near black with a faint HUD grid and edge glows.
  obsidian,

  /// Black with a glowing corona of the accent near the top.
  eclipse,
}

/// How a style draws the power button.
enum NyxPowerLook { orbit, solid, hex, corona }

/// A whole look: the background, the cards' shape (leaning or upright,
/// how round), their border and glow, the power button, and the palette
/// it comes with. Every page draws through NyxGlass, NyxBackground and
/// NyxPowerButton, which read the chosen style, so no page has its own.
enum NyxStyle {
  neon3d(
    backdrop: NyxBackdrop.space,
    skewed: true,
    radiusScale: 1,
    border: 1.3,
    glow: 1,
    power: NyxPowerLook.orbit,
    palette: null,
    partner: Color(0xFF8B3DFF),
  ),
  midnightTeal(
    backdrop: NyxBackdrop.midnight,
    skewed: false,
    radiusScale: 1.2,
    border: 1.0,
    glow: 0.5,
    power: NyxPowerLook.solid,
    palette: 'midnightTeal',
    partner: Color(0xFF3FA9FF),
  ),
  aurora(
    backdrop: NyxBackdrop.aurora,
    skewed: false,
    radiusScale: 1.35,
    border: 1.0,
    glow: 0.6,
    power: NyxPowerLook.orbit,
    palette: 'auroraViolet',
    partner: Color(0xFF2DE2FF),
  ),
  obsidian(
    backdrop: NyxBackdrop.obsidian,
    skewed: false,
    radiusScale: 0.4,
    border: 1.4,
    glow: 0.9,
    power: NyxPowerLook.hex,
    palette: 'obsidianMagenta',
    partner: Color(0xFFB6FF3B),
  ),
  eclipse(
    backdrop: NyxBackdrop.eclipse,
    skewed: false,
    radiusScale: 0.85,
    border: 1.0,
    glow: 0.55,
    power: NyxPowerLook.corona,
    palette: 'eclipseGold',
    partner: Color(0xFFFF8A3D),
  );

  const NyxStyle({
    required this.backdrop,
    required this.skewed,
    required this.radiusScale,
    required this.border,
    required this.glow,
    required this.power,
    required this.palette,
    required this.partner,
  });

  final NyxBackdrop backdrop;

  /// Whether cards lean (and, with 3D depth on, tilt in perspective).
  final bool skewed;

  /// The cards' corner radius against 3D Neon's.
  final double radiusScale;

  /// The border's width against 3D Neon's.
  final double border;

  /// The neon glow's strength against 3D Neon's.
  final double glow;
  final NyxPowerLook power;

  /// The palette (NyxPalette.id) the style comes with; null is the Cyber
  /// Cyan preset.
  final String? palette;

  /// The second color of its background (rays, ribbons, edge glows).
  final Color partner;

  static NyxStyle byName(String name) =>
      NyxStyle.values.asNameMap()[name] ?? NyxStyle.neon3d;
}

/// The curated palettes beside the presets. They have no launcher icon of
/// their own: the icon is the nearest preset's, as for a custom color.
class NyxPalette {
  const NyxPalette(this.id, this.color, this.partner);

  final String id;
  final Color color;

  /// The color its preview chip blends into.
  final Color partner;

  static const values = [
    NyxPalette('midnightTeal', Color(0xFF1FE5D2), Color(0xFF0E6B8C)),
    NyxPalette('auroraViolet', Color(0xFFA46BFF), Color(0xFF2DE2FF)),
    NyxPalette('obsidianMagenta', Color(0xFFFF2BD6), Color(0xFFB6FF3B)),
    NyxPalette('limeVolt', Color(0xFFB6FF3B), Color(0xFF1FA35C)),
    NyxPalette('eclipseGold', Color(0xFFFFC46B), Color(0xFFFF7A1A)),
    NyxPalette('sunsetCoral', Color(0xFFFF6B5A), Color(0xFFFFB547)),
    NyxPalette('crimsonPulse', Color(0xFFFF3355), Color(0xFF7A0A2A)),
    NyxPalette('oceanBlue', Color(0xFF3D8BFF), Color(0xFF00E5FF)),
    NyxPalette('arcticFrost', Color(0xFFDDEBFF), Color(0xFF7FD8FF)),
  ];

  static NyxPalette? byId(String? id) {
    for (final p in values) {
      if (p.id == id) return p;
    }
    return null;
  }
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
  static const space = Color(0xFF03050C);
  static const navy = Color(0xFF070C1F);
  static const deep = Color(0xFF0B1433);
  static const text = Color(0xFFEAF2FF);
  static const muted = Color(0xFF9AA8C7);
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

  /// Cards lean and tilt: a leaning style with 3D depth on.
  bool get is3d => styleValue.skewed && depth3d;

  /// The wallpaper's color when Dynamic is on and the phone has one.
  Color? get wallpaper => dynamicColor ? NyxDynamic.color.value : null;

  /// The accent the whole UI follows.
  Color get accent => switch ((wallpaper, customAccent)) {
    (final Color w, _) => w,
    (null, final int c) => Color(c),
    (null, null) => presetValue.color,
  };

  /// The launcher icon's preset: the chosen one, or the nearest to a
  /// custom color, a palette or the wallpaper.
  NyxPreset get iconPreset => switch ((wallpaper, customAccent)) {
    (final Color w, _) => NyxPreset.nearest(w),
    (null, final int c) => NyxPreset.nearest(Color(c)),
    (null, null) => presetValue,
  };

  /// [s] with the palette it comes with.
  NyxLook withStyle(NyxStyle s) {
    final palette = NyxPalette.byId(s.palette);
    if (palette == null) {
      return copyWith(
        style: s.name,
        preset: NyxPreset.cyberCyan.name,
        clearCustom: true,
      );
    }
    return withPalette(palette).copyWith(style: s.name);
  }

  NyxLook withPalette(NyxPalette p) =>
      copyWith(customAccent: p.color.toARGB32(), palette: p.id);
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

/// A readable color on [accent]: dark text on the light neons.
Color onAccent(Color accent) =>
    accent.computeLuminance() > 0.45 ? NyxColors.space : Colors.white;

/// The dark glass theme for [accent], with [font] (Vazirmatn for Persian).
/// With [amoled], pure black behind everything.
ThemeData nyxThemeData(Color accent, {String? font, bool amoled = false}) {
  final scheme =
      ColorScheme.fromSeed(
        seedColor: accent,
        brightness: Brightness.dark,
      ).copyWith(
        primary: accent,
        onPrimary: onAccent(accent),
        secondary: accent,
        surface: amoled ? Colors.black : NyxColors.navy,
        onSurface: NyxColors.text,
        onSurfaceVariant: NyxColors.muted,
        surfaceContainerLowest: amoled ? Colors.black : NyxColors.space,
        surfaceContainerLow: amoled
            ? const Color(0xFF050608)
            : const Color(0xFF0A1128),
        surfaceContainer: amoled
            ? const Color(0xFF08090C)
            : const Color(0xFF0D1530),
        surfaceContainerHigh: amoled
            ? const Color(0xFF0C0E12)
            : const Color(0xFF111B3A),
        surfaceContainerHighest: amoled
            ? const Color(0xFF111318)
            : const Color(0xFF162246),
        outline: accent.withValues(alpha: 0.55),
        outlineVariant: Colors.white.withValues(alpha: 0.12),
      );
  final base = ThemeData(
    colorScheme: scheme,
    brightness: Brightness.dark,
    fontFamily: font,
    scaffoldBackgroundColor: amoled ? Colors.black : NyxColors.space,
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
      backgroundColor: amoled
          ? const Color(0xFF07080B)
          : const Color(0xFF0B1330),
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
      backgroundColor: amoled
          ? const Color(0xFF0C0E12)
          : const Color(0xFF111B3A),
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
