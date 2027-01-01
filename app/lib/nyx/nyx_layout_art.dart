import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';

import 'nyx_layout.dart';
import 'nyx_proton_core.dart';

/// The painted art of the designed layouts: their skies, Neon Glass's
/// dotted globe and glowing ring, AMOLED Pulse's tick-mark HUD and corner
/// brackets, Dynamic Aurora's cookie-9 button and wavy ring, and the
/// stats' sparklines. Static unless an animation drives them (full effects
/// or connecting).

// ---------------------------------------------------------------- skies

/// The sky behind every page of a designed layout: Neon Glass's violet
/// haze, AMOLED Pulse's black with a radially masked 24 pt HUD grid, and
/// Dynamic Aurora's drifting bands of violet, magenta and blue. [t] (0 to
/// 1) drifts it with full effects; 0 otherwise.
class NyxLayoutSkyPainter extends CustomPainter {
  const NyxLayoutSkyPainter({
    required this.layout,
    required this.accent,
    required this.partner,
    required this.tertiary,
    required this.baseTop,
    required this.baseBottom,
    required this.amoled,
    this.t = 0,
  });

  final NyxLayout layout;
  final Color accent, partner, tertiary, baseTop, baseBottom;
  final bool amoled;
  final double t;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    canvas.drawRect(
      rect,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [baseTop, baseBottom],
        ).createShader(rect),
    );
    final k = amoled ? 0.55 : 1.0;
    void blob(Offset c, double r, Color color, double alpha) {
      final b = Rect.fromCircle(center: c, radius: r);
      canvas.drawRect(
        rect,
        Paint()
          ..shader = RadialGradient(
            colors: [
              color.withValues(alpha: alpha * k),
              color.withValues(alpha: 0),
            ],
          ).createShader(b),
      );
    }

    final w = size.width, h = size.height;
    final a = t * 2 * math.pi;
    switch (layout) {
      case NyxLayout.neonGlass:
        blob(
          Offset(w * (0.85 + 0.04 * math.sin(a)), h * 0.12),
          w * 0.8,
          accent,
          0.30,
        );
        blob(Offset(w * 0.5, h * 0.42), w * 0.75, accent, 0.16);
        blob(
          Offset(w * (0.05 + 0.04 * math.cos(a)), h * 0.88),
          w * 0.9,
          partner,
          0.18,
        );
      case NyxLayout.amoledPulse:
        blob(Offset(w * 0.5, -h * 0.02), w * 0.9, accent, 0.20);
        blob(Offset(w * 0.5, h * 0.36), w * 0.7, partner, 0.05);
        _grid(canvas, size);
      case NyxLayout.dynamicAurora:
        blob(
          Offset(w * (0.2 + 0.08 * math.sin(a)), -h * 0.02),
          w * 1.0,
          accent,
          0.42,
        );
        blob(
          Offset(w * (1.0 + 0.05 * math.cos(a)), h * 0.30),
          w * 0.85,
          partner,
          0.38,
        );
        blob(
          Offset(w * (0.1 - 0.05 * math.sin(a)), h * 0.62),
          w * 0.8,
          tertiary,
          0.16,
        );
        blob(Offset(w * 0.75, h * 1.02), w * 0.95, tertiary, 0.40);
      case NyxLayout.earthOrbit:
        // A faint cold light from the upper right and the ghost of a map.
        blob(Offset(w * 0.9, h * 0.1), w * 0.9, Colors.white, 0.045);
        blob(Offset(w * 0.1, h * 0.95), w * 0.9, partner, 0.05);
        _ghostMap(canvas, size);
      case NyxLayout.daylight:
        // Lavender into mint, a white haze at the top and a faint teal
        // light low down.
        blob(Offset(w * 0.5, h * 0.05), w * 0.9, Colors.white, 0.55);
        blob(Offset(w * 0.9, h * 0.75), w * 0.8, accent, 0.10);
        blob(Offset(w * 0.05, h * 0.45), w * 0.7, tertiary, 0.08);
      case NyxLayout.emberOrbit:
        // Black round a molten-orange glow at the middle.
        blob(Offset(w * 0.5, h * 0.42), w * 0.8, accent, 0.22);
        blob(Offset(w * 0.5, h * 0.42), w * 0.35, partner, 0.12);
        blob(Offset(w * 0.5, h * 1.02), w * 0.6, accent, 0.08);
      case NyxLayout.protonCore:
        // Charcoal under an emerald aurora and wireframe mountains, a
        // faint glow rising from the bottom bar.
        paintProtonSky(
          canvas,
          size,
          accent: accent,
          partner: partner,
          k: k,
          t: t,
        );
        blob(Offset(w * 0.5, h * 1.02), w * 0.6, accent, 0.10);
      case NyxLayout.mintShield:
        // Black, with a mint glow rising from the bottom bar.
        blob(Offset(w * 0.5, h * 1.02), w * 0.62, accent, 0.16);
        blob(Offset(w * 0.5, h * 0.36), w * 0.7, accent, 0.045);
      case NyxLayout.classic:
        break;
    }
  }

  /// Earth Orbit's sky: the continents as soft darker patches, barely
  /// there (the board's faded map).
  void _ghostMap(Canvas canvas, Size size) {
    if (amoled) return;
    final paint = Paint()
      ..color = Colors.black.withValues(alpha: 0.12)
      ..strokeCap = StrokeCap.round
      ..strokeWidth = size.width * 0.03
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6);
    final pts = <Offset>[];
    const step = 5.0;
    for (var lat = -56.0; lat <= 80; lat += step) {
      for (var lon = -170.0; lon <= 180; lon += step) {
        if (!NyxGlobePainter.isLand(lon, lat)) continue;
        // Equirectangular, the map zoomed so Eurasia fills the screen.
        final x = (lon + 20) / 160 * size.width;
        final y = (75 - lat) / 110 * size.height;
        pts.add(Offset(x, y));
      }
    }
    canvas.drawPoints(ui.PointMode.points, pts, paint);
  }

  /// The HUD grid: 24 pt squares in faint violet, fading out from the
  /// upper middle (radially masked).
  void _grid(Canvas canvas, Size size) {
    const step = 24.0;
    final center = Offset(size.width / 2, size.height * 0.34);
    final reach = size.width * 0.95;
    final mask = RadialGradient(
      colors: [
        accent.withValues(alpha: amoled ? 0.11 : 0.13),
        accent.withValues(alpha: 0),
      ],
    ).createShader(Rect.fromCircle(center: center, radius: reach));
    final paint = Paint()
      ..shader = mask
      ..strokeWidth = 0.6;
    for (var x = (center.dx % step); x < size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (var y = (center.dy % step); y < size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(NyxLayoutSkyPainter old) =>
      old.layout != layout ||
      old.accent != accent ||
      old.partner != partner ||
      old.tertiary != tertiary ||
      old.baseTop != baseTop ||
      old.baseBottom != baseBottom ||
      old.amoled != amoled ||
      old.t != t;
}

// ---------------------------------------------------------------- globe

/// The dotted world of Neon Glass: dots of land on a sphere seen from
/// above Iran's longitudes, lit at the middle and fading to the rim.
class NyxGlobePainter extends CustomPainter {
  NyxGlobePainter({
    required this.color,
    required this.glow,
    required this.spin,
    this.lit = false,
  }) : super(repaint: spin);

  final Color color;
  final Color glow;

  /// 0 to 1: one turn of the globe (40 s with full effects).
  final Animation<double> spin;
  final bool lit;

  static final List<(double, double, double)> _land = _landPoints();

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final r = size.shortestSide / 2;
    // The sphere's soft body and its rim light.
    canvas.drawCircle(
      c,
      r,
      Paint()
        ..shader = RadialGradient(
          center: const Alignment(-0.2, -0.35),
          colors: [
            glow.withValues(alpha: lit ? 0.22 : 0.14),
            glow.withValues(alpha: 0.05),
            glow.withValues(alpha: 0),
          ],
          stops: const [0, 0.7, 1],
        ).createShader(Rect.fromCircle(center: c, radius: r)),
    );
    final lon0 = (30 + spin.value * 360) * math.pi / 180;
    const tilt = 18 * math.pi / 180;
    final buckets = List.generate(4, (_) => <Offset>[]);
    for (final (lat, lon, _) in _land) {
      final l = lon - lon0;
      // Orthographic projection, tilted toward the viewer by [tilt].
      final x = math.cos(lat) * math.sin(l);
      final y0 = math.sin(lat);
      final z0 = math.cos(lat) * math.cos(l);
      final y = y0 * math.cos(tilt) - z0 * math.sin(tilt);
      final z = y0 * math.sin(tilt) + z0 * math.cos(tilt);
      if (z <= 0.02) continue;
      final b = (z * 4).clamp(0, 3.999).floor();
      buckets[b].add(Offset(c.dx + x * r, c.dy - y * r));
    }
    for (var b = 0; b < 4; b++) {
      canvas.drawPoints(
        ui.PointMode.points,
        buckets[b],
        Paint()
          ..strokeCap = StrokeCap.round
          ..strokeWidth = r * 0.013 + 0.5
          ..color = Color.lerp(
            color,
            Colors.white,
            b * 0.12,
          )!.withValues(alpha: 0.12 + 0.17 * b),
      );
    }
  }

  @override
  bool shouldRepaint(NyxGlobePainter old) =>
      old.color != color || old.glow != glow || old.lit != lit;

  /// The land of a coarse world outline, sampled every 2.6° (evenly over
  /// the sphere).
  static List<(double, double, double)> _landPoints() {
    final out = <(double, double, double)>[];
    const step = 2.6;
    for (var lat = -56.0; lat <= 82; lat += step) {
      final ring = (360 * math.cos(lat * math.pi / 180) / step).round();
      if (ring <= 0) continue;
      for (var i = 0; i < ring; i++) {
        final lon = -180 + i * 360 / ring;
        if (_isLand(lon, lat)) {
          out.add((lat * math.pi / 180, lon * math.pi / 180, 0));
        }
      }
    }
    return out;
  }

  /// Whether ([lon], [lat]) in degrees is on land (the coarse outline).
  static bool isLand(double lon, double lat) => _isLand(lon, lat);

  static bool _isLand(double lon, double lat) {
    for (final poly in _continents) {
      if (_inside(poly, lon, lat)) return true;
    }
    return false;
  }

  static bool _inside(List<double> p, double x, double y) {
    var inside = false;
    for (var i = 0, j = p.length - 2; i < p.length; j = i, i += 2) {
      final xi = p[i], yi = p[i + 1], xj = p[j], yj = p[j + 1];
      if ((yi > y) != (yj > y) &&
          x < (xj - xi) * (y - yi) / (yj - yi + 1e-9) + xi) {
        inside = !inside;
      }
    }
    return inside;
  }

  /// Rough outlines (longitude, latitude pairs) of the continents.
  static const _continents = <List<double>>[
    // Africa.
    [
      -17,
      21,
      -16,
      12,
      -8,
      5,
      5,
      5,
      9,
      4,
      10,
      -2,
      13,
      -12,
      12,
      -18,
      15,
      -27,
      18,
      -34,
      20,
      -35,
      26,
      -34,
      33,
      -26,
      35,
      -20,
      40,
      -15,
      40,
      -10,
      39,
      -5,
      42,
      0,
      51,
      12,
      43,
      12,
      38,
      18,
      33,
      28,
      32,
      31,
      25,
      32,
      20,
      31,
      10,
      34,
      10,
      37,
      0,
      36,
      -6,
      36,
      -10,
      30,
      -13,
      27,
    ],
    // Madagascar.
    [44, -25, 47, -25, 50, -16, 49, -12, 44, -17],
    // Eurasia.
    [
      -10,
      36,
      -9,
      43,
      -1,
      46,
      -4,
      48,
      2,
      51,
      8,
      54,
      9,
      57,
      5,
      59,
      6,
      63,
      14,
      67,
      22,
      70,
      30,
      70,
      40,
      68,
      55,
      69,
      70,
      73,
      80,
      73,
      100,
      77,
      115,
      73,
      130,
      72,
      140,
      72,
      160,
      70,
      170,
      69,
      180,
      66,
      177,
      62,
      163,
      60,
      157,
      51,
      143,
      59,
      138,
      54,
      140,
      48,
      132,
      43,
      129,
      35,
      127,
      40,
      122,
      40,
      121,
      31,
      118,
      24,
      110,
      21,
      108,
      16,
      109,
      12,
      105,
      9,
      103,
      1,
      100,
      4,
      98,
      10,
      98,
      16,
      94,
      17,
      92,
      22,
      87,
      21,
      80,
      15,
      78,
      8,
      73,
      18,
      70,
      22,
      67,
      25,
      58,
      25,
      60,
      22,
      57,
      18,
      52,
      16,
      44,
      12,
      43,
      15,
      39,
      22,
      35,
      28,
      34,
      31,
      36,
      35,
      28,
      36,
      27,
      40,
      23,
      39,
      22,
      37,
      19,
      40,
      16,
      38,
      12,
      44,
      8,
      44,
      3,
      43,
      -1,
      37,
      -6,
      36,
    ],
    // Great Britain and Ireland.
    [-6, 50, 2, 51, 0, 54, -3, 59, -6, 57, -10, 52],
    // Japan.
    [130, 31, 136, 34, 141, 38, 142, 44, 140, 42, 135, 36],
    // Borneo, Sumatra, Java (one block), New Guinea.
    [95, 5, 104, -6, 115, -8, 119, -4, 118, 6, 110, 2, 100, 0],
    [131, -1, 141, -3, 150, -10, 141, -9],
    // North America.
    [
      -168,
      66,
      -162,
      70,
      -150,
      71,
      -140,
      70,
      -128,
      70,
      -115,
      68,
      -95,
      72,
      -80,
      73,
      -75,
      68,
      -62,
      60,
      -55,
      52,
      -66,
      45,
      -70,
      42,
      -76,
      35,
      -81,
      31,
      -80,
      26,
      -82,
      29,
      -85,
      30,
      -90,
      29,
      -97,
      27,
      -97,
      22,
      -92,
      18,
      -87,
      21,
      -88,
      16,
      -83,
      10,
      -79,
      9,
      -85,
      12,
      -92,
      15,
      -105,
      20,
      -110,
      24,
      -115,
      30,
      -118,
      34,
      -123,
      38,
      -124,
      43,
      -124,
      48,
      -130,
      55,
      -140,
      60,
      -152,
      59,
      -165,
      55,
      -160,
      60,
      -166,
      62,
    ],
    // Greenland.
    [
      -73,
      78,
      -60,
      82,
      -30,
      83,
      -20,
      78,
      -22,
      70,
      -40,
      65,
      -50,
      62,
      -55,
      67,
      -60,
      75,
    ],
    // South America.
    [
      -80,
      9,
      -72,
      12,
      -62,
      10,
      -52,
      5,
      -50,
      0,
      -44,
      -2,
      -35,
      -6,
      -39,
      -14,
      -41,
      -22,
      -48,
      -26,
      -53,
      -34,
      -58,
      -38,
      -65,
      -41,
      -66,
      -47,
      -69,
      -52,
      -73,
      -52,
      -75,
      -46,
      -73,
      -37,
      -71,
      -28,
      -70,
      -18,
      -76,
      -14,
      -81,
      -6,
      -80,
      -1,
      -77,
      4,
    ],
    // Australia.
    [
      114,
      -22,
      114,
      -34,
      118,
      -35,
      124,
      -33,
      131,
      -31,
      137,
      -35,
      140,
      -38,
      147,
      -39,
      150,
      -37,
      153,
      -30,
      153,
      -25,
      146,
      -19,
      142,
      -11,
      136,
      -12,
      131,
      -11,
      126,
      -14,
      121,
      -19,
    ],
  ];
}

// ---------------------------------------------------------------- planet

/// Earth Orbit's planet: a dark sphere lit from the upper right, its
/// continents a shade lighter, a soft white rim of light and, while the
/// tunnel is up ([lit]), a thin atmosphere in the accent.
class NyxPlanetPainter extends CustomPainter {
  const NyxPlanetPainter({required this.accent, this.lit = false});

  final Color accent;
  final bool lit;

  static final List<(double, double, double)> _land = NyxGlobePainter._land;

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final r = size.shortestSide / 2 * 0.86;
    final ball = Rect.fromCircle(center: c, radius: r);
    // The glow beyond the rim, brightest upper right.
    final halo = Rect.fromCircle(
      center: c + Offset(r * 0.2, -r * 0.2),
      radius: r * 0.95,
    );
    canvas.drawRect(
      Offset.zero & size,
      Paint()
        ..shader = RadialGradient(
          colors: [
            Colors.white.withValues(alpha: lit ? 0.13 : 0.08),
            Colors.white.withValues(alpha: 0),
          ],
        ).createShader(halo),
    );
    // The body.
    canvas.drawCircle(
      c,
      r,
      Paint()
        ..shader = const RadialGradient(
          center: Alignment(0.42, -0.48),
          radius: 1.15,
          colors: [
            Color(0xFF59616E),
            Color(0xFF2E343E),
            Color(0xFF181C22),
            Color(0xFF0C0E12),
          ],
          stops: [0, 0.3, 0.68, 1],
        ).createShader(ball),
    );
    // The continents: soft lighter dots, lit toward the upper right.
    canvas.save();
    canvas.clipPath(Path()..addOval(ball));
    const lon0 = 40 * math.pi / 180;
    const tilt = 22 * math.pi / 180;
    const light = (0.55, 0.6, 0.58);
    final dots = List.generate(4, (_) => <Offset>[]);
    for (final (lat, lon, _) in _land) {
      final l = lon - lon0;
      final x = math.cos(lat) * math.sin(l);
      final y0 = math.sin(lat);
      final z0 = math.cos(lat) * math.cos(l);
      final y = y0 * math.cos(tilt) - z0 * math.sin(tilt);
      final z = y0 * math.sin(tilt) + z0 * math.cos(tilt);
      if (z <= 0.05) continue;
      final lam = (x * light.$1 + y * light.$2 + z * light.$3).clamp(0.0, 1.0);
      final b = (lam * 4).clamp(0, 3.999).floor();
      dots[b].add(Offset(c.dx + x * r, c.dy - y * r));
    }
    for (var b = 0; b < 4; b++) {
      canvas.drawPoints(
        ui.PointMode.points,
        dots[b],
        Paint()
          ..strokeCap = StrokeCap.round
          ..strokeWidth = r * 0.055
          ..maskFilter = MaskFilter.blur(BlurStyle.normal, r * 0.012 + 0.4)
          ..color = const Color(0xFF8E96A2).withValues(alpha: 0.05 + 0.07 * b),
      );
    }
    // The night side, lower left.
    canvas.drawCircle(
      c,
      r,
      Paint()
        ..shader = RadialGradient(
          center: const Alignment(-0.7, 0.75),
          radius: 1.1,
          colors: [
            Colors.black.withValues(alpha: 0.55),
            Colors.black.withValues(alpha: 0),
          ],
        ).createShader(ball),
    );
    canvas.restore();
    // The rim of light, upper right.
    canvas.drawCircle(
      c,
      r - 1,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = r * 0.035
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, r * 0.03)
        ..shader = SweepGradient(
          // 0 is three o'clock, clockwise: brightest at half past one.
          colors: [
            Colors.white.withValues(alpha: 0.5),
            Colors.white.withValues(alpha: 0),
            Colors.white.withValues(alpha: 0),
            Colors.white.withValues(alpha: 0.9),
            Colors.white.withValues(alpha: 0.5),
          ],
          stops: const [0, 0.1, 0.6, 0.875, 1],
        ).createShader(ball),
    );
    if (lit) {
      canvas.drawCircle(
        c,
        r + r * 0.03,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.2
          ..color = accent.withValues(alpha: 0.35),
      );
    }
  }

  @override
  bool shouldRepaint(NyxPlanetPainter old) =>
      old.accent != accent || old.lit != lit;
}

