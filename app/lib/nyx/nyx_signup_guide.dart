import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import 'nyx_theme.dart';

/// The services a sign-up guide is for. The user fills every page
/// themselves: the guide only explains the steps.
enum SignupGuide { mozilla, proton, windscribe }

const protonSignupUrl = 'https://account.proton.me/signup';
const protonDownloadsUrl = 'https://account.protonvpn.com/downloads';
const windscribeSignupUrl = 'https://windscribe.com/signup';
const windscribeConfigUrl = 'https://windscribe.com/getconfig/wireguard';

/// The guide's title, color and steps: each the app's language, and the
/// English beside it when that is another one.
({String title, Color color, List<(String, String)> steps}) _guide(
  AppLocalizations l,
  SignupGuide g,
) => switch (g) {
  SignupGuide.mozilla => (
    title: 'Mozilla account',
    color: NyxModeColors.firefoxViolet,
    steps: [
      (l.nyxGuideMozilla1, 'Turn NyxonFX on first.'),
      (l.nyxGuideMozilla2, 'Open the sign-up page here.'),
      (l.nyxGuideMozilla3, 'Use a real email you can open (Gmail).'),
      (l.nyxGuideMozilla4, 'Enter the code Mozilla emails you.'),
      (l.nyxGuideMozilla5, 'Add the account in Accounts.'),
    ],
  ),
  SignupGuide.proton => (
    title: 'Proton VPN',
    color: NyxModeColors.proton,
    steps: [
      (l.nyxGuideProton1, 'Connect first (any mode).'),
      (l.nyxGuideProton2, 'Open account.proton.me/signup.'),
      (l.nyxGuideProton3, 'Pick the Free plan.'),
      (l.nyxGuideProton4, 'Verify with the code sent to your email.'),
      (l.nyxGuideProton5, 'Downloads › WireGuard: download a config.'),
      (l.nyxGuideProton6, 'Import the .conf file here.'),
    ],
  ),
  SignupGuide.windscribe => (
    title: 'Windscribe',
    color: const Color(0xFF3FD1FF),
    steps: [
      (l.nyxGuideProton1, 'Connect first (any mode).'),
      (l.nyxGuideWindscribe2, 'Open windscribe.com/signup.'),
      (l.nyxGuideWindscribe3, 'Confirm your email (10 GB a month free).'),
      (l.nyxGuideWindscribe4, 'Config generator › WireGuard: download one.'),
      (l.nyxGuideProton6, 'Import the .conf file here.'),
    ],
  ),
};

/// The "Sign-up guide" button for an app bar or a row.
class SignupGuideButton extends StatelessWidget {
  const SignupGuideButton({
    super.key,
    required this.guide,
    this.compact = true,
  });

  final SignupGuide guide;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    if (compact) {
      return IconButton(
        tooltip: l.nyxSignupGuide,
        icon: const Icon(Icons.auto_stories_rounded),
        onPressed: () => showSignupGuide(context, guide),
      );
    }
    return TextButton.icon(
      onPressed: () => showSignupGuide(context, guide),
      icon: const Icon(Icons.auto_stories_rounded, size: 18),
      label: Text(l.nyxSignupGuide),
    );
  }
}

/// Opens the guide: a tilted frosted-glass panel that unfolds in 3D.
Future<void> showSignupGuide(BuildContext context, SignupGuide guide) {
  final still = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
  return showGeneralDialog<void>(
    context: context,
    barrierDismissible: true,
    barrierLabel: MaterialLocalizations.of(context).closeButtonLabel,
    barrierColor: const Color(0x99000000),
    transitionDuration: still
        ? Duration.zero
        : const Duration(milliseconds: 560),
    pageBuilder: (context, _, _) => _GuidePanel(guide: guide),
    transitionBuilder: (context, a, _, child) {
      final t = Curves.easeOutBack.transform(a.value.clamp(0, 1));
      final fold = (1 - t) * 1.25; // folded flat, then up
      return Opacity(
        opacity: a.value.clamp(0, 1),
        child: Transform(
          alignment: Alignment.bottomCenter,
          transform: Matrix4.identity()
            ..setEntry(3, 2, 0.0014)
            ..rotateX(fold + 0.07)
            ..rotateY(-0.06 * t),
          child: child,
        ),
      );
    },
  );
}

class _GuidePanel extends StatelessWidget {
  const _GuidePanel({required this.guide});

  final SignupGuide guide;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final g = _guide(l, guide);
    final english = Localizations.localeOf(context).languageCode == 'en';
    final c = g.color;
    return SafeArea(
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 460),
            child: Material(
              type: MaterialType.transparency,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(26),
                child: BackdropFilter(
                  filter: ui.ImageFilter.blur(sigmaX: 18, sigmaY: 18),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(26),
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Colors.white.withValues(alpha: 0.14),
                          c.withValues(alpha: 0.10),
                          Colors.black.withValues(alpha: 0.35),
                        ],
                      ),
                      border: Border.all(
                        color: c.withValues(alpha: 0.7),
                        width: 1.3,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: c.withValues(alpha: 0.35),
                          blurRadius: 30,
                        ),
                      ],
                    ),
                    padding: const EdgeInsets.fromLTRB(20, 18, 20, 12),
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            'SIGN-UP GUIDE',
                            style: TextStyle(
                              fontFamily: 'Orbitron',
                              fontSize: 13,
                              letterSpacing: 3,
                              fontWeight: FontWeight.w700,
                              color: c,
                              shadows: [Shadow(color: c, blurRadius: 12)],
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            g.title,
                            style: const TextStyle(
                              fontFamily: 'Orbitron',
                              fontSize: 22,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 14),
                          for (var i = 0; i < g.steps.length; i++)
                            _Step(
                              n: i + 1,
                              color: c,
                              text: g.steps[i].$1,
                              english: english ? null : g.steps[i].$2,
                            ),
                          const SizedBox(height: 4),
                          Text(
                            l.nyxGuideNoAutofill,
                            style: const TextStyle(
                              color: NyxColors.muted,
                              fontSize: 12,
                            ),
                          ),
                          Align(
                            alignment: AlignmentDirectional.centerEnd,
                            child: TextButton(
                              onPressed: () => Navigator.of(context).pop(),
                              child: Text(
                                MaterialLocalizations.of(context)
                                    .closeButtonLabel,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Step extends StatelessWidget {
  const _Step({
    required this.n,
    required this.color,
    required this.text,
    this.english,
  });

  final int n;
  final Color color;
  final String text;
  final String? english;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 30,
          height: 30,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: color.withValues(alpha: 0.18),
            border: Border.all(color: color, width: 1.4),
            boxShadow: [
              BoxShadow(color: color.withValues(alpha: 0.5), blurRadius: 10),
            ],
          ),
          child: Text(
            '$n',
            style: const TextStyle(
              fontFamily: 'Orbitron',
              fontWeight: FontWeight.w800,
              color: Colors.white,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                text,
                style: const TextStyle(
                  color: NyxColors.text,
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
              if (english != null)
                Text(
                  english!,
                  textDirection: TextDirection.ltr,
                  style: const TextStyle(color: NyxColors.muted, fontSize: 12),
                ),
            ],
          ),
        ),
      ],
    ),
  );
}
