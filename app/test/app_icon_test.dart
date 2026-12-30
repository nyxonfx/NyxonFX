import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import 'package:arman_vpn/nyx/nyx_app_icon.dart';
import 'package:arman_vpn/nyx/nyx_look.dart';

/// The launcher icons: every choice has its alias in the manifest and in
/// NyxBridge, its picker image, and a retired choice becomes the NX shield.
void main() {
  final manifest = File('android/app/src/main/AndroidManifest.xml')
      .readAsStringSync();
  final bridge = File(
    'android/app/src/main/kotlin/com/arman/firefoxvpn/NyxBridge.kt',
  ).readAsStringSync();
  const res = 'android/app/src/main/res';

  test('the NX shield is the first icon and the manifest default', () {
    expect(NyxAppIcon.values.first, NyxAppIcon.nx);
    final nx = RegExp(
      r'<activity-alias\s+android:name="\.IconNX"\s+android:enabled="true"',
    );
    expect(nx.hasMatch(manifest), isTrue);
    // Only one alias is enabled by the manifest.
    expect('android:enabled="true"'.allMatches(manifest).length, 1);
    expect(bridge, contains('DEFAULT_ALIAS = "IconNX"'));
  });

  test('every icon has its alias, resources and picker image', () {
    for (final icon in NyxAppIcon.values) {
      expect(manifest, contains('android:name=".${icon.alias}"'));
      expect(bridge, contains('"${icon.alias}"'));
      expect(
        File('$res/mipmap-anydpi-v26/ic_launcher_${icon.name}.xml')
            .existsSync(),
        isTrue,
        reason: icon.name,
      );
      expect(File(icon.asset).existsSync(), isTrue, reason: icon.asset);
      for (final d in ['mdpi', 'hdpi', 'xhdpi', 'xxhdpi', 'xxxhdpi']) {
        expect(
          File('$res/mipmap-$d/ic_launcher_${icon.name}.webp').existsSync(),
          isTrue,
          reason: '${icon.name} $d',
        );
      }
    }
  });

  test('the new artworks are adaptive with a monochrome layer', () {
    for (final name in ['nx', 'hex', 'neon', 'halo', 'silver']) {
      final xml = File('$res/mipmap-anydpi-v26/ic_launcher_$name.xml')
          .readAsStringSync();
      expect(xml, contains('@drawable/nyx_icon_bg_$name'));
      expect(xml, contains('@drawable/ic_launcher_${name}_monochrome'));
      expect(
        File('$res/drawable-nodpi/ic_launcher_${name}_monochrome.png')
            .existsSync(),
        isTrue,
      );
      expect(
        File('$res/mipmap-anydpi-v26/ic_launcher_${name}_round.xml')
            .existsSync(),
        isTrue,
      );
    }
  });

  test('retired choices stay valid aliases and migrate to the shield', () {
    for (final old in NyxAppIcon.retired) {
      expect(NyxAppIcon.byName(old), isNull);
      expect(NyxAppIcon.migrate(old), 'nx');
      final alias = 'Icon${old[0].toUpperCase()}${old.substring(1)}';
      // Still in the manifest, so a phone that had it keeps a launcher
      // entry until the app switches it.
      expect(manifest, contains('android:name=".$alias"'));
      expect(bridge, contains('"$alias"'));
    }
    expect(NyxAppIcon.migrate('auto'), 'auto');
    expect(NyxAppIcon.migrate('halo'), 'halo');
    expect(NyxAppIcon.migrate('nonsense'), 'nx');
  });

  test('Auto follows the theme', () {
    expect(NyxAppIcon.forLook(const NyxLook(style: 'nxTeal')), NyxAppIcon.teal);
    expect(NyxAppIcon.forLook(const NyxLook(style: 'nxGold')), NyxAppIcon.gold);
    expect(
      NyxAppIcon.forLook(const NyxLook(style: 'nxViolet')),
      NyxAppIcon.violet,
    );
  });
}
