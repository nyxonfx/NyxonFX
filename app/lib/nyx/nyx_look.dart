import 'dart:ui' show Brightness;

/// NyxonFX's look: the style (the whole look: background, card shape,
/// glow), the neon preset, a curated palette or a custom accent, and the
/// glass settings of the Themes page. Kept in app-settings.json (AppSettings,
/// key "nyx_look") beside the app's other preferences.
/// The saved names of the NX themes (NyxStyle), Custom included.
const nxThemeNames = {
  'nxTeal',
  'nxGold',
  'nxViolet',
  'nxLight',
  'nxDark',
  'nxFireGold',
  'custom',
};

/// The saved names of the layouts (NyxLayout): the whole screen's design.
const nxLayoutNames = {
  'classic',
  'neonGlass',
  'amoledPulse',
  'dynamicAurora',
  'earthOrbit',
  'mintShield',
  'protonCore',
  'emberOrbit',
  'daylight',
};

/// The layouts the Themes page no longer offers (Classic, the NX themes,
/// and AMOLED Pulse): a saved choice of one becomes the main design,
/// Proton Secure Core, when the look is loaded.
const retiredLayoutNames = {'classic', 'amoledPulse'};

class NyxLook {
  const NyxLook({
    this.layout = 'protonCore',
    this.layoutPalettes = const {},
    this.preset = 'cyberCyan',
    this.customAccent,
    this.glassOpacity = 0.65,
    this.blur = 24,
    this.depth3d = true,
    this.animatedBackground = true,
    this.style = 'nxTeal',
    this.palette,
    this.amoled = false,
    this.dynamicColor = false,
    this.fullEffects = false,
    this.customLight = false,
    this.customShade = 0.5,
    this.customRadius = 0.9,
    this.customGlow = 0.55,
    this.textScale = 1.0,
    this.followSystem = false,
  });

  /// Follow system: Daylight while the phone is in light mode, [layout]
  /// otherwise ([forBrightness]).
  final bool followSystem;

  /// The look to show under the phone's [brightness]: Daylight in light
  /// mode when [followSystem] is on, this look otherwise.
  NyxLook forBrightness(Brightness brightness) =>
      followSystem && brightness == Brightness.light && layout != 'daylight'
      ? copyWith(layout: 'daylight')
      : this;

  /// The layout's name (NyxLayout.name): Classic (the NX themes) or one of
  /// the three designs (Neon Glass, AMOLED Pulse, Dynamic Aurora).
  final String layout;

  /// Each layout's chosen color combination (layout name to palette id).
  final Map<String, String> layoutPalettes;

  /// The custom theme's first accent: NX teal.
  static const defaultCustomAccent = 0xFF22E5CF;

  /// Custom theme: light (dark text on light surfaces) or dark.
  final bool customLight;

  /// Custom theme: how deep the background is, 0 to 1: a soft charcoal
  /// to pure black when dark, a soft grey to white when light.
  final double customShade;

  /// Custom theme: the corners, times the cards' own radius.
  final double customRadius;

  /// Custom theme: the neon glow's strength.
  final double customGlow;

  /// The text size, times the system's (every theme).
  final double textScale;

  static const minRadius = 0.4, maxRadius = 1.6;
  static const maxGlow = 1.5;
  static const minTextScale = 0.85, maxTextScale = 1.3;

  /// Full effects: live glass blur and the drifting background. Off (the
  /// Lite look, the default) the glass is a cheap gradient and the sky
  /// is painted once: the same look, far less work for the phone.
  final bool fullEffects;

  /// The style's name (NyxStyle.name).
  final String style;

  /// A curated palette's id (NyxPalette.id) when one was chosen; its color
  /// is then [customAccent] too, so the accent and icon follow it.
  final String? palette;

  /// Pure black backgrounds and darker glass (OLED screens).
  final bool amoled;

  /// The accent from the phone's wallpaper (Android 12+, Material You).
  final bool dynamicColor;

  /// The preset's name (NyxPreset.name); the launcher icon is always one
  /// of the presets, the nearest to [customAccent] when that is set.
  final String preset;

  /// A color the user picked (ARGB); null follows [preset].
  final int? customAccent;

  /// How opaque the frosted glass is, 0.1 to 0.95.
  final double glassOpacity;

  /// The glass's blur strength (sigma), 0 to 40.
  final double blur;

  /// The tilted, perspective frames and the 3D power button.
  final bool depth3d;

  /// The drifting stars and aurora behind the pages.
  final bool animatedBackground;

  /// The blur the glass really gets: none in the Lite look.
  double get liveBlur => fullEffects ? blur : 0;

  /// Whether the background really drifts: only with full effects.
  bool get liveBackground => fullEffects && animatedBackground;

  /// A new install's look: Proton Secure Core, the app's main design.
  static const fresh = NyxLook();

