import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import '../ui/format.dart';
import 'compat_test.dart';
import 'nyx_platform.dart';
import 'nyx_theme.dart';
import 'nyx_widgets.dart';
import 'public_configs_ui.dart';
import 'public_tunnel.dart';

/// The compatibility test's UI: the glass "Platform compatibility matrix"
/// card on the homes (with its CONFIG TEST button), and the glass panel it
/// opens (header with the VPN state, last test, Test again, Quick / Full
/// and the disclaimer; services by group and the best route per service;
/// details, quality history, the shareable report, the service list and
/// the test's settings). The logic is compat_test.dart.

// --------------------------------------------------------------- words

String compatStatusText(AppLocalizations l, CompatStatus s) => switch (s) {
  CompatStatus.ok => l.nyxCompatOk,
  CompatStatus.slow => l.nyxCompatSlow,
  CompatStatus.failed => l.nyxCompatFailed,
  CompatStatus.testing => l.nyxCompatTesting,
  CompatStatus.untested => l.nyxCompatUntested,
  CompatStatus.unknown => l.nyxCompatUnknown,
};

/// The glyph beside the word: never color alone.
String compatGlyph(CompatStatus s) => switch (s) {
  CompatStatus.ok => '✓',
  CompatStatus.slow => '⚠',
  CompatStatus.failed => '×',
  CompatStatus.testing => '◌',
  CompatStatus.untested => '—',
  CompatStatus.unknown => '?',
};

Color compatColor(CompatStatus s) => switch (s) {
  CompatStatus.ok => NyxColors.good,
  CompatStatus.slow => NyxColors.warn,
  CompatStatus.failed => NyxColors.bad,
  _ => NyxColors.muted,
};

String compatReasonText(AppLocalizations l, String r) => switch (r) {
  'timeout' => l.nyxCompatReasonTimeout,
  'dns' => l.nyxCompatReasonDns,
  'tls' => l.nyxCompatReasonTls,
  'refused' => l.nyxCompatReasonRefused,
  'server_error' => l.nyxCompatReasonServer,
  'region' => l.nyxCompatReasonRegion,
  'rate_limited' => l.nyxCompatReasonRate,
  'not_checkable' => l.nyxCompatReasonNotCheckable,
  'route_failed' => l.nyxCompatReasonRoute,
  'slow' => l.nyxCompatReasonSlow,
  'partial' => l.nyxCompatReasonPartial,
  'no_engine' => l.nyxCompatReasonNoEngine,
  'no_routes' => l.nyxCompatReasonNoRoutes,
  '' => '',
  _ => l.nyxCompatReasonDest,
};

String compatEncryptionText(AppLocalizations l, String e) {
  if (e.startsWith('shadowsocks:')) {
    return l.nyxCompatEncShadowsocks(e.substring('shadowsocks:'.length));
  }
  return switch (e) {
    'reality' => l.nyxCompatEncReality,
    'tls' => l.nyxCompatEncTls,
    'quic' => l.nyxCompatEncQuic,
    'wireguard' => l.nyxCompatEncWireGuard,
    'vmess' => l.nyxCompatEncVmess,
    _ => l.nyxCompatEncNone,
  };
}

String compatGroupText(AppLocalizations l, CompatGroup g) => switch (g) {
  CompatGroup.video => l.nyxCompatGroupVideo,
  CompatGroup.searchAi => l.nyxCompatGroupSearchAi,
  CompatGroup.messengers => l.nyxCompatGroupMessengers,
  CompatGroup.social => l.nyxCompatGroupSocial,
  CompatGroup.work => l.nyxCompatGroupWork,
  CompatGroup.stores => l.nyxCompatGroupStores,
  CompatGroup.news => l.nyxCompatGroupNews,
  CompatGroup.custom => l.nyxCompatGroupCustom,
};

String compatAgo(AppLocalizations l, DateTime? t, {DateTime? now}) {
  if (t == null) return l.nyxCompatNever;
  final d = (now ?? DateTime.now()).difference(t);
  if (d.inMinutes < 1) return l.nyxCompatJustNow;
  if (d.inHours < 1) return l.nyxCompatMinutesAgo(d.inMinutes);
  return l.nyxCompatHoursAgo(d.inHours);
}

IconData compatIcon(String id) => switch (id) {
  'youtube' => Icons.smart_display_rounded,
  'tiktok' => Icons.music_note_rounded,
  'google' => Icons.travel_explore_rounded,
  'chatgpt' => Icons.chat_bubble_outline_rounded,
  'gemini' => Icons.auto_awesome_rounded,
  'claude' => Icons.psychology_alt_outlined,
  'telegram' => Icons.send_rounded,
  'whatsapp' => Icons.chat_rounded,
  'signal' => Icons.forum_outlined,
  'instagram' => Icons.camera_alt_outlined,
  'x' => Icons.alternate_email_rounded,
  'facebook' => Icons.facebook_rounded,
  'github' => Icons.code_rounded,
  'gdrive' => Icons.cloud_outlined,
  'zoom' => Icons.videocam_outlined,
  'playstore' => Icons.shop_rounded,
  'steam' => Icons.sports_esports_rounded,
  'bbc' => Icons.newspaper_rounded,
  'wikipedia' => Icons.menu_book_rounded,
  _ => Icons.language_rounded,
};

