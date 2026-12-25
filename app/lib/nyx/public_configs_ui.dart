import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import '../ui/format.dart';
import 'config_badges.dart';
import 'nyx_stage.dart';
import 'nyx_theme.dart';
import 'nyx_widgets.dart';
import 'public_configs.dart';
import 'public_tunnel.dart';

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
    final detail = [
      c.protocol.label,
      if (c.detail.isNotEmpty) c.detail,
    ].join(' · ');
    final ping = c.protocol.udp
        ? 'UDP'
        : c.pingMs == null
        ? '—'
        : c.pingMs! < 0
        ? l.nyxPingFailed
        : l.nyxMs(c.pingMs!);
    final card = NyxGlass(
      skew: -0.1,
      tilt: false,
      color: vip || gemini ? accent : null,
      glow: selected || vip || gemini ? 1 : 0.35,
      onTap: locked ? () => showVipUnlockSheet(context) : onTap,
      padding: const EdgeInsets.fromLTRB(14, 10, 8, 10),
      child: Row(
        children: [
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
                        c.name,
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
                  style: const TextStyle(
                    color: NyxColors.muted,
                    fontSize: 12.5,
                  ),
                ),
              ],
            ),
          ),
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
                          color: pingColor(c.protocol.udp ? null : c.pingMs),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          ltr(ping),
                          style: TextStyle(
                            color: pingColor(c.protocol.udp ? null : c.pingMs),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
            ),
          ),
          if (onDelete != null)
            IconButton(
              tooltip: l.nyxDelete,
              onPressed: onDelete,
              icon: const Icon(
                Icons.delete_outline_rounded,
                color: NyxColors.muted,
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
            Text(
              l.nyxAddConfigHint,
              style: const TextStyle(color: NyxColors.muted),
            ),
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
/// chosen config, the fastest few configs, and the subscription buttons.
class PublicHome extends StatelessWidget {
  const PublicHome({
    super.key,
    required this.store,
    required this.onOpenConfigs,
  });

  final PublicConfigStore store;
  final VoidCallback onOpenConfigs;

  Future<void> _connect(BuildContext context) async {
    final l = AppLocalizations.of(context);
    final chosen = store.selected;
    if (chosen == null) {
      await showAddConfigDialog(context, store);
      return;
    }
    if (!await PublicTunnel.start(chosen)) {
      if (context.mounted) await showEngineMissing(context);
      return;
    }
    if (context.mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(l.nyxConnecting)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return ListenableBuilder(
      listenable: store,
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
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 6),
            NyxStage(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    chosen == null ? l.nyxNoConfigYet : l.nyxNotConnected,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                      color: NyxColors.text,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Center(
                    child: NyxPowerButton(
                      on: false,
                      busy: false,
                      size: 136,
                      semanticLabel: l.nyxConnect,
                      onTap: () => _connect(context),
                    ),
                  ),
                  if (chosen != null) ...[
                    const SizedBox(height: 8),
                    NyxLocationLine(
                      text: ltr(chosen.name),
                      color: NyxColors.muted,
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 16),
            if (shown.isEmpty)
              NyxGlass(
                skew: -0.08,
                tilt: false,
                padding: const EdgeInsets.all(18),
                child: Column(
                  children: [
                    Text(
                      l.nyxConfigsEmpty,
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: NyxColors.muted),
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
            for (final c in shown)
              ConfigTile(
                config: c,
                vip: c.id == vipId,
                selected: c.id == store.selectedId,
                pinging: store.pinging.contains(c.id),
                onTap: () => store.select(c),
                onPing: () => store.ping(c),
              ),
            if (store.configs.length > shown.length)
              Center(
                child: TextButton(
                  onPressed: onOpenConfigs,
                  child: Text(l.nyxAllConfigs(store.configs.length)),
                ),
              ),
            const SizedBox(height: 6),
            Row(
              children: [
                Expanded(
                  child: NyxButton(
                    icon: Icons.sync_rounded,
                    label: l.nyxUpdateSubscription,
                    onPressed:
                        store.subscriptions.isEmpty || store.updating.isNotEmpty
                        ? null
                        : () => _updateAll(context),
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
            const SizedBox(height: 10),
            NyxButton(
              icon: Icons.add_link_rounded,
              label: l.nyxAddConfig,
              onPressed: () => showAddConfigDialog(context, store),
            ),
          ],
        );
      },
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
        return ListView(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 110),
          children: [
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
                        style: const TextStyle(color: NyxColors.text),
                      ),
                      subtitle: Text(
                        s.updatedAt == null
                            ? s.url
                            : l.nyxUpdatedAgo(formatAgo(l, s.updatedAt!)),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(color: NyxColors.muted),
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
                                      final n = await store.updateSubscription(
                                        s,
                                      );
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
                style: const TextStyle(
                  color: NyxColors.text,
                  fontWeight: FontWeight.w700,
                  fontSize: 17,
                ),
              ),
            ),
            if (store.configs.isEmpty)
              Text(
                l.nyxConfigsEmpty,
                style: const TextStyle(color: NyxColors.muted),
              ),
            for (final c in store.configs)
              ConfigTile(
                config: c,
                vip: c.id == vipId,
                selected: c.id == store.selectedId,
                pinging: store.pinging.contains(c.id),
                onTap: () => store.select(c),
                onPing: () => store.ping(c),
                onDelete: () => store.remove(c),
              ),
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
                      style: const TextStyle(
                        color: NyxColors.muted,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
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
