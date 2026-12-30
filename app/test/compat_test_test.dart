import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:arman_vpn/l10n/app_localizations.dart';
import 'package:arman_vpn/nyx/compat_test.dart';
import 'package:arman_vpn/nyx/compat_test_ui.dart';
import 'package:arman_vpn/ui/app.dart';

/// The core's answer for one route: [states] by service id, as
/// (state, delay, reason).
String coreAnswer({
  required bool ok,
  int delay = 120,
  int loss = 0,
  String protocol = 'vless',
  String encryption = 'reality',
  Map<String, (String, int, String)> states = const {},
}) => jsonEncode({
  'route': {
    'ok': ok,
    'delay_ms': ok ? delay : -1,
    'loss_pct': ok ? loss : 100,
    'samples': 3,
    'encryption': encryption,
    'protocol': protocol,
  },
  'services': [
    for (final e in states.entries)
      {
        'id': e.key,
        'state': e.value.$1,
        'delay_ms': e.value.$2,
        'reason': e.value.$3,
        'dests': [
          {
            'host': '${e.key}.example',
            'state': e.value.$1,
            'delay_ms': e.value.$2,
          },
        ],
      },
  ],
  'tested_at': '2026-12-30T06:00:00Z',
});

void main() {
  final t = CompatTester.instance;
  setUp(t.resetForTest);

  test('the core\'s answer reads into a route', () {
    final r = CompatRoute.parse(
      coreAnswer(
        ok: true,
        states: {
          'youtube': ('ok', 180, ''),
          'chatgpt': ('blocked', 90, 'region'),
          'tiktok': ('fail', -1, 'timeout'),
          'signal': ('unknown', -1, 'not_checkable'),
          'x': ('slow', 2100, 'slow'),
        },
      ),
      index: 2,
      uri: 'vless://secret@1.2.3.4:443#DE',
      country: 'DE',
    )!;
    expect(r.label, 'VLESS-Reality-DE');
    expect(r.services['youtube']!.status, CompatStatus.ok);
    expect(r.services['chatgpt']!.status, CompatStatus.failed);
    expect(r.services['chatgpt']!.reason, 'region');
    expect(r.services['tiktok']!.status, CompatStatus.failed);
    expect(r.services['signal']!.status, CompatStatus.unknown);
    expect(r.services['x']!.status, CompatStatus.slow);
    expect(r.answered, 2);
    expect(r.stable, isTrue);
    expect(r.shortId, hasLength(8));
    expect(CompatRoute.parse('nope', index: 1, uri: 'x'), isNull);
  });

  test('routes rank by state, then stability, then latency', () {
    CompatRoute route(int i, String state, int delay, int loss) =>
        CompatRoute.parse(
          coreAnswer(
            ok: true,
            loss: loss,
            delay: delay,
            states: {'yt': (state, delay, '')},
          ),
          index: i,
          uri: 'u$i',
        )!;
    final slowFast = route(1, 'slow', 50, 0);
    final okLossy = route(2, 'ok', 100, 30);
    final okSlow = route(3, 'ok', 400, 0);
    final okFast = route(4, 'ok', 150, 0);
    final ranked = rankRoutesFor('yt', [slowFast, okLossy, okSlow, okFast]);
    expect(ranked.map((r) => r.index), [4, 3, 2, 1]);
  });

  test(
    'a run tests routes step by step and an alternate for failures',
    () async {
      final calls = <String>[];
      CompatTester.candidates = (n) async => [
        for (var i = 1; i <= n; i++)
          CompatCandidate('vless://u$i@h$i:443', country: 'DE'),
      ];
      CompatTester.runner = (uri, services, options) async {
        calls.add(uri);
        final ids = [
          for (final s in jsonDecode(services) as List)
            (s as Map)['id'] as String,
        ];
        expect(jsonDecode(options), containsPair('light', false));
        return coreAnswer(
          ok: true,
          delay: 100 + calls.length * 10,
          states: {
            for (final id in ids)
              // TikTok fails everywhere but on the alternate route (the 4th).
              id: id == 'tiktok'
                  ? (calls.length == 4
                        ? ('ok', 300, '')
                        : ('fail', -1, 'timeout'))
                  : ('ok', 100 + calls.length * 10, ''),
          },
        );
      };
      await t.run(mode: CompatMode.quick);
      // Quick: three routes, then one alternate for TikTok.
      expect(calls, hasLength(4));
      expect(t.statusOf('youtube'), CompatStatus.ok);
      expect(t.bestRouteFor('youtube')!.index, 1);
      expect(t.statusOf('tiktok'), CompatStatus.ok);
      expect(t.bestRouteFor('tiktok')!.index, 4);
      // Full-only services were not tested this time.
      expect(t.statusOf('wikipedia'), CompatStatus.untested);
      expect(t.history, hasLength(1));
      expect(t.history.single.successPct, 100);
      expect(t.lastRun, isNotNull);
      final report = t.safeReport(
        statusText: (s) => s.name,
        reasonText: (r) => r,
      );
      expect(report, contains('YouTube: ok'));
      expect(report, isNot(contains('vless://')));
      expect(report, isNot(contains('h1')));
    },
  );

  test('low-data runs one route, light requests, five services', () async {
    String? opts;
    var n = 0;
    CompatTester.candidates = (k) async => [
      for (var i = 0; i < k; i++) CompatCandidate('vless://u$i@h:443'),
    ];
    CompatTester.runner = (uri, services, options) async {
      opts = options;
      n++;
      final list = jsonDecode(services) as List;
      expect(list.length, lessThanOrEqualTo(5));
      for (final s in list) {
        expect(((s as Map)['urls'] as List).length, 1);
      }
      return coreAnswer(
        ok: true,
        states: {
          for (final s in list) (s as Map)['id'] as String: ('ok', 90, ''),
        },
      );
    };
    t.lowData = true;
    await t.run();
    expect(n, 1);
    expect(jsonDecode(opts!), containsPair('light', true));
  });

  test('no route to test: unknown, with the reason', () async {
    CompatTester.candidates = (n) async => [];
    await t.run();
    expect(t.statusOf('youtube'), CompatStatus.unknown);
    expect(t.reasonOf('youtube'), 'no_engine');
  });

  test('settings and the user\'s own services', () {
    expect(CompatTester.customService('', 'https://a.example'), isNull);
    expect(CompatTester.customService('A', 'http://a.example'), isNull);
    expect(t.addCustom('My site', 'https://my.example/'), isTrue);
    expect(t.addCustom('My site', 'https://my.example/'), isFalse);
    t.setEnabled('tiktok', false);
    expect(
      t.servicesFor(CompatMode.quick).map((s) => s.id),
      isNot(contains('tiktok')),
    );
    expect(
      t.servicesFor(CompatMode.quick).map((s) => s.name),
      contains('My site'),
    );
    final saved = jsonDecode(jsonEncode(t.prefsJson())) as Map;
    t.resetForTest();
    t.applyPrefs(saved);
    expect(t.disabled, contains('tiktok'));
    expect(t.custom.single.name, 'My site');
    final full = t.servicesFor(CompatMode.full);
    expect(full.length, greaterThan(t.servicesFor(CompatMode.quick).length));
  });

  testWidgets(
    'the matrix card shows routes and apps; CONFIG TEST opens the panel',
    (tester) async {
      tester.view.physicalSize = const Size(800, 2400);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      CompatTester.candidates = (n) async => [
        CompatCandidate('vless://u@h:443', country: 'NL'),
      ];
      CompatTester.runner = (uri, services, options) async => coreAnswer(
        ok: true,
        states: {
          for (final s in jsonDecode(services) as List)
            (s as Map)['id'] as String: s['id'] == 'tiktok'
                ? ('fail', -1, 'timeout')
                : ('ok', 95, ''),
        },
      );
      await t.run();
      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('fa'),
          localizationsDelegates: VpnApp.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const Scaffold(
            body: SingleChildScrollView(child: CompatMatrixCard()),
          ),
        ),
      );
      final l = AppLocalizations.of(
        tester.element(find.byType(CompatMatrixCard)),
      );
      expect(find.text(l.nyxCompatMatrix), findsOneWidget);
      expect(find.text('VLESS-Reality-NL'), findsOneWidget);
      expect(find.text('com.google.android.youtube'), findsOneWidget);
      // Keep the panel from starting another run by itself.
      CompatTester.runner = (uri, services, options) async => null;
      await tester.tap(find.byKey(const ValueKey('compat-config-test')));
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));
      expect(find.text(l.nyxCompatTitle), findsWidgets);
      expect(find.text(l.nyxCompatDisclaimer), findsOneWidget);
      expect(find.text(l.nyxCompatRetest), findsOneWidget);
    },
  );

  testWidgets('a failed service shows × and the word, with the reason', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(800, 3000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    CompatTester.candidates = (n) async => [CompatCandidate('vless://u@h:443')];
    CompatTester.runner = (uri, services, options) async => coreAnswer(
      ok: true,
      states: {
        for (final s in jsonDecode(services) as List)
          (s as Map)['id'] as String: s['id'] == 'tiktok'
              ? ('fail', -1, 'timeout')
              : ('ok', 95, ''),
      },
    );
    await t.run();
    t.animations = false;
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: VpnApp.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const Scaffold(body: CompatPanel()),
      ),
    );
    final l = AppLocalizations.of(tester.element(find.byType(CompatPanel)));
    expect(find.text(l.nyxCompatFailed), findsWidgets);
    expect(find.text('×'), findsWidgets);
    expect(find.text(l.nyxCompatReasonTimeout), findsWidgets);
    expect(find.text(l.nyxCompatConnect), findsWidgets);
    expect(find.text(l.nyxCompatDetails), findsWidgets);
  });
}