bool _animate(BuildContext context) =>
    CompatTester.instance.animations &&
    !(MediaQuery.maybeDisableAnimationsOf(context) ?? false);

/// A state as a glyph and a word (the word can be left out in tight rows,
/// where it stays in the semantics).
class CompatStatusLabel extends StatelessWidget {
  const CompatStatusLabel(this.status, {super.key, this.short = false});

  final CompatStatus status;
  final bool short;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final color = compatColor(status);
    final text = compatStatusText(l, status);
    return Semantics(
      label: text,
      excludeSemantics: true,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            compatGlyph(status),
            style: TextStyle(color: color, fontWeight: FontWeight.w900),
          ),
          if (!short) ...[
            const SizedBox(width: 4),
            Text(
              text,
              style: TextStyle(
                color: color == NyxColors.muted ? NyxColors.text : color,
                fontSize: 12.5,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------- card

/// The home card: PLATFORM COMPATIBILITY MATRIX with CONFIG TEST; the
/// routes on the left, the apps on the right (as in the mockup, whatever
/// the language's direction).
class CompatMatrixCard extends StatelessWidget {
  const CompatMatrixCard({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final accent = NyxScope.of(context).accent;
    final t = CompatTester.instance;
    return ListenableBuilder(
      listenable: t,
      builder: (context, _) {
        final routes = rankRoutes(t.routes).take(5).toList();
        final apps = t
            .servicesFor(CompatMode.quick)
            .where((s) => s.important)
            .take(5)
            .toList();
        return NyxGlass(
          skew: -0.03,
          tilt: false,
          color: accent,
          glow: 0.45,
          padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      l.nyxCompatMatrix,
                      maxLines: 2,
                      style: const TextStyle(
                        color: NyxColors.text,
                        fontWeight: FontWeight.w800,
                        fontSize: 13.5,
                        letterSpacing: 0.4,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  _ConfigTestButton(
                    accent: accent,
                    busy: t.running,
                    onTap: () => showCompatPanel(context, start: !t.running),
                  ),
                ],
              ),
              Divider(color: accent.withValues(alpha: 0.2), height: 16),
              if (t.running)
                Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Text(
                    compatStepText(l, t),
                    style: const TextStyle(
                      color: NyxColors.muted,
                      fontSize: 12,
                    ),
                  ),
                ),
              Row(
                // Routes on the left, apps on the right, in every language.
                textDirection: TextDirection.ltr,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 9,
                    child: _MatrixColumn(
                      title: l.nyxCompatOptimizedRoute,
                      rows: [
                        for (final r in routes)
                          _MatrixRow(
                            fit: true,
                            title: r.label,
                            trailing: r.delayMs > 0
                                ? '• ${ltr('${r.delayMs} ms')}'
                                : '• —',
                            status: r.ok
                                ? (r.stable
                                      ? CompatStatus.ok
                                      : CompatStatus.slow)
                                : CompatStatus.failed,
                          ),
                        if (routes.isEmpty)
                          _MatrixRow(
                            title: l.nyxCompatNotRunYet,
                            status: CompatStatus.untested,
                            muted: true,
                          ),
                      ],
                    ),
                  ),
                  Container(
                    width: 1,
                    height: 112,
                    margin: const EdgeInsets.symmetric(horizontal: 8),
                    color: accent.withValues(alpha: 0.18),
                  ),
                  Expanded(
                    flex: 11,
                    child: _MatrixColumn(
                      title: l.nyxCompatSuitableFor,
                      rows: [
                        for (final s in apps)
                          _MatrixRow(
                            icon: compatIcon(s.id),
                            title: s.name,
                            trailing: s.package,
                            status: t.statusOf(s.id),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

String compatStepText(AppLocalizations l, CompatTester t) => switch (t.step) {
  CompatStep.checking => l.nyxCompatStepChecking,
  CompatStep.route => l.nyxCompatStepRoute(t.stepIndex, t.stepTotal),
  CompatStep.alternate => l.nyxCompatStepAlternate,
  _ => '',
};

class _ConfigTestButton extends StatelessWidget {
  const _ConfigTestButton({
    required this.accent,
    required this.busy,
    required this.onTap,
  });

  final Color accent;
  final bool busy;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Material(
      color: Colors.transparent,
      child: InkWell(
        key: const ValueKey('compat-config-test'),
        borderRadius: BorderRadius.circular(10),
        onTap: onTap,
        child: Ink(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            gradient: LinearGradient(
              colors: [
                accent.withValues(alpha: 0.35),
                accent.withValues(alpha: 0.15),
              ],
            ),
            border: Border.all(color: accent.withValues(alpha: 0.8)),
            boxShadow: [
              BoxShadow(color: accent.withValues(alpha: 0.3), blurRadius: 10),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              busy
                  ? SizedBox(
                      width: 14,
                      height: 14,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: accent,
                      ),
                    )
                  : Icon(Icons.monitor_heart_outlined, size: 16, color: accent),
              const SizedBox(width: 6),
              Text(
                l.nyxCompatButton,
                style: const TextStyle(
                  color: NyxColors.text,
                  fontWeight: FontWeight.w800,
                  fontSize: 12.5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MatrixColumn extends StatelessWidget {
  const _MatrixColumn({required this.title, required this.rows});

  final String title;
  final List<Widget> rows;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        title,
        style: const TextStyle(
          color: NyxColors.muted,
          fontSize: 11,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.5,
        ),
      ),
      const SizedBox(height: 4),
      ...rows,
    ],
  );
}

class _MatrixRow extends StatelessWidget {
  const _MatrixRow({
    required this.title,
    required this.status,
    this.trailing = '',
    this.icon,
    this.muted = false,
    this.fit = false,
  });

  /// The title shrinks to fit instead of being cut (route names).
  final bool fit;
  final String title;
  final String trailing;
  final CompatStatus status;
  final IconData? icon;
  final bool muted;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 2.5),
    child: Row(
      children: [
        if (icon != null) ...[
          Icon(icon, size: 14, color: NyxColors.text),
          const SizedBox(width: 5),
        ],
        Flexible(
          flex: 5,
          child: fit
              ? FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: AlignmentDirectional.centerStart,
                  child: Text(
                    title,
                    maxLines: 1,
                    style: const TextStyle(
                      color: NyxColors.text,
                      fontSize: 12.5,
                    ),
                  ),
                )
              : Text(
                  title,
                  maxLines: muted ? 3 : 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: muted ? NyxColors.muted : NyxColors.text,
                    fontSize: 12.5,
                  ),
                ),
        ),
        if (trailing.isNotEmpty) ...[
          const SizedBox(width: 4),
          Flexible(
            flex: 4,
            child: Text(
              trailing,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.end,
              textDirection: TextDirection.ltr,
              style: const TextStyle(color: NyxColors.muted, fontSize: 10.5),
            ),
          ),
        ],
        const SizedBox(width: 4),
        CompatStatusLabel(status, short: true),
      ],
    ),
  );
}

// --------------------------------------------------------------- panel

/// The glass panel; with [start], a test begins as it opens.
Future<void> showCompatPanel(BuildContext context, {bool start = false}) {
  if (start) CompatTester.instance.run();
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (sheet) => DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.92,
      minChildSize: 0.5,
      maxChildSize: 0.97,
      builder: (context, scroll) => CompatPanel(scroll: scroll),
    ),
  );
}

class CompatPanel extends StatefulWidget {
  const CompatPanel({super.key, this.scroll});

  final ScrollController? scroll;

  @override
  State<CompatPanel> createState() => _CompatPanelState();
}

class _CompatPanelState extends State<CompatPanel> {
  int _range = 1; // 0: 6 h, 1: 24 h, 2: 7 days

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final accent = NyxScope.of(context).accent;
    final t = CompatTester.instance;
    return ListenableBuilder(
      listenable: Listenable.merge([t, PublicEngine.instance]),
      builder: (context, _) {
        final st = PublicEngine.instance.status;
        final services = t.servicesFor(t.lastMode ?? t.mode);
        final groups = <CompatGroup, List<CompatServiceDef>>{};
        for (final s in services) {
          groups.putIfAbsent(s.group, () => []).add(s);
        }
        final wide = MediaQuery.sizeOf(context).width >= 680;
        final servicesCol = _ServicesSection(groups: groups);
        final routesCol = _BestRoutesSection(services: services);
        return ClipRRect(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(26)),
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color.alphaBlend(
                    accent.withValues(alpha: 0.10),
                    NyxColors.deep.withValues(alpha: 0.97),
                  ),
                  NyxColors.space.withValues(alpha: 0.98),
                ],
              ),
              border: Border(
                top: BorderSide(color: accent.withValues(alpha: 0.6)),
              ),
            ),
            child: ListView(
              controller: widget.scroll,
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 28),
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: NyxColors.muted.withValues(alpha: 0.6),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                _Header(accent: accent, connected: st.connected, name: st.name),
                const SizedBox(height: 10),
                if (t.running) ...[
                  LinearProgressIndicator(
                    value: t.stepTotal == 0
                        ? null
                        : (t.stepIndex / (t.stepTotal + 1)).clamp(0.0, 1.0),
                    color: accent,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    compatStepText(l, t),
                    style: const TextStyle(color: NyxColors.text),
                  ),
                  const SizedBox(height: 8),
                ],
                if (t.stale && !t.running)
                  _Banner(
                    icon: Icons.history_toggle_off_rounded,
                    color: NyxColors.warn,
                    text: l.nyxCompatStale,
                  ),
                if (t.switchedTo != null)
                  _Banner(
                    icon: Icons.alt_route_rounded,
                    color: NyxColors.good,
                    text: l.nyxCompatSwitched(
                      l.nyxCompatRouteN(t.switchedTo!.index),
                    ),
                  ),
                if (t.suggestion != null)
                  _Banner(
                    icon: Icons.alt_route_rounded,
                    color: accent,
                    text: l.nyxCompatBetterRoute(
                      '${l.nyxCompatRouteN(t.suggestion!.index)} (${t.suggestion!.label})',
                    ),
                    action: l.nyxCompatSwitch,
                    onAction: () => _connect(context, t.suggestion!),
                  ),
                if (wide)
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Services at the start side (the right in Persian),
                      // the routes at the end side.
                      Expanded(child: servicesCol),
                      const SizedBox(width: 14),
                      Expanded(child: routesCol),
                    ],
                  )
                else ...[
                  servicesCol,
                  const SizedBox(height: 14),
                  routesCol,
                ],
                const SizedBox(height: 14),
                _HistoryCard(
                  range: _range,
                  onRange: (r) => setState(() => _range = r),
                ),
                const SizedBox(height: 14),
                _Actions(accent: accent),
              ],
            ),
          ),
        );
      },
    );
  }
}

