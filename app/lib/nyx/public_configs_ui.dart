import 'dart:async';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import '../ui/country_names.dart';
import '../ui/format.dart';
import '../ui/widgets.dart' show CountryFlag, countryName;
import 'config_badges.dart';
import 'compat_test_ui.dart';
import 'config_share.dart';
import 'nx_luxe_test_dialog.dart';
import 'nyx_accordion.dart';
import 'nyx_layout_home.dart';
import 'nyx_liquid_orb.dart';
import 'nyx_platform.dart';
import 'nyx_saver.dart';
import 'nyx_stage.dart';
import 'nyx_theme.dart';
import 'nyx_tools.dart';
import 'nyx_widgets.dart';
import 'public_configs.dart';
import 'public_tunnel.dart';
import 'service_test.dart';

/// A ping's color: green when quick, amber when slow, red when it failed.
Color pingColor(int? ms) => ms == null
    ? NyxColors.muted
    : ms < 0
    ? NyxColors.bad
    : ms < 300
    ? NyxColors.good
    : ms < 800
    ? NyxColors.warn
    : NyxColors.bad;

IconData protocolIcon(ConfigProtocol p) => switch (p) {
  ConfigProtocol.vless => Icons.bolt_rounded,
  ConfigProtocol.vmess => Icons.hub_rounded,
  ConfigProtocol.trojan => Icons.security_rounded,
  ConfigProtocol.shadowsocks => Icons.blur_on_rounded,
  ConfigProtocol.hysteria2 => Icons.rocket_launch_rounded,
  ConfigProtocol.tuic => Icons.speed_rounded,
};

/// One config in a list: a tilted glass row, its protocol, name, server,
/// and ping; chosen, it glows.
/// The country a config's name or host points to, when there is a flag
/// for it: a flag emoji in the name, a country's English name, a
/// two-letter word (NL-FREE#12, "DE 1"), or the host's first label
/// (de.example.com) or country domain. Null when nothing says.
String? configCountry(String name, String host) {
  bool known(String c) => countryNames.containsKey(c);
  final runes = name.runes.toList();
  for (var i = 0; i + 1 < runes.length; i++) {
    final a = runes[i], b = runes[i + 1];
    if (a >= 0x1F1E6 && a <= 0x1F1FF && b >= 0x1F1E6 && b <= 0x1F1FF) {
      final code = String.fromCharCodes([a - 0x1F1E6 + 65, b - 0x1F1E6 + 65]);
      if (known(code)) return code;
    }
  }
  final lower = name.toLowerCase();
  for (final MapEntry(:key, :value) in countryNames.entries) {
    if (value.length > 3 && lower.contains(value.toLowerCase())) return key;
  }
  for (final w in name.split(RegExp(r'[^A-Za-z]+'))) {
    if (w.length == 2 && w == w.toUpperCase() && known(w)) return w;
  }
  final labels = host.toLowerCase().split('.');
  if (labels.length > 2) {
    final first = labels.first.toUpperCase();
    if (first.length == 2 && known(first)) return first;
  }
  if (labels.length > 1) {
    final tld = labels.last.toUpperCase();
    if (tld.length == 2 &&
        known(tld) &&
        !const {'IO', 'CO', 'ME', 'TV', 'CC', 'WS', 'AI'}.contains(tld)) {
      return tld;
    }
  }
  return null;
}

class ConfigTile extends StatelessWidget {
  const ConfigTile({
    super.key,
    required this.config,
    required this.selected,
    required this.pinging,
    required this.onTap,
    this.onPing,
    this.onDelete,
    this.vip = false,
  });

  final PublicConfig config;

