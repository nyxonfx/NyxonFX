part of 'nyx_layout_home.dart';

// ------------------------------------------------------------ Ember Orbit

extension _EmberHero on NyxLayoutHero {
  /// Ember Orbit: a small glass card of the speeds with their sparklines
  /// and the delay; the molten orb in three orbits with up to six servers
  /// as hexagon badges on a constellation ring round it (a tap picks one);
  /// the connected time, the quick toggles, Smart Activate, the feature
  /// strip and the list of places.
  Widget _emberHero(
    BuildContext context,
    AppLocalizations l,
    NyxSpec spec,
    _HeroParts parts,
  ) {
    final nodes = locations.where((c) => c.country != null).take(6).toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 6),
        Center(
          child: _EmberStatsCard(
            spec: spec,
            down: on ? downRate : null,
            up: on ? upRate : null,
            ping: on ? pingMs : null,
          ),
        ),
        const SizedBox(height: 8),
        LayoutBuilder(
          builder: (context, box) => _EmberConstellation(
            spec: spec,
            width: box.maxWidth,
            power: parts.power,
            nodes: nodes,
          ),
        ),
        if (on) ...[
          const SizedBox(height: 4),
          Center(
            child: FittedBox(fit: BoxFit.scaleDown, child: parts.clock),
          ),
        ],
        ?footer,
        const SizedBox(height: 14),
        parts.chips,
        if (parts.smart != null) ...[const SizedBox(height: 14), parts.smart!],
        const SizedBox(height: 14),
        _EmberFeatures(spec: spec, protocol: _protocol),
        if (locations.isNotEmpty) ...[
          const SizedBox(height: 20),
          _MintPlaceList(spec: spec, cards: locations, onAll: onLocations),
        ],
      ],
    );
  }

  /// The chosen place's protocol (its detail's first part, as in
  /// "VLESS · 84 ms"), or null.
  String? get _protocol {
    final place = _place;
    if (place == null) return null;
    final first = place.subtitle.split('·').first.trim();
    return first.isEmpty ? null : first;
  }
}

/// The small glass card: Download and Upload with their sparklines, then
/// the delay.
class _EmberStatsCard extends StatefulWidget {
  const _EmberStatsCard({
    required this.spec,
    required this.down,
    required this.up,
    required this.ping,
  });

  final NyxSpec spec;
  final int? down;
  final int? up;
  final int? ping;

  @override
  State<_EmberStatsCard> createState() => _EmberStatsCardState();
}

class _EmberStatsCardState extends State<_EmberStatsCard> {
  final _down = <double>[];
  final _up = <double>[];

  void _add(List<double> h, int? v) {
    if (v == null) {
      h.clear();
      return;
    }
    h.add(v.toDouble());
    if (h.length > 24) h.removeAt(0);
  }

  @override
  void initState() {
    super.initState();
    _add(_down, widget.down);
    _add(_up, widget.up);
  }