Future<void> _connect(BuildContext context, CompatRoute r) async {
  final engine = PublicEngine.instance;
  await runPublicConnect(context, () => engine.connectUri(r.uri));
  CompatTester.instance
    ..suggestion = null
    ..notifyListeners();
}

class _Header extends StatelessWidget {
  const _Header({
    required this.accent,
    required this.connected,
    required this.name,
  });

  final Color accent;
  final bool connected;
  final String name;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final t = CompatTester.instance;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Icon(Icons.monitor_heart_outlined, color: accent),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                l.nyxCompatTitle,
                style: const TextStyle(
                  color: NyxColors.text,
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            FilledButton.icon(
              key: const ValueKey('compat-retest'),
              style: FilledButton.styleFrom(
                backgroundColor: accent,
                foregroundColor: onAccent(accent),
              ),
              onPressed: t.running ? null : () => t.run(),
              icon: const Icon(Icons.refresh_rounded, size: 18),
              label: Text(l.nyxCompatRetest),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 6,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            _Chip(
              icon: connected
                  ? Icons.vpn_lock_rounded
                  : Icons.vpn_key_off_outlined,
              color: connected ? NyxColors.good : NyxColors.muted,
              text: connected
                  ? l.nyxCompatVpnOn(name.isEmpty ? '—' : name)
                  : l.nyxCompatVpnOff,
            ),
            _Chip(
              icon: Icons.schedule_rounded,
              color: NyxColors.muted,
              text: l.nyxCompatLastTest(compatAgo(l, t.lastRun)),
            ),
          ],
        ),
        const SizedBox(height: 10),
        SegmentedButton<CompatMode>(
          segments: [
            ButtonSegment(
              value: CompatMode.quick,
              label: Text(l.nyxCompatQuick),
              icon: const Icon(Icons.bolt_rounded),
            ),
            ButtonSegment(
              value: CompatMode.full,
              label: Text(l.nyxCompatFull),
              icon: const Icon(Icons.fact_check_outlined),
            ),
          ],
          selected: {t.mode},
          onSelectionChanged: t.running
              ? null
              : (v) {
                  t.mode = v.first;
                  t.savePrefs();
                },
        ),
        const SizedBox(height: 8),
        Text(
          l.nyxCompatDisclaimer,
          style: const TextStyle(color: NyxColors.muted, fontSize: 12.5),
        ),
      ],
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({required this.icon, required this.color, required this.text});

  final IconData icon;
  final Color color;
  final String text;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(20),
      color: Colors.white.withValues(alpha: 0.06),
      border: Border.all(color: color.withValues(alpha: 0.5)),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 15, color: color),
        const SizedBox(width: 6),
        Flexible(
          child: Text(
            text,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(color: NyxColors.text, fontSize: 12.5),
          ),
        ),
      ],
    ),
  );
}

