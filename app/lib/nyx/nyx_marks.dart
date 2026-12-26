import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

/// The top bar's "N" mark: a slanted ribbon N in violet to cyan.
class NyxNMark extends StatelessWidget {
  const NyxNMark({super.key, this.size = 34});

  final double size;

  @override
  Widget build(BuildContext context) => SizedBox.square(
    dimension: size,
    child: CustomPaint(painter: _NPainter()),
  );
}

class _NPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size s) {
    final w = s.width, h = s.height;
    final shader = const LinearGradient(
      begin: Alignment.bottomLeft,
      end: Alignment.topRight,
      colors: [Color(0xFF7B3CFF), Color(0xFF4B6BFF), Color(0xFF22E3F0)],
    ).createShader(Offset.zero & s);
    final glow = Paint()
      ..shader = shader
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4);
    final fill = Paint()..shader = shader;
    // A ribbon N leaning right: left stem, diagonal, right stem.
    final path = Path()
      ..moveTo(w * 0.06, h * 0.92)
      ..lineTo(w * 0.24, h * 0.12)
      ..lineTo(w * 0.40, h * 0.12)
      ..lineTo(w * 0.62, h * 0.62)
      ..lineTo(w * 0.76, h * 0.08)
      ..lineTo(w * 0.94, h * 0.08)
      ..lineTo(w * 0.76, h * 0.88)
      ..lineTo(w * 0.60, h * 0.88)
      ..lineTo(w * 0.38, h * 0.40)
      ..lineTo(w * 0.24, h * 0.92)
      ..close();
    canvas.drawPath(path, glow);
    canvas.drawPath(path, fill);
    canvas.drawPath(
      path,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.8
        ..color = Colors.white.withValues(alpha: 0.35),
    );
  }

  @override
  bool shouldRepaint(_NPainter old) => false;
}

/// A hexagon mark with an H in it (not used on the home).
class NyxHexHMark extends StatelessWidget {
  const NyxHexHMark({super.key, required this.color, this.size = 40});

  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) => SizedBox.square(
    dimension: size,
    child: CustomPaint(painter: _HexHPainter(color)),
  );
}

class _HexHPainter extends CustomPainter {
  _HexHPainter(this.color);
  final Color color;

  @override
  void paint(Canvas canvas, Size s) {
    final c = s.center(Offset.zero);
    final r = s.width / 2;
    final hex = Path();
    for (var i = 0; i < 6; i++) {
      final a = math.pi / 6 + i * math.pi / 3;
      final p = c + Offset(math.cos(a) * r * 0.95, math.sin(a) * r * 0.95);
      i == 0 ? hex.moveTo(p.dx, p.dy) : hex.lineTo(p.dx, p.dy);
    }
    hex.close();
    final stroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = r * 0.16
      ..strokeJoin = StrokeJoin.round
      ..color = color;
    canvas.drawPath(hex, stroke);
    final bar = Paint()..color = color;
    final bw = r * 0.2, bh = r * 0.95;
    canvas.drawRect(
      Rect.fromCenter(center: c + Offset(-r * 0.3, 0), width: bw, height: bh),
      bar,
    );
    canvas.drawRect(
      Rect.fromCenter(center: c + Offset(r * 0.3, 0), width: bw, height: bh),
      bar,
    );
    canvas.drawRect(
      Rect.fromCenter(center: c, width: r * 0.6, height: r * 0.18),
      bar,
    );
  }

  @override
  bool shouldRepaint(_HexHPainter old) => old.color != color;
}

/// A Firefox-style mark: a violet globe wrapped by an orange fox tail.
class NyxFoxGlobeMark extends StatelessWidget {
  const NyxFoxGlobeMark({super.key, this.size = 44});

  final double size;

  @override
  Widget build(BuildContext context) => SizedBox.square(
    dimension: size,
    child: CustomPaint(painter: _FoxPainter()),
  );
}

