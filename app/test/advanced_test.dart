import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:arman_vpn/app_settings.dart';
import 'package:arman_vpn/core/core_api.dart';
import 'package:arman_vpn/core/core_controller.dart';
import 'package:arman_vpn/l10n/app_localizations.dart';
import 'package:arman_vpn/nyx/advanced/advanced_native.dart';
import 'package:arman_vpn/nyx/advanced/advanced_prefs.dart';
import 'package:arman_vpn/nyx/advanced/killswitch/network_guard.dart';
import 'package:arman_vpn/nyx/advanced/multihop/multihop.dart';
import 'package:arman_vpn/nyx/advanced/profiles/profiles.dart';
import 'package:arman_vpn/nyx/advanced/speedtest/smart_select.dart';
import 'package:arman_vpn/nyx/advanced/split/smart_split.dart';
import 'package:arman_vpn/nyx/nyx_settings_page.dart';
import 'package:arman_vpn/nyx/public_configs.dart';
import 'package:arman_vpn/ui/app.dart';

void main() {
  test('prefs: everything off by default, JSON round trip', () {
    final p = AdvancedPrefs.fresh();
    expect(p.enabled, isEmpty);
    for (final m in AdvancedModule.values) {
      expect(p.isOn(m), isFalse, reason: m.key);
    }
    p
      ..enabled = {AdvancedModule.stealth, AdvancedModule.multiHop}
      ..networkLock = true
      ..trustedWifi = ['Home']
      ..chains = [
        const HopChain(id: 'a', name: 'n', entry: 'ss://x', exit: 'vless://y'),
      ];
    final q = AdvancedPrefs.fresh()..fromJson(p.toJson());
    expect(q.enabled, p.enabled);
    expect(q.networkLock, isTrue);
    expect(q.trustedWifi, ['Home']);
    expect(q.chains.single.exit, 'vless://y');
    expect(q.lockAction, 'warn');
  });

  test('network lock: trusted Wi-Fi and mobile data', () {
    const home = NetworkInfo(type: 'wifi', ssid: 'Home');
    const cafe = NetworkInfo(type: 'wifi', ssid: 'Cafe');
    const hidden = NetworkInfo(type: 'wifi');
    const mobile = NetworkInfo(type: 'cellular');
    NetworkVerdict j(NetworkInfo n, {bool mobileOk = false}) =>
        judgeNetwork(n, trustedWifi: const ['Home'], trustMobile: mobileOk);
    expect(j(home), NetworkVerdict.trusted);
    expect(j(cafe), NetworkVerdict.untrusted);
    expect(j(hidden), NetworkVerdict.untrusted);
    expect(j(mobile), NetworkVerdict.untrusted);
    expect(j(mobile, mobileOk: true), NetworkVerdict.trusted);
    expect(j(const NetworkInfo()), NetworkVerdict.offline);
    expect(reconnectDelay(0), const Duration(seconds: 15));
    expect(reconnectDelay(2), const Duration(seconds: 60));
    expect(reconnectDelay(9), const Duration(seconds: 300));
  });

  test('smart select: the core formula, steady beats jumpy', () {
    final r = scoreSamples([100, 120, -1, 110, 100]);
    expect(r.medianMs, 110);
    expect(r.lossPct, 20);
    expect(r.jitterMs, 13);
    expect(r.score, 110 + 26 + 300);
    expect(scoreSamples([-1, -1]).usable, isFalse);
    final steady = scoreSamples([100, 101, 100, 99, 100]);
    final jumpy = scoreSamples([40, 160, 100, 30, 170]);
    expect(steady.score, lessThan(jumpy.score));
  });

  test('multi-hop: the same link the core writes', () {
    // core: publicbox.ChainLink(same arguments).
    const fromGo =
        'nyxchain://?entry=c3M6Ly9ZV1Z6TFRFeU9DMW5ZMjA2Y0dFQDEyNy4wLjAuMToxMDAxI0E'
        '&exit=dHJvamFuOi8vcHdAZXhhbXBsZS5jb206NDQzP3NlY3VyaXR5PXRscyNC'
        '#my%20chain';
    const entry = 'ss://YWVzLTEyOC1nY206cGE@127.0.0.1:1001#A';
    const exit = 'trojan://pw@example.com:443?security=tls#B';
    expect(chainLink(entry, exit, name: 'my chain'), fromGo);
    expect(parseChainLink(fromGo), (entry, exit));
    expect(parseChainLink('vless://x'), isNull);
  });

  test('profiles: bundles and their match check', () {
    final b = bundleOf(NyxProfile.privacy);
    expect(b.iranDirect, isFalse);
    expect(b.warp, isFalse);
    expect(bundleOf(NyxProfile.gaming).publicEngine['max_delay_ms'], 150);
    final config = <String, Object?>{
      'dns': {'servers': b.dns},
      'network': {'hello_split': 'auto', 'warp_enabled': false},
      'routing': {'enabled': false},
    };
    expect(bundleMatches(b, config, const {}), isTrue);
    expect(
      bundleMatches(b, config, const {
        'auto_switch': true,
        'max_delay_ms': 400,
      }),
      isTrue,
    );
    expect(bundleMatches(b, config, const {'max_delay_ms': 200}), isFalse);
    expect(
      bundleMatches(bundleOf(NyxProfile.speed), config, const {}),
      isFalse,
    );
  });

  test('smart split: app groups and presets', () {
    expect(groupOf('com.example.x', 'game'), AppGroup.games);
    expect(groupOf('com.supercell.clashroyale', null), AppGroup.games);
    expect(groupOf('com.google.android.youtube', null), AppGroup.video);
    expect(groupOf('com.spotify.music', null), AppGroup.audio);
    expect(groupOf('org.telegram.messenger', null), AppGroup.social);
    expect(groupOf('com.example.notes', null), AppGroup.other);
    expect(presetGroups('gaming'), {AppGroup.games});
    expect(presetGroups('streaming'), {AppGroup.video, AppGroup.audio});
  });

  testWidgets('settings: Advanced features section, every module off', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(500, 3000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    NyxSettingsPage.debugAndroid = true;
    addTearDown(() => NyxSettingsPage.debugAndroid = false);
    final core = CoreController(
      () async => throw const CoreUnavailable(CoreProblem.starting),
      pollInterval: const Duration(hours: 1),
    );
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: VpnApp.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: NyxSettingsPage(
            core: core,
            settings: AppSettings(),
            store: PublicConfigStore(),
          ),
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 500));
    final l = AppLocalizations.of(tester.element(find.byType(NyxSettingsPage)));
    expect(find.text(l.nyxAdvSection), findsOneWidget);
    await tester.tap(find.text(l.nyxAdvSection));
    await tester.pumpAndSettle();
    for (final t in [
      l.nyxAdvKill,
      l.nyxAdvSpeed,
      l.nyxAdvProfiles,
      l.nyxAdvSplit,
      l.nyxAdvStealth,
      l.nyxAdvHop,
      l.nyxAdvPrivacy,
    ]) {
      expect(find.text(t), findsOneWidget, reason: t);
    }
    final switches = tester.widgetList<Switch>(
      find.descendant(
        of: find
            .ancestor(
              of: find.text(l.nyxAdvKill),
              matching: find.byType(Column),
            )
            .first,
        matching: find.byType(Switch),
      ),
    );
    expect(switches.where((s) => s.value), isEmpty);
  });
}