// ---------------------------------------------------------------- mint

/// Mint Shield's dotted world: land as a grid of small grey dots
/// (equirectangular), fading out from the middle.
class NyxDottedMapPainter extends CustomPainter {
  const NyxDottedMapPainter({required this.color, this.step = 7});

  final Color color;

  /// The grid's pitch in logical pixels.
  final double step;

  @override
  void paint(Canvas canvas, Size size) {
    final buckets = List.generate(4, (_) => <Offset>[]);
    final c = size.center(Offset.zero);
    final reach = size.longestSide * 0.62;
    for (var y = step / 2; y < size.height; y += step) {
      for (var x = step / 2; x < size.width; x += step) {
        // The map spans the box's width; latitudes 80 N to 56 S.
        final lon = -180 + x / size.width * 360;
        final lat = 80 - y / size.height * 136;
        if (!NyxGlobePainter.isLand(lon, lat)) continue;
        final d = ((Offset(x, y) - c).distance / reach).clamp(0.0, 1.0);
        final b = ((1 - d) * 4).clamp(0, 3.999).floor();
        buckets[b].add(Offset(x, y));
      }
    }
    for (var b = 0; b < 4; b++) {
      canvas.drawPoints(
        ui.PointMode.points,
        buckets[b],
        Paint()
          ..strokeCap = StrokeCap.round
          ..strokeWidth = step * 0.42
          ..color = color.withValues(alpha: 0.05 + 0.07 * b),
      );
    }
  }

