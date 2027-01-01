import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';

import 'nyx_layout.dart';

/// The corner brackets' color in [layout]: the neon itself, or copper
/// warmed by it in Ember Orbit.
Color bracketColor(NyxLayout layout, Color neon) =>
    layout == NyxLayout.emberOrbit
    ? Color.lerp(neon, const Color(0xFFC8804A), 0.45)!
    : neon;

/// The art of Proton Secure Core, the app's main design: the emerald
/// aurora and wireframe mountains of its sky, the glowing metallic corner
/// brackets of its cards, the glowing arcs over its world map, and the
/// connect button, a glass-dome emerald orb with concentric rings, a halo
/// of particles and an atom-orbit ring round a white-teal power icon.
/// Every animation stills under reduced motion.

// ---------------------------------------------------------------- sky

/// The aurora borealis at the top of the sky (soft curtains of [accent]
/// into [partner]) over faint green wireframe mountains. Paints over the
/// charcoal base the sky painter has already laid down; [t] (0 to 1)
/// sways the curtains with full effects.
void paintProtonSky(
  Canvas canvas,
  Size size, {
  required Color accent,
  required Color partner,
  required double k,
  double t = 0,
}) {
  final w = size.width, h = size.height;
  final rect = Offset.zero & size;
  final a = t * 2 * math.pi;
  // A broad emerald glow along the top.
  canvas.drawRect(
    rect,
    Paint()
      ..shader = RadialGradient(
        center: const Alignment(0, -1.15),
        radius: 0.95,
        colors: [
          accent.withValues(alpha: 0.26 * k),
          partner.withValues(alpha: 0.08 * k),
          accent.withValues(alpha: 0),
        ],
        stops: const [0, 0.45, 1],
      ).createShader(rect),
  );
  // Three curtains: blurred wavy bands, brightest at their lower edge.
  for (var i = 0; i < 3; i++) {
    final y0 = h * (0.05 + i * 0.045);
    final amp = h * (0.03 + i * 0.012);
    final band = Path()..moveTo(-20, y0);
    const n = 24;
    for (var j = 0; j <= n; j++) {
      final x = -20 + (w + 40) * j / n;
      final y =
          y0 + amp * math.sin(j / n * math.pi * (1.6 + i * 0.5) + a + i * 1.3);
      band.lineTo(x, y);
    }
    final color = Color.lerp(accent, partner, i / 2)!;
    canvas.drawPath(
      band,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = h * 0.05
        ..color = color.withValues(alpha: (0.16 - i * 0.035) * k)
        ..maskFilter = ui.MaskFilter.blur(ui.BlurStyle.normal, h * 0.025),
    );
  }
  _paintMountains(canvas, size, accent, k);
}

/// A wireframe range of mountains across the upper third: rows of ridge
/// lines joined by verticals, faint and fading to the sides.
void _paintMountains(Canvas canvas, Size size, Color accent, double k) {
  final w = size.width, h = size.height;
  final top = h * 0.16;
  final depth = h * 0.15;
  const rows = 7, cols = 22;
  double ridge(double x, int row) {
    final u = x / w;
    final z = row / rows;
    final peak =
        math.sin(u * math.pi * 3.1 + z * 2.0) * 0.5 +
        math.sin(u * math.pi * 7.3 + 1.7 + z) * 0.22 +
        math.sin(u * math.pi * 13.0 + 0.4) * 0.08;
    return top + z * depth - (0.5 + peak) * h * 0.06 * (1 - z * 0.5);
  }

  final shader = LinearGradient(
    colors: [
      accent.withValues(alpha: 0),
      accent.withValues(alpha: 0.2 * k),
      accent.withValues(alpha: 0.2 * k),
      accent.withValues(alpha: 0),
    ],
    stops: const [0, 0.3, 0.7, 1],
  ).createShader(Offset.zero & size);
  final paint = Paint()
    ..style = PaintingStyle.stroke
    ..strokeWidth = 0.6
    ..shader = shader;
  final grid = Path();
  for (var r = 0; r <= rows; r++) {
    for (var c = 0; c <= cols; c++) {
      final x = w * c / cols;
      final y = ridge(x, r);
      if (c == 0) {
        grid.moveTo(x, y);
      } else {
        grid.lineTo(x, y);
      }
    }
  }
  for (var c = 0; c <= cols; c++) {
    final x = w * c / cols;
    grid.moveTo(x, ridge(x, 0));
    for (var r = 1; r <= rows; r++) {
      grid.lineTo(x, ridge(x, r));
    }
  }
  canvas.drawPath(grid, paint);
  // The rim of the nearest ridge catches the aurora's light.
  final rim = Path();
  for (var c = 0; c <= cols * 2; c++) {
    final x = w * c / (cols * 2);
    final y = ridge(x, 0);
    c == 0 ? rim.moveTo(x, y) : rim.lineTo(x, y);
  }
  canvas.drawPath(
    rim,
    Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2
      ..shader = shader
      ..maskFilter = const ui.MaskFilter.blur(ui.BlurStyle.normal, 1.5),
  );
}

