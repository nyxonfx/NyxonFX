import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:arman_vpn/l10n/app_localizations.dart';
import 'package:arman_vpn/nyx/signup_route.dart';
import 'package:arman_vpn/ui/app.dart';

void main() {
  test(
    'without the engine the route reports its steps and gives none',
    () async {
      final steps = <SignupStep>[];
      final address = await openSignupRoute(
        onStep: steps.add,
        alive: () => true,
        findFor: const Duration(milliseconds: 10),
      );
      expect(address, isNull);
      expect(steps.first, SignupStep.starting);
      expect(steps, contains(SignupStep.finding));
    },
  );

  test(
    'the official addresses are https and on the services\' own domains',
    () {
      for (final link in [...firefoxSignupLinks, ...protonSignupLinks]) {
        final uri = Uri.parse(link.url);
        expect(uri.scheme, 'https');
        expect(
          uri.host.endsWith('firefox.com') ||
              uri.host.endsWith('mozilla.org') ||
              uri.host.endsWith('proton.me') ||
              uri.host.endsWith('protonvpn.com'),
          isTrue,
          reason: link.url,
        );
      }
    },
  );

  testWidgets('the fallback panel offers another config, retry and links', (
    tester,
  ) async {
    var next = 0, retry = 0, system = 0;
    SignupLink? opened;
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: VpnApp.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: SignupLoadFallback(
            links: protonSignupLinks,
            onNext: () => next++,
            onRetry: () => retry++,
            onOpen: (l) => opened = l,
            onSystemBrowser: () => system++,
          ),
        ),
      ),
    );
    final l = AppLocalizations.of(
      tester.element(find.byType(SignupLoadFallback)),
    );
    await tester.tap(find.text(l.nyxSignupNextConfig));
    await tester.tap(find.text(l.nyxSignupRetry));
    await tester.ensureVisible(find.text(protonSignupLinks[1].label));
    await tester.tap(find.text(protonSignupLinks[1].label));
    await tester.ensureVisible(find.text(l.nyxSignupSystemBrowser));
    await tester.tap(find.text(l.nyxSignupSystemBrowser));
    expect([next, retry, system], [1, 1, 1]);
    expect(opened, protonSignupLinks[1]);
    // No fragmentation offer for a page that is not Mozilla's.
    expect(find.text(l.nyxSignupFragment), findsNothing);
  });
}