  @override
  bool shouldRepaint(NyxDottedMapPainter old) =>
      old.color != color || old.step != step;
}

/// Mint Shield's halo: a ring of dots round the power button.
class NyxDotHaloPainter extends CustomPainter {
  const NyxDotHaloPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final r0 = size.shortestSide / 2;
    for (var ring = 0; ring < 3; ring++) {
      final r = r0 * (0.78 + ring * 0.1);
      final n = (2 * math.pi * r / 7).floor();
      final pts = [
        for (var i = 0; i < n; i++)
          c +
              Offset(
                    math.cos(i * 2 * math.pi / n),
                    math.sin(i * 2 * math.pi / n),
                  ) *
                  r,
      ];
      canvas.drawPoints(
        ui.PointMode.points,
        pts,
        Paint()
          ..strokeCap = StrokeCap.round
          ..strokeWidth = 2.2
          ..color = color.withValues(alpha: 0.22 - ring * 0.06),
      );
    }
  }

  @override
  bool shouldRepaint(NyxDotHaloPainter old) => old.color != color;
}

/// Neon Glass's power ring: a soft halo, a thin track, and a glowing arc
/// from the accent to the partner. Connected it closes all round; idle a
/// dim quarter waits; connecting, a sweep runs round (1.2 s).
class NyxGlowRingPainter extends CustomPainter {
  NyxGlowRingPainter({
    required this.accent,
    required this.partner,
    required this.on,
    required this.busy,
    required this.sweep,
  }) : super(repaint: sweep);

