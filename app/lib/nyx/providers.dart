import 'dart:convert';
import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:webview_flutter/webview_flutter.dart' as wf;

import '../core/android_core.dart';
import '../l10n/app_localizations.dart';
import '../ui/format.dart';
import '../ui/widgets.dart';
import 'nyx_theme.dart';
import 'nyx_widgets.dart';
import 'public_configs.dart';
import 'public_configs_ui.dart';
import 'tunnel_profiles.dart';

/// How far NyxonFX goes with a free VPN source today.
enum ProviderStage {
  /// Connects in this build.
  works,

  /// Its configs import, list and ping; the built-in tunnel is to come.
  importOnly,

  /// Listed, with a link; nothing to import yet.
  comingSoon,
}

/// A free VPN source on the Configs tab. New ones are added to
/// [nyxProviders]; what a tap does is [open].
class VpnProvider {
  const VpnProvider({
    required this.id,
    required this.name,
    required this.icon,
    required this.color,
    required this.stage,
    required this.description,
    required this.open,
  });

  final String id;
  final String name;
  final IconData icon;
  final Color color;
  final ProviderStage stage;
  final String Function(AppLocalizations l) description;
  final Future<void> Function(BuildContext context, ProviderContext p) open;
}

/// What a provider's action can reach.
class ProviderContext {
  const ProviderContext({
    required this.configs,
    required this.profiles,
    required this.openFirefox,
  });

  final PublicConfigStore configs;
  final TunnelProfileStore profiles;

  /// Shows the Firefox 50GB half of Home.
  final VoidCallback openFirefox;
}

const protonSignUpUrl = 'https://account.protonvpn.com/signup';
const protonDownloadsUrl = 'https://account.protonvpn.com/downloads';
const lanternUrl = 'https://lantern.io/';

final nyxProviders = <VpnProvider>[
  VpnProvider(
    id: 'firefox',
    name: 'Firefox 50GB',
    icon: Icons.local_fire_department_rounded,
    color: NyxColors.firefox,
    stage: ProviderStage.works,
    description: (l) => l.nyxProvFirefox,
    open: (context, p) async => p.openFirefox(),
  ),
  VpnProvider(
    id: 'public',
    name: 'Hiddify / V2Ray',
    icon: Icons.hub_rounded,
    color: const Color(0xFF00E5FF),
    stage: ProviderStage.importOnly,
    description: (l) => l.nyxProvPublic,
    open: (context, p) => showAddConfigDialog(context, p.configs),
  ),
  VpnProvider(
    id: 'proton',
    name: 'Proton VPN',
    icon: Icons.shield_moon_rounded,
    color: const Color(0xFF8B5CF6),
    stage: ProviderStage.importOnly,
    description: (l) => l.nyxProvProton,
    open: (context, p) => _openProton(context, p),
  ),
  VpnProvider(
    id: 'wireguard',
    name: 'WireGuard',
    icon: Icons.vpn_key_rounded,
    color: const Color(0xFFFF4D4D),
    stage: ProviderStage.importOnly,
    description: (l) => l.nyxProvWireGuard,
    open: (context, p) => showImportProfile(context, p.profiles),
  ),
  VpnProvider(
    id: 'openvpn',
    name: 'OpenVPN',
    icon: Icons.lock_open_rounded,
    color: const Color(0xFFFF8A00),
    stage: ProviderStage.importOnly,
    description: (l) => l.nyxProvOpenVpn,
    open: (context, p) => showImportProfile(context, p.profiles),
  ),
  VpnProvider(
    id: 'lantern',
    name: 'Lantern',
    icon: Icons.light_rounded,
    color: const Color(0xFFFFC83D),
    stage: ProviderStage.comingSoon,
    description: (l) => l.nyxProvLantern,
    open: (context, p) => openLink(context, lanternUrl),
  ),
];

String stageLabel(AppLocalizations l, ProviderStage s) => switch (s) {
  ProviderStage.works => l.nyxStageWorks,
  ProviderStage.importOnly => l.nyxStageImport,
  ProviderStage.comingSoon => l.nyxStageSoon,
};

