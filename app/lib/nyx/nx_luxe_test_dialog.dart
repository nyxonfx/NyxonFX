import 'dart:async';
import 'dart:convert';
import 'dart:ui' show ImageFilter;

import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import '../ui/format.dart';
import 'compat_test.dart';
import 'public_tunnel.dart';

/// NyxonFX "NX Luxe": the per-config connection-key test ("تست کلید
/// اتصال"). One row per service, each tested through one config with the
/// core's compatibility test (compat_test.dart, core publicbox.CompatTest),
/// and a neon badge per result: NX (good), NG cyan (uncertain or partial),
/// NG red (failed).

/// One row's result.
enum NxVerdict { pending, good, uncertain, fail }

/// The compatibility test's states, as the dialog shows them: reachable is
/// good; slow, partial or not checkable is uncertain; failed is a fail.
NxVerdict nxVerdictOf(CompatStatus s) => switch (s) {
  CompatStatus.ok => NxVerdict.good,
  CompatStatus.failed => NxVerdict.fail,
  CompatStatus.testing || CompatStatus.untested => NxVerdict.pending,
  CompatStatus.slow || CompatStatus.unknown => NxVerdict.uncertain,
};

/// A service the dialog tests: its brand colour and letter, and the
/// destinations the core fetches (the first is the main one).
@immutable
class NxLuxeService {
  const NxLuxeService(this.id, this.name, this.letter, this.color, this.urls);

  final String id;
  final String name;
  final String letter;
  final Color color;
  final List<String> urls;

  CompatServiceDef get def => CompatServiceDef(
    id: id,
    name: name,
    group: CompatGroup.custom,
    urls: urls,
  );
}

const nxLuxeServices = <NxLuxeService>[
  NxLuxeService('youtube', 'YouTube', 'Y', Color(0xFFFF2D2D), [
    'https://www.youtube.com/',
    'https://i.ytimg.com/generate_204',
  ]),
  NxLuxeService('telegram', 'Telegram', 'T', Color(0xFF2AABEE), [
    'https://web.telegram.org/',
    'https://telegram.org/',
  ]),
  NxLuxeService('spotify', 'Spotify', 'S', Color(0xFF1ED760), [
    'https://open.spotify.com/',
  ]),
  NxLuxeService('soundcloud', 'SoundCloud', 'S', Color(0xFFFF6A1A), [
    'https://soundcloud.com/',
  ]),
  NxLuxeService('gemini', 'Gemini', 'G', Color(0xFF6E76F5), [
    'https://gemini.google.com/',
  ]),
  NxLuxeService('chatgpt', 'ChatGPT', 'C', Color(0xFF10A37F), [
    'https://chatgpt.com/',
  ]),
  NxLuxeService('instagram', 'Instagram', 'I', Color(0xFFE1306C), [
    'https://www.instagram.com/',
  ]),
  NxLuxeService('x', 'X', 'X', Color(0xFFF2F2F2), ['https://x.com/']),
];

/// Runs the test and reports results as they arrive (a service missing
/// from a map is still pending). Called again for RETEST; a fake in tests.
typedef NxLuxeProbe = Stream<Map<String, NxVerdict>> Function();

/// The engine's probe: every service through [uri] in one core call. No
/// answer (no engine, unreadable config) reads as uncertain for all.
NxLuxeProbe nxLuxeCoreProbe(
  String uri, {
  List<NxLuxeService> services = nxLuxeServices,
}) => () async* {
  String? answer;
  try {
    answer = await PublicTunnel.compatTest(
      uri,
      jsonEncode([for (final s in services) s.def.toCore()]),
      jsonEncode({
        'light': false,
        'dns': false,
        'samples': 3,
        'timeout_ms': 8000,
      }),
    );
  } on Object {
    answer = null;
  }
  final r = answer == null
      ? null
      : CompatRoute.parse(answer, index: 1, uri: uri);
  yield {
    for (final s in services)
      s.id: switch (r?.services[s.id]?.status) {
        null => NxVerdict.uncertain,
        final st => switch (nxVerdictOf(st)) {
          NxVerdict.pending => NxVerdict.uncertain,
          final v => v,
        },
      },
  };
};

