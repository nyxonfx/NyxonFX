import 'dart:async';
import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';
import '../../ui/format.dart' show ltr;
import '../../ui/widgets.dart' show CountryFlag, countryName;
import '../nyx_theme.dart';
import 'globe_data.dart';
import 'globe_model.dart';
import 'globe_painter.dart';

/// The globe page's own colors around [GlobeColors].
abstract final class _C {
  static const top = Color(0xFF1B0A3C);
  static const bottom = Color(0xFF07030F);
  static const glass = Color(0xFF241046);
  static const line = Color(0x40A95BFF);
  static const text = Color(0xFFF4EEFF);
  static const muted = Color(0xFFA897C9);
}

/// A ping's color on the globe page: green when quick, amber when slow,
/// red when it failed, muted before a test.
Color globePingColor(int? ms) => ms == null
    ? _C.muted
    : ms < 0
    ? NyxColors.bad
    : ms < 150
    ? NyxColors.good
    : ms < 500
    ? NyxColors.warn
    : NyxColors.bad;

/// The Servers by location screen, drawn from what it is given: the
/// countries with their servers, the connection's numbers, and what each
/// button does. [ServersGlobePage] feeds it the app's real data; tests and
/// the preview feed it their own.
class ServersGlobeView extends StatefulWidget {
  const ServersGlobeView({
    super.key,
    required this.countries,
    required this.onConnect,
    this.connectedId,
    this.connectedCountry,
    this.busyId,
    this.download,
    this.upload,
    this.pingMs,
    this.connectedSince,
    this.clock,
    this.animate,
    this.onBack,
    this.onHome,
    this.onTestPings,
    this.onRefresh,
    this.initialCountry,
  });

  final List<GlobeCountry> countries;

  /// Connects (or, for the connected one, disconnects) [GlobeServer].
  final void Function(GlobeServer server) onConnect;

  /// The server connected now, and its country.
  final String? connectedId;
  final String? connectedCountry;

  /// A server whose connect is under way.
  final String? busyId;

  /// The speed now, already formatted; null shows a dash.
  final String? download;
  final String? upload;
  final int? pingMs;

  /// When the connection came up; null while not connected.
  final DateTime? connectedSince;

  /// The time for the connected-time counter; null: the real clock,
  /// ticking each second.
  final DateTime Function()? clock;

  /// The globe turns and the arcs pulse; null follows Full effects.
  final bool? animate;

  final VoidCallback? onBack;
  final VoidCallback? onHome;
  final VoidCallback? onTestPings;
  final VoidCallback? onRefresh;

  /// The country chosen first; null: the connected one, else the first.
  final String? initialCountry;

  @override
  State<ServersGlobeView> createState() => _ServersGlobeViewState();
}

