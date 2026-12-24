import 'package:material_ui/material_ui.dart';

import '../app_settings.dart';
import '../core/core_controller.dart';
import '../core/models.dart';
import '../l10n/app_localizations.dart';
import '../ui/browser_signin.dart';
import '../ui/format.dart';
import '../ui/widgets.dart';
import 'nyx_theme.dart';
import 'nyx_widgets.dart';

/// The Firefox 50GB half of the home page: Arman VPN's own engine. The
/// power button, the active account's quota as a ring, the accounts with
/// auto-switch, and the buttons that open Mozilla's page in the in-app
/// browser to create an account or sign in (the user fills Mozilla's form
/// themselves; the core takes the signed-in session as before).
class FirefoxHome extends StatelessWidget {
  const FirefoxHome({
    super.key,
    required this.core,
    required this.settings,
    required this.onOpenAccounts,
    required this.onOpenServers,
    required this.onOpenClassic,
  });

  final CoreController core;
  final AppSettings settings;
  final VoidCallback onOpenAccounts;
  final VoidCallback onOpenServers;

  /// The upstream home page, with everything it shows (WARP, the exit, the
  /// connection test).
  final VoidCallback onOpenClassic;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final status = core.status;
    if (status == null) return const SizedBox.shrink();
    final look = PhaseLook.of(l, status);
    final on = status.proxyOn;
    final busy =
        core.switchingProxy ||
        status.connectPending ||
        (on && status.state.phase == Phase.starting);
    final accounts = core.accounts?.accounts ?? const <Account>[];
    final active =
        status.activeAccount ?? accounts.where((a) => a.active).firstOrNull;
    final threshold =
        core.accounts?.thresholdPercent ?? status.thresholdPercent;
    final connected = on && status.state.phase == Phase.running;
    final color = connected ? NyxColors.good : look.color;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              connected ? Icons.verified_user_rounded : Icons.shield_outlined,
              color: color,
              size: 26,
            ),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                look.label,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: color,
                  shadows: [Shadow(color: color, blurRadius: 14)],
                ),
              ),
            ),
          ],
        ),
        if (look.hint.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(
              look.hint,
              textAlign: TextAlign.center,
              style: const TextStyle(color: NyxColors.muted),
            ),
          ),
        const SizedBox(height: 6),
        Center(
          child: NyxPowerButton(
            on: on,
            busy: busy,
            size: 128,
            semanticLabel: on ? l.nyxDisconnect : l.nyxConnect,
            onTap: busy
                ? null
                : () => runShowingErrors(context, () => core.setOn(!on)),
          ),
        ),
        const SizedBox(height: 4),
        Center(
          child: TextButton.icon(
            onPressed: onOpenServers,
            icon: const Icon(Icons.public_rounded, size: 18),
            label: Text(
              status.selectionName.isEmpty
                  ? l.navServers
                  : status.selectionName,
            ),
          ),
        ),
        const SizedBox(height: 8),
        _QuotaCard(account: active, onTap: onOpenAccounts),
        const SizedBox(height: 14),
        Row(
          children: [
            Expanded(
              flex: 3,
              child: NyxButton(
                filled: true,
                color: NyxColors.firefoxViolet,
                icon: Icons.person_add_alt_1_rounded,
                label: l.nyxCreateFirefoxAccount,
                onPressed: () =>
                    openFirefoxAccountBrowser(context, core, signUp: true),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              flex: 2,
              child: NyxButton(
                icon: Icons.login_rounded,
                label: l.nyxSignIn,
                onPressed: () => openFirefoxAccountBrowser(context, core),
              ),
            ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Text(
            browserSignInSupported ? l.nyxOpensInAppBrowser : '',
            textAlign: TextAlign.center,
            style: const TextStyle(color: NyxColors.muted, fontSize: 12.5),
          ),
        ),
        const SizedBox(height: 12),
        _AccountsCard(
          core: core,
          accounts: accounts,
          threshold: threshold,
          onOpen: onOpenAccounts,
        ),
        const SizedBox(height: 10),
        Center(
          child: TextButton.icon(
            onPressed: onOpenClassic,
            icon: const Icon(Icons.dashboard_customize_outlined, size: 18),
            label: Text(l.nyxClassicDashboard),
          ),
        ),
      ],
    );
  }
}

/// The active account's 50 GB as a ring: used, of the limit, what is left,
/// and when it renews.
class _QuotaCard extends StatelessWidget {
  const _QuotaCard({required this.account, required this.onTap});