class _Banner extends StatelessWidget {
  const _Banner({
    required this.icon,
    required this.color,
    required this.text,
    this.action,
    this.onAction,
  });

  final IconData icon;
  final Color color;
  final String text;
  final String? action;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: Container(
      padding: const EdgeInsets.fromLTRB(12, 8, 8, 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: color.withValues(alpha: 0.12),
        border: Border.all(color: color.withValues(alpha: 0.55)),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(width: 8),
          Expanded(
            child: Text(text, style: const TextStyle(color: NyxColors.text)),
          ),
          if (action != null)
            TextButton(onPressed: onAction, child: Text(action!)),
        ],
      ),
    ),
  );
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Text(
      text,
      style: const TextStyle(
        color: NyxColors.text,
        fontSize: 16.5,
        fontWeight: FontWeight.w800,
      ),
    ),
  );
}

/// Services by group: a small name, a simple icon, the state and the
/// latency; a tap says why a service is not available.
class _ServicesSection extends StatelessWidget {
  const _ServicesSection({required this.groups});

  final Map<CompatGroup, List<CompatServiceDef>> groups;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final t = CompatTester.instance;
    return NyxGlass(
      skew: 0,
      tilt: false,
      glow: 0.25,
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _SectionTitle(l.nyxCompatImportant),
          for (final g in CompatGroup.values)
            if (groups[g] case final list?) ...[
              Padding(
                padding: const EdgeInsets.only(top: 6, bottom: 2),
                child: Text(
                  compatGroupText(l, g),
                  style: const TextStyle(
                    color: NyxColors.muted,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              for (final s in list)
                _ServiceRow(
                  service: s,
                  status: t.statusOf(s.id),
                  delayMs: t.delayOf(s.id),
                  reason: t.reasonOf(s.id),
                ),
            ],
        ],
      ),
    );
  }
}

