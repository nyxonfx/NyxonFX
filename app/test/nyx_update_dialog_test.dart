import 'dart:io';
import 'dart:ui' as ui;

import 'package:arman_vpn/app_info.dart';
import 'package:arman_vpn/l10n/app_localizations.dart';
import 'package:arman_vpn/nyx/nyx_theme.dart';
import 'package:arman_vpn/nyx/nyx_update_dialog.dart';
import 'package:arman_vpn/nyx/nyx_updater.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// The native side, in memory: [result] is what install answers.
class _FakePlatform extends NyxUpdaterPlatform {
  _FakePlatform(this.dir, {this.hash = '', this.result = 'started'});

  final String dir;
  String hash;
  String result;
  bool allowed = false;
  final installs = <String>[];

  @override
  Future<String> updatesDir() async => dir;

  @override
  Future<bool> canInstall() async => allowed;

  @override
  Future<bool> openInstallSettings() async => true;

  @override
  Future<String> sha256(String path) async => hash;

  @override
  Future<String> install(String path) async {
    installs.add(path);
    return result;
  }
}

/// A file server on loopback: GET /app.apk answers [body].
Future<String> _serve(List<int> body, {int status = 200}) async {
  final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
  addTearDown(() => server.close(force: true));
  server.listen((req) {
    req.response.statusCode = req.uri.path == '/app.apk' ? status : 404;
    if (req.uri.path == '/app.apk' && status == 200) {
      req.response.contentLength = body.length;
      req.response.add(body);
    }
    req.response.close();
  });
  return 'http://127.0.0.1:${server.port}';
}

const _hash =
    '9f86d081884c7d659a2feaa0c55ad015a3bf4f1b2b0b822cd15d6c15b0f00a08';

Release _release(
  String url, {
  int? size,
  String sha256 = '',
  String notes = '',
}) => Release(
  '1.0.26',
  'https://github.com/nyxonfx/NyxonFX/releases/tag/v1.0.26',
  checksumsUrl: '',
  signatureUrl: '',
  notes: notes,
  downloads: {
    'arm64-v8a': ReleaseDownload(
      'NyxonFX-1.0.26-Android-arm64-v8a.apk',
      url,
      size: size,
      sha256: sha256,
    ),
    'universal': ReleaseDownload(
      'NyxonFX-1.0.26-Android-universal.apk',
      '$url?universal',
    ),
  },
);

const _notes =
    '• Faster connect on mobile networks\n'
    '• New NX themes and text size\n'
    '• In-app updates with a download progress bar';

Future<void> _loadFonts() async {
  Future<void> load(String family, List<String> files) async {
    final loader = FontLoader(family);
    for (final f in files) {
      final bytes = File(f).readAsBytesSync();
      loader.addFont(Future.value(ByteData.sublistView(bytes)));
    }
    await loader.load();
  }

  await load('Inter', [
    'assets/fonts/Inter/Inter-Regular.ttf',
    'assets/fonts/Inter/Inter-Medium.ttf',
    'assets/fonts/Inter/Inter-SemiBold.ttf',
    'assets/fonts/Inter/Inter-Bold.ttf',
  ]);
  await load('Orbitron', ['assets/fonts/Orbitron/Orbitron.ttf']);
  await load('Vazirmatn', [
    'assets/fonts/Vazirmatn-Regular.ttf',
    'assets/fonts/Vazirmatn-Medium.ttf',
    'assets/fonts/Vazirmatn-SemiBold.ttf',
    'assets/fonts/Vazirmatn-Bold.ttf',
  ]);
  final flutter = Platform.environment['FLUTTER_ROOT'];
  final icons = File(
    '$flutter/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf',
  );
  if (flutter != null && icons.existsSync()) {
    await load('MaterialIcons', [icons.path]);
  }
}

