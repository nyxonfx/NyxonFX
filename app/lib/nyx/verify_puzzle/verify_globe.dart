import 'dart:convert';
import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/widgets.dart';

/// The land of the world, 144 x 72 cells of 2.5 degrees (equirectangular,
/// north first, one bit per cell, high bit west), from Natural Earth's
/// 1:110m land polygons (public domain).
const _landBits =
    'AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAPgAAAAAAAAAAAAA'
    'AAAAAD/////gAAAAAAYAAAAAAAAAE3/f//+AB8AAAAOAAAAAAAAB6L8P//8AAgAAoAf4AYAA'
    'AAADxP+Af/8AAAADAP//YIAAAEAD/u/wP/4AADAEH///9/gAg////vt4H/wAAf8H////////'
    '9/////4+H8HAB///////////I/////8cHwHAH///////////A////+BwDgAAPv/////////8'
    'AfD//+B+AAACPn////////zAAIAf//h/AAACHv///////wOAAAAP//7/wAAPP////////wOA'
    'AAAH////wAAL/////////8AAAAAH///84AAD/////////8AAAAAD////IAAB/////////wAA'
    'AAAD///6AAAF//H//////sAAAAAD///wAAAPl///////8IAAAAAD///AAAAPEv//////MIAA'
    'AAAB///AAAAG+B//////s4AAAAAA//+AAAAH+AP/////DgAAAAAAf/8AAAAP/v//////iAAA'
    'AAAAP8EAAAAf////////gAAAAAAAP4EAAAA/////////AAAAAAAAB4AAAAA///3+H//+gAAA'
    'AAAAA4jAAAB///7/D/f4AAAAAAAAA9hQAAB///7+B8fgAAAAAAAAAPgAAAB///98B4PggAAA'
    'AAAAAB4AAAB////wAwHwwAAAAAAAAAY4AAA////YAwFwQAAAAAAAAAP/AAA////wAYEgYAAA'
    'AAAAAAB/wAAf///wAICCYAAAAAAAAAB/8AAAH//gAAPGAAAAAAAAAAD/8AAAD//AAAHOgAAA'
    'AAAAAAD//AAAD/+AAADOhAAAAAAAAAD//4AAD/8AAABmh8AAAAAAAAD//8AAB/8AAAAwAegA'
    'AAAAAAD//8AAB/8AAAAMIfAAAAAAAAB//4AAB/8AAAAAAAAAAAAAAAB//4AAB/8QAAAADkAA'
    'AAAAAAA//4AAB/8wAAAAfsAAAAAAAAAP/wAAB/5wAAAAf+AAAAAAAAAP/wAAB/xwAAAD//AA'
    'AAAAAAAP/AAAA/xgAAAH//gAAAAAAAAP+AAAA/gAAAAH//wAAAAAAAAf+AAAA/gAAAAD//wA'
    'AAAAAAAf8AAAAfAAAAAD//gAAAAAAAAf4AAAAeAAAAADw/gAAAAAAAAfwAAAAAAAAAAAAPAE'
    'AAAAAAA/gAAAAAAAAAAAAGACAAAAAAA+AAAAAAAAAAAAADAGAAAAAAA8AAAAAAAAAAAAACAI'
    'AAAAAAA8AAAAAAAAAAAAAAAQAAAAAAA8AAAAAAAAAAAAAAAAAAAAAAA4gAAAAAAAAAAAAAAA'
    'AAAAAAA4AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA'
    'AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAgAAAAAAAAAAAAAAAAAAAAAAGAAAAAAAOABBMDgAA'
    'AAAAAAAGAAAAAAT/8f////wAAAAAAAA/AAAP////9//////wAAABof//AAA////////////w'
    'AAf////8AAf////////////AAX/////ADj/////////////gAB//////Hv////////////+A'
    'EB/////////////////////4////////////////////////////////////////////////';

final Uint8List _land = base64.decode(_landBits);

/// Whether there is land at [lat], [lon] (degrees).
bool verifyGlobeLand(double lat, double lon) {
  final x = ((lon + 180) / 2.5).floor() % 144;
  final y = ((90 - lat) / 2.5).floor().clamp(0, 71);
  final byte = _land[y * 18 + (x >> 3)];
  return (byte >> (7 - (x & 7))) & 1 == 1;
}

/// The dotted globe of "Verify to connect": land in bright violet dots,
/// the sea in faint ones, lit from the top left, turned by [turn] (0..1 a
/// full turn), with a rim light and a glow around it.
class VerifyGlobePainter extends CustomPainter {
  VerifyGlobePainter({
    required this.turn,
    required this.color,
    required this.glow,
    this.flash,
  });

  final double turn;
  final Color color;
  final Color glow;

  /// A color that washes over the globe (the wrong answer's red), with
  /// its strength in its alpha.
  final Color? flash;

  /// The north pole toward the viewer, in radians.
  static const _tilt = 0.2;

