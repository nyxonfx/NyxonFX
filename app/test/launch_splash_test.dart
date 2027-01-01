import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:video_player/video_player.dart';

import 'package:nyxonfx/l10n/app_localizations.dart';
import 'package:nyxonfx/nyx/nyx_video_splash.dart';
import 'package:nyxonfx/nyx/onboarding.dart';

/// The launch video falls back to the painted splash where it cannot play:
/// Windows and Linux, or a video that is not ready in time.
void main() {
  Widget app(Widget child) => MaterialApp(
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: child,
  );

  testWidgets('no video player on this platform: the painted splash', (
    tester,
  ) async {
    var done = 0;
    await tester.pumpWidget(
      app(NyxLaunchSplash(supported: false, onDone: () => done++)),
    );
    expect(find.byType(NyxSplash), findsOneWidget);
    for (var i = 0; i < 30; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(done, 1);
  });

  testWidgets('a video that fails to start: the painted splash', (
    tester,
  ) async {
    var done = 0;
    await tester.pumpWidget(
      app(
        NyxLaunchSplash(
          supported: true,
          // No platform video player in tests: initialize throws.
          controllerFactory: () =>
              VideoPlayerController.asset('assets/splash/missing.mp4'),
          onDone: () => done++,
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 1600));
    await tester.pump();
    expect(find.byType(NyxSplash), findsOneWidget);
    for (var i = 0; i < 30; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(done, 1);
  });

  test('the video plays on the phone and Mac platforms only', () {
    expect(nyxSplashVideo, 'assets/splash/nyx_splash.mp4');
    // The test host is Linux: the painted splash.
    expect(nyxSplashVideoSupported, isFalse);
  });
}
