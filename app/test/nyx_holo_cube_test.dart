import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:arman_vpn/nyx/nyx_holo_cube.dart';
import 'package:arman_vpn/nyx/nyx_liquid_orb.dart';

Widget _app(Widget child, {bool still = false}) => MaterialApp(
  home: MediaQuery(
    data: MediaQueryData(disableAnimations: still),
    child: Scaffold(body: Center(child: child)),
  ),
);

void main() {
  testWidgets('the cube taps, and idles without ticking', (tester) async {
    var taps = 0;
    Widget cube({required bool on, required bool busy}) => NyxHoloCube(
      on: on,
      busy: busy,
      onTap: () => taps++,
      edge: const Color(0xFF9059FF),
      halo: const Color(0xFFFF7139),
    );
    await tester.pumpWidget(_app(cube(on: false, busy: false)));
    expect(tester.hasRunningAnimations, isFalse);
    await tester.tap(find.byType(NyxHoloCube));
    await tester.pumpAndSettle();
    expect(taps, 1);
    // Connecting loops.
    await tester.pumpWidget(_app(cube(on: false, busy: true)));
    await tester.pump(const Duration(milliseconds: 100));
    expect(tester.hasRunningAnimations, isTrue);
    // Connected settles: nothing ticks once locked.
    await tester.pumpWidget(_app(cube(on: true, busy: false)));
    await tester.pumpAndSettle();
    expect(tester.hasRunningAnimations, isFalse);
  });

  testWidgets('less motion: connecting is a still frame', (tester) async {
    await tester.pumpWidget(
      _app(
        const NyxHoloCube(
          on: false,
          busy: true,
          onTap: null,
          edge: Color(0xFF6D4AFF),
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
