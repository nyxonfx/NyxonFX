import 'dart:io';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../app_info.dart';
import '../app_settings.dart';
import '../core/android_core.dart';
import '../core/core_controller.dart';
import '../l10n/app_localizations.dart';
import '../ui/about_page.dart';
import '../ui/accounts_page.dart';
import '../ui/bypass_apps_page.dart';
import '../ui/format.dart';
import '../ui/logs_page.dart';
import '../ui/mobile_shell.dart';
import '../ui/reset_settings.dart';
import '../ui/servers_page.dart';
import '../ui/settings_page.dart';
import '../ui/widgets.dart';
import 'about_card.dart';
import 'connection_doctor.dart';
import 'edge_panel.dart';
import 'nyx_accordion.dart';
import 'nyx_app_icon.dart';
import 'nyx_platform.dart';
import 'nyx_safety.dart';
import 'nyx_settings_overview.dart';
import 'public_tunnel.dart';
import 'nyx_tools.dart';
import 'nyx_saver.dart';
import 'nyx_theme.dart';
import 'nyx_widgets.dart';
import 'public_configs.dart';
import 'public_configs_ui.dart';
import 'support_page.dart';
import 'themes_page.dart';

/// NyxonFX's Settings in sections that open and close (accordions): the
/// connection, security, network, anti-filter, servers, appearance, tools,
/// data, and about. It
/// opens the upstream settings' own sections for what they already do
/// (DNS, routing, the connection), so nothing there is done twice.
class NyxSettingsPage extends StatefulWidget {
  const NyxSettingsPage({
    super.key,
    required this.core,
    required this.settings,
    required this.store,
    this.onOpenClassic,
  });

  final CoreController core;
  final AppSettings settings;
  final PublicConfigStore store;

  /// Opens the classic dashboard (WARP, the exit, the connection test):
  /// Settings › Advanced, no longer on Home.
  final VoidCallback? onOpenClassic;

  /// Shows the Android-only rows elsewhere (previews and tests).
  @visibleForTesting
  static bool debugAndroid = false;

  @override
  State<NyxSettingsPage> createState() => _NyxSettingsPageState();
}

class _NyxSettingsPageState extends State<NyxSettingsPage> {
  int? _mtu;
  bool _iran = false;
  bool _iranBusy = false;

  @override
  void initState() {
    super.initState();
    _loadMtu();
  }

  Future<void> _loadMtu() async {
    try {
      final config = await widget.core.settings();
      final tun = config['tun'];
      final mtu = tun is Map<String, Object?> ? tun['mtu'] : null;
      final routing = config['routing'];
      final iran =
          routing is Map<String, Object?> &&
          routing['enabled'] == true &&
          routing['region'] == 'ir';
      if (mounted) {
        setState(() {
          _mtu = mtu is num ? mtu.toInt() : 0;
          _iran = iran;
        });
      }
    } on Exception {
      // The core is not there yet; the row shows the default.
    }
  }