  /// The best config now (lowest ping): purple, with a VIP badge, and
  /// locked until the project is starred (config_badges.dart).
  final bool vip;
  final bool selected;
  final bool pinging;
  final VoidCallback onTap;
  final VoidCallback? onPing;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) => vip
      ? ListenableBuilder(
          listenable: VipUnlock.instance,
          builder: (context, _) => _tile(context),
        )
      : _tile(context);

  Widget _tile(BuildContext context) {
    final l = AppLocalizations.of(context);
    final gemini = ConfigBadges.gemini(config);
    final locked = vip && !VipUnlock.instance.unlocked;
    final accent = vip
        ? ConfigBadges.vipGlow
        : gemini
        ? ConfigBadges.gold
        : NyxScope.of(context).accent;
    final c = config;
    final country = configCountry(c.name, c.host);
    final detail = [
      c.protocol.label,
      if (c.detail.isNotEmpty) c.detail,
    ].join(' · ');
    final measured = !c.protocol.udp || PublicConfigStore.realTest != null;
    final ping = !measured
        ? 'UDP'
        : c.pingMs == null
        ? '—'
        : c.pingMs! < 0
        ? l.nyxPingFailed
        : l.nyxMs(c.pingMs!);
    final card = NyxGlass(
      skew: -0.2,
      tilt: false,
      color: vip || gemini ? accent : null,
      glow: selected || vip || gemini ? 1 : 0.35,
      onTap: locked ? () => showVipUnlockSheet(context) : onTap,
      padding: const EdgeInsets.fromLTRB(14, 10, 8, 10),
      child: Row(
        children: [
          if (country != null && !locked)
            SizedBox(
              width: 40,
              height: 40,
              child: Center(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(5),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.5),
                        offset: const Offset(0, 3),
                        blurRadius: 5,
                      ),
                    ],
                  ),
                  child: CountryFlag(code: country, width: 36),
                ),
              ),
            )
          else
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: accent.withValues(alpha: selected ? 0.3 : 0.12),
              ),
              child: Icon(
                locked ? Icons.lock_rounded : protocolIcon(c.protocol),
                color: accent,
              ),
            ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        displayConfigName(l, c),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: NyxColors.text,
                          fontWeight: selected
                              ? FontWeight.w700
                              : FontWeight.w600,
                        ),
                      ),
                    ),
                    if (gemini) ...[
                      const SizedBox(width: 6),
                      const GeminiChip(),
                    ],
                  ],
                ),
                Text(
                  detail,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(color: NyxColors.muted, fontSize: 12.5),
                ),
              ],
            ),
          ),
          if (!locked) ...[
            ServiceTestChip(uri: c.uri, name: displayConfigName(l, c)),
            IconButton(
              key: const ValueKey('nx-luxe-open'),
              tooltip: l.nxLuxeTitle,
              visualDensity: VisualDensity.compact,
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints.tightFor(width: 30, height: 30),
              iconSize: 17,
              color: NxLuxe.gold,
              icon: const Icon(Icons.vpn_key_outlined),
              onPressed: () => showNxLuxeTestDialog(
                context,
                uri: c.uri,
                subtitle: nxLuxeSubtitle(
                  protocol: c.protocol.label,
                  country: country != null ? countryName(l, country) : null,
                  pingMs: measured ? c.pingMs : null,
                ),
              ),
            ),
          ],
          InkWell(
            onTap: onPing,
            borderRadius: BorderRadius.circular(10),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
              child: pinging
                  ? const SizedBox.square(
                      dimension: 16,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.signal_cellular_alt_rounded,
                          size: 16,
                          color: pingColor(measured ? c.pingMs : null),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          ltr(ping),
                          style: TextStyle(
                            color: pingColor(measured ? c.pingMs : null),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
            ),
          ),
          if (!locked)
            SizedBox(
              width: 34,
              child: ConfigMenu(
                uri: c.uri,
                name: displayConfigName(l, c),
                onDelete: onDelete,
              ),
            ),
        ],
      ),
    );
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: vip
          ? Stack(
              clipBehavior: Clip.none,
              children: [
                // The deep purple glass under the card.
                Positioned.fill(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(22),
                      gradient: LinearGradient(
                        colors: [
                          ConfigBadges.vipDeep.withValues(alpha: 0.55),
                          ConfigBadges.vip.withValues(alpha: 0.35),
                        ],
                      ),
                    ),
                  ),
                ),
                card,
                const PositionedDirectional(
                  top: -6,
                  end: 14,
                  child: VipBadge(),
                ),
              ],
            )
          : card,
    );
  }
}

/// Asks for a subscription link or config links (typed or pasted) and
/// imports them.
Future<void> showAddConfigDialog(
  BuildContext context,
  PublicConfigStore store,
) async {
  final l = AppLocalizations.of(context);
  final text = TextEditingController();
  final messenger = ScaffoldMessenger.of(context);
  final input = await showDialog<String>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(l.nyxAddConfigTitle),
      content: SizedBox(
        width: 480,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l.nyxAddConfigHint, style: TextStyle(color: NyxColors.muted)),
            const SizedBox(height: 12),
            TextField(
              controller: text,
              minLines: 3,
              maxLines: 8,
              textDirection: TextDirection.ltr,
              decoration: const InputDecoration(
                hintText: 'https://… · vless:// · vmess:// · trojan:// · ss:// · hy2:// · tuic://',
              ),
            ),
            const SizedBox(height: 8),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: TextButton.icon(
                onPressed: () async {
                  final data = await Clipboard.getData(Clipboard.kTextPlain);
                  if (data?.text case final String t) text.text = t;
                },
                icon: const Icon(Icons.content_paste_rounded),
                label: Text(l.nyxPaste),
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(MaterialLocalizations.of(context).cancelButtonLabel),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(text.text),
          child: Text(l.nyxImport),
        ),
      ],
    ),
  );
  text.dispose();
  if (input == null || input.trim().isEmpty) return;
  try {
    final added = await store.import(input);
    messenger.showSnackBar(
      SnackBar(
        content: Text(
          added == 0 ? l.nyxNothingImported : l.nyxConfigsAdded(added),
        ),
      ),
    );
  } on Exception catch (e) {
    messenger.showSnackBar(
      SnackBar(content: Text(l.nyxSubscriptionFailed('$e'))),
    );
  }
}