/// The dialog over a dark home-like backdrop, as on the phone.
Widget _app(Widget dialog, {Locale locale = const Locale('en')}) => MaterialApp(
  debugShowCheckedModeBanner: false,
  locale: locale,
  supportedLocales: AppLocalizations.supportedLocales,
  localizationsDelegates: const [
    AppLocalizations.delegate,
    ...GlobalMaterialLocalizations.delegates,
  ],
  theme: nyxThemeData(
    const Color(0xFFA95BFF),
    font: locale.languageCode == 'fa' ? 'Vazirmatn' : 'Inter',
  ),
  home: Scaffold(
    backgroundColor: const Color(0xFF07040D),
    body: Stack(
      children: [
        const Positioned.fill(child: _Backdrop()),
        Positioned.fill(child: dialog),
      ],
    ),
  ),
);

class _Backdrop extends StatelessWidget {
  const _Backdrop();

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: const BoxDecoration(
      gradient: RadialGradient(
        center: Alignment(0, -0.5),
        radius: 1.2,
        colors: [Color(0xFF2A1250), Color(0xFF0A0614), Color(0xFF05030A)],
      ),
    ),
    child: Stack(
      children: [
        for (final (x, y, c) in const [
          (0.15, 0.2, Color(0xFFA95BFF)),
          (0.85, 0.35, Color(0xFFFF2BD6)),
          (0.3, 0.85, Color(0xFFE040FB)),
        ])
          Align(
            alignment: Alignment(x * 2 - 1, y * 2 - 1),
            child: Container(
              width: 160,
              height: 160,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: c.withValues(alpha: 0.35),
              ),
            ),
          ),
        // A little of the home page behind the glass.
        Positioned(
          left: 24,
          right: 24,
          bottom: 60,
          child: Container(
            height: 90,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              color: Colors.white.withValues(alpha: 0.06),
              border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
            ),
          ),
        ),
      ],
    ),
  );
}

Future<void> _savePreview(WidgetTester tester, String path) async {
  final boundary = tester.renderObject<RenderRepaintBoundary>(
    find.byKey(const ValueKey('preview')),
  );
  await tester.runAsync(() async {
    final image = await boundary.toImage(pixelRatio: 2.5);
    final data = await image.toByteData(format: ui.ImageByteFormat.png);
    final file = File(path)..parent.createSync(recursive: true);
    file.writeAsBytesSync(data!.buffer.asUint8List());
  });
}

