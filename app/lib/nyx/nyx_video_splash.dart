import 'dart:async';
import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:video_player/video_player.dart';

import 'onboarding.dart' show NyxSplash;

/// The launch splash's video: 7 s, 720p, no sound.
const nyxSplashVideo = 'assets/splash/nyx_splash.mp4';

/// Whether this platform plays the launch video: Android, iOS and macOS
/// (video_player's own platforms). Windows and Linux keep the painted
/// splash.
bool get nyxSplashVideoSupported =>
    Platform.isAndroid || Platform.isIOS || Platform.isMacOS;

/// The cold start's splash: a full-screen black page that plays the launch
/// video once (muted, covering the screen), skipped by a tap, capped at
/// [cap], then fading into the app. When the platform has no video player,
/// the system asks for reduced motion, or the video is not ready within
/// [initTimeout], the painted splash ([NyxSplash]) runs instead. It only
/// draws: the core starts before it (main.dart) and runs alongside.
class NyxLaunchSplash extends StatefulWidget {
  const NyxLaunchSplash({
    super.key,
    required this.onDone,
    this.controllerFactory,
    this.supported,
    this.initTimeout = const Duration(milliseconds: 1500),
    this.cap = const Duration(seconds: 8),
  });

  final VoidCallback onDone;

  /// Makes the video's controller (tests); the asset's by default.
  final VideoPlayerController Function()? controllerFactory;

  /// Overrides [nyxSplashVideoSupported] (tests).
  final bool? supported;
  final Duration initTimeout;
  final Duration cap;

  @override
  State<NyxLaunchSplash> createState() => _NyxLaunchSplashState();
}

enum _Stage { loading, playing, fading, fallback }

class _NyxLaunchSplashState extends State<NyxLaunchSplash> {
  VideoPlayerController? _video;
  _Stage _stage = _Stage.loading;
  Timer? _cap;
  bool _started = false;
  bool _finished = false;

  static const _fade = Duration(milliseconds: 450);

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    final still = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    if (still || !(widget.supported ?? nyxSplashVideoSupported)) {
      _stage = _Stage.fallback;
      return;
    }
    unawaited(_load());
  }

  Future<void> _load() async {
    VideoPlayerController? video;
    try {
      video =
          widget.controllerFactory?.call() ??
          VideoPlayerController.asset(
            nyxSplashVideo,
            videoPlayerOptions: VideoPlayerOptions(mixWithOthers: true),
          );
      _video = video;
      await video.initialize().timeout(widget.initTimeout);
      if (!mounted || _stage != _Stage.loading) return;
      await video.setVolume(0);
      await video.setLooping(false);
      video.addListener(_onTick);
      await video.play();
      if (!mounted) return;
      _cap = Timer(widget.cap, _finish);
      setState(() => _stage = _Stage.playing);
    } catch (_) {
      // No decoder, a missing asset or too slow: the painted splash.
      if (mounted && _stage == _Stage.loading) {
        setState(() => _stage = _Stage.fallback);
      }
    }
  }

  void _onTick() {
    final v = _video?.value;
    if (v == null || !v.isInitialized) return;
    if (v.hasError) {
      _finish();
    } else if (v.duration > Duration.zero &&
        v.position >= v.duration - const Duration(milliseconds: 80) &&
        !v.isPlaying) {
      _finish();
    }
  }

  /// Fades the video out, then hands over to the app.
  void _finish() {
    if (_finished || !mounted) return;
    _finished = true;
    _cap?.cancel();
    _video?.removeListener(_onTick);
    setState(() => _stage = _Stage.fading);
    Timer(_fade, () {
      if (mounted) widget.onDone();
    });
  }

  @override
  void dispose() {
    _cap?.cancel();
    _video?.removeListener(_onTick);
    _video?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_stage == _Stage.fallback) return NyxSplash(onDone: widget.onDone);
    final video = _video;
    final ready =
        video != null && video.value.isInitialized && _stage != _Stage.loading;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: ready ? _finish : null,
      child: ColoredBox(
        color: Colors.black,
        child: AnimatedOpacity(
          opacity: _stage == _Stage.playing ? 1 : 0,
          duration: _stage == _Stage.playing
              ? const Duration(milliseconds: 200)
              : _fade,
          child: ready
              ? SizedBox.expand(
                  child: FittedBox(
                    fit: BoxFit.cover,
                    clipBehavior: Clip.hardEdge,
                    child: SizedBox(
                      width: video.value.size.width,
                      height: video.value.size.height,
                      child: VideoPlayer(video),
                    ),
                  ),
                )
              : const SizedBox.expand(),
        ),
      ),
    );
  }
}
