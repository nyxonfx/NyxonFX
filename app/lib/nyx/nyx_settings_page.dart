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
import 'nyx_saver.dart';
import 'nyx_theme.dart';
import 'nyx_tools.dart';
import 'nyx_widgets.dart';
import 'public_configs.dart';
import 'public_configs_ui.dart';
import 'support_page.dart';
import 'themes_page.dart';
import 'usage_page.dart';

/// NyxonFX's Settings in five sections that open and close (accordions):
/// Connection, Routing, Appearance, Tools and Advanced, then About. Each
/// setting is in one place only; the upstream settings' own sections open
/// for what they already do (DNS, TLS fragmentation, the core's
/// connection), so nothing there is done twice.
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

  /// Opens the classic dashboard (WARP, the exit, the connection test),
  /// shown at the top of Advanced › Network settings & classic dashboard.
  final VoidCallback? onOpenClassic;

  /// Shows the Android-only rows elsewhere (previews and tests).
  @visibleForTesting
  static bool debugAndroid = false;

  @override
  State<NyxSettingsPage> createState() => _NyxSettingsPageState();
}

class _NyxSettingsPageState extends State<NyxSettingsPage> {
  int? _mtu;

  /// The core's routing region is Iran (Firefox 50 GB mode).
  bool _iranRouting = false;

  /// Data Saver, the same idea for public configs (core/internal/saver).
  bool _saver = false;
  bool _saverHeavy = false;
  bool _iranBusy = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  bool get _android => Platform.isAndroid || NyxSettingsPage.debugAndroid;

