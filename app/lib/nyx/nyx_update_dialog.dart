import 'dart:async';
import 'dart:io';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';

import '../app_info.dart';
import '../app_settings.dart';
import '../core/updates.dart';
import '../l10n/app_localizations.dart';
import '../ui/format.dart';
import '../ui/widgets.dart';
import 'nyx_updater.dart';

/// The dialog's own neon violet identity, whatever the theme: it is the
/// app speaking about itself.
abstract final class NyxUpdateColors {
  static const violet = Color(0xFFA95BFF);
  static const magenta = Color(0xFFE040FB);
  static const pink = Color(0xFFFF2BD6);
  static const ink = Color(0xFFF3EAFF);
  static const muted = Color(0xFFB9A6D6);
  static const deep = Color(0xFF0B0614);
  static const card = Color(0xFF150A26);
  static const problem = Color(0xFFFFB86B);
}

/// Shows the update dialog for [release]: once per version in each run of
/// the app, on Android, after the first run's pages. Later closes it until
/// the next start; the home page's notice stays.
abstract final class NyxUpdatePrompt {
  static final _shown = <String>{};

  @visibleForTesting
  static void reset() => _shown.clear();

  /// Whether the dialog for [release] has not been shown in this run.
  static bool due(Release? release, {String current = appVersion}) =>
      release != null &&
      newerVersion(release.version, current) &&
      !_shown.contains(release.version);

  /// Shows the dialog when it is [due]; [context] is the home page's.
  static Future<void> maybeShow(
    BuildContext context,
    AppSettings settings,
  ) async {
    final release = Updates.available.value;
    if (!Platform.isAndroid || settings.firstRun || !due(release)) return;
    // Not over another page or dialog: the next look shows it.
    if (ModalRoute.of(context)?.isCurrent == false) return;
    _shown.add(release!.version);
    await showNyxUpdateDialog(context, release);
  }
}

/// Opens the NyxonFX Update dialog for [release] (Android): Update now
/// downloads the APK inside the app and opens the package installer.
Future<void> showNyxUpdateDialog(BuildContext context, Release release) {
  NyxUpdatePrompt._shown.add(release.version);
  return showGeneralDialog<void>(
    context: context,
    barrierDismissible: true,
    barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
    barrierColor: Colors.black.withValues(alpha: 0.55),
    transitionDuration: const Duration(milliseconds: 260),
    pageBuilder: (context, _, _) =>
        NyxUpdateDialog(release: release, download: ApkDownload.of(release)),
    transitionBuilder: (context, animation, _, child) {
      final curved = CurvedAnimation(
        parent: animation,
        curve: Curves.easeOutCubic,
      );
      return BackdropFilter(
        filter: ui.ImageFilter.blur(
          sigmaX: 10 * animation.value,
          sigmaY: 10 * animation.value,
        ),
        child: FadeTransition(
          opacity: curved,
          child: ScaleTransition(
            scale: Tween(begin: 0.94, end: 1.0).animate(curved),
            child: child,
          ),
        ),
      );
    },
  );
}

/// The NyxonFX Update card: the new version beside this one, its size and
/// what is new when the release says, then Update now and Later; while
/// downloading, the progress (percent, MB done of the total, speed) with
/// Cancel; Try again after a failure; the installer's permission.
class NyxUpdateDialog extends StatefulWidget {
  const NyxUpdateDialog({
    super.key,
    required this.release,
    required this.download,
    this.currentVersion = appVersion,
  });

  final Release release;
  final ApkDownload download;
  final String currentVersion;

  @override
  State<NyxUpdateDialog> createState() => _NyxUpdateDialogState();
}

