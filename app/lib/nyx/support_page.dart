import 'dart:io';

import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import '../platform.dart';
import '../ui/widgets.dart';
import 'nyx_platform.dart';
import 'nyx_theme.dart';
import 'nyx_widgets.dart';

/// NyxonFX's support contacts.
abstract final class NyxSupport {
  static const telegram = 'nyxonfx';
  static const email = 'nyxonfx@gmail.com';
  static const subject = 'NyxonFX Support';

  /// The Telegram app on @nyxonfx (tg://resolve), else t.me/nyxonfx.
  static Future<void> openTelegram(BuildContext context) async {
    if (await NyxPlatform.openTelegram(telegram)) return;
    if (context.mounted) await openLink(context, 'https://t.me/$telegram');
  }

  /// Gmail's compose screen to the support address, else any mail app.
  static Future<void> openEmail(BuildContext context) async {
    if (await NyxPlatform.openEmail(email, subject)) return;
    if (!context.mounted) return;
    final mailto = Uri(
      scheme: 'mailto',
      path: email,
      queryParameters: {'subject': subject},
    ).toString();
    if (Platform.isAndroid || !await openUrl(mailto)) {
      if (context.mounted) await showLink(context, email);
    }
  }
}

/// Support: Telegram and email, and a short FAQ.
class SupportPage extends StatelessWidget {
  const SupportPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      children: [
        _ContactCard(
          color: NyxColors.telegram,
          icon: Icons.send_rounded,
          title: l.nyxTelegram,
          value: '@${NyxSupport.telegram}',
          onTap: () => NyxSupport.openTelegram(context),
        ),
        const SizedBox(height: 16),
        _ContactCard(
          color: NyxColors.gmail,
          icon: Icons.mail_rounded,
          title: l.nyxEmail,
          value: NyxSupport.email,
          onTap: () => NyxSupport.openEmail(context),
        ),
        const SizedBox(height: 20),
        NyxGroup(
          title: l.nyxFaq,
          children: [
            _Faq(question: l.nyxFaqConfigsQ, answer: l.nyxFaqConfigsA),
            _Faq(question: l.nyxFaq50Q, answer: l.nyxFaq50A),
            _Faq(question: l.nyxFaqProblemsQ, answer: l.nyxFaqProblemsA),
          ],
        ),
        Center(
          child: Text(
            l.nyxResponseTime,
            style: const TextStyle(color: NyxColors.muted, fontSize: 13),
          ),
        ),
      ],
    );
  }
}

class _ContactCard extends StatelessWidget {
  const _ContactCard({
    required this.color,
    required this.icon,
    required this.title,
    required this.value,
    required this.onTap,
  });

  final Color color;
  final IconData icon;
  final String title;
  final String value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => NyxGlass(
    skew: -0.14,
    color: color,
    onTap: onTap,
    padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 22),
    child: Row(
      children: [
        Icon(
          icon,
          size: 44,
          color: color,
          shadows: [Shadow(color: color, blurRadius: 16)],
        ),
        const SizedBox(width: 18),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: NyxColors.text,
                ),
              ),
              Text(
                value,
                textDirection: TextDirection.ltr,
                style: const TextStyle(color: NyxColors.muted, fontSize: 15),
              ),
            ],
          ),
        ),
        const Icon(Icons.chevron_right_rounded, color: NyxColors.muted),
      ],
    ),
  );
}

class _Faq extends StatelessWidget {
  const _Faq({required this.question, required this.answer});

  final String question;
  final String answer;

  @override
  Widget build(BuildContext context) => Theme(
    data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
    child: ExpansionTile(
      title: Text(question, style: const TextStyle(color: NyxColors.text)),
      iconColor: NyxScope.of(context).accent,
      collapsedIconColor: NyxColors.muted,
      childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
      children: [
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: Text(answer, style: const TextStyle(color: NyxColors.muted)),
        ),
      ],
    ),
  );
}
