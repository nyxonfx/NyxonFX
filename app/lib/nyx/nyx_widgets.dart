import 'dart:math' as math;
import 'dart:ui' show ImageFilter;

import 'package:material_ui/material_ui.dart';

import '../ui/widgets.dart' show OwnTopBar;
import 'nyx_backdrops.dart';
import 'nyx_look.dart';
import 'nyx_marks.dart';
import 'nyx_theme.dart';

/// The style's sky behind the pages (NyxSkyPainter): it drifts when the
/// look's animated background is on.
class NyxBackground extends StatefulWidget {
  const NyxBackground({super.key, required this.child});

  final Widget child;

  @override
  State<NyxBackground> createState() => _NyxBackgroundState();
}

class _NyxBackgroundState extends State<NyxBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _drift = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 28),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final animated = NyxScope.of(context).look.liveBackground;
    // Tests and reduced motion get a still sky.
    final still = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    if (animated && !still) {
      if (!_drift.isAnimating) _drift.repeat();
    } else {
      _drift.stop();
    }
  }

  @override
  void dispose() {
    _drift.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scope = NyxScope.of(context);
    final accent = scope.accent;
    final style = scope.look.styleValue;
    final amoled = scope.look.amoled;
    return Stack(
      fit: StackFit.expand,
      children: [
        RepaintBoundary(
          child: AnimatedBuilder(
            animation: _drift,
            builder: (context, _) => CustomPaint(
              painter: NyxSkyPainter(
                backdrop: style.backdrop,
                accent: accent,
                partner: style.partner,
                amoled: amoled,
                t: _drift.value,
              ),
            ),
          ),
        ),
        widget.child,
      ],
    );
  }
}

/// A frosted glass card with a glowing neon border, shaped by the style:
/// in 3D Neon with depth on, a tilted parallelogram in perspective (its
/// content upright); in the other styles upright, rounder or sharper.
class NyxGlass extends StatelessWidget {
  const NyxGlass({
    super.key,
    required this.child,
    this.skew = -0.08,
    this.padding = const EdgeInsets.all(16),
    this.radius = 22,
    this.color,
    this.glow = 1,
    this.selected = false,
    this.onTap,
    this.tilt = true,
    this.bevel = 0,
  });

  final Widget child;

  /// A raised, beveled neon rim (0 none, 1 full): a lit outer edge, a
  /// shadowed inner one and a soft sheen at the top, in [color].
  final double bevel;

  /// The parallelogram's lean (radians-like, Matrix4.skewX); 0 is upright.
  final double skew;
  final EdgeInsetsGeometry padding;
  final double radius;

  /// The border's color; the accent by default.
  final Color? color;

  /// How strong the neon glow is, 0 to 1.
  final double glow;

  /// A chosen card: filled with its color.
  final bool selected;
  final VoidCallback? onTap;

  /// Whether the 3D look tilts it back a little (perspective).
  final bool tilt;

