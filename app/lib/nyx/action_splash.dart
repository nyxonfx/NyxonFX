import 'dart:async';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/scheduler.dart';
import 'package:material_ui/material_ui.dart';

/// NyxonFX's launch splash, "Action": the user's own artwork (the NX shield
/// bursting out of stone shards over a hex-grid floor, the name, "Free.
/// Fast. Fearless." and a progress bar), brought to life without changing
/// its look. The artwork is one image (assets/nyx/splash/splash_action.webp,
/// made by tool/nyx/splash_action.py) drawn whole, centered and contained,
/// on its own background color; the animation draws parts of it:
///
///  * the floor and the empty background fade in, a glow sweeps the grid;
///  * the shield punches in (0.6, 1.05, 1.0), then a flash and a camera
///    shake as the shards around it fly out to where they rest in the
///    artwork, with sparks, debris and lightning;
///  * the name is written in from the left with a bright edge, then the
///    tagline fades in;
///  * the bar (the artwork's own bar is cut out; this one is drawn live at
///    its place) fills, holding short of full until [isReady] says the app
///    is ready, then it zooms and fades into the app.
///
/// The last frame is the artwork itself with a full bar. A tap skips it;
/// reduced motion shows the last frame still. [fullEffects] adds the
/// heavier glows and more sparks; without it the splash stays light for
/// low-end phones.
class NyxActionSplash extends StatefulWidget {
  const NyxActionSplash({
    super.key,
    required this.onDone,
    this.onReady,
    this.isReady,
    this.fullEffects = false,
  });

  /// After the splash is gone.
  final VoidCallback onDone;

  /// When the splash starts to leave: the app can build beneath it.
  final VoidCallback? onReady;

  /// Whether the app is ready (null: always), checked on every frame.
  final bool Function()? isReady;

  final bool fullEffects;

  /// The artwork's background: the native launch screen's color too
  /// (android/app/src/main/res/values/colors.xml, nyx_splash_background).
  static const background = Color(0xFF131419);
  static const backgroundBottom = Color(0xFF111217);
  static const asset = 'assets/nyx/splash/splash_action.webp';

  /// The artwork's size in its own units (the image is twice this).
  static const artSize = Size(632, 1355);

  /// The timeline, in seconds.
  static const holdAt = 2.4;
  static const exitFor = 0.36;

  /// The longest the bar waits for [isReady].
  static const readyTimeout = 4.0;

  @override
  State<NyxActionSplash> createState() => _NyxActionSplashState();
}