class _ServersGlobeViewState extends State<ServersGlobeView>
    with TickerProviderStateMixin {
  late final PageController _pages;
  late final AnimationController _focus = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  );
  late final AnimationController _spin = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 24),
  );
  String? _code;
  GlobeView _from = const GlobeView(lat: 22, lon: 10);
  GlobeView _to = const GlobeView(lat: 22, lon: 10);
  List<GlobeArc> _arcs = const [];
  Timer? _tick;

  @override
  void initState() {
    super.initState();
    final codes = [for (final c in widget.countries) c.code];
    final first =
        widget.initialCountry ?? widget.connectedCountry ?? codes.firstOrNull;
    final index = math.max(0, codes.indexOf(first ?? ''));
    _pages = PageController(viewportFraction: _fraction, initialPage: index);
    _choose(widget.countries.elementAtOrNull(index)?.code, jump: true);
    _syncTick();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _syncSpin();
  }

  @override
  void didUpdateWidget(ServersGlobeView old) {
    super.didUpdateWidget(old);
    _syncSpin();
    _syncTick();
    if (!widget.countries.any((c) => c.code == _code)) {
      _choose(widget.countries.firstOrNull?.code, jump: true);
    } else if (old.countries != widget.countries) {
      _arcs = _arcsFor(_code);
    }
  }

  @override
  void dispose() {
    _tick?.cancel();
    _pages.dispose();
    _focus.dispose();
    _spin.dispose();
    super.dispose();
  }

  bool get _animate {
    final reduce = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    return !reduce && (widget.animate ?? NyxScope.of(context).look.fullEffects);
  }

  void _syncSpin() {
    if (_animate) {
      if (!_spin.isAnimating) unawaited(_spin.repeat());
    } else if (_spin.isAnimating) {
      _spin.stop();
    }
  }

  void _syncTick() {
    final live = widget.connectedSince != null && widget.clock == null;
    if (live && _tick == null) {
      _tick = Timer.periodic(const Duration(seconds: 1), (_) {
        if (mounted) setState(() {});
      });
    } else if (!live) {
      _tick?.cancel();
      _tick = null;
    }
  }

  GlobeView get _view =>
      GlobeView.lerp(_from, _to, Curves.easeInOutCubic.transform(_focus.value));

  /// The arcs: from the chosen country (the connected one when it has
  /// none) to every other one with a known place.
  List<GlobeArc> _arcsFor(String? code) {
    final from =
        countryCentroids[code] ?? countryCentroids[widget.connectedCountry];
    if (from == null) return const [];
    return [
      for (final c in widget.countries)
        if (c.code != code && countryCentroids[c.code] != null)
          GlobeArc(from, countryCentroids[c.code]!),
    ];
  }

  /// The globe's center for [code]: toward the country, tilted so the
  /// north (where most servers are) stays in view.
  GlobeView _viewFor(String? code) {
    final at = countryCentroids[code];
    if (at == null) return _to;
    return GlobeView(lat: (at.$1 * 0.32).clamp(-20.0, 20.0), lon: at.$2 + 6);
  }

  void _choose(String? code, {bool jump = false}) {
    _code = code;
    _from = jump ? _viewFor(code) : _view;
    _to = _viewFor(code);
    _arcs = _arcsFor(code);
    if (jump) {
      _focus.value = 1;
    } else {
      unawaited(_focus.forward(from: 0));
    }
  }

  void _select(int index) {
    final code = widget.countries.elementAtOrNull(index)?.code;
    if (code == null || code == _code) return;
    setState(() => _choose(code));
  }

  void _jumpTo(String code) {
    final i = widget.countries.indexWhere((c) => c.code == code);
    if (i < 0) return;
    if (_animate) {
      unawaited(
        _pages.animateToPage(
          i,
          duration: const Duration(milliseconds: 420),
          curve: Curves.easeOutCubic,
        ),
      );
    } else {
      _pages.jumpToPage(i);
    }
  }

  String _elapsed() {
    final since = widget.connectedSince;
    if (since == null) return '00:00:00';
    final now = (widget.clock ?? DateTime.now)();
    final d = now.difference(since);
    String two(int n) => n.toString().padLeft(2, '0');
    final s = d.isNegative ? Duration.zero : d;
    return '${two(s.inHours)}:${two(s.inMinutes % 60)}:${two(s.inSeconds % 60)}';
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final country = widget.countries.where((c) => c.code == _code).firstOrNull;
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [_C.top, Color(0xFF12062A), _C.bottom],
          stops: [0, 0.55, 1],
        ),
      ),
      child: SafeArea(
        child: Column(
          children: [
            _topBar(l),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 6, 16, 0),
              child: _stats(l),
            ),
            _timer(l),
            Expanded(
              child: widget.countries.isEmpty
                  ? _empty(l)
                  : _globeAndCarousel(context, l),
            ),
            if (country != null) _rows(context, l, country),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 6, 16, 10),
              child: _nav(l),
            ),
          ],
        ),
      ),
    );
  }

  Widget _topBar(AppLocalizations l) => Padding(
    padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
    child: Row(
      children: [
        _RoundButton(
          icon: Icons.grid_view_rounded,
          tooltip: l.nyxGlobeList,
          onTap: widget.onBack,
        ),
        const Expanded(
          child: Text(
            'NyxonFX',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'Inter',
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: _C.text,
              letterSpacing: 0.2,
            ),
          ),
        ),
        _RoundButton(
          icon: Icons.sync_rounded,
          tooltip: l.nyxGlobeRefresh,
          onTap: widget.onRefresh,
        ),
      ],
    ),
  );

  Widget _stats(AppLocalizations l) {
    final ping = widget.pingMs;
    return Row(
      children: [
        Expanded(
          child: _StatTile(
            value: widget.download == null ? '—' : ltr(widget.download!),
            label: l.nyxGlobeDownload,
            icon: Icons.south_rounded,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _StatTile(
            value: widget.upload == null ? '—' : ltr(widget.upload!),
            label: l.nyxGlobeUpload,
            icon: Icons.north_rounded,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _StatTile(
            value: ping == null || ping < 0 ? '—' : ltr('$ping ms'),
            label: l.nyxGlobePing,
            icon: Icons.speed_rounded,
          ),
        ),
      ],
    );
  }

  Widget _timer(AppLocalizations l) {
    final on = widget.connectedSince != null;
    return Semantics(
      label: l.nyxGlobeConnectedTime,
      child: Padding(
        padding: const EdgeInsets.only(top: 6),
        child: Opacity(
          opacity: on ? 1 : 0.55,
          child: ShaderMask(
            blendMode: BlendMode.srcIn,
            shaderCallback: (r) => const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0xFFC07BFF),
                GlobeColors.violet,
                Color(0xFF7A2BEA),
              ],
            ).createShader(r),
            child: Text(
              ltr(_elapsed()),
              textDirection: TextDirection.ltr,
              style: const TextStyle(
                fontFamily: 'Inter',
                fontSize: 46,
                height: 1.1,
                fontWeight: FontWeight.w800,
                fontFeatures: [FontFeature.tabularFigures()],
                shadows: [Shadow(color: Color(0x998B3DFF), blurRadius: 18)],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _empty(AppLocalizations l) => Center(
    child: Padding(
      padding: const EdgeInsets.all(32),
      child: Text(
        l.nyxGlobeEmpty,
        textAlign: TextAlign.center,
        style: const TextStyle(color: _C.muted, fontSize: 14, height: 1.5),
      ),
    ),
  );

  Widget _globeAndCarousel(BuildContext context, AppLocalizations l) =>
      LayoutBuilder(
        builder: (context, box) {
          const cardHeight = 176.0;
          final globeHeight = math.max(
            120.0,
            box.maxHeight - cardHeight * 0.62,
          );
          final globeSize = Size(box.maxWidth, globeHeight);
          return Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned(
                left: 0,
                right: 0,
                top: 0,
                height: globeHeight,
                child: AnimatedBuilder(
                  animation: Listenable.merge([_focus, _spin]),
                  builder: (context, _) {
                    final base = _view;
                    final sway = _animate
                        ? 22 * math.sin(2 * math.pi * _spin.value)
                        : 0.0;
                    final view = GlobeView(lat: base.lat, lon: base.lon + sway);
                    return Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Positioned.fill(
                          child: RepaintBoundary(
                            child: CustomPaint(
                              painter: GlobePainter(
                                view: view,
                                arcs: _arcs,
                                pulse: _animate ? (_spin.value * 6) % 1 : null,
                              ),
                            ),
                          ),
                        ),
                        ..._pins(globeSize, view),
                      ],
                    );
                  },
                ),
              ),
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                height: cardHeight,
                child: _carousel(context, l),
              ),
            ],
          );
        },
      );

  List<Widget> _pins(Size size, GlobeView view) {
    final (c, r) = GlobePainter.frame(size);
    final pins = <(double, Widget)>[];
    for (final country in widget.countries) {
      final at = countryCentroids[country.code];
      if (at == null) continue;
      final (o, z) = view.project(at.$1, at.$2, c, r * 1.02);
      if (z < -0.04) continue;
      final chosen = country.code == _code;
      final s = (chosen ? 28.0 : 22.0) * (0.75 + 0.25 * z.clamp(0.0, 1.0));
      pins.add((
        z + (chosen ? 2 : 0),
        Positioned(
          left: o.dx - s / 2,
          top: o.dy - s * 1.32,
          width: s,
          height: s * 1.36,
          child: Semantics(
            button: true,
            label: countryName(AppLocalizations.of(context), country.code),
            child: GestureDetector(
              onTap: () => _jumpTo(country.code),
              child: _FlagPin(code: country.code, chosen: chosen),
            ),
          ),
        ),
      ));
    }
    pins.sort((a, b) => a.$1.compareTo(b.$1));
    return [for (final p in pins) p.$2];
  }

  /// A coverflow: the page view under it takes the swipes and taps, and
  /// the cards are drawn above it, the middle one on top, each turned
  /// toward the middle as on a shelf.
  Widget _carousel(BuildContext context, AppLocalizations l) {
    final rtl = Directionality.of(context) == TextDirection.rtl;
    return LayoutBuilder(
      builder: (context, box) {
        final itemW = box.maxWidth * _fraction;
        return Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned.fill(
              child: PageView.builder(
                controller: _pages,
                itemCount: widget.countries.length,
                onPageChanged: _select,
                itemBuilder: (context, i) => GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => _jumpTo(widget.countries[i].code),
                ),
              ),
            ),
            Positioned.fill(
              child: IgnorePointer(
                child: AnimatedBuilder(
                  animation: _pages,
                  builder: (context, _) =>
                      _cards(box.maxWidth, box.maxHeight, itemW, rtl),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  static const _fraction = 0.3;

  Widget _cards(double width, double height, double itemW, bool rtl) {
    final page = _pages.hasClients && _pages.position.haveDimensions
        ? _pages.page ?? _pages.initialPage.toDouble()
        : _pages.initialPage.toDouble();
    final shown = <(double, Widget)>[];
    final cardW = itemW * 1.18;
    for (var i = 0; i < widget.countries.length; i++) {
      final d = i - page;
      if (d.abs() > 2.6) continue;
      final side = rtl ? -d : d;
      final a = d.abs().clamp(0.0, 1.0);
      final far = (d.abs() - 1).clamp(0.0, 2.0);
      // The middle card is the largest; the farther ones close in, so a
      // fourth and fifth peek in at the edges.
      final scale = 1.04 - 0.28 * a - 0.08 * far;
      final x = side * itemW - side.sign * (10 * a + 30 * far);
      final m = Matrix4.identity()
        ..setEntry(3, 2, 0.0024)
        ..translateByDouble(x, 10 * a, 0, 1)
        ..rotateY(-side.clamp(-1.0, 1.0) * 0.55)
        ..scaleByDouble(scale, scale, 1, 1);
      final country = widget.countries[i];
      shown.add((
        d.abs(),
        Positioned(
          left: (width - cardW) / 2,
          width: cardW,
          top: 0,
          bottom: 0,
          child: Transform(
            alignment: Alignment.center,
            transform: m,
            child: Opacity(
              opacity: (1 - 0.18 * a - 0.3 * far).clamp(0.0, 1.0),
              child: _CountryCard(
                country: country,
                chosen: country.code == _code,
              ),
            ),
          ),
        ),
      ));
    }
    shown.sort((a, b) => b.$1.compareTo(a.$1));
    return Stack(
      clipBehavior: Clip.none,
      children: [for (final c in shown) c.$2],
    );
  }

  Widget _rows(BuildContext context, AppLocalizations l, GlobeCountry c) {
    final servers = c.servers;
    final visible = math.min(servers.length, 2) * 56.0;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      child: SizedBox(
        height: visible,
        child: ListView.builder(
          padding: EdgeInsets.zero,
          itemCount: servers.length,
          itemExtent: 56,
          itemBuilder: (context, i) {
            final s = servers[i];
            return Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: _ServerRow(
                server: s,
                connected: s.id == widget.connectedId,
                busy: s.id == widget.busyId,
                onConnect: () => widget.onConnect(s),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _nav(AppLocalizations l) => Container(
    height: 62,
    padding: const EdgeInsets.symmetric(horizontal: 8),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(31),
      color: _C.glass.withValues(alpha: 0.55),
      border: Border.all(color: _C.line),
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _RoundButton(
          icon: Icons.home_rounded,
          tooltip: l.navHome,
          onTap: widget.onHome,
          size: 44,
        ),
        Container(
          height: 46,
          padding: const EdgeInsetsDirectional.fromSTEB(5, 5, 18, 5),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(23),
            color: GlobeColors.violet.withValues(alpha: 0.22),
            border: Border.all(color: GlobeColors.lilac.withValues(alpha: 0.5)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [GlobeColors.lilac, GlobeColors.violet],
                  ),
                  boxShadow: [
                    BoxShadow(color: Color(0xAA8B3DFF), blurRadius: 14),
                  ],
                ),
                child: const Icon(
                  Icons.public_rounded,
                  size: 20,
                  color: Colors.white,
                ),
              ),
              const SizedBox(width: 10),
              Text(
                l.nyxGlobeServers,
                style: const TextStyle(
                  color: _C.text,
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
        _RoundButton(
          icon: Icons.speed_rounded,
          tooltip: l.nyxTestAllPings,
          onTap: widget.onTestPings,
          size: 44,
        ),
        _RoundButton(
          icon: Icons.format_list_bulleted_rounded,
          tooltip: l.nyxGlobeList,
          onTap: widget.onBack,
          size: 44,
        ),
      ],
    ),
  );
}

/// A round glass button with a violet rim.
class _RoundButton extends StatelessWidget {
  const _RoundButton({
    required this.icon,
    required this.tooltip,
    this.onTap,
    this.size = 46,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback? onTap;
  final double size;

  @override
  Widget build(BuildContext context) => Tooltip(
    message: tooltip,
    child: Semantics(
      button: true,
      label: tooltip,
      excludeSemantics: true,
      child: InkResponse(
        onTap: onTap,
        radius: size / 2 + 4,
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(
              colors: [
                GlobeColors.violet.withValues(alpha: 0.38),
                _C.glass.withValues(alpha: 0.7),
              ],
            ),
            border: Border.all(
              color: GlobeColors.lilac.withValues(alpha: 0.45),
            ),
          ),
          child: Icon(icon, size: size * 0.48, color: const Color(0xFFD9B8FF)),
        ),
      ),
    ),
  );
}

class _StatTile extends StatelessWidget {
  const _StatTile({
    required this.value,
    required this.label,
    required this.icon,
  });

  final String value;
  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) => Container(
    height: 70,
    padding: const EdgeInsetsDirectional.fromSTEB(12, 8, 8, 8),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(16),
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Colors.white.withValues(alpha: 0.10),
          _C.glass.withValues(alpha: 0.55),
        ],
      ),
      border: Border.all(color: GlobeColors.lilac.withValues(alpha: 0.42)),
      boxShadow: const [
        BoxShadow(
          color: Color(0x338B3DFF),
          blurRadius: 14,
          offset: Offset(0, 4),
        ),
      ],
    ),
    child: Stack(
      children: [
        PositionedDirectional(
          top: 0,
          end: 0,
          child: Container(
            width: 22,
            height: 22,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: GlobeColors.lilac.withValues(alpha: 0.7),
              ),
            ),
            child: Icon(icon, size: 13, color: const Color(0xFFD9B8FF)),
          ),
        ),
        Column(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: AlignmentDirectional.centerStart,
              child: Text(
                value,
                maxLines: 1,
                style: const TextStyle(
                  color: _C.text,
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(color: _C.muted, fontSize: 11.5),
            ),
          ],
        ),
      ],
    ),
  );
}

/// A country's flag in a circle, cropped from the 4:3 flag.
class _RoundFlag extends StatelessWidget {
  const _RoundFlag({required this.code, required this.size});

  final String code;
  final double size;

  @override
  Widget build(BuildContext context) => ClipOval(
    child: SizedBox(
      width: size,
      height: size,
      child: code == unknownCountry
          ? const ColoredBox(
              color: Color(0xFF3A1D6E),
              child: Icon(Icons.public_rounded, color: Color(0xFFD9B8FF)),
            )
          : OverflowBox(
              maxWidth: size * 4 / 3,
              maxHeight: size,
              child: CountryFlag(code: code, width: size * 4 / 3),
            ),
    ),
  );
}

/// A flag on a pin, its tip on the country.
class _FlagPin extends StatelessWidget {
  const _FlagPin({required this.code, required this.chosen});

  final String code;
  final bool chosen;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) {
      final s = box.maxWidth;
      return Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.topCenter,
        children: [
          Positioned(
            top: s * 0.78,
            child: CustomPaint(
              size: Size(s * 0.42, s * 0.5),
              painter: _PinTail(chosen ? NyxColors.good : Colors.white),
            ),
          ),
          Container(
            width: s,
            height: s,
            padding: const EdgeInsets.all(1.6),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: chosen ? NyxColors.good : Colors.white,
              boxShadow: [
                BoxShadow(
                  color: chosen
                      ? NyxColors.good.withValues(alpha: 0.6)
                      : Colors.black.withValues(alpha: 0.45),
                  blurRadius: chosen ? 10 : 5,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: _RoundFlag(code: code, size: s - 3.2),
          ),
        ],
      );
    },
  );
}

class _PinTail extends CustomPainter {
  const _PinTail(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final p = Path()
      ..moveTo(0, 0)
      ..lineTo(size.width, 0)
      ..lineTo(size.width / 2, size.height)
      ..close();
    canvas.drawPath(p, Paint()..color = color);
  }

  @override
  bool shouldRepaint(_PinTail old) => old.color != color;
}

class _CountryCard extends StatelessWidget {
  const _CountryCard({required this.country, required this.chosen});

  final GlobeCountry country;
  final bool chosen;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final name = country.code == unknownCountry
        ? l.nyxGlobeOther
        : countryName(l, country.code);
    final best = country.bestPing;
    final label = TextStyle(color: _C.muted, fontSize: 10.5, height: 1.2);
    return Semantics(
      button: true,
      selected: chosen,
      label:
          '$name, ${l.nyxGlobeConfigCount(country.servers.length)}'
          '${best == null ? '' : ', ${l.nyxGlobeBestPing} $best ms'}',
      excludeSemantics: true,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 3, vertical: 14),
        padding: const EdgeInsets.fromLTRB(8, 12, 8, 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color.lerp(
                _C.glass,
                GlobeColors.violet,
                chosen ? 0.42 : 0.22,
              )!.withValues(alpha: 0.95),
              const Color(0xF0160A2C),
            ],
          ),
          border: Border.all(
            color: chosen
                ? NyxColors.good.withValues(alpha: 0.9)
                : GlobeColors.lilac.withValues(alpha: 0.4),
            width: chosen ? 1.8 : 1,
          ),
          boxShadow: [
            if (chosen) ...[
              BoxShadow(
                color: NyxColors.good.withValues(alpha: 0.45),
                blurRadius: 18,
              ),
              BoxShadow(
                color: NyxColors.good.withValues(alpha: 0.18),
                blurRadius: 34,
                spreadRadius: 2,
              ),
            ] else
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.5),
                blurRadius: 12,
                offset: const Offset(0, 6),
              ),
          ],
        ),
        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.5),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: _RoundFlag(code: country.code, size: 62),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: Center(
                child: Text(
                  // Persian has no case.
                  rtl ? name : name.toUpperCase(),
                  maxLines: 2,
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: _C.text,
                    fontSize: 13.5,
                    height: 1.15,
                    fontWeight: FontWeight.w700,
                    letterSpacing: rtl ? 0 : 0.4,
                  ),
                ),
              ),
            ),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l.nyxConfigs,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: label,
                      ),
                      Text(
                        '${country.servers.length}',
                        style: const TextStyle(
                          color: _C.text,
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(width: 1, height: 26, color: _C.line),
                const SizedBox(width: 6),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l.nyxGlobeBestPing,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: label,
                      ),
                      Text(
                        best == null ? '—' : ltr('$best ms'),
                        maxLines: 1,
                        style: TextStyle(
                          color: globePingColor(best),
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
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

IconData _protocolIcon(String protocol) => switch (protocol.toLowerCase()) {
  'vless' => Icons.bolt_rounded,
  'vmess' => Icons.hub_rounded,
  'trojan' => Icons.security_rounded,
  'shadowsocks' || 'ss' => Icons.blur_on_rounded,
  'hysteria2' || 'hy2' => Icons.rocket_launch_rounded,
  'tuic' => Icons.speed_rounded,
  'wireguard' || 'wg' => Icons.vpn_key_rounded,
  _ => Icons.shield_outlined,
};

/// A name that starts with a Latin letter or digit.
final _latin = RegExp(r'^[\s\p{P}\p{S}]*[A-Za-z0-9]', unicode: true);

class _ServerRow extends StatelessWidget {
  const _ServerRow({
    required this.server,
    required this.connected,
    required this.busy,
    required this.onConnect,
  });

  final GlobeServer server;
  final bool connected;
  final bool busy;
  final VoidCallback onConnect;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final ms = server.pingMs;
    final loss = server.lossPercent;
    const small = TextStyle(color: _C.muted, fontSize: 9.5, height: 1.1);
    return Container(
      padding: const EdgeInsetsDirectional.fromSTEB(8, 0, 6, 0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: LinearGradient(
          colors: [
            Colors.white.withValues(alpha: 0.07),
            _C.glass.withValues(alpha: 0.5),
          ],
        ),
        border: Border.all(
          color: connected
              ? NyxColors.good.withValues(alpha: 0.7)
              : GlobeColors.lilac.withValues(alpha: 0.32),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: GlobeColors.violet.withValues(alpha: 0.18),
              border: Border.all(
                color: GlobeColors.lilac.withValues(alpha: 0.45),
              ),
            ),
            child: Icon(
              _protocolIcon(server.protocol),
              size: 15,
              color: const Color(0xFFD9B8FF),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: Text(
                server.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                // A Latin name reads left to right in Persian too.
                textDirection: _latin.hasMatch(server.name)
                    ? TextDirection.ltr
                    : null,
                style: const TextStyle(
                  color: _C.text,
                  fontSize: 13.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          const SizedBox(width: 6),
          SizedBox(
            width: 44,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(l.nyxGlobePing, style: small, maxLines: 1),
                const SizedBox(height: 2),
                Text(
                  ms == null ? '—' : (ms < 0 ? '✕' : ltr('$ms ms')),
                  maxLines: 1,
                  style: TextStyle(
                    color: globePingColor(ms),
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            width: 70,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '${l.nyxGlobePacketLoss} %',
                  style: small,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  loss == null ? '—' : ltr('${loss.toStringAsFixed(2)}%'),
                  maxLines: 1,
                  style: const TextStyle(
                    color: _C.text,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 4),
          _ConnectPill(
            connected: connected,
            busy: busy,
            onTap: onConnect,
            label: connected ? l.nyxGlobeConnected : l.nyxGlobeConnect,
          ),
        ],
      ),
    );
  }
}

class _ConnectPill extends StatelessWidget {
  const _ConnectPill({
    required this.connected,
    required this.busy,
    required this.onTap,
    required this.label,
  });

  final bool connected;
  final bool busy;
  final VoidCallback onTap;
  final String label;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    label: label,
    excludeSemantics: true,
    child: GestureDetector(
      onTap: busy ? null : onTap,
      child: Container(
        height: 30,
        constraints: const BoxConstraints(minWidth: 66),
        padding: const EdgeInsets.symmetric(horizontal: 9),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: connected
              ? null
              : const LinearGradient(
                  colors: [Color(0xFFC07BFF), GlobeColors.violet],
                ),
          color: connected ? NyxColors.good.withValues(alpha: 0.14) : null,
          border: connected ? Border.all(color: NyxColors.good) : null,
          boxShadow: connected
              ? null
              : const [BoxShadow(color: Color(0x888B3DFF), blurRadius: 12)],
        ),
        child: busy
            ? const SizedBox(
                width: 16,
                height: 16,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.white,
                ),
              )
            : Text(
                label,
                maxLines: 1,
                style: TextStyle(
                  color: connected ? NyxColors.good : const Color(0xFF1A0838),
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
      ),
    ),
  );
}
