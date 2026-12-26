import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import 'nyx_theme.dart';

/// The painting behind the pages for each style's [NyxBackdrop]. [t] runs
/// from 0 to 1 over one slow loop (NyxBackground's drift); a still sky is
/// any fixed [t]. With [amoled] the base is pure black and the lights are
/// dimmer, so most pixels stay off on an OLED screen.
class NyxSkyPainter extends CustomPainter {
  NyxSkyPainter({
    required this.backdrop,
    required this.accent,
    required this.partner,
    required this.amoled,
    required this.t,
  });

  final NyxBackdrop backdrop;
  final Color accent;
  final Color partner;
  final bool amoled;
  final double t;

  static final _stars = _points(90, 7919);
  static final _motes = _points(46, 104729);

  static List<(double, double, double)> _points(int n, int seed) =>
      List.generate(n, (i) {
        final r = math.Random(i * seed + 13);
        return (r.nextDouble(), r.nextDouble(), r.nextDouble());
      });

  double get _a => t * 2 * math.pi;

  /// The lights' strength: dimmer on AMOLED black.
  double get _k => amoled ? 0.6 : 1;

  @override
  void paint(Canvas canvas, Size size) {
    switch (backdrop) {
      case NyxBackdrop.space:
        _space(canvas, size);
      case NyxBackdrop.midnight:
        _midnight(canvas, size);
      case NyxBackdrop.aurora:
        _aurora(canvas, size);
      case NyxBackdrop.obsidian:
        _obsidian(canvas, size);
      case NyxBackdrop.eclipse:
        _eclipse(canvas, size);
    }
  }

