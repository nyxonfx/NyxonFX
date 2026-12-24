/// NyxonFX's look: the neon preset or a custom accent, and the glass
/// settings of the Themes page. Kept in app-settings.json (AppSettings,
/// key "nyx_look") beside the app's other preferences.
class NyxLook {
  const NyxLook({
    this.preset = 'cyberCyan',
    this.customAccent,
    this.glassOpacity = 0.65,
    this.blur = 24,
    this.depth3d = true,
    this.animatedBackground = true,
  });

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
  );

  Map<String, Object?> toJson() => {
    'preset': preset,
    'custom_accent': customAccent,
    'glass_opacity': glassOpacity,
    'blur': blur,
    'depth_3d': depth3d,
    'animated_background': animatedBackground,
  };

  static NyxLook fromJson(Object? j) {
    if (j is! Map<String, Object?>) return const NyxLook();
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
    );
  }
}
