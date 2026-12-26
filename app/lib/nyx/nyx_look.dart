/// NyxonFX's look: the style (the whole look: background, card shape,
/// glow), the neon preset, a curated palette or a custom accent, and the
/// glass settings of the Themes page. Kept in app-settings.json (AppSettings,
/// key "nyx_look") beside the app's other preferences.
class NyxLook {
  const NyxLook({
    this.preset = 'cyberCyan',
    this.customAccent,
    this.glassOpacity = 0.65,
    this.blur = 24,
    this.depth3d = true,
    this.animatedBackground = true,
    this.style = 'neon3d',
    this.palette,
    this.amoled = false,
    this.dynamicColor = false,
    this.fullEffects = false,
  });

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

  /// A new install's look: 3D Neon in Cyber Cyan, the first style on the
  /// Themes page. (A saved look keeps its own style.)
  static const fresh = NyxLook();

  static const minOpacity = 0.1, maxOpacity = 0.95;
  static const maxBlur = 40.0;

  NyxLook copyWith({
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
  }) => NyxLook(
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
  );

  Map<String, Object?> toJson() => {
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
  };

  static NyxLook fromJson(Object? j) {
    if (j is! Map<String, Object?>) return fresh;
    double number(Object? v, double fallback) =>
        v is num ? v.toDouble() : fallback;
    return const NyxLook().copyWith(
      preset: j['preset'] is String ? j['preset']! as String : null,
      customAccent: j['custom_accent'] is int
          ? j['custom_accent']! as int
          : null,
      glassOpacity: number(j['glass_opacity'], 0.65),
      blur: number(j['blur'], 24),
      depth3d: j['depth_3d'] != false,
      animatedBackground: j['animated_background'] != false,
      style: j['style'] is String ? j['style']! as String : null,
      palette: j['palette'] is String ? j['palette']! as String : null,
      amoled: j['amoled'] == true,
      dynamicColor: j['dynamic_color'] == true,
      fullEffects: j['full_effects'] == true,
    );
  }
}