  final Color accent, partner;
  final bool on, busy;
  final Animation<double> sweep;

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final r = size.shortestSide / 2 - 10;
    final rect = Rect.fromCircle(center: c, radius: r);
    // Dotted ticks outside the ring, as on the board.
    final ticks = Paint()
      ..color = accent.withValues(alpha: on ? 0.55 : 0.25)
      ..strokeCap = StrokeCap.round
      ..strokeWidth = 1.6;
    final dots = <Offset>[];
    for (var i = 0; i < 72; i++) {
      final a = i / 72 * 2 * math.pi;
      dots.add(c + Offset(math.cos(a), math.sin(a)) * (r + 7));
    }
    canvas.drawPoints(ui.PointMode.points, dots, ticks);
    canvas.drawCircle(
      c,
      r,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 5
        ..color = Colors.white.withValues(alpha: 0.07),
    );
    final double start, length;
    if (busy) {
      start = sweep.value * 2 * math.pi - math.pi / 2;
      length = math.pi * 0.85;
    } else if (on) {
      start = -math.pi / 2;
      length = 2 * math.pi;
    } else {
      start = -math.pi / 2;
      length = math.pi * 0.55;
    }
    final shader = SweepGradient(
      startAngle: 0,
      endAngle: 2 * math.pi,
      colors: [accent, partner, accent],
      transform: GradientRotation(start),
    ).createShader(rect);
    // Its glow: a wide blurred copy (one mask filter, cached by the
    // layer above), then the arc itself.
    canvas.drawArc(
      rect,
      start,
      length,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 14
        ..strokeCap = StrokeCap.round
        ..shader = shader
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, on ? 10 : 6)
        ..color = Colors.white.withValues(alpha: on || busy ? 0.9 : 0.4),
    );
    canvas.drawArc(
      rect,
      start,
      length,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 5
        ..strokeCap = StrokeCap.round
        ..shader = shader,
    );
  }

  @override
  bool shouldRepaint(NyxGlowRingPainter old) =>
      old.accent != accent ||
      old.partner != partner ||
      old.on != on ||
      old.busy != busy;
}

