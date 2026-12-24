import 'dart:io';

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
import 'edge_panel.dart';
import 'nyx_platform.dart';
import 'nyx_theme.dart';
import 'nyx_widgets.dart';
import 'public_configs.dart';
import 'public_configs_ui.dart';
import 'support_page.dart';
import 'themes_page.dart';

/// NyxonFX's Settings: the connection, the app, the data, and about. It
/// opens the upstream settings' own sections for what they already do
/// (DNS, routing, the connection), so nothing there is done twice.
class NyxSettingsPage extends StatefulWidget {
  const NyxSettingsPage({
    super.key,
    required this.core,
    required this.settings,
    required this.store,
  });

  final CoreController core;
  final AppSettings settings;
  final PublicConfigStore store;

  @override
  State<NyxSettingsPage> createState() => _NyxSettingsPageState();
}

class _NyxSettingsPageState extends State<NyxSettingsPage> {
  int? _mtu;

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
      if (mounted) setState(() => _mtu = mtu is num ? mtu.toInt() : 0);
    } on Exception {
      // The core is not there yet; the row shows the default.
    }
  }

  void _push(String title, Widget Function() page) =>
      Navigator.of(context).push(NyxPage.route(title, page));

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

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final core = widget.core;
    final settings = widget.settings;
    final android = Platform.isAndroid;
    return ListenableBuilder(
      listenable: settings,
      builder: (context, _) => ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
        children: [
          NyxGroup(
            title: l.sectionConnection,
            children: [
              NyxRow(
                icon: Icons.speed_rounded,
                title: l.nyxAutoConnect,
                toggle: settings.autoConnect,
                onToggle: (v) => settings.update(autoConnect: v),
              ),
              if (android)
                NyxRow(
                  icon: Icons.gpp_good_outlined,
                  title: l.nyxKillSwitch,
                  subtitle: l.nyxKillSwitchHint,
                  onTap: NyxPlatform.openVpnSettings,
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
              NyxRow(
                icon: Icons.dns_rounded,
                title: l.nyxCustomDns,
                onTap: () => _section(SettingsSection.dns, l.sectionDns),
              ),
              NyxRow(
                icon: Icons.alt_route_rounded,
                title: l.sectionRouting,
                onTap: () =>
                    _section(SettingsSection.routing, l.sectionRouting),
              ),
              NyxRow(
                icon: Icons.straighten_rounded,
                title: l.tunMtu,
                value: ltr('${(_mtu ?? 0) > 0 ? _mtu : 1500}'),
                onTap: _editMtu,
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
            ],
          ),
          NyxGroup(
            title: l.groupApp,
            children: [
              ListTile(
                dense: true,
                leading: Icon(
                  Icons.translate_rounded,
                  color: NyxScope.of(context).accent,
                ),
                title: Text(
                  l.language,
                  style: const TextStyle(fontSize: 15.5, color: NyxColors.text),
                ),
                trailing: NyxLanguageSwitch(settings: settings),
              ),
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
          NyxGroup(
            title: l.nyxData,
            children: [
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
                icon: Icons.receipt_long_outlined,
                title: l.navLogs,
                onTap: () => _push(l.navLogs, () => LogsPage(core: core)),
              ),
              NyxRow(
                icon: Icons.cleaning_services_outlined,
                title: l.nyxClearCache,
                onTap: _clearCache,
              ),
              ResetSettingsTile(core: core),
            ],
          ),
          NyxGroup(
            title: l.navAbout,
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
