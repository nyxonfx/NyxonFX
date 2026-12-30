import 'dart:async';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../app_settings.dart';
import '../../l10n/app_localizations.dart';
import '../../ui/country_names.dart';
import '../../ui/widgets.dart';
import '../nyx_theme.dart';
import 'verify_globe.dart';
import 'verify_piece.dart';
import 'verify_puzzle.dart';

/// The puzzle's colors: neon violet and a magenta glow on near black,
/// whatever the theme.
abstract final class VerifyColors {
  static const violet = Color(0xFF8B3DFF);
  static const light = Color(0xFFA95BFF);
  static const magenta = Color(0xFFD13DFF);
  static const card = Color(0xFF0C0614);
  static const cardDeep = Color(0xFF06030B);
}

bool _showing = false;

/// Before a connect the user started in the app: "Verify to connect", when
/// Settings › Verify before connecting is on. True when the connect may go
/// ahead (the puzzle solved, or the setting off); false when the user
/// closed it. Automatic connects (reconnects, Smart Activate's switching,
/// the rotating exit, always-on, the quick tile) never come here.
Future<bool> verifyBeforeConnect(
  BuildContext context, {
  VerifyTarget target = const VerifyTarget(),
  bool? enabled,
}) async {
  final on = enabled ?? AppSettings.current?.verifyBeforeConnect ?? false;
  if (!on) return true;
  if (!context.mounted || _showing) return false;
  final l = AppLocalizations.of(context);
  final code = target.country?.toUpperCase();
  final known = code != null && code.length == 2 && code != 'ZZ';
  final word = VerifyWord.of(
    known ? countryName(l, code) : null,
    known ? countryNames[code] : null,
  );
  final line = verifyLine(l, target);
  _showing = true;
  try {
    final ok = await showVerifyPuzzle(context, VerifyPuzzle(word), line: line);
    return ok;
  } finally {
    _showing = false;
  }
}

/// "Germany · VLESS-Reality · 34 ms": the country (or the target's label),
/// the protocol and the ping, the parts that are known.
String verifyLine(AppLocalizations l, VerifyTarget t) {
  final code = t.country?.toUpperCase();
  final place = code != null && code.length == 2 && code != 'ZZ'
      ? countryName(l, code)
      : t.label;
  // Each part isolated (FSI…PDI), so "34 ms" and the protocol keep
  // their order inside a right-to-left line.
  return [
    if (place != null && place.isNotEmpty) place,
    if (t.protocol != null && t.protocol!.isNotEmpty) t.protocol!,
    if ((t.pingMs ?? 0) > 0) l.nyxMs(t.pingMs!),
  ].map((p) => '\u2068$p\u2069').join(' · ');
}

/// Shows [puzzle] over the dimmed, blurred page; true once solved, false
/// when closed (the close button, Back, or a tap outside the card).
Future<bool> showVerifyPuzzle(
  BuildContext context,
  VerifyPuzzle puzzle, {
  String line = '',
}) async {
  final l = AppLocalizations.of(context);
  final ok = await showGeneralDialog<bool>(
    context: context,
    barrierDismissible: true,
    barrierLabel: l.cancel,
    barrierColor: Colors.transparent,
    transitionDuration: const Duration(milliseconds: 260),
    pageBuilder: (context, _, _) =>
        VerifyPuzzleDialog(puzzle: puzzle, line: line),
    transitionBuilder: (context, a, _, child) {
      final t = Curves.easeOutCubic.transform(a.value);
      return Stack(
        children: [
          // The page behind, dimmed and blurred; a tap there cancels.
          Positioned.fill(
            child: IgnorePointer(
              child: BackdropFilter(
                filter: ui.ImageFilter.blur(sigmaX: 7 * t, sigmaY: 7 * t),
                child: ColoredBox(
                  color: Colors.black.withValues(alpha: 0.6 * t),
                ),
              ),
            ),
          ),
          Opacity(
            opacity: t,
            child: Transform.scale(scale: 0.94 + 0.06 * t, child: child),
          ),
        ],
      );
    },
  );
  puzzle.dispose();
  return ok == true;
}

/// The card: "Verify to connect", the line of what is connecting, the
/// globe with the word and its gap, the pieces on their track, and the
/// hint. A right piece snaps in with a glow and closes the card (true); a
/// wrong one shakes the gap, flashes red and deals a new puzzle.
class VerifyPuzzleDialog extends StatefulWidget {
  const VerifyPuzzleDialog({super.key, required this.puzzle, this.line = ''});

