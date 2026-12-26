import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

/// "Warp Portal", the connect button of the Firefox and WireGuard homes: a
/// thick tilted titanium ring with engraved tick marks and a small NX
/// monogram on its rim, closed by an iris of nine brushed-metal blades.
///
/// Off: the iris is shut, the metal matte, the outer edge faintly lit in
/// the mode's color. Connecting: the blades turn and open halfway over a
/// swirling vortex in the mode's colors, with sparks running round the
/// rim (a loop). Connected: the iris is fully open on a steady glowing
/// wormhole with star streaks, NYXONFX glows along the rim, soft bloom.
///
/// Tap connects or disconnects; a press tilts the portal toward the
/// finger. Animations run only while connecting or changing state
/// (nothing ticks when it is idle), follow TickerMode (stopped off screen)
/// and give way to still frames when the system asks for less motion.
class NyxWarpPortal extends StatefulWidget {
  const NyxWarpPortal({
    super.key,
    required this.on,
    required this.busy,
    required this.onTap,
    required this.accent,
    this.glow,
    this.size = 200,
    this.semanticLabel,
  });

  final bool on;
  final bool busy;
  final VoidCallback? onTap;

  /// The mode's color: the vortex, the wormhole and the lit rim.
  final Color accent;

  /// The second color of the vortex and the bloom; [accent] when null
  /// (Firefox: violet with orange).
  final Color? glow;

  /// The ring's outer diameter.
  final double size;
  final String? semanticLabel;

  @override
  State<NyxWarpPortal> createState() => _NyxWarpPortalState();
}