class _NyxUpdateDialogState extends State<NyxUpdateDialog>
    with WidgetsBindingObserver {
  int? _size;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    unawaited(
      widget.download.expectedSize().then((size) {
        if (mounted && size != null) setState(() => _size = size);
      }),
    );
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // Back from "Install unknown apps": install once it is allowed.
    if (state == AppLifecycleState.resumed) {
      unawaited(widget.download.resumed());
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final code = Localizations.localeOf(context).languageCode;
    final body = languageFont(code);
    final size = MediaQuery.sizeOf(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: 420,
            maxHeight: size.height - 48,
          ),
          child: Material(
            type: MaterialType.transparency,
            child: DefaultTextStyle.merge(
              style: TextStyle(
                fontFamily: body,
                color: NyxUpdateColors.ink,
                fontFamilyFallback: const ['Vazirmatn'],
              ),
              child: _GlassCard(
                child: ListenableBuilder(
                  listenable: widget.download,
                  builder: (context, _) => _content(context, l, body),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _content(BuildContext context, AppLocalizations l, String? body) {
    final d = widget.download;
    final release = widget.release;
    final size = d.total ?? _size;
    final notes = release.notes;
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(22, 26, 22, 20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Center(child: _GlowLogo(size: 92)),
          const SizedBox(height: 18),
          Text(
            l.nyxUpdateTitle,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontFamily: 'Orbitron',
              fontFamilyFallback: ['Vazirmatn'],
              fontSize: 22,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.2,
              color: Colors.white,
              shadows: [
                Shadow(color: NyxUpdateColors.violet, blurRadius: 18),
                Shadow(color: NyxUpdateColors.pink, blurRadius: 32),
              ],
            ),
          ),
          const SizedBox(height: 6),
          Text(
            release.mandatory ? l.nyxUpdateRequired : l.nyxUpdateHeadline,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: release.mandatory
                  ? NyxUpdateColors.problem
                  : NyxUpdateColors.muted,
            ),
          ),
          const SizedBox(height: 20),
          _Versions(
            current: widget.currentVersion,
            next: release.version,
            currentLabel: l.nyxUpdateCurrent,
            nextLabel: l.nyxUpdateNew,
          ),
          if (size != null && d.phase == ApkPhase.idle) ...[
            const SizedBox(height: 12),
            Center(
              child: _Chip(
                icon: Icons.sd_storage_rounded,
                text: l.nyxUpdateSize(formatBytes(size)),
              ),
            ),
          ],
          if (notes.isNotEmpty) ...[
            const SizedBox(height: 18),
            _Notes(title: l.nyxUpdateWhatsNew, text: notes),
          ],
          const SizedBox(height: 20),
          ..._state(context, l),
        ],
      ),
    );
  }

  List<Widget> _state(BuildContext context, AppLocalizations l) {
    final d = widget.download;
    void later() => Navigator.of(context).maybePop();
    switch (d.phase) {
      case ApkPhase.idle:
        return [
          _GlowButton(
            label: l.nyxUpdateNow,
            icon: Icons.system_update_alt_rounded,
            autofocus: true,
            onPressed: d.start,
          ),
          const SizedBox(height: 8),
          _QuietButton(label: l.nyxUpdateLater, onPressed: later),
        ];
      case ApkPhase.downloading:
      case ApkPhase.verifying:
        return [
          _Progress(download: d, l: l),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _QuietButton(
                  label: l.cancel,
                  icon: Icons.close_rounded,
                  outlined: true,
                  onPressed: d.phase == ApkPhase.downloading ? d.cancel : null,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _QuietButton(
                  label: l.nyxUpdateBackground,
                  onPressed: later,
                ),
              ),
            ],
          ),
        ];
      case ApkPhase.ready:
        return [
          _Message(icon: Icons.verified_rounded, text: l.nyxUpdateReady),
          const SizedBox(height: 14),
          _GlowButton(
            label: l.nyxUpdateInstall,
            icon: Icons.install_mobile_rounded,
            autofocus: true,
            onPressed: d.install,
          ),
          const SizedBox(height: 8),
          _QuietButton(label: l.nyxUpdateLater, onPressed: later),
        ];
      case ApkPhase.permission:
        return [
          _Message(
            icon: Icons.shield_moon_rounded,
            text: l.nyxUpdatePermission,
          ),
          const SizedBox(height: 14),
          _GlowButton(
            label: l.nyxUpdateOpenSettings,
            icon: Icons.settings_rounded,
            autofocus: true,
            onPressed: d.openSettings,
          ),
          const SizedBox(height: 8),
          _QuietButton(label: l.nyxUpdateInstall, onPressed: d.install),
        ];
      case ApkPhase.failed:
        final text = switch (d.failure) {
          ApkFailure.checksum => l.nyxUpdateChecksum,
          ApkFailure.install => l.nyxUpdateInstallFailed,
          _ => l.nyxUpdateFailed,
        };
        return [
          Tooltip(
            message: d.detail,
            child: _Message(
              icon: Icons.error_outline_rounded,
              text: text,
              problem: true,
            ),
          ),
          const SizedBox(height: 14),
          _GlowButton(
            label: l.tryAgain,
            icon: Icons.refresh_rounded,
            autofocus: true,
            onPressed: d.failure == ApkFailure.install && d.path != null
                ? d.install
                : d.start,
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: _QuietButton(
                  label: l.nyxUpdateBrowser,
                  icon: Icons.open_in_browser_rounded,
                  outlined: true,
                  onPressed: () async {
                    final url = await downloadUrl(widget.release);
                    if (context.mounted) await openLink(context, url);
                  },
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _QuietButton(label: l.nyxUpdateLater, onPressed: later),
              ),
            ],
          ),
        ];
    }
  }
}