class _NyxActionSplashState extends State<NyxActionSplash>
    with SingleTickerProviderStateMixin {
  late final Ticker _ticker = createTicker(_tick);
  ui.Image? _art;
  ImageStream? _stream;
  ImageStreamListener? _listener;
  Timer? _loadTimeout;
  Timer? _stillTimer;
  bool _started = false;
  bool _still = false;
  bool _finished = false;

  double _t = 0;
  double _lastT = 0;
  double _bar = 0;
  double? _exitAt;

  late final _SplashParticles _particles = _SplashParticles(widget.fullEffects);

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    _still = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    final mq = MediaQuery.maybeOf(context);
    final px = mq == null ? 0 : (mq.size.width * mq.devicePixelRatio).ceil();
    // The image is 1264 px wide; a smaller screen decodes it smaller.
    final provider = ResizeImage.resizeIfNeeded(
      px > 0 && px < 1264 ? px : null,
      null,
      const AssetImage(NyxActionSplash.asset),
    );
    final stream = provider.resolve(createLocalImageConfiguration(context));
    final listener = ImageStreamListener(_loaded, onError: (_, _) => _skip());
    _stream = stream;
    _listener = listener;
    stream.addListener(listener);
    // An image that does not come at all: straight into the app.
    _loadTimeout = Timer(const Duration(milliseconds: 1500), () {
      if (_art == null) _skip();
    });
  }

  void _loaded(ImageInfo info, bool _) {
    if (!mounted || _finished) {
      info.dispose();
      return;
    }
    _loadTimeout?.cancel();
    _art?.dispose();
    setState(() => _art = info.image);
    if (_art != null && !_ticker.isActive && _exitAt == null) {
      if (_still) {
        _t = NyxActionSplash.holdAt;
        _bar = 1;
        _stillTimer = Timer(const Duration(milliseconds: 700), _skip);
      } else {
        _ticker.start();
      }
    }
  }

  bool get _ready => widget.isReady?.call() ?? true;

  void _tick(Duration elapsed) {
    final t = elapsed.inMicroseconds / 1e6;
    final dt = (t - _lastT).clamp(0.0, 0.1);
    _lastT = t;
    // The bar's own pace, held short of full until the app is ready.
    var target = Curves.easeInOutCubic.transform(
      ((t - 0.7) / 1.5).clamp(0.0, 1.0),
    );
    if (!_ready && t < NyxActionSplash.readyTimeout) {
      target = math.min(target, 0.88);
    }
    if (target > _bar) _bar = math.min(target, _bar + dt * 2.2);
    if (_exitAt == null && t >= NyxActionSplash.holdAt && _bar >= 0.999) {
      _beginExit(t);
    }
    final exitAt = _exitAt;
    if (exitAt != null && t - exitAt >= NyxActionSplash.exitFor) {
      _finish();
      return;
    }
    setState(() => _t = t);
  }

  void _beginExit(double t) {
    _exitAt = t;
    widget.onReady?.call();
  }

  /// A tap, reduced motion or a missing image: leave now.
  void _skip() {
    if (_finished || !mounted) return;
    if (_still || _art == null) {
      _finish();
      return;
    }
    if (_exitAt != null) return;
    // The rest of the way in one quick exit, from the frame shown.
    if (!_ticker.isActive) _ticker.start();
    setState(() => _beginExit(_t));
  }

  void _finish() {
    if (_finished) return;
    _finished = true;
    _ticker.stop();
    if (_exitAt == null) widget.onReady?.call();
    widget.onDone();
  }

  @override
  void dispose() {
    _loadTimeout?.cancel();
    _stillTimer?.cancel();
    final listener = _listener;
    if (listener != null) _stream?.removeListener(listener);
    _ticker.dispose();
    _art?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final art = _art;
    final exitAt = _exitAt;
    final e = exitAt == null
        ? 0.0
        : Curves.easeInCubic.transform(
            ((_t - exitAt) / NyxActionSplash.exitFor).clamp(0.0, 1.0),
          );
    Widget scene = CustomPaint(
      painter: art == null
          ? null
          : _ActionSplashPainter(
              art: art,
              t: _t,
              bar: _bar,
              full: widget.fullEffects,
              particles: _particles,
            ),
      child: const SizedBox.expand(),
    );
    if (e > 0) {
      scene = Opacity(
        opacity: 1 - e,
        child: Transform.scale(scale: 1 + 0.14 * e, child: scene),
      );
    }
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: _skip,
      child: Semantics(
        label: 'NyxonFX',
        image: true,
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                NyxActionSplash.background.withValues(alpha: 1 - e),
                NyxActionSplash.backgroundBottom.withValues(alpha: 1 - e),
              ],
            ),
          ),
          child: scene,
        ),
      ),
    );
  }
}