  final Account? account;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final usage = account?.usage;
    final limit = usage == null || usage.unlimited || usage.limitBytes <= 0
        ? 50 << 30
        : usage.limitBytes;
    final used = usage?.usedBytes ?? 0;
    final left = usage == null ? limit : usage.remainingBytes;
    final reset = usage?.resetAt;
    final days = reset == null
        ? null
        : reset.difference(DateTime.now()).inHours / 24;
    final fraction = usage == null || usage.unlimited ? 0.0 : used / limit;
    return NyxGlass(
      skew: -0.1,
      color: NyxColors.firefoxViolet,
      onTap: onTap,
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 18),
      child: Column(
        children: [
          Text(
            l.nyxFreePlan(formatBytes(limit).replaceAll('.0 ', ' ')),
            style: const TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.w700,
              color: NyxColors.text,
            ),
          ),
          const SizedBox(height: 10),
          NyxRing(
            fraction: fraction,
            size: 190,
            colors: const [NyxColors.firefoxViolet, NyxColors.firefox],
            child: account == null
                ? Padding(
                    padding: const EdgeInsets.all(28),
                    child: Text(
                      l.nyxNoFirefoxAccount,
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: NyxColors.muted),
                    ),
                  )
                : Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        ltr(formatBytes(used)),
                        style: const TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.w800,
                          color: NyxColors.text,
                        ),
                      ),
                      Text(
                        l.nyxUsedOf(formatBytes(limit)),
                        style: const TextStyle(color: NyxColors.muted),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        l.nyxLeft(formatBytes(left < 0 ? 0 : left)),
                        style: const TextStyle(color: NyxColors.text),
                      ),
                      if (days != null && days >= 0)
                        Text(
                          l.nyxRenewsInDays(days.ceil()),
                          style: const TextStyle(
                            color: NyxColors.muted,
                            fontSize: 12.5,
                          ),
                        ),
                    ],
                  ),
          ),
          if (account != null) ...[
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  ltr(maskEmail(account!.email)),
                  style: const TextStyle(color: NyxColors.muted),
                ),
                const SizedBox(width: 8),
                Container(
                  width: 9,
                  height: 9,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: account!.needsSignIn
                        ? NyxColors.warn
                        : NyxColors.good,
                    boxShadow: [
                      BoxShadow(
                        color: account!.needsSignIn
                            ? NyxColors.warn
                            : NyxColors.good,
                        blurRadius: 8,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

/// The accounts, how many, and auto-switch: on, the next account takes
/// over before one is full (the core's switch threshold, 95 % by default);
/// off, at 100 %.
class _AccountsCard extends StatelessWidget {
  const _AccountsCard({
    required this.core,
    required this.accounts,
    required this.threshold,
    required this.onOpen,
  });

  final CoreController core;
  final List<Account> accounts;
  final double threshold;
  final VoidCallback onOpen;

  static const _autoPercent = 95;

  Future<void> _setAuto(BuildContext context, bool on) => runShowingErrors(
    context,
    () => core.editSettings((config) {
      final a = switch (config['accounts']) {
        final Map<String, Object?> m => m,
        _ => config['accounts'] = <String, Object?>{},
      };
      a['switch_threshold_percent'] = on ? _autoPercent : 100;
    }),
  );

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final accent = NyxScope.of(context).accent;
    final auto = threshold > 0 && threshold < 100;
    return NyxGlass(
      skew: -0.05,
      tilt: false,
      padding: const EdgeInsets.fromLTRB(14, 8, 8, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              InkWell(
                onTap: onOpen,
                borderRadius: BorderRadius.circular(10),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: Row(
                    children: [
                      Text(
                        l.navAccounts,
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                          color: NyxColors.text,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: Colors.white.withValues(alpha: 0.1),
                        ),
                        child: Text(
                          '${accounts.length}',
                          style: TextStyle(color: accent),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const Spacer(),
              Flexible(
                flex: 3,
                child: Text(
                  l.nyxAutoSwitch,
                  textAlign: TextAlign.end,
                  style: const TextStyle(color: NyxColors.muted, fontSize: 13),
                ),
              ),
              Switch(value: auto, onChanged: (v) => _setAuto(context, v)),
            ],
          ),
          for (final a in accounts.take(4))
            ListTile(
              dense: true,
              contentPadding: const EdgeInsetsDirectional.only(end: 8),
              onTap: onOpen,
              leading: Icon(
                a.active
                    ? Icons.radio_button_checked_rounded
                    : Icons.radio_button_off_rounded,
                color: a.active ? accent : NyxColors.muted,
                size: 20,
              ),
              title: Text(
                ltr(maskEmail(a.email.isEmpty ? a.name : a.email)),
                style: const TextStyle(color: NyxColors.text),
              ),
              trailing: Text(
                a.usage == null || a.usage!.unlimited
                    ? '—'
                    : ltr('${a.usedPercent.round()}%'),
                style: TextStyle(
                  color: a.needsSignIn ? NyxColors.warn : NyxColors.muted,
                ),
              ),
            ),
          if (accounts.length > 4)
            TextButton(onPressed: onOpen, child: Text(l.nyxSeeAll)),
        ],
      ),
    );
  }
}
