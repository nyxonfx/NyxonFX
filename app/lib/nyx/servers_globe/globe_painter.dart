import 'dart:convert';
import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' show PointMode;

import 'package:flutter/foundation.dart' show immutable;
import 'package:flutter/rendering.dart';

import 'globe_data.dart';

/// The globe's colors: the reference's violet, a magenta glow and the
/// green of the arcs.
abstract final class GlobeColors {
  static const violet = Color(0xFF8B3DFF);
  static const lilac = Color(0xFFA95BFF);
  static const magenta = Color(0xFFD24BFF);
  static const deep = Color(0xFF14062E);
  static const night = Color(0xFF0A0418);
  static const arc = Color(0xFF39FF88);
}

/// The land dots as unit vectors (x, y, z per dot), decoded once.
final Float32List globeLand = _decodeLand();

Float32List _decodeLand() {
  final bytes = base64.decode(globeLandDots);
  final data = ByteData.sublistView(bytes);
  final n = bytes.length ~/ 4;
  final out = Float32List(n * 3);
  for (var i = 0; i < n; i++) {
    final lat = data.getUint16(i * 4, Endian.little) / 10 - 90;
    final lon = data.getUint16(i * 4 + 2, Endian.little) / 10 - 180;
    final v = latLonToVector(lat, lon);
    out[i * 3] = v.$1;
    out[i * 3 + 1] = v.$2;
    out[i * 3 + 2] = v.$3;
  }
  return out;
}

/// A place on the unit sphere: x toward lon 90°E, y toward the north pole,
/// z toward lon 0° on the equator.
(double, double, double) latLonToVector(double lat, double lon) {
  final la = lat * math.pi / 180, lo = lon * math.pi / 180;
  return (
    math.cos(la) * math.sin(lo),
    math.sin(la),
    math.cos(la) * math.cos(lo),
  );
}

/// How the globe is turned: the place at its center.
@immutable
class GlobeView {
  const GlobeView({required this.lat, required this.lon});

  final double lat;
  final double lon;

  /// [v] turned so the view's center faces the viewer: x right, y up, z
  /// toward the viewer (z > 0 is the front half).
  (double, double, double) turn((double, double, double) v) {
    final lo = -lon * math.pi / 180, la = lat * math.pi / 180;
    // Around the pole by -lon, then around x by lat.
    final x1 = v.$1 * math.cos(lo) + v.$3 * math.sin(lo);
    final z1 = -v.$1 * math.sin(lo) + v.$3 * math.cos(lo);
    final y2 = v.$2 * math.cos(la) - z1 * math.sin(la);
    final z2 = v.$2 * math.sin(la) + z1 * math.cos(la);
    return (x1, y2, z2);
  }

  /// Where [lat], [lon] is on a globe of [radius] around [center], and
  /// how far it faces the viewer (-1 to 1).
  (Offset, double) project(
    double lat,
    double lon,
    Offset center,
    double radius,
  ) {
    final t = turn(latLonToVector(lat, lon));
    return (center + Offset(t.$1 * radius, -t.$2 * radius), t.$3);
  }

  static GlobeView lerp(GlobeView a, GlobeView b, double t) {
    var d = (b.lon - a.lon) % 360;
    if (d > 180) d -= 360;
    return GlobeView(lat: a.lat + (b.lat - a.lat) * t, lon: a.lon + d * t);
  }
}

/// Unit vectors of a twice-split icosahedron's faces, for the low-poly
/// shading of the sphere.
final List<List<(double, double, double)>> _facets = _icosphere(2);

List<List<(double, double, double)>> _icosphere(int splits) {
  const p = 1.618033988749895;
  (double, double, double) norm(double x, double y, double z) {
    final l = math.sqrt(x * x + y * y + z * z);
    return (x / l, y / l, z / l);
  }

  final v = [
    norm(-1, p, 0),
    norm(1, p, 0),
    norm(-1, -p, 0),
    norm(1, -p, 0),
    norm(0, -1, p),
    norm(0, 1, p),
    norm(0, -1, -p),
    norm(0, 1, -p),
    norm(p, 0, -1),
    norm(p, 0, 1),
    norm(-p, 0, -1),
    norm(-p, 0, 1),
  ];
  const f = [
    [0, 11, 5],
    [0, 5, 1],
    [0, 1, 7],
    [0, 7, 10],
    [0, 10, 11],
    [1, 5, 9],
    [5, 11, 4],
    [11, 10, 2],
    [10, 7, 6],
    [7, 1, 8],
    [3, 9, 4],
    [3, 4, 2],
    [3, 2, 6],
    [3, 6, 8],
    [3, 8, 9],
    [4, 9, 5],
    [2, 4, 11],
    [6, 2, 10],
    [8, 6, 7],
    [9, 8, 1],
  ];
  var faces = [
    for (final t in f) [v[t[0]], v[t[1]], v[t[2]]],
  ];
  (double, double, double) mid(
    (double, double, double) a,
    (double, double, double) b,
  ) => norm(a.$1 + b.$1, a.$2 + b.$2, a.$3 + b.$3);
  for (var i = 0; i < splits; i++) {
    faces = [
      for (final t in faces) ...[
        [t[0], mid(t[0], t[1]), mid(t[2], t[0])],
        [t[1], mid(t[1], t[2]), mid(t[0], t[1])],
        [t[2], mid(t[2], t[0]), mid(t[1], t[2])],
        [mid(t[0], t[1]), mid(t[1], t[2]), mid(t[2], t[0])],
      ],
    ];
  }
  return faces;
}

