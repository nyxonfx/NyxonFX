import 'dart:async';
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
import 'signup_route.dart';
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
    this.openProton,
  });

  final PublicConfigStore configs;
  final TunnelProfileStore profiles;

  /// Shows the Firefox 50GB half of Home.
  final VoidCallback openFirefox;

  /// Shows the Proton VPN home (sign-up, its WireGuard files, connect).
  final VoidCallback? openProton;
}

final nyxProviders = <VpnProvider>[
  VpnProvider(
    id: 'firefox',
    name: 'Foxy Fast',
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
    open: (context, p) async {
      final open = p.openProton;
      if (open != null) {
        open();
      } else {
        await showImportProfile(context, p.profiles, source: 'proton');
      }
    },
  ),
];

String stageLabel(AppLocalizations l, ProviderStage s) => switch (s) {
  ProviderStage.works => l.nyxStageWorks,
  ProviderStage.importOnly => l.nyxStageImport,
  ProviderStage.comingSoon => l.nyxStageSoon,
};

/// A web page in the in-app browser (Android, macOS); elsewhere the
/// system's browser. The user fills the site's own forms themselves.
/// [links] are the service's other official addresses, offered when the
/// page does not load.
Future<void> openInAppBrowser(
  BuildContext context,
  String title,
  String url, {
  SignupGuide? guide,
  List<SignupLink> links = const [],
  Color? color,
}) async {
  if (!(Platform.isAndroid || Platform.isMacOS)) {
    await openLink(context, url);
    return;
  }
  await Navigator.of(context, rootNavigator: true).push<void>(
    MaterialPageRoute(
      builder: (_) => _WebPage(
        title: title,
        url: url,
        guide: guide,
        links: links,
        color: color,
      ),
    ),
  );
}

class _WebPage extends StatefulWidget {
  const _WebPage({
    required this.title,
    required this.url,
    this.guide,
    this.links = const [],
    this.color,
  });

  final String title;
  final String url;

  /// The sign-up guide its app bar offers.
  final SignupGuide? guide;
  final List<SignupLink> links;
  final Color? color;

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

  /// What opening the route is doing (shown over the empty page).
  SignupStep? _step;

  /// The page did not load in [signupLoadTimeout] or failed: the fallback
  /// panel, with the page's own error when it gave one.
  bool _failed = false;
  String _failDetail = '';
  String? _busy;
  Timer? _watch;
  late String _current = widget.url;

  @override
  void initState() {
    super.initState();
    _open();
  }

  Future<void> _open() async {
    if (Platform.isAndroid) {
      final address = await openSignupRoute(
        onStep: (s) {
          if (mounted) setState(() => _step = s);
        },
        alive: () => mounted,
      );
      if (address != null && await AndroidCore.setWebViewProxy(address)) {
        _proxied = true;
      } else {
        _direct = true;
      }
    }
    if (!mounted) return;
    setState(() {
      _step = SignupStep.loading;
      _view = wf.WebViewController()
        ..setJavaScriptMode(wf.JavaScriptMode.unrestricted)
        ..setNavigationDelegate(
          wf.NavigationDelegate(
            onPageFinished: (_) {
              _watch?.cancel();
              if (mounted) {
                setState(() {
                  _loading = false;
                  _step = null;
                });
              }
            },
            onWebResourceError: (e) {
              if (e.isForMainFrame ?? true) _fail(e.description);
            },
          ),
        );
    });
    _load(_current);
  }

  void _load(String url) {
    _current = url;
    _watch?.cancel();
    _watch = Timer(signupLoadTimeout, () => _fail(''));
    setState(() {
      _failed = false;
      _failDetail = '';
      _loading = true;
    });
    _view?.loadRequest(Uri.parse(url));
  }

  void _fail(String detail) {
    _watch?.cancel();
    if (!mounted) return;
    setState(() {
      _failed = true;
      _failDetail = detail;
      _loading = false;
      _step = null;
    });
  }

  /// The next fastest config that answers carries the page from now on.
  Future<void> _next() async {
    final l = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _busy = l.nyxSignupFindingNext);
    final address = await NyxSaverApi.signupProxyNext();
    if (!mounted) return;
    if (address != null && await AndroidCore.setWebViewProxy(address)) {
      _proxied = true;
      _direct = false;
      messenger.showSnackBar(SnackBar(content: Text(l.nyxSignupNextConfigOn)));
    } else {
      messenger.showSnackBar(SnackBar(content: Text(l.nyxSignupNoOtherConfig)));
    }
    if (!mounted) return;
    setState(() => _busy = null);
    _load(_current);
  }

  @override
  void dispose() {
    _watch?.cancel();
    if (_proxied) AndroidCore.setWebViewProxy(null).ignore();
    if (Platform.isAndroid) NyxSaverApi.signupProxyClose().ignore();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final view = _view;
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        actions: [
          if (widget.guide != null) SignupGuideButton(guide: widget.guide!),
          IconButton(
            tooltip: widget.url,
            icon: const Icon(Icons.open_in_browser_rounded),
            onPressed: () => openLink(context, _current),
          ),
        ],
      ),
      body: Column(
        children: [
          if (_direct)
            MaterialBanner(
              content: Text(l.nyxSignupDirect),
              leading: const Icon(Icons.info_outline_rounded),
              actions: const [SizedBox.shrink()],
            ),
          Expanded(
            child: Stack(
              children: [
                if (view != null && !_failed)
                  Positioned.fill(child: wf.WebViewWidget(controller: view)),
                if (_failed)
                  Positioned.fill(
                    child: SignupLoadFallback(
                      links: widget.links,
                      color: widget.color,
                      detail: _failDetail,
                      busy: _busy,
                      onNext: _next,
                      onRetry: () => _load(_current),
                      onOpen: (link) => _load(link.url),
                      onSystemBrowser: () => openLink(context, _current),
                    ),
                  ),
                if (_loading && !_failed)
                  const Positioned(
                    top: 0,
                    left: 0,
                    right: 0,
                    child: LinearProgressIndicator(),
                  ),
                if (_step != null && !_failed)
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.vpn_lock_rounded, size: 40),
                          const SizedBox(height: 12),
                          Text(
                            signupStepText(l, _step!),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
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

/// The free VPN sources: Foxy Fast (Firefox 50GB), public configs and
/// Proton VPN.
class ProvidersSection extends StatelessWidget {
  const ProvidersSection({super.key, required this.sources});

  final ProviderContext sources;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Builder(
      builder: (context) => Column(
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
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}

/// One source: its icon, name, what it does and how far it goes.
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
            Icon(
              provider.icon,
              color: provider.color,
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