/// The NX Luxe palette.
abstract final class NxLuxe {
  static const gold = Color(0xFFE8B848);
  static const goldDeep = Color(0xFF3A2A08);
  static const cyan = Color(0xFF22D3EE);
  static const cyanDeep = Color(0xFF062F38);
  static const red = Color(0xFFF0455F);
  static const redDeep = Color(0xFF3A0A14);
  static const text = Color(0xFFF3E6C8);
  static const muted = Color(0xFFB9A8D6);

  static Color of(NxVerdict v) => switch (v) {
    NxVerdict.good => gold,
    NxVerdict.uncertain => cyan,
    NxVerdict.fail => red,
    NxVerdict.pending => muted,
  };
}

/// Opens the dialog for one config; [subtitle] is "protocol · country ·
/// ping".
Future<void> showNxLuxeTestDialog(
  BuildContext context, {
  required String uri,
  required String subtitle,
  NxLuxeProbe? probe,
}) => showDialog<void>(
  context: context,
  barrierColor: Colors.black.withValues(alpha: 0.6),
  builder: (_) => NxLuxeTestDialog(
    subtitle: subtitle,
    probe: probe ?? nxLuxeCoreProbe(uri),
  ),
);

class NxLuxeTestDialog extends StatefulWidget {
  const NxLuxeTestDialog({
    super.key,
    required this.subtitle,
    required this.probe,
    this.services = nxLuxeServices,
  });

  final String subtitle;
  final NxLuxeProbe probe;
  final List<NxLuxeService> services;

  @override
  State<NxLuxeTestDialog> createState() => _NxLuxeTestDialogState();
}

class _NxLuxeTestDialogState extends State<NxLuxeTestDialog>
    with SingleTickerProviderStateMixin {
  late final AnimationController _flow = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  );
  final Map<String, NxVerdict> _results = {};
  StreamSubscription<Map<String, NxVerdict>>? _sub;
  bool _running = false;

  @override
  void initState() {
    super.initState();
    _start(first: true);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _syncFlow();
  }

  void _start({bool first = false}) {
    _sub?.cancel();
    _results.clear();
    _running = true;
    if (!first) {
      setState(() {});
      _syncFlow();
    }
    _sub = widget.probe().listen(
      (m) {
        if (!mounted) return;
        setState(() => _results.addAll(m));
        _syncFlow();
      },
      onError: (Object _) => _finish(),
      onDone: _finish,
    );
  }

  void _finish() {
    if (!mounted) return;
    setState(() {
      _running = false;
      // Whatever never answered is uncertain, not pending forever.
      for (final s in widget.services) {
        _results.putIfAbsent(s.id, () => NxVerdict.uncertain);
      }
    });
    _syncFlow();
  }

  bool get _anyPending =>
      widget.services.any((s) => _verdict(s.id) == NxVerdict.pending);

  NxVerdict _verdict(String id) => _results[id] ?? NxVerdict.pending;

  void _syncFlow() {
    final still = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    if (_anyPending && !still) {
      if (!_flow.isAnimating) _flow.repeat();
    } else {
      _flow.stop();
    }
  }

  @override
  void dispose() {
    _sub?.cancel();
    _flow.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      insetPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 24),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 440),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(28),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(28),
                border: Border.all(
                  color: NxLuxe.gold.withValues(alpha: 0.75),
                  width: 1,
                ),
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(0xE62A1A40),
                    Color(0xE6160E24),
                    Color(0xE63A1A48),
                  ],
                ),
              ),
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 18, 16, 16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _header(l),
                    const SizedBox(height: 14),
                    for (final s in widget.services)
                      _NxRow(service: s, verdict: _verdict(s.id), flow: _flow),
                    const SizedBox(height: 10),
                    _legend(l),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _header(AppLocalizations l) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Row(
        children: [
          Expanded(
            child: Text(
              l.nxLuxeTitle,
              style: const TextStyle(
                fontFamily: 'Lalezar',
                fontSize: 26,
                color: NxLuxe.text,
                height: 1.2,
              ),
            ),
          ),
          const Text(
            'NX LUXE',
            textDirection: TextDirection.ltr,
            style: TextStyle(
              fontFamily: 'Orbitron',
              fontWeight: FontWeight.w900,
              fontSize: 13,
              letterSpacing: 0.6,
              color: NxLuxe.gold,
            ),
          ),
        ],
      ),
      const SizedBox(height: 4),
      Row(
        children: [
          Expanded(
            child: Text(
              widget.subtitle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontFamily: 'Sora',
                fontWeight: FontWeight.w700,
                fontSize: 12.5,
                color: NxLuxe.muted,
              ),
            ),
          ),
          const SizedBox(width: 8),
          _retest(l),
        ],
      ),
    ],
  );

  Widget _retest(AppLocalizations l) => InkWell(
    key: const ValueKey('nx-luxe-retest'),
    borderRadius: BorderRadius.circular(12),
    onTap: _running ? null : () => _start(),
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: NxLuxe.gold.withValues(alpha: _running ? 0.3 : 0.8),
        ),
        color: NxLuxe.goldDeep.withValues(alpha: 0.6),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.refresh_rounded,
            size: 14,
            color: NxLuxe.gold.withValues(alpha: _running ? 0.4 : 1),
          ),
          const SizedBox(width: 4),
          Text(
            l.nxLuxeRetest,
            style: TextStyle(
              fontFamily: 'Orbitron',
              fontWeight: FontWeight.w900,
              fontSize: 11,
              color: NxLuxe.gold.withValues(alpha: _running ? 0.4 : 1),
            ),
          ),
        ],
      ),
    ),
  );

  Widget _legend(AppLocalizations l) {
    Widget item(String tag, Color c, String word) => Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          tag,
          textDirection: TextDirection.ltr,
          style: TextStyle(
            fontFamily: 'Orbitron',
            fontWeight: FontWeight.w900,
            fontSize: 12,
            color: c,
          ),
        ),
        const SizedBox(width: 5),
        Text(
          word,
          style: const TextStyle(
            fontFamily: 'Lalezar',
            fontSize: 14,
            color: NxLuxe.text,
          ),
        ),
      ],
    );
    return Wrap(
      alignment: WrapAlignment.spaceEvenly,
      spacing: 14,
      runSpacing: 6,
      children: [
        item('NX', NxLuxe.gold, l.nxLuxeGood),
        item('NG', NxLuxe.cyan, l.nxLuxeUncertain),
        item('NG', NxLuxe.red, l.nxLuxeFail),
      ],
    );
  }
}

