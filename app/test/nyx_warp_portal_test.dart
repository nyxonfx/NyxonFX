import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:arman_vpn/nyx/nyx_warp_portal.dart';
import 'package:arman_vpn/nyx/nyx_liquid_orb.dart';

Widget _app(Widget child, {bool still = false}) => MaterialApp(
  home: MediaQuery(
    data: MediaQueryData(disableAnimations: still),
    child: Scaffold(body: Center(child: child)),
  ),
);

void main() {
  testWidgets('the portal taps, and idles without ticking', (tester) async {
    var taps = 0;
    Widget portal({required bool on, required bool busy}) => NyxWarpPortal(
      on: on,
      busy: busy,
      onTap: () => taps++,
      accent: const Color(0xFF9059FF),
      glow: const Color(0xFFFF7139),
    );
    await tester.pumpWidget(_app(portal(on: false, busy: false)));
    expect(tester.hasRunningAnimations, isFalse);
    await tester.tap(find.byType(NyxWarpPortal));
    await tester.pumpAndSettle();
    expect(taps, 1);
    // Connecting loops.
    await tester.pumpWidget(_app(portal(on: false, busy: true)));
    await tester.pump(const Duration(milliseconds: 100));
    expect(tester.hasRunningAnimations, isTrue);
    // Connected settles: nothing ticks once locked.
    await tester.pumpWidget(_app(portal(on: true, busy: false)));
    await tester.pumpAndSettle();
    expect(tester.hasRunningAnimations, isFalse);
  });

  testWidgets('less motion: connecting is a still frame', (tester) async {
    await tester.pumpWidget(
      _app(
        const NyxWarpPortal(
          on: false,
          busy: true,
          onTap: null,
          accent: Color(0xFF6D4AFF),
        ),
        still: true,
      ),
    );
    await tester.pump(const Duration(milliseconds: 100));
    expect(tester.hasRunningAnimations, isFalse);
  });

  testWidgets('the orb settles after connecting and idles off', (tester) async {
    Widget orb({required bool on, required bool busy}) =>
        NyxLiquidOrb(on: on, busy: busy, onTap: () {});
    await tester.pumpWidget(_app(orb(on: false, busy: false)));
    expect(tester.hasRunningAnimations, isFalse);
    await tester.pumpWidget(_app(orb(on: false, busy: true)));
    await tester.pump(const Duration(milliseconds: 100));
    expect(tester.hasRunningAnimations, isTrue);
    await tester.pumpWidget(_app(orb(on: true, busy: false)));
    await tester.pump(const Duration(seconds: 9));
    await tester.pumpAndSettle();
    expect(tester.hasRunningAnimations, isFalse);
  });
}
