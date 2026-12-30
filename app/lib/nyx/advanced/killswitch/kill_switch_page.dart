import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../../core/core_controller.dart';
import '../../../l10n/app_localizations.dart';
import '../../nyx_platform.dart';
import '../../nyx_theme.dart';
import '../../nyx_widgets.dart';
import '../advanced_native.dart';
import '../advanced_prefs.dart';
import 'network_guard.dart';

/// Settings › Advanced features › Smart Kill Switch & Network Lock.
class KillSwitchPage extends StatefulWidget {
  const KillSwitchPage({super.key, required this.core});

  final CoreController core;

  @override
  State<KillSwitchPage> createState() => _KillSwitchPageState();
}

class _KillSwitchPageState extends State<KillSwitchPage> {
  NetworkInfo? _net;
  bool _location = false;

  @override
  void initState() {
    super.initState();
    _refresh();
  }

  Future<void> _refresh() async {
    final (n, loc) = await (
      NyxAdvancedApi.network(),
      NyxAdvancedApi.hasLocation(),
    ).wait;
    if (mounted) {
      setState(() {
        _net = n;
        _location = loc;
      });
    }
  }

  Future<void> _edit(void Function(AdvancedPrefs p) change) async {
    await AdvancedPrefs.instance.edit(change);
    NetworkGuard.instance.sync(widget.core);
    if (mounted) setState(() {});
  }

  Future<void> _trustCurrent(AppLocalizations l) async {
    final messenger = ScaffoldMessenger.of(context);
    if (!_location) {
      await NyxAdvancedApi.requestLocation();
      await Future<void>.delayed(const Duration(seconds: 2));
      await _refresh();
    }
    final n = _net;
    if (n == null || !n.wifi || n.ssid.isEmpty) {
      messenger.showSnackBar(SnackBar(content: Text(l.nyxAdvLockNoSsid)));
      return;
    }
    if (AdvancedPrefs.instance.trustedWifi.contains(n.ssid)) return;
    await _edit((p) => p.trustedWifi = [...p.trustedWifi, n.ssid]);
  }

  String _netLabel(AppLocalizations l, NetworkInfo? n) {
    if (n == null) return '—';
    return switch (n.type) {
      'wifi' => n.ssid.isEmpty ? l.nyxAdvNetWifiHidden : 'Wi-Fi · ${n.ssid}',
      'cellular' => l.nyxAdvNetMobile,
      'ethernet' => 'Ethernet',
      'none' => l.nyxAdvNetNone,
      _ => n.type,
    };
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final p = AdvancedPrefs.instance;
    final verdict = _net == null
        ? null
        : judgeNetwork(
            _net!,
            trustedWifi: p.trustedWifi,
            trustMobile: p.trustMobile,
          );
    final muted = TextStyle(color: NyxColors.muted, fontSize: 12.5);
    return RefreshIndicator(
      onRefresh: _refresh,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
        children: [
          NyxGroup(
            title: l.nyxAdvKillTitle,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 2, 12, 8),
                child: Text(l.nyxAdvKillSteps, style: muted),
              ),
              NyxRow(
                icon: Icons.gpp_good_outlined,
                title: l.nyxAdvKillOpen,
                onTap: NyxPlatform.openVpnSettings,
              ),
              NyxRow(
                icon: Icons.autorenew_rounded,
                title: l.nyxAdvReconnect,
                subtitle: l.nyxAdvReconnectHint,
                toggle: p.autoReconnect,
                onToggle: (v) => _edit((x) => x.autoReconnect = v),
              ),
            ],
          ),
          NyxGroup(
            title: l.nyxAdvLockTitle,
            children: [
              NyxRow(
                icon: Icons.wifi_lock_rounded,
                title: l.nyxAdvLock,
                subtitle: l.nyxAdvLockHint,
                toggle: p.networkLock,
                onToggle: (v) => _edit((x) => x.networkLock = v),
              ),
              NyxRow(
                icon: Icons.network_check_rounded,
                title: l.nyxAdvLockNow,
                value: _netLabel(l, _net),
                subtitle: switch (verdict) {
                  NetworkVerdict.trusted => l.nyxAdvLockTrusted,
                  NetworkVerdict.untrusted => l.nyxAdvLockUntrusted,
                  _ => null,
                },
                onTap: _refresh,
              ),
              if (p.networkLock) ...[
                for (final (value, label) in [
                  ('warn', l.nyxAdvLockWarn),
                  ('connect', l.nyxAdvLockConnect),
                ])
                  ListTile(
                    dense: true,
                    leading: Icon(
                      p.lockAction == value
                          ? Icons.radio_button_checked_rounded
                          : Icons.radio_button_off_rounded,
                      color: NyxScope.of(context).accent,
                    ),
                    title: Text(label, style: TextStyle(color: NyxColors.text)),
                    onTap: () => _edit((x) => x.lockAction = value),
                  ),
                NyxRow(
                  icon: Icons.signal_cellular_alt_rounded,
                  title: l.nyxAdvLockTrustMobile,
                  toggle: p.trustMobile,
                  onToggle: (v) => _edit((x) => x.trustMobile = v),
                ),
                NyxRow(
                  icon: Icons.add_rounded,
                  title: l.nyxAdvLockAddWifi,
                  subtitle: _location ? null : l.nyxAdvLockLocationHint,
                  onTap: () => _trustCurrent(l),
                ),
                for (final ssid in p.trustedWifi)
                  ListTile(
                    dense: true,
                    leading: Icon(
                      Icons.wifi_rounded,
                      color: NyxScope.of(context).accent,
                    ),
                    title: Text(ssid, style: TextStyle(color: NyxColors.text)),
                    trailing: IconButton(
                      tooltip: l.nyxAdvRemove,
                      icon: Icon(Icons.close_rounded, color: NyxColors.muted),
                      onPressed: () => _edit(
                        (x) => x.trustedWifi = [
                          for (final s in x.trustedWifi)
                            if (s != ssid) s,
                        ],
                      ),
                    ),
                  ),
              ],
            ],
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: Text(l.nyxAdvLockNote, style: muted),
          ),
        ],
      ),
    );
  }
}

/// Keeps Network Lock's notification in the user's language.
void localizeGuard(AppLocalizations l) {
  NetworkGuard.instance
    ..warnTitle = ((_) => l.nyxAdvLockWarnTitle)
    ..warnBody = l.nyxAdvLockWarnBody;
}
