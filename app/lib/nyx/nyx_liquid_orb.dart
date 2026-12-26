import 'dart:async';
import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

/// "Liquid Metal Orb", the connect button of the Public-configs home: a
/// thick glass sphere holding mercury-like liquid metal, with the NX
/// monogram floating in it.
///
/// Off: still silver liquid in dark glass. Connecting: the liquid ripples
/// and swirls into a vortex, teal light seeps in from the edges and a thin
/// teal orbit ring circles it (a loop). Connected: the liquid turns into
/// glowing teal plasma with gentle waves (for a few seconds, then it holds
/// still to save battery), NX bright white, a soft halo and the NYXONFX
/// wordmark on the orb's lower part.
///
/// Tap connects or disconnects; a press tilts it toward the finger. It
/// follows TickerMode (stopped off screen) and the system's reduced motion.
class NyxLiquidOrb extends StatefulWidget {
  const NyxLiquidOrb({
    super.key,
    required this.on,
    required this.busy,
    required this.onTap,
    this.size = 140,
    this.semanticLabel,
  });

  final bool on;
  final bool busy;
  final VoidCallback? onTap;
  final double size;
  final String? semanticLabel;

  @override
  State<NyxLiquidOrb> createState() => _NyxLiquidOrbState();
}

const _teal = Color(0xFF19F0E0);