/// The engine is not in this build: says so, plainly.
Future<void> showEngineMissing(BuildContext context) {
  final l = AppLocalizations.of(context);
  return showDialog<void>(
    context: context,
    builder: (context) => AlertDialog(
      icon: const Icon(Icons.construction_rounded),
      title: Text(l.nyxEngineMissingTitle),
      content: Text(l.nyxEngineMissingText),
      actions: [
        FilledButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l.close),
        ),
      ],
    ),
  );
}

/// The Public Configs half of the home page: the power button for the
/// chosen config (or the pool's fastest), the fastest few configs, the
/// subscription buttons, and the engine's tested public servers by country.
class PublicHome extends StatelessWidget {
  const PublicHome({
    super.key,
    required this.store,
    required this.onOpenConfigs,
  });

  final PublicConfigStore store;
  final VoidCallback onOpenConfigs;

  Future<void> _tap(BuildContext context) async {
    final engine = PublicEngine.instance;
    if (engine.status.connected || engine.status.starting) {
      await engine.disconnect();
      return;
    }
    final chosen = store.selected;
    if (chosen == null) {
      if (engine.available) {
        await runPublicConnect(context, engine.connectAuto);
      } else {
        await showAddConfigDialog(context, store);
      }
      return;
    }
    await runPublicConnect(context, () => engine.connect(chosen));
  }

