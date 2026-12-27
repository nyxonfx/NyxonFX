import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:arman_vpn/l10n/app_localizations.dart';
import 'package:arman_vpn/nyx/config_share.dart';
import 'package:arman_vpn/ui/app.dart';

void main() {
  test('a config link makes a square QR code', () {
    final m = qrModules(
      'vless://11111111-2222-3333-4444-555555555555@example.com:443'
      '?security=reality&sni=www.example.com#NL',
    );
    expect(m, isNotNull);
    expect(m!.length, greaterThanOrEqualTo(21));
    expect(m.every((row) => row.length == m.length), isTrue);
    // The finder pattern's corner is dark.
    expect(m[0][0], isTrue);
  });

  testWidgets('the menu shares a config as QR', (tester) async {
    var deleted = 0;
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: VpnApp.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: Center(
            child: ConfigMenu(
              uri: 'ss://YWVzLTEyOC1nY206cHc@1.2.3.4:8388#a',
              name: 'A',
              onDelete: () => deleted++,
            ),
          ),
        ),
      ),
    );
    final l = AppLocalizations.of(tester.element(find.byType(ConfigMenu)));
    await tester.tap(find.byType(ConfigMenu));
    await tester.pumpAndSettle();
    expect(find.text(l.nyxDelete), findsOneWidget);
    await tester.tap(find.text(l.nyxShareQr));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('config-qr')), findsOneWidget);
    expect(find.text(l.nyxShareLink), findsOneWidget);
    expect(deleted, 0);
  });
}
