import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

/// "NX Holo Cube", the connect button of the Firefox and WireGuard homes:
/// a floating obsidian glass cube of three stacked layers with the NX
/// monogram cut through its front face, over a soft floor reflection.
///
/// Off: matte black glass with faint edges. Connecting: the layers twist
/// apart in different directions, with teal scan lines and particles (a
/// loop). Connected: the layers lock together, every edge glows in the
/// mode's colors and a holographic NYXONFX wordmark hovers above.
///
/// Tap connects or disconnects; a press tilts the cube toward the finger.
/// Animations run only while connecting or changing state (nothing ticks
/// when it is idle), follow TickerMode (stopped off screen) and give way to
/// still frames when the system asks for less motion.
class NyxHoloCube extends StatefulWidget {
  const NyxHoloCube({
    super.key,
    required this.on,
    required this.busy,
    required this.onTap,
    required this.edge,
    this.halo,
    this.size = 132,
    this.semanticLabel,
  });

  final bool on;
  final bool busy;
  final VoidCallback? onTap;

  /// The lit edges' color when connected (the mode's accent).
  final Color edge;

  /// The glow around the lit edges; [edge] when null (Firefox: violet
  /// edges in an orange glow).
  final Color? halo;
  final double size;
  final String? semanticLabel;

  @override
  State<NyxHoloCube> createState() => _NyxHoloCubeState();
}

/// Teal of the connecting scan.
const _scanTeal = Color(0xFF2EF2E2);

