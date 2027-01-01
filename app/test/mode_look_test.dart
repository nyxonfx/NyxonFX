import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:nyxonfx/nyx/nyx_layout.dart';
import 'package:nyxonfx/nyx/nyx_look.dart';
import 'package:nyxonfx/nyx/nyx_mode_look.dart';
import 'package:nyxonfx/nyx/nyx_theme.dart';

/// The Firefox home wears Proton Secure Core (the main design), the Proton
/// home Dynamic Aurora in Northern Green; Public Configs keeps the chosen
/// look, and the NX text colors follow whichever is on screen.
void main() {
  final light = NyxLook.fresh
      .withLayout(NyxLayout.classic)
      .withStyle(NyxStyle.nxLight);

  test('Firefox is Proton Secure Core, Proton Aurora in Northern Green', () {
    expect(modeLook(light, 0), isNull);
    final fx = modeLook(light, 1)!.spec;
    expect(fx.layout, NyxLayout.protonCore);
    expect(fx.partner, protonCorePalettes.first.partner);
    expect(fx.light, isFalse);
    final proton = modeLook(light, 2)!.spec;
    expect(proton.layout, NyxLayout.dynamicAurora);
    expect(proton.partner, northernGreenPalette.partner);
    expect(proton.ink, northernGreenPalette.ink);
    // The user's own Aurora choice is not changed by the modes.
    final chosen = NyxLook.fresh
        .withLayout(NyxLayout.dynamicAurora)
        .withLayoutPalette('flame');
    expect(modeLook(chosen, 2)!.spec.partner, northernGreenPalette.partner);
    expect(chosen.spec.partner, isNot(northernGreenPalette.partner));
    // Northern Green is not offered on the Themes page.
    expect(
      NyxLayout.dynamicAurora.palettes.map((p) => p.id),
      isNot(contains('northernGreen')),
    );
  });

  test('Northern Green is readable on its cards', () {
    final spec = modeLook(NyxLook.fresh, 2)!.spec;
    for (final card in [spec.cardTop, spec.cardBottom, spec.baseBottom]) {
      expect(contrastRatio(spec.text, card), greaterThanOrEqualTo(4.5));
      expect(contrastRatio(spec.accent, card), greaterThanOrEqualTo(3));
    }
  });

  testWidgets('the scope switches the look, the theme and the NX inks', (
    tester,
  ) async {
    NyxColors.useSpec(light.spec);
    addTearDown(() {
      NyxColors.scopeSpec(null);
      NyxColors.useSpec(NyxLook.fresh.spec);
    });
    late NyxScope scope;
    late Color primary;
    late Color text;
    Widget app(int mode) => NyxScope(
      look: light,
      child: MaterialApp(
        home: NyxModeLook(
          mode: mode,
          child: Builder(
            builder: (context) {
              scope = NyxScope.of(context);
              primary = Theme.of(context).colorScheme.primary;
              text = NyxColors.text;
              return const SizedBox();
            },
          ),
        ),
      ),
    );

    await tester.pumpWidget(app(2));
    await tester.pump();
    final proton = modeLook(light, 2)!.spec;
    expect(scope.look.spec.layout, NyxLayout.dynamicAurora);
    expect(scope.accent, proton.accent);
    expect(primary, proton.accent);
    expect(text, northernGreenPalette.ink);
    expect(NyxColors.light, isFalse);

    await tester.pumpWidget(app(1));
    await tester.pump();
    expect(scope.look.spec.layout, NyxLayout.protonCore);
    expect(scope.look.spec.partner, protonCorePalettes.first.partner);
    expect(text, protonCorePalettes.first.ink);

    // Public Configs: the chosen (light) look and its dark ink come back.
    await tester.pumpWidget(app(0));
    await tester.pump();
    expect(scope.look.layoutValue, NyxLayout.classic);
    expect(NyxColors.scoped, isNull);
    expect(NyxColors.light, isTrue);
    expect(text, NyxColors.inkText);

    // Leaving the home gives the app's inks back too.
    await tester.pumpWidget(app(2));
    expect(NyxColors.scoped, isNotNull);
    await tester.pumpWidget(const SizedBox());
    expect(NyxColors.scoped, isNull);
    expect(NyxColors.text, NyxColors.inkText);
  });
}