/// A dark glass card with a violet-to-pink rim and a soft neon glow.
class _GlassCard extends StatelessWidget {
  const _GlassCard({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    const radius = BorderRadius.all(Radius.circular(28));
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: radius,
        boxShadow: [
          BoxShadow(
            color: NyxUpdateColors.violet.withValues(alpha: 0.38),
            blurRadius: 48,
            spreadRadius: -6,
          ),
          BoxShadow(
            color: NyxUpdateColors.pink.withValues(alpha: 0.18),
            blurRadius: 80,
            spreadRadius: -10,
            offset: const Offset(0, 18),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: radius,
        child: BackdropFilter(
          filter: ui.ImageFilter.blur(sigmaX: 22, sigmaY: 22),
          child: CustomPaint(painter: const _CardPainter(), child: child),
        ),
      ),
    );
  }
}

class _CardPainter extends CustomPainter {
  const _CardPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final rrect = RRect.fromRectAndRadius(rect, const Radius.circular(28));
    // Deep violet glass.
    canvas.drawRRect(
      rrect,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            NyxUpdateColors.card.withValues(alpha: 0.94),
            NyxUpdateColors.deep.withValues(alpha: 0.97),
          ],
        ).createShader(rect),
    );
    // The logo's halo behind the top.
    canvas.drawCircle(
      Offset(size.width / 2, 72),
      150,
      Paint()
        ..shader =
            RadialGradient(
              colors: [
                NyxUpdateColors.violet.withValues(alpha: 0.30),
                NyxUpdateColors.magenta.withValues(alpha: 0.08),
                Colors.transparent,
              ],
              stops: const [0, 0.55, 1],
            ).createShader(
              Rect.fromCircle(center: Offset(size.width / 2, 72), radius: 150),
            ),
    );
    // Fine diagonal lines, as the NX glass has.
    final lines = Paint()
      ..color = Colors.white.withValues(alpha: 0.018)
      ..strokeWidth = 1;
    canvas.save();
    canvas.clipRRect(rrect);
    for (var x = -size.height; x < size.width; x += 14) {
      canvas.drawLine(
        Offset(x, size.height),
        Offset(x + size.height, 0),
        lines,
      );
    }
    canvas.restore();
    // The rim: violet at the top to pink at the bottom.
    canvas.drawRRect(
      rrect.deflate(0.75),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5
        ..shader = LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            NyxUpdateColors.violet.withValues(alpha: 0.9),
            NyxUpdateColors.magenta.withValues(alpha: 0.35),
            NyxUpdateColors.pink.withValues(alpha: 0.8),
          ],
        ).createShader(rect),
    );
  }

  @override
  bool shouldRepaint(_CardPainter old) => false;
}

/// The NFX logo inside a glowing neon ring.
class _GlowLogo extends StatelessWidget {
  const _GlowLogo({required this.size});

  final double size;

  @override
  Widget build(BuildContext context) => SizedBox.square(
    dimension: size + 28,
    child: CustomPaint(
      painter: const _RingPainter(),
      child: Center(
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(size * 0.26),
            boxShadow: [
              BoxShadow(
                color: NyxUpdateColors.violet.withValues(alpha: 0.55),
                blurRadius: 26,
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(size * 0.26),
            child: Image.asset(
              'assets/nyx/logo_violet.webp',
              fit: BoxFit.cover,
              filterQuality: FilterQuality.medium,
              errorBuilder: (_, _, _) => const ColoredBox(
                color: NyxUpdateColors.card,
                child: Icon(
                  Icons.shield_rounded,
                  color: NyxUpdateColors.violet,
                ),
              ),
            ),
          ),
        ),
      ),
    ),
  );
}

class _RingPainter extends CustomPainter {
  const _RingPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final r = size.shortestSide / 2 - 3;
    final rect = Rect.fromCircle(center: c, radius: r);
    const sweep = SweepGradient(
      colors: [
        NyxUpdateColors.violet,
        NyxUpdateColors.magenta,
        NyxUpdateColors.pink,
        Color(0x00FF2BD6),
        NyxUpdateColors.violet,
      ],
      stops: [0, 0.35, 0.6, 0.8, 1],
      transform: GradientRotation(-math.pi / 2),
    );
    canvas.drawCircle(
      c,
      r,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 6
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6)
        ..shader = sweep.createShader(rect),
    );
    canvas.drawCircle(
      c,
      r,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.8
        ..shader = sweep.createShader(rect),
    );
  }

  @override
  bool shouldRepaint(_RingPainter old) => false;
}

