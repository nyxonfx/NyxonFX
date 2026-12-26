import 'dart:async';
import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../app_settings.dart';
import '../l10n/app_localizations.dart';
import 'edge_panel.dart';
import 'nyx_platform.dart';
import 'nyx_settings_page.dart';
import 'nyx_theme.dart';
import 'nyx_widgets.dart';

/// The splash, "Glitch Cyberpunk": pure black, a synthwave grid floor
/// running into the distance, the NFX mark flickering on with a cyan and
/// magenta split and short glitches, scan lines, the name in Orbitron and a
/// segmented bar filling; then [onDone]. Reduced motion shows it still.
class NyxSplash extends StatefulWidget {
  const NyxSplash({super.key, required this.onDone});

  final VoidCallback onDone;

  @override
  State<NyxSplash> createState() => _NyxSplashState();
}

class _NyxSplashState extends State<NyxSplash> with TickerProviderStateMixin {
  static const cyan = Color(0xFF00E5FF);
  static const magenta = Color(0xFFFF2BD6);

  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1800),
  );

  /// The grid floor's run towards the viewer, one line spacing a loop.
  late final AnimationController _run = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  );
  Timer? _still;
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    final still = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    if (still) {
      _c.value = 1;
      _still = Timer(const Duration(milliseconds: 700), _done);
    } else {
      _run.repeat();
      _c.forward().whenComplete(_done);
    }
  }

  void _done() {
    if (mounted) widget.onDone();
  }

  @override
  void dispose() {
    _still?.cancel();
    _c.dispose();
    _run.dispose();
    super.dispose();
  }

  /// How hard it glitches at [t]: short bursts, a faint split between.
  static double _glitch(double t) {
    const bursts = [(0.14, 0.22), (0.43, 0.48), (0.68, 0.73), (0.9, 0.93)];
    for (final (a, b) in bursts) {
      if (t >= a && t <= b) return 1;
    }
    return 0;
  }

  /// The mark flickering on, like a neon tube.
  static double _flicker(double t) {
    if (t < 0.03) return 0;
    if (t < 0.06) return 0.7;
    if (t < 0.08) return 0.1;
    if (t < 0.11) return 0.9;
    if (t < 0.12) return 0.3;
    return 1;
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Scaffold(
      backgroundColor: Colors.black,
      body: AnimatedBuilder(
        animation: Listenable.merge([_c, _run]),
        builder: (context, _) {
          final t = _c.value;
          double part(double a, double b, [Curve curve = Curves.easeOut]) =>
              curve.transform(((t - a) / (b - a)).clamp(0.0, 1.0));
          final burst = _glitch(t);
          // A new jitter every few frames, the same on every run.
          final frame = (t * 40).floor();
          final rnd = math.Random(frame * 7 + 3);
          final split = 2.5 + burst * (5 + rnd.nextDouble() * 7);
          final name = part(0.28, 0.5);
          final bar = part(0.3, 0.97, Curves.easeInOut);
          return Stack(
            fit: StackFit.expand,
            children: [
              CustomPaint(
                painter: _GridFloorPainter(
                  run: _run.value,
                  reveal: part(0, 0.3),
                  cyan: cyan,
                  magenta: magenta,
                ),
              ),
              SafeArea(
                child: Column(
                  children: [
                    const Spacer(flex: 5),
                    Opacity(
                      opacity: _flicker(t),
                      child: Transform.scale(
                        scale: 0.92 + 0.08 * part(0, 0.25, Curves.easeOutBack),
                        child: _GlitchMark(
                          size: 200,
                          split: split,
                          burst: burst,
                          seed: frame,
                        ),
                      ),
                    ),
                    const SizedBox(height: 26),
                    Opacity(
                      opacity: name,
                      child: Transform.translate(
                        offset: Offset(
                          burst * (rnd.nextDouble() - 0.5) * 10,
                          10 * (1 - name),
                        ),
                        child: const _SplashWordmark(),
                      ),
                    ),
                    const SizedBox(height: 26),
                    Opacity(
                      opacity: part(0.25, 0.4),
                      child: _SegmentedBar(
                        value: bar,
                        cyan: cyan,
                        magenta: magenta,
                      ),
                    ),
                    const Spacer(flex: 6),
                    Opacity(
                      opacity: part(0.45, 0.7),
                      child: Text(
                        l.nyxSplashBy,
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.55),
                          fontSize: 12.5,
                          letterSpacing: 1.2,
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                  ],
                ),
              ),
              IgnorePointer(
                child: CustomPaint(
                  painter: _ScanlinePainter(t: t, burst: burst, seed: frame),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

/// The NFX mark with a cyan and a magenta copy split apart; in a burst it
/// is cut into bands that slip sideways.
class _GlitchMark extends StatelessWidget {
  const _GlitchMark({
    required this.size,
    required this.split,
    required this.burst,
    required this.seed,
  });

  final double size;
  final double split;
  final double burst;
  final int seed;

  @override
  Widget build(BuildContext context) {
    // The cyan to magenta mark, whatever the theme (the splash's colors).
    Widget art() => Image.asset(
      'assets/nyx/mark_cyan.webp',
      width: size,
      height: size,
      cacheWidth: nyxCacheSize(context, size),
      fit: BoxFit.contain,
      errorBuilder: (_, _, _) => NyxMark(size: size),
    );
    Widget tinted(Color c) => ColorFiltered(
      colorFilter: ColorFilter.mode(c, BlendMode.srcIn),
      child: art(),
    );
    final Widget mark;
    if (burst > 0) {
      final rnd = math.Random(seed * 13 + 1);
      const bands = 6;
      mark = Stack(
        children: [
          for (var i = 0; i < bands; i++)
            ClipRect(
              clipper: _BandClipper(i / bands, (i + 1) / bands),
              child: Transform.translate(
                offset: Offset(
                  rnd.nextDouble() < 0.5 ? 0 : (rnd.nextDouble() - 0.5) * 26,
                  0,
                ),
                child: art(),
              ),
            ),
        ],
      );
    } else {
      mark = art();
    }
    return SizedBox.square(
      dimension: size,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // The bloom behind it.
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    const Color(0xFFFF2BD6).withValues(alpha: 0.22),
                    const Color(0xFF00E5FF).withValues(alpha: 0.10),
                    Colors.transparent,
                  ],
                  stops: const [0, 0.5, 1],
                ),
              ),
            ),
          ),
          Transform.translate(
            offset: Offset(-split, 0),
            child: Opacity(
              opacity: 0.75,
              child: tinted(const Color(0xFF00E5FF)),
            ),
          ),
          Transform.translate(
            offset: Offset(split, 0),
            child: Opacity(
              opacity: 0.75,
              child: tinted(const Color(0xFFFF2BD6)),
            ),
          ),
          mark,
        ],
      ),
    );
  }
}

class _BandClipper extends CustomClipper<Rect> {
  _BandClipper(this.top, this.bottom);

  final double top;
  final double bottom;

  @override
  Rect getClip(Size size) => Rect.fromLTRB(
    -size.width,
    size.height * top,
    size.width * 2,
    size.height * bottom,
  );

  @override
  bool shouldReclip(_BandClipper old) => old.top != top || old.bottom != bottom;
}

/// "NyxonFX" in Orbitron, cyan into magenta, glowing.
class _SplashWordmark extends StatelessWidget {
  const _SplashWordmark();

  @override
  Widget build(BuildContext context) {
    const style = TextStyle(
      fontFamily: 'Orbitron',
      fontSize: 36,
      fontVariations: [FontVariation('wght', 600)],
      letterSpacing: 1.5,
      color: Colors.white,
    );
    return Stack(
      children: [
        // The glow.
        Text(
          'NyxonFX',
          textDirection: TextDirection.ltr,
          style: style.copyWith(
            color: Colors.transparent,
            shadows: const [
              Shadow(color: Color(0xFF00E5FF), blurRadius: 18),
              Shadow(color: Color(0xFFFF2BD6), blurRadius: 30),
            ],
          ),
        ),
        ShaderMask(
          shaderCallback: (r) => const LinearGradient(
            colors: [Color(0xFF7DF9FF), Color(0xFFFF6BE6)],
          ).createShader(r),
          child: const Text(
            'NyxonFX',
            textDirection: TextDirection.ltr,
            style: style,
          ),
        ),
      ],
    );
  }
}

/// The loading bar: neon segments lighting up from cyan to magenta.
class _SegmentedBar extends StatelessWidget {
  const _SegmentedBar({
    required this.value,
    required this.cyan,
    required this.magenta,
  });

  final double value;
  final Color cyan;
  final Color magenta;

  static const count = 20;

  @override
  Widget build(BuildContext context) {
    final lit = (value * count).round();
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Container(
        width: 236,
        height: 20,
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: magenta.withValues(alpha: 0.7), width: 1.3),
          boxShadow: [
            BoxShadow(color: magenta.withValues(alpha: 0.35), blurRadius: 12),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (var i = 0; i < count; i++) ...[
              if (i > 0) const SizedBox(width: 2.5),
              Expanded(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(1.5),
                    color: i < lit
                        ? Color.lerp(cyan, magenta, i / (count - 1))
                        : Colors.white.withValues(alpha: 0.06),
                    boxShadow: i < lit
                        ? [
                            BoxShadow(
                              color: Color.lerp(
                                cyan,
                                magenta,
                                i / (count - 1),
                              )!.withValues(alpha: 0.7),
                              blurRadius: 6,
                            ),
                          ]
                        : null,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// The synthwave floor: lines running to a vanishing point on the
/// horizon, cross lines coming closer as [run] goes from 0 to 1, fading
/// into the distance.
class _GridFloorPainter extends CustomPainter {
  _GridFloorPainter({
    required this.run,
    required this.reveal,
    required this.cyan,
    required this.magenta,
  });

  final double run;
  final double reveal;
  final Color cyan;
  final Color magenta;

  @override
  void paint(Canvas canvas, Size size) {
    if (reveal <= 0) return;
    final w = size.width, h = size.height;
    final horizon = h * 0.7;
    final depth = h - horizon;
    final floor = Rect.fromLTRB(0, horizon, w, h);
    final colors = LinearGradient(colors: [cyan, magenta, cyan])
        .createShader(floor);
    canvas.save();
    canvas.clipRect(floor);
    final line = Paint()
      ..shader = colors
      ..strokeWidth = 1.1;
    final glow = Paint()
      ..shader = colors
      ..strokeWidth = 3
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3);
    void draw(Offset a, Offset b, double alpha) {
      final k = (alpha * reveal).clamp(0.0, 1.0);
      if (k <= 0.01) return;
      glow.color = Colors.white.withValues(alpha: 0.35 * k);
      line.color = Colors.white.withValues(alpha: 0.9 * k);
      canvas.drawLine(a, b, glow..blendMode = BlendMode.srcOver);
      canvas.drawLine(a, b, line);
    }

    final vanish = Offset(w / 2, horizon);
    for (var i = -14; i <= 14; i++) {
      final bottom = Offset(w / 2 + i * w * 0.16, h);
      // Brighter near the viewer.
      draw(vanish, bottom, 0.55);
    }
    for (var k = 0; k < 16; k++) {
      final d = 0.5 + k - run;
      if (d <= 0.2) continue;
      final y = horizon + depth * 0.55 / d;
      if (y > h + 2) continue;
      draw(Offset(0, y), Offset(w, y), ((y - horizon) / depth) * 0.9);
    }
    canvas.restore();
    // Fade the floor into the dark near the horizon.
    canvas.drawRect(
      Rect.fromLTRB(0, horizon, w, horizon + depth * 0.35),
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Colors.black, Color(0x00000000)],
        ).createShader(Rect.fromLTRB(0, horizon, w, horizon + depth * 0.35)),
    );
    // The horizon's glow.
    canvas.drawRect(
      Rect.fromLTRB(0, horizon - 40, w, horizon + 30),
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            magenta.withValues(alpha: 0),
            magenta.withValues(alpha: 0.12 * reveal),
            magenta.withValues(alpha: 0),
          ],
        ).createShader(Rect.fromLTRB(0, horizon - 40, w, horizon + 30)),
    );
  }

  @override
  bool shouldRepaint(_GridFloorPainter old) =>
      old.run != run || old.reveal != reveal;
}

/// CRT scan lines over everything, a soft band rolling down, and noise
/// bars in a glitch.
class _ScanlinePainter extends CustomPainter {
  _ScanlinePainter({required this.t, required this.burst, required this.seed});

  final double t;
  final double burst;
  final int seed;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width, h = size.height;
    final dark = Paint()..color = Colors.black.withValues(alpha: 0.22);
    for (var y = 0.0; y < h; y += 3) {
      canvas.drawRect(Rect.fromLTWH(0, y, w, 1), dark);
    }
    final band = h * ((t * 1.6) % 1.0);
    final rect = Rect.fromLTWH(0, band - 60, w, 120);
    canvas.drawRect(
      rect,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.white.withValues(alpha: 0),
            Colors.white.withValues(alpha: 0.03),
            Colors.white.withValues(alpha: 0),
          ],
        ).createShader(rect),
    );
    if (burst > 0) {
      final rnd = math.Random(seed * 31 + 7);
      for (var i = 0; i < 3; i++) {
        final y = rnd.nextDouble() * h;
        canvas.drawRect(
          Rect.fromLTWH(0, y, w, 1 + rnd.nextDouble() * 3),
          Paint()
            ..color =
                (i.isEven ? const Color(0xFF00E5FF) : const Color(0xFFFF2BD6))
                    .withValues(alpha: 0.25),
        );
      }
    }
  }

  @override
  bool shouldRepaint(_ScanlinePainter old) =>
      old.t != t || old.burst != burst || old.seed != seed;
}