class _ServiceRow extends StatelessWidget {
  const _ServiceRow({
    required this.service,
    required this.status,
    required this.delayMs,
    required this.reason,
  });

  final CompatServiceDef service;
  final CompatStatus status;
  final int delayMs;
  final String reason;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final why = status == CompatStatus.ok ? '' : compatReasonText(l, reason);
    final row = Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Icon(compatIcon(service.id), size: 18, color: NyxColors.text),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  service.name,
                  style: const TextStyle(color: NyxColors.text, fontSize: 13),
                ),
              ),
              CompatStatusLabel(status),
              if (delayMs > 0 &&
                  (status == CompatStatus.ok ||
                      status == CompatStatus.slow)) ...[
                const SizedBox(width: 6),
                Text(
                  '· ${l.nyxCompatMs(delayMs)}',
                  style: const TextStyle(color: NyxColors.muted, fontSize: 12),
                ),
              ],
            ],
          ),
          if (why.isNotEmpty && status != CompatStatus.testing)
            Padding(
              padding: const EdgeInsetsDirectional.only(start: 26, top: 1),
              child: Text(
                why,
                style: const TextStyle(color: NyxColors.muted, fontSize: 11.5),
              ),
            ),
        ],
      ),
    );
    if (!_animate(context)) return row;
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 180),
      child: KeyedSubtree(key: ValueKey('${service.id}-$status'), child: row),
    );
  }
}

/// Per service: the suggested route with why, its quality, latency and
/// test time, Connect and See details.
class _BestRoutesSection extends StatelessWidget {
  const _BestRoutesSection({required this.services});

  final List<CompatServiceDef> services;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final t = CompatTester.instance;
    return NyxGlass(
      skew: 0,
      tilt: false,
      glow: 0.25,
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _SectionTitle(l.nyxCompatBestRoutes),
          for (final s in services)
            if (t.statusOf(s.id) != CompatStatus.untested &&
                t.statusOf(s.id) != CompatStatus.testing)
              _BestRouteTile(service: s),
        ],
      ),
    );
  }
}

class _BestRouteTile extends StatelessWidget {
  const _BestRouteTile({required this.service});

