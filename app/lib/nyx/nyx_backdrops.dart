import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import 'nyx_theme.dart';

/// The page behind everything in the NX themes: a charcoal matte base,
/// a fine diagonal texture and two soft glows (the accent at the top, its
/// partner low on the side). Static: [t] moves the glows a little only
/// with full effects; the Lite look paints it once.
class NyxSkyPainter extends CustomPainter {
  NyxSkyPainter({
    required this.backdrop,
    required this.accent,
    required this.partner,
    required this.amoled,
    required this.t,
    this.baseTop = const Color(0xFF1B2225),
    this.baseBottom = const Color(0xFF0C1012),
  });

  final NyxBackdrop backdrop;
  final Color accent;
  final Color partner;
  final bool amoled;
  final double t;
  final Color baseTop;
  final Color baseBottom;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    canvas.drawRect(
      rect,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: amoled
              ? const [Colors.black, Colors.black]
              : [baseTop, baseBottom],
        ).createShader(rect),
    );
    // The fine diagonal texture of matte cards.
    final line = Paint()
      ..color = Colors.white.withValues(alpha: 0.022)
      ..strokeWidth = 1;
    const step = 7.0;
    for (var x = -size.height; x < size.width; x += step) {
      canvas.drawLine(Offset(x, size.height), Offset(x + size.height, 0), line);
    }
    // Two broad hatch bands at the top corners, as in the kit.
    final band = Paint()
      ..color = Colors.white.withValues(alpha: 0.018)
      ..strokeWidth = 5;
    for (var i = 0; i < 9; i++) {
      final x = size.width * 0.55 + i * 16.0;
      canvas.drawLine(Offset(x, 0), Offset(x - 70, 70), band);
      final y = 60 + i * 16.0;
      canvas.drawLine(Offset(0, y), Offset(60, y - 60), band);
    }
    final a = t * 2 * math.pi;
    void glow(Offset c, double r, Color color, double alpha) {
      canvas.drawCircle(
        c,
        r,
        Paint()
          ..shader = RadialGradient(
            colors: [
              color.withValues(alpha: alpha),
              color.withValues(alpha: 0),
            ],
          ).createShader(Rect.fromCircle(center: c, radius: r)),
      );
    }

    glow(
      Offset(size.width * (0.5 + 0.05 * math.sin(a)), size.height * 0.28),
      size.width * 0.75,
      accent,
      amoled ? 0.05 : 0.08,
    );
    glow(
      Offset(size.width * 0.05, size.height * (0.92 + 0.02 * math.cos(a))),
      size.width * 0.7,
      partner,
      amoled ? 0.04 : 0.07,
    );
  }

  @override
  bool shouldRepaint(NyxSkyPainter old) =>
      old.t != t ||
      old.accent != accent ||
      old.partner != partner ||
      old.baseTop != baseTop ||
      old.baseBottom != baseBottom ||
      old.amoled != amoled;
}