  Future<void> _load() async {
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
          _iranRouting = iran;
        });
      }
    } on Exception {
      // The core is not there yet; the rows show the defaults.
    }
    final s = await NyxSaverApi.settings();
    if (mounted && s.isNotEmpty) {
      setState(() {
        _saver = s['enabled'] == true;
        _saverHeavy = s['heavy_apps'] == true;
      });
    }
  }

  void _push(String title, Widget Function() page) =>
      Navigator.of(context).push(NyxPage.route(title, page));

  /// "Iranian sites direct": one switch for both engines. Firefox 50 GB:
  /// the core's routing region Iran and the Iranian apps on the per-app
  /// bypass list; public configs: Data Saver. Off turns both off.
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
      if (mounted) setState(() => _iranRouting = on);
    } on Exception catch (e) {
      messenger.showSnackBar(SnackBar(content: Text('$e')));
    }
    final s = await NyxSaverApi.setSettings({'enabled': on});
    if (mounted) {
      setState(() {
        if (s.isNotEmpty) {
          _saver = s['enabled'] == true;
          _saverHeavy = s['heavy_apps'] == true;
        }
        _iranBusy = false;
      });
    }
  }

  Future<void> _setHeavy(bool on) async {
    final s = await NyxSaverApi.setSettings({'heavy_apps': on});
    if (mounted && s.isNotEmpty) {
      setState(() => _saverHeavy = s['heavy_apps'] == true);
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

  Future<void> _pickRotate() async {
    final l = AppLocalizations.of(context);
    final prefs = NyxPrefs.instance;
    final picked = await showDialog<int>(
      context: context,
      builder: (dialog) => SimpleDialog(
        title: Text(l.nyxRotateExit),
        children: [
          for (final m in NyxPrefs.rotateChoices)
            ListTile(
              leading: Icon(
                m == prefs.rotateMinutes
                    ? Icons.radio_button_checked_rounded
                    : Icons.radio_button_off_rounded,
              ),
              title: Text(autoUpdateLabel(l, m)),
              onTap: () => Navigator.of(dialog).pop(m),
            ),
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 4, 24, 8),
            child: Text(
              l.nyxRotateExitHint,
              style: const TextStyle(color: NyxColors.muted, fontSize: 12.5),
            ),
          ),
        ],
      ),
    );
    if (picked != null) await prefs.update(rotateMinutes: picked);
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

  Widget _language(AppLocalizations l) => ListTile(
    dense: true,
    leading: Icon(Icons.translate_rounded, color: NyxScope.of(context).accent),
    title: Text(
      l.language,
      style: const TextStyle(fontSize: 15.5, color: NyxColors.text),
    ),
    trailing: NyxLanguageSwitch(settings: widget.settings),
  );

  Widget _accounts() => ListenableBuilder(
    listenable: widget.core,
    builder: (context, _) =>
        AccountsPage(core: widget.core, settings: widget.settings),
  );

  /// Tools › Diagnose: the Connection Doctor, run at once, with the
  /// public config's own delay, the ping test's settings and the error
  /// report under it.
  void _openDiagnose(AppLocalizations l) => _push(
    l.nyxDiagnose,
    () => ConnectionDoctorPage(
      core: widget.core,
      autoRun: true,
      onOpenDns: () => _section(SettingsSection.dns, l.sectionDns),
      onOpenFragment: () => _section(SettingsSection.fragment, l.tlsFragment),
      onOpenWarp: () => _section(SettingsSection.warp, l.warp),
      onOpenRelay: () => _section(SettingsSection.relay, l.apiRelay),
      onOpenAccounts: () => _push(l.navAccounts, _accounts),
      footer: [
        StatefulBuilder(
          builder: (context, setRow) => NyxRow(
            icon: Icons.network_ping_rounded,
            title: l.nyxPingTest,
            value: l.nyxMs(NyxPrefs.instance.timeoutMs),
            onTap: () async {
              await _editPing();
              setRow(() {});
            },
          ),
        ),
        NyxRow(
          icon: Icons.bug_report_outlined,
          title: l.nyxErrorReport,
          subtitle:
              '${l.nyxErrorReportHint}\n'
              '${l.nyxReportTelegram('\u2066@${NyxSupport.telegram}\u2069')}\n'
              '${l.nyxReportGmail('\u2066${NyxSupport.email}\u2069')}',
          onTap: () => showErrorReport(context, widget.core),
        ),
      ],
    ),
  );

  /// Tools › Backup & Restore: everything that copies data out or in.
  void _openBackup(AppLocalizations l) => _push(
    l.nyxBackupRestore,
    () => BackupRestorePage(
      settings: widget.settings,
      store: widget.store,
      onOpenAccounts: () => _push(l.navAccounts, _accounts),
    ),
  );

  /// Advanced › Network settings & classic dashboard: the classic
  /// dashboard's entry above every upstream network setting.
  void _openNetwork(AppLocalizations l) {
    final core = widget.core;
    final settings = widget.settings;
    _push(
      l.nyxNetworkDashboard,
      () => Column(
        children: [
          if (widget.onOpenClassic != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
              child: NyxButton(
                icon: Icons.dashboard_customize_outlined,
                label: l.nyxClassicDashboard,
                onPressed: widget.onOpenClassic,
              ),
            ),
          Expanded(
            child: ListenableBuilder(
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
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final core = widget.core;
    final settings = widget.settings;
    final android = _android;
    return ListenableBuilder(
      listenable: settings,
      builder: (context, _) => ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
        children: [
          // 1. Connection: how and when the VPN connects.
          NyxAccordion(
            icon: Icons.power_settings_new_rounded,
            title: l.nyxSecConnection,
            color: NyxSectionColors.connection,
            initiallyExpanded: true,
            children: [
              NyxRow(
                icon: Icons.speed_rounded,
                title: l.nyxAutoConnect,
                toggle: settings.autoConnect,
                onToggle: (v) => settings.update(autoConnect: v),
              ),
              // Public configs: switch when slow, and its threshold.
              if (android)
                const PublicEngineSettingsGroup(
                  inline: true,
                  part: PublicEnginePart.switching,
                ),
              if (android)
                ListenableBuilder(
                  listenable: NyxPrefs.instance,
                  builder: (context, _) => NyxRow(
                    icon: Icons.shuffle_rounded,
                    title: l.nyxRotateExit,
                    subtitle: l.nyxRotateExitHint,
                    value: autoUpdateLabel(l, NyxPrefs.instance.rotateMinutes),
                    onTap: _pickRotate,
                  ),
                ),
              if (android)
                ListenableBuilder(
                  listenable: NyxPrefs.instance,
                  builder: (context, _) => NyxRow(
                    icon: Icons.emergency_outlined,
                    title: l.nyxEmergency,
                    subtitle: l.nyxEmergencyHint,
                    toggle: NyxPrefs.instance.emergency,
                    onToggle: (v) => NyxPrefs.instance.update(emergency: v),
                  ),
                ),
              if (android)
                NyxRow(
                  icon: Icons.gpp_good_outlined,
                  title: l.nyxKillSwitch,
                  subtitle: l.nyxKillSwitchHint,
                  onTap: NyxPlatform.openVpnSettings,
                ),
              NyxRow(
                icon: Icons.wifi_protected_setup_rounded,
                title: l.nyxReconnect,
                subtitle: l.nyxReconnectHint,
                value: l.nyxAutomatic,
              ),
              if (android)
                NyxRow(
                  icon: Icons.battery_saver_outlined,
                  title: l.nyxBattery,
                  onTap: NyxPlatform.requestIgnoreBattery,
                ),
            ],
          ),
          // 2. Routing: what goes through the VPN.
          NyxAccordion(
            icon: Icons.alt_route_rounded,
            title: l.nyxSecRouting,
            color: NyxSectionColors.antiFilter,
            children: [
              if (android)
                NyxRow(
                  icon: Icons.apps_rounded,
                  title: l.nyxSplitTunnel,
                  onTap: () =>
                      _push(l.nyxSplitTunnel, () => const BypassAppsPage()),
                ),
              NyxRow(
                icon: Icons.flag_circle_outlined,
                title: l.nyxIranDirect,
                subtitle: l.nyxIranDirectHint,
                toggle: _iranRouting || _saver,
                onToggle: _iranBusy ? null : _setIran,
              ),
              if (android && _saver)
                NyxRow(
                  icon: Icons.cloud_sync_outlined,
                  title: l.nyxDataSaverHeavy,
                  subtitle: l.nyxDataSaverHeavyHint,
                  toggle: _saverHeavy,
                  onToggle: _setHeavy,
                ),
              NyxRow(
                icon: Icons.dns_rounded,
                title: l.nyxSecureDns,
                subtitle: l.nyxSecureDnsHint,
                onTap: () => _section(SettingsSection.dns, l.sectionDns),
              ),
            ],
          ),
          // 3. Appearance.
          NyxAccordion(
            icon: Icons.palette_outlined,
            title: l.nyxSecAppearance,
            color: NyxSectionColors.appearance,
            children: [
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
              _language(l),
              NyxRow(
                icon: Icons.auto_awesome_outlined,
                title: l.nyxFullEffects,
                subtitle: l.nyxFullEffectsHint,
                toggle: settings.look.fullEffects,
                onToggle: (v) => settings.update(
                  look: settings.look.copyWith(fullEffects: v),
                ),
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
              if (android)
                NyxRow(
                  icon: Icons.notifications_outlined,
                  title: l.nyxNotifications,
                  onTap: NyxPlatform.openNotificationSettings,
                ),
            ],
          ),
          // 4. Tools.
          NyxAccordion(
            icon: Icons.build_circle_outlined,
            title: l.nyxSecTools,
            color: NyxSectionColors.tools,
            children: [
              NyxRow(
                icon: Icons.health_and_safety_outlined,
                title: l.nyxDiagnose,
                subtitle: l.nyxDiagnoseHint,
                onTap: () => _openDiagnose(l),
              ),
              NyxRow(
                icon: Icons.data_usage_rounded,
                title: l.nyxUsage,
                subtitle: l.nyxUsageHint,
                onTap: () =>
                    _push(l.nyxUsage, () => UsagePage(core: widget.core)),
              ),
              NyxRow(
                icon: Icons.settings_backup_restore_rounded,
                title: l.nyxBackupRestore,
                subtitle: l.nyxBackupRestoreHint,
                onTap: () => _openBackup(l),
              ),
              if (android)
                NyxRow(
                  icon: Icons.widgets_outlined,
                  title: l.nyxShortcuts,
                  subtitle: l.nyxShortcutsHint,
                  onTap: () => _push(
                    l.nyxShortcuts,
                    () => ShortcutsPage(settings: settings),
                  ),
                ),
              NyxRow(
                icon: Icons.cleaning_services_outlined,
                title: l.nyxClearCache,
                onTap: _clearCache,
              ),
            ],
          ),
          // 5. Advanced.
          NyxAccordion(
            icon: Icons.tune_rounded,
            title: l.nyxSecAdvanced,
            color: NyxSectionColors.network,
            children: [
              NyxSubHeader(l.nyxSecAntiFilter),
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
              NyxRow(
                icon: Icons.radar_rounded,
                title: l.nyxCleanIp,
                onTap: () =>
                    _push(l.nyxCleanIp, () => CleanIpPage(store: widget.store)),
              ),
              NyxSubHeader(l.nyxSubRoutingTun),
              NyxRow(
                icon: Icons.straighten_rounded,
                title: l.tunMtu,
                value: ltr('${(_mtu ?? 0) > 0 ? _mtu : 1500}'),
                onTap: _editMtu,
              ),
              NyxRow(
                icon: Icons.looks_6_outlined,
                title: l.nyxIpVersion,
                subtitle: l.nyxIpVersionHint,
                onTap: () =>
                    _section(SettingsSection.connection, l.sectionConnection),
              ),
              if (android)
                NyxRow(
                  icon: Icons.device_hub_rounded,
                  title: l.nyxConnectionType,
                  value: _typeLabel(l),
                  onTap: _pickConnectionType,
                ),
              if (android) const FrontHopRow(),
              NyxSubHeader(l.nyxSubConfigs),
              NyxRow(
                icon: Icons.update_rounded,
                title: l.nyxAutoUpdate,
                value: autoUpdateLabel(l, NyxPrefs.instance.autoUpdateMinutes),
                onTap: _pickAutoUpdate,
              ),
              if (android)
                const PublicEngineSettingsGroup(
                  inline: true,
                  part: PublicEnginePart.pool,
                ),
              NyxSubHeader(l.nyxSubDiagnostics),
              NyxRow(
                icon: Icons.receipt_long_outlined,
                title: l.navLogs,
                onTap: () => _push(l.navLogs, () => LogsPage(core: core)),
              ),
              NyxRow(
                icon: Icons.settings_ethernet_rounded,
                title: l.nyxNetworkDashboard,
                subtitle: l.nyxNetworkDashboardHint,
                onTap: () => _openNetwork(l),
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

/// Tools › Backup & Restore: NyxonFX's own backup and restore, the config
/// links and subscription links out and in, and the Firefox accounts'
/// page (which has their backup).
class BackupRestorePage extends StatelessWidget {
  const BackupRestorePage({
    super.key,
    required this.settings,
    required this.store,
    required this.onOpenAccounts,
  });

  final AppSettings settings;
  final PublicConfigStore store;
  final VoidCallback onOpenAccounts;

  Future<void> _backup(BuildContext context) async {
    final l = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    await Clipboard.setData(
      ClipboardData(text: exportNyxData(settings, store)),
    );
    messenger.showSnackBar(SnackBar(content: Text(l.nyxBackupCopied)));
  }

  Future<void> _restore(BuildContext context) async {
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
    final ok = await importNyxData(input, settings, store);
    messenger.showSnackBar(
      SnackBar(content: Text(ok ? l.nyxRestored : l.nyxRestoreInvalid)),
    );
  }

  Future<void> _copySubscriptions(BuildContext context) async {
    final l = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final links = [for (final s in store.subscriptions) s.url];
    await Clipboard.setData(ClipboardData(text: links.join('\n')));
    messenger.showSnackBar(
      SnackBar(content: Text(l.nyxSubscriptionsCopied(links.length))),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return ListenableBuilder(
      listenable: store,
      builder: (context, _) => ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
        children: [
          NyxGroup(
            title: l.nyxSubBackup,
            children: [
              NyxRow(
                icon: Icons.save_alt_rounded,
                title: l.nyxBackup,
                onTap: () => _backup(context),
              ),
              NyxRow(
                icon: Icons.settings_backup_restore_rounded,
                title: l.nyxRestore,
                onTap: () => _restore(context),
              ),
            ],
          ),
          NyxGroup(
            title: l.nyxSubConfigs,
            children: [
              NyxRow(
                icon: Icons.file_upload_outlined,
                title: l.nyxExportConfigs,
                onTap: store.configs.isEmpty
                    ? null
                    : () => exportConfigs(context, store),
              ),
              NyxRow(
                icon: Icons.rss_feed_rounded,
                title: l.nyxSubscriptionBackup,
                onTap: store.subscriptions.isEmpty
                    ? null
                    : () => _copySubscriptions(context),
              ),
              NyxRow(
                icon: Icons.file_download_outlined,
                title: l.nyxImportConfigs,
                onTap: () => showAddConfigDialog(context, store),
              ),
            ],
          ),
          NyxGroup(
            title: l.navAccounts,
            children: [
              NyxRow(
                icon: Icons.manage_accounts_outlined,
                title: l.nyxAccountsBackup,
                onTap: onOpenAccounts,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Tools › Shortcuts: the Quick Settings tile, Samsung's Edge panel and
/// the home-screen widget, on one page (Android).
class ShortcutsPage extends StatelessWidget {
  const ShortcutsPage({super.key, required this.settings});

  final AppSettings settings;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
      children: [
        NyxGroup(
          title: l.nyxShortcuts,
          children: [
            NyxRow(
              icon: Icons.toggle_on_outlined,
              title: l.nyxQuickTile,
              subtitle: l.nyxQuickTileHint,
              onTap: () async {
                if (!await NyxPlatform.requestAddTile()) {
                  messenger.showSnackBar(
                    SnackBar(content: Text(l.nyxTileHint)),
                  );
                }
              },
            ),
            NyxRow(
              icon: Icons.widgets_outlined,
              title: l.nyxHomeWidget,
              subtitle: l.nyxHomeWidgetHint,
              onTap: () async {
                if (!await NyxPlatform.requestPinWidget()) {
                  messenger.showSnackBar(
                    SnackBar(content: Text(l.nyxHomeWidgetManual)),
                  );
                }
              },
            ),
            NyxRow(
              icon: Icons.view_sidebar_outlined,
              title: l.nyxEdgePanelShortcut,
              onTap: () => Navigator.of(context).push(
                NyxPage.route(
                  l.nyxEdgePanelShortcut,
                  () => EdgePanelGuide(settings: settings),
                ),
              ),
            ),
          ],
        ),
      ],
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