  final VerifyPuzzle puzzle;
  final String line;

  @override
  State<VerifyPuzzleDialog> createState() => _VerifyPuzzleDialogState();
}

class _VerifyPuzzleDialogState extends State<VerifyPuzzleDialog>
    with TickerProviderStateMixin {
  late final _turn = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 70),
  );
  late final _hint = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1600),
  );
  late final _shake = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 480),
  );
  late final _win = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 700),
  );
  bool _hover = false;
  bool _wrong = false;
  bool _dragging = false;
  Timer? _close;

  VerifyPuzzle get _puzzle => widget.puzzle;

  bool get _still => MediaQuery.disableAnimationsOf(context);

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_still) {
      _turn.stop();
      _hint.stop();
    } else {
      if (!_turn.isAnimating) _turn.repeat();
      if (!_hint.isAnimating && !_puzzle.solved) _hint.repeat();
    }
  }

  @override
  void dispose() {
    _close?.cancel();
    _turn.dispose();
    _hint.dispose();
    _shake.dispose();
    _win.dispose();
    super.dispose();
  }

  void _drop(String letter) {
    if (_puzzle.solved) return;
    final ok = _puzzle.drop(letter);
    if (ok) {
      HapticFeedback.mediumImpact();
      _hint.stop();
      if (!_still) _win.forward(from: 0);
      setState(() => _wrong = false);
      _close = Timer(Duration(milliseconds: _still ? 350 : 820), () {
        if (mounted) Navigator.of(context).pop(true);
      });
    } else {
      HapticFeedback.heavyImpact();
      _shake.forward(from: 0);
      setState(() => _wrong = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final size = MediaQuery.sizeOf(context);
    final width = math.min(size.width - 36, 380.0);
    return Center(
      child: Material(
        type: MaterialType.transparency,
        child: ListenableBuilder(
          listenable: _puzzle,
          builder: (context, _) => AnimatedBuilder(
            animation: _shake,
            builder: (context, child) {
              final red = _shake.isAnimating
                  ? math.sin(_shake.value * math.pi)
                  : 0.0;
              final border = Color.lerp(
                VerifyColors.light,
                NyxColors.bad,
                red,
              )!;
              return Container(
                width: width,
                constraints: BoxConstraints(maxHeight: size.height - 48),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  gradient: const LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [VerifyColors.card, VerifyColors.cardDeep],
                  ),
                  border: Border.all(color: border, width: 1.2),
                  boxShadow: [
                    BoxShadow(
                      color: border.withValues(alpha: 0.42),
                      blurRadius: 18,
                    ),
                    BoxShadow(
                      color: VerifyColors.magenta.withValues(alpha: 0.18),
                      blurRadius: 60,
                      spreadRadius: 4,
                    ),
                  ],
                ),
                child: child,
              );
            },
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(18, 14, 18, 18),
              child: _content(l, width - 36),
            ),
          ),
        ),
      ),
    );
  }

  Widget _content(AppLocalizations l, double inner) {
    final solved = _puzzle.solved;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            const SizedBox(width: 36),
            Expanded(
              child: Text(
                l.nyxVerifyTitle,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 21,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.2,
                ),
              ),
            ),
            SizedBox(
              width: 36,
              height: 36,
              child: IconButton(
                key: const ValueKey('verify-close'),
                padding: EdgeInsets.zero,
                tooltip: l.cancel,
                onPressed: () => Navigator.of(context).pop(false),
                icon: Icon(
                  Icons.close_rounded,
                  size: 20,
                  color: Colors.white.withValues(alpha: 0.55),
                ),
              ),
            ),
          ],
        ),
        if (widget.line.isNotEmpty) ...[
          const SizedBox(height: 2),
          Text(
            widget.line,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.6),
              fontSize: 12.5,
            ),
          ),
        ],
        const SizedBox(height: 6),
        SizedBox(
          height: math.min(236, inner * 0.72),
          width: inner,
          child: Stack(
            alignment: Alignment.center,
            clipBehavior: Clip.none,
            children: [
              Positioned.fill(
                child: AnimatedBuilder(
                  animation: Listenable.merge([_turn, _shake, _win]),
                  builder: (context, _) => CustomPaint(
                    painter: VerifyGlobePainter(
                      turn: _turn.value - 0.04,
                      color: VerifyColors.violet,
                      glow: solved ? NyxColors.good : VerifyColors.magenta,
                      flash: _shake.isAnimating
                          ? NyxColors.bad.withValues(
                              alpha: 0.32 * math.sin(_shake.value * math.pi),
                            )
                          : null,
                    ),
                  ),
                ),
              ),
              _word(l, inner),
            ],
          ),
        ),
        const SizedBox(height: 10),
        _track(l, inner),
        const SizedBox(height: 14),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 200),
          child: Text(
            solved
                ? l.nyxVerifySolved
                : _wrong
                ? l.nyxVerifyWrong
                : l.nyxVerifyHint,
            key: ValueKey('caption-$solved-$_wrong-${_puzzle.misses}'),
            textAlign: TextAlign.center,
            style: TextStyle(
              color: solved
                  ? NyxColors.good
                  : _wrong
                  ? NyxColors.bad
                  : Colors.white,
              fontSize: 16.5,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const SizedBox(height: 3),
        Text(
          l.nyxVerifySub,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.6),
            fontSize: 12.5,
          ),
        ),
      ],
    );
  }

  /// The letter's style: Orbitron for the Latin alphabet, the theme's
  /// face (Vazirmatn in Persian) for the others.
  TextStyle _letterStyle(double size, {Color color = Colors.white}) {
    final latin = _puzzle.word.script == VerifyScript.latin;
    return TextStyle(
      fontFamily: latin ? 'Orbitron' : null,
      fontSize: latin ? size : size * 1.15,
      height: latin ? 1.1 : 1.35,
      fontWeight: FontWeight.w800,
      color: color,
      shadows: [
        Shadow(
          color: VerifyColors.magenta.withValues(alpha: 0.8),
          blurRadius: 10,
        ),
      ],
    );
  }

  /// The word across the globe, its missing letter a jigsaw gap. Laid
  /// out in the word's own direction (Persian right to left), whatever
  /// the app's language.
  Widget _word(AppLocalizations l, double inner) {
    final word = _puzzle.word;
    const slot = 58.0;
    return Directionality(
      textDirection: word.rtl ? TextDirection.rtl : TextDirection.ltr,
      child: SizedBox(
        width: inner - 8,
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (final (i, c) in word.letters.indexed)
                if (i == _puzzle.missing)
                  _slot(l, slot)
                else if (c == ' ')
                  const SizedBox(width: 12)
                else
                  Container(
                    width: 30,
                    height: 42,
                    margin: const EdgeInsets.symmetric(horizontal: 1.5),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(9),
                      color: const Color(0xFF0A0414).withValues(alpha: 0.72),
                      border: Border.all(
                        color: VerifyColors.light.withValues(alpha: 0.35),
                      ),
                    ),
                    child: Text(c, style: _letterStyle(20)),
                  ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _slot(AppLocalizations l, double size) {
    final solved = _puzzle.solved;
    return AnimatedBuilder(
      animation: Listenable.merge([_shake, _win, _hint]),
      builder: (context, _) {
        final shake = _shake.isAnimating
            ? math.sin(_shake.value * math.pi * 6) * 9 * (1 - _shake.value)
            : 0.0;
        final win = Curves.easeOut.transform(_win.value);
        final pulse = 0.5 + 0.5 * math.sin(_hint.value * 2 * math.pi);
        final red = _shake.isAnimating;
        final color = red ? NyxColors.bad : VerifyColors.light;
        return Transform.translate(
          offset: Offset(shake, 0),
          child: DragTarget<String>(
            onWillAcceptWithDetails: (_) {
              if (!solved) setState(() => _hover = true);
              return !solved;
            },
            onLeave: (_) => setState(() => _hover = false),
            onAcceptWithDetails: (d) {
              setState(() => _hover = false);
              _drop(d.data);
            },
            builder: (context, _, _) => Semantics(
              label: solved ? _puzzle.answer : l.nyxVerifyGap,
              child: Container(
                key: const ValueKey('verify-slot'),
                width: size,
                height: size,
                margin: const EdgeInsets.symmetric(horizontal: 3),
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    if (solved && win > 0 && win < 1)
                      // The glow burst: a ring that grows and fades.
                      Positioned.fill(
                        child: Transform.scale(
                          scale: 1 + 2.2 * win,
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: VerifyColors.light.withValues(
                                  alpha: 1 - win,
                                ),
                                width: 3 * (1 - win) + 0.5,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: VerifyColors.magenta.withValues(
                                    alpha: 0.6 * (1 - win),
                                  ),
                                  blurRadius: 24,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    Positioned.fill(
                      child: Transform.scale(
                        scale: solved ? 1 + 0.14 * math.sin(win * math.pi) : 1,
                        child: _piece(
                          solved ? _puzzle.answer : null,
                          size,
                          solid: solved,
                          color: color,
                          strength: _hover ? 1 : pulse,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  /// A piece of [size], with [letter] on its body.
  Widget _piece(
    String? letter,
    double size, {
    bool solid = true,
    Color color = VerifyColors.violet,
    double lift = 0,
    double strength = 1,
  }) {
    final box = Size(size, size);
    final body = verifyPieceBody(box);
    return SizedBox.fromSize(
      size: box,
      child: CustomPaint(
        painter: VerifyPiecePainter(
          color: color,
          glow: solid ? VerifyColors.magenta : color,
          solid: solid,
          lift: lift,
          strength: strength,
        ),
        child: letter == null
            ? null
            : Stack(
                children: [
                  Positioned.fromRect(
                    rect: body,
                    child: Center(
                      child: Text(letter, style: _letterStyle(size * 0.36)),
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  /// The track under the globe: the pieces to drag up into the gap, and
  /// a hand that shows the way.
  Widget _track(AppLocalizations l, double inner) {
    const piece = 60.0;
    final word = _puzzle.word;
    return SizedBox(
      height: 78,
      width: inner,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.center,
        children: [
          // The track.
          Positioned(
            left: 0,
            right: 0,
            top: 18,
            height: 50,
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25),
                color: const Color(0xFF120A1E),
                border: Border.all(
                  color: VerifyColors.light.withValues(alpha: 0.28),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.6),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
            ),
          ),
          // The pieces, in the word's direction.
          Positioned(
            left: 0,
            right: 0,
            top: 6,
            child: Directionality(
              textDirection: word.rtl ? TextDirection.rtl : TextDirection.ltr,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  for (final (i, letter) in _puzzle.tiles.indexed)
                    if (_puzzle.solved && letter == _puzzle.answer)
                      const SizedBox(width: piece, height: piece)
                    else if (_puzzle.solved)
                      // The decoys fade once the right piece is in.
                      Opacity(opacity: 0.3, child: _piece(letter, piece))
                    else
                      Semantics(
                        key: ValueKey(
                          'verify-tile-$i-$letter-${_puzzle.misses}',
                        ),
                        button: true,
                        label: l.nyxVerifyPiece(letter),
                        // TalkBack: a double tap tries the piece.
                        onTap: () => _drop(letter),
                        child: Draggable<String>(
                          data: letter,
                          maxSimultaneousDrags: _puzzle.solved ? 0 : 1,
                          onDragStarted: () {
                            HapticFeedback.selectionClick();
                            setState(() => _dragging = true);
                          },
                          onDragEnd: (_) {
                            if (mounted) setState(() => _dragging = false);
                          },
                          feedback: Material(
                            type: MaterialType.transparency,
                            child: Directionality(
                              textDirection: TextDirection.ltr,
                              child: Transform.scale(
                                scale: 1.1,
                                child: _piece(letter, piece, lift: 1),
                              ),
                            ),
                          ),
                          childWhenDragging: Opacity(
                            opacity: 0.22,
                            child: _piece(letter, piece),
                          ),
                          child: _piece(letter, piece),
                        ),
                      ),
                ],
              ),
            ),
          ),
          // The hint: a hand that lifts a piece toward the gap.
          if (!_puzzle.solved && !_dragging && !_still)
            Positioned.fill(
              child: IgnorePointer(
                child: AnimatedBuilder(
                  animation: _hint,
                  builder: (context, _) {
                    final t = _hint.value;
                    final up = Curves.easeInOut.transform(
                      (t * 1.25).clamp(0.0, 1.0),
                    );
                    final fade = t < 0.8 ? 1.0 : 1 - (t - 0.8) / 0.2;
                    return Align(
                      alignment: const Alignment(-0.36, 1.25),
                      child: Opacity(
                        opacity: 0.9 * fade,
                        child: Transform.translate(
                          offset: Offset(0, -34 * up),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.keyboard_double_arrow_up_rounded,
                                size: 18,
                                color: VerifyColors.light.withValues(
                                  alpha: 0.5 + 0.5 * up,
                                ),
                              ),
                              Icon(
                                Icons.touch_app_rounded,
                                size: 30,
                                color: VerifyColors.light,
                                shadows: [
                                  Shadow(
                                    color: VerifyColors.magenta.withValues(
                                      alpha: 0.9,
                                    ),
                                    blurRadius: 12,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
        ],
      ),
    );
  }
}