/// One service: its tile, name, the flowing arrow and the badge.
class _NxRow extends StatelessWidget {
  const _NxRow({
    required this.service,
    required this.verdict,
    required this.flow,
  });

  final NxLuxeService service;
  final NxVerdict verdict;
  final Animation<double> flow;

  @override
  Widget build(BuildContext context) {
    final pending = verdict == NxVerdict.pending;
    final arrow = pending ? service.color : NxLuxe.of(verdict);
    final rtl = Directionality.of(context) == TextDirection.rtl;
    return Container(
      margin: const EdgeInsets.only(bottom: 9),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        color: Colors.white.withValues(alpha: 0.05),
        border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
      ),
      child: Row(
        children: [
          _tile(),
          const SizedBox(width: 10),
          Text(
            service.name,
            textDirection: TextDirection.ltr,
            style: const TextStyle(
              fontFamily: 'Sora',
              fontWeight: FontWeight.w700,
              fontSize: 15,
              color: NxLuxe.text,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: SizedBox(
              height: 14,
              child: RepaintBoundary(
                child: CustomPaint(
                  painter: _FlowArrowPainter(
                    color: arrow,
                    flow: flow,
                    animate: pending,
                    rtl: rtl,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          NxBadge(verdict: verdict),
        ],
      ),
    );
  }

  Widget _tile() {
    final light = service.color.computeLuminance() > 0.6;
    return Container(
      width: 40,
      height: 40,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color.lerp(service.color, Colors.white, 0.18)!,
            service.color,
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: service.color.withValues(alpha: 0.35),
            blurRadius: 10,
          ),
        ],
      ),
      child: Text(
        service.letter,
        textDirection: TextDirection.ltr,
        style: TextStyle(
          fontFamily: 'Orbitron',
          fontWeight: FontWeight.w900,
          fontSize: 17,
          color: light ? const Color(0xFF111111) : Colors.white,
        ),
      ),
    );
  }
}

/// The neon result badge: NX gold, NG cyan, NG red; dots while pending.
class NxBadge extends StatelessWidget {
  const NxBadge({super.key, required this.verdict});

  final NxVerdict verdict;

  @override
  Widget build(BuildContext context) {
    final c = NxLuxe.of(verdict);
    final (label, fill) = switch (verdict) {
      NxVerdict.good => ('NX', NxLuxe.goldDeep),
      NxVerdict.uncertain => ('NG', NxLuxe.cyanDeep),
      NxVerdict.fail => ('NG', NxLuxe.redDeep),
      NxVerdict.pending => ('··', Colors.transparent),
    };
    final lit = verdict != NxVerdict.pending;
    return Container(
      width: 54,
      height: 32,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(9),
        color: fill.withValues(alpha: 0.85),
        border: Border.all(
          color: c.withValues(alpha: lit ? 1 : 0.4),
          width: 1.6,
        ),
        boxShadow: lit
            ? [BoxShadow(color: c.withValues(alpha: 0.45), blurRadius: 12)]
            : null,
      ),
      child: Text(
        label,
        textDirection: TextDirection.ltr,
        style: TextStyle(
          fontFamily: 'Orbitron',
          fontWeight: FontWeight.w900,
          fontSize: 15,
          color: c,
          shadows: lit ? [Shadow(color: c, blurRadius: 8)] : null,
        ),
      ),
    );
  }
}

/// A dashed line with a dotted head, from the tile toward the badge (the
/// row's start to its end, whichever side that is); the dashes flow while
/// [animate].
class _FlowArrowPainter extends CustomPainter {
  _FlowArrowPainter({
    required this.color,
    required this.flow,
    required this.animate,
    required this.rtl,
  }) : super(repaint: animate ? flow : null);

