import 'dart:async';
import 'dart:io';

import 'package:material_ui/material_ui.dart';

import '../app_settings.dart';
import '../core/android_core.dart';
import '../core/core_controller.dart';
import '../l10n/app_localizations.dart';
import '../ui/about_page.dart';
import '../ui/accounts_page.dart';
import '../ui/announcement_panel.dart';
import '../ui/overview_page.dart';
import '../ui/servers_page.dart';
import '../ui/settings_page.dart';
import '../ui/welcome_page.dart';
import 'firefox_home.dart';
import 'nyx_app_icon.dart';
import 'nyx_settings_page.dart';
import 'nyx_marks.dart';
import 'nyx_mode_hub.dart';
import 'nyx_stage.dart';
import 'nyx_theme.dart';
import 'nyx_layout.dart';
import 'nyx_layout_home.dart';
import 'nyx_layout_widgets.dart';
import 'nyx_widgets.dart';
import 'onboarding.dart';
import 'public_configs.dart';
import 'remote_config.dart';
import 'public_configs_ui.dart';
import 'public_tunnel.dart';
import 'providers.dart';
import 'tunnel_profiles.dart';
import 'compat_test.dart';
import 'proton_home.dart';
import 'config_badges.dart';
import 'nyx_tools.dart';
import 'smart_portal.dart';
import 'themes_page.dart';

/// NyxonFX's phone layout: the splash, the first-run screens, then four
/// tabs (Home, Configs, Themes, Settings). Home has two halves: Public
/// Configs and Firefox 50GB (Arman VPN's engine).
class NyxShell extends StatefulWidget {
  const NyxShell({
    super.key,
    required this.core,
    required this.settings,
    this.banner,
    this.noCore,
  });

  final CoreController core;
  final AppSettings settings;

  /// Shown above the page when the core stopped answering.
  final Widget? banner;

  /// Shown in place of the home page's engine until the core answers.
  final Widget? noCore;

  @override
  State<NyxShell> createState() => _NyxShellState();
}

class _NyxShellState extends State<NyxShell> {
  /// The splash plays once per start of the app.
  static bool _splashDone = false;

  /// Auto-connect runs once per start of the app.
  static bool _autoConnected = false;

  int _tab = 0;

  /// The home page's mode: 0 Public Configs, 1 Firefox 50GB, 2 Proton VPN
  /// (the mode hub).
  int _mode = 1;
  PublicConfigStore? _store;
  TunnelProfileStore? _profiles;

  /// The mode that is connected (0 public, 1 Firefox, 2 Proton: a
  /// WireGuard file on the public engine), or null: while one
  /// is, Home shows only that mode, without the mode switch.
  final _connectedMode = ValueNotifier<int?>(null);

  void _syncConnected() {
    final public = PublicEngine.instance.status;
    final int? mode = public.connected || public.starting
        ? (public.uri.startsWith('wg://') ? 2 : 0)
        : (widget.core.status?.proxyOn ?? false)
        ? 1
        : null;
    if (_connectedMode.value != mode) _connectedMode.value = mode;
  }

  /// Settings › Auto-update: subscriptions are fetched again on this timer
  /// while the app runs (in the foreground or the background with its
  /// process alive); there is no background job when Android stops it.
  Timer? _updates;
  int _updatesEvery = -1;

  void _scheduleUpdates() {
    final minutes = NyxPrefs.instance.autoUpdateMinutes;
    if (minutes == _updatesEvery) return;
    _updatesEvery = minutes;
    _updates?.cancel();
    _updates = null;
    if (minutes <= 0) return;
    _updates = Timer.periodic(Duration(minutes: minutes), (_) {
      final store = _store;
      if (store == null || store.subscriptions.isEmpty) return;
      if (store.updating.isNotEmpty) return;
      // Failures (offline) wait for the next tick.
      store.updateAll().then((_) {}, onError: (Object _) {});
    });
  }

