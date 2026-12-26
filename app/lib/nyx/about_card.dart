import 'package:material_ui/material_ui.dart';

import '../app_info.dart';
import '../l10n/app_localizations.dart';
import '../ui/widgets.dart';
import 'nyx_theme.dart';
import 'nyx_widgets.dart';

/// NyxonFX's own source, which GPL-3.0 keeps open.
const nyxSourceUrl = 'https://github.com/$githubRepo';

/// The upstream project NyxonFX is built on.
const upstreamSourceUrl = 'https://github.com/armanlife/arman-vpn-client';

/// Who made what: NyxonFX is an unofficial client, not Mozilla's, built on
/// Arman VPN, under the GPL-3.0 like it.
class NyxAboutCard extends StatelessWidget {
  const NyxAboutCard({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return NyxGlass(
      skew: -0.05,
      tilt: false,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [NyxLogo(size: 44), SizedBox(width: 12), NyxWordmark()],
          ),
          const SizedBox(height: 12),
          Text(
            l.nyxUnofficial,
            textAlign: TextAlign.center,
            style: const TextStyle(color: NyxColors.text),
          ),
          const SizedBox(height: 6),
          Text(
            l.nyxCredits,
            textAlign: TextAlign.center,
            style: const TextStyle(color: NyxColors.muted, fontSize: 13),
          ),
          const SizedBox(height: 8),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 8,
            children: [
              TextButton.icon(
                onPressed: () => openLink(context, nyxSourceUrl),
                icon: const Icon(Icons.code_rounded, size: 18),
                label: Text(l.nyxSourceCode),
              ),
              TextButton.icon(
                onPressed: () => openLink(context, upstreamSourceUrl),
                icon: const Icon(Icons.favorite_outline_rounded, size: 18),
                label: const Text(
                  'Arman VPN',
                  textDirection: TextDirection.ltr,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// The maker's credit, small and centered at the foot of Settings and
/// About, with the version under it.
/// TRADEMARKS.md: the brand is not under the GPL.
const nyxTrademarksUrl =
    'https://github.com/nyxonfx/NyxonFX/blob/nyxonfx-redesign/TRADEMARKS.md';

class NyxCredit extends StatelessWidget {
  const NyxCredit({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final accent = NyxScope.of(context).accent;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 18),
      child: Column(
        children: [
          Container(
            width: 46,
            height: 2,
            margin: const EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(1),
              gradient: LinearGradient(
                colors: [
                  accent.withValues(alpha: 0),
                  accent,
                  accent.withValues(alpha: 0),
                ],
              ),
            ),
          ),
          Text(
            l.nyxCreatedBy,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: NyxColors.text.withValues(alpha: 0.85),
              fontSize: 13,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.4,
              shadows: [
                Shadow(color: accent.withValues(alpha: 0.5), blurRadius: 10),
              ],
            ),
          ),
          const SizedBox(height: 3),
          Text(
            l.nyxVersionLine(appVersion),
            textAlign: TextAlign.center,
            style: const TextStyle(color: NyxColors.muted, fontSize: 11.5),
          ),
          // The code is GPL-3.0; the name, marks and artwork are not.
          TextButton(
            onPressed: () => openLink(context, nyxTrademarksUrl),
            child: Text(
              l.nyxTrademarks,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 11.5),
            ),
          ),
        ],
      ),
    );
  }
}