// ---------------------------------------------------------------- pulse

/// AMOLED Pulse's HUD: an outer ring of 180 tick marks and an inner one of
/// 120, lit by [load] (0 to 1) in the accent turning to the partner, thin
/// guide circles and cross marks. Connecting, a lit sweep runs round.
class NyxPulseHudPainter extends CustomPainter {
  NyxPulseHudPainter({
    required this.accent,
    required this.partner,
    required this.load,
    required this.on,
    required this.busy,
    required this.sweep,
    this.shadow = false,
  }) : super(repaint: sweep);

  final Color accent, partner;
  final double load;
  final bool on, busy;
  final Animation<double> sweep;

  /// A dim copy for the ring's depth (drawn under it, a little lower).
  final bool shadow;

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final r = size.shortestSide / 2;
    if (shadow) {
      for (final (rr, n, len) in [
        (r * 0.985, 180, r * 0.07),
        (r * 0.79, 120, r * 0.05),
      ]) {
        _ticks(
          canvas,
          c,
          rr,
          n,
          len,
          (_) => partner.withValues(alpha: 0.16),
          1.4,
        );
      }
      return;
    }
    final head = busy ? sweep.value : null;
    Color tick(double f, double lit) {
      if (head != null) {
        final d = (head - f) % 1.0;
        if (d < 0.22) {
          return Color.lerp(
            partner,
            accent,
            d / 0.22,
          )!.withValues(alpha: 1 - d / 0.22 * 0.7);
        }
        return accent.withValues(alpha: 0.16);
      }
      if (f <= lit) {
        return Color.lerp(
          accent,
          partner,
          f / (lit == 0 ? 1 : lit),
        )!.withValues(alpha: on ? 0.95 : 0.5);
      }
      return accent.withValues(alpha: 0.16);
    }