  @override
  Widget build(BuildContext context) {
    final scope = NyxScope.of(context);
    final look = scope.look;
    final neon = color ?? scope.accent;
    final style = look.styleValue;
    final depth = look.is3d;
    final lean = depth ? skew : 0.0;
    final shape = BorderRadius.circular(radius * style.radiusScale);
    final opacity = look.glassOpacity;
    final glow = this.glow * style.glow;
    final amoled = look.amoled;
    Widget body = Padding(padding: padding, child: child);
    if (lean != 0) {
      // The card leans; its content does not.
      body = Transform(
        alignment: Alignment.center,
        transform: Matrix4.skewX(-lean),
        child: body,
      );
    }
    if (onTap != null) {
      body = Material(
        type: MaterialType.transparency,
        child: InkWell(onTap: onTap, borderRadius: shape, child: body),
      );
    }
    final surface = DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: shape,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: selected
              ? [
                  neon.withValues(alpha: 0.55 + 0.35 * opacity),
                  neon.withValues(alpha: 0.25 + 0.3 * opacity),
                ]
              : amoled
              // Darker glass on black: little light, most pixels off.
              ? [
                  Colors.white.withValues(alpha: 0.07 * opacity + 0.01),
                  Colors.black.withValues(alpha: 0.5 * opacity),
                ]
              : [
                  Colors.white.withValues(alpha: 0.16 * opacity + 0.02),
                  Colors.white.withValues(alpha: 0.03 * opacity),
                ],
        ),
        border: Border.all(
          color: neon.withValues(alpha: selected ? 0.95 : 0.25 + 0.5 * glow),
          width: (selected ? 1.8 : 1.3) * style.border,
        ),
      ),
      child: body,
    );
    Widget card = DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: shape,
        boxShadow: [
          if (glow > 0)
            BoxShadow(
              color: neon.withValues(alpha: (selected ? 0.55 : 0.28) * glow),
              blurRadius: selected ? 26 : 18,
              spreadRadius: -2,
            ),
          if (depth)
            const BoxShadow(
              color: Color(0x99000000),
              offset: Offset(0, 14),
              blurRadius: 26,
              spreadRadius: -6,
            ),
        ],
      ),
      child: ClipRRect(
        borderRadius: shape,
        child: look.liveBlur > 0.5
            ? BackdropFilter(
                filter: ImageFilter.blur(
                  sigmaX: look.liveBlur,
                  sigmaY: look.liveBlur,
                ),
                child: bevel > 0 ? _bevelled(surface, neon, shape) : surface,
              )
            : bevel > 0
            ? _bevelled(surface, neon, shape)
            : surface,
      ),
    );
    if (depth) {
      final m = Matrix4.identity();
      if (tilt) {
        m
          ..setEntry(3, 2, 0.0011)
          ..rotateX(0.05);
      }
      m.multiply(Matrix4.skewX(lean));
      card = Transform(alignment: Alignment.center, transform: m, child: card);
    }
    if (onTap == null) return card;
    return NyxPressDepth(strength: depth ? 1 : 0.6, child: card);
  }

  Widget _bevelled(Widget surface, Color neon, BorderRadius shape) =>
      CustomPaint(
        foregroundPainter: _BevelPainter(neon, shape, bevel.clamp(0, 1)),
        child: surface,
      );
}

/// The beveled rim of [NyxGlass]: light from the top-left.
class _BevelPainter extends CustomPainter {
  const _BevelPainter(this.neon, this.shape, this.strength);

  final Color neon;
  final BorderRadius shape;
  final double strength;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final k = strength;
    // A soft sheen across the top.
    canvas.drawRRect(
      shape.toRRect(rect),
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          stops: const [0, 0.35],
          colors: [
            Colors.white.withValues(alpha: 0.07 * k),
            Colors.white.withValues(alpha: 0),
          ],
        ).createShader(rect),
    );
    // The lit outer edge: bright at the top-left, the neon along the
    // sides, shadowed at the bottom-right.
    final outer = shape.toRRect(rect.deflate(1.2));
    canvas.drawRRect(
      outer,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.2
        ..shader = LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          stops: const [0, 0.28, 0.7, 1],
          colors: [
            Color.lerp(neon, Colors.white, 0.65)!.withValues(alpha: 0.9 * k),
            neon.withValues(alpha: 0.85 * k),
            neon.withValues(alpha: 0.45 * k),
            Colors.black.withValues(alpha: 0.55 * k),
          ],
        ).createShader(rect),
    );
    // The inner edge, lit the other way: the rim reads as raised.
    final inner = shape.toRRect(rect.deflate(4));
    canvas.drawRRect(
      inner,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1
        ..shader = LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.black.withValues(alpha: 0.45 * k),
            neon.withValues(alpha: 0.18 * k),
            Color.lerp(neon, Colors.white, 0.5)!.withValues(alpha: 0.35 * k),
          ],
        ).createShader(rect),
    );
  }

  @override
  bool shouldRepaint(_BevelPainter old) =>
      old.neon != neon || old.shape != shape || old.strength != strength;
}