  /// Settings at a glance: shortcut rails on both sides and the grouped
  /// cards Connection, App, Data and About.
  Widget _overview(AppLocalizations l, bool android) {
    final core = widget.core;
    final settings = widget.settings;
    final fa = Localizations.localeOf(context).languageCode == 'fa';
    final left = <NyxRailItem>[
      NyxRailItem(
        Icons.dns_rounded,
        l.navServers,
        () => _push(
          l.navServers,
          () => ListenableBuilder(
            listenable: core,
            builder: (context, _) =>
                ServersPage(core: core, settings: settings),
          ),
        ),
      ),
      NyxRailItem(
        Icons.monitor_heart_outlined,
        l.nyxRailDoctor,
        () => _openDoctor(l),
      ),
      NyxRailItem(
        Icons.receipt_long_rounded,
        l.navLogs,
        () => _push(l.navLogs, () => LogsPage(core: core)),
      ),
      NyxRailItem(
        Icons.share_rounded,
        l.nyxRailShare,
        widget.store.configs.isEmpty
            ? null
            : () => exportConfigs(context, widget.store),
      ),
    ];
    final right = <NyxRailItem>[
      NyxRailItem(
        Icons.bolt_rounded,
        l.nyxRailAuto,
        () => runPublicConnect(context, PublicEngine.instance.connectAuto),
      ),
      if (android)
        NyxRailItem(
          Icons.language_rounded,
          l.nyxRailProtocol,
          _pickConnectionType,
          value: _typeShort(l),
        ),
      NyxRailItem(
        Icons.palette_rounded,
        l.nyxRailTheme,
        () => _push(l.nyxThemes, () => ThemesPage(settings: settings)),
        value: presetName(l, settings.look.presetValue),
      ),
    ];
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          NyxRail(items: left),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              children: [
                NyxGroupCard(
                  title: l.nyxGroupConnection,
                  children: [
                    NyxCardRow(
                      icon: Icons.speed_rounded,
                      title: l.nyxAutoConnect,
                      toggle: settings.autoConnect,
                      onToggle: (v) => settings.update(autoConnect: v),
                    ),
                    if (android)
                      NyxCardRow(
                        icon: Icons.gpp_good_outlined,
                        title: l.nyxKillSwitch,
                        onTap: NyxPlatform.openVpnSettings,
                      ),
                    if (android)
                      NyxCardRow(
                        icon: Icons.apps_rounded,
                        title: l.nyxSplitTunnel,
                        onTap: () => _push(
                          l.nyxSplitTunnel,
                          () => const BypassAppsPage(),
                        ),
                      ),
                    NyxCardRow(
                      icon: Icons.memory_rounded,
                      title: l.nyxCore,
                      value: 'sing-box / Firefox',
                      onTap: () => _section(
                        SettingsSection.connection,
                        l.sectionConnection,
                      ),
                    ),
                    NyxCardRow(
                      icon: Icons.dns_outlined,
                      title: l.nyxCustomDns,
                      onTap: () => _section(SettingsSection.dns, l.sectionDns),
                    ),
                    NyxCardRow(
                      icon: Icons.straighten_rounded,
                      title: l.tunMtu,
                      onTap: _editMtu,
                    ),
                  ],
                ),
                NyxGroupCard(
                  title: l.nyxGroupApp,
                  children: [
                    NyxCardRow(
                      icon: Icons.translate_rounded,
                      title: l.language,
                      value: fa ? 'فارسی' : 'English',
                      onTap: () => settings.update(language: fa ? 'en' : 'fa'),
                    ),
                    NyxCardRow(
                      icon: Icons.palette_outlined,
                      title: l.nyxThemes,
                      onTap: () => _push(
                        l.nyxThemes,
                        () => ThemesPage(settings: settings),
                      ),
                    ),
                    if (android)
                      NyxCardRow(
                        icon: Icons.view_sidebar_outlined,
                        title: l.nyxEdgePanelShortcut,
                        onTap: () => _push(
                          l.nyxEdgePanelShortcut,
                          () => EdgePanelGuide(settings: settings),
                        ),
                      ),
                    if (android)
                      NyxCardRow(
                        icon: Icons.widgets_outlined,
                        title: l.nyxQuickTile,
                        onTap: _addTile,
                      ),
                    if (android)
                      NyxCardRow(
                        icon: Icons.notifications_outlined,
                        title: l.nyxNotifications,
                        onTap: NyxPlatform.openNotificationSettings,
                      ),
                  ],
                ),
                NyxGroupCard(
                  title: l.nyxGroupData,
                  children: [
                    NyxCardRow(
                      icon: Icons.import_export_rounded,
                      title: l.nyxImportConfigs,
                      onTap: () => showAddConfigDialog(context, widget.store),
                    ),
                    NyxCardRow(
                      icon: Icons.receipt_long_outlined,
                      title: l.navLogs,
                      onTap: () => _push(l.navLogs, () => LogsPage(core: core)),
                    ),
                    NyxCardRow(
                      icon: Icons.cleaning_services_outlined,
                      title: l.nyxClearCache,
                      onTap: _clearCache,
                    ),
                  ],
                ),
                NyxGroupCard(
                  title: l.nyxSecAbout,
                  children: [
                    NyxCardRow(
                      icon: Icons.support_agent_rounded,
                      title: l.nyxSupport,
                      value: ltr(appVersion),
                      onTap: () =>
                          _push(l.nyxSupport, () => const SupportPage()),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          NyxRail(items: right),
        ],
      ),
    );
  }

  String _typeShort(AppLocalizations l) => _typeLabel(l).split(' ').first;

  void _push(String title, Widget Function() page) =>
      Navigator.of(context).push(NyxPage.route(title, page));

  Future<void> _setIran(bool on) async {
    final l = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _iranBusy = true);
    try {
      if (on) {
        final added = await applyIranBypass(widget.core);
        messenger.showSnackBar(SnackBar(content: Text(l.nyxIranOn(added))));
      } else {
        await turnOffIranBypass(widget.core);
      }
      if (mounted) setState(() => _iran = on);
    } on Exception catch (e) {
      messenger.showSnackBar(SnackBar(content: Text('$e')));
    } finally {
      if (mounted) setState(() => _iranBusy = false);
    }
  }