  /// The dots, computed once: latitude and longitude in radians, and
  /// whether there is land.
  static final List<(double, double, bool, bool)> _dots = () {
    final dots = <(double, double, bool, bool)>[];
    const step = 2.6;
    for (var lat = -82.0; lat <= 82.0; lat += step) {
      final c = math.cos(lat * math.pi / 180);
      final n = math.max(6, (360 * c / step).round());
      for (var i = 0; i < n; i++) {
        final lon = -180 + 360 * i / n;
        dots.add((
          lat * math.pi / 180,
          lon * math.pi / 180,
          verifyGlobeLand(lat, lon),
          i.isEven,
        ));
      }
    }
    return dots;
  }();

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final r = size.shortestSide / 2 * 0.86;
    // The glow behind.
    canvas.drawCircle(
      c,
      r * 1.18,
      Paint()
        ..shader = ui.Gradient.radial(
          c,
          r * 1.2,
          [
            glow.withValues(alpha: 0.55),
            glow.withValues(alpha: 0.18),
            glow.withValues(alpha: 0),
          ],
          [0.62, 0.82, 1],
        ),
    );
    // The sphere: deep violet, lighter where the light falls.
    final light = c + Offset(-r * 0.42, -r * 0.48);
    canvas.drawCircle(
      c,
      r,
      Paint()
        ..shader = ui.Gradient.radial(
          light,
          r * 1.55,
          [
            Color.lerp(color, const Color(0xFF000000), 0.35)!,
            Color.lerp(color, const Color(0xFF07020F), 0.78)!,
            const Color(0xFF05010A),
          ],
          [0, 0.55, 1],
        ),
    );
    final rot = turn * 2 * math.pi;
    final sinT = math.sin(_tilt), cosT = math.cos(_tilt);
    // Buckets by brightness: one drawRawPoints call each.
    const buckets = 6;
    final land = List.generate(buckets, (_) => <double>[]);
    final sea = <double>[];
    var row = 0;
    double? lastLat;
    for (final (lat, lon, isLand, even) in _dots) {
      if (lat != lastLat) {
        row++;
        lastLat = lat;
      }
      final cl = math.cos(lat);
      final x = cl * math.sin(lon + rot);
      final y0 = math.sin(lat);
      final z0 = cl * math.cos(lon + rot);
      final y = y0 * cosT - z0 * sinT;
      final z = y0 * sinT + z0 * cosT;
      if (z <= 0.02) continue;
      final px = c.dx + x * r, py = c.dy - y * r;
      if (isLand) {
        // Lambert light from the top left, toward the viewer.
        final lit = (-x * 0.45 + y * 0.5 + z * 0.74).clamp(0.0, 1.0);
        final b = ((lit * 0.75 + z * 0.25) * (buckets - 1)).round().clamp(
          0,
          buckets - 1,
        );
        land[b]
          ..add(px)
          ..add(py);
      } else if (row.isEven && even) {
        sea
          ..add(px)
          ..add(py);
      }
    }
    canvas.save();
    canvas.clipPath(Path()..addOval(Rect.fromCircle(center: c, radius: r)));
    final dot = r / 74;
    canvas.drawRawPoints(
      ui.PointMode.points,
      Float32List.fromList(sea),
      Paint()
        ..color = color.withValues(alpha: 0.22)
        ..strokeWidth = dot * 1.0
        ..strokeCap = StrokeCap.round,
    );
    for (var b = 0; b < buckets; b++) {
      final t = b / (buckets - 1);
      canvas.drawRawPoints(
        ui.PointMode.points,
        Float32List.fromList(land[b]),
        Paint()
          ..color = Color.lerp(
            Color.lerp(
              color,
              const Color(0xFFFFFFFF),
              0.1,
            )!.withValues(alpha: 0.55),
            Color.lerp(color, const Color(0xFFF6EBFF), 0.7)!,
            t,
          )!
          ..strokeWidth = dot * (1.45 + 0.55 * t)
          ..strokeCap = StrokeCap.round,
      );
    }
    // The night side, darker toward the bottom right.
    canvas.drawCircle(
      c,
      r,
      Paint()
        ..shader = ui.Gradient.radial(
          light,
          r * 2.1,
          [
            const Color(0x00000000),
            const Color(0x00000000),
            const Color(0xB0040108),
          ],
          [0, 0.5, 1],
        ),
    );
    if (flash case final f?) {
      canvas.drawCircle(c, r, Paint()..color = f);
    }
    canvas.restore();
    // The rim light.
    canvas.drawCircle(
      c,
      r,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6
        ..shader = ui.Gradient.sweep(
          c,
          [
            glow.withValues(alpha: 0.9),
            color.withValues(alpha: 0.25),
            glow.withValues(alpha: 0.6),
            color.withValues(alpha: 0.2),
            glow.withValues(alpha: 0.9),
          ],
          [0, 0.3, 0.55, 0.8, 1],
        ),
    );
  }

  @override
  bool shouldRepaint(VerifyGlobePainter old) =>
      old.turn != turn ||
      old.color != color ||
      old.glow != glow ||
      old.flash != flash;
}