class _NyxWarpPortalState extends State<NyxWarpPortal>
    with TickerProviderStateMixin {
  /// The connecting loop's phase (repeats only while connecting).
  late final AnimationController _loop = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2400),
  );

  /// How far the iris is open: 0 shut, 0.5 connecting, 1 connected.
  late final AnimationController _open = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  );

  late final AnimationController _press = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 120),
    reverseDuration: const Duration(milliseconds: 320),
  );

  Offset _tiltAt = Offset.zero;
  bool _still = false;
  bool _synced = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _sync(first: !_synced);
  }

  @override
  void didUpdateWidget(NyxWarpPortal old) {
    super.didUpdateWidget(old);
    _sync();
  }

  void _sync({bool first = false}) {
    _synced = true;
    _still = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    final connecting = widget.busy;
    final target = connecting ? 0.5 : (widget.on ? 1.0 : 0.0);
    if (_still || first) {
      _open.value = target;
    } else if (_open.value != target) {
      _open.animateTo(target, curve: Curves.easeInOutCubic);
    }
    if (connecting && !_still) {
      if (!_loop.isAnimating) _loop.repeat();
    } else if (_loop.isAnimating) {
      _loop.stop();
    }
  }

  @override
  void dispose() {
    _loop.dispose();
    _open.dispose();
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
    final box = Size(s * 1.22, s * 1.14);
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
            animation: Listenable.merge([_loop, _open, _press]),
            builder: (context, _) {
              final p = Curves.easeOut.transform(_press.value);
              return Transform(
                alignment: Alignment.center,
                transform: Matrix4.identity()
                  ..setEntry(3, 2, 0.0014)
                  ..rotateX(-0.22 * p * _tiltAt.dy)
                  ..rotateY(0.26 * p * _tiltAt.dx)
                  ..scaleByDouble(1 - 0.035 * p, 1 - 0.035 * p, 1, 1),
                child: RepaintBoundary(
                  child: CustomPaint(
                    size: box,
                    painter: _PortalPainter(
                      size: s,
                      t: _loop.value,
                      open: _open.value,
                      connecting: widget.busy,
                      accent: widget.accent,
                      glow: widget.glow ?? widget.accent,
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

const _tau = math.pi * 2;

class _PortalPainter extends CustomPainter {
  _PortalPainter({
    required this.size,
    required this.t,
    required this.open,
    required this.connecting,
    required this.accent,
    required this.glow,
  });

  final double size;

  /// The connecting loop's phase, 0 to 1.
  final double t;

  /// 0 shut, 0.5 half open, 1 fully open.
  final double open;
  final bool connecting;
  final Color accent;
  final Color glow;

  /// How lit the connected state is (from half open to fully open).
  double get _lit => ((open - 0.5) * 2).clamp(0.0, 1.0);

  /// How much of the connecting state shows.
  double get _spin => connecting ? (open * 2).clamp(0.0, 1.0) : 0;

  /// The view of the ring: tilted back and turned a little to the right,
  /// so its thickness shows on the left and below.
  Matrix4 _view(Offset c, double z) => Matrix4.identity()
    ..translateByDouble(c.dx, c.dy, 0, 1)
    ..setEntry(3, 2, 0.0011)
    ..rotateX(0.30)
    ..rotateY(-0.26)
    ..translateByDouble(0, 0, z, 1);

  @override
  void paint(Canvas canvas, Size box) {
    final c = Offset(box.width / 2, box.height / 2 - size * 0.01);
    final outer = size / 2;
    final inner = outer * 0.70;
    final depth = size * 0.16;
    final lit = _lit;

    // Bloom behind the ring when connected.
    if (lit > 0) {
      canvas.save();
      canvas.transform(_view(c, 0).storage);
      canvas.drawCircle(
        Offset.zero,
        outer * 1.02,
        Paint()
          ..color = glow.withValues(alpha: 0.38 * lit)
          ..maskFilter = MaskFilter.blur(BlurStyle.normal, size * 0.10),
      );
      canvas.restore();
    }

    // The ring's side: the annulus stacked from the back to the front.
    const layers = 14;
    for (var k = layers; k >= 1; k--) {
      final z = depth * k / layers;
      canvas.save();
      canvas.transform(_view(c, z).storage);
      final shade = 0.55 + 0.45 * (1 - k / layers);
      canvas.drawCircle(
        Offset.zero,
        outer,
        Paint()
          ..shader = SweepGradient(
            colors: [
              _mix(const Color(0xFF2B3039), shade),
              _mix(const Color(0xFF7C8592), shade),
              _mix(const Color(0xFF23272E), shade),
              _mix(const Color(0xFF616A77), shade),
              _mix(const Color(0xFF2B3039), shade),
            ],
          ).createShader(Rect.fromCircle(center: Offset.zero, radius: outer)),
      );
      if (k == layers) {
        // A soft shadow under the whole body.
        canvas.drawCircle(
          const Offset(0, 6),
          outer,
          Paint()
            ..color = Colors.black.withValues(alpha: 0.45)
            ..maskFilter = MaskFilter.blur(BlurStyle.normal, size * 0.05),
        );
      }
      canvas.restore();
    }

    // The front face.
    canvas.save();
    canvas.transform(_view(c, 0).storage);
    _paintInterior(canvas, inner);
    _paintIris(canvas, inner);
    _paintRim(canvas, outer, inner);
    canvas.restore();
  }

  // ------------------------------------------------------------ interior

  void _paintInterior(Canvas canvas, double r) {
    final disk = Rect.fromCircle(center: Offset.zero, radius: r);
    canvas.save();
    canvas.clipPath(Path()..addOval(disk));
    canvas.drawRect(disk, Paint()..color = const Color(0xFF05070C));
    final lit = _lit;
    final spin = _spin;
    if (spin > 0) _paintVortex(canvas, r, spin * (1 - lit));
    if (lit > 0) _paintWormhole(canvas, r, lit);
    canvas.restore();
  }

  void _paintVortex(Canvas canvas, double r, double a) {
    final turn = t * _tau;
    canvas.drawCircle(
      Offset.zero,
      r,
      Paint()
        ..shader = RadialGradient(
          colors: [
            Colors.white.withValues(alpha: 0.9 * a),
            accent.withValues(alpha: 0.8 * a),
            glow.withValues(alpha: 0.35 * a),
            Colors.transparent,
          ],
          stops: const [0, 0.22, 0.6, 1],
        ).createShader(Rect.fromCircle(center: Offset.zero, radius: r)),
    );
    // Spiral arms.
    for (var arm = 0; arm < 5; arm++) {
      final path = Path();
      for (var i = 0; i <= 40; i++) {
        final f = i / 40;
        final ang = turn * 1.4 + arm * _tau / 5 + f * 3.4;
        final rad = r * (0.08 + 0.92 * f);
        final p = Offset(math.cos(ang) * rad, math.sin(ang) * rad);
        i == 0 ? path.moveTo(p.dx, p.dy) : path.lineTo(p.dx, p.dy);
      }
      canvas.drawPath(
        path,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = r * 0.11
          ..strokeCap = StrokeCap.round
          ..color = (arm.isEven ? accent : glow).withValues(alpha: 0.38 * a)
          ..maskFilter = MaskFilter.blur(BlurStyle.normal, r * 0.05),
      );
      canvas.drawPath(
        path,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = r * 0.018
          ..color = Colors.white.withValues(alpha: 0.35 * a),
      );
    }
    // Particles drawn in.
    final rnd = math.Random(7);
    for (var i = 0; i < 36; i++) {
      final base = rnd.nextDouble();
      final f = (base - t * 1.5) % 1.0;
      final ang = rnd.nextDouble() * _tau + turn * 1.4 + f * 3.0;
      final rad = r * (0.1 + 0.9 * f);
      canvas.drawCircle(
        Offset(math.cos(ang) * rad, math.sin(ang) * rad),
        r * 0.012 + r * 0.012 * f,
        Paint()..color = Colors.white.withValues(alpha: 0.8 * a * f),
      );
    }
  }

  void _paintWormhole(Canvas canvas, double r, double a) {
    // Depth: concentric rings shrinking toward a bright core.
    canvas.drawCircle(
      Offset.zero,
      r,
      Paint()
        ..shader = RadialGradient(
          colors: [
            Colors.white.withValues(alpha: a),
            Color.lerp(accent, Colors.white, 0.45)!.withValues(alpha: a),
            accent.withValues(alpha: 0.85 * a),
            glow.withValues(alpha: 0.45 * a),
            const Color(0xFF05070C).withValues(alpha: a),
          ],
          stops: const [0, 0.1, 0.32, 0.72, 1],
        ).createShader(Rect.fromCircle(center: Offset.zero, radius: r)),
    );
    for (var i = 1; i <= 7; i++) {
      final f = math.pow(i / 7, 1.6).toDouble();
      canvas.drawCircle(
        Offset(r * 0.03 * f, -r * 0.02 * f),
        r * f * 0.96,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1 + f * 1.6
          ..color = Color.lerp(
            Colors.white,
            accent,
            f,
          )!.withValues(alpha: (0.15 + 0.3 * (1 - f)) * a),
      );
    }
    // Star streaks, from near the core outward.
    final rnd = math.Random(11);
    for (var i = 0; i < 64; i++) {
      final ang = rnd.nextDouble() * _tau;
      final r0 = r * (0.08 + rnd.nextDouble() * 0.5);
      final len = r * (0.06 + rnd.nextDouble() * 0.28);
      final d = Offset(math.cos(ang), math.sin(ang));
      final p0 = d * r0;
      final p1 = d * math.min(r * 0.98, r0 + len);
      canvas.drawLine(
        p0,
        p1,
        Paint()
          ..strokeWidth = 0.6 + rnd.nextDouble() * 1.1
          ..strokeCap = StrokeCap.round
          ..shader = LinearGradient(
            colors: [
              Colors.white.withValues(alpha: 0),
              Colors.white.withValues(alpha: 0.85 * a),
            ],
          ).createShader(Rect.fromPoints(p0, p1)),
      );
    }
  }

  // ---------------------------------------------------------------- iris

  void _paintIris(Canvas canvas, double r) {
    // The aperture: shut (a pinpoint), half open, fully retracted.
    final ap = r * (0.02 + 0.98 * open);
    if (ap >= r * 0.985) return;
    const n = 9;
    final rot = open * 1.3 + (connecting ? t * _tau / n : 0);
    const twist = 1.25;
    final disk = Path()
      ..addOval(Rect.fromCircle(center: Offset.zero, radius: r));
    canvas.save();
    canvas.clipPath(disk);
    Offset at(double ang, double rad) =>
        Offset(math.cos(ang) * rad, math.sin(ang) * rad);
    for (var i = 0; i < n; i++) {
      final a0 = rot + i * _tau / n;
      final a1 = a0 + _tau / n;
      final v0 = at(a0, ap);
      final v1 = at(a1, ap);
      final o0 = a0 + twist;
      final o1 = a1 + twist;
      final blade = Path()
        ..moveTo(v0.dx, v0.dy)
        ..lineTo(v1.dx, v1.dy)
        ..quadraticBezierTo(
          at(a1 + twist * 0.45, (ap + r) * 0.62).dx,
          at(a1 + twist * 0.45, (ap + r) * 0.62).dy,
          at(o1, r * 1.04).dx,
          at(o1, r * 1.04).dy,
        )
        ..arcTo(
          Rect.fromCircle(center: Offset.zero, radius: r * 1.04),
          o1,
          -(o1 - o0),
          false,
        )
        ..quadraticBezierTo(
          at(a0 + twist * 0.45, (ap + r) * 0.62).dx,
          at(a0 + twist * 0.45, (ap + r) * 0.62).dy,
          v0.dx,
          v0.dy,
        )
        ..close();
      final light = 0.5 + 0.5 * math.cos(a0 + twist * 0.5 - 2.3);
      final dir = at(a0 + twist * 0.5, r);
      canvas.drawPath(
        blade,
        Paint()
          ..shader = LinearGradient(
            begin: Alignment(-dir.dx / r, -dir.dy / r),
            end: Alignment(dir.dx / r, dir.dy / r),
            colors: [
              _mix(const Color(0xFF3A414C), 0.7 + 0.3 * light),
              _mix(const Color(0xFFB4BDC9), 0.55 + 0.45 * light),
              _mix(const Color(0xFF5C6572), 0.7 + 0.3 * light),
            ],
          ).createShader(Rect.fromCircle(center: Offset.zero, radius: r)),
      );
      // The blade's leading edge: a dark seam and a highlight.
      canvas.drawPath(
        blade,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.4
          ..color = const Color(0xFF15181D).withValues(alpha: 0.85),
      );
      final edge = Path()
        ..moveTo(v1.dx, v1.dy)
        ..quadraticBezierTo(
          at(a1 + twist * 0.45, (ap + r) * 0.62).dx,
          at(a1 + twist * 0.45, (ap + r) * 0.62).dy,
          at(o1, r * 1.04).dx,
          at(o1, r * 1.04).dy,
        );
      canvas.save();
      canvas.translate(0.9, 0.9);
      canvas.drawPath(
        edge,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 0.8
          ..color = Colors.white.withValues(alpha: 0.35),
      );
      canvas.restore();
    }
    // Brushing: fine concentric grain over the blades.
    final blades = Path.combine(
      PathOperation.difference,
      disk,
      Path()..addOval(Rect.fromCircle(center: Offset.zero, radius: ap)),
    );
    canvas.clipPath(blades);
    for (var k = 0; k < 34; k++) {
      final rad = ap + (r - ap) * (k + 0.5) / 34;
      canvas.drawCircle(
        Offset.zero,
        rad,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 0.6
          ..color = (k.isEven ? Colors.white : Colors.black).withValues(
            alpha: 0.05,
          ),
      );
    }
    // The aperture's rim catches the vortex light while connecting.
    if (_spin > 0) {
      canvas.drawCircle(
        Offset.zero,
        ap * 1.02,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2
          ..color = accent.withValues(alpha: 0.55 * _spin)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3),
      );
    }
    canvas.restore();
  }

  // ----------------------------------------------------------------- rim

  void _paintRim(Canvas canvas, double outer, double inner) {
    final lit = _lit;
    final ring = Path.combine(
      PathOperation.difference,
      Path()..addOval(Rect.fromCircle(center: Offset.zero, radius: outer)),
      Path()..addOval(Rect.fromCircle(center: Offset.zero, radius: inner)),
    );
    final bounds = Rect.fromCircle(center: Offset.zero, radius: outer);
    // Titanium: a sweep of light and dark, with radial shading.
    canvas.drawPath(
      ring,
      Paint()
        ..shader = const SweepGradient(
          colors: [
            Color(0xFF59616D),
            Color(0xFFC2CAD5),
            Color(0xFF4A515C),
            Color(0xFF9AA3B0),
            Color(0xFF3B414A),
            Color(0xFFB7BFCA),
            Color(0xFF59616D),
          ],
        ).createShader(bounds),
    );
    canvas.drawPath(
      ring,
      Paint()
        ..shader = RadialGradient(
          colors: [
            Colors.black.withValues(alpha: 0.45),
            Colors.transparent,
            Colors.white.withValues(alpha: 0.10),
            Colors.black.withValues(alpha: 0.35),
          ],
          stops: const [0.68, 0.78, 0.9, 1],
        ).createShader(bounds),
    );
    // Brushed grain.
    canvas.save();
    canvas.clipPath(ring);
    for (var k = 0; k < 22; k++) {
      canvas.drawCircle(
        Offset.zero,
        inner + (outer - inner) * (k + 0.5) / 22,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 0.7
          ..color = (k % 3 == 0 ? Colors.white : Colors.black).withValues(
            alpha: 0.06,
          ),
      );
    }
    canvas.restore();
    // Off: matte, the shine dulled.
    final matte = 1 - math.max(lit, _spin);
    if (matte > 0) {
      canvas.drawPath(
        ring,
        Paint()
          ..color = const Color(0xFF1A1E26).withValues(alpha: 0.22 * matte),
      );
    }
    // Bevels: the inner lip and the outer edge.
    canvas.drawCircle(
      Offset.zero,
      inner,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3
        ..color = const Color(0xFF14171C),
    );
    canvas.drawCircle(
      Offset.zero,
      inner + 2.2,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1
        ..color = Colors.white.withValues(alpha: 0.28),
    );
    canvas.drawCircle(
      Offset.zero,
      outer - 0.8,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.4
        ..color = Colors.white.withValues(alpha: 0.32),
    );
    // Engraved tick marks near the inner lip.
    const ticks = 72;
    for (var i = 0; i < ticks; i++) {
      final ang = i * _tau / ticks;
      final long = i % 6 == 0;
      final r0 = inner + (outer - inner) * 0.08;
      final r1 = r0 + (outer - inner) * (long ? 0.2 : 0.11);
      final d = Offset(math.cos(ang), math.sin(ang));
      canvas.drawLine(
        d * r0,
        d * r1,
        Paint()
          ..strokeWidth = long ? 1.4 : 0.9
          ..color = const Color(0xFF1A1D22).withValues(alpha: 0.85),
      );
      canvas.drawLine(
        d * r0 + const Offset(0.6, 0.6),
        d * r1 + const Offset(0.6, 0.6),
        Paint()
          ..strokeWidth = 0.6
          ..color = Colors.white.withValues(alpha: 0.22),
      );
    }
    final band = inner + (outer - inner) * 0.62;
    // NYXONFX along the top of the rim: engraved, glowing when connected.
    _arcText(
      canvas,
      'NYXONFX',
      band,
      -math.pi / 2,
      (outer - inner) * 0.32,
      lit,
    );
    // The small NX monogram at the bottom of the rim.
    _monogram(canvas, Offset(0, band), (outer - inner) * 0.30, lit);
    // The outer edge: faint in the mode's color when off, lit when on.
    canvas.drawCircle(
      Offset.zero,
      outer + 0.6,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6 + 1.6 * lit
        ..color = accent.withValues(alpha: 0.28 + 0.6 * lit)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, 1.5 + 5 * lit),
    );
    if (lit > 0) {
      canvas.drawCircle(
        Offset.zero,
        inner + 1,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 3
          ..color = accent.withValues(alpha: 0.85 * lit)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 5),
      );
    }
    if (_spin > 0) _sparks(canvas, outer, inner, _spin * (1 - lit));
  }

  void _sparks(Canvas canvas, double outer, double inner, double a) {
    final rnd = math.Random(3);
    for (var i = 0; i < 26; i++) {
      final speed = 0.6 + rnd.nextDouble() * 0.9;
      final phase = rnd.nextDouble();
      final ang = (phase + t * speed) * _tau;
      final life = (math.sin((t * 3 + phase) * _tau) + 1) / 2;
      final rad = rnd.nextBool() ? outer + 1.5 : inner - 1;
      final p = Offset(math.cos(ang), math.sin(ang)) * rad;
      final tail = Offset(math.cos(ang - 0.12), math.sin(ang - 0.12)) * rad;
      final col = i.isEven ? accent : glow;
      canvas.drawLine(
        tail,
        p,
        Paint()
          ..strokeWidth = 2.2
          ..strokeCap = StrokeCap.round
          ..color = col.withValues(alpha: 0.75 * a * life)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 2),
      );
      canvas.drawCircle(
        p,
        1.3,
        Paint()..color = Colors.white.withValues(alpha: 0.9 * a * life),
      );
    }
  }

  void _arcText(
    Canvas canvas,
    String text,
    double radius,
    double center,
    double fontSize,
    double lit,
  ) {
    final step = fontSize * 0.95 / radius;
    final start = center - step * (text.length - 1) / 2;
    for (var i = 0; i < text.length; i++) {
      final ang = start + i * step;
      canvas.save();
      canvas.translate(math.cos(ang) * radius, math.sin(ang) * radius);
      canvas.rotate(ang + math.pi / 2);
      _glyph(canvas, text[i], fontSize, lit);
      canvas.restore();
    }
  }

  void _monogram(Canvas canvas, Offset at, double fontSize, double lit) {
    canvas.save();
    canvas.translate(at.dx, at.dy);
    _glyph(canvas, 'NX', fontSize, lit, spacing: -0.12);
    canvas.restore();
  }

  /// [text] centered at the origin, engraved in the metal; glowing in the
  /// mode's color as [lit] goes to 1.
  void _glyph(
    Canvas canvas,
    String text,
    double fontSize,
    double lit, {
    double spacing = 0,
  }) {
    TextPainter tp(Color color, [List<Shadow>? shadows]) => TextPainter(
      text: TextSpan(
        text: text,
        style: TextStyle(
          fontFamily: 'Inter',
          fontSize: fontSize,
          fontWeight: FontWeight.w700,
          letterSpacing: fontSize * spacing,
          color: color,
          shadows: shadows,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    final light = tp(Colors.white.withValues(alpha: 0.3 * (1 - lit)));
    final o = Offset(-light.width / 2, -light.height / 2);
    light.paint(canvas, o + const Offset(0.7, 0.8));
    tp(const Color(0xFF1B1F25).withValues(alpha: 0.85 * (1 - lit)))
        .paint(canvas, o);
    if (lit > 0) {
      tp(Color.lerp(accent, Colors.white, 0.55)!.withValues(alpha: lit), [
        Shadow(color: accent.withValues(alpha: lit), blurRadius: 8),
        Shadow(color: glow.withValues(alpha: 0.7 * lit), blurRadius: 16),
      ]).paint(canvas, o);
    }
  }

  static Color _mix(Color c, double f) =>
      Color.lerp(Colors.black, c, f.clamp(0.0, 1.0))!;

  @override
  bool shouldRepaint(_PortalPainter old) =>
      old.t != t ||
      old.open != open ||
      old.connecting != connecting ||
      old.accent != accent ||
      old.glow != glow ||
      old.size != size;
}