  Future<void> _pickConnectionType() async {
    final l = AppLocalizations.of(context);
    final current = connectionType();
    final picked = await showDialog<String>(
      context: context,
      builder: (dialog) => SimpleDialog(
        title: Text(l.nyxConnectionType),
        children: [
          for (final (value, label, hint) in [
            ('vpn', l.nyxTypeVpn, l.nyxTypeVpnHint),
            ('selected', l.nyxTypePerApp, l.nyxTypePerAppHint),
            ('proxy', l.nyxTypeProxy, l.nyxTypeProxyHint),
          ])
            ListTile(
              leading: Icon(
                value == current
                    ? Icons.radio_button_checked_rounded
                    : Icons.radio_button_off_rounded,
              ),
              title: Text(label),
              subtitle: Text(hint),
              onTap: () => Navigator.of(dialog).pop(value),
            ),
        ],
      ),
    );
    if (picked == null || picked == current || !mounted) return;
    await setConnectionType(context, picked);
    if (picked == 'selected' && mounted) {
      _push(l.nyxSplitTunnel, () => const BypassAppsPage());
    }
    if (mounted) setState(() {});
  }

  String _typeLabel(AppLocalizations l) => switch (connectionType()) {
    'proxy' => l.nyxTypeProxy,
    'selected' => l.nyxTypePerApp,
    _ => l.nyxTypeVpn,
  };