    final outerLit = on ? load.clamp(0.08, 1.0) : 0.0;
    final innerLit = on ? (load * 0.7 + 0.2).clamp(0.0, 1.0) : 0.0;
    _ticks(
      canvas,
      c,
      r * 0.985,
      180,
      r * 0.07,
      (f) => tick(f, outerLit),
      1.3,
      major: 15,
    );
    _ticks(canvas, c, r * 0.79, 120, r * 0.05, (f) => tick(f, innerLit), 1.1);
    final guide = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.8
      ..color = accent.withValues(alpha: 0.28);
    canvas.drawCircle(c, r * 0.87, guide);
    canvas.drawCircle(
      c,
      r * 0.66,
      guide..color = accent.withValues(alpha: 0.18),
    );
    // The cross marks at the four points.
    final cross = Paint()
      ..strokeWidth = 1
      ..color = accent.withValues(alpha: 0.5);
    for (var i = 0; i < 4; i++) {
      final a = i * math.pi / 2;
      final d = Offset(math.cos(a), math.sin(a));
      canvas.drawLine(c + d * r * 0.62, c + d * r * 0.68, cross);
    }
    // A lit arc on the guide where the load is.
    if (on || busy) {
      final rect = Rect.fromCircle(center: c, radius: r * 0.87);
      canvas.drawArc(
        rect,
        -math.pi / 2,
        2 * math.pi * (busy ? 0.25 : outerLit),
        false,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.2
          ..color = partner.withValues(alpha: 0.75)
          ..maskFilter = const MaskFilter.blur(BlurStyle.solid, 2),
      );
    }
  }

  void _ticks(
    Canvas canvas,
    Offset c,
    double r,
    int n,
    double len,
    Color Function(double f) color,
    double width, {
    int major = 0,
  }) {
    for (var i = 0; i < n; i++) {
      final f = i / n;
      final a = f * 2 * math.pi - math.pi / 2;
      final d = Offset(math.cos(a), math.sin(a));
      final long = major > 0 && i % major == 0;
      canvas.drawLine(
        c + d * (r - (long ? len * 1.5 : len)),
        c + d * r,
        Paint()
          ..strokeWidth = long ? width * 1.4 : width
          ..color = color(f),
      );
    }
  }

  @override
  bool shouldRepaint(NyxPulseHudPainter old) =>
      old.accent != accent ||
      old.partner != partner ||
      old.load != load ||
      old.on != on ||
      old.busy != busy ||
      old.shadow != shadow;
}