/// The sparks and the debris, the same on every run.
class _SplashParticles {
  _SplashParticles(bool full) {
    final rnd = math.Random(20261230);
    final sparkCount = full ? 150 : 64;
    for (var i = 0; i < sparkCount; i++) {
      final a = rnd.nextDouble() * math.pi * 2;
      final r = 0.55 + rnd.nextDouble() * 0.4;
      final second = i % 5 == 4;
      sparks.add(
        _Spark(
          origin: _shieldCenter.translate(
            math.cos(a) * _shieldE.width * r,
            math.sin(a) * _shieldE.height * r,
          ),
          dir: Offset(math.cos(a), math.sin(a)),
          speed: 260 + rnd.nextDouble() * 820,
          start: (second ? 0.62 : 0.42) + rnd.nextDouble() * 0.14,
          life: 0.35 + rnd.nextDouble() * 0.6,
          color: switch (rnd.nextInt(5)) {
            0 || 1 || 2 => _cyan,
            3 => _violet,
            _ => const Color(0xFFE9FFFF),
          },
          width: 1.4 + rnd.nextDouble() * 1.6,
        ),
      );
    }
    final debrisCount = full ? 12 : 7;
    for (var i = 0; i < debrisCount; i++) {
      final a = (i / debrisCount) * math.pi * 2 + rnd.nextDouble() * 0.5;
      final sides = 4 + rnd.nextInt(2);
      final size = 6 + rnd.nextDouble() * 9;
      final shape = <Offset>[
        for (var k = 0; k < sides; k++)
          Offset.fromDirection(
            k / sides * math.pi * 2 + rnd.nextDouble() * 0.6,
            size * (0.6 + rnd.nextDouble() * 0.5),
          ),
      ];
      debris.add(
        _Debris(
          origin: _shieldCenter.translate(
            math.cos(a) * _shieldE.width * 0.8,
            math.sin(a) * _shieldE.height * 0.8,
          ),
          dir: Offset(math.cos(a), math.sin(a)),
          speed: 320 + rnd.nextDouble() * 520,
          spin: (rnd.nextDouble() - 0.5) * 14,
          life: 0.7 + rnd.nextDouble() * 0.45,
          shape: shape,
        ),
      );
    }
  }

  final sparks = <_Spark>[];
  final debris = <_Debris>[];
}

class _Spark {
  const _Spark({
    required this.origin,
    required this.dir,
    required this.speed,
    required this.start,
    required this.life,
    required this.color,
    required this.width,
  });

  final Offset origin;
  final Offset dir;
  final double speed;
  final double start;
  final double life;
  final Color color;
  final double width;
}

class _Debris {
  const _Debris({
    required this.origin,
    required this.dir,
    required this.speed,
    required this.spin,
    required this.life,
    required this.shape,
  });

  final Offset origin;
  final Offset dir;
  final double speed;
  final double spin;
  final double life;
  final List<Offset> shape;
}

const _cyan = Color(0xFF5FF6FF);
const _violet = Color(0xFF9B6BFF);

/// The shield's center and the ellipse its body fits, in artwork units.
const _shieldCenter = Offset(318, 556);
const _shieldE = Size(240, 285);

/// Where the name and the tagline are in the artwork.
const _titleTop = 992.0, _titleBottom = 1145.0;
const _titleLeft = 40.0, _titleRight = 600.0;
const _tagTop = 1138.0, _tagBottom = 1205.0;

/// The floor's grid.
const _floorTop = 832.0, _floorBottom = 1004.0;

/// Where the shield's layers end, above the floor.
const _shieldBottom = 842.0;

/// The bar's track, as drawn in the artwork.
final _track = RRect.fromLTRBR(69, 1276, 561, 1291, const Radius.circular(7.5));
const _fillLeft = 74.0, _fillRight = 556.0;
const _fillTop = 1280.5, _fillBottom = 1286.5;

/// The lightning: from the shield's rim out to the shards.
const _bolts = [
  (Offset(148, 470), Offset(66, 432)),
  (Offset(498, 452), Offset(590, 398)),
  (Offset(132, 612), Offset(58, 690)),
  (Offset(508, 640), Offset(592, 704)),
  (Offset(352, 330), Offset(392, 222)),
  (Offset(256, 336), Offset(194, 262)),
  (Offset(440, 712), Offset(500, 806)),
  (Offset(206, 724), Offset(126, 792)),
];

double _part(double t, double a, double b, [Curve curve = Curves.linear]) =>
    curve.transform(((t - a) / (b - a)).clamp(0.0, 1.0));

class _ActionSplashPainter extends CustomPainter {
  _ActionSplashPainter({
    required this.art,
    required this.t,
    required this.bar,
    required this.full,
    required this.particles,
  });