/// One arc of the globe: from the chosen country to another.
@immutable
class GlobeArc {
  const GlobeArc(this.from, this.to);

  final (double, double) from;
  final (double, double) to;
}

/// The dotted, low-poly globe with its glow and the arcs. [pulse] (0 to 1,
/// repeating) moves a light along each arc; null draws none.
class GlobePainter extends CustomPainter {
  GlobePainter({
    required this.view,
    required this.arcs,
    this.pulse,
    this.accent = GlobeColors.violet,
    super.repaint,
  });

  final GlobeView view;
  final List<GlobeArc> arcs;
  final double? pulse;
  final Color accent;

  /// The globe's center and radius in [size].
  static (Offset, double) frame(Size size) {
    final r = math.min(size.width * 0.4, size.height * 0.46);
    return (Offset(size.width / 2, size.height * 0.5), r);
  }

  @override
  void paint(Canvas canvas, Size size) {
    final (c, r) = frame(size);
    if (r <= 4) return;
    final light = Color.lerp(accent, const Color(0xFFFFFFFF), 0.18)!;

    // The halo behind it: violet, warmer toward magenta at the edge.
    canvas.drawCircle(
      c,
      r * 1.02,
      Paint()
        ..color = GlobeColors.magenta.withValues(alpha: 0.38)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, r * 0.16),
    );
    canvas.drawCircle(
      c,
      r * 1.35,
      Paint()
        ..shader = RadialGradient(
          colors: [accent.withValues(alpha: 0.28), accent.withValues(alpha: 0)],
        ).createShader(Rect.fromCircle(center: c, radius: r * 1.35)),
    );

    // The sphere: lit from the top left.
    final sphere = Rect.fromCircle(center: c, radius: r);
    canvas.drawCircle(
      c,
      r,
      Paint()
        ..shader = RadialGradient(
          center: const Alignment(-0.35, -0.45),
          radius: 1.05,
          colors: [
            Color.lerp(accent, GlobeColors.deep, 0.3)!,
            Color.lerp(accent, GlobeColors.deep, 0.68)!,
            GlobeColors.deep,
            GlobeColors.night,
          ],
          stops: const [0, 0.42, 0.8, 1],
        ).createShader(sphere),
    );

    canvas.save();
    canvas.clipPath(Path()..addOval(sphere));

    // Low-poly facets: each front face a little lighter or darker, as
    // the light and a fixed jitter say.
    final facet = Paint()..style = PaintingStyle.fill;
    final edge = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.5
      ..color = light.withValues(alpha: 0.07);
    for (var i = 0; i < _facets.length; i++) {
      final f = _facets[i];
      final a = view.turn(f[0]), b = view.turn(f[1]), d = view.turn(f[2]);
      final z = (a.$3 + b.$3 + d.$3) / 3;
      if (z <= 0) continue;
      final nx = (a.$1 + b.$1 + d.$1) / 3, ny = (a.$2 + b.$2 + d.$2) / 3;
      final lit = (-nx * 0.45 + ny * 0.55 + z * 0.7).clamp(0.0, 1.0);
      final jitter = ((i * 7919) % 13) / 13 - 0.5;
      final alpha = (0.04 + 0.1 * lit + 0.06 * jitter).clamp(0.0, 0.25);
      final path = Path()
        ..moveTo(c.dx + a.$1 * r, c.dy - a.$2 * r)
        ..lineTo(c.dx + b.$1 * r, c.dy - b.$2 * r)
        ..lineTo(c.dx + d.$1 * r, c.dy - d.$2 * r)
        ..close();
      canvas.drawPath(
        path,
        facet
          ..color = (jitter > 0 ? light : GlobeColors.night).withValues(
            alpha: jitter > 0 ? alpha : alpha * 1.6,
          ),
      );
      canvas.drawPath(path, edge);
    }