/// AMOLED Pulse's corner brackets: four thin L marks in [color] with a
/// soft glow (1.5 px), at the corners of the box.
class NyxCornerBracketsPainter extends CustomPainter {
  const NyxCornerBracketsPainter({
    required this.color,
    this.length = 14,
    this.inset = 0,
    this.glow = true,
  });

  final Color color;
  final double length;
  final double inset;
  final bool glow;

  @override
  void paint(Canvas canvas, Size size) {
    final r = (Offset.zero & size).deflate(inset);
    final path = Path();
    final l = math.min(length, r.shortestSide / 3);
    for (final (p, dx, dy) in [
      (r.topLeft, 1.0, 1.0),
      (r.topRight, -1.0, 1.0),
      (r.bottomLeft, 1.0, -1.0),
      (r.bottomRight, -1.0, -1.0),
    ]) {
      path
        ..moveTo(p.dx, p.dy + dy * l)
        ..lineTo(p.dx, p.dy)
        ..lineTo(p.dx + dx * l, p.dy);
    }
    if (glow) {
      canvas.drawPath(
        path,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 4
          ..color = color.withValues(alpha: 0.45)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3),
      );
    }
    canvas.drawPath(
      path,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5
        ..color = color,
    );
  }

  @override
  bool shouldRepaint(NyxCornerBracketsPainter old) =>
      old.color != color ||
      old.length != length ||
      old.inset != inset ||
      old.glow != glow;
}

// ---------------------------------------------------------------- aurora

/// Material You's cookie-9: a disc with nine soft scallops.
Path cookiePath(Offset c, double r, {int lobes = 9, double depth = 0.075}) {
  final path = Path();
  const n = 180;
  for (var i = 0; i <= n; i++) {
    final a = i / n * 2 * math.pi - math.pi / 2;
    final rr = r * (1 - depth + depth * math.cos(lobes * a));
    final p = c + Offset(math.cos(a), math.sin(a)) * rr;
    if (i == 0) {
      path.moveTo(p.dx, p.dy);
    } else {
      path.lineTo(p.dx, p.dy);
    }
  }
  return path..close();
}

/// Dynamic Aurora's power: the cookie-9 in the aurora's colors (tonal
/// when idle) inside an M3 expressive wavy ring. Connecting, the wave
/// travels round.
class NyxCookiePainter extends CustomPainter {
  NyxCookiePainter({
    required this.accent,
    required this.partner,
    required this.tertiary,
    required this.on,
    required this.busy,
    required this.phase,
  }) : super(repaint: phase);