  final ui.Image art;
  final double t;
  final double bar;
  final bool full;
  final _SplashParticles particles;

  static const _impact = 0.42;
  static final _artRect = Offset.zero & NyxActionSplash.artSize;

  late final Rect _src = Rect.fromLTWH(
    0,
    0,
    art.width.toDouble(),
    art.height.toDouble(),
  );

  final _image = Paint()..filterQuality = FilterQuality.medium;

  /// The artwork added on top of itself, its background taken off first,
  /// so only what shines brightens: [alpha] of it.
  static Paint _shine(double alpha) {
    final k = alpha * 1.25;
    const floor = 24.0;
    return Paint()
      ..blendMode = BlendMode.plus
      ..filterQuality = FilterQuality.medium
      ..colorFilter = ColorFilter.matrix([
        k, 0, 0, 0, -floor * k, //
        0, k, 0, 0, -floor * k, //
        0, 0, k, 0, -floor * k, //
        0, 0, 0, 1, 0,
      ]);
  }

  void _drawArt(Canvas canvas, [Paint? paint]) =>
      canvas.drawImageRect(art, _src, _artRect, paint ?? _image);

  /// The ellipse mask around the shield: [stops] in units of [_shieldE].
  void _ellipse(
    Canvas canvas,
    Paint paint,
    List<Color> colors,
    List<double> stops,
  ) {
    final outer = stops.last;
    canvas.save();
    canvas.translate(_shieldCenter.dx, _shieldCenter.dy);
    canvas.scale(_shieldE.width, _shieldE.height);
    paint.shader = ui.Gradient.radial(Offset.zero, outer, colors, [
      for (final s in stops) s / outer,
    ]);
    canvas.drawRect(Rect.fromCircle(center: Offset.zero, radius: outer), paint);
    canvas.restore();
  }

  /// Keeps only what is above the floor in the layer being drawn: the
  /// floor stays in place while the shield and its shards move.
  void _aboveFloor(Canvas canvas) => canvas.drawRect(
    _artRect,
    Paint()
      ..blendMode = BlendMode.dstIn
      ..shader = ui.Gradient.linear(
        const Offset(0, _shieldBottom - 40),
        const Offset(0, _shieldBottom + 10),
        const [Color(0xFF000000), Color(0x00000000)],
      ),
  );

  @override
  void paint(Canvas canvas, Size size) {
    final s = math.min(
      size.width / NyxActionSplash.artSize.width,
      size.height / NyxActionSplash.artSize.height,
    );
    canvas.save();
    canvas.translate(
      (size.width - NyxActionSplash.artSize.width * s) / 2,
      (size.height - NyxActionSplash.artSize.height * s) / 2,
    );
    canvas.scale(s);

    // The camera shake on impact.
    if (t > _impact && t < _impact + 0.45) {
      final k = 1 - (t - _impact) / 0.45;
      final amp = 7 * k * k;
      canvas.translate(
        math.sin(t * 97) * amp,
        math.cos(t * 71 + 1) * amp * 0.8,
      );
    }

    _plate(canvas);
    _floorSweep(canvas);
    if (t < 1.3) {
      _ring(canvas);
      _core(canvas);
    }
    _rimGlow(canvas);
    _debris(canvas);
    _sparks(canvas);
    _lightning(canvas);
    _titleEdge(canvas);
    _flash(canvas);
    _bar(canvas);
    canvas.restore();
  }

