import 'dart:ui' as ui;

import 'package:flutter/widgets.dart';

/// The jigsaw piece of "Verify to connect", in a box of [size]: a knob out
/// at the top and the right, one in at the bottom and the left, so the
/// pieces read as fitting together. The square body is [verifyPieceBody].
Path verifyPiecePath(Size size) {
  final k = verifyPieceKnob(size);
  final body = verifyPieceBody(size);
  final l = body.left, t = body.top, r = body.right, b = body.bottom;
  final cx = body.center.dx, cy = body.center.dy;
  final n = k * 0.55;
  final arc = Radius.circular(n * 1.15);
  final corner = k * 0.35;
  return Path()
    ..moveTo(l + corner, t)
    ..lineTo(cx - n, t)
    ..arcToPoint(Offset(cx + n, t), radius: arc, largeArc: true)
    ..lineTo(r - corner, t)
    ..quadraticBezierTo(r, t, r, t + corner)
    ..lineTo(r, cy - n)
    ..arcToPoint(Offset(r, cy + n), radius: arc, largeArc: true)
    ..lineTo(r, b - corner)
    ..quadraticBezierTo(r, b, r - corner, b)
    ..lineTo(cx + n, b)
    ..arcToPoint(
      Offset(cx - n, b),
      radius: arc,
      largeArc: true,
      clockwise: false,
    )
    ..lineTo(l + corner, b)
    ..quadraticBezierTo(l, b, l, b - corner)
    ..lineTo(l, cy + n)
    ..arcToPoint(
      Offset(l, cy - n),
      radius: arc,
      largeArc: true,
      clockwise: false,
    )
    ..lineTo(l, t + corner)
    ..quadraticBezierTo(l, t, l + corner, t)
    ..close();
}

/// How far the knobs stand out of the body.
double verifyPieceKnob(Size size) => size.shortestSide * 0.2;

/// The square body of the piece, where its letter sits.
Rect verifyPieceBody(Size size) {
  final k = verifyPieceKnob(size);
  return Rect.fromLTRB(0, k, size.width - k, size.height);
}

/// A piece: a raised violet jigsaw tile ([solid]), or the glowing outline
/// of the gap it fits ([solid] false).
class VerifyPiecePainter extends CustomPainter {
  VerifyPiecePainter({
    required this.color,
    required this.glow,
    this.solid = true,
    this.lift = 0,
    this.strength = 1,
  });

  final Color color;
  final Color glow;
  final bool solid;

  /// 0 resting, 1 picked up: a deeper shadow and a brighter glow.
  final double lift;

  /// The outline's glow, 0..1 (a pulse on the gap).
  final double strength;

  @override
  void paint(Canvas canvas, Size size) {
    final path = verifyPiecePath(size);
    final bounds = path.getBounds();
    if (solid) {
      // The shadow below and the glow around.
      canvas.drawPath(
        path.shift(Offset(0, 3 + 5 * lift)),
        Paint()
          ..color = const Color(0xFF000000).withValues(alpha: 0.55)
          ..maskFilter = MaskFilter.blur(BlurStyle.normal, 4 + 4 * lift),
      );
      canvas.drawPath(
        path,
        Paint()
          ..color = glow.withValues(alpha: 0.35 + 0.35 * lift)
          ..maskFilter = MaskFilter.blur(BlurStyle.normal, 8 + 6 * lift),
      );
      // The body, lit from the top left.
      canvas.drawPath(
        path,
        Paint()
          ..shader = ui.Gradient.linear(
            bounds.topLeft,
            bounds.bottomRight,
            [
              Color.lerp(color, const Color(0xFFFFFFFF), 0.35)!,
              color,
              Color.lerp(color, const Color(0xFF12002E), 0.55)!,
            ],
            [0, 0.45, 1],
          ),
      );
      // The bevel: a light edge above, a dark one below.
      canvas.save();
      canvas.clipPath(path);
      canvas.drawPath(
        path.shift(const Offset(1.4, 1.8)),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 3
          ..color = const Color(0xFFFFFFFF).withValues(alpha: 0.35)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 1.2),
      );
      canvas.drawPath(
        path.shift(const Offset(-1.4, -2)),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 3
          ..color = const Color(0xFF14002E).withValues(alpha: 0.55)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 1.2),
      );
      canvas.restore();
      canvas.drawPath(
        path,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1
          ..color = Color.lerp(
            color,
            const Color(0xFFFFFFFF),
            0.5,
          )!.withValues(alpha: 0.8),
      );
    } else {
      // The gap: a dark well with a glowing outline.
      canvas.drawPath(
        path,
        Paint()..color = const Color(0xFF07020F).withValues(alpha: 0.82),
      );
      canvas.drawPath(
        path,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 5
          ..color = glow.withValues(alpha: 0.25 + 0.4 * strength)
          ..maskFilter = MaskFilter.blur(BlurStyle.normal, 4 + 5 * strength),
      );
      canvas.drawPath(
        path,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2
          ..strokeJoin = StrokeJoin.round
          ..color = Color.lerp(color, const Color(0xFFFFFFFF), 0.3)!,
      );
    }
  }

  @override
  bool shouldRepaint(VerifyPiecePainter old) =>
      old.color != color ||
      old.glow != glow ||
      old.solid != solid ||
      old.lift != lift ||
      old.strength != strength;
}