  @override
  void didUpdateWidget(_EmberStatsCard old) {
    super.didUpdateWidget(old);
    _add(_down, widget.down);
    _add(_up, widget.up);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final spec = widget.spec;
    Widget row(String name, int? v, List<double> h, Color c) => Row(
      children: [
        Expanded(
          flex: 5,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(fontSize: 11, color: NyxColors.muted),
              ),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  _rate(v),
                  textDirection: TextDirection.ltr,
                  style: TextStyle(
                    fontSize: 14,
                    fontFeatures: const [FontFeature.tabularFigures()],
                    color: NyxColors.text,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          flex: 6,
          child: SizedBox(
            height: 26,
            child: CustomPaint(
              painter: NyxSparklinePainter(
                // A gentle wave while there is nothing to draw yet.
                values: h.length > 1
                    ? h
                    : const [2, 3, 2.5, 4, 3, 5, 3.5, 4, 3, 3.5],
                color: c,
              ),
            ),
          ),
        ),
      ],
    );
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 250),
      child: NyxGlass(
        padding: const EdgeInsets.fromLTRB(14, 10, 14, 10),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            row(l.usageDown, widget.down, _down, spec.accent),
            const SizedBox(height: 6),
            row(l.usageUp, widget.up, _up, spec.partner),
            const SizedBox(height: 6),
            Row(
              children: [
                Text(
                  l.nyxStatPing,
                  style: TextStyle(fontSize: 11, color: NyxColors.muted),
                ),
                const Spacer(),
                Text(
                  widget.ping == null || widget.ping! <= 0
                      ? '—'
                      : l.nyxMs(widget.ping!),
                  style: TextStyle(fontSize: 14, color: NyxColors.text),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// The orb in the middle of a ring of up to six server badges, joined by
/// thin glowing lines. Sized to the width, so nothing spills on a small
/// screen.
class _EmberConstellation extends StatelessWidget {
  const _EmberConstellation({
    required this.spec,
    required this.width,
    required this.power,
    required this.nodes,
  });

  final NyxSpec spec;
  final double width;
  final NyxLayoutPower power;
  final List<NyxLocationCardData> nodes;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final side = math.min(width, 400.0);
    final badge = (side * 0.13).clamp(38.0, 52.0);
    final ring = side / 2 - badge * 1.55;
    final points = [
      for (var i = 0; i < nodes.length; i++) _nodeAngle(i, nodes.length),
    ];
    return Center(
      child: SizedBox(
        width: side,
        height: side,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned.fill(
              child: IgnorePointer(
                child: RepaintBoundary(
                  child: CustomPaint(
                    painter: _ConstellationPainter(
                      color: spec.accent,
                      ring: ring,
                      angles: points,
                    ),
                  ),
                ),
              ),
            ),
            Center(
              child: SizedBox(
                width: power.size,
                height: power.size,
                child: power,
              ),
            ),
            for (var i = 0; i < nodes.length; i++)
              _node(l, side, ring, badge, points[i], nodes[i]),
          ],
        ),
      ),
    );
  }

  /// The badges at the ring's sides, left and right in turn, from the top
  /// (the board's two columns of three).
  static double _nodeAngle(int i, int n) {
    const angles = [
      -math.pi * 0.78, // upper left
      -math.pi * 0.22, // upper right
      math.pi, // left
      0.0, // right
      math.pi * 0.78, // lower left
      math.pi * 0.22, // lower right
    ];
    return angles[i % angles.length];
  }

  Widget _node(
    AppLocalizations l,
    double side,
    double ring,
    double badge,
    double angle,
    NyxLocationCardData d,
  ) {
    final c =
        Offset(side / 2, side / 2) +
        Offset(math.cos(angle), math.sin(angle)) * ring;
    final left = math.cos(angle) < -0.1;
    final ms = d.pingMs;
    final hex = Semantics(
      button: d.onTap != null,
      selected: d.active,
      label: d.title,
      child: GestureDetector(
        onTap: d.onTap,
        child: SizedBox.square(
          dimension: badge,
          child: CustomPaint(
            painter: _HexPainter(color: spec.accent, lit: d.active),
            child: Center(
              child: ClipPath(
                clipper: const _HexClipper(),
                child: SizedBox.square(
                  dimension: badge * 0.72,
                  child: FittedBox(
                    fit: BoxFit.cover,
                    child: CountryFlag(code: d.country!, width: badge),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
    final tag = ms == null
        ? null
        : Container(
            padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(999),
              color: Colors.black.withValues(alpha: 0.6),
              border: Border.all(color: spec.accent.withValues(alpha: 0.45)),
            ),
            child: Text(
              l.nyxMs(ms),
              style: TextStyle(fontSize: 10.5, color: NyxColors.text),
            ),
          );
    // The delay sits on the outer side of the badge, inside the box.
    return Positioned(
      left: left ? 0 : null,
      right: left ? null : 0,
      top: c.dy - badge / 2,
      height: badge,
      width: side / 2 - ring + badge / 2,
      child: Row(
        textDirection: TextDirection.ltr,
        mainAxisAlignment: left
            ? MainAxisAlignment.end
            : MainAxisAlignment.start,
        children: [
          if (left && tag != null)
            Flexible(
              child: FittedBox(fit: BoxFit.scaleDown, child: tag),
            ),
          if (left && tag != null) const SizedBox(width: 2),
          hex,
          if (!left && tag != null) const SizedBox(width: 2),
          if (!left && tag != null)
            Flexible(
              child: FittedBox(fit: BoxFit.scaleDown, child: tag),
            ),
        ],
      ),
    );
  }
}

/// The ring, its tick dots and the glowing lines from each badge to the
/// orb and to its neighbours.
class _ConstellationPainter extends CustomPainter {
  const _ConstellationPainter({
    required this.color,
    required this.ring,
    required this.angles,
  });

  final Color color;
  final double ring;
  final List<double> angles;

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final glow = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5
      ..color = color.withValues(alpha: 0.12)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3);
    final line = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.8
      ..color = color.withValues(alpha: 0.38);
    for (final r in [ring, ring * 0.82]) {
      canvas.drawCircle(c, r, glow);
      canvas.drawCircle(c, r, line..color = color.withValues(alpha: 0.28));
    }
    line.color = color.withValues(alpha: 0.38);
    // Dots round the ring.
    for (var i = 0; i < 16; i++) {
      final a = i * 2 * math.pi / 16;
      canvas.drawCircle(
        c + Offset(math.cos(a), math.sin(a)) * ring,
        2.2,
        Paint()..color = color.withValues(alpha: 0.75),
      );
    }
    final pts = [
      for (final a in angles) c + Offset(math.cos(a), math.sin(a)) * ring,
    ];
    final path = Path();
    for (var i = 0; i < pts.length; i++) {
      final p = pts[i];
      final inner = c + (p - c) * 0.55;
      path
        ..moveTo(p.dx, p.dy)
        ..lineTo(inner.dx, inner.dy);
      for (var j = i + 1; j < pts.length; j++) {
        if ((pts[j] - p).distance < ring * 1.3) {
          path
            ..moveTo(p.dx, p.dy)
            ..lineTo(pts[j].dx, pts[j].dy);
        }
      }
    }
    canvas.drawPath(path, glow);
    canvas.drawPath(path, line);
  }

  @override
  bool shouldRepaint(_ConstellationPainter old) =>
      old.color != color || old.ring != ring || !_same(old.angles, angles);

  static bool _same(List<double> a, List<double> b) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }
}

Path _hexPath(Size size) {
  final c = size.center(Offset.zero);
  final r = size.shortestSide / 2;
  final p = Path();
  for (var i = 0; i < 6; i++) {
    final a = -math.pi / 2 + i * math.pi / 3;
    final v = c + Offset(math.cos(a), math.sin(a)) * r;
    i == 0 ? p.moveTo(v.dx, v.dy) : p.lineTo(v.dx, v.dy);
  }
  return p..close();
}

class _HexClipper extends CustomClipper<Path> {
  const _HexClipper();

  @override
  Path getClip(Size size) => _hexPath(size);

  @override
  bool shouldReclip(_HexClipper oldClipper) => false;
}

/// A hexagon badge's frame: a dark steel body with a glowing rim, lit
/// brighter for the chosen server.
class _HexPainter extends CustomPainter {
  const _HexPainter({required this.color, required this.lit});

  final Color color;
  final bool lit;

  @override
  void paint(Canvas canvas, Size size) {
    final hex = _hexPath(size);
    canvas.drawPath(
      hex,
      Paint()
        ..color = color.withValues(alpha: lit ? 0.55 : 0.25)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6),
    );
    canvas.drawPath(hex, Paint()..color = const Color(0xFF1C1612));
    canvas.drawPath(
      hex,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = lit ? 2 : 1.4
        ..color = Color.lerp(
          color,
          const Color(0xFFC8804A),
          lit ? 0 : 0.5,
        )!.withValues(alpha: lit ? 1 : 0.8),
    );
  }

  @override
  bool shouldRepaint(_HexPainter old) => old.color != color || old.lit != lit;
}

/// The feature strip: a secure connection (AES-256), the protocol, no logs.
class _EmberFeatures extends StatelessWidget {
  const _EmberFeatures({required this.spec, this.protocol});

  final NyxSpec spec;
  final String? protocol;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    Widget item(IconData icon, String title, String value) => Expanded(
      child: Row(
        children: [
          Icon(icon, size: 24, color: spec.accent),
          const SizedBox(width: 6),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 11, color: NyxColors.muted),
                ),
                Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 12.5, color: NyxColors.text),
                ),
              ],
            ),
          ),
        ],
      ),
    );
    Widget rule() => Container(
      width: 1,
      height: 28,
      margin: const EdgeInsets.symmetric(horizontal: 6),
      color: spec.accent.withValues(alpha: 0.25),
    );
    return Row(
      children: [
        item(Icons.verified_user_outlined, l.nyxFeatSecure, 'AES-256'),
        rule(),
        item(Icons.bolt_rounded, l.nyxFeatProtocol, protocol ?? '—'),
        rule(),
        item(Icons.visibility_off_outlined, l.nyxFeatNoLogs, 'No Logs'),
      ],
    );
  }
}