  /// The whole artwork, with what has not arrived yet cut out of it: the
  /// shield's part (until its own layers settle), the name right of its
  /// writing edge, the tagline.
  void _plate(Canvas canvas) {
    final fadeIn = _part(t, 0, 0.3, Curves.easeOut);
    final shieldCut = 1 - _part(t, 0.95, 1.25, Curves.easeInOut);
    final title = _titleX;
    final tag = _part(t, 1.55, 1.95, Curves.easeOut);
    final cutting = shieldCut > 0 || title < _titleRight || tag < 1;
    if (!cutting && fadeIn >= 1) {
      _drawArt(canvas);
      return;
    }
    canvas.saveLayer(
      _artRect,
      Paint()..color = Color.fromRGBO(0, 0, 0, fadeIn),
    );
    _drawArt(canvas);
    final cut = Paint()..blendMode = BlendMode.dstOut;
    if (shieldCut > 0) {
      // The shield's part, above the floor: a mask layer cut out.
      canvas.saveLayer(
        _artRect,
        Paint()
          ..blendMode = BlendMode.dstOut
          ..color = Color.fromRGBO(0, 0, 0, shieldCut),
      );
      _ellipse(
        canvas,
        Paint(),
        const [Color(0xFF000000), Color(0xFF000000), Color(0x00000000)],
        const [0, 1.45, 1.6],
      );
      _aboveFloor(canvas);
      canvas.restore();
    }
    if (title < _titleRight) {
      canvas.save();
      canvas.clipRect(
        Rect.fromLTRB(
          title,
          _titleTop,
          NyxActionSplash.artSize.width,
          _titleBottom,
        ),
      );
      cut.shader = ui.Gradient.linear(
        const Offset(0, _titleTop),
        const Offset(0, _titleBottom),
        const [
          Color(0x00000000),
          Color(0xFF000000),
          Color(0xFF000000),
          Color(0x00000000),
        ],
        const [0, 0.1, 0.9, 1],
      );
      canvas.drawRect(
        const Rect.fromLTRB(0, _titleTop, 632, _titleBottom),
        cut,
      );
      canvas.restore();
    }
    if (tag < 1) {
      final c = Color.fromRGBO(0, 0, 0, 1 - tag);
      cut.shader = ui.Gradient.linear(
        const Offset(0, _tagTop),
        const Offset(0, _tagBottom),
        [c.withValues(alpha: 0), c, c, c.withValues(alpha: 0)],
        const [0, 0.18, 0.82, 1],
      );
      canvas.drawRect(const Rect.fromLTRB(0, _tagTop, 632, _tagBottom), cut);
    }
    canvas.restore();
  }

  /// The name's writing edge, from left to right.
  double get _titleX =>
      _titleLeft +
      (_titleRight - _titleLeft) * _part(t, 1.05, 1.65, Curves.easeInOut);

  /// A bright edge where the name is being written.
  void _titleEdge(Canvas canvas) {
    final x = _titleX;
    if (t < 1.05 || x >= _titleRight) return;
    for (var i = 0; i < 6; i++) {
      canvas.save();
      canvas.clipRect(
        Rect.fromLTRB(x - 7.0 * (i + 1), _titleTop, x - 7.0 * i, _titleBottom),
      );
      _drawArt(canvas, _shine(0.9 * (1 - i / 6)));
      canvas.restore();
    }
    final cursor = Paint()
      ..blendMode = BlendMode.plus
      ..color = _cyan.withValues(alpha: 0.85);
    if (full) {
      cursor.maskFilter = const MaskFilter.blur(BlurStyle.normal, 4);
    }
    canvas.drawRRect(
      RRect.fromLTRBR(x - 1.5, 1004, x + 1.5, 1104, const Radius.circular(2)),
      cursor,
    );
  }

  /// A glow sweeping across the floor's grid.
  void _floorSweep(Canvas canvas) {
    final env = _part(t, 0.15, 0.4) * (1 - _part(t, 1.9, 2.3));
    if (env <= 0) return;
    const period = 1.25;
    final x = -120 + ((t - 0.15) % period) / period * 880;
    const steps = 8;
    const w = 13.0;
    for (var i = -steps; i < steps; i++) {
      final k = 1 - (i + 0.5).abs() / steps;
      canvas.save();
      canvas.clipRect(
        Rect.fromLTRB(x + i * w, _floorTop, x + (i + 1) * w, _floorBottom),
      );
      _drawArt(canvas, _shine(env * k * 1.6));
      canvas.restore();
    }
  }