// ---------------------------------------------------------------- cards

/// The glowing 3D bevelled metallic corner brackets of a Proton Secure
/// Core card: at each of the four corners a steel L with a lit bevel, a
/// neon [color] core and a soft glow. [strength] 0 to 1 dims them (an
/// unchosen card) or lights them fully (a chosen or filled one).
class NyxBracketCardPainter extends CustomPainter {
  const NyxBracketCardPainter({
    required this.color,
    this.radius = 20,
    this.strength = 0.7,
  });

  final Color color;
  final double radius;
  final double strength;

  @override
  void paint(Canvas canvas, Size size) {
    if (size.shortestSide < 24) return;
    final rect = (Offset.zero & size).deflate(1.5);
    final len = math.min(math.max(radius * 1.1, 16.0), rect.shortestSide / 3);
    final r = math.min(radius, len * 0.8);
    Path corner(Offset p, double dx, double dy) {
      // An L that follows the card's rounded corner.
      return Path()
        ..moveTo(p.dx, p.dy + dy * len)
        ..lineTo(p.dx, p.dy + dy * r)
        ..arcToPoint(
          Offset(p.dx + dx * r, p.dy),
          radius: Radius.circular(r),
          clockwise: dx * dy > 0,
        )
        ..lineTo(p.dx + dx * len, p.dy);
    }

    final paths = [
      corner(rect.topLeft, 1, 1),
      corner(rect.topRight, -1, 1),
      corner(rect.bottomLeft, 1, -1),
      corner(rect.bottomRight, -1, -1),
    ];
    final s = strength.clamp(0.0, 1.0);
    for (final p in paths) {
      // Glow.
      canvas.drawPath(
        p,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 6
          ..strokeCap = StrokeCap.round
          ..color = color.withValues(alpha: 0.35 * s)
          ..maskFilter = const ui.MaskFilter.blur(ui.BlurStyle.normal, 4),
      );
      // The steel body: dark underside, brushed metal on top.
      canvas.drawPath(
        p,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 4
          ..strokeCap = StrokeCap.round
          ..color = const Color(0xFF2B3432).withValues(alpha: 0.6 + 0.4 * s),
      );
      canvas.drawPath(
        p,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 3
          ..strokeCap = StrokeCap.round
          ..shader = LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              const Color(0xFFB9C6C2).withValues(alpha: 0.5 + 0.3 * s),
              const Color(0xFF5E6B68).withValues(alpha: 0.5 + 0.3 * s),
              const Color(0xFF9FB0AB).withValues(alpha: 0.5 + 0.3 * s),
            ],
          ).createShader(p.getBounds().inflate(2)),
      );
      // The neon core along the bevel.
      canvas.drawPath(
        p,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.3
          ..strokeCap = StrokeCap.round
          ..color = Color.lerp(
            color,
            Colors.white,
            0.25 * s,
          )!.withValues(alpha: 0.55 + 0.45 * s),
      );
    }
    // A bright point where each bracket meets its corner.
    for (final p in [
      rect.topLeft + Offset(r * 0.3, r * 0.3),
      rect.topRight + Offset(-r * 0.3, r * 0.3),
      rect.bottomLeft + Offset(r * 0.3, -r * 0.3),
      rect.bottomRight + Offset(-r * 0.3, -r * 0.3),
    ]) {
      canvas.drawCircle(
        p,
        3,
        Paint()
          ..color = color.withValues(alpha: 0.5 * s)
          ..maskFilter = const ui.MaskFilter.blur(ui.BlurStyle.normal, 3),
      );
    }
  }

  @override
  bool shouldRepaint(NyxBracketCardPainter old) =>
      old.color != color || old.radius != radius || old.strength != strength;
}