  @override
  void initState() {
    super.initState();
    AndroidCore.homeRequests.addListener(_openHome);
    widget.core.addListener(_maybeAutoConnect);
    widget.core.addListener(_syncConnected);
    PublicEngine.instance.addListener(_syncConnected);
    RemoteConfig.instance.addListener(_remoteNotice);
    RemoteConfig.instance.addListener(_remotePublic);
    // The wallpaper's color for Themes › Dynamic color (Android 12+).
    NyxDynamic.load();
    _loadStore();
  }

  Future<void> _loadStore() async {
    final dir =
        widget.settings.file?.parent.path ??
        widget.core.status?.dataDir ??
        Directory.systemTemp.path;
    // The saved files are read side by side, not one after another.
    final (store, profiles, _, _, _) = await (
      PublicConfigStore.load(dir),
      TunnelProfileStore.load(dir),
      VipUnlock.instance.load(dir),
      NyxPrefs.instance.load(dir),
      CompatTester.instance.load(dir),
    ).wait;
    // A launcher icon that left the picker becomes the NX shield.
    unawaited(migrateAppIcon());
    // The compatibility test's automatic runs (off unless chosen).
    CompatTester.instance.start();
    // The remote config: values apply silently; a notice shows once. It
    // waits a moment so the first screen draws before the network work.
    unawaited(
      Future<void>.delayed(
        const Duration(seconds: 2),
        () => RemoteConfig.instance.start(dir),
      ),
    );
    store.pingTimeout = Duration(milliseconds: NyxPrefs.instance.timeoutMs);
    NyxPrefs.instance.addListener(_scheduleUpdates);
    // Public configs: the saved list at once, a fresh one in the
    // background when it is old or empty; the user's own configs that
    // were never tested are tested, so the list sorts fastest first.
    unawaited(PublicEngine.instance.warmUp());
    // Settings › Connection › Rotate exit (off unless chosen).
    ExitRotator.instance.start();
    if (store.configs.isNotEmpty &&
        store.configs.length <= 300 &&
        store.configs.any((c) => c.pingMs == null)) {
      unawaited(
        Future<void>.delayed(
          const Duration(seconds: 3),
          () => store.pingAll(),
        ).catchError((Object _) {}),
      );
    }
    if (!mounted) return;
    setState(() {
      _store = store;
      _profiles = profiles;
      _scheduleUpdates();
      // Someone with configs and no Firefox account starts on them.
      if (store.configs.isNotEmpty &&
          (widget.core.accounts?.accounts ?? const []).isEmpty) {
        _mode = 0;
      }
    });
  }

  void _openHome() => setState(() => _tab = 0);