/// This version → the new one.
class _Versions extends StatelessWidget {
  const _Versions({
    required this.current,
    required this.next,
    required this.currentLabel,
    required this.nextLabel,
  });

  final String current;
  final String next;
  final String currentLabel;
  final String nextLabel;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _VersionBox(label: currentLabel, version: current),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Icon(
            // Mirrored in right-to-left text: it points at the new one.
            Icons.arrow_forward_rounded,
            color: NyxUpdateColors.magenta,
            shadows: const [
              Shadow(color: NyxUpdateColors.magenta, blurRadius: 12),
            ],
          ),
        ),
        Expanded(
          child: _VersionBox(label: nextLabel, version: next, glow: true),
        ),
      ],
    );
  }
}

class _VersionBox extends StatelessWidget {
  const _VersionBox({
    required this.label,
    required this.version,
    this.glow = false,
  });

  final String label;
  final String version;
  final bool glow;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(16),
      gradient: glow
          ? LinearGradient(
              colors: [
                NyxUpdateColors.violet.withValues(alpha: 0.26),
                NyxUpdateColors.pink.withValues(alpha: 0.16),
              ],
            )
          : null,
      color: glow ? null : Colors.white.withValues(alpha: 0.04),
      border: Border.all(
        color: glow
            ? NyxUpdateColors.magenta.withValues(alpha: 0.7)
            : Colors.white.withValues(alpha: 0.10),
      ),
      boxShadow: glow
          ? [
              BoxShadow(
                color: NyxUpdateColors.magenta.withValues(alpha: 0.30),
                blurRadius: 18,
              ),
            ]
          : null,
    ),
    child: Column(
      children: [
        Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: 12,
            color: glow ? NyxUpdateColors.ink : NyxUpdateColors.muted,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'v$version',
          textDirection: TextDirection.ltr,
          style: TextStyle(
            fontFamily: 'Orbitron',
            fontSize: 17,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.6,
            color: glow ? Colors.white : NyxUpdateColors.ink,
            shadows: glow
                ? const [Shadow(color: NyxUpdateColors.pink, blurRadius: 14)]
                : null,
          ),
        ),
      ],
    ),
  );
}

class _Chip extends StatelessWidget {
  const _Chip({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(20),
      color: Colors.white.withValues(alpha: 0.05),
      border: Border.all(color: NyxUpdateColors.violet.withValues(alpha: 0.35)),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 15, color: NyxUpdateColors.violet),
        const SizedBox(width: 6),
        Text(
          text,
          style: const TextStyle(fontSize: 12.5, color: NyxUpdateColors.ink),
        ),
      ],
    ),
  );
}

class _Notes extends StatelessWidget {
  const _Notes({required this.title, required this.text});

  final String title;
  final String text;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(16),
      color: Colors.black.withValues(alpha: 0.25),
      border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(
              Icons.auto_awesome_rounded,
              size: 16,
              color: NyxUpdateColors.magenta,
            ),
            const SizedBox(width: 6),
            Text(
              title,
              style: const TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.w700,
                color: NyxUpdateColors.ink,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ConstrainedBox(
          constraints: const BoxConstraints(maxHeight: 150),
          child: SingleChildScrollView(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 13,
                height: 1.5,
                color: NyxUpdateColors.muted,
              ),
            ),
          ),
        ),
      ],
    ),
  );
}

/// The download's bar: percent, MB done of the total, and the speed.
class _Progress extends StatelessWidget {
  const _Progress({required this.download, required this.l});

  final ApkDownload download;
  final AppLocalizations l;

  @override
  Widget build(BuildContext context) {
    final d = download;
    final fraction = d.phase == ApkPhase.verifying ? 1.0 : d.fraction;
    final percent = fraction == null ? '' : '${(fraction * 100).floor()}%';
    final total = d.total;
    final amount = total == null
        ? formatBytes(d.received)
        : l.nyxUpdateProgress(formatBytes(d.received), formatBytes(total));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                d.phase == ApkPhase.verifying
                    ? l.nyxUpdateVerifying
                    : l.nyxUpdateDownloading,
                style: const TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w600,
                  color: NyxUpdateColors.ink,
                ),
              ),
            ),
            Text(
              percent,
              textDirection: TextDirection.ltr,
              style: const TextStyle(
                fontFamily: 'Orbitron',
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: Colors.white,
                shadows: [Shadow(color: NyxUpdateColors.pink, blurRadius: 12)],
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        _NeonBar(value: fraction),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: Text(
                amount,
                style: const TextStyle(
                  fontSize: 12,
                  color: NyxUpdateColors.muted,
                ),
              ),
            ),
            if (d.phase == ApkPhase.downloading && d.bytesPerSecond > 0)
              Text(
                formatRate(d.bytesPerSecond),
                style: const TextStyle(
                  fontSize: 12,
                  color: NyxUpdateColors.muted,
                ),
              ),
          ],
        ),
      ],
    );
  }
}