/// Wraps [child] in a Proton Secure Core card's corner brackets.
class NyxBracketFrame extends StatelessWidget {
  const NyxBracketFrame({
    super.key,
    required this.color,
    required this.child,
    this.radius = 20,
    this.strength = 0.7,
  });

  final Color color;
  final Widget child;
  final double radius;
  final double strength;

  @override
  Widget build(BuildContext context) => CustomPaint(
    foregroundPainter: NyxBracketCardPainter(
      color: color,
      radius: radius,
      strength: strength,
    ),
    child: child,
  );
}

// ---------------------------------------------------------------- map

/// Glowing arcs flying from a hub over the dotted world map: each a
/// bright quadratic curve with a soft glow and a lit end point.
class NyxMapArcsPainter extends CustomPainter {
  const NyxMapArcsPainter({required this.color, this.lit = true});

  final Color color;
  final bool lit;

  /// The ends of the arcs, as fractions of the box.
  static const _ends = [
    Offset(0.16, 0.30),
    Offset(0.28, 0.62),
    Offset(0.78, 0.36),
    Offset(0.86, 0.58),
    Offset(0.70, 0.78),
    Offset(0.40, 0.22),
  ];

  /// The hub (Europe's middle, where the chosen exit usually sits).
  static const hub = Offset(0.54, 0.42);

  @override
  void paint(Canvas canvas, Size size) {
    final a = lit ? 1.0 : 0.45;
    final h = Offset(hub.dx * size.width, hub.dy * size.height);
    for (final e in _ends) {
      final end = Offset(e.dx * size.width, e.dy * size.height);
      final mid = (h + end) / 2;
      final lift = (end - h).distance * 0.35;
      final ctrl = mid + const Offset(0, -1) * lift;
      final path = Path()
        ..moveTo(h.dx, h.dy)
        ..quadraticBezierTo(ctrl.dx, ctrl.dy, end.dx, end.dy);
      canvas.drawPath(
        path,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 3
          ..color = color.withValues(alpha: 0.16 * a)
          ..maskFilter = const ui.MaskFilter.blur(ui.BlurStyle.normal, 3),
      );
      canvas.drawPath(
        path,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1
          ..color = color.withValues(alpha: 0.42 * a),
      );
      canvas.drawCircle(end, 2.4, Paint()..color = color.withValues(alpha: a));
    }
    canvas.drawCircle(
      h,
      9,
      Paint()
        ..color = color.withValues(alpha: 0.45 * a)
        ..maskFilter = const ui.MaskFilter.blur(ui.BlurStyle.normal, 6),
    );
    canvas.drawCircle(
      h,
      3.6,
      Paint()..color = Colors.white.withValues(alpha: a),
    );
  }

  @override
  bool shouldRepaint(NyxMapArcsPainter old) =>
      old.color != color || old.lit != lit;
}

// ---------------------------------------------------------------- orb

/// The connect button of Proton Secure Core: a glass-dome emerald orb in
/// concentric glowing rings, with a halo of particles and an atom-orbit
/// ring round a white-teal power icon. Connected it is bright and pulses;
/// connecting the orbits spin; idle it is dim and still. Reduced motion
/// stills every animation.
class NyxAtomOrb extends StatefulWidget {
  const NyxAtomOrb({
    super.key,
    required this.size,
    required this.accent,
    required this.partner,
    required this.on,
    required this.busy,
    this.orbits = 2,
    this.label,
  });

  /// How many elliptical orbits circle the dome (Ember Orbit has three).
  final int orbits;

  /// A line under the power icon, inside the dome ("Tap to connect").
  final String? label;

  final double size;
  final Color accent;
  final Color partner;
  final bool on;
  final bool busy;

  @override
  State<NyxAtomOrb> createState() => _NyxAtomOrbState();
}