/// Proton VPN's free plan: sign up in the in-app browser, then download a
/// WireGuard or OpenVPN file from Proton's downloads page and import it.
Future<void> _openProton(BuildContext context, ProviderContext p) async {
  final l = AppLocalizations.of(context);
  await showModalBottomSheet<void>(
    context: context,
    backgroundColor: const Color(0xFF0B1330),
    isScrollControlled: true,
    builder: (sheet) => SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Proton VPN',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: NyxColors.text,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              l.nyxProtonSteps,
              style: const TextStyle(color: NyxColors.muted),
            ),
            const SizedBox(height: 16),
            NyxButton(
              filled: true,
              color: const Color(0xFF8B5CF6),
              icon: Icons.person_add_alt_1_rounded,
              label: l.nyxProtonSignUp,
              onPressed: () =>
                  openInAppBrowser(sheet, 'Proton VPN', protonSignUpUrl),
            ),
            const SizedBox(height: 10),
            NyxButton(
              icon: Icons.download_rounded,
              label: l.nyxProtonDownloads,
              onPressed: () => openLink(sheet, protonDownloadsUrl),
            ),
            const SizedBox(height: 10),
            NyxButton(
              icon: Icons.file_open_outlined,
              label: l.nyxImportProfile,
              onPressed: () =>
                  showImportProfile(sheet, p.profiles, source: 'proton'),
            ),
          ],
        ),
      ),
    ),
  );
}

/// A web page in the in-app browser (Android, macOS); elsewhere the
/// system's browser. The user fills the site's own forms themselves.
Future<void> openInAppBrowser(
  BuildContext context,
  String title,
  String url,
) async {
  if (!(Platform.isAndroid || Platform.isMacOS)) {
    await openLink(context, url);
    return;
  }
  await Navigator.of(context, rootNavigator: true).push<void>(
    MaterialPageRoute(
      builder: (_) => _WebPage(title: title, url: url),
    ),
  );
}

class _WebPage extends StatefulWidget {
  const _WebPage({required this.title, required this.url});

  final String title;
  final String url;

  @override
  State<_WebPage> createState() => _WebPageState();
}

class _WebPageState extends State<_WebPage> {
  late final wf.WebViewController _view;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _view = wf.WebViewController()
      ..setJavaScriptMode(wf.JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        wf.NavigationDelegate(
          onPageFinished: (_) {
            if (mounted) setState(() => _loading = false);
          },
        ),
      )
      ..loadRequest(Uri.parse(widget.url));
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: Text(widget.title),
      actions: [
        IconButton(
          tooltip: widget.url,
          icon: const Icon(Icons.open_in_browser_rounded),
          onPressed: () => openLink(context, widget.url),
        ),
      ],
    ),
    body: Stack(
      children: [
        Positioned.fill(child: wf.WebViewWidget(controller: _view)),
        if (_loading)
          const Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: LinearProgressIndicator(),
          ),
      ],
    ),
  );
}