/// Press depth: while a finger is down the child sinks (scales down a
/// little and tilts back in perspective, as if pushed into the screen),
/// and springs back on release. Pointer events pass through untouched, so
/// the child's own taps work as before. Off when the system asks for less
/// motion.
class NyxPressDepth extends StatefulWidget {
  const NyxPressDepth({super.key, required this.child, this.strength = 1});

  final Widget child;
  final double strength;

  @override
  State<NyxPressDepth> createState() => _NyxPressDepthState();
}

class _NyxPressDepthState extends State<NyxPressDepth>
    with SingleTickerProviderStateMixin {
  late final AnimationController _press = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 110),
    reverseDuration: const Duration(milliseconds: 260),
  );

  @override
  void dispose() {
    _press.dispose();
    super.dispose();
  }

  void _down(PointerDownEvent _) {
    if (MediaQuery.maybeDisableAnimationsOf(context) ?? false) return;
    _press.forward();
  }

  void _up(PointerEvent _) => _press.reverse();

  @override
  Widget build(BuildContext context) => Listener(
    onPointerDown: _down,
    onPointerUp: _up,
    onPointerCancel: _up,
    child: AnimatedBuilder(
      animation: _press,
      child: widget.child,
      builder: (context, child) {
        final t = Curves.easeOut.transform(_press.value) * widget.strength;
        if (t == 0) return child!;
        final s = 1 - 0.035 * t;
        return Transform(
          alignment: Alignment.center,
          transform: Matrix4.identity()
            ..setEntry(3, 2, 0.0015)
            ..rotateX(0.07 * t)
            ..translateByDouble(0, 2.5 * t, 0, 1)
            ..scaleByDouble(s, s, 1, 1),
          child: child,
        );
      },
    ),
  );
}

/// The pixel width to decode an image drawn [size] wide at: the screen's
/// density, so a small logo is not decoded at the file's full size.
int nyxCacheSize(BuildContext context, double size) =>
    (size * MediaQuery.devicePixelRatioOf(context)).ceil().clamp(16, 1024);

/// The NyxonFX shield in the preset's color (the launcher icon's art).
class NyxLogo extends StatelessWidget {
  const NyxLogo({super.key, this.size = 40, this.glow = true});

  final double size;
  final bool glow;

  @override
  Widget build(BuildContext context) {
    final scope = NyxScope.of(context);
    final image = ClipRRect(
      borderRadius: BorderRadius.circular(size * 0.24),
      child: Image.asset(
        scope.look.iconPreset.asset,
        width: size,
        height: size,
        // Decoded at the size it is drawn, not the file's full size.
        cacheWidth: nyxCacheSize(context, size),
        fit: BoxFit.cover,
        // No asset in a test bundle: a plain shield.
        errorBuilder: (_, _, _) =>
            Icon(Icons.shield_rounded, size: size, color: scope.accent),
      ),
    );
    if (!glow) return image;
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(size * 0.24),
        boxShadow: [
          BoxShadow(
            color: scope.accent.withValues(alpha: 0.55),
            blurRadius: size * 0.45,
          ),
        ],
      ),
      child: image,
    );
  }
}

/// The NFX mark alone, in the preset's colors (the splash).
class NyxMark extends StatelessWidget {
  const NyxMark({super.key, this.size = 160});

  final double size;

  @override
  Widget build(BuildContext context) {
    final scope = NyxScope.of(context);
    return Image.asset(
      'assets/nyx/mark_${scope.look.iconPreset.file}.webp',
      width: size,
      height: size,
      cacheWidth: nyxCacheSize(context, size),
      fit: BoxFit.contain,
      errorBuilder: (_, _, _) => NyxLogo(size: size * 0.8, glow: false),
    );
  }
}

/// "NyxonFX" with "FX" in the accent.
class NyxWordmark extends StatelessWidget {
  const NyxWordmark({super.key, this.size = 22});

  final double size;