class _NyxAtomOrbState extends State<NyxAtomOrb>
    with SingleTickerProviderStateMixin {
  late final AnimationController _spin = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 6),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _sync();
  }

  @override
  void didUpdateWidget(NyxAtomOrb old) {
    super.didUpdateWidget(old);
    _sync();
  }

  void _sync() {
    final still = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    final run = !still && (widget.on || widget.busy);
    if (run && !_spin.isAnimating) {
      _spin.repeat();
    } else if (!run && _spin.isAnimating) {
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
    final s = widget.size;
    final lit = widget.on || widget.busy;
    return SizedBox(
      width: s,
      height: s,
      child: RepaintBoundary(
        child: CustomPaint(
          painter: NyxAtomOrbPainter(
            accent: widget.accent,
            partner: widget.partner,
            on: widget.on,
            busy: widget.busy,
            phase: _spin,
            orbits: widget.orbits,
          ),
          child: Center(child: _face(s, lit)),
        ),
      ),
    );
  }

  Widget _face(double s, bool lit) {
    final icon = _icon(s, lit);
    final label = widget.label;
    if (label == null) return icon;
    return SizedBox(
      width: s * 0.7,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          icon,
          const SizedBox(height: 4),
          Text(
            label,
            maxLines: 2,
            textAlign: TextAlign.center,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: (s * 0.062).clamp(10.0, 14.0),
              fontWeight: FontWeight.w600,
              height: 1.25,
              color: Colors.white.withValues(alpha: lit ? 0.95 : 0.85),
            ),
          ),
        ],
      ),
    );
  }

  Widget _icon(double s, bool lit) {
    return Icon(
      Icons.power_settings_new_rounded,
      size: s * 0.2,
      color: lit
          ? Color.lerp(widget.partner, Colors.white, 0.82)
          : Color.lerp(widget.accent, Colors.white, 0.55),
      shadows: [
        Shadow(
          color: widget.partner.withValues(alpha: lit ? 0.9 : 0.3),
          blurRadius: lit ? 14 : 6,
        ),
      ],
    );
  }
}

/// Paints [NyxAtomOrb]. [phase] (0 to 1) turns the orbits and pulses the
/// glow while connected or connecting.
class NyxAtomOrbPainter extends CustomPainter {
  NyxAtomOrbPainter({
    required this.accent,
    required this.partner,
    required this.on,
    required this.busy,
    required this.phase,
    this.orbits = 2,
  }) : super(repaint: phase);

  final int orbits;

  final Color accent;
  final Color partner;
  final bool on;
  final bool busy;
  final Animation<double> phase;

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final R = size.shortestSide / 2;
    final t = phase.value;
    final lit = on || busy;
    final pulse = on ? 0.5 + 0.5 * math.sin(t * 2 * math.pi * 3) : 0.0;
    final glow = lit ? 0.75 + 0.25 * pulse : 0.3;

    // The outer halo.
    canvas.drawCircle(
      c,
      R,
      Paint()
        ..shader = RadialGradient(
          colors: [
            accent.withValues(alpha: 0.28 * glow),
            accent.withValues(alpha: 0.08 * glow),
            accent.withValues(alpha: 0),
          ],
          stops: const [0.35, 0.7, 1],
        ).createShader(Rect.fromCircle(center: c, radius: R)),
    );

    // The particle halo: a seeded scatter in a ring.
    final rnd = math.Random(7);
    final dots = <Offset>[];
    final bright = <Offset>[];
    for (var i = 0; i < 140; i++) {
      final ang = rnd.nextDouble() * 2 * math.pi + t * 2 * math.pi * 0.15;
      final rr = R * (0.62 + rnd.nextDouble() * 0.34);
      final p = c + Offset(math.cos(ang), math.sin(ang)) * rr;
      (i % 9 == 0 ? bright : dots).add(p);
    }
    canvas.drawPoints(
      ui.PointMode.points,
      dots,
      Paint()
        ..strokeCap = StrokeCap.round
        ..strokeWidth = 1.6
        ..color = accent.withValues(alpha: 0.35 * glow),
    );
    canvas.drawPoints(
      ui.PointMode.points,
      bright,
      Paint()
        ..strokeCap = StrokeCap.round
        ..strokeWidth = 2.6
        ..color = Color.lerp(
          accent,
          Colors.white,
          0.5,
        )!.withValues(alpha: 0.7 * glow),
    );

