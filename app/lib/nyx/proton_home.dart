import 'dart:async';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import '../ui/format.dart';
import 'email_request.dart';
import 'email_request_ui.dart';
import 'nyx_warp_portal.dart';
import 'nyx_saver.dart';
import 'nyx_signup_guide.dart';
import 'nyx_layout_home.dart';
import 'nyx_stage.dart';
import 'nyx_theme.dart';
import 'nyx_widgets.dart';
import 'providers.dart';
import 'public_configs_ui.dart';
import 'public_tunnel.dart';
import 'signup_route.dart';
import 'tunnel_profiles.dart';

/// The Proton VPN home: Proton's free plan is signed up for in the in-app
/// browser (through the core's sign-up proxy, core/mobile/signup_proxy.go),
/// and the WireGuard files downloaded from Proton's account page run on the
/// public configs engine's sing-box WireGuard endpoint (core/internal/
/// publicbox/wireguard.go), in Proton's purple, laid out like the Firefox
/// home.
class ProtonHome extends StatefulWidget {
  const ProtonHome({super.key, required this.profiles});

  final TunnelProfileStore profiles;

  @override
  State<ProtonHome> createState() => _ProtonHomeState();
}

class _ProtonHomeState extends State<ProtonHome> {
  /// The chosen file, by id (the first one when unset).
  static String? _chosenId;
  bool? _supported;

  @override
  void initState() {
    super.initState();
    if (Platform.isAndroid) {
      NyxSaverApi.wireGuardSupported().then((v) {
        if (mounted) setState(() => _supported = v);
      });
    } else {
      _supported = false;
    }
  }

  List<TunnelProfile> get _files => [
    for (final p in widget.profiles.profiles)
      if (p.kind == ProfileKind.wireguard) p,
  ];

  TunnelProfile? get _chosen {
    final files = _files;
    if (files.isEmpty) return null;
    return files.where((p) => p.id == _chosenId).firstOrNull ?? files.first;
  }

  Future<void> _tap(BuildContext context) async {
    final l = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final engine = PublicEngine.instance;
    final st = engine.status;
    if (st.uri.startsWith('wg://') && (st.connected || st.starting)) {
      await engine.disconnect();
      return;
    }
    final chosen = _chosen;
    if (chosen == null) {
      await showImportProfile(context, widget.profiles, source: 'proton');
      return;
    }
    if (_supported != true) {
      messenger.showSnackBar(SnackBar(content: Text(l.nyxWgNotInBuild)));
      return;
    }
    final String? link;
    try {
      link = await NyxSaverApi.wireGuardLink(chosen.text, chosen.name);
    } on PlatformException catch (e) {
      messenger.showSnackBar(
        SnackBar(content: Text(l.nyxPublicStartFailed(e.message ?? e.code))),
      );
      return;
    }
    if (link == null || !context.mounted) return;
    await runPublicConnect(context, () => engine.connectUri(link!));
  }

