import 'dart:convert';
import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:webview_flutter/webview_flutter.dart' as wf;

import '../core/android_core.dart';
import '../l10n/app_localizations.dart';
import '../ui/widgets.dart';
import 'nyx_theme.dart';
import 'nyx_saver.dart';
import 'nyx_signup_guide.dart';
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
    color: NyxModeColors.proton,
    stage: ProviderStage.works,
    description: (l) => l.nyxProvProton,
    open: (context, p) => _openProton(context, p),
  ),
  VpnProvider(
    id: 'wireguard',
    name: 'WireGuard',
    icon: Icons.vpn_key_rounded,
    color: const Color(0xFFFF4D4D),
    stage: ProviderStage.works,
    description: (l) => l.nyxProvWireGuard,
    open: (context, p) => showImportProfile(context, p.profiles),
  ),
];

String stageLabel(AppLocalizations l, ProviderStage s) => switch (s) {
  ProviderStage.works => l.nyxStageWorks,
  ProviderStage.importOnly => l.nyxStageImport,
  ProviderStage.comingSoon => l.nyxStageSoon,
};

/// Proton VPN's free plan: sign up in the in-app browser, then download a
/// WireGuard file from Proton's downloads page and import it.
Future<void> _openProton(BuildContext context, ProviderContext p) async {
  final scope = NyxScope.of(context);
  await showModalBottomSheet<void>(
    context: context,
    backgroundColor: const Color(0xFF0E0B26),
    isScrollControlled: true,
    builder: (sheet) => NyxScope(
      look: scope.look,
      tint: NyxModeColors.protonLavender,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
          child: ProtonPanel(sources: p),
        ),
      ),
    ),
  );
}

/// Proton VPN's steps in its own purple: sign up, download a WireGuard
/// file, import it.
class ProtonPanel extends StatelessWidget {
  const ProtonPanel({super.key, required this.sources});

  final ProviderContext sources;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return NyxGlass(
      skew: -0.04,
      tilt: false,
      color: NyxModeColors.proton,
      bevel: 1,
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      NyxModeColors.protonLavender.withValues(alpha: 0.55),
                      NyxModeColors.proton.withValues(alpha: 0.25),
                      Colors.black.withValues(alpha: 0.35),
                    ],
                  ),
                  border: Border.all(
                    color: NyxModeColors.protonLavender.withValues(alpha: 0.6),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: NyxModeColors.proton.withValues(alpha: 0.5),
                      blurRadius: 14,
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.shield_moon_rounded,
                  color: Colors.white,
                  size: 22,
                ),
              ),
              const SizedBox(width: 12),
              const Text(
                'Proton VPN',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: NyxColors.text,
                  shadows: [
                    Shadow(color: NyxModeColors.proton, blurRadius: 14),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            l.nyxProtonSteps,
            style: const TextStyle(color: NyxColors.muted),
          ),
          const SizedBox(height: 16),
          NyxButton(
            filled: true,
            color: NyxModeColors.proton,
            icon: Icons.person_add_alt_1_rounded,
            label: l.nyxProtonSignUp,
            onPressed: () => openInAppBrowser(
              context,
              'Proton VPN',
              protonSignupUrl,
              guide: SignupGuide.proton,
            ),
          ),
          const SizedBox(height: 10),
          NyxButton(
            color: NyxModeColors.protonLavender,
            icon: Icons.download_rounded,
            label: l.nyxProtonDownloads,
            onPressed: () => openInAppBrowser(
              context,
              'Proton VPN',
              protonDownloadsUrl,
              guide: SignupGuide.proton,
            ),
          ),
          const SizedBox(height: 10),
          NyxButton(
            color: NyxModeColors.protonLavender,
            icon: Icons.file_open_outlined,
            label: l.nyxImportProfile,
            onPressed: () =>
                showImportProfile(context, sources.profiles, source: 'proton'),
          ),
        ],
      ),
    );
  }
}

/// A web page in the in-app browser (Android, macOS); elsewhere the
/// system's browser. The user fills the site's own forms themselves.
Future<void> openInAppBrowser(
  BuildContext context,
  String title,
  String url, {
  SignupGuide? guide,
}) async {
  if (!(Platform.isAndroid || Platform.isMacOS)) {
    await openLink(context, url);
    return;
  }
  await Navigator.of(context, rootNavigator: true).push<void>(
    MaterialPageRoute(
      builder: (_) => _WebPage(title: title, url: url, guide: guide),
    ),
  );
}

class _WebPage extends StatefulWidget {
  const _WebPage({required this.title, required this.url, this.guide});

  final String title;
  final String url;

  /// The sign-up guide its app bar offers.
  final SignupGuide? guide;

  @override
  State<_WebPage> createState() => _WebPageState();
}

class _WebPageState extends State<_WebPage> {
  wf.WebViewController? _view;
  bool _loading = true;

  // NyxonFX: on Android the page goes through a public config (the
  // sign-up pages are filtered in Iran, and the app is outside its own
  // VPN): the core's sign-up proxy, set as the web view's proxy while the
  // page is open. Without a config to carry it the page opens directly.
  bool _proxied = false;
  bool _direct = false;

  @override
  void initState() {
    super.initState();
    _open();
  }