  final Color accent, partner, tertiary;
  final bool on, busy;
  final Animation<double> phase;

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final r = size.shortestSide / 2;
    final lit = on || busy;
    // The wavy ring.
    final ringR = r * 0.9;
    final wave = Path();
    final ph = phase.value * 2 * math.pi;
    const n = 240;
    final amp = lit ? r * 0.035 : r * 0.012;
    for (var i = 0; i <= n; i++) {
      final a = i / n * 2 * math.pi - math.pi / 2;
      final rr = ringR + amp * math.sin(14 * a + ph);
      final p = c + Offset(math.cos(a), math.sin(a)) * rr;
      if (i == 0) {
        wave.moveTo(p.dx, p.dy);
      } else {
        wave.lineTo(p.dx, p.dy);
      }
    }
    final ringRect = Rect.fromCircle(center: c, radius: ringR);
    canvas.drawPath(
      wave,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = lit ? 4.5 : 2
        ..strokeCap = StrokeCap.round
        ..shader = SweepGradient(
          colors: lit
              ? [accent, partner, tertiary, accent]
              : [
                  accent.withValues(alpha: 0.35),
                  accent.withValues(alpha: 0.15),
                  accent.withValues(alpha: 0.35),
                ],
          transform: GradientRotation(busy ? ph : 0),
        ).createShader(ringRect),
    );
    // The cookie, with a drop of its own glow.
    final cookie = cookiePath(c, r * 0.72);
    if (lit) {
      canvas.drawPath(
        cookie,
        Paint()
          ..color = partner.withValues(alpha: 0.45)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 18),
      );
    }
    final body = Rect.fromCircle(center: c, radius: r * 0.72);
    canvas.drawPath(
      cookie,
      Paint()
        ..shader =
            (lit
                    ? RadialGradient(
                        center: const Alignment(-0.3, -0.4),
                        radius: 1.1,
                        colors: [
                          Color.lerp(accent, Colors.white, 0.55)!,
                          accent,
                          partner,
                        ],
                        stops: const [0, 0.55, 1],
                      )
                    : RadialGradient(
                        center: const Alignment(-0.3, -0.4),
                        radius: 1.1,
                        colors: [
                          Color.lerp(const Color(0xFF2A2236), accent, 0.16)!,
                          Color.lerp(const Color(0xFF15121C), accent, 0.08)!,
                        ],
                      ))
                .createShader(body),
    );
    canvas.drawPath(
      cookie,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1
        ..color = Colors.white.withValues(alpha: lit ? 0.35 : 0.08),
    );
  }

  @override
  bool shouldRepaint(NyxCookiePainter old) =>
      old.accent != accent ||
      old.partner != partner ||
      old.tertiary != tertiary ||
      old.on != on ||
      old.busy != busy;
}

// ---------------------------------------------------------------- stats

/// A stat's sparkline: [values] (any scale) as a smooth line in [color]
/// with a faint fill under it; bars for AMOLED Pulse ([bars]). A flat
/// dotted base when there is nothing yet.
class NyxSparklinePainter extends CustomPainter {
  const NyxSparklinePainter({
    required this.values,
    required this.color,
    this.partner,
    this.bars = false,
  });

  final List<double> values;
  final Color color;
  final Color? partner;
  final bool bars;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final peak = values.fold<double>(0, math.max);
    if ((bars ? values.isEmpty : values.length < 2) || peak <= 0) {
      final dots = <Offset>[
        for (var x = 1.0; x < size.width; x += 4) Offset(x, size.height - 1.5),
      ];
      canvas.drawPoints(
        ui.PointMode.points,
        dots,
        Paint()
          ..strokeWidth = 1.4
          ..strokeCap = StrokeCap.round
          ..color = color.withValues(alpha: 0.35),
      );
      return;
    }
    if (bars) {
      // A segmented meter: a fixed row of thin bars, the newest at the
      // end; slots without a reading yet stay as dim stubs.
      const n = 18;
      final w = size.width / n;
      final start = n - values.length.clamp(0, n);
      final shown = values.length > n
          ? values.sublist(values.length - n)
          : values;
      for (var i = 0; i < n; i++) {
        final k = i - start;
        final v = k >= 0 ? shown[k] / peak : 0.0;
        final h = math.max(1.5, v * size.height);
        canvas.drawRect(
          Rect.fromLTWH(i * w + w * 0.2, size.height - h, w * 0.6, h),
          Paint()
            ..color = k >= 0
                ? Color.lerp(
                    color,
                    partner ?? color,
                    i / n,
                  )!.withValues(alpha: 0.5 + 0.5 * i / n)
                : color.withValues(alpha: 0.18),
        );
      }
      return;
    }
    final pts = [
      for (var i = 0; i < values.length; i++)
        Offset(
          i / (values.length - 1) * size.width,
          size.height - 1 - values[i] / peak * (size.height - 3),
        ),
    ];
    final line = Path()..moveTo(pts.first.dx, pts.first.dy);
    for (var i = 1; i < pts.length; i++) {
      final a = pts[i - 1], b = pts[i];
      final m = (a.dx + b.dx) / 2;
      line.cubicTo(m, a.dy, m, b.dy, b.dx, b.dy);
    }
    final fill = Path.from(line)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(
      fill,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [color.withValues(alpha: 0.3), color.withValues(alpha: 0)],
        ).createShader(rect),
    );
    canvas.drawPath(
      line,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6
        ..strokeCap = StrokeCap.round
        ..shader = LinearGradient(
          colors: [color.withValues(alpha: 0.6), partner ?? color],
        ).createShader(rect),
    );
  }

  @override
  bool shouldRepaint(NyxSparklinePainter old) =>
      old.color != color ||
      old.partner != partner ||
      old.bars != bars ||
      !_same(old.values, values);

  static bool _same(List<double> a, List<double> b) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }
}