  @override
  Widget build(BuildContext context) {
    final accent = NyxScope.of(context).accent;
    final style = TextStyle(
      fontSize: size,
      fontWeight: FontWeight.w700,
      letterSpacing: 0.3,
      color: NyxColors.text,
      fontFamily: 'Inter',
    );
    // The name reads left to right in Persian too.
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(text: 'Nyxon', style: style),
          TextSpan(
            text: 'FX',
            style: style.copyWith(
              color: accent,
              shadows: [Shadow(color: accent, blurRadius: 12)],
            ),
          ),
        ],
      ),
      textDirection: TextDirection.ltr,
    );
  }
}

/// The glass bar at the top of a page: the logo and name, or a title.
class NyxHeader extends StatelessWidget {
  const NyxHeader({super.key, this.title, this.trailing, this.leading});

  final String? title;
  final Widget? trailing;
  final Widget? leading;

  @override
  Widget build(BuildContext context) => NyxGlass(
    skew: -0.04,
    tilt: false,
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
    child: SizedBox(
      height: 40,
      child: Row(
        children: [
          ?leading,
          if (title == null) ...[
            const NyxNMark(size: 34),
            const SizedBox(width: 10),
            const NyxWordmark(),
          ] else
            Expanded(
              child: Text(
                // Page titles in capitals, as the 3D design has them
                // (Persian has no case).
                title!.toUpperCase(),
                textAlign: leading == null ? TextAlign.center : TextAlign.start,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  // Spacing would break Persian letters apart.
                  letterSpacing: Directionality.of(context) == TextDirection.rtl
                      ? 0
                      : 1.6,
                  color: NyxScope.of(context).accent,
                  shadows: [
                    Shadow(
                      color: NyxScope.of(context).accent.withValues(alpha: 0.7),
                      blurRadius: 14,
                    ),
                  ],
                ),
              ),
            ),
          if (title == null) const Spacer(),
          ?trailing,
        ],
      ),
    ),
  );
}

/// Two (or more) tilted glass tiles side by side, one chosen.
class NyxSegmented extends StatelessWidget {
  const NyxSegmented({
    super.key,
    required this.index,
    required this.items,
    required this.onChanged,
  });