  Future<void> _open() async {
    if (Platform.isAndroid) {
      final address = await NyxSaverApi.signupProxyOpen();
      if (address != null && await AndroidCore.setWebViewProxy(address)) {
        _proxied = true;
      } else {
        _direct = true;
      }
    }
    if (!mounted) return;
    setState(() {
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
    });
  }

  @override
  void dispose() {
    if (_proxied) AndroidCore.setWebViewProxy(null).ignore();
    if (Platform.isAndroid) NyxSaverApi.signupProxyClose().ignore();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final view = _view;
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        actions: [
          if (widget.guide != null) SignupGuideButton(guide: widget.guide!),
          IconButton(
            tooltip: widget.url,
            icon: const Icon(Icons.open_in_browser_rounded),
            onPressed: () => openLink(context, widget.url),
          ),
        ],
      ),
      body: Column(
        children: [
          if (_direct)
            MaterialBanner(
              content: Text(AppLocalizations.of(context).nyxSignupDirect),
              leading: const Icon(Icons.info_outline_rounded),
              actions: const [SizedBox.shrink()],
            ),
          Expanded(
            child: Stack(
              children: [
                if (view != null)
                  Positioned.fill(child: wf.WebViewWidget(controller: view)),
                if (_loading)
                  const Positioned(
                    top: 0,
                    left: 0,
                    right: 0,
                    child: LinearProgressIndicator(),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Imports a WireGuard (.conf) profile: from a file (Android's picker) or
/// pasted. OpenVPN files are not offered: no engine here can carry them.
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
              decoration: const InputDecoration(hintText: '[Interface] …'),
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
  // OpenVPN is not offered: nothing in this app can connect through it.
  if (parseProfile(input)?.kind != ProfileKind.wireguard) {
    messenger.showSnackBar(SnackBar(content: Text(l.nyxProfileInvalid)));
    return;
  }
  final added = await store.add(input, source: source);
  messenger.showSnackBar(
    SnackBar(
      content: Text(
        added == null ? l.nyxProfileInvalid : l.nyxProfileAdded(added.name),
      ),
    ),
  );
}

/// The free VPN sources, and the WireGuard profiles imported.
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
          if (_wireguard(sources.profiles).isNotEmpty) ...[
            const SizedBox(height: 14),
            Padding(
              padding: const EdgeInsetsDirectional.only(start: 4, bottom: 8),
              child: Text(
                l.nyxProfiles,
                style: const TextStyle(
                  color: NyxColors.text,
                  fontWeight: FontWeight.w700,
                  fontSize: 17,
                ),
              ),
            ),
            for (final p in _wireguard(sources.profiles))
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: _protonTint(
                  context,
                  p.source == 'proton',
                  _ProfileTile(
                    profile: p,
                    onDelete: () => sources.profiles.remove(p),
                  ),
                ),
              ),
          ],
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}

/// Proton's own purple below [child] when [on].
Widget _protonTint(BuildContext context, bool on, Widget child) => on
    ? NyxScope(
        look: NyxScope.of(context).look,
        tint: NyxModeColors.proton,
        child: child,
      )
    : child;

/// A saved WireGuard profile as a server row, like the home's: its
/// country's flag, the name, the kind and country, and "coming soon".
class _ProfileTile extends StatelessWidget {
  const _ProfileTile({required this.profile, required this.onDelete});

  final TunnelProfile profile;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final accent = NyxScope.of(context).accent;
    final p = profile;
    final country = configCountry(p.name, p.host);
    final proton = p.source == 'proton';
    return NyxGlass(
      skew: -0.1,
      tilt: false,
      glow: proton ? 0.7 : 0.35,
      bevel: proton ? 0.6 : 0,
      padding: const EdgeInsets.fromLTRB(14, 10, 4, 10),
      child: Row(
        children: [
          SizedBox(
            width: 40,
            height: 40,
            child: Center(
              child: country == null
                  ? Icon(
                      proton
                          ? Icons.shield_moon_rounded
                          : Icons.vpn_key_rounded,
                      color: proton ? NyxModeColors.protonLavender : accent,
                    )
                  : CountryFlag(code: country, width: 36),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  p.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: NyxColors.text,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  [
                    if (country != null) countryName(l, country),
                    p.kind.label,
                    l.nyxTunnelSoon,
                  ].join(' · '),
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
          IconButton(
            tooltip: l.nyxDelete,
            icon: const Icon(
              Icons.delete_outline_rounded,
              color: NyxColors.muted,
            ),
            onPressed: onDelete,
          ),
        ],
      ),
    );
  }
}

/// The saved profiles the app shows: WireGuard only (an OpenVPN file saved
/// by an earlier version stays in the file but is not listed).
List<TunnelProfile> _wireguard(TunnelProfileStore store) => [
  for (final p in store.profiles)
    if (p.kind == ProfileKind.wireguard) p,
];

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
        bevel: provider.id == 'proton' ? 1 : 0,
        onTap: onTap,
        padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              provider.icon,
              color: provider.id == 'proton'
                  ? NyxModeColors.protonLavender
                  : provider.color,
              size: 26,
              shadows: [
                Shadow(
                  color: provider.color.withValues(alpha: 0.7),
                  blurRadius: 10,
                ),
              ],
            ),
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