  /// A major update, an announcement or maintenance from the remote
  /// config, once the app is past its first screens.
  void _remoteNotice() {
    if (!_splashDone || !widget.settings.nyxOnboarded) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) unawaited(showRemoteNotice(context));
    });
  }

  /// The remote config's public-engine values, as defaults for the
  /// settings the user has not changed.
  void _remotePublic() => unawaited(syncRemotePublicDefaults());

  /// Settings › Auto-connect: the Firefox engine connects once when the
  /// app starts, after the first-run screens.
  void _maybeAutoConnect() {
    final status = widget.core.status;
    if (_autoConnected || status == null) return;
    if (!widget.settings.nyxOnboarded || widget.settings.firstRun) return;
    _autoConnected = true;
    if (widget.settings.autoConnect && !status.proxyOn) {
      widget.core.setOn(true).catchError((Object _) {});
    }
  }

  @override
  void dispose() {
    AndroidCore.homeRequests.removeListener(_openHome);
    widget.core.removeListener(_maybeAutoConnect);
    widget.core.removeListener(_syncConnected);
    PublicEngine.instance.removeListener(_syncConnected);
    _connectedMode.dispose();
    RemoteConfig.instance.removeListener(_remoteNotice);
    RemoteConfig.instance.removeListener(_remotePublic);
    _store?.dispose();
    _profiles?.dispose();
    _updates?.cancel();
    NyxPrefs.instance.removeListener(_scheduleUpdates);
    super.dispose();
  }

  void _push(String title, Widget Function() page) =>
      Navigator.of(context).push(NyxPage.route(title, page));

  /// An upstream page that follows the core.
  Widget Function() _live(Widget Function() page) =>
      () => ListenableBuilder(
        listenable: widget.core,
        builder: (context, _) => page(),
      );

  void _openAccounts() => _push(
    AppLocalizations.of(context).navAccounts,
    _live(() => AccountsPage(core: widget.core, settings: widget.settings)),
  );

  void _openServers() => _push(
    AppLocalizations.of(context).navServers,
    _live(() => ServersPage(core: widget.core, settings: widget.settings)),
  );

  void _openSection(SettingsSection section, String title) => _push(
    title,
    _live(
      () => SettingsPage(
        core: widget.core,
        settings: widget.settings,
        section: section,
      ),
    ),
  );

  void _openClassic() {
    final l = AppLocalizations.of(context);
    _push(
      l.nyxClassicDashboard,
      _live(
        () => OverviewPage(
          core: widget.core,
          settings: widget.settings,
          phone: true,
          onOpenServers: _openServers,
          onOpenAccounts: _openAccounts,
          onOpenConnection: () =>
              _openSection(SettingsSection.connection, l.sectionConnection),
          onOpenUpstreamProxy: () =>
              _openSection(SettingsSection.upstreamProxy, l.upstreamProxy),
          onOpenWarp: () => _openSection(SettingsSection.warp, l.warp),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final settings = widget.settings;
    if (!_splashDone) {
      return NyxSplash(
        onDone: () {
          setState(() => _splashDone = true);
          _remoteNotice();
        },
      );
    }
    if (!settings.nyxOnboarded) return NyxRulesPage(settings: settings);
    if (settings.firstRun && widget.core.status != null) {
      // Arman VPN's own first run: the country whose sites go directly.
      return ListenableBuilder(
        listenable: widget.core,
        builder: (context, _) =>
            WelcomePage(core: widget.core, settings: settings),
      );
    }
    final l = AppLocalizations.of(context);
    final store = _store;
    final pages = [
      (Icons.home_rounded, l.navHome),
      (Icons.dns_rounded, l.nyxConfigs),
      (Icons.palette_rounded, l.nyxThemes),
      (Icons.settings_rounded, l.navSettings),
    ];
    Widget titled(String title, Widget child) => Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(14, 8, 14, 8),
          child: NyxHeader(title: title),
        ),
        Expanded(child: child),
      ],
    );
    final Widget page;
    if (store == null) {
      page = const Center(child: CircularProgressIndicator());
    } else {
      page = switch (_tab) {
        1 => titled(
          l.nyxConfigs,
          ConfigsPage(
            store: store,
            header: _profiles == null
                ? null
                : ProvidersSection(
                    sources: ProviderContext(
                      configs: store,
                      profiles: _profiles!,
                      openFirefox: () => setState(() {
                        _tab = 0;
                        _mode = 1;
                      }),
                      openProton: () => setState(() {
                        _tab = 0;
                        _mode = 2;
                      }),
                    ),
                  ),
          ),
        ),
        2 => titled(l.nyxThemes, ThemesPage(settings: settings)),
        3 => titled(
          l.navSettings,
          ListenableBuilder(
            listenable: widget.core,
            builder: (context, _) => NyxSettingsPage(
              core: widget.core,
              settings: settings,
              store: store,
              onOpenClassic: _openClassic,
            ),
          ),
        ),
        _ => _home(context, store),
      };
    }
    return PopScope(
      canPop: _tab == 0,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) setState(() => _tab = 0);
      },
      child: Scaffold(
        backgroundColor: Colors.transparent,
        extendBody: true,
        body: NyxBackground(
          child: SafeArea(
            bottom: false,
            child: AnnouncementOverlay(
              settings: settings,
              onOpenUpdates: () =>
                  _push(l.checkUpdates, () => AboutPage(core: widget.core)),
              child: Column(
                children: [
                  ?widget.banner,
                  Expanded(child: page),
                ],
              ),
            ),
          ),
        ),
        bottomNavigationBar: NyxModeTint(
          firefox: _tab == 0 && _mode != 0,
          tintColor: _mode == 2
              ? NyxModeColors.proton
              : NyxModeColors.firefoxViolet,
          washColor: _mode == 2
              ? NyxModeColors.protonLavender
              : NyxModeColors.firefox,
          wash: false,
          child: NyxNavBar(
            tiles: _tab == 0 && _mode == 1,
            index: _tab,
            items: pages,
            onTap: (i) => setState(() => _tab = i),
          ),
        ),
      ),
    );
  }

  Widget _home(BuildContext context, PublicConfigStore store) =>
      ValueListenableBuilder<int?>(
        valueListenable: _connectedMode,
        builder: (context, connected, _) => _homeFor(context, store, connected),
      );

  Widget _homeFor(
    BuildContext context,
    PublicConfigStore store,
    int? connected,
  ) => NyxHomeView(
    core: widget.core,
    settings: widget.settings,
    store: store,
    profiles: _profiles,
    mode: _mode,
    connected: connected,
    noCore: widget.noCore,
    onMode: (m) {
      if (mounted) setState(() => _mode = m);
    },
    onOpenConfigs: () => setState(() => _tab = 1),
    onOpenAccounts: _openAccounts,
    onOpenServers: _openServers,
  );
}

