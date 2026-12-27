import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:arman_vpn/core/core_api.dart';
import 'package:arman_vpn/core/core_controller.dart';
import 'package:arman_vpn/core/models.dart';
import 'package:arman_vpn/l10n/app_localizations.dart';
import 'package:arman_vpn/nyx/usage_page.dart';
import 'package:arman_vpn/ui/app.dart';

void main() {
  test('Firefox left comes from the active account', () {
    const gb = 1 << 30;
    final accounts = [
      Account.fromJson({
        'id': 'a',
        'usage': {'limit_bytes': 50 * gb, 'remaining_bytes': 10 * gb},
      }),
      Account.fromJson({
        'id': 'b',
        'active': true,
        'usage': {'limit_bytes': 50 * gb, 'remaining_bytes': 40 * gb},
      }),
    ];
    expect(firefoxAllowance(accounts), (40 * gb, 50 * gb));
    expect(firefoxAllowance(const []), isNull);
    final f = UsageFacts(firefoxLeft: 40 * gb, firefoxLimit: 50 * gb);
    expect(f.firefoxUsed, closeTo(0.2, 1e-9));
    expect(clockText(const Duration(minutes: 45, seconds: 12)), '00:45:12');
  });

  testWidgets('the usage page shows without a core', (tester) async {
    final core = CoreController(
      () async => throw const CoreUnavailable(CoreProblem.starting),
      pollInterval: const Duration(hours: 1),
    );
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: VpnApp.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: UsagePage(core: core)),
      ),
    );
    await tester.pump(const Duration(milliseconds: 200));
    final l = AppLocalizations.of(tester.element(find.byType(UsagePage)));
    expect(find.text(l.nyxUsageToday), findsOneWidget);
    expect(find.textContaining(l.nyxUsageNotConnected), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });
}
