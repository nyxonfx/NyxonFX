import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import 'email_request.dart';
import 'nyx_theme.dart';
import 'nyx_widgets.dart';
import 'support_page.dart';

/// The display font of the email-request dialog and form (Lalezar, SIL
/// Open Font License 1.1, assets/fonts/Lalezar/OFL.txt): Persian and Latin.
const nyxDisplayFont = 'Lalezar';

/// The theme's own accent (NX Teal, Gold or Violet), not a home mode's
/// tint: the dialog and form follow the chosen theme.
Color _themeAccent(BuildContext context) => NyxScope.of(context).look.accent;

bool _still(BuildContext context) =>
    MediaQuery.maybeDisableAnimationsOf(context) ?? false;

// ------------------------------------------------------------------ card

/// "Automatic email creation" on the Firefox and Proton homes: opens the
/// intro dialog, then the request form.
class EmailRequestCard extends StatelessWidget {
  const EmailRequestCard({super.key, required this.service, this.color});

  final EmailRequestService service;

  /// The home's color (Mozilla's violet, Proton's purple).
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final tint = color ?? NyxScope.of(context).accent;
    return NyxGlass(
      skew: -0.04,
      color: tint,
      glow: 0.45,
      padding: const EdgeInsets.fromLTRB(14, 12, 10, 12),
      onTap: () => showEmailRequestIntro(context, service),
      child: Semantics(
        button: true,
        child: Row(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(13),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    tint.withValues(alpha: 0.6),
                    tint.withValues(alpha: 0.18),
                  ],
                ),
                border: Border.all(color: tint.withValues(alpha: 0.7)),
              ),
              child: const Icon(
                Icons.mark_email_unread_rounded,
                color: Colors.white,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l.nyxEmailAutoTitle,
                    style: const TextStyle(
                      fontFamily: nyxDisplayFont,
                      fontSize: 19,
                      color: NyxColors.text,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    l.nyxEmailAutoCardHint,
                    style: const TextStyle(
                      color: NyxColors.muted,
                      fontSize: 12.5,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right_rounded, color: NyxColors.muted),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------- dialog

/// The intro: a small glass dialog in the theme's accent, the message in
/// the display font, and Continue to the form.
Future<void> showEmailRequestIntro(
  BuildContext context,
  EmailRequestService service,
) async {
  final go = await showGeneralDialog<bool>(
    context: context,
    barrierDismissible: true,
    barrierLabel: MaterialLocalizations.of(context).closeButtonLabel,
    barrierColor: const Color(0xA6000000),
    transitionDuration: _still(context)
        ? Duration.zero
        : const Duration(milliseconds: 260),
    pageBuilder: (dialog, _, _) => const _IntroDialog(),
    transitionBuilder: (context, a, _, child) {
      final t = Curves.easeOutBack.transform(a.value.clamp(0, 1));
      return Opacity(
        opacity: a.value.clamp(0, 1),
        child: Transform.scale(scale: 0.92 + 0.08 * t, child: child),
      );
    },
  );
  if (go != true || !context.mounted) return;
  await Navigator.of(context, rootNavigator: true).push<void>(
    NyxPage.route(
      AppLocalizations.of(context).nyxEmailAutoTitle,
      () => EmailRequestPage(service: service),
    ),
  );
}

class _IntroDialog extends StatelessWidget {
  const _IntroDialog();

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final accent = _themeAccent(context);
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 400),
          child: Material(
            type: MaterialType.transparency,
            child: Container(
              padding: const EdgeInsets.fromLTRB(20, 22, 20, 16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(26),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color.alphaBlend(
                      accent.withValues(alpha: 0.16),
                      NyxColors.deep,
                    ),
                    NyxColors.space,
                  ],
                ),
                border: Border.all(color: accent.withValues(alpha: 0.55)),
                boxShadow: [
                  BoxShadow(
                    color: accent.withValues(alpha: 0.32),
                    blurRadius: 32,
                  ),
                  const BoxShadow(color: Color(0x99000000), blurRadius: 18),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.mark_email_unread_rounded,
                    size: 40,
                    color: accent,
                    shadows: [Shadow(color: accent, blurRadius: 18)],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l.nyxEmailAutoTitle,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: nyxDisplayFont,
                      fontSize: 26,
                      color: accent,
                      shadows: [
                        Shadow(
                          color: accent.withValues(alpha: 0.6),
                          blurRadius: 14,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    l.nyxEmailAutoIntro,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontFamily: nyxDisplayFont,
                      fontSize: 18,
                      height: 1.7,
                      color: NyxColors.text,
                    ),
                  ),
                  const SizedBox(height: 18),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      style: FilledButton.styleFrom(
                        backgroundColor: accent,
                        foregroundColor: onAccent(accent),
                        padding: const EdgeInsets.symmetric(vertical: 13),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      onPressed: () => Navigator.of(context).pop(true),
                      icon: const Icon(Icons.arrow_forward_rounded),
                      label: Text(
                        l.nyxEmailContinue,
                        style: const TextStyle(
                          fontFamily: nyxDisplayFont,
                          fontSize: 19,
                        ),
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(false),
                    child: Text(
                      MaterialLocalizations.of(context).cancelButtonLabel,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ------------------------------------------------------------------ form

/// The request form: NYXONFX, the form's title and service, Telegram,
/// Rubika and email, the letter puzzle, and Send (enabled once the form is
/// valid and the puzzle solved).
class EmailRequestPage extends StatefulWidget {
  const EmailRequestPage({super.key, required this.service, this.puzzle});

  final EmailRequestService service;

  /// A puzzle with a known order, for tests.
  final LetterPuzzle? puzzle;

  @override
  State<EmailRequestPage> createState() => _EmailRequestPageState();
}

class _EmailRequestPageState extends State<EmailRequestPage> {
  final _telegram = TextEditingController();
  final _rubika = TextEditingController();
  final _email = TextEditingController();
  late final LetterPuzzle _puzzle = widget.puzzle ?? LetterPuzzle();

  // Errors show once a field was left or Send was tried.
  final _touched = <String>{};
  bool _sending = false;
  EmailRequest? _request;
  EmailRequestResult? _result;

  @override
  void initState() {
    super.initState();
    for (final c in [_telegram, _rubika, _email]) {
      c.addListener(_changed);
    }
    _puzzle.addListener(_changed);
  }

  void _changed() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _telegram.dispose();
    _rubika.dispose();
    _email.dispose();
    _puzzle.removeListener(_changed);
    if (widget.puzzle == null) _puzzle.dispose();
    super.dispose();
  }

  bool get _formValid => emailRequestFormValid(
    telegram: _telegram.text,
    rubika: _rubika.text,
    email: _email.text,
  );

  bool get _canSend => _formValid && _puzzle.solved && !_sending;

  Future<void> _send() async {
    if (!_canSend) {
      setState(() => _touched.addAll(['telegram', 'rubika', 'email']));
      return;
    }
    final request =
        _request ??
        EmailRequest.fromForm(
          service: widget.service,
          telegram: _telegram.text,
          rubika: _rubika.text,
          email: _email.text,
          locale: Localizations.localeOf(context).toLanguageTag(),
        );
    setState(() {
      _request = request;
      _sending = true;
      _result = null;
    });
    final result = await EmailRequestClient.send(request);
    if (!mounted) return;
    setState(() {
      _sending = false;
      _result = result;
    });
  }

  Future<void> _viaTelegram() async {
    final l = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final request =
        _request ??
        EmailRequest.fromForm(
          service: widget.service,
          telegram: _telegram.text,
          rubika: _rubika.text,
          email: _email.text,
          locale: Localizations.localeOf(context).toLanguageTag(),
        );
    await Clipboard.setData(ClipboardData(text: request.toText()));
    messenger.showSnackBar(SnackBar(content: Text(l.nyxEmailCopied)));
    if (mounted) await NyxSupport.openTelegram(context);
  }

  String? _error(String field, AppLocalizations l) {
    if (!_touched.contains(field)) return null;
    switch (field) {
      case 'telegram':
        if (telegramProblem(_telegram.text) != null) {
          return l.nyxEmailTelegramInvalid;
        }
      case 'rubika':
        if (rubikaProblem(_rubika.text) != null) return l.nyxEmailRubikaInvalid;
      case 'email':
        return switch (emailProblem(_email.text)) {
          FieldProblem.required => l.nyxEmailRequired,
          FieldProblem.invalid => l.nyxEmailEmailInvalid,
          null => null,
        };
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final accent = _themeAccent(context);
    final result = _result;
    final contactMissing =
        _touched.contains('telegram') &&
        _touched.contains('rubika') &&
        !contactGiven(_telegram.text, _rubika.text);
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
      children: [
        _Brand(accent: accent),
        const SizedBox(height: 4),
        Text(
          l.nyxEmailFormTitle,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontFamily: nyxDisplayFont,
            fontSize: 24,
            color: NyxColors.text,
          ),
        ),
        const SizedBox(height: 6),
        Center(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: accent.withValues(alpha: 0.14),
              border: Border.all(color: accent.withValues(alpha: 0.5)),
            ),
            child: Text(
              widget.service == EmailRequestService.proton
                  ? l.nyxEmailForProton
                  : l.nyxEmailForFirefox,
              style: TextStyle(color: accent, fontWeight: FontWeight.w600),
            ),
          ),
        ),
        const SizedBox(height: 16),
        if (result is EmailRequestSent)
          _SentCard(
            accent: accent,
            requestId: result.requestId,
            onDone: () => Navigator.of(context).maybePop(),
          )
        else ...[
          NyxGlass(
            skew: -0.03,
            tilt: false,
            color: accent,
            glow: 0.35,
            padding: const EdgeInsets.fromLTRB(14, 14, 14, 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _Field(
                  controller: _telegram,
                  label: l.nyxEmailTelegram,
                  icon: Icons.send_rounded,
                  prefix: '@',
                  hint: 'username',
                  error: _error('telegram', l),
                  onLeave: () => setState(() => _touched.add('telegram')),
                ),
                const SizedBox(height: 10),
                _Field(
                  controller: _rubika,
                  label: l.nyxEmailRubika,
                  icon: Icons.forum_rounded,
                  prefix: '@',
                  hint: 'username',
                  error: _error('rubika', l),
                  onLeave: () => setState(() => _touched.add('rubika')),
                ),
                Padding(
                  padding: const EdgeInsetsDirectional.only(
                    start: 4,
                    top: 6,
                    bottom: 8,
                  ),
                  child: Text(
                    l.nyxEmailContactRule,
                    style: TextStyle(
                      color: contactMissing ? NyxColors.bad : NyxColors.muted,
                      fontSize: 12.5,
                    ),
                  ),
                ),
                _Field(
                  controller: _email,
                  label: l.nyxEmailEmail,
                  icon: Icons.alternate_email_rounded,
                  hint: 'name@gmail.com',
                  helper: l.nyxEmailEmailHint,
                  keyboard: TextInputType.emailAddress,
                  error: _error('email', l),
                  onLeave: () => setState(() => _touched.add('email')),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.lock_outline_rounded,
                        size: 16,
                        color: NyxColors.muted,
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          l.nyxEmailNoPassword,
                          style: const TextStyle(
                            color: NyxColors.muted,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          LetterPuzzleView(puzzle: _puzzle, accent: accent),
          const SizedBox(height: 16),
          if (result is EmailRequestFailed)
            _FailedCard(
              result: result,
              onRetry: _sending ? null : _send,
              onTelegram: _viaTelegram,
            ),
          if (result is EmailRequestFailed) const SizedBox(height: 12),
          if (_sending)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Column(
                children: [
                  const LinearProgressIndicator(),
                  const SizedBox(height: 6),
                  Text(
                    l.nyxEmailSending,
                    style: const TextStyle(color: NyxColors.muted),
                  ),
                ],
              ),
            ),
          FilledButton.icon(
            key: const ValueKey('email-request-send'),
            style: FilledButton.styleFrom(
              backgroundColor: accent,
              foregroundColor: onAccent(accent),
              disabledBackgroundColor: Colors.white.withValues(alpha: 0.08),
              disabledForegroundColor: NyxColors.muted,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            onPressed: _canSend ? _send : null,
            icon: const Icon(Icons.outgoing_mail),
            label: Text(
              l.nyxEmailSubmit,
              style: const TextStyle(fontFamily: nyxDisplayFont, fontSize: 19),
            ),
          ),
        ],
      ],
    );
  }
}

/// NYXONFX in Orbitron, lit in the theme's accent.
class _Brand extends StatelessWidget {
  const _Brand({required this.accent});

  final Color accent;

  @override
  Widget build(BuildContext context) => Center(
    child: ShaderMask(
      shaderCallback: (r) => LinearGradient(
        colors: [Colors.white, accent, Colors.white],
        stops: const [0, 0.5, 1],
      ).createShader(r),
      child: Text(
        'NYXONFX',
        textDirection: TextDirection.ltr,
        style: TextStyle(
          fontFamily: 'Orbitron',
          fontSize: 34,
          fontWeight: FontWeight.w900,
          letterSpacing: 6,
          color: Colors.white,
          shadows: [
            Shadow(color: accent.withValues(alpha: 0.9), blurRadius: 22),
          ],
        ),
      ),
    ),
  );
}

class _Field extends StatelessWidget {
  const _Field({
    required this.controller,
    required this.label,
    required this.icon,
    required this.onLeave,
    this.prefix,
    this.hint,
    this.helper,
    this.error,
    this.keyboard,
  });

  final TextEditingController controller;
  final String label;
  final IconData icon;
  final VoidCallback onLeave;
  final String? prefix;
  final String? hint;
  final String? helper;
  final String? error;
  final TextInputType? keyboard;

  @override
  Widget build(BuildContext context) => Focus(
    onFocusChange: (has) {
      if (!has) onLeave();
    },
    child: TextField(
      controller: controller,
      keyboardType: keyboard,
      autocorrect: false,
      enableSuggestions: false,
      textDirection: TextDirection.ltr,
      inputFormatters: [
        FilteringTextInputFormatter.deny(RegExp(r'\s')),
        LengthLimitingTextInputFormatter(prefix == null ? 254 : 33),
      ],
      style: const TextStyle(color: NyxColors.text),
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        helperText: helper,
        errorText: error,
        prefixIcon: Icon(icon),
        prefixText: prefix,
        border: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(14)),
        ),
      ),
    ),
  );
}

class _SentCard extends StatelessWidget {
  const _SentCard({
    required this.accent,
    required this.requestId,
    required this.onDone,
  });

  final Color accent;
  final String requestId;
  final VoidCallback onDone;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return NyxGlass(
      skew: -0.03,
      tilt: false,
      color: NyxColors.good,
      glow: 0.6,
      padding: const EdgeInsets.fromLTRB(16, 18, 16, 12),
      child: Column(
        children: [
          const Icon(
            Icons.mark_email_read_rounded,
            size: 44,
            color: NyxColors.good,
          ),
          const SizedBox(height: 8),
          Text(
            l.nyxEmailSentTitle,
            style: const TextStyle(
              fontFamily: nyxDisplayFont,
              fontSize: 24,
              color: NyxColors.text,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            l.nyxEmailSentBody,
            textAlign: TextAlign.center,
            style: const TextStyle(color: NyxColors.text, height: 1.5),
          ),
          const SizedBox(height: 10),
          SelectableText(
            l.nyxEmailRequestId(requestId),
            textAlign: TextAlign.center,
            style: TextStyle(color: accent, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          TextButton(onPressed: onDone, child: Text(l.nyxEmailDone)),
        ],
      ),
    );
  }
}

class _FailedCard extends StatelessWidget {
  const _FailedCard({
    required this.result,
    required this.onRetry,
    required this.onTelegram,
  });

  final EmailRequestFailed result;
  final VoidCallback? onRetry;
  final VoidCallback onTelegram;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final message = switch (result.reason) {
      EmailRequestFailure.notConfigured => l.nyxEmailFailNotConfigured,
      EmailRequestFailure.rateLimited => l.nyxEmailFailRate,
      EmailRequestFailure.rejected => l.nyxEmailFailRejected(
        result.detail.isEmpty ? '—' : result.detail,
      ),
      EmailRequestFailure.network => l.nyxEmailFailNetwork,
    };
    return NyxGlass(
      skew: -0.03,
      tilt: false,
      color: NyxColors.bad,
      glow: 0.4,
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const Icon(Icons.error_outline_rounded, color: NyxColors.bad),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  l.nyxEmailFailedTitle,
                  style: const TextStyle(
                    color: NyxColors.text,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(message, style: const TextStyle(color: NyxColors.text)),
          const SizedBox(height: 10),
          if (result.reason != EmailRequestFailure.notConfigured)
            OutlinedButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh_rounded),
              label: Text(l.nyxSignupRetry),
            ),
          const SizedBox(height: 8),
          FilledButton.icon(
            style: FilledButton.styleFrom(
              backgroundColor: NyxColors.telegram,
              foregroundColor: Colors.white,
            ),
            onPressed: onTelegram,
            icon: const Icon(Icons.send_rounded),
            label: Text(l.nyxEmailViaTelegram),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------- puzzle

/// The letter puzzle: N Y X [slot] N F X, and three tiles under it. The O
/// is pressed and dragged into the glowing slot; an arrow hints the way.
/// A right drop snaps in with a short glow; a wrong one shakes the slot
/// and the tiles are dealt again. With reduced motion nothing moves but
/// the drag itself.
class LetterPuzzleView extends StatefulWidget {
  const LetterPuzzleView({
    super.key,
    required this.puzzle,
    required this.accent,
  });

  final LetterPuzzle puzzle;
  final Color accent;

  @override
  State<LetterPuzzleView> createState() => _LetterPuzzleViewState();
}

class _LetterPuzzleViewState extends State<LetterPuzzleView>
    with TickerProviderStateMixin {
  late final AnimationController _hint = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1100),
  );
  late final AnimationController _shake = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 420),
  );
  late final AnimationController _win = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 520),
  );
  bool _hover = false;
  bool _wrong = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final still = _still(context);
    if (still || widget.puzzle.solved) {
      _hint.stop();
    } else if (!_hint.isAnimating) {
      _hint.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _hint.dispose();
    _shake.dispose();
    _win.dispose();
    super.dispose();
  }

  void _dropped(String letter) {
    final ok = widget.puzzle.drop(letter);
    final still = _still(context);
    if (ok) {
      HapticFeedback.mediumImpact();
      _hint.stop();
      if (!still) _win.forward(from: 0);
      setState(() => _wrong = false);
    } else {
      HapticFeedback.heavyImpact();
      if (!still) _shake.forward(from: 0);
      setState(() => _wrong = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final accent = widget.accent;
    final puzzle = widget.puzzle;
    return NyxGlass(
      skew: -0.03,
      tilt: false,
      color: puzzle.solved ? NyxColors.good : accent,
      glow: 0.45,
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 14),
      child: Column(
        children: [
          Row(
            children: [
              Icon(
                puzzle.solved
                    ? Icons.verified_user_rounded
                    : Icons.shield_outlined,
                color: puzzle.solved ? NyxColors.good : accent,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  l.nyxPuzzleTitle,
                  style: const TextStyle(
                    color: NyxColors.text,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              if (puzzle.solved)
                Text(
                  '✓ ${l.nyxPuzzleSolved}',
                  style: const TextStyle(
                    color: NyxColors.good,
                    fontWeight: FontWeight.w700,
                  ),
                ),
            ],
          ),
          const SizedBox(height: 12),
          // The word reads left to right in every language.
          Directionality(
            textDirection: TextDirection.ltr,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  for (final c in LetterPuzzle.before.split(''))
                    _Letter(letter: c, accent: accent),
                  _slot(accent),
                  for (final c in LetterPuzzle.after.split(''))
                    _Letter(letter: c, accent: accent),
                ],
              ),
            ),
          ),
          if (!puzzle.solved) ...[
            SizedBox(
              height: 30,
              child: AnimatedBuilder(
                animation: _hint,
                builder: (context, _) => Transform.translate(
                  offset: Offset(0, 6 * (1 - _hint.value)),
                  child: Icon(
                    Icons.keyboard_double_arrow_up_rounded,
                    color: accent.withValues(alpha: 0.5 + 0.5 * _hint.value),
                  ),
                ),
              ),
            ),
            Directionality(
              textDirection: TextDirection.ltr,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  for (final (i, letter) in puzzle.tiles.indexed)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 9),
                      child: _DragTile(
                        key: ValueKey('tile-$i-$letter-${puzzle.misses}'),
                        letter: letter,
                        accent: accent,
                        semantic: l.nyxPuzzleTile(letter),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Text(
              _wrong ? l.nyxPuzzleWrong : l.nyxPuzzleHint,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: _wrong ? NyxColors.warn : NyxColors.muted,
                fontSize: 12.5,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _slot(Color accent) {
    final solved = widget.puzzle.solved;
    return AnimatedBuilder(
      animation: Listenable.merge([_shake, _win, _hint]),
      builder: (context, _) {
        final shake =
            math.sin(_shake.value * math.pi * 6) * 8 * (1 - _shake.value);
        final win = Curves.easeOut.transform(_win.value);
        final pulse = solved ? 1 - win : _hint.value;
        final color = solved
            ? NyxColors.good
            : _shake.isAnimating
            ? NyxColors.bad
            : accent;
        return Transform.translate(
          offset: Offset(shake, 0),
          child: Transform.scale(
            scale: solved ? 1 + 0.12 * math.sin(win * math.pi) : 1,
            child: DragTarget<String>(
              onWillAcceptWithDetails: (_) {
                setState(() => _hover = true);
                return !solved;
              },
              onLeave: (_) => setState(() => _hover = false),
              onAcceptWithDetails: (d) {
                setState(() => _hover = false);
                _dropped(d.data);
              },
              builder: (context, _, _) => Semantics(
                label: solved ? 'O' : l10nSlot(context),
                child: Container(
                  key: const ValueKey('puzzle-slot'),
                  width: 46,
                  height: 56,
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    // A dark well: the glow stays around the outline.
                    color: Color.alphaBlend(
                      (solved ? NyxColors.good : color).withValues(
                        alpha: solved ? 0.16 : (_hover ? 0.22 : 0.05),
                      ),
                      NyxColors.space,
                    ),
                    border: Border.all(
                      color: color.withValues(alpha: _hover ? 1 : 0.85),
                      width: _hover ? 2.6 : 1.8,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: color.withValues(alpha: 0.25 + 0.35 * pulse),
                        blurRadius: 10 + 10 * pulse,
                      ),
                    ],
                  ),
                  child: solved
                      ? const _LetterText('O', color: NyxColors.good)
                      : null,
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  static String l10nSlot(BuildContext context) =>
      AppLocalizations.of(context).nyxPuzzleSlot;
}

class _LetterText extends StatelessWidget {
  const _LetterText(this.letter, {this.color = NyxColors.text});

  final String letter;
  final Color color;

  @override
  Widget build(BuildContext context) => Text(
    letter,
    style: TextStyle(
      fontFamily: 'Orbitron',
      fontSize: 26,
      fontWeight: FontWeight.w800,
      color: color,
    ),
  );
}

/// A fixed letter of the word.
class _Letter extends StatelessWidget {
  const _Letter({required this.letter, required this.accent});

  final String letter;
  final Color accent;

  @override
  Widget build(BuildContext context) => Container(
    width: 38,
    height: 50,
    margin: const EdgeInsets.symmetric(horizontal: 2),
    alignment: Alignment.center,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(10),
      gradient: LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Colors.white.withValues(alpha: 0.10),
          Colors.white.withValues(alpha: 0.03),
        ],
      ),
      border: Border.all(color: accent.withValues(alpha: 0.25)),
    ),
    child: _LetterText(letter),
  );
}

/// A letter tile the user presses and drags.
class _DragTile extends StatelessWidget {
  const _DragTile({
    super.key,
    required this.letter,
    required this.accent,
    required this.semantic,
  });

  final String letter;
  final Color accent;
  final String semantic;

  Widget _tile({double lift = 0}) => Container(
    width: 54,
    height: 62,
    alignment: Alignment.center,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(14),
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color.alphaBlend(accent.withValues(alpha: 0.35), NyxColors.deep),
          NyxColors.navy,
        ],
      ),
      border: Border.all(color: accent.withValues(alpha: 0.8), width: 1.4),
      boxShadow: [
        BoxShadow(
          color: accent.withValues(alpha: 0.25 + lift * 0.3),
          blurRadius: 10 + lift * 12,
          offset: Offset(0, 3 + lift * 6),
        ),
      ],
    ),
    child: _LetterText(letter),
  );

  @override
  Widget build(BuildContext context) => Semantics(
    label: semantic,
    child: Draggable<String>(
      data: letter,
      feedback: Material(
        type: MaterialType.transparency,
        child: Transform.scale(scale: 1.12, child: _tile(lift: 1)),
      ),
      childWhenDragging: Opacity(opacity: 0.25, child: _tile()),
      child: _tile(),
    ),
  );
}
