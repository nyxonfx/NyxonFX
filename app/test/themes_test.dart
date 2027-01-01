import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:nyxonfx/nyx/nyx_app_icon.dart';
import 'package:nyxonfx/nyx/nyx_look.dart';
import 'package:nyxonfx/nyx/nyx_theme.dart';

/// The NX themes: readable (WCAG AA), light and dark, and the custom
/// theme saved and restored.
void main() {
  test('every preset is readable: text 4.5:1, muted 4.5:1, accent 3:1', () {
    for (final st in NyxStyle.presets) {
      final spec = st.spec;
      for (final card in [
        spec.cardTop,
        spec.cardBottom,
        spec.baseTop,
        spec.baseBottom,
      ]) {
        expect(
          contrastRatio(spec.text, card),
          greaterThanOrEqualTo(4.5),
          reason: '${st.name} text',
        );
        expect(
          contrastRatio(spec.muted, card),
          greaterThanOrEqualTo(4.5),
          reason: '${st.name} muted',
        );
        expect(
          contrastRatio(spec.accent, card),
          greaterThanOrEqualTo(3),
          reason: '${st.name} accent',
        );
      }
      // A filled button's label.
      expect(
        contrastRatio(onAccent(st.accent), st.accent),
        greaterThanOrEqualTo(4.5),
        reason: '${st.name} onAccent',
      );
    }
  });

  test('the dark themes keep the charcoal label, NX Light takes white', () {
    for (final st in [
      NyxStyle.nxTeal,
      NyxStyle.nxGold,
      NyxStyle.nxViolet,
      NyxStyle.nxDark,
      NyxStyle.nxFireGold,
    ]) {
      expect(onAccent(st.accent), NyxColors.space, reason: st.name);
      expect(st.light, isFalse);
    }
    expect(NyxStyle.nxLight.light, isTrue);
    expect(onAccent(NyxStyle.nxLight.accent), Colors.white);
    expect(NyxStyle.nxDark.baseBottom, const Color(0xFF000000));
  });

  test('the text colors follow a light theme', () {
    addTearDown(() => NyxColors.useLight(false));
    expect(NyxColors.useLight(false), isFalse);
    expect(NyxColors.text, NyxColors.darkText);
    expect(NyxColors.useLight(true), isTrue);
    expect(NyxColors.text, NyxColors.inkText);
    expect(NyxColors.muted, NyxColors.inkMuted);
    expect(NyxColors.useLight(true), isFalse);
    final theme = nyxThemeData(
      NyxStyle.nxLight.accent,
      spec: NyxStyle.nxLight.spec,
    );
    expect(theme.brightness, Brightness.light);
    expect(theme.colorScheme.onSurface, NyxColors.inkText);
  });

  test('the custom theme is saved and restored', () {
    final look = NyxLook.fresh
        .copyWith(layout: 'classic')
        .withStyle(NyxStyle.custom)
        .copyWith(
          customAccent: 0xFFFF2D55,
          customLight: true,
          customShade: 0.8,
          customRadius: 1.3,
          customGlow: 1.1,
          glassOpacity: 0.4,
          textScale: 1.15,
        );
    // Classic is no longer offered: it loads as the main design, with the
    // custom theme's settings kept for the classic pages that still use
    // them.
    final loaded = NyxLook.fromJson(look.toJson());
    expect(loaded.layout, 'protonCore');
    final back = loaded.copyWith(layout: 'classic');
    expect(back.styleValue, NyxStyle.custom);
    expect(back.customAccent, 0xFFFF2D55);
    expect(back.customLight, isTrue);
    expect(back.customShade, 0.8);
    expect(back.customRadius, 1.3);
    expect(back.customGlow, 1.1);
    expect(back.glassOpacity, 0.4);
    expect(back.textScale, 1.15);
    expect(back.spec, look.spec);
    expect(back.isLight, isTrue);
    expect(back.spec.radiusScale, 1.3);
    // Out of range values are clamped.
    final wild = NyxLook.fromJson({
      'style': 'custom',
      'custom_radius': 9.0,
      'custom_glow': -1.0,
      'text_scale': 3.0,
    });
    expect(wild.customRadius, NyxLook.maxRadius);
    expect(wild.customGlow, 0);
    expect(wild.textScale, NyxLook.maxTextScale);
    // Another theme keeps the custom settings for later.
    final teal = back.withStyle(NyxStyle.nxTeal);
    expect(teal.accent, NyxStyle.nxTeal.accent);
    expect(teal.withStyle(NyxStyle.custom).spec, back.spec);
  });

  test('a custom accent stays readable on its cards', () {
    for (final light in [false, true]) {
      for (final c in [
        0xFFFFFF00,
        0xFF000080,
        0xFF22E5CF,
        0xFFFFFFFF,
        0xFF000000,
      ]) {
        for (final shade in [0.0, 0.5, 1.0]) {
          final spec = customSpec(
            NyxLook.fresh.copyWith(
              style: 'custom',
              customAccent: c,
              customLight: light,
              customShade: shade,
            ),
          );
          expect(
            contrastRatio(spec.accent, spec.cardBottom),
            greaterThanOrEqualTo(3),
            reason: 'light=$light ${c.toRadixString(16)} $shade',
          );
          expect(
            contrastRatio(spec.text, spec.cardBottom),
            greaterThanOrEqualTo(4.5),
          );
          expect(
            contrastRatio(onAccent(spec.accent), spec.accent),
            greaterThanOrEqualTo(4.5),
          );
        }
      }
    }
  });

  test('Auto picks an icon for every theme', () {
    expect(
      NyxAppIcon.forLook(const NyxLook(layout: 'classic', style: 'nxFireGold')),
      NyxAppIcon.gold,
    );
    expect(
      NyxAppIcon.forLook(const NyxLook(layout: 'classic', style: 'nxLight')),
      NyxAppIcon.violet,
    );
    expect(
      NyxAppIcon.forLook(const NyxLook(layout: 'classic', style: 'nxDark')),
      NyxAppIcon.nx,
    );
    expect(
      NyxAppIcon.forLook(
        const NyxLook(
          layout: 'classic',
          style: 'custom',
          customAccent: 0xFFFF8D28,
        ),
      ),
      NyxAppIcon.gold,
    );
    expect(
      NyxAppIcon.forLook(
        const NyxLook(
          layout: 'classic',
          style: 'custom',
          customAccent: 0xFFCB30E0,
        ),
      ),
      NyxAppIcon.violet,
    );
  });
}