/// The first-run screen: the rules to accept, the permissions to allow
/// (the VPN, notifications, running in the background), and on a Samsung
/// phone the required Edge panel step. Accept & Continue once the rules
/// are accepted (and the Edge panel confirmed on a Samsung phone).
class NyxRulesPage extends StatefulWidget {
  const NyxRulesPage({super.key, required this.settings});

  final AppSettings settings;

  @override
  State<NyxRulesPage> createState() => _NyxRulesPageState();
}

class _NyxRulesPageState extends State<NyxRulesPage>
    with WidgetsBindingObserver {
  bool _accepted = false;
  bool _samsung = false;
  NyxPermissions _perms = const NyxPermissions(false, false, false);
  Timer? _recheck;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    NyxPlatform.isSamsung().then((v) {
      if (mounted) setState(() => _samsung = v);
    });
    _refresh();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _recheck?.cancel();
    super.dispose();
  }

  /// Back from a system dialog or settings page: what is allowed now.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _refresh();
  }

  Future<void> _refresh() async {
    final p = await NyxPlatform.permissions();
    if (mounted) setState(() => _perms = p);
  }

  /// A permission prompt answers in a moment; look again shortly after.
  void _soon() {
    _recheck?.cancel();
    _recheck = Timer(const Duration(milliseconds: 1500), _refresh);
  }

  bool get _canContinue =>
      _accepted && (!_samsung || widget.settings.edgePanelConfirmed);

  void _continue() => widget.settings.update(nyxOnboarded: true);

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final accent = NyxScope.of(context).accent;
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: NyxBackground(
        child: SafeArea(
          child: ListenableBuilder(
            listenable: widget.settings,
            builder: (context, _) => ListView(
              padding: const EdgeInsets.fromLTRB(18, 12, 18, 24),
              children: [
                Row(
                  children: [
                    const Spacer(),
                    const NyxLogo(size: 54),
                    Expanded(
                      child: Align(
                        alignment: AlignmentDirectional.centerEnd,
                        child: NyxLanguageSwitch(settings: widget.settings),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  l.nyxBeforeYouStart,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w700,
                    color: accent,
                    shadows: [Shadow(color: accent, blurRadius: 16)],
                  ),
                ),
                const SizedBox(height: 18),
                NyxGlass(
                  skew: -0.08,
                  padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _title(l.nyxTermsTitle),
                      for (final (i, rule) in [
                        l.nyxRule1,
                        l.nyxRule2,
                        l.nyxRule3,
                        l.nyxRule4,
                      ].indexed)
                        _Rule(number: i + 1, text: rule),
                      CheckboxListTile(
                        value: _accepted,
                        onChanged: (v) =>
                            setState(() => _accepted = v ?? false),
                        contentPadding: EdgeInsets.zero,
                        controlAffinity: ListTileControlAffinity.leading,
                        title: Text(
                          l.nyxAcceptTerms,
                          style: const TextStyle(color: NyxColors.text),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                NyxGlass(
                  skew: -0.08,
                  padding: const EdgeInsets.fromLTRB(16, 14, 8, 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _title(l.nyxPermissions),
                      _Permission(
                        icon: Icons.vpn_key_rounded,
                        title: l.nyxPermVpn,
                        allowed: _perms.vpn,
                        onAllow: () async {
                          await NyxPlatform.requestVpn();
                          await _refresh();
                        },
                      ),
                      _Permission(
                        icon: Icons.notifications_active_outlined,
                        title: l.nyxPermNotifications,
                        allowed: _perms.notifications,
                        onAllow: () async {
                          await NyxPlatform.requestNotifications();
                          _soon();
                        },
                      ),
                      _Permission(
                        icon: Icons.battery_saver_outlined,
                        title: l.nyxPermBackground,
                        allowed: _perms.battery,
                        onAllow: () async {
                          await NyxPlatform.requestIgnoreBattery();
                          _soon();
                        },
                      ),
                    ],
                  ),
                ),
                if (_samsung) ...[
                  const SizedBox(height: 16),
                  EdgePanelCard(
                    required: true,
                    confirmed: widget.settings.edgePanelConfirmed,
                    onConfirmed: (v) =>
                        widget.settings.update(edgePanelConfirmed: v),
                  ),
                ],
                const SizedBox(height: 22),
                NyxButton(
                  filled: true,
                  label: l.nyxAcceptContinue,
                  onPressed: _canContinue ? _continue : null,
                ),
                if (!_canContinue)
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(
                      _accepted ? l.nyxEdgeNeeded : l.nyxAcceptNeeded,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: NyxColors.muted,
                        fontSize: 13,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _title(String text) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Text(
      text,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w700,
        color: NyxColors.text,
      ),
    ),
  );
}

class _Rule extends StatelessWidget {
  const _Rule({required this.number, required this.text});

  final int number;
  final String text;

  @override
  Widget build(BuildContext context) {
    final accent = NyxScope.of(context).accent;
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          color: Colors.white.withValues(alpha: 0.05),
          border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
        ),
        child: Row(
          children: [
            Text(
              '$number.',
              style: const TextStyle(
                color: NyxColors.muted,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(width: 10),
            Icon(Icons.check_circle_rounded, color: accent, size: 20),
            const SizedBox(width: 10),
            Expanded(
              child: Text(text, style: const TextStyle(color: NyxColors.text)),
            ),
          ],
        ),
      ),
    );
  }
}

class _Permission extends StatelessWidget {
  const _Permission({
    required this.icon,
    required this.title,
    required this.allowed,
    required this.onAllow,
  });

  final IconData icon;
  final String title;
  final bool allowed;
  final Future<void> Function() onAllow;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final accent = NyxScope.of(context).accent;
    return ListTile(
      dense: true,
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon, color: accent),
      title: Text(title, style: const TextStyle(color: NyxColors.text)),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            allowed ? l.nyxAllowed : l.nyxAllow,
            style: TextStyle(color: allowed ? NyxColors.good : accent),
          ),
          Switch(value: allowed, onChanged: allowed ? null : (_) => onAllow()),
        ],
      ),
      onTap: allowed ? null : onAllow,
    );
  }
}
