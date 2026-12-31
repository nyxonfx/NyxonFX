import 'dart:ui';

import 'package:material_ui/material_ui.dart';

import 'nyx_theme.dart';
import 'nyx_widgets.dart';

/// The home page's stage: a large frosted glass card with a second card
/// peeking out behind it, a grab bar on top and a soft glow of the accent
/// in its middle, where the power button sits. It follows the chosen
/// style: its corners, border, glow, blur, AMOLED and 3D tilt.
class NyxStage extends StatelessWidget {
  const NyxStage({super.key, required this.child, this.glow});

  final Widget child;

  /// The glow in the middle; the accent by default.
  final Color? glow;

  @override
  Widget build(BuildContext context) {
    final scope = NyxScope.of(context);
    final look = scope.look;
    final style = look.spec;
    final accent = glow ?? scope.accent;
    final radius = BorderRadius.circular(30 * style.radiusScale);
    final o = look.glassOpacity;
    final amoled = look.amoled;
    final depth = look.is3d;

    if (depth) {
      // 3D Neon: no frame. The status and the orbiting power button float
      // on the space background, as in the style's own design; the
      // button's own glow lights them.
      return Padding(
        padding: const EdgeInsets.fromLTRB(8, 6, 8, 6),
        child: child,
      );
    }

    final back = DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: radius,
        color: Colors.white.withValues(alpha: amoled ? 0.04 : 0.07 * o + 0.02),
        border: Border.all(
          color: style.light
              ? style.hairline
              : Colors.white.withValues(alpha: 0.12),
          width: style.border,
        ),
      ),
    );

    final surface = DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: radius,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: amoled
              ? [
                  Colors.white.withValues(alpha: 0.07 * o + 0.02),
                  Colors.black.withValues(alpha: 0.55 * o),
                ]
              : [
                  Colors.white.withValues(alpha: 0.18 * o + 0.05),
                  Colors.white.withValues(alpha: 0.05 * o + 0.01),
                ],
        ),
        border: Border.all(
          color: Color.lerp(
            Colors.white,
            accent,
            0.35,
          )!.withValues(alpha: 0.22 + 0.2 * style.glow.clamp(0, 1)),
          width: 1.2 * style.border,
        ),
      ),
      child: Stack(
        children: [
          // The accent's glow behind the button.
          Positioned.fill(
            child: IgnorePointer(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    center: const Alignment(0, -0.05),
                    radius: 0.75,
                    colors: [
                      accent.withValues(alpha: 0.16 * style.glow.clamp(0, 1.5)),
                      accent.withValues(alpha: 0),
                    ],
                  ),
                ),
              ),
            ),
          ),
          // A thin highlight along the top edge: light on glass.
          Positioned(
            top: 0,
            left: 24,
            right: 24,
            height: 1.2,
            child: IgnorePointer(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.white.withValues(alpha: 0),
                      Colors.white.withValues(alpha: 0.45),
                      Colors.white.withValues(alpha: 0),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 10, 18, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Container(
                    width: 46,
                    height: 5,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(3),
                      color: Colors.white.withValues(alpha: 0.22),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                child,
              ],
            ),
          ),
        ],
      ),
    );

    Widget front = DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: radius,
        boxShadow: [
          BoxShadow(
            color: accent.withValues(alpha: 0.22 * style.glow.clamp(0, 1.5)),
            blurRadius: 30,
            spreadRadius: -6,
          ),
          BoxShadow(
            color: const Color(0xAA000000),
            offset: Offset(0, depth ? 22 : 12),
            blurRadius: depth ? 36 : 24,
            spreadRadius: -10,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: radius,
        child: look.liveBlur > 0.5
            ? BackdropFilter(
                filter: ImageFilter.blur(
                  sigmaX: look.liveBlur,
                  sigmaY: look.liveBlur,
                ),
                child: surface,
              )
            : surface,
      ),
    );

    Widget stage = Stack(
      children: [
        Positioned(top: 0, left: 18, right: 18, height: 90, child: back),
        Padding(padding: const EdgeInsets.only(top: 9), child: front),
      ],
    );
    if (depth) {
      stage = Transform(
        alignment: Alignment.center,
        transform: Matrix4.identity()
          ..setEntry(3, 2, 0.0009)
          ..rotateX(0.035),
        child: stage,
      );
    }
    return stage;
  }
}

