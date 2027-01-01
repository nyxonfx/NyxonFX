part of 'nyx_layout_home.dart';

/// The pieces of a hero every layout shares, built once in
/// [NyxLayoutHero.build] and arranged by Earth Orbit and Mint Shield.
class _HeroParts {
  const _HeroParts({
    required this.power,
    required this.clock,
    required this.chips,
    required this.caption,
    this.smart,
  });

  final NyxLayoutPower power;
  final Widget clock;
  final Widget chips;
  final Widget caption;

  /// Smart Activate, while off.
  final Widget? smart;
}

/// A place's flag in a circle of [size], or its icon on a tinted disc.
Widget _placeFlag(NyxSpec spec, NyxLocationCardData data, double size) {
  final country = data.country;
  if (country != null && country.length == 2) {
    return ClipOval(
      child: SizedBox.square(
        dimension: size,
        child: FittedBox(
          fit: BoxFit.cover,
          child: CountryFlag(code: country, width: size * 1.35),
        ),
      ),
    );
  }
  return Container(
    width: size,
    height: size,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      color: spec.accent.withValues(alpha: 0.14),
    ),
    child: Icon(
      data.icon ?? Icons.public_rounded,
      size: size * 0.58,
      color: spec.accent,
    ),
  );
}

String _rate(int? v) => v == null || v < 0 ? '—' : formatRate(v);

extension _OrbitMintHero on NyxLayoutHero {
  /// The place the hero is about: the connected or chosen one, else the
  /// first.
  NyxLocationCardData? get _place =>
      locations.where((c) => c.active).firstOrNull ?? locations.firstOrNull;

  // ------------------------------------------------------------ Earth Orbit