  Future<void> _choose(BuildContext context, TunnelProfile p) async {
    setState(() => _chosenId = p.id);
    final st = PublicEngine.instance.status;
    if (st.connected && st.uri.startsWith('wg://')) await _tap(context);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final engine = PublicEngine.instance;
    return ListenableBuilder(
      listenable: Listenable.merge([widget.profiles, engine]),
      builder: (context, _) {
        final st = engine.status;
        final mine = st.uri.startsWith('wg://');
        final connected = mine && st.connected;
        final busy = mine && (engine.busy || st.starting);
        final chosen = _chosen;
        final files = _files;
        final designed = layoutHome(NyxScope.of(context).look);
        // In a designed layout (Dynamic Aurora, Northern Green, on this
        // home) Proton's purple gives way to the layout's own colors.
        final (purple, lavender) = _modeColors(context);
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
                status: connected
                    ? l.nyxPublicConnected
                    : busy
                    ? l.nyxConnecting
                    : chosen == null
                    ? l.nyxWgNoFile
                    : l.nyxNotConnected,
                since: connected ? engine.connectedSince : null,
                place: st.country.isNotEmpty ? st.country : null,
                downRate: connected ? engine.downRate : null,
                upRate: connected ? engine.upRate : null,
                pingMs: connected ? st.delayMs : null,
                footer: mine && !connected && !busy && st.error.isNotEmpty
                    ? Padding(
                        padding: const EdgeInsets.only(top: 6),
                        child: Text(
                          l.nyxPublicStartFailed(st.error),
                          textAlign: TextAlign.center,
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(color: NyxColors.bad),
                        ),
                      )
                    : _supported == false
                    ? Padding(
                        padding: const EdgeInsets.only(top: 6),
                        child: Text(
                          l.nyxWgNotInBuild,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: NyxColors.muted,
                            fontSize: 12.5,
                          ),
                        ),
                      )
                    : null,
              )
            else
              NyxStage(
                glow: connected ? null : purple,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      connected
                          ? l.nyxPublicConnected
                          : busy
                          ? l.nyxConnecting
                          : chosen == null
                          ? l.nyxWgNoFile
                          : l.nyxNotConnected,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.w700,
                        color: NyxColors.text,
                        shadows: [
                          Shadow(
                            color: (connected ? NyxColors.good : purple)
                                .withValues(alpha: 0.8),
                            blurRadius: 16,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),
                    Center(
                      child: NyxWarpPortal(
                        on: connected,
                        busy: busy,
                        size: 200,
                        accent: purple,
                        glow: NyxModeColors.protonLavender,
                        semanticLabel: connected
                            ? l.nyxDisconnect
                            : l.nyxConnect,
                        onTap: () => _tap(context),
                      ),
                    ),
                    if (chosen != null) ...[
                      const SizedBox(height: 6),
                      NyxLocationLine(
                        text: ltr(
                          [
                            chosen.name,
                            if (connected && st.delayMs > 0)
                              l.nyxMs(st.delayMs),
                          ].join('  ·  '),
                        ),
                        color: connected ? NyxColors.good : NyxColors.muted,
                      ),
                    ],
                    if (mine && !connected && !busy && st.error.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: 6),
                        child: Text(
                          l.nyxPublicStartFailed(st.error),
                          textAlign: TextAlign.center,
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(color: NyxColors.bad),
                        ),
                      ),
                    if (_supported == false)
                      Padding(
                        padding: const EdgeInsets.only(top: 6),
                        child: Text(
                          l.nyxWgNotInBuild,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: NyxColors.muted,
                            fontSize: 12.5,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            const SizedBox(height: 12),
            for (final p in files)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: NyxGlass(
                  skew: -0.04,
                  selected: false,
                  color: p.id == chosen?.id ? purple : lavender,
                  glow: p.id == chosen?.id ? 0.9 : 0.3,
                  bevel: p.id == chosen?.id ? 0.8 : 0,
                  padding: const EdgeInsets.fromLTRB(14, 10, 8, 10),
                  onTap: () => _choose(context, p),
                  child: Row(
                    children: [
                      Icon(
                        p.source == 'proton'
                            ? Icons.shield_moon_rounded
                            : Icons.vpn_key_rounded,
                        color: lavender,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              p.name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                color: NyxColors.text,
                              ),
                            ),
                            Text(
                              ltr('WireGuard · ${p.host}:${p.port}'),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: NyxColors.muted,
                                fontSize: 12.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        tooltip: MaterialLocalizations.of(context)
                            .deleteButtonTooltip,
                        icon: Icon(
                          Icons.delete_outline_rounded,
                          color: NyxColors.muted,
                        ),
                        onPressed: () => widget.profiles.remove(p),
                      ),
                    ],
                  ),
                ),
              ),
            NyxButton(
              filled: true,
              color: purple,
              icon: Icons.file_open_outlined,
              label: l.nyxWgImport,
              onPressed: () =>
                  showImportProfile(context, widget.profiles, source: 'proton'),
            ),
            const SizedBox(height: 10),
            _SignupRow(
              name: 'Proton VPN',
              icon: Icons.shield_moon_rounded,
              guide: SignupGuide.proton,
              signup: protonSignupUrl,
              config: protonDownloadsUrl,
            ),
            const SizedBox(height: 10),
            // Support makes the account's email when Proton's page cannot
            // be reached.
            EmailRequestCard(
              service: EmailRequestService.proton,
              color: purple,
            ),
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(
                l.nyxWgOpensInApp,
                textAlign: TextAlign.center,
                style: TextStyle(color: NyxColors.muted, fontSize: 12.5),
              ),
            ),
          ],
        );
      },
    );
  }
}

/// A service's sign-up and config pages, in the in-app browser, and its
/// guide.
class _SignupRow extends StatelessWidget {
  const _SignupRow({
    required this.name,
    required this.icon,
    required this.guide,
    required this.signup,
    required this.config,
  });

  final String name;
  final IconData icon;
  final SignupGuide guide;
  final String signup;
  final String config;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final (purple, lavender) = _modeColors(context);
    return NyxGlass(
      skew: -0.04,
      color: lavender,
      glow: 0.35,
      padding: const EdgeInsets.fromLTRB(12, 8, 6, 8),
      child: Row(
        children: [
          Icon(icon, color: lavender),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              name,
              style: TextStyle(
                fontWeight: FontWeight.w700,
                color: NyxColors.text,
              ),
            ),
          ),
          TextButton(
            onPressed: () => openInAppBrowser(
              context,
              name,
              signup,
              guide: guide,
              links: protonSignupLinks,
              color: purple,
            ),
            child: Text(l.nyxWgSignUp),
          ),
          TextButton(
            onPressed: () => openInAppBrowser(
              context,
              name,
              config,
              guide: guide,
              links: protonSignupLinks,
              color: purple,
            ),
            child: Text(l.nyxWgGetConfig),
          ),
          SignupGuideButton(guide: guide),
        ],
      ),
    );
  }
}

/// The Proton home's two colors, purple and lavender; a designed layout's
/// accent and partner in their place (Northern Green's green and teal).
(Color, Color) _modeColors(BuildContext context) {
  final spec = NyxScope.of(context).look.spec;
  return spec.layout.isClassic
      ? (NyxModeColors.proton, NyxModeColors.protonLavender)
      : (spec.accent, spec.partner);
}