/// A small frosted capsule with an icon and a value: the stats under the
/// stage (download, upload, ping).
class NyxStatPill extends StatelessWidget {
  const NyxStatPill({
    super.key,
    required this.icon,
    required this.value,
    this.label,
  });

  final IconData icon;
  final String value;
  final String? label;

  @override
  Widget build(BuildContext context) {
    final scope = NyxScope.of(context);
    final accent = scope.accent;
    final style = scope.look.spec;
    final radius = BorderRadius.circular(16 * style.radiusScale);
    final content = Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 17, color: accent),
          const SizedBox(width: 6),
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                if (label != null)
                  Text(
                    label!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: NyxColors.muted,
                      fontSize: 10.5,
                      height: 1.1,
                    ),
                  ),
                Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: NyxColors.text,
                    fontSize: 13.5,
                    fontWeight: FontWeight.w600,
                    height: 1.2,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
    if (scope.look.is3d) {
      // 3D Neon: a small leaning glass tile with a neon rim.
      return NyxGlass(
        skew: -0.12,
        tilt: false,
        glow: 0.55,
        radius: 14,
        padding: EdgeInsets.zero,
        child: content,
      );
    }
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: radius,
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.white.withValues(alpha: scope.look.amoled ? 0.06 : 0.12),
            Colors.white.withValues(alpha: 0.03),
          ],
        ),
        border: Border.all(
          color: style.light
              ? style.hairline
              : Colors.white.withValues(alpha: 0.16),
          width: style.border,
        ),
      ),
      child: content,
    );
  }
}

/// A live dot and a place: the stage's location line.
class NyxLocationLine extends StatelessWidget {
  const NyxLocationLine({
    super.key,
    required this.text,
    this.color,
    this.onTap,
  });

  final String text;
  final Color? color;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final dot = color ?? NyxScope.of(context).accent;
    return Center(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: dot,
                  boxShadow: [BoxShadow(color: dot, blurRadius: 8)],
                ),
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  text,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(color: NyxColors.text, fontSize: 15),
                ),
              ),
              if (onTap != null) ...[
                const SizedBox(width: 4),
                Icon(
                  Icons.chevron_right_rounded,
                  size: 18,
                  color: NyxColors.muted,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// The home's mode accent: Public Configs keeps the theme's accent; the
/// Firefox 50GB mode glows orange into violet. Below it the accent is the
/// mode's (rims, stage glow, pills), with a faint wash of its colors
/// behind; a mode switch blends from one to the other.
class NyxModeTint extends StatelessWidget {
  const NyxModeTint({
    super.key,
    required this.firefox,
    required this.child,
    this.wash = true,
    this.tintColor = NyxModeColors.firefoxViolet,
    this.washColor = NyxModeColors.firefox,
  });

  /// A mode with its own colors is shown (Firefox).
  final bool firefox;

  /// The mode's colors: the tiles' and rims' tint, and the wash's warm end
  /// (Firefox: violet and orange).
  final Color tintColor;
  final Color washColor;

  /// The faint background wash of the mode's colors.
  final bool wash;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final scope = NyxScope.of(context);
    // A designed layout keeps its own colors on every mode.
    if (!scope.look.spec.layout.isClassic) return child;
    final still = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    return TweenAnimationBuilder<double>(
      tween: Tween(end: firefox ? 1 : 0),
      duration: still ? Duration.zero : const Duration(milliseconds: 520),
      curve: Curves.easeInOutCubic,
      child: child,
      builder: (context, t, child) {
        final base = scope.look.accent;
        // The tiles, rims and bar take the violet end; the orange lives
        // in the glow, the quota ring and the wash.
        final tint = Color.lerp(base, tintColor, t)!;
        return NyxScope(
          look: scope.look,
          tint: t == 0 ? null : tint,
          child: !wash
              ? child!
              : DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Color.lerp(
                          base.withValues(alpha: 0.03),
                          washColor.withValues(alpha: 0.09),
                          t,
                        )!,
                        Colors.transparent,
                        Color.lerp(
                          Colors.transparent,
                          tintColor.withValues(alpha: 0.08),
                          t,
                        )!,
                      ],
                      stops: const [0, 0.45, 1],
                    ),
                  ),
                  child: child,
                ),
        );
      },
    );
  }
}
