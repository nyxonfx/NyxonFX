import 'dart:io';

import 'package:material_ui/material_ui.dart';

import '../app_settings.dart';
import '../core/core_controller.dart';
import '../core/models.dart';
import '../l10n/app_localizations.dart';
import '../ui/browser_signin.dart';
import '../ui/format.dart';
import '../ui/widgets.dart';
import 'compat_test_ui.dart';
import 'email_request.dart';
import 'email_request_ui.dart';
import 'nyx_layout_home.dart';
import 'nyx_warp_portal.dart';
import 'nyx_signup_guide.dart';
import 'nyx_stage.dart';
import 'nyx_theme.dart';
import 'nyx_widgets.dart';

/// The Firefox 50GB half of the home page: the core's own engine. The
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
  });

  final CoreController core;
  final AppSettings settings;
  final VoidCallback onOpenAccounts;
  final VoidCallback onOpenServers;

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
    final since = status.state.since;
    final exit = status.exit;
    final traffic = status.traffic;
    final test = core.lastTest;
    final ping = connected && test != null && test.ok && test.responseMs > 0
        ? l.nyxMs(test.responseMs)
        : '—';
    final designed = layoutHome(NyxScope.of(context).look);
    // In a designed layout (Dynamic Aurora on this home) the Firefox
    // orange and violet give way to the layout's own colors.
    final (violet, orange) = _modeColors(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 6),
        if (designed) ...[
          NyxLayoutHero(
            on: connected,
            busy: busy || (on && !connected),
            onTap: busy
                ? null
                : () => runShowingErrors(context, () => core.setOn(!on)),
            semanticLabel: on ? l.nyxDisconnect : l.nyxConnect,
            status: look.label,
            since: connected ? since : null,
            ip: exit != null && exit.ipv4.isNotEmpty ? exit.ipv4 : null,
            place: exit != null && exit.countryCode.isNotEmpty
                ? exit.countryCode
                : null,
            downRate: traffic?.downRate,
            upRate: traffic?.upRate,
            pingMs: connected && test != null && test.ok
                ? test.responseMs
                : null,
            footer: look.hint.isEmpty
                ? null
                : Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                      look.hint,
                      textAlign: TextAlign.center,
                      style: TextStyle(color: NyxColors.muted, fontSize: 12.5),
                    ),
                  ),
            locations: [
              NyxLocationCardData(
                title: status.selectionName.isEmpty
                    ? l.navServers
                    : status.selectionName,
                subtitle: exit != null && exit.city.isNotEmpty
                    ? exit.city
                    : l.nyxFirefox50,
                country: exit != null && exit.countryCode.length == 2
                    ? exit.countryCode
                    : null,
                icon: Icons.public_rounded,
                active: connected,
                onTap: onOpenServers,
              ),
            ],
            onLocations: onOpenServers,
          ),
          const SizedBox(height: 14),
        ],
        _QuotaCard(account: active, onTap: onOpenAccounts),
        const SizedBox(height: 12),
        if (active != null)
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 6, top: 14),
            child: Row(
              children: [
                Text(l.nyxSignedIn, style: TextStyle(color: NyxColors.text)),
                const SizedBox(width: 8),
                Container(
                  width: 9,
                  height: 9,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: NyxColors.good,
                    boxShadow: [
                      BoxShadow(color: NyxColors.good, blurRadius: 8),
                    ],
                  ),
                ),
              ],
            ),
          ),
        // Signing up or in is for before connecting: hidden while on.
        if (!on && Platform.isAndroid && browserSignInSupported) ...[
          const SizedBox(height: 10),
          // Mozilla's page through a public config started in the app:
          // no other VPN needed where it is filtered.
          NyxButton(
            filled: true,
            color: orange,
            icon: Icons.vpn_lock_rounded,
            label: l.nyxNoVpnSignup,
            onPressed: () => openFirefoxAccountBrowser(
              context,
              core,
              signUp: true,
              viaPublic: true,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Text(
              l.nyxNoVpnSignupHint,
              textAlign: TextAlign.center,
              style: TextStyle(color: NyxColors.muted, fontSize: 12.5),
            ),
          ),
        ],
        if (!on) ...[
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                flex: 3,
                child: NyxButton(
                  filled: true,
                  color: violet,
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
          const Center(
            child: SignupGuideButton(
              guide: SignupGuide.mozilla,
              compact: false,
            ),
          ),
          if (browserSignInSupported)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text(
                l.nyxOpensInAppBrowser,
                textAlign: TextAlign.center,
                style: TextStyle(color: NyxColors.muted, fontSize: 12.5),
              ),
            ),
          const SizedBox(height: 10),
          // Support makes the email when the page cannot be reached.
          EmailRequestCard(service: EmailRequestService.firefox, color: violet),
        ],
        const SizedBox(height: 12),
        _AccountsCard(
          core: core,
          accounts: accounts,
          threshold: threshold,
          onOpen: onOpenAccounts,
        ),
        if (!designed) ...[
          const SizedBox(height: 16),
          NyxStage(
            glow: connected ? null : color,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      connected
                          ? Icons.verified_user_rounded
                          : Icons.shield_outlined,
                      color: color,
                      size: 24,
                    ),
                    const SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        look.label,
                        style: TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.w700,
                          color: NyxColors.text,
                          shadows: [
                            Shadow(
                              color: color.withValues(alpha: 0.8),
                              blurRadius: 16,
                            ),
                          ],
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
                      style: TextStyle(color: NyxColors.muted),
                    ),
                  ),
                const SizedBox(height: 10),
                Center(
                  // Warp Portal: a violet vortex in Firefox's orange glow.
                  child: NyxWarpPortal(
                    on: connected,
                    busy: busy || (on && !connected),
                    size: 200,
                    accent: NyxModeColors.firefoxViolet,
                    glow: NyxModeColors.firefox,
                    semanticLabel: on ? l.nyxDisconnect : l.nyxConnect,
                    onTap: busy
                        ? null
                        : () =>
                              runShowingErrors(context, () => core.setOn(!on)),
                  ),
                ),
                if (connected && since != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    ltr(_clock(DateTime.now().difference(since))),
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.w600,
                      color: NyxColors.text,
                      fontFeatures: [FontFeature.tabularFigures()],
                    ),
                  ),
                ],
                const SizedBox(height: 6),
                NyxLocationLine(
                  text: status.selectionName.isEmpty
                      ? l.navServers
                      : status.selectionName,
                  color: connected ? NyxColors.good : NyxColors.muted,
                  onTap: onOpenServers,
                ),
                if (connected && exit != null && exit.ipv4.isNotEmpty)
                  Text(
                    l.nyxStageIp(ltr(exit.ipv4)),
                    textAlign: TextAlign.center,
                    style: TextStyle(color: NyxColors.muted, fontSize: 13),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 14),
        ],
        // As in the mockup: the compatibility matrix under the status. Its
        // routes are public configs (Connect moves to that config).
        if (Platform.isAndroid) ...[
          const CompatMatrixCard(),
          const SizedBox(height: 14),
        ],
        if (!designed)
          Row(
            children: [
              Expanded(
                child: NyxStatPill(
                  icon: Icons.south_rounded,
                  label: l.nyxStatDown,
                  value: connected && traffic != null
                      ? ltr(formatRate(traffic.downRate))
                      : '—',
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: NyxStatPill(
                  icon: Icons.north_rounded,
                  label: l.nyxStatUp,
                  value: connected && traffic != null
                      ? ltr(formatRate(traffic.upRate))
                      : '—',
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: NyxStatPill(
                  icon: Icons.network_ping_rounded,
                  label: l.nyxStatPing,
                  value: ping,
                ),
              ),
            ],
          ),
      ],
    );
  }
}