  /// The shield's body, punching in.
  void _core(Canvas canvas) {
    if (t < 0.2) return;
    final double scale;
    if (t < 0.5) {
      scale = 0.6 + 0.45 * Curves.easeOutCubic.transform((t - 0.2) / 0.3);
    } else {
      scale = 1.05 - 0.05 * _part(t, 0.5, 0.72, Curves.easeInOut);
    }
    final alpha = _part(t, 0.2, 0.32);
    _masked(
      canvas,
      scale,
      alpha,
      const [Color(0xFF000000), Color(0xFF000000), Color(0x00000000)],
      const [0, 0.8, 1.0],
    );
  }

  /// The shards and sparks around the shield, flying out to their places.
  void _ring(Canvas canvas) {
    if (t < _impact) return;
    final scale =
        0.45 + 0.55 * Curves.easeOutExpo.transform(_part(t, _impact, 0.98));
    final alpha = _part(t, _impact, _impact + 0.12);
    _masked(
      canvas,
      scale,
      alpha,
      const [
        Color(0x00000000),
        Color(0x00000000),
        Color(0xFF000000),
        Color(0xFF000000),
        Color(0x00000000),
      ],
      const [0, 0.8, 1.0, 1.45, 1.6],
    );
  }

  void _masked(
    Canvas canvas,
    double scale,
    double alpha,
    List<Color> colors,
    List<double> stops,
  ) {
    if (alpha <= 0) return;
    final outer = stops.last;
    canvas.save();
    canvas.translate(_shieldCenter.dx, _shieldCenter.dy);
    canvas.scale(scale);
    canvas.translate(-_shieldCenter.dx, -_shieldCenter.dy);
    final bounds = Rect.fromCenter(
      center: _shieldCenter,
      width: _shieldE.width * outer * 2,
      height: _shieldE.height * outer * 2,
    );
    canvas.saveLayer(bounds, Paint()..color = Color.fromRGBO(0, 0, 0, alpha));
    _drawArt(canvas);
    _ellipse(canvas, Paint()..blendMode = BlendMode.dstIn, colors, stops);
    _aboveFloor(canvas);
    canvas.restore();
    canvas.restore();
  }

  /// The rim's glow, pulsing after the impact.
  void _rimGlow(Canvas canvas) {
    final env = _part(t, 0.7, 0.9) * (1 - _part(t, 1.9, 2.3));
    if (env <= 0) return;
    final pulse = 0.5 + 0.5 * math.sin((t - 0.7) * math.pi * 2 / 0.7);
    final a = env * (0.35 + 0.65 * pulse);
    _ellipse(
      canvas,
      Paint()..blendMode = BlendMode.plus,
      [
        const Color(0x00000000),
        _cyan.withValues(alpha: 0.16 * a),
        _violet.withValues(alpha: 0.08 * a),
        const Color(0x00000000),
      ],
      const [0.62, 0.84, 0.98, 1.18],
    );
    if (full) {
      // The rim itself brighter: the shield drawn again, added.
      canvas.saveLayer(
        Rect.fromCenter(
          center: _shieldCenter,
          width: _shieldE.width * 2,
          height: _shieldE.height * 2,
        ),
        Paint()
          ..blendMode = BlendMode.plus
          ..color = Color.fromRGBO(0, 0, 0, 0.45 * a),
      );
      _drawArt(canvas, _shine(1)..blendMode = BlendMode.srcOver);
      _ellipse(
        canvas,
        Paint()..blendMode = BlendMode.dstIn,
        const [
          Color(0x00000000),
          Color(0xFF000000),
          Color(0xFF000000),
          Color(0x00000000),
        ],
        const [0.55, 0.75, 0.9, 1.0],
      );
      canvas.restore();
    }
  }

