import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:arman_vpn/l10n/app_localizations.dart';
import 'package:arman_vpn/nyx/service_test.dart';
import 'package:arman_vpn/ui/app.dart';

void main() {
  test('the core\'s answer reads into states', () {
    final r = ServiceResult.parseList(
      '[{"id":"gemini","state":"blocked","delay_ms":420,"code":403},'
      '{"id":"youtube","state":"ok","delay_ms":180,"code":200},'
      '{"id":"claude","state":"fail","delay_ms":-1,"error":"timeout"}]',
    );
    expect(r.map((e) => e.state), [
      ServiceState.blocked,
      ServiceState.ok,
      ServiceState.fail,
    ]);
    expect(r[0].code, 403);
    expect(r[1].delayMs, 180);
  });

  testWidgets('the Test chip opens the sheet, tests once per session', (
    tester,
  ) async {
    var runs = 0;
    ServiceTests.run = (uri) async {
      runs++;
      return [
        const ServiceResult('gemini', ServiceState.blocked, 300, code: 403),
        const ServiceResult('chatgpt', ServiceState.ok, 210),
        const ServiceResult('claude', ServiceState.fail, -1),
        for (final id in serviceIds.skip(3))
          ServiceResult(id, ServiceState.ok, 99),
      ];
    };
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: VpnApp.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const Scaffold(
          body: Center(
            child: ServiceTestChip(uri: 'vless://x@h:443#a', name: 'A'),
          ),
        ),
      ),
    );
    final l = AppLocalizations.of(tester.element(find.byType(ServiceTestChip)));
    await tester.tap(find.text(l.nyxServiceTest));
    await tester.pumpAndSettle();
    expect(runs, 1);
    expect(find.text('Gemini'), findsOneWidget);
    expect(find.text(l.nyxServiceBlocked), findsOneWidget);
    expect(find.text(l.nyxServiceFail), findsOneWidget);
    expect(find.textContaining('210'), findsOneWidget);
    // The chip now shows how many answered.
    expect(find.text('\u20665/7\u2069'), findsOneWidget);
    // Opening it again shows the cached results without a new test.
    Navigator.of(tester.element(find.text('Gemini'))).pop();
    await tester.pumpAndSettle();
    await tester.tap(find.byType(ServiceTestChip));
    await tester.pumpAndSettle();
    expect(runs, 1);
  });
}