  final CompatServiceDef service;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final t = CompatTester.instance;
    final suitable = t.suitableRoutesFor(service.id);
    final best = suitable.firstOrNull;
    TextStyle k = const TextStyle(color: NyxColors.muted, fontSize: 12);
    TextStyle v = const TextStyle(color: NyxColors.text, fontSize: 12.5);
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.fromLTRB(10, 8, 10, 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: Colors.white.withValues(alpha: 0.04),
        border: Border.all(color: Colors.white.withValues(alpha: 0.10)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Icon(compatIcon(service.id), size: 18, color: NyxColors.text),
              const SizedBox(width: 6),
              Text('${l.nyxCompatService}: ', style: k),
              Expanded(
                child: Text(
                  service.name,
                  style: v.copyWith(fontWeight: FontWeight.w700),
                ),
              ),
              CompatStatusLabel(t.statusOf(service.id), short: true),
            ],
          ),
          if (best == null)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Text(
                [
                  l.nyxCompatNoRoute,
                  compatReasonText(l, t.reasonOf(service.id)),
                ].where((e) => e.isNotEmpty).join(' '),
                style: k,
              ),
            )
          else ...[
            const SizedBox(height: 4),
            _kv(
              k,
              v,
              l.nyxCompatSuggested,
              '${l.nyxCompatRouteN(best.index)} · ${best.label}',
            ),
            _kv(
              k,
              v,
              l.nyxCompatQuality,
              best.stable ? l.nyxCompatStable : l.nyxCompatUnstable,
            ),
            _kv(
              k,
              v,
              l.nyxCompatLatency,
              _ms(l, best.services[service.id]!.delayMs),
            ),
            _kv(k, v, l.nyxCompatTestedAt, compatAgo(l, best.testedAt)),
            Text(
              l.nyxCompatWhy(
                l.nyxCompatWhyText(
                  compatStatusText(l, best.services[service.id]!.status),
                  best.lossPct,
                  _ms(l, best.delayMs),
                ),
              ),
              style: k,
            ),
            Wrap(
              spacing: 4,
              children: [
                TextButton.icon(
                  onPressed: () => _connect(context, best),
                  icon: const Icon(Icons.power_settings_new_rounded, size: 18),
                  label: Text(l.nyxCompatConnect),
                ),
                TextButton(
                  onPressed: () => showCompatDetails(context, best, service.id),
                  child: Text(l.nyxCompatDetails),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  static Widget _kv(TextStyle k, TextStyle v, String key, String value) =>
      Padding(
        padding: const EdgeInsets.only(bottom: 2),
        child: Row(
          children: [
            Text('$key: ', style: k),
            Expanded(child: Text(value, style: v)),
          ],
        ),
      );
}

String _ms(AppLocalizations l, int ms) => ms > 0 ? l.nyxCompatMs(ms) : '—';

// ------------------------------------------------------------- details

/// A route's details: name and short id, latency, loss, test time,
/// encryption, what each destination of [serviceId] did, and the raw
/// config behind a Show button.
Future<void> showCompatDetails(
  BuildContext context,
  CompatRoute r,
  String? serviceId,
) => showModalBottomSheet<void>(
  context: context,
  isScrollControlled: true,
  backgroundColor: NyxColors.deep,
  builder: (sheet) => _Details(route: r, serviceId: serviceId),
);

class _Details extends StatefulWidget {
  const _Details({required this.route, this.serviceId});

  final CompatRoute route;
  final String? serviceId;

  @override
  State<_Details> createState() => _DetailsState();
}

class _DetailsState extends State<_Details> {
  bool _raw = false;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final r = widget.route;
    final o = widget.serviceId == null ? null : r.services[widget.serviceId];
    const k = TextStyle(color: NyxColors.muted);
    const v = TextStyle(color: NyxColors.text, fontWeight: FontWeight.w600);
    Widget row(String a, String b) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: 130, child: Text(a, style: k)),
          Expanded(child: Text(b, style: v)),
        ],
      ),
    );
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(18, 18, 18, 18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              '${l.nyxCompatRouteN(r.index)} · ${r.label}',
              style: const TextStyle(
                color: NyxColors.text,
                fontSize: 18,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 10),
            row(
              l.nyxCompatConfigId,
              '${r.name.isEmpty ? r.label : r.name} · #${r.shortId}',
            ),
            row(l.nyxCompatLatency, _ms(l, r.delayMs)),
            row(l.nyxCompatLoss, ltr('${r.lossPct}% (${r.samples})')),
            row(
              l.nyxCompatTestedAt,
              '${compatAgo(l, r.testedAt)} · ${ltr(_clock(r.testedAt))}',
            ),
            row(l.nyxCompatEncryption, compatEncryptionText(l, r.encryption)),
            if (o != null) ...[
              const SizedBox(height: 10),
              Text(l.nyxCompatDestinations, style: v),
              for (final d in o.dests)
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Row(
                    children: [
                      CompatStatusLabel(d.status, short: true),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          [
                            d.host,
                            if (d.delayMs > 0) '${d.delayMs} ms',
                            if (d.code > 0) 'HTTP ${d.code}',
                          ].join(' · '),
                          textDirection: TextDirection.ltr,
                          style: const TextStyle(
                            color: NyxColors.text,
                            fontSize: 12.5,
                          ),
                        ),
                      ),
                      if (d.localDns.isNotEmpty)
                        Text(
                          l.nyxCompatLocalDns(switch (d.localDns) {
                            'ok' => l.nyxCompatDnsOk,
                            'poisoned' => l.nyxCompatDnsPoisoned,
                            _ => l.nyxCompatDnsFail,
                          }),
                          style: const TextStyle(
                            color: NyxColors.muted,
                            fontSize: 11.5,
                          ),
                        ),
                    ],
                  ),
                ),
              if (o.reason.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(compatReasonText(l, o.reason), style: k),
                ),
            ],
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(child: Text(l.nyxCompatRawConfig, style: k)),
                TextButton(
                  onPressed: () => setState(() => _raw = !_raw),
                  child: Text(l.nyxCompatShowRaw),
                ),
                TextButton(
                  onPressed: () =>
                      Clipboard.setData(ClipboardData(text: r.uri)),
                  child: Text(l.nyxCompatCopyRaw),
                ),
              ],
            ),
            if (_raw)
              SelectableText(
                r.uri,
                textDirection: TextDirection.ltr,
                style: const TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 11,
                  color: NyxColors.text,
                ),
              ),
            const SizedBox(height: 10),
            NyxButton(
              filled: true,
              icon: Icons.power_settings_new_rounded,
              label: l.nyxCompatConnect,
              onPressed: () {
                Navigator.of(context).pop();
                _connect(context, r);
              },
            ),
          ],
        ),
      ),
    );
  }
}