  void _sparks(Canvas canvas) {
    if (t < _impact) return;
    final line = Paint()
      ..blendMode = BlendMode.plus
      ..strokeCap = StrokeCap.round;
    const drag = 3.2;
    for (final p in particles.sparks) {
      final age = t - p.start;
      if (age < 0 || age > p.life) continue;
      final fade = math.pow(1 - age / p.life, 1.3).toDouble();
      final travel = p.speed * (1 - math.exp(-drag * age)) / drag;
      final v = p.speed * math.exp(-drag * age);
      final pos = p.origin + p.dir * travel + Offset(0, 70 * age * age);
      final tail = pos - p.dir * (6 + v * 0.035);
      if (full) {
        line
          ..color = p.color.withValues(alpha: 0.28 * fade)
          ..strokeWidth = p.width * 3.2;
        canvas.drawLine(tail, pos, line);
      }
      line
        ..color = p.color.withValues(alpha: 0.95 * fade)
        ..strokeWidth = p.width;
      canvas.drawLine(tail, pos, line);
    }
  }

  void _debris(Canvas canvas) {
    if (t < _impact) return;
    final fill = Paint()..color = const Color(0xFF2B2E37);
    final edge = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4
      ..color = _cyan;
    const drag = 1.4;
    for (final d in particles.debris) {
      final age = t - _impact;
      if (age > d.life) continue;
      final fade = 1 - _part(age, d.life * 0.55, d.life);
      final travel = d.speed * (1 - math.exp(-drag * age)) / drag;
      final pos = d.origin + d.dir * travel + Offset(0, 90 * age * age);
      final grow = 0.5 + 0.5 * _part(age, 0, 0.15);
      canvas.save();
      canvas.translate(pos.dx, pos.dy);
      canvas.rotate(d.spin * age);
      canvas.scale(grow);
      final path = Path()..addPolygon(d.shape, true);
      fill.color = const Color(0xFF2B2E37).withValues(alpha: fade);
      edge.color = _cyan.withValues(alpha: 0.45 * fade);
      canvas.drawPath(path, fill);
      canvas.drawPath(path, edge);
      canvas.restore();
    }
  }

  /// Lightning flickering between the rim and the shards.
  void _lightning(Canvas canvas) {
    final double strength;
    final int count;
    if (t >= _impact && t < 1.55) {
      strength = 1 - 0.55 * _part(t, 0.9, 1.55);
      count = _bolts.length;
    } else if ((t >= 1.84 && t < 1.95) || (t >= 2.14 && t < 2.2)) {
      strength = 0.7;
      count = 3;
    } else {
      return;
    }
    // A new shape about every 45 ms, the same on every run.
    final frame = (t * 22).floor();
    final glow = Paint()
      ..style = PaintingStyle.stroke
      ..blendMode = BlendMode.plus
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    if (full) glow.maskFilter = const MaskFilter.blur(BlurStyle.normal, 3.5);
    final core = Paint()
      ..style = PaintingStyle.stroke
      ..blendMode = BlendMode.plus
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    for (var i = 0; i < count; i++) {
      final index = count == _bolts.length
          ? i
          : (frame + i * 3) % _bolts.length;
      final rnd = math.Random(frame * 131 + index * 17 + 5);
      if (rnd.nextDouble() > 0.62) continue;
      final (from, to) = _bolts[index];
      final path = _bolt(from, to, rnd);
      final color = index.isEven ? _cyan : _violet;
      glow
        ..color = color.withValues(alpha: 0.5 * strength)
        ..strokeWidth = full ? 6 : 4.5;
      canvas.drawPath(path, glow);
      core
        ..color = color.withValues(alpha: 0.9 * strength)
        ..strokeWidth = 2.2;
      canvas.drawPath(path, core);
      core
        ..color = const Color(0xFFF2FFFF).withValues(alpha: 0.9 * strength)
        ..strokeWidth = 0.9;
      canvas.drawPath(path, core);
    }
  }