  final Color color;
  final Animation<double> flow;
  final bool animate;
  final bool rtl;

  static const _dash = 9.0, _gap = 7.0;

  @override
  void paint(Canvas canvas, Size size) {
    if (size.width < 24) return;
    final y = size.height / 2;
    // Positions measured from the start (tile side); x() maps to canvas.
    double x(double d) => rtl ? size.width - d : d;
    final paint = Paint()
      ..color = color
      ..strokeWidth = 2.2
      ..strokeCap = StrokeCap.round;
    const head = 20.0;
    final end = size.width - head;
    final shift = animate ? flow.value * (_dash + _gap) : 0.0;
    for (var d = -(_dash + _gap) + shift; d < end; d += _dash + _gap) {
      final a = d.clamp(0.0, end), b = (d + _dash).clamp(0.0, end);
      if (b > a) canvas.drawLine(Offset(x(a), y), Offset(x(b), y), paint);
    }
    // The head: three small dots and a chevron.
    final dots = Paint()..color = Colors.white.withValues(alpha: 0.9);
    for (var i = 0; i < 3; i++) {
      canvas.drawCircle(Offset(x(end + 2 + i * 4.0), y), 1.4, dots);
    }
    final tip = size.width;
    final path = Path()
      ..moveTo(x(tip - 7), y - 5)
      ..lineTo(x(tip), y)
      ..lineTo(x(tip - 7), y + 5);
    canvas.drawPath(
      path,
      paint
        ..style = PaintingStyle.stroke
        ..strokeJoin = StrokeJoin.round,
    );
  }

  @override
  bool shouldRepaint(_FlowArrowPainter old) =>
      old.color != color || old.animate != animate || old.rtl != rtl;
}

/// The subtitle for a config: "protocol · country · ping", with the
/// Latin parts kept left to right.
String nxLuxeSubtitle({
  required String protocol,
  String? country,
  int? pingMs,
}) => [
  ltr(protocol),
  if (country != null && country.isNotEmpty) country,
  if (pingMs != null && pingMs >= 0) ltr('$pingMs ms'),
].join(' · ');
