import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:nyxonfx/app_info.dart';
import 'package:nyxonfx/core/updates.dart';

/// The rich manifest the next release puts in .github/updates.json once its
/// files are published. The apps of 1.0.26 and earlier read it with the
/// same parser (lib/update_manifest.dart, unchanged since), so they take
/// the renamed files by their explicit URLs instead of deriving old names.
void main() {
  final json = jsonDecode(
    File('../.github/updates-1.0.27.json').readAsStringSync(),
  ) as Map<String, Object?>;
  final platforms = json['platforms']! as Map<String, Object?>;
  const release =
      'https://github.com/nyxonfx/NyxonFX/releases/download/v1.0.27';

  test('every platform record resolves with explicit NyxonFX URLs', () {
    expect(platforms.keys.toSet(), {'android', 'windows', 'linux'});
    for (final os in platforms.keys) {
      for (final check in UpdateCheck.values) {
        final r = releaseForCheck(
          platforms[os],
          os: os,
          current: '1.0.26',
          check: check,
        )!;
        expect(r.version, '1.0.27');
        expect(r.checksumsUrl, '$release/SHA256SUMS.txt');
        expect(r.signatureUrl, '$release/SHA256SUMS.txt.sig');
        expect(r.downloads, isNotEmpty);
        for (final d in r.downloads.values) {
          expect(d.file, startsWith('NyxonFX-'));
          expect(d.url, '$release/${d.file}');
        }
      }
    }
  });

  test('the desktop cores get an archive of their kind', () {
    Release of(String os) =>
        releaseForCheck(platforms[os], os: os, current: '1.0.26')!;
    expect(
      of('windows').installSource(os: 'windows', platformVersion: '')!['file'],
      'NyxonFX-Windows-x64.zip',
    );
    expect(
      of('linux').installSource(
        os: 'linux',
        platformVersion: 'on "linux_x64"',
        packaging: '',
      )!['url'],
      '$release/NyxonFX-Linux-amd64.tar.gz',
    );
    expect(
      of('linux').installSource(
        os: 'linux',
        platformVersion: 'on "linux_arm64"',
        packaging: 'appimage',
      )!['file'],
      'NyxonFX-Linux-aarch64.AppImage',
    );
    // A deb or rpm copy is the package manager's: the notice offers the file.
    expect(
      () => of('linux').installSource(
        os: 'linux',
        platformVersion: 'on "linux_x64"',
        packaging: 'deb',
      ),
      throwsFormatException,
    );
  });

  test('Android downloads the APK for its processor', () async {
    final r = releaseForCheck(
      platforms['android'],
      os: 'android',
      current: '1.0.26',
    )!;
    expect(
      await downloadUrl(r, os: 'android', abi: 'arm64-v8a'),
      'https://github.com/nyxonfx/NyxonFX/releases/latest/download/NyxonFX-Android-arm64-v8a.apk',
    );
  });
}