  /// A jagged bolt from [a] to [b], with one short branch.
  static Path _bolt(Offset a, Offset b, math.Random rnd) {
    final points = <Offset>[a, b];
    var jag = (b - a).distance * 0.22;
    for (var round = 0; round < 4; round++) {
      for (var i = points.length - 1; i > 0; i--) {
        final p = points[i - 1], q = points[i];
        final d = q - p;
        final normal = Offset(-d.dy, d.dx) / (d.distance == 0 ? 1 : d.distance);
        final mid = (p + q) / 2 + normal * ((rnd.nextDouble() - 0.5) * 2 * jag);
        points.insert(i, mid);
      }
      jag *= 0.5;
    }
    final path = Path()..addPolygon(points, false);
    final from = points[points.length ~/ 3];
    final dir = (b - a);
    final side = rnd.nextBool() ? 1.0 : -1.0;
    final branchEnd =
        from +
        Offset(
          dir.dx * 0.35 - dir.dy * 0.3 * side,
          dir.dy * 0.35 + dir.dx * 0.3 * side,
        );
    final branch = <Offset>[from, branchEnd];
    for (var i = 1; i < 4; i++) {
      final k = i / 4;
      branch.insert(
        i,
        Offset.lerp(from, branchEnd, k)! +
            Offset(
              (rnd.nextDouble() - 0.5) * 10,
              (rnd.nextDouble() - 0.5) * 10,
            ),
      );
    }
    path.addPolygon(branch, false);
    return path;
  }

  /// The white and cyan flash: a small one as the shield appears, a big
  /// one on impact.
  void _flash(Canvas canvas) {
    double f = 0;
    if (t >= 0.2 && t < 0.42) {
      f = 0.4 * _part(t, 0.2, 0.26) * (1 - _part(t, 0.26, 0.4));
    }
    if (t >= _impact - 0.04) {
      f = math.max(
        f,
        t < _impact
            ? _part(t, _impact - 0.04, _impact)
            : math.exp(-(t - _impact) * 7.5),
      );
    }
    if (f < 0.01) return;
    final add = Paint()..blendMode = BlendMode.plus;
    add.shader = ui.Gradient.radial(
      _shieldCenter,
      420,
      [
        Color.fromRGBO(255, 255, 255, 0.85 * f),
        _cyan.withValues(alpha: 0.45 * f),
        _violet.withValues(alpha: 0.12 * f),
        const Color(0x00000000),
      ],
      const [0, 0.22, 0.55, 1],
    );
    canvas.drawRect(_artRect.inflate(200), add);
    add
      ..shader = null
      ..color = Color.fromRGBO(120, 230, 255, 0.07 * f);
    canvas.drawRect(_artRect.inflate(400), add);
  }

  /// The progress bar, at the artwork's own.
  void _bar(Canvas canvas) {
    final a = _part(t, 0.55, 0.8);
    if (a <= 0) return;
    canvas.drawRRect(
      _track,
      Paint()..color = const Color(0xFF131521).withValues(alpha: a),
    );
    canvas.drawRRect(
      _track,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.4
        ..color = const Color(0xFF3A3C48).withValues(alpha: a),
    );
    if (bar <= 0) return;
    final right = _fillLeft + (_fillRight - _fillLeft) * bar;
    final fill = RRect.fromLTRBR(
      _fillLeft,
      _fillTop,
      math.max(right, _fillLeft + 6),
      _fillBottom,
      const Radius.circular(3),
    );
    canvas.drawRRect(
      fill.inflate(3),
      Paint()
        ..color = const Color(0xFF2FD8E6).withValues(alpha: 0.55 * a)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6),
    );
    canvas.drawRRect(
      fill,
      Paint()
        ..shader = ui.Gradient.linear(
          const Offset(0, _fillTop),
          const Offset(0, _fillBottom),
          [
            const Color(0xFFA8FBFD).withValues(alpha: a),
            const Color(0xFF7FEFF2).withValues(alpha: a),
          ],
        ),
    );
    // The head, brighter while it moves.
    if (bar < 1) {
      canvas.drawCircle(
        Offset(right - 2, (_fillTop + _fillBottom) / 2),
        5,
        Paint()
          ..blendMode = BlendMode.plus
          ..color = const Color(0xFFDFFFFF).withValues(alpha: 0.6 * a)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4),
      );
    }
  }

  @override
  bool shouldRepaint(_ActionSplashPainter old) =>
      old.t != t || old.bar != bar || old.art != art || old.full != full;
}