/// Home (NyxShell's first tab): the header, the mode switch (or a
/// designed layout's tabs) and the chosen mode's half. While a mode is
/// connected ([connected]) it shows only that mode's status, server, speed
/// and list: the mode switch and what cannot change while connected are
/// hidden.
class NyxHomeView extends StatelessWidget {
  const NyxHomeView({
    super.key,
    required this.core,
    required this.settings,
    required this.store,
    required this.profiles,
    required this.mode,
    required this.connected,
    required this.onMode,
    required this.onOpenConfigs,
    required this.onOpenAccounts,
    required this.onOpenServers,
    this.noCore,
  });

  final CoreController core;
  final AppSettings settings;
  final PublicConfigStore store;
  final TunnelProfileStore? profiles;

  /// The chosen mode: 0 Public Configs, 1 Firefox 50GB, 2 Proton VPN.
  final int mode;
  final int? connected;
  final ValueChanged<int> onMode;
  final VoidCallback onOpenConfigs;
  final VoidCallback onOpenAccounts;
  final VoidCallback onOpenServers;
  final Widget? noCore;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final mode = connected ?? this.mode;
    final look = NyxScope.of(context).look;
    final designed = layoutHome(look);
    Widget smart() => ListenableBuilder(
      listenable: SmartPortal.instance,
      builder: (context, _) {
        final smart = SmartPortal.instance;
        return NyxButton(
          filled: true,
          icon: Icons.auto_awesome_rounded,
          label: smartStepLabel(l, smart.step),
          onPressed: smart.busy
              ? null
              : () => runSmartActivate(
                  context,
                  core: core,
                  store: store,
                  onMode: (m) {
                    onMode(m);
                  },
                ),
        );
      },
    );
    void openConfigs() => onOpenConfigs();
    // Only the Firefox half follows the core's polls (every 2 s): the
    // header, the mode switch and the public half are not rebuilt by them.
    return RepaintBoundary(
      child: NyxModeTint(
        firefox: mode != 0,
        tintColor: mode == 2
            ? NyxModeColors.proton
            : NyxModeColors.firefoxViolet,
        washColor: mode == 2
            ? NyxModeColors.protonLavender
            : NyxModeColors.firefox,
        child: ListView(
          padding: EdgeInsets.fromLTRB(
            designed ? 16 : 14,
            8,
            designed ? 16 : 14,
            120,
          ),
          children: [
            NyxHeader(
              leading: designed
                  ? IconButton(
                      tooltip: l.nyxConfigs,
                      onPressed: openConfigs,
                      icon: Icon(
                        Icons.grid_view_rounded,
                        color: NyxColors.text,
                      ),
                    )
                  : null,
              trailing: NyxLanguageSwitch(settings: settings),
            ),
            SizedBox(height: designed ? 6 : 16),
            if (designed && connected == null)
              NyxLayoutModeTabs(
                index: mode,
                items: [
                  (Icons.hub_rounded, l.nyxPublicConfigs),
                  (Icons.bolt_rounded, l.nyxFirefox50),
                  (Icons.shield_moon_rounded, 'Proton VPN'),
                ],
                onChanged: (i) => onMode(i),
              ),
            if (!designed && connected == null) ...[
              smart(),
              const SizedBox(height: 12),
              NyxModeHub(
                index: mode,
                modes: [
                  NyxHubMode(
                    Icons.hub_rounded,
                    l.nyxPublicConfigs,
                    NyxScope.of(context).look.accent,
                    art: (size, selected) => NyxNXMark(
                      size: size,
                      color: selected
                          ? const Color(0xFF0B2A3A)
                          : NyxScope.of(context).look.accent,
                    ),
                  ),
                  NyxHubMode(
                    Icons.local_fire_department_rounded,
                    l.nyxFirefox50,
                    NyxModeColors.firefox,
                    art: (size, _) => NyxFoxGlobeMark(size: size * 1.1),
                  ),
                  const NyxHubMode(
                    Icons.shield_moon_rounded,
                    'Proton VPN',
                    NyxModeColors.proton,
                  ),
                ],
                onChanged: (i) => onMode(i),
              ),
              const SizedBox(height: 10),
            ],
            NyxHomeSlot(
              smart: designed && connected == null ? smart() : null,
              onOpenConfigs: designed ? openConfigs : null,
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 250),
                child: mode == 0
                    ? PublicHome(
                        key: const ValueKey('public'),
                        store: store,
                        onOpenConfigs: onOpenConfigs,
                      )
                    : mode == 2
                    ? (profiles == null
                          ? const SizedBox(
                              key: ValueKey('proton-loading'),
                              height: 320,
                              child: Center(child: CircularProgressIndicator()),
                            )
                          : _ModeLook(
                              key: const ValueKey('proton'),
                              child: ProtonHome(profiles: profiles!),
                            ))
                    : noCore != null
                    ? SizedBox(
                        key: const ValueKey('nocore'),
                        height: 320,
                        child: noCore,
                      )
                    : ListenableBuilder(
                        key: const ValueKey('firefox'),
                        listenable: core,
                        builder: (context, _) => _ModeLook(
                          child: FirefoxHome(
                            core: core,
                            settings: settings,
                            onOpenAccounts: onOpenAccounts,
                            onOpenServers: onOpenServers,
                          ),
                        ),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The 3D bar at the bottom: one tilted glass tile per tab on a glass
/// base, the chosen one lit in the accent.
class NyxNavBar extends StatelessWidget {
  const NyxNavBar({
    super.key,
    required this.index,
    required this.items,
    required this.onTap,
    this.tiles = false,
  });

  final int index;
  final List<(IconData, String)> items;
  final ValueChanged<int> onTap;

  /// One tilted tile per tab (the Firefox home); otherwise one glass bar
  /// with the tabs between thin dividers, the chosen one lit and underlined.
  final bool tiles;

  @override
  Widget build(BuildContext context) {
    final accent = NyxScope.of(context).accent;
    final look = NyxScope.of(context).look;
    final spec = look.spec;
    if (!spec.layout.isClassic) {
      return LayoutNavBar(
        spec: spec,
        look: look,
        index: index,
        items: items,
        onTap: onTap,
      );
    }
    if (!tiles) return _bar(context, accent);
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(10, 0, 10, 8),
        child: NyxGlass(
          skew: -0.02,
          tilt: false,
          glow: 0.45,
          radius: 20,
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 5),
          child: Row(
            children: [
              for (var i = 0; i < items.length; i++)
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 3),
                    child: Semantics(
                      selected: i == index,
                      button: true,
                      label: items[i].$2,
                      excludeSemantics: true,
                      child: _NavTile(
                        icon: items[i].$1,
                        label: items[i].$2,
                        on: i == index,
                        accent: accent,
                        onTap: () => onTap(i),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

extension on NyxNavBar {
  Widget _bar(BuildContext context, Color accent) => SafeArea(
    top: false,
    child: Padding(
      padding: const EdgeInsets.fromLTRB(10, 0, 10, 8),
      child: NyxGlass(
        skew: 0,
        glow: 0.6,
        bevel: 0.7,
        radius: 24,
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
        child: Row(
          children: [
            for (var i = 0; i < items.length; i++) ...[
              if (i > 0)
                Container(
                  width: 1,
                  height: 30,
                  color: accent.withValues(alpha: 0.18),
                ),
              Expanded(
                child: Semantics(
                  selected: i == index,
                  button: true,
                  label: items[i].$2,
                  excludeSemantics: true,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(14),
                    onTap: () => onTap(i),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            items[i].$1,
                            size: 25,
                            color: i == index ? accent : NyxColors.text,
                            shadows: [
                              if (i == index)
                                Shadow(color: accent, blurRadius: 12),
                            ],
                          ),
                          const SizedBox(height: 3),
                          Text(
                            items[i].$2,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 12,
                              color: i == index ? accent : NyxColors.text,
                            ),
                          ),
                          const SizedBox(height: 4),
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 220),
                            height: 3,
                            width: i == index ? 34 : 0,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(2),
                              color: accent,
                              boxShadow: [
                                BoxShadow(color: accent, blurRadius: 8),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    ),
  );
}

class _NavTile extends StatelessWidget {
  const _NavTile({
    required this.icon,
    required this.label,
    required this.on,
    required this.accent,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool on;
  final Color accent;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = on ? Colors.white : NyxColors.muted;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 260),
      curve: Curves.easeOutCubic,
      transform: Matrix4.skewX(-0.12),
      transformAlignment: Alignment.center,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: on
              ? [accent.withValues(alpha: 0.55), accent.withValues(alpha: 0.22)]
              : [
                  Colors.white.withValues(alpha: 0.07),
                  Colors.white.withValues(alpha: 0.02),
                ],
        ),
        border: Border.all(
          color: on
              ? Color.lerp(accent, Colors.white, 0.3)!
              : Colors.white.withValues(alpha: 0.12),
          width: on ? 1.4 : 1,
        ),
        boxShadow: [
          if (on)
            BoxShadow(
              color: accent.withValues(alpha: 0.55),
              blurRadius: 14,
              spreadRadius: -2,
            ),
          const BoxShadow(
            color: Color(0x66000000),
            offset: Offset(0, 4),
            blurRadius: 6,
            spreadRadius: -2,
          ),
        ],
      ),
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: onTap,
          child: Transform(
            alignment: Alignment.center,
            transform: Matrix4.skewX(0.12),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 7),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    icon,
                    color: color,
                    shadows: on
                        ? [Shadow(color: accent, blurRadius: 12)]
                        : null,
                  ),
                  const SizedBox(height: 2),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      label,
                      maxLines: 1,
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w600,
                        color: color,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Firefox 50 GB and Proton VPN wear their own look, charcoal with electric
/// teal (the NX Teal design), so they read apart from Public Configs, which
/// keeps the chosen layout (Neon Glass by default). The user's other
/// settings (text size, effects) carry over.
class _ModeLook extends StatelessWidget {
  const _ModeLook({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final look = NyxScope.of(context).look;
    return NyxScope(
      look: look.withLayout(NyxLayout.classic).withStyle(NyxStyle.nxTeal),
      child: child,
    );
  }
}