    // The land: dots, brighter toward the middle, in a few passes.
    const buckets = 4;
    final points = List.generate(buckets, (_) => <double>[]);
    final land = globeLand;
    for (var i = 0; i < land.length; i += 3) {
      final t = view.turn((land[i], land[i + 1], land[i + 2]));
      if (t.$3 <= 0.02) continue;
      final k = math.min(buckets - 1, (t.$3 * buckets).floor());
      points[k]
        ..add(c.dx + t.$1 * r)
        ..add(c.dy - t.$2 * r);
    }
    final dot = Paint()
      ..strokeCap = StrokeCap.round
      ..strokeWidth = math.max(1.2, r * 0.0125);
    final dotColor = Color.lerp(light, const Color(0xFFFFFFFF), 0.25)!;
    for (var k = 0; k < buckets; k++) {
      if (points[k].isEmpty) continue;
      canvas.drawRawPoints(
        PointMode.points,
        Float32List.fromList(points[k]),
        dot..color = dotColor.withValues(alpha: 0.28 + 0.6 * (k + 1) / buckets),
      );
    }

    // The rim: a thin light along the top left, dark along the bottom.
    canvas.drawCircle(
      c,
      r,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = r * 0.09
        ..shader = RadialGradient(
          colors: [
            GlobeColors.night.withValues(alpha: 0),
            GlobeColors.night.withValues(alpha: 0.55),
          ],
          stops: const [0.82, 1],
        ).createShader(sphere),
    );
    canvas.restore();
    canvas.drawArc(
      sphere.deflate(0.5),
      math.pi * 1.05,
      math.pi * 0.7,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.4
        ..color = GlobeColors.magenta.withValues(alpha: 0.55)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 1.5),
    );

    _paintArcs(canvas, c, r);
  }

  void _paintArcs(Canvas canvas, Offset c, double r) {
    final glow = Paint()
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = 4
      ..color = GlobeColors.arc.withValues(alpha: 0.32)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 2.5);
    final core = Paint()
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = 1.3
      ..color = GlobeColors.arc.withValues(alpha: 0.9);
    final spark = Paint()
      ..color = const Color(0xFFE6FFF0)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 1.5);
    for (final (n, arc) in arcs.indexed) {
      final a = latLonToVector(arc.from.$1, arc.from.$2);
      final b = latLonToVector(arc.to.$1, arc.to.$2);
      final dotAB = (a.$1 * b.$1 + a.$2 * b.$2 + a.$3 * b.$3).clamp(-1.0, 1.0);
      final omega = math.acos(dotAB);
      if (omega < 1e-3) continue;
      final lift = 0.1 + 0.2 * omega / math.pi;
      const steps = 40;
      final pts = <(Offset, bool)>[];
      for (var i = 0; i <= steps; i++) {
        final t = i / steps;
        final s0 = math.sin((1 - t) * omega) / math.sin(omega);
        final s1 = math.sin(t * omega) / math.sin(omega);
        final h = 1 + lift * math.sin(math.pi * t);
        final v = (
          (a.$1 * s0 + b.$1 * s1) * h,
          (a.$2 * s0 + b.$2 * s1) * h,
          (a.$3 * s0 + b.$3 * s1) * h,
        );
        final p = view.turn(v);
        final o = Offset(c.dx + p.$1 * r, c.dy - p.$2 * r);
        // Seen: in front, or beside the sphere's disk.
        final seen = p.$3 > 0 || (o - c).distance > r;
        pts.add((o, seen));
      }
      final path = Path();
      var open = false;
      for (final (o, seen) in pts) {
        if (!seen) {
          open = false;
          continue;
        }
        if (open) {
          path.lineTo(o.dx, o.dy);
        } else {
          path.moveTo(o.dx, o.dy);
          open = true;
        }
      }
      canvas.drawPath(path, glow);
      canvas.drawPath(path, core);
      final p = pulse;
      if (p != null) {
        final t = (p + n * 0.137) % 1;
        final (o, seen) = pts[(t * steps).round()];
        if (seen) canvas.drawCircle(o, 2.2, spark);
      }
    }
  }

  @override
  bool shouldRepaint(GlobePainter old) =>
      old.view.lat != view.lat ||
      old.view.lon != view.lon ||
      old.pulse != pulse ||
      old.accent != accent ||
      !identical(old.arcs, arcs);
}
