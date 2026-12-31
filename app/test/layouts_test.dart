import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:arman_vpn/nyx/nyx_layout.dart';
import 'package:arman_vpn/nyx/nyx_look.dart';
import 'package:arman_vpn/nyx/nyx_theme.dart';

/// The layouts of Themes › Layouts: saved and restored, their palettes
/// readable, AMOLED black and Dynamic color theirs alone.
void main() {
  test('Neon Glass is the default; a layout and its palettes are saved', () {
    expect(NyxLook.fresh.layoutValue, NyxLayout.neonGlass);
    expect(NyxLook.fresh.spec.layout, NyxLayout.neonGlass);
    final look = NyxLook.fresh
        .withLayout(NyxLayout.amoledPulse)
        .withLayoutPalette('mint')
        .copyWith(amoled: true, glassOpacity: 0.3, blur: 12);
    final back = NyxLook.fromJson(jsonDecode(jsonEncode(look.toJson())));
    expect(back.layoutValue, NyxLayout.amoledPulse);
    expect(back.paletteIdOf(NyxLayout.amoledPulse), 'mint');
    // Another layout keeps its own first combination.
    expect(back.paletteIdOf(NyxLayout.neonGlass), 'violetMagenta');
    expect(back.amoled, isTrue);
    expect(back.glassOpacity, 0.3);
    expect(back.blur, 12);
    expect(back.spec.layout, NyxLayout.amoledPulse);
    expect(back.spec.partner, amoledPulsePalettes[1].partner);
    // Back to Classic: the NX theme is as it was.
    final classic = back.withLayout(NyxLayout.classic);
    expect(classic.spec, NyxStyle.nxTeal.spec);
  });

  test('AMOLED black and Dynamic color are kept only with a layout', () {
    final saved = {
      'layout': 'neonGlass',
      'amoled': true,
      'dynamic_color': true,
    };
    final look = NyxLook.fromJson(saved);
    expect(look.amoled, isTrue);
    expect(look.dynamicColor, isTrue);
    final old = NyxLook.fromJson({...saved, 'layout': 'classic'});
    expect(old.amoled, isFalse);
    expect(old.dynamicColor, isFalse);
    expect(
      NyxLook.fromJson({'layout': 'nonsense'}).layoutValue,
      NyxLayout.classic,
    );
  });

  test('Dynamic color takes the wallpaper, a palette turns it off', () {
    addTearDown(() => NyxDynamic.color.value = null);
    final look = NyxLook.fresh
        .withLayout(NyxLayout.dynamicAurora)
        .copyWith(dynamicColor: true);
    // No wallpaper color: the chosen combination stays.
    expect(look.spec.partner, dynamicAuroraPalettes.first.partner);
    NyxDynamic.color.value = const Color(0xFF3D8BFF);
    final wall = dynamicPalette(const Color(0xFF3D8BFF));
    expect(look.spec.partner, wall.partner);
    expect(look.withLayoutPalette('flame').dynamicColor, isFalse);
  });

  test('every layout has at least five palettes, each readable', () {
    for (final layout in NyxLayout.designed) {
      expect(layout.palettes.length, greaterThanOrEqualTo(5));
      for (final p in layout.palettes) {
        for (final amoled in [false, true]) {
          final spec = NyxLook.fresh
              .withLayout(layout)
              .withLayoutPalette(p.id)
              .copyWith(amoled: amoled)
              .spec;
          for (final card in [spec.cardTop, spec.cardBottom, spec.baseBottom]) {
            final why = '${layout.name} ${p.id} amoled=$amoled';
            expect(
              contrastRatio(spec.text, card),
              greaterThanOrEqualTo(4.5),
              reason: '$why text',
            );
            expect(
              contrastRatio(spec.muted, card),
              greaterThanOrEqualTo(4.5),
              reason: '$why muted',
            );
            expect(
              contrastRatio(spec.accent, card),
              greaterThanOrEqualTo(3),
              reason: '$why accent',
            );
          }
        }
      }
    }
  });

  test('the layouts keep the boards\' corners', () {
    expect(NyxLayout.neonGlass.cardRadius, 24);
    expect(NyxLayout.neonGlass.navRadius, 32);
    expect(NyxLayout.amoledPulse.cardRadius, 14);
    expect(NyxLayout.amoledPulse.controlRadius, 6);
    expect(NyxLayout.dynamicAurora.cardRadius, 28);
    expect(NyxLayout.dynamicAurora.chipRadius, 10);
  });
}