  Future<void> _editPing() async {
    final l = AppLocalizations.of(context);
    final prefs = NyxPrefs.instance;
    final url = TextEditingController(text: prefs.testUrl);
    final timeout = TextEditingController(text: '${prefs.timeoutMs}');
    final ok = await showDialog<bool>(
      context: context,
      builder: (dialog) => AlertDialog(
        title: Text(l.nyxPingTest),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: url,
              textDirection: TextDirection.ltr,
              decoration: InputDecoration(
                labelText: l.nyxTestUrl,
                helperText: l.nyxTestUrlHint,
                helperMaxLines: 3,
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: timeout,
              keyboardType: TextInputType.number,
              textDirection: TextDirection.ltr,
              decoration: InputDecoration(labelText: l.nyxTimeoutMs),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialog).pop(false),
            child: Text(MaterialLocalizations.of(dialog).cancelButtonLabel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialog).pop(true),
            child: Text(MaterialLocalizations.of(dialog).okButtonLabel),
          ),
        ],
      ),
    );
    final u = url.text.trim();
    final t = int.tryParse(timeout.text.trim());
    url.dispose();
    timeout.dispose();
    if (ok != true) return;
    final valid = Uri.tryParse(u)?.hasScheme ?? false;
    await prefs.update(
      testUrl: valid ? u : NyxPrefs.defaultTestUrl,
      timeoutMs: t ?? prefs.timeoutMs,
    );
    widget.store.pingTimeout = Duration(milliseconds: prefs.timeoutMs);
    if (mounted) setState(() {});
  }

  Future<void> _pickAutoUpdate() async {
    final l = AppLocalizations.of(context);
    final prefs = NyxPrefs.instance;
    final picked = await showDialog<int>(
      context: context,
      builder: (dialog) => SimpleDialog(
        title: Text(l.nyxAutoUpdate),
        children: [
          for (final m in NyxPrefs.updateChoices)
            ListTile(
              leading: Icon(
                m == prefs.autoUpdateMinutes
                    ? Icons.radio_button_checked_rounded
                    : Icons.radio_button_off_rounded,
              ),
              title: Text(autoUpdateLabel(l, m)),
              onTap: () => Navigator.of(dialog).pop(m),
            ),
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 4, 24, 8),
            child: Text(
              l.nyxAutoUpdateHint,
              style: const TextStyle(color: NyxColors.muted, fontSize: 12.5),
            ),
          ),
        ],
      ),
    );
    if (picked == null) return;
    await prefs.update(autoUpdateMinutes: picked);
    if (mounted) setState(() {});
  }

  Future<void> _backup() async {
    final l = AppLocalizations.of(context);
    await Clipboard.setData(
      ClipboardData(text: exportNyxData(widget.settings, widget.store)),
    );
    if (mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(l.nyxBackupCopied)));
    }
  }

  Future<void> _restore() async {
    final l = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final text = TextEditingController();
    final input = await showDialog<String>(
      context: context,
      builder: (dialog) => AlertDialog(
        title: Text(l.nyxRestore),
        content: TextField(
          controller: text,
          minLines: 4,
          maxLines: 10,
          textDirection: TextDirection.ltr,
          decoration: InputDecoration(hintText: l.nyxRestoreHint),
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
    final ok = await importNyxData(input, widget.settings, widget.store);
    messenger.showSnackBar(
      SnackBar(content: Text(ok ? l.nyxRestored : l.nyxRestoreInvalid)),
    );
  }

  /// An upstream settings section, on a page of its own.
  void _section(SettingsSection section, String title) => _push(
    title,
    () => ListenableBuilder(
      listenable: widget.core,
      builder: (context, _) => SettingsPage(
        core: widget.core,
        settings: widget.settings,
        section: section,
      ),
    ),
  );

  Future<void> _editMtu() async {
    final l = AppLocalizations.of(context);
    final text = TextEditingController(text: (_mtu ?? 0) > 0 ? '$_mtu' : '');
    final value = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l.tunMtu),
        content: TextField(
          controller: text,
          keyboardType: TextInputType.number,
          textDirection: TextDirection.ltr,
          decoration: InputDecoration(
            hintText: '1500',
            helperText: l.tunMtuHint,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(MaterialLocalizations.of(context).cancelButtonLabel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(text.text),
            child: Text(MaterialLocalizations.of(context).okButtonLabel),
          ),
        ],
      ),
    );
    text.dispose();
    if (value == null || !mounted) return;
    final n = int.tryParse(value.trim()) ?? 0;
    if (value.trim().isNotEmpty && (n < 1280 || n > 9000)) {
      showError(context, l.tunMtuInvalid);
      return;
    }
    final ok = await runShowingErrors(
      context,
      () => widget.core.editSettings((config) {
        final tun = switch (config['tun']) {
          final Map<String, Object?> m => m,
          _ => config['tun'] = <String, Object?>{},
        };
        tun['mtu'] = n;
      }),
    );
    if (ok && mounted) setState(() => _mtu = n);
  }

  Future<void> _clearCache() async {
    final l = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    imageCache.clear();
    final freed = await NyxPlatform.clearCache();
    messenger.showSnackBar(
      SnackBar(content: Text(l.nyxCacheCleared(formatBytes(freed)))),
    );
  }

  Future<void> _addTile() async {
    final l = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    if (!await NyxPlatform.requestAddTile()) {
      messenger.showSnackBar(SnackBar(content: Text(l.nyxTileHint)));
    }
  }

  Widget _language(AppLocalizations l) => ListTile(
    dense: true,
    leading: Icon(Icons.translate_rounded, color: NyxScope.of(context).accent),
    title: Text(
      l.language,
      style: const TextStyle(fontSize: 15.5, color: NyxColors.text),
    ),
    trailing: NyxLanguageSwitch(settings: widget.settings),
  );

  void _openDoctor(AppLocalizations l) => _push(
    l.nyxDoctor,
    () => ConnectionDoctorPage(
      core: widget.core,
      onOpenDns: () => _section(SettingsSection.dns, l.sectionDns),
      onOpenFragment: () => _section(SettingsSection.fragment, l.tlsFragment),
      onOpenWarp: () => _section(SettingsSection.warp, l.warp),
      onOpenRelay: () => _section(SettingsSection.relay, l.apiRelay),
      onOpenAccounts: () => _push(
        l.navAccounts,
        () => ListenableBuilder(
          listenable: widget.core,
          builder: (context, _) =>
              AccountsPage(core: widget.core, settings: widget.settings),
        ),
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final core = widget.core;
    final settings = widget.settings;
    final android = Platform.isAndroid || NyxSettingsPage.debugAndroid;
    return ListenableBuilder(
      listenable: settings,
      builder: (context, _) => ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
        children: [
          // The overview: rails and grouped cards (the v3 mockup); every
          // setting stays in the sections below it.
          _overview(l, android),
          NyxSubHeader(l.nyxAllSettings),
          NyxAccordion(
            icon: Icons.power_settings_new_rounded,
            title: l.nyxSecConnection,
            color: NyxSectionColors.connection,
            initiallyExpanded: true,
            children: [
              NyxSubHeader(l.nyxSubStartup),
              NyxRow(
                icon: Icons.speed_rounded,
                title: l.nyxAutoConnect,
                toggle: settings.autoConnect,
                onToggle: (v) => settings.update(autoConnect: v),
              ),
              NyxRow(
                icon: Icons.wifi_protected_setup_rounded,
                title: l.nyxReconnect,
                value: l.nyxAutomatic,
              ),
              if (android)
                NyxRow(
                  icon: Icons.battery_saver_outlined,
                  title: l.nyxBattery,
                  onTap: NyxPlatform.requestIgnoreBattery,
                ),
              NyxSubHeader(l.nyxSubMode),
              if (android)
                NyxRow(
                  icon: Icons.device_hub_rounded,
                  title: l.nyxConnectionType,
                  value: _typeLabel(l),
                  onTap: _pickConnectionType,
                ),
              if (android)
                NyxRow(
                  icon: Icons.apps_rounded,
                  title: l.nyxSplitTunnel,
                  onTap: () =>
                      _push(l.nyxSplitTunnel, () => const BypassAppsPage()),
                ),
              NyxRow(
                icon: Icons.memory_rounded,
                title: l.nyxCore,
                value: l.nyxCoreValue,
                onTap: () =>
                    _section(SettingsSection.connection, l.sectionConnection),
              ),
            ],
          ),
          NyxAccordion(
            icon: Icons.shield_outlined,
            title: l.nyxSecSecurity,
            color: NyxSectionColors.security,
            children: [
              if (android) NyxSubHeader(l.nyxSubProtection),
              if (android)
                NyxRow(
                  icon: Icons.gpp_good_outlined,
                  title: l.nyxKillSwitch,
                  subtitle: l.nyxKillSwitchHint,
                  onTap: NyxPlatform.openVpnSettings,
                ),
              NyxSubHeader(l.nyxSubTransparency),
              NyxRow(
                icon: Icons.verified_outlined,
                title: l.nyxTrust,
                subtitle: l.nyxTrustHint,
                onTap: () => _push(l.nyxTrust, () => const TrustPage()),
              ),
              NyxRow(
                icon: Icons.privacy_tip_outlined,
                title: l.nyxAccountNotice,
                onTap: () => showAccountNotice(context),
              ),
            ],
          ),
          NyxAccordion(
            icon: Icons.dns_rounded,
            title: l.nyxSecNetwork,
            color: NyxSectionColors.network,
            children: [
              NyxSubHeader(l.nyxSubDnsIp),
              NyxRow(
                icon: Icons.dns_rounded,
                title: l.nyxCustomDns,
                onTap: () => _section(SettingsSection.dns, l.sectionDns),
              ),
              NyxRow(
                icon: Icons.looks_6_outlined,
                title: l.nyxIpv6,
                subtitle: l.nyxIpv6Hint,
                onTap: () =>
                    _section(SettingsSection.connection, l.sectionConnection),
              ),
              NyxSubHeader(l.nyxSubRoutingTun),
              NyxRow(
                icon: Icons.straighten_rounded,
                title: l.tunMtu,
                value: ltr('${(_mtu ?? 0) > 0 ? _mtu : 1500}'),
                onTap: _editMtu,
              ),
              NyxRow(
                icon: Icons.alt_route_rounded,
                title: l.sectionRouting,
                onTap: () =>
                    _section(SettingsSection.routing, l.sectionRouting),
              ),
            ],
          ),
          NyxAccordion(
            icon: Icons.content_cut_rounded,
            title: l.nyxSecAntiFilter,
            color: NyxSectionColors.antiFilter,
            children: [
              NyxSubHeader(l.nyxSubBypass),
              NyxRow(
                icon: Icons.flag_circle_outlined,
                title: l.nyxBypassIran,
                subtitle: l.nyxBypassIranHint,
                toggle: _iran,
                onToggle: _iranBusy ? null : _setIran,
              ),
              NyxRow(
                icon: Icons.content_cut_rounded,
                title: l.nyxAntiDpi,
                onTap: () => _section(SettingsSection.fragment, l.tlsFragment),
              ),
              NyxRow(
                icon: Icons.cloud_outlined,
                title: l.warp,
                onTap: () => _section(SettingsSection.warp, l.warp),
              ),
              NyxSubHeader(l.nyxSubScanners),
              NyxRow(
                icon: Icons.radar_rounded,
                title: l.nyxCleanIp,
                onTap: () =>
                    _push(l.nyxCleanIp, () => CleanIpPage(store: widget.store)),
              ),
            ],
          ),
          NyxAccordion(
            icon: Icons.public_rounded,
            title: l.nyxSecServers,
            color: NyxSectionColors.servers,
            children: [
              NyxSubHeader(l.nyxSubServers),
              NyxRow(
                icon: Icons.public_rounded,
                title: l.navServers,
                value: core.status?.selectionName,
                onTap: () => _push(
                  l.navServers,
                  () => ListenableBuilder(
                    listenable: core,
                    builder: (context, _) =>
                        ServersPage(core: core, settings: settings),
                  ),
                ),
              ),
              NyxSubHeader(l.nyxSubConfigs),
              NyxRow(
                icon: Icons.network_ping_rounded,
                title: l.nyxPingTest,
                value: l.nyxMs(NyxPrefs.instance.timeoutMs),
                onTap: _editPing,
              ),
              NyxRow(
                icon: Icons.update_rounded,
                title: l.nyxAutoUpdate,
                value: autoUpdateLabel(l, NyxPrefs.instance.autoUpdateMinutes),
                onTap: _pickAutoUpdate,
              ),
              NyxRow(
                icon: Icons.file_download_outlined,
                title: l.nyxImportConfigs,
                onTap: () => showAddConfigDialog(context, widget.store),
              ),
              NyxRow(
                icon: Icons.file_upload_outlined,
                title: l.nyxExportConfigs,
                onTap: widget.store.configs.isEmpty
                    ? null
                    : () => exportConfigs(context, widget.store),
              ),
              // The public configs engine (sing-box; Android only).
              if (android) const PublicEngineSettingsGroup(inline: true),
              // NyxonFX Data Saver and the Firefox front hop (Android).
              if (android) const DataSaverSettingsGroup(),
            ],
          ),
          NyxAccordion(
            icon: Icons.palette_outlined,
            title: l.nyxSecAppearance,
            color: NyxSectionColors.appearance,
            children: [
              NyxSubHeader(l.nyxSubLook),
              _language(l),
              NyxRow(
                icon: Icons.palette_outlined,
                title: l.nyxThemes,
                value: settings.look.customAccent == null
                    ? presetName(l, settings.look.presetValue)
                    : hexOf(settings.look.accent),
                onTap: () =>
                    _push(l.nyxThemes, () => ThemesPage(settings: settings)),
              ),
              if (android)
                ListenableBuilder(
                  listenable: NyxPrefs.instance,
                  builder: (context, _) => NyxRow(
                    icon: Icons.app_shortcut_rounded,
                    title: l.nyxAppIcon,
                    value: appIconLabel(l),
                    onTap: () => _push(
                      l.nyxAppIcon,
                      () => AppIconPage(settings: settings),
                    ),
                  ),
                ),
              if (android) NyxSubHeader(l.nyxSubShortcuts),
              if (android)
                NyxRow(
                  icon: Icons.view_sidebar_outlined,
                  title: l.nyxEdgePanelShortcut,
                  onTap: () => _push(
                    l.nyxEdgePanelShortcut,
                    () => EdgePanelGuide(settings: settings),
                  ),
                ),
              if (android)
                NyxRow(
                  icon: Icons.widgets_outlined,
                  title: l.nyxQuickTile,
                  subtitle: l.nyxQuickTileHint,
                  onTap: _addTile,
                ),
              if (android)
                NyxRow(
                  icon: Icons.notifications_outlined,
                  title: l.nyxNotifications,
                  onTap: NyxPlatform.openNotificationSettings,
                ),
              if (android)
                ValueListenableBuilder(
                  valueListenable: AndroidCore.showSpeed,
                  builder: (context, on, _) => NyxRow(
                    icon: Icons.speed_outlined,
                    title: l.nyxSpeedInNotification,
                    toggle: on,
                    onToggle: AndroidCore.setShowSpeed,
                  ),
                ),
            ],
          ),
          NyxAccordion(
            icon: Icons.build_circle_outlined,
            title: l.nyxSecTools,
            color: NyxSectionColors.tools,
            children: [
              NyxSubHeader(l.nyxSubDiagnostics),
              NyxRow(
                icon: Icons.health_and_safety_outlined,
                title: l.nyxDoctor,
                subtitle: l.nyxDoctorHint,
                onTap: () => _openDoctor(l),
              ),
              NyxRow(
                icon: Icons.receipt_long_outlined,
                title: l.navLogs,
                onTap: () => _push(l.navLogs, () => LogsPage(core: core)),
              ),
              NyxRow(
                icon: Icons.bug_report_outlined,
                title: l.nyxErrorReport,
                subtitle:
                    '${l.nyxErrorReportHint}\n'
                    '${l.nyxReportTelegram('\u2066@${NyxSupport.telegram}\u2069')}\n'
                    '${l.nyxReportGmail('\u2066${NyxSupport.email}\u2069')}',
                onTap: () => showErrorReport(context, core),
              ),
              NyxSubHeader(l.nyxSubMaintenance),
              NyxRow(
                icon: Icons.cleaning_services_outlined,
                title: l.nyxClearCache,
                onTap: _clearCache,
              ),
            ],
          ),
          NyxAccordion(
            icon: Icons.tune_rounded,
            title: l.nyxSecAdvanced,
            color: NyxSectionColors.network,
            children: [
              if (widget.onOpenClassic != null)
                NyxRow(
                  icon: Icons.dashboard_customize_outlined,
                  title: l.nyxClassicDashboard,
                  onTap: widget.onOpenClassic,
                ),
              NyxRow(
                icon: Icons.tune_rounded,
                title: l.nyxAdvanced,
                subtitle: l.nyxAdvancedHint,
                onTap: () => _push(
                  l.nyxAdvanced,
                  () => ListenableBuilder(
                    listenable: core,
                    builder: (context, _) => MobileSettingsList(
                      onOpenServers: () => _push(
                        l.navServers,
                        () => ServersPage(core: core, settings: settings),
                      ),
                      onOpenAccounts: () => _push(
                        l.navAccounts,
                        () => AccountsPage(core: core, settings: settings),
                      ),
                      push: _push,
                      core: core,
                      settings: settings,
                    ),
                  ),
                ),
              ),
              NyxRow(
                icon: Icons.speed_rounded,
                title: l.nyxFullEffects,
                subtitle: l.nyxFullEffectsHint,
                toggle: settings.look.fullEffects,
                onToggle: (v) => settings.update(
                  look: settings.look.copyWith(fullEffects: v),
                ),
              ),
            ],
          ),
          NyxAccordion(
            icon: Icons.save_alt_rounded,
            title: l.nyxSecData,
            color: NyxSectionColors.data,
            children: [
              NyxSubHeader(l.nyxSubBackup),
              NyxRow(
                icon: Icons.manage_accounts_outlined,
                title: l.nyxAccountsBackup,
                onTap: () => _push(
                  l.navAccounts,
                  () => ListenableBuilder(
                    listenable: core,
                    builder: (context, _) =>
                        AccountsPage(core: core, settings: settings),
                  ),
                ),
              ),
              NyxRow(
                icon: Icons.save_alt_rounded,
                title: l.nyxBackup,
                onTap: _backup,
              ),
              NyxRow(
                icon: Icons.settings_backup_restore_rounded,
                title: l.nyxRestore,
                onTap: _restore,
              ),
              NyxSubHeader(l.nyxSubReset),
              ResetSettingsTile(core: core),
            ],
          ),
          NyxAccordion(
            icon: Icons.info_outline_rounded,
            title: l.nyxSecAbout,
            color: NyxSectionColors.about,
            children: [
              NyxRow(
                icon: Icons.support_agent_rounded,
                title: l.nyxSupport,
                onTap: () => _push(l.nyxSupport, () => const SupportPage()),
              ),
              NyxRow(
                icon: Icons.info_outline_rounded,
                title: l.navAbout,
                value: ltr(appVersion),
                onTap: () => _push(
                  l.navAbout,
                  () => ListenableBuilder(
                    listenable: core,
                    builder: (context, _) => Column(
                      children: [
                        const Padding(
                          padding: EdgeInsets.fromLTRB(16, 4, 16, 0),
                          child: NyxAboutCard(),
                        ),
                        Expanded(child: AboutPage(core: core)),
                        const NyxCredit(),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          const NyxCredit(),
        ],
      ),
    );
  }
}

/// FA | EN: the two languages NyxonFX offers.
class NyxLanguageSwitch extends StatelessWidget {
  const NyxLanguageSwitch({super.key, required this.settings});

  final AppSettings settings;

  @override
  Widget build(BuildContext context) {
    final accent = NyxScope.of(context).accent;
    final current = Localizations.localeOf(context).languageCode;
    Widget option(String code, String label) {
      final on = current == code;
      return InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => settings.update(language: code),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: on ? accent.withValues(alpha: 0.22) : Colors.transparent,
          ),
          child: Text(
            label,
            style: TextStyle(
              fontFamily: code == 'fa' ? 'Vazirmatn' : 'Inter',
              fontWeight: FontWeight.w700,
              color: on ? accent : NyxColors.muted,
            ),
          ),
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: accent.withValues(alpha: 0.45)),
        color: Colors.white.withValues(alpha: 0.04),
      ),
      // FA first, as Persian readers expect, in either direction.
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            option('fa', 'FA'),
            Container(width: 1, height: 16, color: NyxColors.muted),
            option('en', 'EN'),
          ],
        ),
      ),
    );
  }
}
