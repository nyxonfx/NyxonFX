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

extension NyxLookColors on NyxLook {
  NyxPreset get presetValue => NyxPreset.byName(preset);

  /// The accent the whole UI follows.
  Color get accent => switch (customAccent) {
    final int c => Color(c),
    null => presetValue.color,
  };

  /// The launcher icon's preset: the chosen one, or the nearest to a
  /// custom color.
  NyxPreset get iconPreset => switch (customAccent) {
    final int c => NyxPreset.nearest(Color(c)),
    null => presetValue,
  };
}

/// The look and its accent for the widgets below it.
class NyxScope extends InheritedWidget {
  const NyxScope({super.key, required this.look, required super.child});

  final NyxLook look;

  Color get accent => look.accent;

  static NyxScope of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<NyxScope>() ??
      const NyxScope(look: NyxLook(), child: SizedBox.shrink());

  @override
  bool updateShouldNotify(NyxScope old) =>
      old.look.toJson().toString() != look.toJson().toString();
}

/// A readable color on [accent]: dark text on the light neons.
Color onAccent(Color accent) =>
    accent.computeLuminance() > 0.45 ? NyxColors.space : Colors.white;

/// The dark glass theme for [accent], with [font] (Vazirmatn for Persian).
ThemeData nyxThemeData(Color accent, {String? font}) {
  final scheme =
      ColorScheme.fromSeed(
        seedColor: accent,
        brightness: Brightness.dark,
      ).copyWith(
        primary: accent,
        onPrimary: onAccent(accent),
        secondary: accent,
        surface: NyxColors.navy,
        onSurface: NyxColors.text,
        onSurfaceVariant: NyxColors.muted,
        surfaceContainerLowest: NyxColors.space,
        surfaceContainerLow: const Color(0xFF0A1128),
        surfaceContainer: const Color(0xFF0D1530),
        surfaceContainerHigh: const Color(0xFF111B3A),
        surfaceContainerHighest: const Color(0xFF162246),
        outline: accent.withValues(alpha: 0.55),
        outlineVariant: Colors.white.withValues(alpha: 0.12),
      );
  final base = ThemeData(
    colorScheme: scheme,
    brightness: Brightness.dark,
    fontFamily: font,
    scaffoldBackgroundColor: NyxColors.space,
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
      backgroundColor: const Color(0xFF0B1330),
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
      backgroundColor: const Color(0xFF111B3A),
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