  /// Earth Orbit (the board's home): the status in thin capitals, the
  /// dark planet with the place, the timer and the address written on it,
  /// Download and Upload in thin numerals, and a wide muted Stop / Connect
  /// pill; then the quick toggles, Smart Activate and the places.
  Widget _orbitHero(
    BuildContext context,
    AppLocalizations l,
    NyxSpec spec,
    _HeroParts parts,
  ) {
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final place = _place;
    final s = parts.power.size;
    final thin = TextStyle(
      fontFamily: rtl ? null : 'Sora',
      fontFamilyFallback: layoutFallback,
      fontWeight: FontWeight.w300,
      color: NyxColors.text,
    );
    String caps(String t) => rtl ? t : t.toUpperCase();
    Widget label(String t) => Text(
      caps(t),
      style: TextStyle(
        fontSize: 10,
        letterSpacing: rtl ? 0 : 1.4,
        color: NyxColors.muted,
      ),
    );
    Widget value(String t) => Text(
      t,
      textDirection: TextDirection.ltr,
      style: thin.copyWith(
        fontFamily: 'Sora',
        fontSize: 11.5,
        fontWeight: FontWeight.w400,
        color: NyxColors.text.withValues(alpha: on ? 0.9 : 0.55),
      ),
    );
    Widget pair(String k, String v) => Row(
      mainAxisSize: MainAxisSize.min,
      children: [label(k), const SizedBox(width: 6), value(v)],
    );
    final address = [
      if (ip != null && ip!.isNotEmpty)
        pair('IP', ip!)
      else if (place != null || this.place != null)
        pair(
          l.nyxHeroExit,
          (this.place ?? place?.country ?? '—').toUpperCase(),
        ),
      pair(l.nyxStatPing, pingMs == null || pingMs! <= 0 ? '—' : '$pingMs ms'),
    ];
    final onPlanet = SizedBox(
      width: s * 0.6,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            place?.title ?? status,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: thin.copyWith(fontSize: 18, fontWeight: FontWeight.w400),
          ),
          const SizedBox(height: 2),
          Text(
            place?.subtitle ?? '',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12, color: NyxColors.muted),
          ),
          SizedBox(height: s * 0.06),
          FittedBox(fit: BoxFit.scaleDown, child: parts.clock),
          SizedBox(height: s * 0.06),
          for (final a in address)
            Padding(
              padding: const EdgeInsets.only(bottom: 3),
              child: FittedBox(fit: BoxFit.scaleDown, child: a),
            ),
        ],
      ),
    );
    Widget stat(String name, int? v) => Expanded(
      child: Column(
        children: [
          Text(name, style: TextStyle(fontSize: 12.5, color: NyxColors.muted)),
          const SizedBox(height: 4),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              _rate(on ? v : null),
              textDirection: TextDirection.ltr,
              style: thin.copyWith(
                fontFamily: 'Sora',
                fontSize: 23,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
          ),
        ],
      ),
    );
    final pill = Semantics(
      button: true,
      label: semanticLabel,
      excludeSemantics: true,
      child: Opacity(
        opacity: onTap == null ? 0.55 : 1,
        child: DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color.lerp(spec.cardTop, Colors.white, 0.05)!,
                spec.cardBottom,
              ],
            ),
            border: Border.all(color: Colors.white.withValues(alpha: 0.04)),
            boxShadow: orbitShadows(k: 0.8),
          ),
          child: Material(
            type: MaterialType.transparency,
            child: InkWell(
              borderRadius: BorderRadius.circular(18),
              onTap: onTap,
              child: SizedBox(
                height: 52,
                child: Center(
                  child: Text(
                    on
                        ? l.nyxHeroStop
                        : busy
                        ? l.nyxConnecting
                        : l.nyxConnect,
                    style: thin.copyWith(
                      fontSize: 15.5,
                      fontWeight: FontWeight.w400,
                      letterSpacing: rtl ? 0 : 0.6,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 2),
        Center(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 6,
                height: 6,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: on ? spec.accent : spec.third,
                ),
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  caps(status),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 11,
                    letterSpacing: rtl ? 0 : 2.4,
                    color: NyxColors.muted,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 6),
        SizedBox(
          height: s,
          child: Stack(
            alignment: Alignment.center,
            children: [
              parts.power,
              IgnorePointer(child: onPlanet),
            ],
          ),
        ),
        parts.caption,
        const SizedBox(height: 14),
        Row(children: [stat(l.usageDown, downRate), stat(l.usageUp, upRate)]),
        const SizedBox(height: 18),
        pill,
        ?footer,
        const SizedBox(height: 16),
        parts.chips,
        if (parts.smart != null) ...[const SizedBox(height: 14), parts.smart!],
        if (locations.isNotEmpty) ...[
          const SizedBox(height: 18),
          _LocationRow(spec: spec, cards: locations, onAll: onLocations),
        ],
      ],
    );
  }

  // ------------------------------------------------------------ Mint Shield

  /// Mint Shield: while off, "Connect to stay safe" and the server cards
  /// (the board's home); the connection time, Download and Upload and the
  /// glowing power button on the dotted world (its details screen); while
  /// connected, the server card with its delay ring; then the quick
  /// toggles, Smart Activate and the list of places.
  Widget _mintHero(
    BuildContext context,
    AppLocalizations l,
    NyxSpec spec,
    _HeroParts parts,
  ) {
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final idle = !on && !busy;
    final place = _place;
    final font = rtl ? null : 'Sora';
    // Proton Secure Core: arcs over the map, "Secure Tunnel Active" and
    // the delay beside Download and Upload.
    final proton = spec.layout.isBracketed;
    Widget stat(String name, int? v, IconData arrow, Color color) => Expanded(
      child: Column(
        children: [
          Text(name, style: TextStyle(fontSize: 12.5, color: NyxColors.muted)),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(arrow, size: 18, color: color),
              const SizedBox(width: 6),
              Flexible(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    _rate(on ? v : null),
                    textDirection: TextDirection.ltr,
                    style: TextStyle(
                      fontFamily: 'Sora',
                      fontFamilyFallback: layoutFallback,
                      fontSize: 19,
                      fontWeight: FontWeight.w400,
                      fontFeatures: const [FontFeature.tabularFigures()],
                      color: NyxColors.text,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
    final details = Stack(
      children: [
        Positioned.fill(
          child: IgnorePointer(
            child: RepaintBoundary(
              child: CustomPaint(
                painter: NyxDottedMapPainter(color: spec.muted, step: 7),
                foregroundPainter: proton
                    ? NyxMapArcsPainter(color: spec.accent, lit: on)
                    : null,
              ),
            ),
          ),
        ),
        Column(
          children: [
            const SizedBox(height: 8),
            if (proton && on) ...[
              Icon(
                Icons.check_circle_rounded,
                size: 30,
                color: spec.accent,
                shadows: [
                  Shadow(
                    color: spec.accent.withValues(alpha: 0.7),
                    blurRadius: 14,
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                l.nyxHeroTunnelActive,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: font,
                  fontFamilyFallback: layoutFallback,
                  fontSize: 17,
                  fontWeight: FontWeight.w500,
                  color: spec.accent,
                ),
              ),
              const SizedBox(height: 8),
            ],
            Text(
              l.nyxHeroConnectionTime,
              style: TextStyle(fontSize: 14, color: NyxColors.muted),
            ),
            const SizedBox(height: 4),
            FittedBox(fit: BoxFit.scaleDown, child: parts.clock),
            const SizedBox(height: 14),
            Row(
              children: [
                if (proton)
                  Expanded(
                    child: Column(
                      children: [
                        Text(
                          l.nyxStatPing,
                          style: TextStyle(
                            fontSize: 12.5,
                            color: NyxColors.muted,
                          ),
                        ),
                        const SizedBox(height: 4),
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            on && pingMs != null && pingMs! > 0
                                ? l.nyxMs(pingMs!)
                                : '—',
                            style: TextStyle(
                              fontFamily: 'Sora',
                              fontFamilyFallback: layoutFallback,
                              fontSize: 19,
                              fontWeight: FontWeight.w400,
                              fontFeatures: const [
                                FontFeature.tabularFigures(),
                              ],
                              color: NyxColors.text,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                // The board's arrows: mint up for Download, coral down
                // for Upload.
                stat(
                  l.usageDown,
                  downRate,
                  Icons.arrow_upward_rounded,
                  spec.accent,
                ),
                stat(
                  l.usageUp,
                  upRate,
                  Icons.arrow_downward_rounded,
                  spec.partner,
                ),
              ],
            ),
            const SizedBox(height: 10),
            Center(child: parts.power),
            parts.caption,
          ],
        ),
      ],
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (idle) ...[
          const SizedBox(height: 4),
          Text(
            l.nyxHeroStaySafe,
            style: TextStyle(
              fontFamily: font,
              fontFamilyFallback: layoutFallback,
              fontSize: 26,
              fontWeight: FontWeight.w400,
              height: 1.2,
              color: NyxColors.text,
            ),
          ),
          if (locations.isNotEmpty) ...[
            const SizedBox(height: 14),
            _MintServerCards(
              spec: spec,
              cards: locations,
              onConnect: onTap,
              connectLabel: semanticLabel,
            ),
          ],
          const SizedBox(height: 8),
        ],
        details,
        ?footer,
        if (!idle && place != null) ...[
          const SizedBox(height: 14),
          _MintServerCard(spec: spec, data: place, pingMs: pingMs),
        ],
        const SizedBox(height: 14),
        parts.chips,
        if (parts.smart != null) ...[const SizedBox(height: 14), parts.smart!],
        if (locations.isNotEmpty) ...[
          const SizedBox(height: 20),
          _MintPlaceList(spec: spec, cards: locations, onAll: onLocations),
        ],
      ],
    );
  }
}

/// [child] in Proton Secure Core's glowing corner brackets; as it is in
/// Mint Shield.
Widget _protonFrame(NyxSpec spec, Widget child, {bool lit = false}) =>
    spec.layout.isBracketed
    ? NyxBracketFrame(
        color: bracketColor(spec.layout, spec.accent),
        radius: spec.layout.cardRadius,
        strength: lit ? 1 : 0.6,
        child: child,
      )
    : child;

/// A round mint power button (the board's server cards).
class _MintPowerDot extends StatelessWidget {
  const _MintPowerDot({
    required this.spec,
    required this.onTap,
    this.size = 44,
    this.label,
  });

  final NyxSpec spec;
  final VoidCallback? onTap;
  final double size;
  final String? label;

  @override
  Widget build(BuildContext context) {
    final a = spec.accent;
    return Semantics(
      button: true,
      label: label,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color.lerp(a, Colors.white, 0.1)!,
                Color.lerp(a, const Color(0xFF2FD3E6), 0.35)!,
              ],
            ),
            boxShadow: [
              BoxShadow(color: a.withValues(alpha: 0.45), blurRadius: 16),
            ],
          ),
          child: Icon(
            Icons.power_settings_new_rounded,
            size: size * 0.48,
            color: const Color(0xFF0B3A30),
          ),
        ),
      ),
    );
  }
}

/// The board's two server cards: the chosen place large, with its delay
/// in big numerals and the power button that connects; the next two small,
/// each with a button that picks it.
class _MintServerCards extends StatelessWidget {
  const _MintServerCards({
    required this.spec,
    required this.cards,
    required this.onConnect,
    this.connectLabel,
  });

  final NyxSpec spec;
  final List<NyxLocationCardData> cards;
  final VoidCallback? onConnect;
  final String? connectLabel;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final first = cards.where((c) => c.active).firstOrNull ?? cards.first;
    final rest = cards.where((c) => c != first).take(2).toList();
    final r = BorderRadius.circular(spec.layout.cardRadius);
    BoxDecoration box({bool lit = false}) => BoxDecoration(
      borderRadius: r,
      gradient: LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [spec.cardTop, spec.cardBottom],
      ),
      border: Border.all(
        color: lit ? spec.accent.withValues(alpha: 0.35) : spec.hairline,
      ),
    );
    // The delay's number large and its unit small, as "25.0 mb/s" is.
    Widget ms(int? v, double big) {
      final text = v == null ? '—' : l.nyxMs(v);
      final n = RegExp(r'[0-9۰-۹]+').firstMatch(text);
      final small = TextStyle(fontSize: big * 0.5, color: NyxColors.muted);
      return Text.rich(
        TextSpan(
          children: n == null
              ? [TextSpan(text: text)]
              : [
                  TextSpan(text: text.substring(0, n.start), style: small),
                  TextSpan(text: n.group(0)),
                  TextSpan(text: text.substring(n.end), style: small),
                ],
        ),
        style: TextStyle(
          fontFamily: 'Sora',
          fontFamilyFallback: layoutFallback,
          fontSize: big,
          fontWeight: FontWeight.w300,
          color: NyxColors.text,
        ),
      );
    }

    Widget title(NyxLocationCardData d, double size) => Text(
      d.title,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        fontSize: size,
        fontWeight: FontWeight.w500,
        color: NyxColors.text,
      ),
    );
    final big = _protonFrame(
      spec,
      lit: first.active,
      Container(
        height: 196,
        padding: const EdgeInsets.fromLTRB(14, 14, 12, 12),
        decoration: box(lit: first.active),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _placeFlag(spec, first, 26),
            const SizedBox(height: 12),
            title(first, 16),
            const SizedBox(height: 2),
            Text(
              first.subtitle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 11.5, color: NyxColors.muted),
            ),
            const Spacer(),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: AlignmentDirectional.centerStart,
                    child: ms(first.pingMs, 34),
                  ),
                ),
                _MintPowerDot(
                  spec: spec,
                  onTap: onConnect,
                  label: connectLabel,
                ),
              ],
            ),
          ],
        ),
      ),
    );
    if (rest.isEmpty) return big;
    Widget small(NyxLocationCardData d) => Expanded(
      child: Container(
        padding: const EdgeInsets.fromLTRB(12, 12, 10, 10),
        decoration: box(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                _placeFlag(spec, d, 22),
                const SizedBox(width: 8),
                Expanded(child: title(d, 14)),
              ],
            ),
            const Spacer(),
            Row(
              children: [
                Expanded(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: AlignmentDirectional.centerStart,
                    child: ms(d.pingMs, 16),
                  ),
                ),
                _MintPowerDot(
                  spec: spec,
                  onTap: d.onTap,
                  size: 34,
                  label: d.title,
                ),
              ],
            ),
          ],
        ),
      ),
    );
    return Row(
      children: [
        Expanded(child: big),
        const SizedBox(width: 10),
        Expanded(
          child: SizedBox(
            height: 196,
            child: Column(
              children: [
                small(rest[0]),
                if (rest.length > 1) ...[
                  const SizedBox(height: 10),
                  small(rest[1]),
                ] else
                  const Spacer(),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// The board's bottom card while connected: the place with its flag, and
/// its delay as a ring (full at 0 ms, empty at 800).
class _MintServerCard extends StatelessWidget {
  const _MintServerCard({
    required this.spec,
    required this.data,
    required this.pingMs,
  });

  final NyxSpec spec;
  final NyxLocationCardData data;
  final int? pingMs;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final ms = pingMs != null && pingMs! > 0 ? pingMs : data.pingMs;
    final quality = ms == null ? 0.0 : (1 - ms / 800).clamp(0.05, 1.0);
    return _protonFrame(
      spec,
      lit: true,
      Container(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(spec.layout.cardRadius),
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [spec.cardTop, spec.cardBottom],
          ),
          border: Border.all(color: spec.hairline),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 46,
                  height: 46,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: spec.light
                        ? const Color(0xFFEEF1F6)
                        : const Color(0xFF24272A),
                  ),
                  child: _placeFlag(spec, data, 28),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        data.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: NyxColors.text,
                        ),
                      ),
                      Text(
                        data.subtitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontSize: 12, color: NyxColors.muted),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              l.nyxStatPing,
              style: TextStyle(fontSize: 12, color: NyxColors.muted),
            ),
            const SizedBox(height: 6),
            Row(
              children: [
                SizedBox.square(
                  dimension: 26,
                  child: CircularProgressIndicator(
                    value: quality,
                    strokeWidth: 3,
                    color: spec.accent,
                    backgroundColor: Colors.white.withValues(alpha: 0.08),
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  ms == null ? '—' : l.nyxMs(ms),
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color: NyxColors.text,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// The board's "Locations" list: a header with See all, then a row per
/// place (its flag on a tile, name and detail, and whether it is the one
/// in use), divided by hairlines.
class _MintPlaceList extends StatelessWidget {
  const _MintPlaceList({required this.spec, required this.cards, this.onAll});

  final NyxSpec spec;
  final List<NyxLocationCardData> cards;
  final VoidCallback? onAll;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final shown = cards.take(5).toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                l.locationsSection,
                style: TextStyle(
                  fontFamily: rtl ? null : 'Sora',
                  fontFamilyFallback: layoutFallback,
                  fontSize: 21,
                  fontWeight: FontWeight.w400,
                  color: NyxColors.text,
                ),
              ),
            ),
            if (onAll != null)
              InkWell(
                borderRadius: BorderRadius.circular(999),
                onTap: onAll,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 4,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        l.nyxSeeAll,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: spec.accent,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Icon(
                        rtl
                            ? Icons.chevron_left_rounded
                            : Icons.chevron_right_rounded,
                        size: 20,
                        color: spec.accent,
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 6),
        for (var i = 0; i < shown.length; i++) ...[
          if (i > 0) Divider(height: 1, thickness: 1, color: spec.hairline),
          _MintPlaceRow(spec: spec, data: shown[i]),
        ],
      ],
    );
  }
}

class _MintPlaceRow extends StatelessWidget {
  const _MintPlaceRow({required this.spec, required this.data});

  final NyxSpec spec;
  final NyxLocationCardData data;

  @override
  Widget build(BuildContext context) {
    final active = data.active;
    return Semantics(
      button: data.onTap != null,
      selected: active,
      child: InkWell(
        onTap: data.onTap,
        borderRadius: BorderRadius.circular(14),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  color: spec.cardTop,
                  border: Border.all(color: spec.hairline),
                ),
                child: _placeFlag(spec, data, 26),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      data.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 15.5,
                        fontWeight: FontWeight.w500,
                        color: NyxColors.text,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      data.subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 12.5, color: NyxColors.muted),
                    ),
                  ],
                ),
              ),
              Icon(Icons.language_rounded, size: 21, color: NyxColors.muted),
              const SizedBox(width: 12),
              Icon(
                active ? Icons.check_circle_rounded : Icons.swap_horiz_rounded,
                size: 22,
                color: active ? spec.accent : NyxColors.muted,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