class _FoxPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size s) {
    final c = s.center(Offset.zero);
    final r = s.width / 2;
    final globe = Rect.fromCircle(
      center: c + Offset(r * 0.04, r * 0.08),
      radius: r * 0.62,
    );
    canvas.drawCircle(
      globe.center,
      globe.width / 2,
      Paint()
        ..shader = const RadialGradient(
          center: Alignment(-0.3, -0.4),
          colors: [Color(0xFFB37CFF), Color(0xFF6A2BD8), Color(0xFF2A0E6E)],
        ).createShader(globe),
    );
    // The tail: a thick crescent from the top round the left to the
    // bottom, orange to yellow.
    final outer = Rect.fromCircle(center: c, radius: r * 0.92);
    final tail = Path()
      ..addArc(outer, -math.pi * 0.42, -math.pi * 1.3)
      ..arcTo(
        Rect.fromCircle(
          center: c + Offset(r * 0.1, r * 0.05),
          radius: r * 0.64,
        ),
        math.pi * 0.85,
        math.pi * 1.25,
        false,
      )
      ..close();
    canvas.drawPath(
      tail,
      Paint()
        ..shader = const SweepGradient(
          colors: [
            Color(0xFFFFE14D),
            Color(0xFFFF7139),
            Color(0xFFFF3D5A),
            Color(0xFFFFB13B),
            Color(0xFFFFE14D),
          ],
        ).createShader(outer),
    );
    // The ear at the top right.
    final ear = Path()
      ..moveTo(c.dx + r * 0.28, c.dy - r * 0.6)
      ..quadraticBezierTo(
        c.dx + r * 0.75,
        c.dy - r * 0.85,
        c.dx + r * 0.86,
        c.dy - r * 0.2,
      )
      ..quadraticBezierTo(
        c.dx + r * 0.6,
        c.dy - r * 0.45,
        c.dx + r * 0.28,
        c.dy - r * 0.6,
      )
      ..close();
    canvas.drawPath(ear, Paint()..color = const Color(0xFFFF8A3D));
  }

  @override
  bool shouldRepaint(_FoxPainter old) => false;
}

/// The NX monogram as a mark (the Public Configs tile).
class NyxNXMark extends StatelessWidget {
  const NyxNXMark({super.key, required this.color, this.size = 40});

  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) => SizedBox.square(
    dimension: size,
    child: CustomPaint(painter: _NXPainter(color)),
  );
}

class _NXPainter extends CustomPainter {
  _NXPainter(this.color);
  final Color color;

  static const _polys = <List<Offset>>[
    [
      Offset(0.04, 0.2),
      Offset(0.18, 0.2),
      Offset(0.18, 0.8),
      Offset(0.04, 0.8),
    ],
    [
      Offset(0.04, 0.2),
      Offset(0.18, 0.2),
      Offset(0.48, 0.8),
      Offset(0.34, 0.8),
    ],
    [
      Offset(0.34, 0.2),
      Offset(0.48, 0.2),
      Offset(0.48, 0.8),
      Offset(0.34, 0.8),
    ],
    [Offset(0.5, 0.2), Offset(0.65, 0.2), Offset(0.96, 0.8), Offset(0.81, 0.8)],
    [Offset(0.81, 0.2), Offset(0.96, 0.2), Offset(0.65, 0.8), Offset(0.5, 0.8)],
  ];

  @override
  void paint(Canvas canvas, Size s) {
    final path = Path();
    for (final p in _polys) {
      path.addPolygon([
        for (final o in p) Offset(o.dx * s.width, o.dy * s.height),
      ], true);
    }
    canvas.drawPath(
      path,
      Paint()
        ..color = color.withValues(alpha: 0.6)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4),
    );
    canvas.drawPath(path, Paint()..color = color);
  }

  @override
  bool shouldRepaint(_NXPainter old) => old.color != color;
}
