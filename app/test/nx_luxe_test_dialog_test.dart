import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:nyxonfx/l10n/app_localizations.dart';
import 'package:nyxonfx/nyx/compat_test.dart';
import 'package:nyxonfx/nyx/nx_luxe_test_dialog.dart';
import 'package:nyxonfx/ui/app.dart';

Widget _host(NxLuxeProbe probe, {Locale locale = const Locale('en')}) =>
    MaterialApp(
      locale: locale,
      localizationsDelegates: VpnApp.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(
        body: NxLuxeTestDialog(
          subtitle: 'WireGuard · Zurich · 33 ms',
          probe: probe,
        ),
      ),
    );

Finder _badge(String label, Color c) => find.byWidgetPredicate(
  (w) => w is Text && w.data == label && w.style?.color == c,
);

void main() {
  test('compat states map to NX Luxe verdicts', () {
    expect(nxVerdictOf(CompatStatus.ok), NxVerdict.good);
    expect(nxVerdictOf(CompatStatus.slow), NxVerdict.uncertain);
    expect(nxVerdictOf(CompatStatus.unknown), NxVerdict.uncertain);
    expect(nxVerdictOf(CompatStatus.failed), NxVerdict.fail);
    expect(nxVerdictOf(CompatStatus.testing), NxVerdict.pending);
  });

  testWidgets('fake results show NX and NG badges; retest runs again', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.5;
    addTearDown(tester.view.reset);
    var runs = 0;
    Stream<Map<String, NxVerdict>> probe() async* {
      runs++;
      yield {
        'youtube': NxVerdict.good,
        'telegram': NxVerdict.good,
        'spotify': NxVerdict.good,
        'soundcloud': NxVerdict.uncertain,
        'gemini': NxVerdict.good,
        'chatgpt': NxVerdict.fail,
        'instagram': NxVerdict.uncertain,
        'x': NxVerdict.good,
      };
    }

    await tester.pumpWidget(_host(probe));
    await tester.pumpAndSettle();
    final l = AppLocalizations.of(
      tester.element(find.byType(NxLuxeTestDialog)),
    );
    expect(find.text(l.nxLuxeTitle), findsOneWidget);
    expect(find.text('NX LUXE'), findsOneWidget);
    expect(find.text('YouTube'), findsOneWidget);
    expect(find.text('SoundCloud'), findsOneWidget);
    // Badges, plus one of each in the legend.
    expect(_badge('NX', NxLuxe.gold), findsNWidgets(5 + 1));
    expect(_badge('NG', NxLuxe.cyan), findsNWidgets(2 + 1));
    expect(_badge('NG', NxLuxe.red), findsNWidgets(1 + 1));
    expect(runs, 1);
    await tester.tap(find.byKey(const ValueKey('nx-luxe-retest')));
    await tester.pumpAndSettle();
    expect(runs, 2);
  });

  testWidgets('pending rows animate, then unanswered ones read unclear (RTL)', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.5;
    addTearDown(tester.view.reset);
    final ctl = StreamController<Map<String, NxVerdict>>();
    await tester.pumpWidget(
      _host(() => ctl.stream, locale: const Locale('fa')),
    );
    await tester.pump();
    expect(find.text('تست کلید اتصال'), findsOneWidget);
    expect(find.text('··'), findsNWidgets(nxLuxeServices.length));
    ctl.add({'youtube': NxVerdict.good});
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('··'), findsNWidgets(nxLuxeServices.length - 1));
    await ctl.close();
    await tester.pumpAndSettle();
    expect(find.text('··'), findsNothing);
    expect(
      _badge('NG', NxLuxe.cyan),
      findsNWidgets(nxLuxeServices.length - 1 + 1),
    );
    expect(tester.takeException(), isNull);
  });
}