  static const minOpacity = 0.1, maxOpacity = 0.95;
  static const maxBlur = 40.0;

  NyxLook copyWith({
    String? layout,
    Map<String, String>? layoutPalettes,
    String? preset,
    int? customAccent,
    bool clearCustom = false,
    double? glassOpacity,
    double? blur,
    bool? depth3d,
    bool? animatedBackground,
    String? style,
    String? palette,
    bool clearPalette = false,
    bool? amoled,
    bool? dynamicColor,
    bool? fullEffects,
    bool? customLight,
    double? customShade,
    double? customRadius,
    double? customGlow,
    double? textScale,
    bool? followSystem,
  }) => NyxLook(
    layout: layout ?? this.layout,
    layoutPalettes: layoutPalettes ?? this.layoutPalettes,
    preset: preset ?? this.preset,
    customAccent: clearCustom ? null : (customAccent ?? this.customAccent),
    glassOpacity: (glassOpacity ?? this.glassOpacity).clamp(
      minOpacity,
      maxOpacity,
    ),
    blur: (blur ?? this.blur).clamp(0, maxBlur),
    depth3d: depth3d ?? this.depth3d,
    animatedBackground: animatedBackground ?? this.animatedBackground,
    style: style ?? this.style,
    // A preset or a picked color is not a palette any more.
    palette: clearPalette || clearCustom ? palette : (palette ?? this.palette),
    amoled: amoled ?? this.amoled,
    dynamicColor: dynamicColor ?? this.dynamicColor,
    fullEffects: fullEffects ?? this.fullEffects,
    customLight: customLight ?? this.customLight,
    customShade: (customShade ?? this.customShade).clamp(0.0, 1.0),
    customRadius: (customRadius ?? this.customRadius).clamp(
      minRadius,
      maxRadius,
    ),
    customGlow: (customGlow ?? this.customGlow).clamp(0.0, maxGlow),
    textScale: (textScale ?? this.textScale).clamp(minTextScale, maxTextScale),
    followSystem: followSystem ?? this.followSystem,
  );

  Map<String, Object?> toJson() => {
    'layout': layout,
    if (layoutPalettes.isNotEmpty) 'layout_palettes': layoutPalettes,
    'preset': preset,
    'custom_accent': customAccent,
    'glass_opacity': glassOpacity,
    'blur': blur,
    'depth_3d': depth3d,
    'animated_background': animatedBackground,
    'style': style,
    'palette': palette,
    'amoled': amoled,
    'dynamic_color': dynamicColor,
    'full_effects': fullEffects,
    'custom_light': customLight,
    'custom_shade': customShade,
    'custom_radius': customRadius,
    'custom_glow': customGlow,
    'text_scale': textScale,
    if (followSystem) 'follow_system': true,
  };

  static NyxLook fromJson(Object? j) {
    if (j is! Map<String, Object?>) return fresh;
    double number(Object? v, double fallback) =>
        v is num ? v.toDouble() : fallback;
    // The NX themes only: an older style, palette, wallpaper color or
    // AMOLED black becomes NX Teal. The custom theme's color and settings
    // are kept whichever theme is chosen.
    final style = j['style'];
    final custom = j['custom_accent'];
    final layout = j['layout'];
    final palettes = j['layout_palettes'];
    // No saved layout (a new install, or a save from before layouts), an
    // unknown one, or a retired one (Classic, AMOLED Pulse): Proton Secure
    // Core, the app's main design.
    final kept =
        layout is String &&
        nxLayoutNames.contains(layout) &&
        !retiredLayoutNames.contains(layout);
    return const NyxLook().copyWith(
      layout: kept ? layout : 'protonCore',
      layoutPalettes: palettes is Map
          ? {
              for (final e in palettes.entries)
                if (e.key is String && e.value is String)
                  e.key as String: e.value as String,
            }
          : const {},
      // AMOLED black and the wallpaper's color belong to the designed
      // layouts: a look migrated from Classic starts without them.
      amoled: kept && j['amoled'] == true,
      dynamicColor: kept && j['dynamic_color'] == true,
      customAccent: custom is int ? custom : null,
      customLight: j['custom_light'] == true,
      customShade: number(j['custom_shade'], 0.5),
      customRadius: number(j['custom_radius'], 0.9),
      customGlow: number(j['custom_glow'], 0.55),
      textScale: number(j['text_scale'], 1.0),
      preset: j['preset'] is String ? j['preset']! as String : null,
      glassOpacity: number(j['glass_opacity'], 0.65),
      blur: number(j['blur'], 24),
      depth3d: j['depth_3d'] != false,
      animatedBackground: j['animated_background'] != false,
      style: style is String && nxThemeNames.contains(style) ? style : 'nxTeal',
      fullEffects: j['full_effects'] == true,
      followSystem: j['follow_system'] == true,
    );
  }
}
