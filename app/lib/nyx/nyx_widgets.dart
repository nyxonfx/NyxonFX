import 'dart:math' as math;
import 'dart:ui' show ImageFilter;

import 'package:material_ui/material_ui.dart';

import '../ui/widgets.dart' show OwnTopBar;
import 'nyx_backdrops.dart';
import 'nyx_layout.dart';
import 'nyx_layout_art.dart';
import 'nyx_layout_widgets.dart';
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
    final style = scope.look.spec;
    final amoled = scope.look.amoled;
    return Stack(
      fit: StackFit.expand,
      children: [
        RepaintBoundary(
          child: AnimatedBuilder(
            animation: _drift,
            builder: (context, _) => CustomPaint(
              painter: !style.layout.isClassic
                  ? NyxLayoutSkyPainter(
                      layout: style.layout,
                      accent: style.accent,
                      partner: style.partner,
                      tertiary: style.third,
                      baseTop: style.baseTop,
                      baseBottom: style.baseBottom,
                      amoled: amoled,
                      t: _drift.value,
                    )
                  : NyxSkyPainter(
                      backdrop: style.backdrop,
                      accent: accent,
                      partner: style.partner,
                      amoled: amoled,
                      t: _drift.value,
                      baseTop: style.baseTop,
                      baseBottom: style.baseBottom,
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
    this.solid = false,
  });

  final Widget child;

  /// A solid fill of [color] (the accent): a filled button or a chosen
  /// segment, whose content uses [onAccent].
  final bool solid;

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
    final style = look.spec;
    final depth = look.is3d;
    final lean = depth ? skew : 0.0;
    final shape = BorderRadius.circular(radius * style.radiusScale);
    final opacity = look.glassOpacity;
    final glow = this.glow * style.glow;
    final amoled = look.amoled;
    if (!style.layout.isClassic) {
      final card = layoutGlass(
        look: look,
        spec: style,
        neon: neon,
        child: child,
        padding: padding,
        radius: radius * style.radiusScale,
        selected: selected,
        solid: solid,
        tinted: color != null && this.glow > 0.3,
        glow: this.glow,
        onTap: onTap,
      );
      if (onTap == null) return card;
      return NyxPressDepth(strength: 0.6, child: card);
    }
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
    // NX matte card: a charcoal fill lit from the top-left, a hairline
    // rim (the accent's when chosen or glowing), a soft drop shadow and,
    // with [bevel], a raised edge. All static decorations: no blur
    // filter unless full effects are on.
    final rim = selected
        ? neon.withValues(alpha: 0.9)
        : Color.lerp(
            style.hairline,
            neon.withValues(alpha: 0.5),
            (glow * (color != null ? 1.2 : 0.35)).clamp(0.0, 1.0),
          )!;
    final surface = DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: shape,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: solid
              ? [
                  Color.lerp(neon, Colors.white, 0.08)!,
                  Color.lerp(neon, Colors.black, 0.12)!,
                ]
              : selected
              ? [
                  Color.lerp(style.cardTop, neon, 0.22)!,
                  Color.lerp(style.cardBottom, neon, 0.1)!,
                ]
              : [
                  style.cardTop.withValues(alpha: 0.55 + 0.45 * opacity),
                  style.cardBottom.withValues(alpha: 0.55 + 0.45 * opacity),
                ],
        ),
        border: Border.all(
          color: rim,
          width: (selected ? 1.4 : 1) * style.border,
        ),
      ),
      // The top highlight of a matte card.
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: shape,
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.center,
            colors: [
              Colors.white.withValues(
                alpha: solid ? 0.12 : (amoled ? 0.02 : 0.045),
              ),
              Colors.white.withValues(alpha: 0),
            ],
          ),
        ),
        child: body,
      ),
    );
    Widget card = DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: shape,
        boxShadow: [
          BoxShadow(
            // A light theme's cards cast a soft grey shadow.
            color: style.light
                ? const Color(0x1F1A2030)
                : const Color(0x80000000),
            offset: const Offset(0, 8),
            blurRadius: 18,
            spreadRadius: -4,
          ),
          if (selected || (color != null && glow > 0.3))
            BoxShadow(
              color: neon.withValues(alpha: (selected ? 0.3 : 0.16) * glow),
              blurRadius: 18,
              spreadRadius: -4,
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
  Widget build(BuildContext context) {
    final spec = NyxScope.of(context).look.spec;
    if (!spec.layout.isClassic) return _layoutHeader(context, spec);
    return _classic(context);
  }

  /// A designed layout's top bar: no card, the mark and name in the
  /// middle (or the title at the start), as on the boards.
  Widget _layoutHeader(BuildContext context, NyxSpec spec) {
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final layout = spec.layout;
    if (title != null) {
      return SizedBox(
        height: 52,
        child: Row(
          children: [
            ?leading,
            if (leading == null) const SizedBox(width: 6),
            Expanded(
              child: Text(
                title!,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: layout == NyxLayout.amoledPulse ? 19 : 24,
                  fontWeight: switch (layout) {
                    NyxLayout.dynamicAurora => FontWeight.w800,
                    NyxLayout.earthOrbit => FontWeight.w300,
                    NyxLayout.mintShield ||
                    NyxLayout.protonCore ||
                    NyxLayout.emberOrbit ||
                    NyxLayout.daylight => FontWeight.w400,
                    _ => FontWeight.w700,
                  },
                  letterSpacing: rtl
                      ? 0
                      : layout == NyxLayout.earthOrbit
                      ? 0.6
                      : -0.3,
                  fontFamily: rtl ? null : layout.displayFont,
                  fontFamilyFallback: layoutFallback,
                  color: NyxColors.text,
                ),
              ),
            ),
            ?trailing,
          ],
        ),
      );
    }
    if (layout == NyxLayout.earthOrbit) {
      // The board's wordmark: thin, wide-spaced capitals, FX in the accent.
      return SizedBox(
        height: 52,
        child: Row(
          children: [
            SizedBox(width: 48, child: leading),
            const Spacer(),
            Text.rich(
              TextSpan(
                children: [
                  const TextSpan(text: 'NYXON'),
                  TextSpan(
                    text: 'FX',
                    style: TextStyle(color: spec.accent),
                  ),
                ],
              ),
              textDirection: TextDirection.ltr,
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w300,
                letterSpacing: 6,
                fontFamily: 'Sora',
                color: NyxColors.text.withValues(alpha: 0.82),
              ),
            ),
            const Spacer(),
            ConstrainedBox(
              constraints: const BoxConstraints(minWidth: 48),
              child: trailing ?? const SizedBox.shrink(),
            ),
          ],
        ),
      );
    }
    return SizedBox(
      height: 52,
      child: Row(
        children: [
          SizedBox(width: 48, child: leading),
          const Spacer(),
          const NyxNMark(size: 26),
          const SizedBox(width: 8),
          Text.rich(
            TextSpan(
              text: 'Nyxon',
              children: [
                TextSpan(
                  text: 'FX',
                  // Ember Orbit's wordmark: FX in its orange.
                  style: layout == NyxLayout.emberOrbit
                      ? TextStyle(color: spec.accent)
                      : null,
                ),
              ],
            ),
            textDirection: TextDirection.ltr,
            style: TextStyle(
              fontSize: 16.5,
              fontWeight: FontWeight.w700,
              fontFamily: layout.displayFont ?? 'Inter',
              color: NyxColors.text,
            ),
          ),
          if (layout == NyxLayout.amoledPulse) ...[
            const SizedBox(width: 6),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4),
                border: Border.all(color: spec.partner.withValues(alpha: 0.7)),
              ),
              child: Text(
                'HUD',
                style: TextStyle(
                  fontFamily: 'JetBrainsMono',
                  fontSize: 9,
                  color: spec.partner,
                ),
              ),
            ),
          ],
          const Spacer(),
          ConstrainedBox(
            constraints: const BoxConstraints(minWidth: 48),
            child: trailing ?? const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }

  Widget _classic(BuildContext context) => NyxGlass(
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
    this.icons = true,
  });

  final int index;
  final List<(IconData, String)> items;
  final ValueChanged<int> onChanged;

  /// Whether each segment shows its icon beside its name (off where the
  /// names need the room).
  final bool icons;

  @override
  Widget build(BuildContext context) {
    final scope = NyxScope.of(context);
    final accent = scope.accent;
    final spec = scope.look.spec;
    if (!spec.layout.isClassic) {
      return LayoutSegmented(
        spec: spec,
        index: index,
        items: items,
        onChanged: onChanged,
        icons: icons,
      );
    }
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
              solid: i == index,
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
                  if (icons) ...[
                    Icon(
                      items[i].$1,
                      size: tall ? 40 : 22,
                      color: i == index ? onAccent(accent) : accent,
                      shadows: [
                        if (i != index)
                          Shadow(
                            color: accent.withValues(alpha: 0.5),
                            blurRadius: 12,
                          ),
                      ],
                    ),
                    SizedBox(width: tall ? 0 : 8, height: tall ? 8 : 0),
                  ],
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

/// The power button of the NX themes: a charcoal disc with a bevel shine
/// in a glowing ring of the accent (bright when on, dim when off), the
/// power sign in the middle. Static: only while connecting does an arc
/// run round the ring.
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
    duration: const Duration(milliseconds: 1400),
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

  /// The arc runs only while connecting; nothing ticks otherwise.
  void _sync() {
    final still = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    final moving = !still && widget.busy;
    if (moving && !_spin.isAnimating) {
      _spin.repeat();
    } else if (!moving && _spin.isAnimating) {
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
    final style = scope.look.spec;
    final s = widget.size;
    final lit = widget.on || widget.busy;
    final ring = CustomPaint(
      size: Size.square(s),
      painter: _PowerRingPainter(
        accent: accent,
        on: widget.on,
        busy: widget.busy,
        t: _spin,
      ),
    );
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
          scale: _down ? 0.95 : 1,
          duration: const Duration(milliseconds: 120),
          child: SizedBox.square(
            dimension: s * 1.3,
            child: Stack(
              alignment: Alignment.center,
              children: [
                // The soft outer halo: a static shadow, no blur filter.
                Container(
                  width: s * 1.22,
                  height: s * 1.22,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        accent.withValues(alpha: lit ? 0.16 : 0.05),
                        accent.withValues(alpha: 0),
                      ],
                    ),
                  ),
                ),
                // The bezel the ring sits in.
                Container(
                  width: s * 1.06,
                  height: s * 1.06,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [style.cardTop, style.baseBottom],
                    ),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.06),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: accent.withValues(alpha: widget.on ? 0.45 : 0.1),
                        blurRadius: s * 0.28,
                      ),
                      const BoxShadow(
                        color: Color(0x99000000),
                        offset: Offset(0, 12),
                        blurRadius: 22,
                      ),
                    ],
                  ),
                ),
                RepaintBoundary(child: ring),
                // The inner disc with its bevel shine.
                Container(
                  width: s * 0.7,
                  height: s * 0.7,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      center: const Alignment(-0.35, -0.45),
                      radius: 1.1,
                      colors: [
                        Color.lerp(style.cardTop, Colors.white, 0.06)!,
                        style.cardBottom,
                        style.baseBottom,
                      ],
                      stops: const [0, 0.65, 1],
                    ),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.08),
                    ),
                  ),
                  child: Icon(
                    Icons.power_settings_new_rounded,
                    size: s * 0.3,
                    color: lit ? accent : accent.withValues(alpha: 0.65),
                    shadows: lit
                        ? [Shadow(color: accent, blurRadius: 14)]
                        : null,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// The ring of [NyxPowerButton]; repaints only while [t] runs (busy).
class _PowerRingPainter extends CustomPainter {
  _PowerRingPainter({
    required this.accent,
    required this.on,
    required this.busy,
    required this.t,
  }) : super(repaint: t);

  final Color accent;
  final bool on;
  final bool busy;
  final Animation<double> t;

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final w = size.width * 0.085;
    final r = size.width / 2 - w / 2 - 2;
    final rect = Rect.fromCircle(center: c, radius: r);
    // The groove.
    canvas.drawCircle(
      c,
      r,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = w
        ..color = Colors.black.withValues(alpha: 0.35),
    );
    if (busy) {
      final start = t.value * 2 * math.pi;
      canvas.drawArc(
        rect,
        start,
        math.pi * 0.9,
        false,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = w
          ..strokeCap = StrokeCap.round
          ..shader = SweepGradient(
            startAngle: start,
            endAngle: start + math.pi * 0.9,
            colors: [accent.withValues(alpha: 0), accent],
            tileMode: TileMode.clamp,
          ).createShader(rect),
      );
      return;
    }
    final bright = Color.lerp(accent, Colors.white, 0.35)!;
    // A wide faint copy under the ring: its glow, without a blur filter.
    if (on) {
      canvas.drawCircle(
        c,
        r,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = w * 2.4
          ..color = accent.withValues(alpha: 0.14),
      );
    }
    canvas.drawCircle(
      c,
      r,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = w
        ..shader = SweepGradient(
          colors: on
              ? [accent, bright, accent, bright, accent]
              : [
                  accent.withValues(alpha: 0.28),
                  accent.withValues(alpha: 0.45),
                  accent.withValues(alpha: 0.28),
                ],
        ).createShader(rect),
    );
    // The bevel: a light line on the ring's upper edge.
    canvas.drawArc(
      rect.deflate(w / 2 - 1),
      math.pi * 1.1,
      math.pi * 0.8,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2
        ..color = Colors.white.withValues(alpha: on ? 0.45 : 0.15),
    );
  }

  @override
  bool shouldRepaint(_PowerRingPainter old) =>
      old.accent != accent || old.on != on || old.busy != busy;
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
    final spec = NyxScope.of(context).look.spec;
    if (!spec.layout.isClassic) {
      return LayoutButton(
        spec: spec,
        label: label,
        onPressed: onPressed,
        filled: filled,
        // AMOLED Pulse lights its buttons in the magenta partner.
        neon:
            color ??
            (spec.layout == NyxLayout.amoledPulse ? spec.partner : neon),
        icon: icon,
      );
    }
    final fg = filled ? onAccent(neon) : NyxColors.text;
    return Opacity(
      opacity: onPressed == null ? 0.5 : 1,
      child: NyxGlass(
        skew: -0.12,
        tilt: false,
        selected: filled,
        solid: filled,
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
  Widget build(BuildContext context) {
    final spec = NyxScope.of(context).look.spec;
    if (spec.layout.isClassic) return _classic(context);
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final pulse = spec.layout == NyxLayout.amoledPulse;
    final orbit = spec.layout == NyxLayout.earthOrbit;
    final mint = spec.layout.isMint;
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 8, bottom: 8),
            child: Text(
              pulse && !rtl
                  ? '// ${title.toUpperCase()}'
                  : orbit && !rtl
                  ? title.toUpperCase()
                  : title,
              style: TextStyle(
                fontSize: pulse
                    ? 11
                    : orbit && !rtl
                    ? 11.5
                    : mint
                    ? 16
                    : 14,
                fontWeight: orbit
                    ? FontWeight.w400
                    : mint
                    ? FontWeight.w500
                    : FontWeight.w700,
                letterSpacing: pulse && !rtl
                    ? 1.2
                    : orbit && !rtl
                    ? 2.4
                    : 0,
                fontFamily: rtl
                    ? null
                    : (pulse ? 'JetBrainsMono' : spec.layout.displayFont),
                fontFamilyFallback: layoutFallback,
                color: pulse
                    ? spec.partner
                    : mint
                    ? NyxColors.text
                    : NyxColors.muted,
              ),
            ),
          ),
          NyxGlass(
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: children,
            ),
          ),
        ],
      ),
    );
  }

  Widget _classic(BuildContext context) => Padding(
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
              style: TextStyle(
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
    final spec = NyxScope.of(context).look.spec;
    return ListTile(
      dense: true,
      visualDensity: VisualDensity.compact,
      leading: spec.layout.isClassic
          ? Icon(icon, color: accent)
          : layoutRowIcon(spec, icon, accent),
      title: Text(
        title,
        style: TextStyle(fontSize: 15.5, color: NyxColors.text),
      ),
      subtitle: subtitle == null
          ? null
          : Text(subtitle!, style: TextStyle(color: NyxColors.muted)),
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
                  Icon(Icons.chevron_right_rounded, color: NyxColors.muted),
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