/// A connected time as h:mm:ss (two-digit hours past nine).
String _clock(Duration d) {
  if (d.isNegative) d = Duration.zero;
  String two(int n) => n.toString().padLeft(2, '0');
  return '${two(d.inHours)}:${two(d.inMinutes % 60)}:${two(d.inSeconds % 60)}';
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
    final (violet, orange) = _modeColors(context);
    return NyxGlass(
      skew: -0.12,
      color: violet,
      bevel: 1,
      onTap: onTap,
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 18),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.local_fire_department_rounded,
                color: orange,
                size: 22,
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  l.nyxFreePlan(formatBytes(limit).replaceAll('.0 ', ' ')),
                  style: TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.w700,
                    color: NyxColors.text,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          NyxRing(
            fraction: fraction,
            size: 220,
            colors: [violet, orange],
            child: account == null
                ? Padding(
                    padding: const EdgeInsets.all(28),
                    child: Text(
                      l.nyxNoFirefoxAccount,
                      textAlign: TextAlign.center,
                      style: TextStyle(color: NyxColors.muted),
                    ),
                  )
                : Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        ltr(formatBytes(used)),
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.w800,
                          color: NyxColors.text,
                        ),
                      ),
                      Text(
                        l.nyxUsedOf(formatBytes(limit)),
                        style: TextStyle(color: NyxColors.muted),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        l.nyxLeft(formatBytes(left < 0 ? 0 : left)),
                        style: TextStyle(color: NyxColors.text),
                      ),
                      if (days != null && days >= 0)
                        Text(
                          l.nyxRenewsInDays(days.ceil()),
                          style: TextStyle(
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
                  style: TextStyle(color: NyxColors.muted),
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
      skew: -0.04,
      tilt: false,
      padding: const EdgeInsets.fromLTRB(14, 8, 8, 10),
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
                        style: TextStyle(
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
                  style: TextStyle(color: NyxColors.muted, fontSize: 13),
                ),
              ),
              Switch(value: auto, onChanged: (v) => _setAuto(context, v)),
            ],
          ),
          if (accounts.isNotEmpty)
            Divider(height: 10, color: accent.withValues(alpha: 0.16)),
          for (final a in accounts.take(4))
            _AccountRow(account: a, onTap: onOpen),
          if (accounts.length > 4)
            TextButton(onPressed: onOpen, child: Text(l.nyxSeeAll)),
        ],
      ),
    );
  }
}

