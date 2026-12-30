import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:arman_vpn/nyx/action_splash.dart';

/// The splash at a phone's size (412 x 915, 2x), its artwork decoded.
Future<void> pumpSplash(
  WidgetTester tester, {
  required VoidCallback onDone,
  VoidCallback? onReady,
  bool Function()? isReady,
  bool full = false,
}) async {
  tester.view.physicalSize = const Size(824, 1830);
  tester.view.devicePixelRatio = 2;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MediaQuery(
      data: MediaQueryData.fromView(tester.view),
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: NyxActionSplash(
          onDone: onDone,
          onReady: onReady,
          isReady: isReady,
          fullEffects: full,
        ),
      ),
    ),
  );
  // The image decodes in real time.
  await tester.runAsync(() => Future<void>.delayed(const Duration(seconds: 1)));
  await tester.pump();
}

void main() {
  testWidgets('the splash plays its timeline, then hands over', (tester) async {
    var ready = 0, done = 0;
    await pumpSplash(
      tester,
      onReady: () => ready++,
      onDone: () => done++,
      full: true,
    );
    for (var ms = 0; ms < 2300; ms += 100) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(ready, 0, reason: 'still playing at 2.3 s');
    expect(done, 0);
    await tester.pump(const Duration(milliseconds: 300));
    expect(ready, 1, reason: 'leaving at 2.4 s');
    expect(done, 0);
    for (var i = 0; i < 6; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(done, 1, reason: 'gone by 3.2 s');
    expect(tester.takeException(), isNull);
  });

  testWidgets('a tap skips the splash', (tester) async {
    var done = 0;
    await pumpSplash(tester, onDone: () => done++);
    await tester.pump(const Duration(milliseconds: 500));
    await tester.tap(find.byType(NyxActionSplash));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));
    await tester.pump(const Duration(milliseconds: 300));
    expect(done, 1);
  });

  testWidgets('the bar waits for the app, up to a limit', (tester) async {
    var done = 0;
    var appReady = false;
    await pumpSplash(tester, onDone: () => done++, isReady: () => appReady);
    for (var ms = 0; ms < 3000; ms += 100) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(done, 0, reason: 'the app is not ready');
    appReady = true;
    for (var ms = 0; ms < 700; ms += 100) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(done, 1);

    // Never ready: it leaves after its time limit anyway.
    done = 0;
    await tester.pumpWidget(const SizedBox());
    await pumpSplash(tester, onDone: () => done++, isReady: () => false);
    for (var ms = 0; ms < 5000; ms += 100) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(done, 1);
  });
}