    // Concentric glowing rings.
    for (var i = 0; i < 3; i++) {
      final rr = R * (0.5 + i * 0.07);
      canvas.drawCircle(
        c,
        rr,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = i == 0 ? 2.2 : 1
          ..color = Color.lerp(
            accent,
            partner,
            i / 2,
          )!.withValues(alpha: (0.55 - i * 0.15) * glow)
          ..maskFilter = i == 0
              ? const ui.MaskFilter.blur(ui.BlurStyle.normal, 2)
              : null,
      );
    }

    // The glass dome: a deep emerald sphere with a rim light and a
    // specular highlight at its top left.
    final dome = R * 0.42;
    final domeRect = Rect.fromCircle(center: c, radius: dome);
    canvas.drawCircle(
      c,
      dome + 6,
      Paint()
        ..color = accent.withValues(alpha: 0.45 * glow)
        ..maskFilter = const ui.MaskFilter.blur(ui.BlurStyle.normal, 14),
    );
    canvas.drawCircle(
      c,
      dome,
      Paint()
        ..shader = RadialGradient(
          center: const Alignment(-0.3, -0.35),
          radius: 1.0,
          colors: lit
              ? [
                  Color.lerp(accent, Colors.white, 0.25)!,
                  Color.lerp(accent, const Color(0xFF04261C), 0.35)!,
                  const Color(0xFF03140F),
                ]
              : [
                  Color.lerp(accent, const Color(0xFF1B2220), 0.55)!,
                  Color.lerp(accent, const Color(0xFF0B100F), 0.8)!,
                  const Color(0xFF050807),
                ],
          stops: const [0, 0.6, 1],
        ).createShader(domeRect),
    );
    canvas.drawCircle(
      c,
      dome,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6
        ..shader = SweepGradient(
          colors: [
            Colors.white.withValues(alpha: 0.55),
            accent.withValues(alpha: 0.2),
            partner.withValues(alpha: 0.6),
            Colors.white.withValues(alpha: 0.55),
          ],
        ).createShader(domeRect),
    );
    // Specular highlight.
    canvas.drawOval(
      Rect.fromCenter(
        center: c + Offset(-dome * 0.28, -dome * 0.48),
        width: dome * 0.9,
        height: dome * 0.38,
      ),
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.white.withValues(alpha: lit ? 0.45 : 0.18),
            Colors.white.withValues(alpha: 0),
          ],
        ).createShader(domeRect),
    );

    // The atom: two tilted elliptical orbits with an electron each.
    for (var i = 0; i < orbits; i++) {
      final base = orbits == 2
          ? (i == 0 ? -0.5 : 0.62)
          : -math.pi / 2 + i * math.pi / orbits;
      final tilt = base + (busy ? t * 2 * math.pi : 0);
      canvas.save();
      canvas.translate(c.dx, c.dy);
      canvas.rotate(tilt);
      final orbit = Rect.fromCenter(
        center: Offset.zero,
        width: R * 1.5,
        height: R * 0.5,
      );
      canvas.drawOval(
        orbit,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.4
          ..color = Color.lerp(
            accent,
            Colors.white,
            0.3,
          )!.withValues(alpha: 0.65 * glow),
      );
      final e = (t + i / orbits) * 2 * math.pi;
      final ep = Offset(
        math.cos(e) * orbit.width / 2,
        math.sin(e) * orbit.height / 2,
      );
      canvas.drawCircle(
        ep,
        5,
        Paint()
          ..color = partner.withValues(alpha: 0.6 * glow)
          ..maskFilter = const ui.MaskFilter.blur(ui.BlurStyle.normal, 4),
      );
      canvas.drawCircle(
        ep,
        2.4,
        Paint()..color = Colors.white.withValues(alpha: 0.9 * glow),
      );
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(NyxAtomOrbPainter old) =>
      old.accent != accent ||
      old.partner != partner ||
      old.on != on ||
      old.busy != busy ||
      old.orbits != orbits ||
      old.phase != phase;
}