/// Imports a WireGuard (.conf) or OpenVPN (.ovpn) profile: from a file
/// (Android's picker) or pasted.
Future<void> showImportProfile(
  BuildContext context,
  TunnelProfileStore store, {
  String source = '',
}) async {
  final l = AppLocalizations.of(context);
  final messenger = ScaffoldMessenger.of(context);
  final text = TextEditingController();
  final input = await showDialog<String>(
    context: context,
    builder: (dialog) => AlertDialog(
      title: Text(l.nyxImportProfile),
      content: SizedBox(
        width: 480,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l.nyxImportProfileHint,
              style: const TextStyle(color: NyxColors.muted),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: text,
              minLines: 4,
              maxLines: 10,
              textDirection: TextDirection.ltr,
              style: const TextStyle(fontFamily: 'monospace', fontSize: 12.5),
              decoration: const InputDecoration(
                hintText: '[Interface] … / client …',
              ),
            ),
            if (Platform.isAndroid)
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: TextButton.icon(
                  onPressed: () async {
                    try {
                      final bytes = await AndroidCore.openFile(
                        mimes: const ['*/*'],
                      );
                      if (bytes != null) {
                        text.text = utf8.decode(bytes, allowMalformed: true);
                      }
                    } on Exception {
                      // No picker, or the file could not be read.
                    }
                  },
                  icon: const Icon(Icons.file_open_outlined),
                  label: Text(l.nyxChooseFile),
                ),
              ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(dialog).pop(),
          child: Text(MaterialLocalizations.of(dialog).cancelButtonLabel),
        ),
        FilledButton(
          onPressed: () => Navigator.of(dialog).pop(text.text),
          child: Text(l.nyxImport),
        ),
      ],
    ),
  );
  text.dispose();
  if (input == null || input.trim().isEmpty) return;
  // A config link pasted here goes to the public configs instead.
  final added = await store.add(input, source: source);
  messenger.showSnackBar(
    SnackBar(
      content: Text(
        added == null ? l.nyxProfileInvalid : l.nyxProfileAdded(added.name),
      ),
    ),
  );
}

/// The free VPN sources, and the WireGuard / OpenVPN profiles imported.
class ProvidersSection extends StatelessWidget {
  const ProvidersSection({super.key, required this.sources});

  final ProviderContext sources;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return ListenableBuilder(
      listenable: sources.profiles,
      builder: (context, _) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 4, bottom: 8),
            child: Text(
              l.nyxFreeSources,
              style: const TextStyle(
                color: NyxColors.text,
                fontWeight: FontWeight.w700,
                fontSize: 17,
              ),
            ),
          ),
          SizedBox(
            height: 132,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: nyxProviders.length,
              separatorBuilder: (_, _) => const SizedBox(width: 10),
              itemBuilder: (context, i) => _ProviderCard(
                provider: nyxProviders[i],
                onTap: () => nyxProviders[i].open(context, sources),
              ),
            ),
          ),
          if (sources.profiles.profiles.isNotEmpty) ...[
            const SizedBox(height: 14),
            NyxGroup(
              title: l.nyxProfiles,
              children: [
                for (final p in sources.profiles.profiles)
                  ListTile(
                    leading: Icon(
                      p.kind == ProfileKind.wireguard
                          ? Icons.vpn_key_rounded
                          : Icons.lock_open_rounded,
                      color: NyxScope.of(context).accent,
                    ),
                    title: Text(
                      p.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(color: NyxColors.text),
                    ),
                    subtitle: Text(
                      '${p.kind.label} · ${ltr('${p.host}:${p.port}')} · ${l.nyxTunnelSoon}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: NyxColors.muted,
                        fontSize: 12.5,
                      ),
                    ),
                    trailing: IconButton(
                      tooltip: l.nyxDelete,
                      icon: const Icon(Icons.delete_outline_rounded),
                      onPressed: () => sources.profiles.remove(p),
                    ),
                  ),
              ],
            ),
          ],
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}

class _ProviderCard extends StatelessWidget {
  const _ProviderCard({required this.provider, required this.onTap});

  final VpnProvider provider;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final stageColor = switch (provider.stage) {
      ProviderStage.works => NyxColors.good,
      ProviderStage.importOnly => NyxColors.warn,
      ProviderStage.comingSoon => NyxColors.muted,
    };
    return SizedBox(
      width: 150,
      child: NyxGlass(
        skew: -0.08,
        tilt: false,
        color: provider.color,
        glow: 0.6,
        onTap: onTap,
        padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(provider.icon, color: provider.color, size: 26),
            const SizedBox(height: 6),
            Text(
              provider.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: NyxColors.text,
                fontWeight: FontWeight.w700,
              ),
            ),
            Text(
              provider.description(l),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(color: NyxColors.muted, fontSize: 11.5),
            ),
            const Spacer(),
            Text(
              stageLabel(l, provider.stage),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: stageColor,
                fontSize: 11,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