class _NyxHoloCubeState extends State<NyxHoloCube>
    with TickerProviderStateMixin {
  /// The connecting loop's phase (repeats only while connecting).
  late final AnimationController _loop = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2600),
  );

  /// How far apart the layers are: 1 while connecting, 0 otherwise.
  late final AnimationController _spread = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 520),
  );

  /// The connected glow and wordmark, 0 to 1.
  late final AnimationController _lock = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 700),
  );

  late final AnimationController _press = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 120),
    reverseDuration: const Duration(milliseconds: 320),
  );

  /// Where the finger went down, -1 to 1 on each axis.
  Offset _tiltAt = Offset.zero;
  bool _still = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _sync(first: !_synced);
  }

  bool _synced = false;

  @override
  void didUpdateWidget(NyxHoloCube old) {
    super.didUpdateWidget(old);
    _sync();
  }

  void _sync({bool first = false}) {
    _synced = true;
    _still = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    final connecting = widget.busy;
    final locked = widget.on && !widget.busy;
    if (_still || first) {
      // Jump to the state: no motion.
      _spread.value = connecting ? 1 : 0;
      _lock.value = locked ? 1 : 0;
    } else {
      connecting ? _spread.forward() : _spread.reverse();
      locked ? _lock.forward() : _lock.reverse();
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
    _spread.dispose();
    _lock.dispose();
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
    final box = Size(s * 1.9, s * 2.15);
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
            animation: Listenable.merge([_loop, _spread, _lock, _press]),
            builder: (context, _) {
              final p = Curves.easeOut.transform(_press.value);
              return Transform(
                alignment: Alignment.center,
                transform: Matrix4.identity()
                  ..setEntry(3, 2, 0.0016)
                  ..rotateX(-0.16 * p * _tiltAt.dy)
                  ..rotateY(0.2 * p * _tiltAt.dx)
                  ..scaleByDouble(1 - 0.03 * p, 1 - 0.03 * p, 1, 1),
                child: RepaintBoundary(
                  child: CustomPaint(
                    size: box,
                    painter: _CubePainter(
                      size: s,
                      t: _loop.value,
                      spread: Curves.easeInOutCubic.transform(_spread.value),
                      lock: Curves.easeOutCubic.transform(_lock.value),
                      edge: widget.edge,
                      halo: widget.halo ?? widget.edge,
                      still: _still,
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

/// The NX monogram, as polygons on the front face (u left to right, v
/// bottom to top, both 0 to 1).
const _monogram = <List<Offset>>[
  // N: stems and diagonal.
  [
    Offset(0.13, 0.24),
    Offset(0.24, 0.24),
    Offset(0.24, 0.76),
    Offset(0.13, 0.76),
  ],
  [
    Offset(0.13, 0.76),
    Offset(0.25, 0.76),
    Offset(0.50, 0.24),
    Offset(0.38, 0.24),
  ],
  [
    Offset(0.39, 0.24),
    Offset(0.50, 0.24),
    Offset(0.50, 0.76),
    Offset(0.39, 0.76),
  ],
  // X.
  [
    Offset(0.52, 0.76),
    Offset(0.64, 0.76),
    Offset(0.88, 0.24),
    Offset(0.76, 0.24),
  ],
  [
    Offset(0.76, 0.76),
    Offset(0.88, 0.76),
    Offset(0.64, 0.24),
    Offset(0.52, 0.24),
  ],
];

class _CubePainter extends CustomPainter {
  _CubePainter({
    required this.size,
    required this.t,
    required this.spread,
    required this.lock,
    required this.edge,
    required this.halo,
    required this.still,
  });

  final double size;
  final double t;
  final double spread;
  final double lock;
  final Color edge;
  final Color halo;
  final bool still;

  static const _yaw = -0.62;
  static const _pitch = 0.42;
  static const _focal = 4.2;

  late Offset _center;

  static _V _rotY(_V p, double a) => _V(
    p.x * math.cos(a) + p.z * math.sin(a),
    p.y,
    -p.x * math.sin(a) + p.z * math.cos(a),
  );

  static _V _rotX(_V p, double a) => _V(
    p.x,
    p.y * math.cos(a) - p.z * math.sin(a),
    p.y * math.sin(a) + p.z * math.cos(a),
  );

  /// The view: a fixed three-quarter angle, looking a little down.
  static _V _view(_V p) => _rotX(_rotY(p, _yaw), _pitch);

  Offset _project(_V p) {
    final q = _view(p);
    final k = _focal / (_focal - q.z);
    return _center + Offset(q.x * size * 0.62 * k, -q.y * size * 0.62 * k);
  }

  /// Layer i's twist (0 bottom, 2 top) and lift while connecting.
  (double, double) _layer(int i) {
    const dirs = [-1.0, 0.7, 1.0];
    const phase = [0.0, 0.33, 0.66];
    final wave = still ? 0.6 : math.sin(2 * math.pi * (t + phase[i]));
    return (spread * dirs[i] * (0.32 + 0.22 * wave), spread * (i - 1) * 0.2);
  }

  /// A point of layer i, from the cube's own coordinates to the scene's.
  _V _place(_V p, double twist, double lift) {
    final r = _rotY(p, twist);
    return _V(r.x, r.y + lift, r.z);
  }

  @override
  void paint(Canvas canvas, Size box) {
    _center = Offset(box.width / 2, box.height * 0.62);
    final glowEdge = Color.lerp(
      Colors.white.withValues(alpha: 0.13),
      edge,
      lock,
    )!;

    _floor(canvas);
    if (lock > 0) _cone(canvas);

    for (var i = 0; i < 3; i++) {
      _slab(canvas, i, glowEdge);
    }

    if (spread > 0.01) _scan(canvas, box);
    if (lock > 0.01) _wordmark(canvas, box);
  }

  void _floor(Canvas canvas) {
    final floorY = _center.dy + size * 0.64;
    final c = Offset(_center.dx, floorY);
    final lit = Color.lerp(const Color(0xFF1B2230), halo, lock * 0.85)!;
    final scan = spread * 0.5;
    final color = Color.lerp(lit, _scanTeal, scan)!;
    canvas.drawOval(
      Rect.fromCenter(center: c, width: size * 1.5, height: size * 0.3),
      Paint()
        ..shader = RadialGradient(
          colors: [
            color.withValues(alpha: 0.45 + 0.2 * lock),
            color.withValues(alpha: 0),
          ],
        ).createShader(Rect.fromCircle(center: c, radius: size * 0.75))
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6),
    );
    // The reflection: a faint smear of the cube below the floor line.
    final r = Rect.fromLTWH(
      _center.dx - size * 0.45,
      floorY - size * 0.02,
      size * 0.9,
      size * 0.38,
    );
    canvas.drawRect(
      r,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color.lerp(
              const Color(0x22FFFFFF),
              halo.withValues(alpha: 0.28),
              lock,
            )!,
            const Color(0x00000000),
          ],
        ).createShader(r)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8),
    );
  }

  /// The light cone from the cube's top up to the wordmark.
  void _cone(Canvas canvas) {
    final top = _center.dy - size * 0.55;
    final path = Path()
      ..moveTo(_center.dx - size * 0.32, top)
      ..lineTo(_center.dx + size * 0.32, top)
      ..lineTo(_center.dx + size * 0.62, top - size * 0.42)
      ..lineTo(_center.dx - size * 0.62, top - size * 0.42)
      ..close();
    canvas.drawPath(
      path,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.bottomCenter,
          end: Alignment.topCenter,
          colors: [
            halo.withValues(alpha: 0.22 * lock),
            halo.withValues(alpha: 0),
          ],
        ).createShader(path.getBounds())
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 5),
    );
  }

  void _slab(Canvas canvas, int i, Color glowEdge) {
    final (twist, lift) = _layer(i);
    const g = 0.012; // the seam between layers
    final y0 = -0.5 + i / 3 + (i == 0 ? 0 : g);
    final y1 = -0.5 + (i + 1) / 3 - (i == 2 ? 0 : g);
    _V v(double x, double y, double z) => _place(_V(x, y, z), twist, lift);
    final c = [
      v(-0.5, y0, -0.5),
      v(0.5, y0, -0.5),
      v(0.5, y0, 0.5),
      v(-0.5, y0, 0.5),
      v(-0.5, y1, -0.5),
      v(0.5, y1, -0.5),
      v(0.5, y1, 0.5),
      v(-0.5, y1, 0.5),
    ];
    // Faces with their outward normal and a shade each: top lightest.
    final faces = <(List<int>, _V, double, bool)>[
      ([4, 5, 6, 7], const _V(0, 1, 0), 1.0, false), // top
      ([3, 2, 6, 7], const _V(0, 0, 1), 0.55, true), // front: the monogram
      ([1, 2, 6, 5], const _V(1, 0, 0), 0.35, false), // right
      ([0, 3, 7, 4], const _V(-1, 0, 0), 0.35, false), // left
      ([0, 1, 5, 4], const _V(0, 0, -1), 0.3, false), // back
      ([0, 1, 2, 3], const _V(0, -1, 0), 0.2, false), // bottom
    ];
    final shown = [
      for (final f in faces)
        if (_view(_rotY(f.$2, twist)).z > 0.02) (f.$1, f.$3, f.$4),
    ];
    for (final f in shown) {
      final pts = [for (final k in f.$1) _project(c[k])];
      final path = Path()..addPolygon(pts, true);
      final base = Color.lerp(
        const Color(0xFF07090D),
        const Color(0xFF2A3140),
        f.$2 * (0.55 + 0.25 * lock),
      )!;
      final tint = Color.lerp(base, edge, 0.08 * lock + 0.06 * spread)!;
      final r = path.getBounds();
      canvas.drawPath(
        path,
        Paint()
          ..shader = LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color.lerp(tint, Colors.white, 0.07 + 0.05 * f.$2)!,
              tint,
              Color.lerp(tint, Colors.black, 0.35)!,
            ],
            stops: const [0, 0.45, 1],
          ).createShader(r),
      );
      if (f.$3) _letters(canvas, twist, lift, y0, y1);
      _edges(canvas, path, glowEdge);
    }
  }

  void _edges(Canvas canvas, Path path, Color crisp) {
    if (lock > 0.01) {
      canvas.drawPath(
        path,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 5
          ..color = halo.withValues(alpha: 0.55 * lock)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6),
      );
    }
    final scanEdge = Color.lerp(crisp, _scanTeal, spread * 0.8)!;
    canvas.drawPath(
      path,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeJoin = StrokeJoin.round
        ..strokeWidth = 1 + 0.6 * lock
        ..color = scanEdge.withValues(
          alpha: (0.16 + 0.84 * math.max(lock, spread * 0.7)).clamp(0, 1),
        ),
    );
  }

  /// The NX cut through the front face, the part of it in this layer.
  void _letters(
    Canvas canvas,
    double twist,
    double lift,
    double y0,
    double y1,
  ) {
    final v0 = y0 + 0.5, v1 = y1 + 0.5;
    final path = Path();
    for (final poly in _monogram) {
      final clipped = _clipBand(poly, v0, v1);
      if (clipped.length < 3) continue;
      path.addPolygon([
        for (final p in clipped)
          _project(_place(_V(p.dx - 0.5, p.dy - 0.5, 0.5), twist, lift)),
      ], true);
    }
    final cut = Color.lerp(const Color(0xFF010203), edge, lock)!;
    final lit = Color.lerp(cut, _scanTeal, spread * 0.55)!;
    if (lock > 0.01 || spread > 0.01) {
      canvas.drawPath(
        path,
        Paint()
          ..color = (lock > 0 ? halo : _scanTeal).withValues(
            alpha: 0.6 * math.max(lock, spread * 0.6),
          )
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 7),
      );
    }
    canvas.drawPath(path, Paint()..color = lit);
    canvas.drawPath(
      path,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.8
        ..color = Colors.white.withValues(alpha: 0.08 + 0.3 * lock),
    );
  }

  /// [poly] clipped to lo <= v <= hi (Sutherland–Hodgman, two edges).
  static List<Offset> _clipBand(List<Offset> poly, double lo, double hi) {
    List<Offset> clip(
      List<Offset> pts,
      bool Function(Offset) inside,
      Offset Function(Offset, Offset) cross,
    ) {
      final out = <Offset>[];
      for (var k = 0; k < pts.length; k++) {
        final a = pts[k], b = pts[(k + 1) % pts.length];
        final ia = inside(a), ib = inside(b);
        if (ia) out.add(a);
        if (ia != ib) out.add(cross(a, b));
      }
      return out;
    }

    Offset at(Offset a, Offset b, double v) {
      final f = (v - a.dy) / (b.dy - a.dy);
      return Offset(a.dx + (b.dx - a.dx) * f, v);
    }

    var pts = clip(poly, (p) => p.dy >= lo, (a, b) => at(a, b, lo));
    if (pts.isEmpty) return pts;
    pts = clip(pts, (p) => p.dy <= hi, (a, b) => at(a, b, hi));
    return pts;
  }

  /// Teal scan lines over the cube and particles rising from it.
  void _scan(Canvas canvas, Size box) {
    final a = spread;
    final rect = Rect.fromCenter(
      center: _center,
      width: size * 1.35,
      height: size * 1.35,
    );
    for (var k = 0; k < 4; k++) {
      final f = (t + k / 4) % 1;
      final y = rect.bottom - rect.height * f;
      final fade = math.sin(math.pi * f);
      canvas.drawLine(
        Offset(rect.left, y),
        Offset(rect.right, y),
        Paint()
          ..strokeWidth = 1.4
          ..shader = LinearGradient(
            colors: [
              _scanTeal.withValues(alpha: 0),
              _scanTeal.withValues(alpha: 0.75 * a * fade),
              _scanTeal.withValues(alpha: 0),
            ],
          ).createShader(Rect.fromLTWH(rect.left, y - 1, rect.width, 2)),
      );
    }
    final dot = Paint();
    for (var k = 0; k < 26; k++) {
      final h1 = _hash(k * 3 + 1),
          h2 = _hash(k * 7 + 2),
          h3 = _hash(k * 11 + 3);
      final f = (t * (0.6 + h3) + h1) % 1;
      final x = _center.dx + (h2 - 0.5) * size * 1.5;
      final y = _center.dy + size * 0.55 - f * size * 1.35;
      dot.color = _scanTeal.withValues(alpha: a * 0.85 * math.sin(math.pi * f));
      canvas.drawCircle(Offset(x, y), 0.8 + 1.4 * h3, dot);
    }
  }

  static double _hash(int n) {
    final x = math.sin(n * 12.9898) * 43758.5453;
    return x - x.floorToDouble();
  }

  void _wordmark(Canvas canvas, Size box) {
    final fontSize = size * 0.2;
    final rect = Rect.fromLTWH(0, 0, box.width, fontSize * 1.3);
    final style = TextStyle(
      fontFamily: 'Orbitron',
      fontSize: fontSize,
      fontWeight: FontWeight.w800,
      letterSpacing: fontSize * 0.08,
      foreground: Paint()
        ..shader = LinearGradient(
          colors: [
            edge.withValues(alpha: lock),
            Colors.white.withValues(alpha: lock),
            halo.withValues(alpha: lock),
          ],
        ).createShader(rect),
      shadows: [
        Shadow(color: halo.withValues(alpha: 0.9 * lock), blurRadius: 14),
      ],
    );
    final tp = TextPainter(
      text: TextSpan(text: 'NYXONFX', style: style),
      textDirection: TextDirection.ltr,
    )..layout(maxWidth: box.width);
    final rise = (1 - lock) * 10;
    final top = _center.dy - size * 0.55 - size * 0.42 - tp.height * 0.6 + rise;
    tp.paint(canvas, Offset((box.width - tp.width) / 2, top));
    // Holographic scan lines through the wordmark.
    final lines = Paint()
      ..color = Colors.black.withValues(alpha: 0.12 * lock)
      ..strokeWidth = 1;
    for (var y = top + 3; y < top + tp.height; y += 4) {
      canvas.drawLine(
        Offset((box.width - tp.width) / 2, y),
        Offset((box.width + tp.width) / 2, y),
        lines,
      );
    }
  }

  @override
  bool shouldRepaint(_CubePainter old) =>
      old.t != t ||
      old.spread != spread ||
      old.lock != lock ||
      old.edge != edge ||
      old.halo != halo ||
      old.size != size ||
      old.still != still;
}

/// A point in the cube's space.
class _V {
  const _V(this.x, this.y, this.z);
  final double x;
  final double y;
  final double z;
}