  void _base(Canvas canvas, Size size, List<Color> colors, List<double> stops) {
    final rect = Offset.zero & size;
    if (amoled) {
      canvas.drawRect(rect, Paint()..color = Colors.black);
      return;
    }
    canvas.drawRect(
      rect,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: colors,
          stops: stops,
        ).createShader(rect),
    );
  }

  void _blob(Canvas canvas, Offset c, double radius, Color color, double a) {
    if (radius <= 0) return;
    canvas.drawCircle(
      c,
      radius,
      Paint()
        ..shader = RadialGradient(
          colors: [
            color.withValues(alpha: a * _k),
            color.withValues(alpha: 0),
          ],
        ).createShader(Rect.fromCircle(center: c, radius: radius)),
    );
  }

  void _starfield(Canvas canvas, Size size, double strength) {
    final star = Paint();
    for (final (x, y, z) in _stars) {
      final twinkle = 0.35 + 0.65 * (0.5 + 0.5 * math.sin(_a * 3 + z * 20));
      star.color = Colors.white.withValues(
        alpha: (0.15 + 0.55 * z * twinkle) * strength * _k,
      );
      canvas.drawCircle(
        Offset(x * size.width, (y * size.height + t * 12 * z) % size.height),
        0.5 + 1.1 * z,
        star,
      );
    }
  }

  /// 3D Neon: deep navy, the accent's glow and stars (the original sky).
  void _space(Canvas canvas, Size size) {
    _base(
      canvas,
      size,
      const [NyxColors.deep, NyxColors.navy, NyxColors.space],
      const [0, 0.45, 1],
    );
    final a = _a;
    _blob(
      canvas,
      Offset(
        size.width * (0.25 + 0.1 * math.sin(a)),
        size.height * (0.12 + 0.04 * math.cos(a)),
      ),
      size.width * 0.75,
      accent,
      0.22,
    );
    _blob(
      canvas,
      Offset(
        size.width * (0.85 + 0.08 * math.cos(a * 1.3)),
        size.height * (0.62 + 0.05 * math.sin(a)),
      ),
      size.width * 0.6,
      accent,
      0.12,
    );
    _starfield(canvas, size, 1);
  }

  /// Midnight Teal Glass: midnight blue, soft rays falling from the top
  /// corner, and teal motes floating up.
  void _midnight(Canvas canvas, Size size) {
    _base(
      canvas,
      size,
      const [Color(0xFF0C2B4D), Color(0xFF071B36), Color(0xFF030B1A)],
      const [0, 0.5, 1],
    );
    final w = size.width, h = size.height;
    _blob(canvas, Offset(w * 0.5, h * 0.42), w * 0.9, accent, 0.07);
    // Light rays: long soft wedges from above the top right corner.
    final origin = Offset(w * 1.05, -h * 0.08);
    for (var i = 0; i < 5; i++) {
      final sway = 0.025 * math.sin(_a + i * 1.7);
      final angle = 2.05 + i * 0.11 + sway;
      final spread = 0.035 + 0.012 * (i % 3);
      final len = h * 1.25;
      final p1 =
          origin +
          Offset(math.cos(angle - spread), math.sin(angle - spread)) * len;
      final p2 =
          origin +
          Offset(math.cos(angle + spread), math.sin(angle + spread)) * len;
      final ray = Path()
        ..moveTo(origin.dx, origin.dy)
        ..lineTo(p1.dx, p1.dy)
        ..lineTo(p2.dx, p2.dy)
        ..close();
      final pulse = 0.5 + 0.5 * math.sin(_a * 2 + i * 2.3);
      canvas.drawPath(
        ray,
        Paint()
          ..shader = LinearGradient(
            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
            colors: [
              Color.lerp(
                Colors.white,
                accent,
                0.4,
              )!.withValues(alpha: (0.07 + 0.04 * pulse) * _k),
              Colors.white.withValues(alpha: 0),
            ],
          ).createShader(Offset.zero & size),
      );
    }
    // Teal motes, a soft glow around each.
    final glow = Paint();
    final core = Paint();
    for (final (x, y, z) in _motes) {
      final py = (y - t * (0.15 + 0.35 * z)) % 1.0;
      final px = x + 0.015 * math.sin(_a * 2 + z * 30);
      final c = Offset(px * w, py * h);
      final r = 0.8 + 2.0 * z;
      final flicker = 0.55 + 0.45 * math.sin(_a * 4 + x * 40);
      glow.color = accent.withValues(alpha: 0.12 * z * flicker * _k);
      canvas.drawCircle(c, r * 4, glow);
      core.color = Color.lerp(
        accent,
        Colors.white,
        0.3,
      )!.withValues(alpha: (0.25 + 0.6 * z) * flicker * _k);
      canvas.drawCircle(c, r * 0.7, core);
    }
  }

  /// Aurora: deep violet, ribbons of the accent and its partner flowing
  /// across the upper half, a few stars.
  void _aurora(Canvas canvas, Size size) {
    _base(
      canvas,
      size,
      const [Color(0xFF170B3B), Color(0xFF0C0726), Color(0xFF05040F)],
      const [0, 0.5, 1],
    );
    _starfield(canvas, size, 0.5);
    final w = size.width, h = size.height;
    for (var i = 0; i < 3; i++) {
      final phase = _a + i * 2.1;
      final y0 = h * (0.18 + 0.17 * i);
      final amp = h * (0.06 + 0.02 * i);
      final thick = h * (0.05 + 0.025 * (2 - i));
      final top = <Offset>[];
      final bottom = <Offset>[];
      const steps = 24;
      for (var s = 0; s <= steps; s++) {
        final x = w * (-0.1 + 1.2 * s / steps);
        final u = s / steps;
        final y =
            y0 +
            amp * math.sin(u * 2 * math.pi * 0.9 + phase) +
            amp * 0.4 * math.sin(u * 2 * math.pi * 2.3 - phase * 1.3);
        final th = thick * (0.6 + 0.4 * math.sin(u * math.pi * 2 + phase));
        top.add(Offset(x, y - th));
        bottom.add(Offset(x, y + th));
      }
      final band = Path()..addPolygon([...top, ...bottom.reversed], true);
      final from = i.isEven ? accent : partner;
      final to = i.isEven ? partner : accent;
      canvas.drawPath(
        band,
        Paint()
          ..shader = LinearGradient(
            colors: [
              from.withValues(alpha: 0),
              from.withValues(alpha: 0.38 * _k),
              to.withValues(alpha: 0.32 * _k),
              to.withValues(alpha: 0),
            ],
            stops: const [0, 0.35, 0.7, 1],
          ).createShader(Offset.zero & size)
          ..maskFilter = MaskFilter.blur(BlurStyle.normal, h * 0.025),
      );
    }
    _blob(canvas, Offset(w * 0.5, h * 0.95), w * 0.8, partner, 0.08);
  }

  /// Obsidian Neon: near black, a faint HUD grid, and glows of the accent
  /// and its partner at the edges; a scan line sweeps down.
  void _obsidian(Canvas canvas, Size size) {
    _base(
      canvas,
      size,
      const [Color(0xFF0C0C12), Color(0xFF07070B), Color(0xFF030305)],
      const [0, 0.5, 1],
    );
    final w = size.width, h = size.height;
    final grid = Paint()
      ..color = Colors.white.withValues(alpha: 0.035 * _k)
      ..strokeWidth = 0.6;
    const step = 28.0;
    for (var x = 0.0; x < w; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, h), grid);
    }
    for (var y = 0.0; y < h; y += step) {
      canvas.drawLine(Offset(0, y), Offset(w, y), grid);
    }
    _blob(canvas, Offset(-w * 0.1, h * 0.35), w * 0.55, accent, 0.18);
    _blob(canvas, Offset(w * 1.1, h * 0.55), w * 0.55, partner, 0.13);
    final scan = h * ((t * 3) % 1.0);
    canvas.drawRect(
      Rect.fromLTWH(0, scan - 40, w, 40),
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            accent.withValues(alpha: 0),
            accent.withValues(alpha: 0.05 * _k),
          ],
        ).createShader(Rect.fromLTWH(0, scan - 40, w, 40)),
    );
  }

  /// Eclipse: black, a golden corona around a dark disc near the top, and
  /// specks of gold dust.
  void _eclipse(Canvas canvas, Size size) {
    _base(
      canvas,
      size,
      const [Color(0xFF0D0906), Color(0xFF060403), Color(0xFF000000)],
      const [0, 0.5, 1],
    );
    final w = size.width, h = size.height;
    final c = Offset(w * 0.5, h * 0.2);
    final r = w * 0.3;
    final breathe = 1 + 0.03 * math.sin(_a * 2);
    _blob(canvas, c, r * 2.6 * breathe, partner, 0.16);
    _blob(canvas, c, r * 1.6 * breathe, accent, 0.45);
    canvas.drawCircle(
      c,
      r * 1.02,
      Paint()
        ..color = accent.withValues(alpha: 0.6 * _k)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6),
    );
    canvas.drawCircle(c, r, Paint()..color = Colors.black);
    final dust = Paint();
    for (final (x, y, z) in _motes) {
      final py = (y + t * 0.1 * z) % 1.0;
      dust.color = Color.lerp(
        accent,
        Colors.white,
        0.3,
      )!.withValues(alpha: (0.1 + 0.4 * z) * _k);
      canvas.drawCircle(Offset(x * w, py * h), 0.5 + 0.9 * z, dust);
    }
  }

  @override
  bool shouldRepaint(NyxSkyPainter old) =>
      old.t != t ||
      old.accent != accent ||
      old.partner != partner ||
      old.backdrop != backdrop ||
      old.amoled != amoled;
}