String _clock(DateTime t) {
  String two(int n) => n.toString().padLeft(2, '0');
  return '${two(t.hour)}:${two(t.minute)}';
}

// ------------------------------------------------------------- history

class _HistoryCard extends StatelessWidget {
  const _HistoryCard({required this.range, required this.onRange});

  final int range;
  final ValueChanged<int> onRange;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final accent = NyxScope.of(context).accent;
    final span = switch (range) {
      0 => const Duration(hours: 6),
      1 => const Duration(hours: 24),
      _ => const Duration(days: 7),
    };
    final from = DateTime.now().subtract(span);
    final points = CompatTester.instance.history
        .where((p) => p.at.isAfter(from))
        .toList();
    return NyxGlass(
      skew: 0,
      tilt: false,
      glow: 0.25,
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(child: _SectionTitle(l.nyxCompatHistory)),
              for (final (i, label) in [
                l.nyxCompat6h,
                l.nyxCompat24h,
                l.nyxCompat7d,
              ].indexed)
                Padding(
                  padding: const EdgeInsetsDirectional.only(start: 4),
                  child: ChoiceChip(
                    label: Text(label),
                    selected: range == i,
                    onSelected: (_) => onRange(i),
                    visualDensity: VisualDensity.compact,
                  ),
                ),
            ],
          ),
          SizedBox(
            height: 90,
            child: points.length < 2
                ? Center(
                    child: Text(
                      l.nyxCompatHistoryEmpty,
                      style: const TextStyle(color: NyxColors.muted),
                    ),
                  )
                : Semantics(
                    label: l.nyxCompatHistory,
                    child: CustomPaint(
                      painter: CompatHistoryPainter(
                        points: points,
                        from: from,
                        to: DateTime.now(),
                        line: accent,
                      ),
                      size: Size.infinite,
                    ),
                  ),
          ),
          const SizedBox(height: 4),
          Text(
            l.nyxCompatHistoryLegend,
            style: const TextStyle(color: NyxColors.muted, fontSize: 11.5),
          ),
        ],
      ),
    );
  }
}

/// Latency as a line and the share of services that answered as bars,
/// over [from]..[to].
class CompatHistoryPainter extends CustomPainter {
  CompatHistoryPainter({
    required this.points,
    required this.from,
    required this.to,
    required this.line,
  });

  final List<CompatPoint> points;
  final DateTime from;
  final DateTime to;
  final Color line;

  @override
  void paint(Canvas canvas, Size size) {
    final span = to.difference(from).inSeconds.clamp(1, 1 << 31);
    double x(DateTime t) =>
        size.width * (t.difference(from).inSeconds / span).clamp(0.0, 1.0);
    final bar = Paint()..color = NyxColors.good.withValues(alpha: 0.28);
    for (final p in points) {
      final h = size.height * p.successPct / 100;
      canvas.drawRect(Rect.fromLTWH(x(p.at) - 2, size.height - h, 4, h), bar);
    }
    final ms = points.where((p) => p.avgMs > 0).toList();
    if (ms.length < 2) return;
    final maxMs = ms.map((p) => p.avgMs).reduce(math.max).toDouble();
    final path = Path();
    for (final (i, p) in ms.indexed) {
      final y = size.height - size.height * 0.9 * (p.avgMs / maxMs);
      i == 0 ? path.moveTo(x(p.at), y) : path.lineTo(x(p.at), y);
    }
    canvas.drawPath(
      path,
      Paint()
        ..color = line
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );
  }

  @override
  bool shouldRepaint(CompatHistoryPainter old) =>
      old.points != points || old.line != line || old.from != from;
}

// ------------------------------------------------------------- actions

class _Actions extends StatelessWidget {
  const _Actions({required this.accent});

  final Color accent;