class _NyxLiquidOrbState extends State<NyxLiquidOrb>
    with TickerProviderStateMixin {
  /// The liquid's phase: loops while connecting, and for a while after
  /// connecting.
  late final AnimationController _loop = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 3200),
  );

  /// 0 still, 1 the vortex (connecting).
  late final AnimationController _swirl = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 600),
  );

  /// 0 silver, 1 teal plasma (connected).
  late final AnimationController _plasma = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 800),
  );

  late final AnimationController _press = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 120),
    reverseDuration: const Duration(milliseconds: 320),
  );

  Timer? _calm;
  Offset _tiltAt = Offset.zero;
  bool _still = false;
  bool _synced = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _sync(first: !_synced);
  }

  @override
  void didUpdateWidget(NyxLiquidOrb old) {
    super.didUpdateWidget(old);
    if (old.on != widget.on || old.busy != widget.busy) _sync();
  }

  void _sync({bool first = false}) {
    _synced = true;
    _still = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    final connecting = widget.busy;
    final connected = widget.on && !widget.busy;
    _calm?.cancel();
    if (_still || first) {
      _swirl.value = connecting ? 1 : 0;
      _plasma.value = connected ? 1 : 0;
    } else {
      connecting ? _swirl.forward() : _swirl.reverse();
      connected ? _plasma.forward() : _plasma.reverse();
    }
    if (_still) {
      _loop.stop();
      return;
    }
    if (connecting) {
      if (!_loop.isAnimating) _loop.repeat();
    } else if (connected && !first) {
      // Gentle waves for a moment, then still: nothing ticks while idle.
      if (!_loop.isAnimating) _loop.repeat();
      _calm = Timer(const Duration(seconds: 8), () {
        if (mounted && !widget.busy) _loop.stop();
      });
    } else {
      _loop.stop();
    }
  }

  @override
  void dispose() {
    _calm?.cancel();
    _loop.dispose();
    _swirl.dispose();
    _plasma.dispose();
    _press.dispose();
    super.dispose();
  }

  void _down(PointerDownEvent e, Size box) {
    if (_still) return;
    final c = box.center(Offset.zero);
    _tiltAt = Offset(
      ((e.localPosition.dx - c.dx) / (box.width / 2)).clamp(-1, 1),
      ((e.localPosition.dy - c.dy) / (box.height / 2)).clamp(-1, 1),
    );
    _press.forward();
  }

  void _up(PointerEvent _) => _press.reverse();

  @override
  Widget build(BuildContext context) {
    final s = widget.size;
    final box = Size(s * 1.75, s * 1.3);
    return Semantics(
      button: true,
      toggled: widget.on,
      label: widget.semanticLabel,
      child: Listener(
        onPointerDown: (e) => _down(e, box),
        onPointerUp: _up,
        onPointerCancel: _up,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: widget.onTap,
          child: AnimatedBuilder(
            animation: Listenable.merge([_loop, _swirl, _plasma, _press]),
            builder: (context, _) {
              final p = Curves.easeOut.transform(_press.value);
              return Transform(
                alignment: Alignment.center,
                transform: Matrix4.identity()
                  ..setEntry(3, 2, 0.0016)
                  ..rotateX(-0.18 * p * _tiltAt.dy)
                  ..rotateY(0.22 * p * _tiltAt.dx)
                  ..scaleByDouble(1 - 0.035 * p, 1 - 0.035 * p, 1, 1),
                child: RepaintBoundary(
                  child: CustomPaint(
                    size: box,
                    painter: _OrbPainter(
                      size: s,
                      t: _loop.value,
                      swirl: Curves.easeInOut.transform(_swirl.value),
                      plasma: Curves.easeOutCubic.transform(_plasma.value),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

/// The NX monogram, polygons in a unit square (x right, y down).
const _nx = <List<Offset>>[
  [
    Offset(0.10, 0.18),
    Offset(0.24, 0.18),
    Offset(0.24, 0.82),
    Offset(0.10, 0.82),
  ],
  [
    Offset(0.10, 0.18),
    Offset(0.24, 0.18),
    Offset(0.52, 0.82),
    Offset(0.38, 0.82),
  ],
  [
    Offset(0.38, 0.18),
    Offset(0.52, 0.18),
    Offset(0.52, 0.82),
    Offset(0.38, 0.82),
  ],
  [
    Offset(0.52, 0.18),
    Offset(0.66, 0.18),
    Offset(0.92, 0.82),
    Offset(0.78, 0.82),
  ],
  [
    Offset(0.78, 0.18),
    Offset(0.92, 0.18),
    Offset(0.66, 0.82),
    Offset(0.52, 0.82),
  ],
];

class _OrbPainter extends CustomPainter {
  _OrbPainter({
    required this.size,
    required this.t,
    required this.swirl,
    required this.plasma,
  });

  final double size;
  final double t;
  final double swirl;
  final double plasma;

  @override
  void paint(Canvas canvas, Size box) {
    final c = Offset(box.width / 2, box.height / 2);
    final r = size / 2;
    final orb = Rect.fromCircle(center: c, radius: r);
    final phase = 2 * math.pi * t;

    // The soft halo (connected) and the teal of connecting.
    final glow = math.max(plasma, swirl * 0.6);
    if (glow > 0.01) {
      canvas.drawCircle(
        c,
        r * 1.12,
        Paint()
          ..color = _teal.withValues(alpha: 0.38 * glow)
          ..maskFilter = MaskFilter.blur(BlurStyle.normal, r * 0.28),
      );
    }
    // The shadow under it.
    canvas.drawOval(
      Rect.fromCenter(
        center: c + Offset(0, r * 1.02),
        width: r * 1.5,
        height: r * 0.22,
      ),
      Paint()
        ..color = Color.lerp(
          const Color(0xAA000000),
          _teal,
          plasma * 0.5,
        )!.withValues(alpha: 0.55)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8),
    );

    if (swirl > 0.01) _ring(canvas, c, r, phase, back: true);

    // The glass: dark, thick.
    canvas.drawCircle(
      c,
      r,
      Paint()
        ..shader = RadialGradient(
          center: const Alignment(-0.3, -0.35),
          radius: 1.05,
          colors: [
            Color.lerp(
              const Color(0xFF2A3038),
              const Color(0xFF0E4A50),
              plasma,
            )!,
            const Color(0xFF0A0D12),
            const Color(0xFF020304),
          ],
          stops: const [0, 0.7, 1],
        ).createShader(orb),
    );

    canvas.save();
    canvas.clipPath(Path()..addOval(orb.deflate(r * 0.06)));
    _liquid(canvas, c, r, phase);
    if (swirl > 0.01) _vortex(canvas, c, r, phase);
    _seep(canvas, c, r);
    canvas.restore();

    _monogram(canvas, c, r, phase);
    if (plasma > 0.01) _wordmark(canvas, c, r);

    // Glass: rim and highlights.
    canvas.drawCircle(
      c,
      r,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = r * 0.05
        ..shader = SweepGradient(
          colors: [
            Colors.white.withValues(alpha: 0.5),
            Colors.white.withValues(alpha: 0.05),
            Color.lerp(Colors.white, _teal, glow)!.withValues(alpha: 0.4),
            Colors.white.withValues(alpha: 0.05),
            Colors.white.withValues(alpha: 0.5),
          ],
        ).createShader(orb),
    );
    canvas.drawOval(
      Rect.fromCenter(
        center: c + Offset(-r * 0.32, -r * 0.5),
        width: r * 0.9,
        height: r * 0.38,
      ),
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.white.withValues(alpha: 0.3),
            Colors.white.withValues(alpha: 0),
          ],
        ).createShader(orb)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 2),
    );
    canvas.drawCircle(
      c + Offset(r * 0.5, r * 0.42),
      r * 0.07,
      Paint()
        ..color = Colors.white.withValues(alpha: 0.25)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3),
    );

    if (swirl > 0.01) _ring(canvas, c, r, phase, back: false);
  }

  /// The liquid: silver mercury, teal plasma when connected.
  void _liquid(Canvas canvas, Offset c, double r, double phase) {
    final moving = swirl + plasma * 0.5;
    final level = c.dy + r * (0.12 - 0.08 * plasma);
    final path = Path()..moveTo(c.dx - r, c.dy + r);
    for (var i = 0; i <= 40; i++) {
      final x = c.dx - r + 2 * r * i / 40;
      final u = i / 40;
      final y =
          level +
          r * 0.06 * math.sin(u * math.pi * 2 + phase) * moving +
          r * 0.03 * math.sin(u * math.pi * 5 - phase * 2) * moving +
          r * 0.05 * math.sin(u * math.pi); // the meniscus
      path.lineTo(x, y);
    }
    path
      ..lineTo(c.dx + r, c.dy + r)
      ..close();
    final silver = [
      const Color(0xFFF2F4F7),
      const Color(0xFF8A939E),
      const Color(0xFFDCE1E6),
      const Color(0xFF4B525B),
      const Color(0xFFB9C0C8),
    ];
    final teal = [
      const Color(0xFFB8FFF8),
      const Color(0xFF14C8BC),
      const Color(0xFF7DF5EA),
      const Color(0xFF07605C),
      const Color(0xFF3EE6D8),
    ];
    final colors = [
      for (var i = 0; i < 5; i++) Color.lerp(silver[i], teal[i], plasma)!,
    ];
    final bounds = Rect.fromLTRB(c.dx - r, level - r * 0.1, c.dx + r, c.dy + r);
    canvas.drawPath(
      path,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: colors,
          stops: const [0, 0.3, 0.5, 0.75, 1],
          transform: GradientRotation(0.3 * math.sin(phase) * moving),
        ).createShader(bounds),
    );
    if (plasma > 0.01) {
      canvas.drawPath(
        path,
        Paint()
          ..color = _teal.withValues(alpha: 0.35 * plasma)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 10),
      );
    }
    // The surface's bright line.
    final surface = Path();
    for (var i = 0; i <= 40; i++) {
      final x = c.dx - r + 2 * r * i / 40;
      final u = i / 40;
      final y =
          level +
          r * 0.06 * math.sin(u * math.pi * 2 + phase) * moving +
          r * 0.03 * math.sin(u * math.pi * 5 - phase * 2) * moving +
          r * 0.05 * math.sin(u * math.pi);
      i == 0 ? surface.moveTo(x, y) : surface.lineTo(x, y);
    }
    canvas.drawPath(
      surface,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6
        ..color = Colors.white.withValues(alpha: 0.75),
    );
  }

  /// The vortex: silver streaks spiralling in.
  void _vortex(Canvas canvas, Offset c, double r, double phase) {
    for (var k = 0; k < 7; k++) {
      final path = Path();
      final start = phase * 1.4 + k * 2 * math.pi / 7;
      for (var i = 0; i <= 30; i++) {
        final f = i / 30;
        final a = start + f * 3.2;
        final rad = r * (0.95 - 0.8 * f);
        final p = c + Offset(math.cos(a) * rad, math.sin(a) * rad * 0.92);
        i == 0 ? path.moveTo(p.dx, p.dy) : path.lineTo(p.dx, p.dy);
      }
      canvas.drawPath(
        path,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeCap = StrokeCap.round
          ..strokeWidth = r * (0.05 + 0.03 * (k % 3))
          ..color = Color.lerp(
            const Color(0xFFE6EAEE),
            const Color(0xFF6E7781),
            (k % 3) / 2,
          )!.withValues(alpha: 0.55 * swirl),
      );
    }
  }

  /// Teal seeping in from the edges while connecting.
  void _seep(Canvas canvas, Offset c, double r) {
    final a = swirl * (0.7 + 0.3 * math.sin(2 * math.pi * t * 2));
    if (a <= 0.01) return;
    canvas.drawCircle(
      c,
      r,
      Paint()
        ..shader = RadialGradient(
          colors: [
            _teal.withValues(alpha: 0),
            _teal.withValues(alpha: 0),
            _teal.withValues(alpha: 0.65 * a),
          ],
          stops: const [0, 0.7, 1],
        ).createShader(Rect.fromCircle(center: c, radius: r)),
    );
  }

  /// The thin teal orbit ring, tilted; its back half behind the orb.
  void _ring(
    Canvas canvas,
    Offset c,
    double r,
    double phase, {
    required bool back,
  }) {
    final ring = Rect.fromCenter(center: c, width: r * 3.1, height: r * 0.9);
    canvas.save();
    canvas.translate(c.dx, c.dy);
    canvas.rotate(-0.22);
    canvas.translate(-c.dx, -c.dy);
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..color = _teal.withValues(alpha: 0.85 * swirl);
    final glow = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5
      ..color = _teal.withValues(alpha: 0.35 * swirl)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4);
    // Back: the upper arc (pi to 2pi); front: the lower one.
    final start = back ? math.pi : 0.0;
    canvas.drawArc(ring, start, math.pi, false, glow);
    canvas.drawArc(ring, start, math.pi, false, paint);
    if (!back) {
      final a = phase;
      final dot = Offset(
        c.dx + math.cos(a) * ring.width / 2,
        c.dy + math.sin(a) * ring.height / 2,
      );
      if (math.sin(a) > 0) {
        canvas.drawCircle(
          dot,
          3,
          Paint()
            ..color = Colors.white.withValues(alpha: swirl)
            ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 2),
        );
      }
    }
    canvas.restore();
  }

  /// NX floating in the liquid.
  void _monogram(Canvas canvas, Offset c, double r, double phase) {
    final w = r * 1.05, h = r * 0.72;
    final bob = r * 0.025 * math.sin(phase) * (swirl + plasma * 0.6);
    final origin = c + Offset(-w / 2, -h / 2 - r * 0.08 + bob);
    final path = Path();
    for (final poly in _nx) {
      path.addPolygon([
        for (final p in poly) origin + Offset(p.dx * w, p.dy * h),
      ], true);
    }
    final white = Color.lerp(
      const Color(0xFF59616B),
      Colors.white,
      math.max(plasma, swirl * 0.5),
    )!;
    if (plasma > 0.01) {
      canvas.drawPath(
        path,
        Paint()
          ..color = Colors.white.withValues(alpha: 0.7 * plasma)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8),
      );
    }
    canvas.drawPath(
      path,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color.lerp(white, Colors.white, 0.4)!,
            white,
            Color.lerp(white, Colors.black, 0.35 * (1 - plasma))!,
          ],
        ).createShader(path.getBounds()),
    );
    canvas.drawPath(
      path,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.8
        ..color = Colors.black.withValues(alpha: 0.35 * (1 - plasma)),
    );
  }

  void _wordmark(Canvas canvas, Offset c, double r) {
    final tp = TextPainter(
      text: TextSpan(
        text: 'NYXONFX',
        style: TextStyle(
          fontFamily: 'Orbitron',
          fontSize: r * 0.2,
          fontWeight: FontWeight.w800,
          letterSpacing: r * 0.02,
          color: Colors.white.withValues(alpha: plasma),
          shadows: [
            Shadow(color: _teal.withValues(alpha: plasma), blurRadius: 10),
          ],
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    tp.paint(canvas, c + Offset(-tp.width / 2, r * 0.52));
  }

  @override
  bool shouldRepaint(_OrbPainter old) =>
      old.t != t ||
      old.swirl != swirl ||
      old.plasma != plasma ||
      old.size != size;
}
