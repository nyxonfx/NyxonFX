import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:nyxonfx/nyx/nyx_layout.dart';
import 'package:nyxonfx/nyx/nyx_look.dart';
import 'package:nyxonfx/nyx/nyx_theme.dart';

/// The layouts of Themes › Layouts: saved and restored, their palettes
/// readable, AMOLED black and Dynamic color theirs alone.
void main() {
  test(
    'Proton Secure Core is the default; a layout and its palettes are saved',
    () {
      expect(NyxLook.fresh.layoutValue, NyxLayout.protonCore);
      expect(NyxLook.fresh.spec.layout, NyxLayout.protonCore);
      final look = NyxLook.fresh
          .withLayout(NyxLayout.neonGlass)
          .withLayoutPalette('cyberBlue')
          .copyWith(amoled: true, glassOpacity: 0.3, blur: 12);
      final back = NyxLook.fromJson(jsonDecode(jsonEncode(look.toJson())));
      expect(back.layoutValue, NyxLayout.neonGlass);
      expect(back.paletteIdOf(NyxLayout.neonGlass), 'cyberBlue');
      // Another layout keeps its own first combination.
      expect(back.paletteIdOf(NyxLayout.earthOrbit), 'slateTeal');
      expect(back.amoled, isTrue);
      expect(back.glassOpacity, 0.3);
      expect(back.blur, 12);
      expect(back.spec.layout, NyxLayout.neonGlass);
      expect(back.spec.partner, neonGlassPalettes[1].partner);
      // Back to Classic: the NX theme is as it was.
      final classic = back.withLayout(NyxLayout.classic);
      expect(classic.spec, NyxStyle.nxTeal.spec);
    },
  );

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
      NyxLayout.protonCore,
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
    expect(NyxLayout.protonCore.cardRadius, 24);
    expect(NyxLayout.amoledPulse.controlRadius, 6);
    expect(NyxLayout.dynamicAurora.cardRadius, 28);
    expect(NyxLayout.dynamicAurora.chipRadius, 10);
    expect(NyxLayout.earthOrbit.cardRadius, 24);
    expect(NyxLayout.earthOrbit.tileRadius, 18);
    expect(NyxLayout.earthOrbit.controlRadius, 16);
    expect(NyxLayout.mintShield.cardRadius, 24);
  });

  test('Earth Orbit and Mint Shield are saved with their colors', () {
    expect(NyxLayout.designed, contains(NyxLayout.earthOrbit));
    expect(NyxLayout.designed, contains(NyxLayout.mintShield));
    for (final (layout, palette) in [
      (NyxLayout.earthOrbit, 'midnightBlue'),
      (NyxLayout.mintShield, 'violet'),
    ]) {
      final look = NyxLook.fresh.withLayout(layout).withLayoutPalette(palette);
      final back = NyxLook.fromJson(jsonDecode(jsonEncode(look.toJson())));
      expect(back.layoutValue, layout);
      expect(back.paletteIdOf(layout), palette);
      expect(back.spec.layout, layout);
    }
    // The boards' defaults: muted teal on slate, mint on black.
    final orbit = NyxLook.fresh.withLayout(NyxLayout.earthOrbit).spec;
    expect(orbit.partner, const Color(0xFF9B8CFF));
    expect(orbit.cardTop.computeLuminance(), lessThan(0.05));
    final mint = NyxLook.fresh.withLayout(NyxLayout.mintShield).spec;
    expect(mint.baseBottom, Colors.black);
    expect(mint.accent, const Color(0xFF2EE6B8));
    // Saved looks from before them are unchanged.
    expect(
      NyxLook.fromJson({'layout': 'neonGlass'}).layoutValue,
      NyxLayout.neonGlass,
    );
  });

  test('new installs and retired choices get Proton Secure Core', () {
    expect(NyxLayout.main, NyxLayout.protonCore);
    expect(NyxLayout.designed.first, NyxLayout.protonCore);
    // Classic and AMOLED Pulse are no longer offered...
    expect(NyxLayout.designed, isNot(contains(NyxLayout.classic)));
    expect(NyxLayout.designed, isNot(contains(NyxLayout.amoledPulse)));
    // ...and a saved choice of either loads as the main design.
    for (final saved in <Map<String, Object?>>[
      {},
      {'layout': 'classic', 'style': 'nxGold', 'amoled': true},
      {'layout': 'amoledPulse', 'amoled': true, 'dynamic_color': true},
    ]) {
      final look = NyxLook.fromJson(saved);
      expect(look.layoutValue, NyxLayout.protonCore, reason: '$saved');
      expect(look.amoled, isFalse);
      expect(look.dynamicColor, isFalse);
      expect(look.spec.layout, NyxLayout.protonCore);
    }
    expect(NyxLook.fromJson(null).layoutValue, NyxLayout.protonCore);
    // Its first colors are Northern Green, on near-black charcoal.
    final spec = NyxLook.fresh.spec;
    expect(spec.partner, northernGreenPalette.partner);
    expect(spec.baseBottom.computeLuminance(), lessThan(0.01));
  });

  test('Ember Orbit is an extra choice in orange and amber', () {
    expect(NyxLayout.designed, contains(NyxLayout.emberOrbit));
    expect(NyxLook.fresh.layoutValue, isNot(NyxLayout.emberOrbit));
    final look = NyxLook.fresh.withLayout(NyxLayout.emberOrbit);
    final back = NyxLook.fromJson(jsonDecode(jsonEncode(look.toJson())));
    expect(back.layoutValue, NyxLayout.emberOrbit);
    expect(back.spec.accent, const Color(0xFFFF7A1A));
    expect(back.spec.partner, const Color(0xFFFFB347));
    expect(back.spec.baseBottom, Colors.black);
    expect(NyxLayout.emberOrbit.isBracketed, isTrue);
    expect(NyxLayout.emberOrbit.isMint, isTrue);
  });

  test('Daylight is light, readable, and what Follow system shows by day', () {
    final day = NyxLook.fresh.withLayout(NyxLayout.daylight).spec;
    expect(day.light, isTrue);
    expect(day.text, const Color(0xFF1E2433));
    for (final card in [
      day.cardTop,
      day.cardBottom,
      day.baseTop,
      day.baseBottom,
    ]) {
      expect(contrastRatio(day.text, card), greaterThanOrEqualTo(4.5));
      expect(contrastRatio(day.muted, card), greaterThanOrEqualTo(4.5));
      expect(contrastRatio(day.accent, card), greaterThanOrEqualTo(3));
    }
    // Follow system: Daylight in light mode, the chosen layout in dark.
    final follow = NyxLook.fresh.copyWith(followSystem: true);
    expect(
      follow.forBrightness(Brightness.light).layoutValue,
      NyxLayout.daylight,
    );
    expect(
      follow.forBrightness(Brightness.dark).layoutValue,
      NyxLayout.protonCore,
    );
    expect(
      NyxLook.fresh.forBrightness(Brightness.light).layoutValue,
      NyxLayout.protonCore,
    );
    final back = NyxLook.fromJson(jsonDecode(jsonEncode(follow.toJson())));
    expect(back.followSystem, isTrue);
    expect(NyxLook.fromJson({}).followSystem, isFalse);
  });
}
