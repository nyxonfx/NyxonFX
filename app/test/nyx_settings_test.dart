import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:arman_vpn/app_settings.dart';
import 'package:arman_vpn/core/core_api.dart';
import 'package:arman_vpn/core/core_controller.dart';
import 'package:arman_vpn/l10n/app_localizations.dart';
import 'package:arman_vpn/nyx/nyx_settings_page.dart';
import 'package:arman_vpn/nyx/public_configs.dart';
import 'package:arman_vpn/ui/app.dart';

Future<AppLocalizations> _pump(
  WidgetTester tester, {
  bool android = false,
}) async {
  tester.view.physicalSize = const Size(500, 2400);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  NyxSettingsPage.debugAndroid = android;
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
          onOpenClassic: () {},
        ),
      ),
    ),
  );
  await tester.pump(const Duration(milliseconds: 500));
  return AppLocalizations.of(tester.element(find.byType(NyxSettingsPage)));
}

void main() {
  testWidgets('settings: five sections and About, each setting once', (
    tester,
  ) async {
    final l = await _pump(tester, android: true);
    for (final title in [
      l.nyxSecConnection,
      l.nyxSecRouting,
      l.nyxSecAppearance,
      l.nyxSecTools,
      l.nyxSecAdvanced,
      l.nyxSecAbout,
    ]) {
      expect(find.text(title), findsOneWidget, reason: title);
    }
    // Connection opens first.
    expect(find.text(l.nyxAutoConnect), findsOneWidget);
    expect(find.text(l.nyxKillSwitch), findsOneWidget);
    expect(find.text(l.nyxReconnect), findsOneWidget);

    Future<void> open(String section) async {
      await tester.tap(find.text(section));
      await tester.pumpAndSettle();
    }

    await open(l.nyxSecRouting);
    // One switch for Iranian sites; the old Data Saver and Bypass Iran
    // rows are gone.
    expect(find.text(l.nyxIranDirect), findsOneWidget);
    expect(find.text(l.nyxBypassIran), findsNothing);
    expect(find.text(l.nyxDataSaver), findsNothing);
    expect(find.text(l.nyxSecureDns), findsOneWidget);

    await open(l.nyxSecTools);
    expect(find.text(l.nyxDiagnose), findsOneWidget);
    expect(find.text(l.nyxBackupRestore), findsOneWidget);
    expect(find.text(l.nyxShortcuts), findsOneWidget);
    expect(find.text(l.nyxClearCache), findsOneWidget);
    // Merged into Diagnose and Backup & Restore.
    expect(find.text(l.nyxDoctor), findsNothing);
    expect(find.text(l.nyxBackup), findsNothing);
    expect(find.text(l.nyxEdgePanelShortcut), findsNothing);

    await open(l.nyxSecAdvanced);
    // The classic dashboard and every network setting: one entry.
    expect(find.text(l.nyxNetworkDashboard), findsOneWidget);
    expect(find.text(l.nyxClassicDashboard), findsNothing);
    expect(find.text(l.nyxAdvanced), findsNothing);
    expect(find.text(l.tunMtu), findsOneWidget);
    expect(find.text(l.nyxIpVersion), findsOneWidget);
    expect(find.text(l.nyxConnectionType), findsOneWidget);

    // The credit stays.
    await tester.drag(find.byType(ListView).first, const Offset(0, -6000));
    await tester.pumpAndSettle();
    expect(find.textContaining('Ramin'), findsWidgets);
  });

  testWidgets('settings: Backup & Restore holds every copy in and out', (
    tester,
  ) async {
    final l = await _pump(tester);
    await tester.tap(find.text(l.nyxSecTools));
    await tester.pumpAndSettle();
    await tester.tap(find.text(l.nyxBackupRestore));
    await tester.pumpAndSettle();
    expect(find.text(l.nyxBackup), findsOneWidget);
    expect(find.text(l.nyxRestore), findsOneWidget);
    expect(find.text(l.nyxExportConfigs), findsOneWidget);
    expect(find.text(l.nyxSubscriptionBackup), findsOneWidget);
    expect(find.text(l.nyxImportConfigs), findsOneWidget);
    expect(find.text(l.nyxAccountsBackup), findsOneWidget);
  });
}