/// A glowing violet-to-pink bar; [value] null runs under way.
class _NeonBar extends StatelessWidget {
  const _NeonBar({required this.value});

  final double? value;

  @override
  Widget build(BuildContext context) {
    final v = value;
    if (v == null) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(6),
        child: LinearProgressIndicator(
          minHeight: 8,
          color: NyxUpdateColors.magenta,
          backgroundColor: Colors.white.withValues(alpha: 0.08),
        ),
      );
    }
    return Container(
      height: 8,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(6),
        color: Colors.white.withValues(alpha: 0.08),
      ),
      alignment: AlignmentDirectional.centerStart,
      child: FractionallySizedBox(
        widthFactor: v.clamp(0.0, 1.0),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(6),
            gradient: const LinearGradient(
              colors: [NyxUpdateColors.violet, NyxUpdateColors.pink],
            ),
            boxShadow: [
              BoxShadow(
                color: NyxUpdateColors.pink.withValues(alpha: 0.6),
                blurRadius: 12,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Message extends StatelessWidget {
  const _Message({
    required this.icon,
    required this.text,
    this.problem = false,
  });

  final IconData icon;
  final String text;
  final bool problem;

  @override
  Widget build(BuildContext context) {
    final color = problem ? NyxUpdateColors.problem : NyxUpdateColors.violet;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: color.withValues(alpha: 0.10),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: color),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 13,
                height: 1.45,
                color: NyxUpdateColors.ink,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// The main button: a violet-to-pink pill with a neon glow.
class _GlowButton extends StatelessWidget {
  const _GlowButton({
    required this.label,
    required this.icon,
    required this.onPressed,
    this.autofocus = false,
  });

  final String label;
  final IconData icon;
  final VoidCallback onPressed;
  final bool autofocus;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(18),
      gradient: const LinearGradient(
        colors: [
          NyxUpdateColors.violet,
          NyxUpdateColors.magenta,
          NyxUpdateColors.pink,
        ],
      ),
      boxShadow: [
        BoxShadow(
          color: NyxUpdateColors.magenta.withValues(alpha: 0.55),
          blurRadius: 24,
          spreadRadius: -2,
          offset: const Offset(0, 4),
        ),
      ],
    ),
    child: Material(
      type: MaterialType.transparency,
      child: InkWell(
        autofocus: autofocus,
        borderRadius: BorderRadius.circular(18),
        onTap: onPressed,
        child: SizedBox(
          height: 54,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: Colors.white, size: 20),
              const SizedBox(width: 10),
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                    letterSpacing: 0.3,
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

class _QuietButton extends StatelessWidget {
  const _QuietButton({
    required this.label,
    required this.onPressed,
    this.icon,
    this.outlined = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool outlined;

  @override
  Widget build(BuildContext context) {
    final style = TextButton.styleFrom(
      foregroundColor: NyxUpdateColors.ink,
      disabledForegroundColor: NyxUpdateColors.muted.withValues(alpha: 0.5),
      minimumSize: const Size.fromHeight(46),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: outlined
            ? BorderSide(color: NyxUpdateColors.violet.withValues(alpha: 0.45))
            : BorderSide.none,
      ),
      // The dialog's own font (Vazirmatn for Persian), not the button's.
      textStyle: TextStyle(
        fontFamily: DefaultTextStyle.of(context).style.fontFamily,
        fontFamilyFallback: const ['Vazirmatn'],
        fontSize: 14.5,
        fontWeight: FontWeight.w600,
      ),
    );
    final text = Text(label, maxLines: 1, overflow: TextOverflow.ellipsis);
    final icon = this.icon;
    return icon == null
        ? TextButton(onPressed: onPressed, style: style, child: text)
        : TextButton.icon(
            onPressed: onPressed,
            style: style,
            icon: Icon(icon, size: 18),
            label: text,
          );
  }
}