  Future<void> _share(BuildContext context) async {
    final l = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final report = CompatTester.instance.safeReport(
      statusText: (s) => '${compatGlyph(s)} ${compatStatusText(l, s)}',
      reasonText: (r) => compatReasonText(l, r),
    );
    if (!await NyxPlatform.shareText(report)) {
      await Clipboard.setData(ClipboardData(text: report));
      messenger.showSnackBar(SnackBar(content: Text(l.nyxCompatReportCopied)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final t = CompatTester.instance;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: NyxButton(
                icon: Icons.ios_share_rounded,
                label: l.nyxCompatShare,
                onPressed: t.routes.isEmpty ? null : () => _share(context),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: NyxButton(
                icon: Icons.tune_rounded,
                label: l.nyxCompatEditServices,
                onPressed: () => showCompatServicesEditor(context),
              ),
            ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.only(top: 4, bottom: 8),
          child: Text(
            l.nyxCompatShareHint,
            style: const TextStyle(color: NyxColors.muted, fontSize: 11.5),
          ),
        ),
        Text(
          l.nyxCompatSettings,
          style: const TextStyle(
            color: NyxColors.text,
            fontWeight: FontWeight.w700,
          ),
        ),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(l.nyxCompatLowData),
          subtitle: Text(l.nyxCompatLowDataHint),
          value: t.lowData,
          onChanged: (v) {
            t.lowData = v;
            t.savePrefs();
          },
        ),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(l.nyxCompatAutoTest),
          subtitle: Text(l.nyxCompatAutoTestHint),
          value: t.autoTest,
          onChanged: (v) {
            t.autoTest = v;
            t.savePrefs();
          },
        ),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(l.nyxCompatAutoSwitch),
          subtitle: Text(l.nyxCompatAutoSwitchHint),
          value: t.autoSwitch,
          onChanged: (v) {
            t.autoSwitch = v;
            t.savePrefs();
          },
        ),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(l.nyxCompatAnimations),
          value: t.animations,
          onChanged: (v) {
            t.animations = v;
            t.savePrefs();
          },
        ),
      ],
    );
  }
}

// -------------------------------------------------------------- editor

/// The service list: each built-in service on or off, the user's own
/// added (a name and an https address) or removed.
Future<void> showCompatServicesEditor(BuildContext context) =>
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: NyxColors.deep,
      builder: (sheet) => const _Editor(),
    );

class _Editor extends StatefulWidget {
  const _Editor();

  @override
  State<_Editor> createState() => _EditorState();
}

class _EditorState extends State<_Editor> {
  final _name = TextEditingController();
  final _url = TextEditingController();
  bool _invalid = false;

  @override
  void dispose() {
    _name.dispose();
    _url.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final t = CompatTester.instance;
    return ListenableBuilder(
      listenable: t,
      builder: (context, _) => SafeArea(
        child: Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.viewInsetsOf(context).bottom,
          ),
          child: DraggableScrollableSheet(
            expand: false,
            initialChildSize: 0.8,
            maxChildSize: 0.95,
            builder: (context, scroll) => ListView(
              controller: scroll,
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
              children: [
                Text(
                  l.nyxCompatEditServices,
                  style: const TextStyle(
                    color: NyxColors.text,
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                for (final g in CompatGroup.values) ...[
                  if (t.allServices.any((s) => s.group == g))
                    Padding(
                      padding: const EdgeInsets.only(top: 10),
                      child: Text(
                        compatGroupText(l, g),
                        style: const TextStyle(color: NyxColors.muted),
                      ),
                    ),
                  for (final s in t.allServices.where((s) => s.group == g))
                    CheckboxListTile(
                      contentPadding: EdgeInsets.zero,
                      secondary: Icon(compatIcon(s.id)),
                      title: Text(s.name),
                      subtitle: s.package.isEmpty
                          ? Text(
                              Uri.parse(s.urls.first).host,
                              textDirection: TextDirection.ltr,
                            )
                          : Text(s.package, textDirection: TextDirection.ltr),
                      value: !t.disabled.contains(s.id),
                      onChanged: (v) => t.setEnabled(s.id, v ?? false),
                    ),
                ],
                for (final s in t.custom)
                  Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: TextButton.icon(
                      onPressed: () => t.removeCustom(s.id),
                      icon: const Icon(Icons.delete_outline_rounded),
                      label: Text(s.name),
                    ),
                  ),
                const SizedBox(height: 12),
                Text(
                  l.nyxCompatAddService,
                  style: const TextStyle(
                    color: NyxColors.text,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 6),
                TextField(
                  controller: _name,
                  decoration: InputDecoration(
                    labelText: l.nyxCompatServiceName,
                  ),
                ),
                TextField(
                  controller: _url,
                  textDirection: TextDirection.ltr,
                  keyboardType: TextInputType.url,
                  decoration: InputDecoration(
                    labelText: l.nyxCompatServiceUrl,
                    errorText: _invalid ? l.nyxCompatServiceInvalid : null,
                  ),
                ),
                const SizedBox(height: 8),
                FilledButton.icon(
                  onPressed: () {
                    final ok = t.addCustom(_name.text, _url.text);
                    setState(() => _invalid = !ok);
                    if (ok) {
                      _name.clear();
                      _url.clear();
                    }
                  },
                  icon: const Icon(Icons.add_rounded),
                  label: Text(l.nyxCompatAddService),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