  Future<void> _choose(BuildContext context, PublicConfig c) async {
    await store.select(c);
    final engine = PublicEngine.instance;
    // Connected: the chosen config takes over at once (the VPN stays up).
    if (engine.status.connected && context.mounted) {
      await runPublicConnect(context, () => engine.connect(c));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final engine = PublicEngine.instance;
    return ListenableBuilder(
      listenable: Listenable.merge([store, engine]),
      builder: (context, _) {
        final configs = [...store.configs]
          ..sort((a, b) {
            int key(PublicConfig c) =>
                c.pingMs == null || c.pingMs! < 0 ? 1 << 30 : c.pingMs!;
            return key(a).compareTo(key(b));
          });
        final chosen = store.selected;
        final vipId = ConfigBadges.vipId(store.configs);
        final shown = [
          ?chosen,
          ...configs
              .where((c) => c.id != chosen?.id)
              .take(chosen == null ? 4 : 3),
        ];
        final st = engine.status;
        final connected = st.connected;
        final busy = engine.busy || st.starting;
        // A config that connected and answers: a saved good config, tried
        // first by Smart Activate next time.
        if (connected && st.delayMs > 0) {
          // After this frame: the prefs notify their listeners.
          Future(() => NyxPrefs.instance.rememberGood(st.uri));
        }
        final running = store.configs.where((c) => c.uri == st.uri).firstOrNull;
        final line = connected
            ? [
                if (st.country.isNotEmpty) countryFlag(st.country),
                running != null
                    ? displayConfigName(l, running)
                    : stripConfigBrand(st.name),
                if (st.delayMs > 0) l.nyxMs(st.delayMs),
              ].join('  ·  ')
            : chosen == null
            ? null
            : displayConfigName(l, chosen);
        final designed = layoutHome(NyxScope.of(context).look);
        final statusText = connected
            ? l.nyxPublicConnected
            : busy
            ? l.nyxConnecting
            : chosen == null
            ? l.nyxNoConfigYet
            : l.nyxNotConnected;
        final failure = !connected && !busy && st.error.isNotEmpty
            ? Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text(
                  st.error == 'vpn_denied'
                      ? l.nyxPublicVpnDenied
                      : l.nyxPublicStartFailed(st.error),
                  textAlign: TextAlign.center,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: NyxColors.bad, fontSize: 12.5),
                ),
              )
            : null;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 6),
            if (designed)
              NyxLayoutHero(
                on: connected,
                busy: busy,
                onTap: () => _tap(context),
                semanticLabel: connected ? l.nyxDisconnect : l.nyxConnect,
                status: statusText,
                since: engine.connectedSince,
                place: st.country.isNotEmpty ? st.country : null,
                downRate: engine.downRate,
                upRate: engine.upRate,
                pingMs: connected ? st.delayMs : chosen?.pingMs,
                footer: failure,
                onLocations: onOpenConfigs,
                locations: [
                  for (final c in [
                    ?chosen,
                    ...configs.where((c) => c.id != chosen?.id).take(7),
                  ])
                    _locationCard(context, l, c, st, connected),
                ],
              )
            else
              NyxStage(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _StatusLine(
                      connected: connected,
                      text: connected
                          ? l.nyxPublicConnected
                          : busy
                          ? l.nyxConnecting
                          : chosen == null
                          ? l.nyxNoConfigYet
                          : l.nyxNotConnected,
                      ping: connected && st.delayMs > 0
                          ? l.nyxMs(st.delayMs)
                          : !connected && (chosen?.pingMs ?? -1) > 0
                          ? l.nyxMs(chosen!.pingMs!)
                          : null,
                      pingMs: connected ? st.delayMs : chosen?.pingMs,
                    ),
                    const SizedBox(height: 10),
                    Center(
                      // Liquid Metal Orb (nyx_liquid_orb.dart).
                      child: NyxLiquidOrb(
                        on: connected,
                        busy: busy,
                        size: 136,
                        semanticLabel: connected
                            ? l.nyxDisconnect
                            : l.nyxConnect,
                        onTap: () => _tap(context),
                      ),
                    ),
                    if (line != null && line.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      NyxLocationLine(
                        text: ltr(line),
                        color: connected ? null : NyxColors.muted,
                      ),
                    ],
                    if (!connected && !busy && st.error.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: 6),
                        child: Text(
                          st.error == 'vpn_denied'
                              ? l.nyxPublicVpnDenied
                              : l.nyxPublicStartFailed(st.error),
                          textAlign: TextAlign.center,
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: NyxColors.bad,
                            fontSize: 12.5,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            // Data Saver's usage: domestic vs international (Android).
            if (engine.available) const DataSaverCard(),
            // Which services open through which config (compat_test.dart).
            if (engine.available) ...[
              const SizedBox(height: 12),
              const CompatMatrixCard(),
            ],
            const SizedBox(height: 16),
            // Connected: only the status, the server and the list; the
            // choices that do not apply while connected are hidden.
            if (engine.available && !connected && !busy) ...[
              NyxButton(
                icon: Icons.auto_awesome_rounded,
                label: l.nyxPublicAuto,
                filled: connected && st.auto,
                onPressed: busy
                    ? null
                    : () => runPublicConnect(context, engine.connectAuto),
              ),
              const SizedBox(height: 10),
            ],
            if (shown.isEmpty && !connected && engine.pool.count == 0)
              NyxGlass(
                skew: -0.08,
                tilt: false,
                padding: const EdgeInsets.all(18),
                child: Column(
                  children: [
                    Text(
                      l.nyxConfigsEmpty,
                      textAlign: TextAlign.center,
                      style: TextStyle(color: NyxColors.muted),
                    ),
                    const SizedBox(height: 12),
                    NyxButton(
                      filled: true,
                      icon: Icons.add_link_rounded,
                      label: l.nyxAddConfig,
                      onPressed: () => showAddConfigDialog(context, store),
                    ),
                  ],
                ),
              ),
            for (final c in designed ? const <PublicConfig>[] : shown)
              ConfigTile(
                config: c,
                vip: c.id == vipId,
                selected: c.id == store.selectedId,
                pinging: store.pinging.contains(c.id),
                onTap: () => _choose(context, c),
                onPing: () => store.ping(c),
              ),
            if (store.configs.length > shown.length ||
                designed && store.configs.isNotEmpty)
              Center(
                child: TextButton(
                  onPressed: onOpenConfigs,
                  child: Text(l.nyxAllConfigs(store.configs.length)),
                ),
              ),
            if (!connected && !busy) ...[
              const SizedBox(height: 6),
              Row(
                children: [
                  Expanded(
                    child: NyxButton(
                      icon: Icons.sync_rounded,
                      label: l.nyxUpdateSubscription,
                      onPressed:
                          store.subscriptions.isEmpty ||
                              store.updating.isNotEmpty
                          ? null
                          : () => _updateAll(context),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: NyxButton(
                      icon: Icons.network_ping_rounded,
                      label: l.nyxTestAllPings,
                      onPressed:
                          store.configs.isEmpty || store.pinging.isNotEmpty
                          ? null
                          : store.pingAll,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              NyxButton(
                icon: Icons.add_link_rounded,
                label: l.nyxAddConfig,
                onPressed: () => showAddConfigDialog(context, store),
              ),
            ],
            if (engine.available) ...[
              const SizedBox(height: 16),
              const PublicPoolSection(),
            ],
          ],
        );
      },
    );
  }

  /// A config as a card of the hero's location row (designed layouts).
  NyxLocationCardData _locationCard(
    BuildContext context,
    AppLocalizations l,
    PublicConfig c,
    PublicStatus st,
    bool connected,
  ) {
    final country = configCountry(c.name, c.host);
    final proto = (c.params['security'] ?? '') == 'reality'
        ? 'Reality'
        : c.protocol.label;
    final ms = connected && c.uri == st.uri && st.delayMs > 0
        ? st.delayMs
        : c.pingMs;
    return NyxLocationCardData(
      title: country != null ? countryName(l, country) : proto,
      subtitle: [
        if (country != null) proto,
        if (ms != null && ms > 0) l.nyxMs(ms),
      ].join(' · '),
      country: country,
      icon: Icons.dns_rounded,
      active: connected ? c.uri == st.uri : c.id == store.selectedId,
      onTap: () => _choose(context, c),
      pingMs: ms != null && ms > 0 ? ms : null,
    );
  }

  Future<void> _updateAll(BuildContext context) async {
    final l = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    try {
      final added = await store.updateAll();
      messenger.showSnackBar(
        SnackBar(content: Text(l.nyxSubscriptionUpdated(added))),
      );
    } on Exception catch (e) {
      messenger.showSnackBar(
        SnackBar(content: Text(l.nyxSubscriptionFailed('$e'))),
      );
    }
  }
}

/// Runs a connect: asks for the VPN permission when Android wants it
/// (once), says what went wrong, and shows the engine-missing dialog where
/// there is no engine.
Future<void> runPublicConnect(
  BuildContext context,
  Future<bool> Function() connect,
) async {
  final l = AppLocalizations.of(context);
  final messenger = ScaffoldMessenger.of(context);
  Future<bool> attempt() async {
    try {
      return await connect();
    } on PlatformException catch (e) {
      if (e.code != 'vpn_denied') rethrow;
      if (!await NyxPlatform.requestVpn()) {
        messenger.showSnackBar(SnackBar(content: Text(l.nyxPublicVpnDenied)));
        return true; // handled
      }
      return connect();
    }
  }

  try {
    if (!await attempt() && context.mounted) {
      await showEngineMissing(context);
    }
  } on PlatformException catch (e) {
    messenger.showSnackBar(
      SnackBar(content: Text(l.nyxPublicStartFailed(e.message ?? e.code))),
    );
  }
}

/// How many of the pool's configs the home lists.
const _shownPool = 40;

/// The engine's pool: the tested public servers, fastest first with their
/// countries' flags, and a warning about who runs them.
class PublicPoolSection extends StatelessWidget {
  const PublicPoolSection({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final engine = PublicEngine.instance;
    final accent = NyxScope.of(context).accent;
    final st = engine.status;
    final pool = engine.pool;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        NyxGlass(
          skew: -0.04,
          tilt: false,
          color: NyxColors.warn,
          glow: 0.25,
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              const Icon(Icons.warning_amber_rounded, color: NyxColors.warn),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  l.nyxPublicNotice,
                  style: TextStyle(color: NyxColors.text, fontSize: 13),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: Text(
                l.nyxPublicServers,
                style: TextStyle(
                  color: NyxColors.text,
                  fontWeight: FontWeight.w700,
                  fontSize: 17,
                ),
              ),
            ),
            st.refreshing
                ? const Padding(
                    padding: EdgeInsets.all(12),
                    child: SizedBox.square(
                      dimension: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                  )
                : TextButton.icon(
                    onPressed: engine.refresh,
                    icon: const Icon(Icons.travel_explore_rounded),
                    label: Text(l.nyxPublicRefresh),
                  ),
          ],
        ),
        Text(
          st.refreshing
              ? l.nyxPublicRefreshing
              : pool.count == 0
              ? l.nyxPublicNoPool
              : l.nyxPublicServersCount(pool.count, pool.countries.length),
          style: TextStyle(color: NyxColors.muted, fontSize: 12.5),
        ),
        const SizedBox(height: 8),
        // Fastest first, whatever the country; filled as the engine tests.
        for (final e in pool.fastest.take(_shownPool))
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: NyxGlass(
              skew: -0.06,
              tilt: false,
              glow: st.connected && st.uri == e.uri ? 1 : 0.25,
              onTap: engine.busy
                  ? null
                  : () => runPublicConnect(
                      context,
                      () => engine.connectUri(e.uri),
                    ),
              padding: const EdgeInsets.fromLTRB(14, 10, 14, 10),
              child: Row(
                children: [
                  Text(
                    countryFlag(e.country),
                    style: const TextStyle(fontSize: 20),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          ltr(stripConfigBrand(e.name)),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: NyxColors.text,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          ltr(
                            '${e.protocol} · '
                            '${e.country == 'ZZ' ? '?' : e.country}',
                          ),
                          style: TextStyle(
                            color: accent.withValues(alpha: 0.8),
                            fontSize: 12.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                  ServiceTestChip(uri: e.uri, name: stripConfigBrand(e.name)),
                  const SizedBox(width: 8),
                  Text(
                    ltr(l.nyxMs(e.delayMs)),
                    style: TextStyle(
                      color: pingColor(e.delayMs),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(
                    width: 34,
                    child: ConfigMenu(
                      uri: e.uri,
                      name: stripConfigBrand(e.name),
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

/// The Configs tab: the subscriptions, every config, import and export.
class ConfigsPage extends StatelessWidget {
  const ConfigsPage({super.key, required this.store, this.header});

  final PublicConfigStore store;

  /// Shown first: the free VPN sources (providers.dart).
  final Widget? header;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final accent = NyxScope.of(context).accent;
    return ListenableBuilder(
      listenable: store,
      builder: (context, _) {
        final vipId = ConfigBadges.vipId(store.configs);
        // Built as it scrolls: a subscription can bring thousands.
        final before = <Widget>[
          ?header,
          Row(
            children: [
              Expanded(
                child: NyxButton(
                  filled: true,
                  icon: Icons.add_link_rounded,
                  label: l.nyxAddConfig,
                  onPressed: () => showAddConfigDialog(context, store),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: NyxButton(
                  icon: Icons.network_ping_rounded,
                  label: l.nyxTestAllPings,
                  onPressed: store.configs.isEmpty || store.pinging.isNotEmpty
                      ? null
                      : store.pingAll,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          if (store.subscriptions.isNotEmpty)
            NyxGroup(
              title: l.nyxSubscriptions,
              children: [
                for (final s in store.subscriptions)
                  ListTile(
                    leading: Icon(Icons.rss_feed_rounded, color: accent),
                    title: Text(
                      s.name.isEmpty ? s.url : s.name,
                      style: TextStyle(color: NyxColors.text),
                    ),
                    subtitle: Text(
                      s.updatedAt == null
                          ? s.url
                          : l.nyxUpdatedAgo(formatAgo(l, s.updatedAt!)),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(color: NyxColors.muted),
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        store.updating.contains(s.id)
                            ? const Padding(
                                padding: EdgeInsets.all(12),
                                child: SizedBox.square(
                                  dimension: 18,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                ),
                              )
                            : IconButton(
                                tooltip: l.nyxUpdateSubscription,
                                icon: const Icon(Icons.sync_rounded),
                                onPressed: () async {
                                  final messenger = ScaffoldMessenger.of(
                                    context,
                                  );
                                  try {
                                    final n = await store.updateSubscription(s);
                                    messenger.showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          l.nyxSubscriptionUpdated(n),
                                        ),
                                      ),
                                    );
                                  } on Exception catch (e) {
                                    messenger.showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          l.nyxSubscriptionFailed('$e'),
                                        ),
                                      ),
                                    );
                                  }
                                },
                              ),
                        IconButton(
                          tooltip: l.nyxDelete,
                          icon: const Icon(Icons.delete_outline_rounded),
                          onPressed: () => store.removeSubscription(s),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 4, bottom: 8),
            child: Text(
              l.nyxConfigsCount(store.configs.length),
              style: TextStyle(
                color: NyxColors.text,
                fontWeight: FontWeight.w700,
                fontSize: 17,
              ),
            ),
          ),
          if (store.configs.isEmpty)
            Text(l.nyxConfigsEmpty, style: TextStyle(color: NyxColors.muted)),
        ];
        final configs = store.configs;
        final after = <Widget>[
          const SizedBox(height: 8),
          NyxGlass(
            skew: -0.04,
            tilt: false,
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                Icon(Icons.info_outline_rounded, color: accent),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    l.nyxEngineNote,
                    style: TextStyle(color: NyxColors.muted, fontSize: 13),
                  ),
                ),
              ],
            ),
          ),
        ];
        return ListView.builder(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 110),
          itemCount: before.length + configs.length + after.length,
          itemBuilder: (context, i) {
            if (i < before.length) return before[i];
            i -= before.length;
            if (i >= configs.length) return after[i - configs.length];
            final c = configs[i];
            return ConfigTile(
              config: c,
              vip: c.id == vipId,
              selected: c.id == store.selectedId,
              pinging: store.pinging.contains(c.id),
              onTap: () => store.select(c),
              onPing: () => store.ping(c),
              onDelete: () => store.remove(c),
            );
          },
        );
      },
    );
  }
}

/// Copies every config link to the clipboard (Settings › Export).
Future<void> exportConfigs(
  BuildContext context,
  PublicConfigStore store,
) async {
  final l = AppLocalizations.of(context);
  await Clipboard.setData(ClipboardData(text: store.exportText()));
  if (context.mounted) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(l.nyxExported(store.configs.length))),
    );
  }
}

/// Which of the engine's settings a [PublicEngineSettingsGroup] shows.
enum PublicEnginePart {
  /// Switch when slow and its threshold (Settings › Connection).
  switching,

  /// How often it checks, the pool's refresh, the preferred country and
  /// the test URL (Settings › Advanced).
  pool,

  all,
}

/// Settings › the public configs engine (core/internal/publicbox): the
/// automatic switch, its thresholds, the pool's refresh, the preferred
/// country and the test URL. Shown where the engine is (Android).
class PublicEngineSettingsGroup extends StatefulWidget {
  const PublicEngineSettingsGroup({
    super.key,
    this.inline = false,
    this.part = PublicEnginePart.all,
  });

  /// Inside a settings section: a sub-heading and the rows, no card.
  final bool inline;

  final PublicEnginePart part;

  @override
  State<PublicEngineSettingsGroup> createState() =>
      _PublicEngineSettingsGroupState();
}

class _PublicEngineSettingsGroupState extends State<PublicEngineSettingsGroup> {
  Map<String, Object?> _s = const {};
  bool _available = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final available = await PublicTunnel.available();
    final s = available
        ? await PublicTunnel.settings()
        : const <String, Object?>{};
    if (mounted) {
      setState(() {
        _available = available;
        _s = s;
      });
    }
  }

  Future<void> _set(Map<String, Object?> changes) async {
    // What the user set here wins over the remote config's defaults.
    await NyxPrefs.instance.markPublicKeys(changes.keys);
    final s = await PublicTunnel.setSettings(changes);
    if (mounted && s.isNotEmpty) setState(() => _s = s);
  }

  int _int(String key, int fallback) =>
      _s[key] is num ? (_s[key]! as num).toInt() : fallback;

  String _str(String key) => _s[key] is String ? _s[key]! as String : '';

  Future<void> _edit(
    String title,
    String key,
    String current, {
    bool number = false,
    String? hint,
  }) async {
    final text = TextEditingController(text: current);
    final value = await showDialog<String>(
      context: context,
      builder: (dialog) => AlertDialog(
        title: Text(title),
        content: TextField(
          controller: text,
          autofocus: true,
          textDirection: TextDirection.ltr,
          keyboardType: number ? TextInputType.number : TextInputType.url,
          inputFormatters: number
              ? [FilteringTextInputFormatter.digitsOnly]
              : null,
          decoration: InputDecoration(helperText: hint, helperMaxLines: 3),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialog).pop(),
            child: Text(MaterialLocalizations.of(dialog).cancelButtonLabel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialog).pop(text.text.trim()),
            child: Text(MaterialLocalizations.of(dialog).okButtonLabel),
          ),
        ],
      ),
    );
    text.dispose();
    if (value == null) return;
    if (number) {
      final n = int.tryParse(value);
      if (n != null) await _set({key: n});
    } else {
      await _set({key: key == 'country' ? value.toUpperCase() : value});
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!_available) return const SizedBox.shrink();
    final l = AppLocalizations.of(context);
    final country = _str('country');
    final part = widget.part;
    final switching = part != PublicEnginePart.pool;
    final poolRows = part != PublicEnginePart.switching;
    final rows = <Widget>[
      if (switching)
        NyxRow(
          icon: Icons.swap_horiz_rounded,
          title: l.nyxPublicAutoSwitch,
          subtitle: l.nyxPublicAutoSwitchHint,
          toggle: _s['auto_switch'] != false,
          onToggle: (v) => _set({'auto_switch': v}),
        ),
      if (switching)
        NyxRow(
          icon: Icons.timer_outlined,
          title: l.nyxPublicMaxDelay,
          value: ltr('${_int('max_delay_ms', 200)}'),
          onTap: () => _edit(
            l.nyxPublicMaxDelay,
            'max_delay_ms',
            '${_int('max_delay_ms', 200)}',
            number: true,
          ),
        ),
      if (poolRows)
        NyxRow(
          icon: Icons.update_rounded,
          title: l.nyxPublicCheckEvery,
          value: ltr('${_int('check_interval_sec', 15)}'),
          onTap: () => _edit(
            l.nyxPublicCheckEvery,
            'check_interval_sec',
            '${_int('check_interval_sec', 15)}',
            number: true,
          ),
        ),
      if (poolRows)
        NyxRow(
          icon: Icons.travel_explore_rounded,
          title: l.nyxPublicRefreshEvery,
          value: ltr('${_int('refresh_min', 45)}'),
          onTap: () => _edit(
            l.nyxPublicRefreshEvery,
            'refresh_min',
            '${_int('refresh_min', 45)}',
            number: true,
          ),
        ),
      if (poolRows)
        NyxRow(
          icon: Icons.flag_outlined,
          title: l.nyxPublicCountry,
          value: country.isEmpty
              ? l.nyxPublicCountryAny
              : '${countryFlag(country)} $country',
          onTap: () => _edit(
            l.nyxPublicCountry,
            'country',
            country,
            hint: l.nyxPublicCountryHint,
          ),
        ),
      if (poolRows)
        NyxRow(
          icon: Icons.link_rounded,
          title: l.nyxPublicTestUrl,
          subtitle: ltr(_str('test_url')),
          onTap: () => _edit(l.nyxPublicTestUrl, 'test_url', _str('test_url')),
        ),
    ];
    if (part == PublicEnginePart.switching) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: rows,
      );
    }
    if (!widget.inline) {
      return NyxGroup(title: l.nyxPublicEngine, children: rows);
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [NyxSubHeader(l.nyxPublicEngine), ...rows],
    );
  }
}

/// The home's status: a shield and the state (green when connected), and
/// the delay under it with a signal mark.
class _StatusLine extends StatelessWidget {
  const _StatusLine({
    required this.connected,
    required this.text,
    required this.ping,
    required this.pingMs,
  });

  final bool connected;
  final String text;
  final String? ping;
  final int? pingMs;

  @override
  Widget build(BuildContext context) {
    final color = connected ? NyxColors.good : NyxColors.text;
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              connected ? Icons.verified_user_outlined : Icons.shield_outlined,
              color: connected ? NyxColors.good : NyxColors.muted,
              size: 26,
            ),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                text,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.w700,
                  color: color,
                  shadows: connected
                      ? [
                          Shadow(
                            color: NyxColors.good.withValues(alpha: 0.7),
                            blurRadius: 14,
                          ),
                        ]
                      : null,
                ),
              ),
            ),
          ],
        ),
        if (ping != null)
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.signal_cellular_alt_rounded,
                  size: 15,
                  color: pingColor(pingMs),
                ),
                const SizedBox(width: 4),
                Text(
                  ltr(ping!),
                  style: TextStyle(color: NyxColors.muted, fontSize: 13),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

/// Provider brands some config names start with ("Hiddify · Reality"):
/// the app shows its own names, not theirs.
final _brands = RegExp(r'\b(hiddify|hiddify-?next)\b', caseSensitive: false);

/// [name] without provider brands and the separators left around them.
String stripConfigBrand(String name) => name
    .replaceAll(_brands, '')
    .replaceAll(RegExp(r'^[\s·|•\-_:]+|[\s·|•\-_:]+$'), '')
    .replaceAll(RegExp(r'\s*[·|•]\s*[·|•]\s*'), ' · ')
    .trim();

/// A config's name in the app: its protocol (Reality for a Reality link)
/// and country, as "Reality · Germany"; without a country, the protocol
/// and its own name without provider brands.
String displayConfigName(AppLocalizations l, PublicConfig c) {
  final proto = (c.params['security'] ?? '') == 'reality'
      ? 'Reality'
      : c.protocol.label;
  final country = configCountry(c.name, c.host);
  if (country != null) return '$proto · ${countryName(l, country)}';
  final own = stripConfigBrand(c.name);
  return own.isEmpty || own == proto ? proto : '$proto · $own';
}