void main() {
  late Directory dir;

  HttpOverrides? overrides;

  setUp(() {
    // The real network on loopback (flutter_test answers 400 otherwise).
    overrides = HttpOverrides.current;
    HttpOverrides.global = null;
    dir = Directory.systemTemp.createTempSync('nyx_update_');
    apkAbi = () async => 'arm64-v8a';
    ApkDownload.reset();
    NyxUpdatePrompt.reset();
  });

  tearDown(() {
    HttpOverrides.global = overrides;
    if (dir.existsSync()) dir.deleteSync(recursive: true);
  });

  test('the APK for the processor, else the universal one', () {
    final r = _release('https://example.com/a.apk');
    expect(apkAsset(r, 'arm64-v8a').url, 'https://example.com/a.apk');
    expect(apkAsset(r, 'x86').url, 'https://example.com/a.apk?universal');
    final legacy = Release(
      '1.2.3',
      'https://github.com/o/r/releases/tag/v1.2.3',
    );
    expect(
      apkAsset(legacy, 'armeabi-v7a').url,
      'https://github.com/o/r/releases/download/v1.2.3/'
      'Arman-VPN-Android-armeabi-v7a.apk',
    );
  });

  test('a checksum list names the file', () {
    final sums =
        '$_hash  NyxonFX-1.0.26-Android-arm64-v8a.apk\n'
        '${'a' * 64} *NyxonFX-1.0.26-Android-universal.apk\n';
    expect(checksumFor(sums, 'NyxonFX-1.0.26-Android-arm64-v8a.apk'), _hash);
    expect(checksumFor(sums, 'NyxonFX-1.0.26-Android-universal.apk'), 'a' * 64);
    expect(checksumFor(sums, 'other.apk'), '');
  });

  test('mirrors come after the link itself, for GitHub links only', () {
    expect(downloadSources('https://github.com/a/b', ['https://m.example/']), [
      'https://github.com/a/b',
      'https://m.example/https://github.com/a/b',
    ]);
    expect(downloadSources('https://x.example/a', ['https://m.example/']), [
      'https://x.example/a',
    ]);
  });

  test('the manifest carries notes, a size and a SHA-256', () {
    final r = releaseFromJson({
      'version': '1.0.26',
      'release_url': 'https://github.com/o/r/releases/tag/v1.0.26',
      'checksums_url': 'https://github.com/o/r/SHA256SUMS.txt',
      'signature_url': 'https://github.com/o/r/SHA256SUMS.txt.sig',
      'notes': '  Faster  ',
      'downloads': {
        'universal': {
          'file': 'a.apk',
          'url': 'https://github.com/o/r/a.apk',
          'size': 1234,
          'sha256': _hash.toUpperCase(),
        },
      },
    })!;
    expect(r.notes, 'Faster');
    expect(r.downloads['universal']!.size, 1234);
    expect(r.downloads['universal']!.sha256, _hash);
    expect(releaseFromJson(r.toJson())!.notes, 'Faster');
    expect(r.installSource(os: 'android')!.containsKey('size'), isFalse);
  });

  test('downloads, checks the SHA-256 and opens the installer', () async {
    final body = List<int>.generate(300000, (i) => i % 251);
    final url = '${await _serve(body)}/app.apk';
    final platform = _FakePlatform(dir.path, hash: _hash);
    final d = ApkDownload(
      _release(url, size: body.length, sha256: _hash),
      platform: platform,
      proxy: () => null,
    );
    final phases = <ApkPhase>[];
    d.addListener(() => phases.add(d.phase));
    await d.start();
    expect(d.phase, ApkPhase.ready);
    expect(d.received, body.length);
    expect(d.fraction, 1.0);
    expect(File(d.path!).lengthSync(), body.length);
    expect(platform.installs, [d.path]);
    expect(
      phases,
      containsAllInOrder([
        ApkPhase.downloading,
        ApkPhase.verifying,
        ApkPhase.ready,
      ]),
    );
  });

  test('a wrong SHA-256 deletes the file and says so', () async {
    final url = '${await _serve([1, 2, 3])}/app.apk';
    final platform = _FakePlatform(dir.path, hash: 'b' * 64);
    final d = ApkDownload(
      _release(url, sha256: _hash),
      platform: platform,
      proxy: () => null,
    );
    await d.start();
    expect(d.phase, ApkPhase.failed);
    expect(d.failure, ApkFailure.checksum);
    expect(platform.installs, isEmpty);
    expect(
      dir.listSync().whereType<File>().where((f) => f.path.endsWith('.apk')),
      isEmpty,
    );
  });

  test('a failed download can be tried again', () async {
    final url = '${await _serve(const [], status: 500)}/app.apk';
    final d = ApkDownload(
      _release(url),
      platform: _FakePlatform(dir.path),
      proxy: () => null,
    );
    await d.start();
    expect(d.phase, ApkPhase.failed);
    expect(d.failure, ApkFailure.network);
  });

  test('installs once the user allowed it in the settings', () async {
    final url = '${await _serve([9, 9, 9])}/app.apk';
    final platform = _FakePlatform(dir.path, result: 'permission');
    final d = ApkDownload(_release(url), platform: platform, proxy: () => null);
    await d.start();
    expect(d.phase, ApkPhase.permission);
    await d.resumed();
    expect(platform.installs, hasLength(1));
    platform
      ..allowed = true
      ..result = 'started';
    await d.resumed();
    expect(d.phase, ApkPhase.ready);
    expect(platform.installs, hasLength(2));
  });

  test('the dialog shows once per version in a run', () {
    final r = _release('https://example.com/a.apk');
    expect(NyxUpdatePrompt.due(r, current: '1.0.25'), isTrue);
    expect(NyxUpdatePrompt.due(r, current: '1.0.26'), isFalse);
    expect(NyxUpdatePrompt.due(null, current: '1.0.25'), isFalse);
  });

  testWidgets('versions, notes, Update now and Later', (tester) async {
    await tester.binding.setSurfaceSize(const Size(400, 860));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final release = _release('https://example.com/a.apk', notes: _notes);
    final d = ApkDownload(release, platform: _FakePlatform(dir.path));
    await tester.pumpWidget(
      _app(
        NyxUpdateDialog(
          release: release,
          download: d,
          currentVersion: '1.0.25',
        ),
      ),
    );
    await tester.pump();
    expect(find.text('NyxonFX Update'), findsOneWidget);
    expect(find.text('v1.0.25'), findsOneWidget);
    expect(find.text('v1.0.26'), findsOneWidget);
    expect(find.text("What's new"), findsOneWidget);
    expect(find.text('Update now'), findsOneWidget);
    expect(find.text('Later'), findsOneWidget);

    d.debugShow(
      ApkPhase.downloading,
      received: 12 * 1024 * 1024,
      total: 40 * 1024 * 1024,
      bytesPerSecond: 2 * 1024 * 1024,
    );
    await tester.pump();
    expect(find.text('30%'), findsOneWidget);
    expect(find.text('Cancel'), findsOneWidget);
    expect(find.textContaining('12.0 MB'), findsOneWidget);
  });

  testWidgets('Later closes the dialog', (tester) async {
    await tester.binding.setSurfaceSize(const Size(400, 860));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final release = _release('https://example.com/a.apk');
    await tester.pumpWidget(
      _app(
        Builder(
          builder: (context) => Center(
            child: TextButton(
              onPressed: () => showNyxUpdateDialog(context, release),
              child: const Text('open'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    expect(find.text('Update now'), findsOneWidget);
    await tester.tap(find.text('Later'));
    await tester.pumpAndSettle();
    expect(find.text('Update now'), findsNothing);
  });

  // NYX_PREVIEW_DIR=/path flutter test test/nyx_update_dialog_test.dart
  // renders the dialog to PNG files there, with the app's fonts.
  final previewDir = Platform.environment['NYX_PREVIEW_DIR'];
  testWidgets('preview', skip: previewDir == null, (tester) async {
    await _loadFonts();
    // A phone: 400 x 860 dp at 2.5x.
    tester.view
      ..physicalSize = const Size(1000, 2150)
      ..devicePixelRatio = 2.5;
    addTearDown(tester.view.reset);
    Future<void> render(
      String name,
      Locale locale,
      void Function(ApkDownload d) state,
    ) async {
      final release = _release(
        'https://example.com/a.apk',
        size: 41 * 1024 * 1024 + 300000,
        notes: locale.languageCode == 'fa'
            ? '• اتصال سریع‌تر روی اینترنت همراه\n'
                  '• تم‌های تازه NX و اندازه متن\n'
                  '• به‌روزرسانی درون برنامه با نوار پیشرفت'
            : _notes,
      );
      final d = ApkDownload(release, platform: _FakePlatform(dir.path));
      state(d);
      await tester.pumpWidget(
        RepaintBoundary(
          key: const ValueKey('preview'),
          child: _app(
            NyxUpdateDialog(
              release: release,
              download: d,
              currentVersion: '1.0.25',
            ),
            locale: locale,
          ),
        ),
      );
      final logo = tester.element(find.byType(NyxUpdateDialog));
      await tester.runAsync(
        () => precacheImage(
          const AssetImage('assets/nyx/logo_violet.webp'),
          logo,
        ),
      );
      await tester.pump(const Duration(milliseconds: 50));
      await tester.pump(const Duration(milliseconds: 50));
      await _savePreview(tester, '$previewDir/$name');
    }

    await render('update_dialog_preview.png', const Locale('en'), (_) {});
    await render('update_dialog_downloading_fa.png', const Locale('fa'), (d) {
      d.debugShow(
        ApkPhase.downloading,
        received: 17 * 1024 * 1024 + 400000,
        total: 41 * 1024 * 1024 + 300000,
        bytesPerSecond: 2 * 1024 * 1024 + 300000,
      );
    });
    await render('update_dialog_downloading_en.png', const Locale('en'), (d) {
      d.debugShow(
        ApkPhase.downloading,
        received: 17 * 1024 * 1024 + 400000,
        total: 41 * 1024 * 1024 + 300000,
        bytesPerSecond: 2 * 1024 * 1024 + 300000,
      );
    });
  });
}