/// One account in the accounts card: an initial in a glowing disc, the
/// masked address, and how much of its quota is used as a thin bar.
class _AccountRow extends StatelessWidget {
  const _AccountRow({required this.account, required this.onTap});

  final Account account;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final accent = NyxScope.of(context).accent;
    final a = account;
    final label = a.email.isEmpty ? a.name : a.email;
    final initial = label.isEmpty ? '?' : label.characters.first.toUpperCase();
    final metered = a.usage != null && !a.usage!.unlimited;
    final fraction = metered ? (a.usedPercent / 100).clamp(0.0, 1.0) : 0.0;
    final barColor = a.needsSignIn
        ? NyxColors.warn
        : fraction > 0.9
        ? NyxColors.bad
        : accent;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(0, 7, 8, 7),
        child: Row(
          children: [
            Container(
              width: 34,
              height: 34,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: a.active
                      ? [accent, accent.withValues(alpha: 0.45)]
                      : [
                          Colors.white.withValues(alpha: 0.14),
                          Colors.white.withValues(alpha: 0.04),
                        ],
                ),
                border: Border.all(
                  color: a.active
                      ? accent
                      : Colors.white.withValues(alpha: 0.18),
                ),
                boxShadow: a.active
                    ? [
                        BoxShadow(
                          color: accent.withValues(alpha: 0.5),
                          blurRadius: 12,
                        ),
                      ]
                    : null,
              ),
              child: Text(
                initial,
                style: TextStyle(
                  fontWeight: FontWeight.w800,
                  color: a.active ? onAccent(accent) : NyxColors.text,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    ltr(maskEmail(label)),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: NyxColors.text,
                      fontWeight: a.active ? FontWeight.w700 : FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 5),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(3),
                    child: LinearProgressIndicator(
                      value: fraction,
                      minHeight: 4,
                      color: barColor,
                      backgroundColor: Colors.white.withValues(alpha: 0.08),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Text(
              metered ? ltr('${a.usedPercent.round()}%') : '—',
              style: TextStyle(
                color: a.needsSignIn ? NyxColors.warn : NyxColors.muted,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The Firefox home's two colors, violet and orange; a designed layout's
/// accent and partner in their place (Dynamic Aurora's own colors).
(Color, Color) _modeColors(BuildContext context) {
  final spec = NyxScope.of(context).look.spec;
  return spec.layout.isClassic
      ? (NyxColors.firefoxViolet, NyxColors.firefox)
      : (spec.accent, spec.partner);
}