  final int index;
  final List<(IconData, String)> items;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final scope = NyxScope.of(context);
    final accent = scope.accent;
    // 3D Neon: tall leaning tiles, the icon over the name; the flat styles:
    // a compact pill each.
    final tall = scope.look.is3d;
    return Row(
      children: [
        for (var i = 0; i < items.length; i++) ...[
          if (i > 0) const SizedBox(width: 10),
          Expanded(
            child: NyxGlass(
              skew: tall ? -0.14 : -0.12,
              selected: i == index,
              bevel: tall ? (i == index ? 1 : 0.5) : 0,
              glow: i == index ? 1 : 0.45,
              onTap: () => onChanged(i),
              padding: EdgeInsets.symmetric(
                vertical: tall ? 22 : 13,
                horizontal: 10,
              ),
              child: Flex(
                direction: tall ? Axis.vertical : Axis.horizontal,
                mainAxisSize: tall ? MainAxisSize.min : MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    items[i].$1,
                    size: tall ? 40 : 22,
                    color: i == index ? onAccent(accent) : accent,
                    shadows: [
                      Shadow(
                        color: (i == index ? Colors.white : accent).withValues(
                          alpha: 0.5,
                        ),
                        blurRadius: 12,
                      ),
                    ],
                  ),
                  SizedBox(width: tall ? 0 : 8, height: tall ? 8 : 0),
                  Flexible(
                    child: Text(
                      items[i].$2,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: tall ? 16 : 15,
                        color: i == index ? onAccent(accent) : NyxColors.text,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }
}

/// The glowing 3D power button, with an orbit ring around it.
class NyxPowerButton extends StatefulWidget {
  const NyxPowerButton({
    super.key,
    required this.on,
    required this.busy,
    required this.onTap,
    this.size = 150,
    this.semanticLabel,
  });

  final bool on;
  final bool busy;
  final VoidCallback? onTap;
  final double size;
  final String? semanticLabel;

  @override
  State<NyxPowerButton> createState() => _NyxPowerButtonState();
}

class _NyxPowerButtonState extends State<NyxPowerButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _spin = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 6),
  );
  bool _down = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _sync();
  }

  @override
  void didUpdateWidget(NyxPowerButton old) {
    super.didUpdateWidget(old);
    _sync();
  }

  void _sync() {
    final still = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    // The orbit turns while connecting; once on it holds still unless
    // full effects are on, so nothing ticks while the phone is idle.
    final full = NyxScope.of(context).look.fullEffects;
    final moving = !still && (widget.busy || (widget.on && full));
    if (moving && !_spin.isAnimating) {
      _spin.repeat();
    } else if (!moving) {
      _spin.stop();
    }
  }

  @override
  void dispose() {
    _spin.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scope = NyxScope.of(context);
    final accent = scope.accent;
    final glow = widget.on ? NyxColors.good : accent;
    final s = widget.size;
    final depth = scope.look.is3d;
    final power = scope.look.styleValue.power;
    return Semantics(
      button: true,
      toggled: widget.on,
      label: widget.semanticLabel,
      child: GestureDetector(
        onTapDown: (_) => setState(() => _down = true),
        onTapCancel: () => setState(() => _down = false),
        onTapUp: (_) => setState(() => _down = false),
        onTap: widget.onTap,
        child: AnimatedScale(
          scale: _down ? 0.94 : 1,
          duration: const Duration(milliseconds: 120),
          child: SizedBox(
            width: s * 1.6,
            height: s * 1.15,
            child: AnimatedBuilder(
              animation: _spin,
              builder: (context, _) => CustomPaint(
                // Eclipse's corona is its ring.
                painter: power == NyxPowerLook.corona
                    ? null
                    : _OrbitPainter(
                        color: power == NyxPowerLook.solid ? accent : glow,
                        accent: accent,
                        t: _spin.value,
                        depth: depth,
                      ),
                child: Center(
                  child: power != NyxPowerLook.orbit
                      ? _StyledDisc(
                          power: power,
                          accent: accent,
                          on: widget.on,
                          busy: widget.busy,
                          size: s,
                        )
                      : Container(
                          width: s,
                          height: s,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: RadialGradient(
                              center: depth
                                  ? const Alignment(-0.3, -0.4)
                                  : Alignment.center,
                              colors: [
                                Color.lerp(NyxColors.deep, glow, 0.35)!,
                                NyxColors.navy,
                                NyxColors.space,
                              ],
                              stops: const [0, 0.6, 1],
                            ),
                            border: Border.all(
                              color: glow.withValues(alpha: 0.95),
                              width: 3,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: glow.withValues(
                                  alpha: widget.on ? 0.75 : 0.45,
                                ),
                                blurRadius: widget.on ? 46 : 28,
                                spreadRadius: widget.on ? 4 : 0,
                              ),
                              if (depth)
                                const BoxShadow(
                                  color: Color(0xCC000000),
                                  offset: Offset(0, 18),
                                  blurRadius: 24,
                                ),
                            ],
                          ),
                          child: Center(
                            child: widget.busy
                                ? SizedBox.square(
                                    dimension: s * 0.36,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 4,
                                      color: glow,
                                    ),
                                  )
                                : Icon(
                                    Icons.power_settings_new_rounded,
                                    size: s * 0.44,
                                    color: Colors.white,
                                    shadows: [
                                      Shadow(color: glow, blurRadius: 18),
                                    ],
                                  ),
                          ),
                        ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// The power button's disc in the styles other than 3D Neon: Midnight's
/// calm solid glow (filled when on), Obsidian's hexagon in a ring and
/// Eclipse's dark disc in a corona.
class _StyledDisc extends StatelessWidget {
  const _StyledDisc({
    required this.power,
    required this.accent,
    required this.on,
    required this.busy,
    required this.size,
  });

  final NyxPowerLook power;
  final Color accent;
  final bool on;
  final bool busy;
  final double size;

  @override
  Widget build(BuildContext context) {
    final s = size;
    final solidOn = power == NyxPowerLook.solid && on;
    // Midnight shows "on" in its own color; the others in green.
    final glow = power == NyxPowerLook.solid || !on ? accent : NyxColors.good;
    final iconColor = solidOn ? const Color(0xFF06203A) : Colors.white;
    final Widget icon = busy
        ? SizedBox.square(
            dimension: s * 0.36,
            child: CircularProgressIndicator(
              strokeWidth: 4,
              color: solidOn ? iconColor : glow,
            ),
          )
        : Icon(
            Icons.power_settings_new_rounded,
            size: s * 0.42,
            color: power == NyxPowerLook.solid && !on ? glow : iconColor,
            shadows: solidOn ? null : [Shadow(color: glow, blurRadius: 16)],
          );
    final BoxDecoration decoration;
    switch (power) {
      case NyxPowerLook.solid:
        decoration = BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            colors: on
                ? [Color.lerp(accent, Colors.white, 0.35)!, accent]
                : [
                    Colors.white.withValues(alpha: 0.12),
                    Colors.white.withValues(alpha: 0.04),
                  ],
          ),
          border: Border.all(
            color: accent.withValues(alpha: on ? 0.9 : 0.7),
            width: 2,
          ),
          boxShadow: [
            BoxShadow(
              color: accent.withValues(alpha: on ? 0.6 : 0.3),
              blurRadius: on ? 40 : 22,
              spreadRadius: on ? 2 : 0,
            ),
          ],
        );
      case NyxPowerLook.corona:
        decoration = BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.black,
          border: Border.all(color: glow.withValues(alpha: 0.7), width: 1.5),
          boxShadow: [
            BoxShadow(
              color: glow.withValues(alpha: on ? 0.85 : 0.55),
              blurRadius: on ? 60 : 38,
              spreadRadius: on ? 8 : 3,
            ),
          ],
        );
      case NyxPowerLook.hex:
      case NyxPowerLook.orbit:
        decoration = BoxDecoration(
          shape: BoxShape.circle,
          color: const Color(0xFF0A0A0F),
          border: Border.all(color: glow.withValues(alpha: 0.9), width: 2.5),
          boxShadow: [
            BoxShadow(
              color: glow.withValues(alpha: on ? 0.7 : 0.4),
              blurRadius: on ? 40 : 24,
            ),
          ],
        );
    }
    return Container(
      width: s,
      height: s,
      decoration: decoration,
      child: power == NyxPowerLook.hex
          ? CustomPaint(
              painter: _HexPainter(color: glow),
              child: Center(child: icon),
            )
          : Center(child: icon),
    );
  }
}

/// Obsidian's hexagon inside the power button's ring.
class _HexPainter extends CustomPainter {
  _HexPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final r = size.shortestSide * 0.34;
    final hex = Path();
    for (var i = 0; i < 6; i++) {
      final a = math.pi / 6 + i * math.pi / 3;
      final p = c + Offset(math.cos(a), math.sin(a)) * r;
      i == 0 ? hex.moveTo(p.dx, p.dy) : hex.lineTo(p.dx, p.dy);
    }
    hex.close();
    canvas.drawPath(
      hex,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [const Color(0xFF2A2A33), const Color(0xFF0E0E14)],
        ).createShader(Rect.fromCircle(center: c, radius: r)),
    );
    canvas.drawPath(
      hex,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.4
        ..color = color.withValues(alpha: 0.5),
    );
  }

  @override
  bool shouldRepaint(_HexPainter old) => old.color != color;
}

class _OrbitPainter extends CustomPainter {
  _OrbitPainter({
    required this.color,
    required this.accent,
    required this.t,
    required this.depth,
  });

  final Color color;
  final Color accent;
  final double t;
  final bool depth;

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final rect = Rect.fromCenter(
      center: c,
      width: size.width * 0.98,
      height: size.height * (depth ? 0.42 : 0.98),
    );
    canvas.save();
    canvas.translate(c.dx, c.dy);
    canvas.rotate(depth ? -0.32 : 0);
    canvas.translate(-c.dx, -c.dy);
    final ring = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2
      ..shader = SweepGradient(
        transform: GradientRotation(t * 2 * math.pi),
        colors: [
          color.withValues(alpha: 0),
          color.withValues(alpha: 0.9),
          accent.withValues(alpha: 0.6),
          color.withValues(alpha: 0),
        ],
        stops: const [0, 0.35, 0.6, 1],
      ).createShader(rect)
      ..maskFilter = const MaskFilter.blur(BlurStyle.solid, 2.5);
    canvas.drawOval(rect, ring);
    canvas.drawOval(
      rect.deflate(8),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1
        ..color = color.withValues(alpha: 0.18),
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(_OrbitPainter old) =>
      old.t != t || old.color != color || old.depth != depth;
}

/// A quota ring: [fraction] used, in a sweep of the accent, [child] inside.
class NyxRing extends StatelessWidget {
  const NyxRing({
    super.key,
    required this.fraction,
    required this.child,
    this.size = 200,
    this.colors,
  });

  final double fraction;
  final Widget child;
  final double size;
  final List<Color>? colors;

  @override
  Widget build(BuildContext context) {
    final accent = NyxScope.of(context).accent;
    return SizedBox.square(
      dimension: size,
      child: TweenAnimationBuilder<double>(
        tween: Tween(end: fraction.clamp(0, 1)),
        duration: const Duration(milliseconds: 700),
        curve: Curves.easeOutCubic,
        builder: (context, v, _) => CustomPaint(
          painter: _RingPainter(
            fraction: v,
            colors: colors ?? [accent, Color.lerp(accent, Colors.white, 0.35)!],
          ),
          child: Center(child: child),
        ),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  _RingPainter({required this.fraction, required this.colors});

  final double fraction;
  final List<Color> colors;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = (Offset.zero & size).deflate(14);
    canvas.drawArc(
      rect,
      0,
      2 * math.pi,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 14
        ..color = Colors.white.withValues(alpha: 0.08),
    );
    if (fraction <= 0) return;
    final sweep = 2 * math.pi * fraction;
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 14
      ..strokeCap = StrokeCap.round
      ..shader = SweepGradient(
        startAngle: -math.pi / 2,
        endAngle: -math.pi / 2 + 2 * math.pi,
        colors: colors,
        transform: const GradientRotation(-math.pi / 2),
      ).createShader(rect);
    canvas.drawArc(
      rect,
      -math.pi / 2,
      sweep,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 22
        ..strokeCap = StrokeCap.round
        ..color = colors.first.withValues(alpha: 0.3)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 10),
    );
    canvas.drawArc(rect, -math.pi / 2, sweep, false, paint);
  }

  @override
  bool shouldRepaint(_RingPainter old) =>
      old.fraction != fraction || old.colors != colors;
}

/// A tilted neon button: filled with the accent, or glass.
class NyxButton extends StatelessWidget {
  const NyxButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.filled = false,
    this.color,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool filled;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final neon = color ?? NyxScope.of(context).accent;
    final fg = filled ? onAccent(neon) : NyxColors.text;
    return Opacity(
      opacity: onPressed == null ? 0.5 : 1,
      child: NyxGlass(
        skew: -0.12,
        tilt: false,
        selected: filled,
        color: neon,
        radius: 16,
        onTap: onPressed,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 20, color: fg),
              const SizedBox(width: 8),
            ],
            // A long label shrinks rather than cuts off.
            Flexible(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  label,
                  maxLines: 1,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: fg,
                    fontWeight: FontWeight.w700,
                    fontSize: 15,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// A group of rows in one glass card, under its [title].
class NyxGroup extends StatelessWidget {
  const NyxGroup({super.key, required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 16),
    child: NyxGlass(
      skew: -0.03,
      tilt: false,
      padding: const EdgeInsets.fromLTRB(6, 12, 6, 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 12, bottom: 4),
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: NyxColors.text,
              ),
            ),
          ),
          ...children,
        ],
      ),
    ),
  );
}

/// A settings row: icon, title, an optional value, and a switch or chevron.
class NyxRow extends StatelessWidget {
  const NyxRow({
    super.key,
    required this.icon,
    required this.title,
    this.value,
    this.subtitle,
    this.onTap,
    this.toggle,
    this.onToggle,
  });

  final IconData icon;
  final String title;
  final String? value;
  final String? subtitle;
  final VoidCallback? onTap;
  final bool? toggle;
  final ValueChanged<bool>? onToggle;

  @override
  Widget build(BuildContext context) {
    final accent = NyxScope.of(context).accent;
    return ListTile(
      dense: true,
      visualDensity: VisualDensity.compact,
      leading: Icon(icon, color: accent),
      title: Text(
        title,
        style: const TextStyle(fontSize: 15.5, color: NyxColors.text),
      ),
      subtitle: subtitle == null
          ? null
          : Text(subtitle!, style: const TextStyle(color: NyxColors.muted)),
      onTap: onTap ?? (onToggle == null ? null : () => onToggle!(!toggle!)),
      trailing: toggle != null
          ? Switch(value: toggle!, onChanged: onToggle)
          : Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (value != null)
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 140),
                    child: Text(
                      value!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: accent,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                if (onTap != null)
                  const Icon(
                    Icons.chevron_right_rounded,
                    color: NyxColors.muted,
                  ),
              ],
            ),
    );
  }
}

/// A page of its own (pushed), on the space background, under a header.
class NyxPage extends StatelessWidget {
  const NyxPage({super.key, required this.title, required this.child});

