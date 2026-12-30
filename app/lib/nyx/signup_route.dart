import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import 'nyx_saver.dart';
import 'nyx_theme.dart';
import 'nyx_widgets.dart';
import 'public_tunnel.dart';

/// NyxonFX: how a sign-up page (Mozilla's, Proton's) reaches its site from
/// Iran: through the core's sign-up proxy (core/mobile/signup_proxy.go),
/// carried by the running public config, the Firefox front hop, or the
/// pool's best config started for the page. This file is the app's side:
/// opening that route with progress, moving to the next config when the
/// page does not load, and the panel shown then.

/// What [openSignupRoute] is doing, for the page's progress text.
enum SignupStep {
  /// Starting the proxy over a config the pool already has.
  starting,

  /// The pool is empty: the public sources are fetched and tested.
  finding,

  /// The route is set; the page loads.
  loading,
}

String signupStepText(AppLocalizations l, SignupStep s) => switch (s) {
  SignupStep.starting => l.nyxPublicPathStarting,
  SignupStep.finding => l.nyxPublicPathFinding,
  SignupStep.loading => l.nyxSignupLoading,
};

/// How long a page may take before the fallback panel offers another
/// route: long enough for a slow public config, short enough not to leave
/// the user at a blank page.
const signupLoadTimeout = Duration(seconds: 35);

/// The sign-up proxy over a working public config: its address
/// ("127.0.0.1:port"), or null when no config answered. With an empty pool
/// the public sources are fetched and tested first (up to [findFor]).
/// [onStep] reports progress; [alive] stops the wait once the page closed.
Future<String?> openSignupRoute({
  required void Function(SignupStep step) onStep,
  required bool Function() alive,
  Duration findFor = const Duration(minutes: 2),
}) async {
  onStep(SignupStep.starting);
  var address = await NyxSaverApi.signupProxyOpen();
  if (address != null || !alive()) return address;
  onStep(SignupStep.finding);
  try {
    if (!(await PublicTunnel.status()).refreshing) {
      await PublicEngine.instance.refresh();
    }
    final until = DateTime.now().add(findFor);
    while (alive() && DateTime.now().isBefore(until)) {
      await Future<void>.delayed(const Duration(seconds: 3));
      final pool = await PublicTunnel.pool();
      final status = await PublicTunnel.status();
      if (pool.count > 0 || !status.refreshing) break;
    }
  } on Object {
    // No engine: the page opens the usual way.
  }
  if (!alive()) return null;
  onStep(SignupStep.starting);
  address = await NyxSaverApi.signupProxyOpen();
  return address;
}

/// An official address a page can be opened at instead.
@immutable
class SignupLink {
  const SignupLink(this.label, this.url);

  final String label;
  final String url;
}

/// Mozilla's own addresses for its account pages.
const firefoxSignupLinks = [
  SignupLink('accounts.firefox.com', 'https://accounts.firefox.com/'),
  SignupLink(
    'accounts.firefox.com/signup',
    'https://accounts.firefox.com/signup',
  ),
  SignupLink('mozilla.org › account', 'https://www.mozilla.org/account/'),
];

/// Proton's own addresses for signing up and its downloads page.
const protonSignupLinks = [
  SignupLink('account.proton.me/signup', 'https://account.proton.me/signup'),
  SignupLink(
    'account.protonvpn.com/signup',
    'https://account.protonvpn.com/signup',
  ),
  SignupLink('protonvpn.com/free-vpn', 'https://protonvpn.com/free-vpn'),
  SignupLink(
    'account.protonvpn.com/downloads',
    'https://account.protonvpn.com/downloads',
  ),
];

/// The page did not load: why, and the ways on. [onNext] moves the page to
/// another config (the pool's next fastest that answers), [onRetry] loads
/// it again, [onOpen] loads one of [links] in the same page (still through
/// the proxy) and [onSystemBrowser] hands the address to the phone's
/// browser. [busy] shows progress text instead of the buttons.
class SignupLoadFallback extends StatelessWidget {
  const SignupLoadFallback({
    super.key,
    required this.links,
    required this.onNext,
    required this.onRetry,
    required this.onOpen,
    required this.onSystemBrowser,
    this.onFragment,
    this.detail = '',
    this.busy,
    this.color,
  });

  final List<SignupLink> links;
  final VoidCallback onNext;
  final VoidCallback onRetry;
  final ValueChanged<SignupLink> onOpen;
  final VoidCallback onSystemBrowser;

  /// Mozilla's pages only: opens the page through the core's sign-in proxy
  /// (TLS fragmentation, no config) instead.
  final VoidCallback? onFragment;

  /// The page's own error, when it gave one.
  final String detail;

  /// Progress text while another route is being opened.
  final String? busy;

  /// The service's color (Mozilla's violet, Proton's purple).
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final accent = color ?? NyxScope.of(context).accent;
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 460),
          child: NyxGlass(
            skew: -0.03,
            tilt: false,
            color: accent,
            glow: 0.5,
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 14),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Icon(Icons.public_off_rounded, size: 38, color: accent),
                const SizedBox(height: 8),
                Text(
                  l.nyxSignupLoadFailedTitle,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: NyxColors.text,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  l.nyxSignupLoadFailedBody,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: NyxColors.muted),
                ),
                if (detail.isNotEmpty) ...[
                  const SizedBox(height: 6),
                  Text(
                    detail,
                    textAlign: TextAlign.center,
                    textDirection: TextDirection.ltr,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: NyxColors.muted,
                      fontSize: 11.5,
                    ),
                  ),
                ],
                const SizedBox(height: 14),
                if (busy != null)
                  Column(
                    children: [
                      const LinearProgressIndicator(),
                      const SizedBox(height: 8),
                      Text(
                        busy!,
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: NyxColors.text),
                      ),
                    ],
                  )
                else ...[
                  NyxButton(
                    filled: true,
                    color: accent,
                    icon: Icons.alt_route_rounded,
                    label: l.nyxSignupNextConfig,
                    onPressed: onNext,
                  ),
                  const SizedBox(height: 8),
                  NyxButton(
                    icon: Icons.refresh_rounded,
                    label: l.nyxSignupRetry,
                    onPressed: onRetry,
                  ),
                  if (onFragment != null) ...[
                    const SizedBox(height: 8),
                    NyxButton(
                      icon: Icons.call_split_rounded,
                      label: l.nyxSignupFragment,
                      onPressed: onFragment,
                    ),
                  ],
                  const SizedBox(height: 12),
                  Text(
                    l.nyxSignupAltLinks,
                    style: const TextStyle(
                      color: NyxColors.text,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  for (final link in links)
                    TextButton.icon(
                      style: TextButton.styleFrom(
                        alignment: AlignmentDirectional.centerStart,
                      ),
                      onPressed: () => onOpen(link),
                      icon: const Icon(Icons.link_rounded, size: 18),
                      label: Text(link.label, textDirection: TextDirection.ltr),
                    ),
                  const SizedBox(height: 4),
                  TextButton.icon(
                    onPressed: onSystemBrowser,
                    icon: const Icon(Icons.open_in_browser_rounded, size: 18),
                    label: Text(l.nyxSignupSystemBrowser),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