  final String title;
  final Widget child;

  /// The page slides in from the reading side and turns toward the
  /// viewer in light perspective; the page under it drifts back. Plain
  /// fades when the system asks for less motion.
  static Route<void> route(String title, Widget Function() page) =>
      PageRouteBuilder<void>(
        transitionDuration: const Duration(milliseconds: 340),
        reverseTransitionDuration: const Duration(milliseconds: 280),
        pageBuilder: (_, _, _) => NyxPage(title: title, child: page()),
        transitionsBuilder: (context, a, back, child) {
          if (MediaQuery.maybeDisableAnimationsOf(context) ?? false) {
            return FadeTransition(opacity: a, child: child);
          }
          final rtl = Directionality.of(context) == TextDirection.rtl;
          final side = rtl ? -1.0 : 1.0;
          return AnimatedBuilder(
            animation: Listenable.merge([a, back]),
            child: child,
            builder: (context, child) {
              final t = Curves.easeOutCubic.transform(a.value);
              final b = Curves.easeOutCubic.transform(back.value);
              final m = Matrix4.identity()
                ..setEntry(3, 2, 0.0009)
                ..translateByDouble(side * 60 * (1 - t), 0, 0, 1)
                ..rotateY(side * -0.18 * (1 - t))
                ..scaleByDouble(1 - 0.04 * b, 1 - 0.04 * b, 1, 1);
              return Opacity(
                opacity: t.clamp(0, 1),
                child: Transform(
                  alignment: rtl ? Alignment.centerLeft : Alignment.centerRight,
                  transform: m,
                  child: child,
                ),
              );
            },
          );
        },
      );

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: Colors.transparent,
    body: NyxBackground(
      child: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 8, 14, 6),
              child: NyxHeader(
                title: title,
                leading: IconButton(
                  icon: const BackButtonIcon(),
                  color: NyxColors.text,
                  tooltip: MaterialLocalizations.of(context).backButtonTooltip,
                  onPressed: () => Navigator.of(context).maybePop(),
                ),
              ),
            ),
            // Upstream pages leave out their own title under this header.
            Expanded(child: OwnTopBar(child: child)),
          ],
        ),
      ),
    ),
  );
}

/// The look a test or a page without a scope uses.
const defaultLook = NyxLook();
