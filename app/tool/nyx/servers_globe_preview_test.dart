// Renders the Servers by location screen with fake data to a PNG, with the
// app's real fonts and flags:
//   flutter test tool/nyx/servers_globe_preview_test.dart \
//     --dart-define=GLOBE_PREVIEW_OUT=/path/servers_globe_preview.png
// (a second image, *_fa.png, shows it in Persian).
import 'dart:io';
import 'dart:ui' as ui;

import 'package:arman_vpn/l10n/app_localizations.dart';
import 'package:arman_vpn/nyx/servers_globe/globe_model.dart';
import 'package:arman_vpn/nyx/servers_globe/servers_globe_view.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../test/servers_globe_fakes.dart';

const _out = String.fromEnvironment(
  'GLOBE_PREVIEW_OUT',
  defaultValue: 'build/servers_globe_preview.png',
);

Future<void> _loadFonts() async {
  Future<ByteData> file(String path) async =>
      ByteData.sublistView(await File(path).readAsBytes());
  final inter = FontLoader('Inter');
  for (final w in ['Regular', 'Medium', 'SemiBold', 'Bold']) {
    inter.addFont(file('assets/fonts/Inter/Inter-$w.ttf'));
  }
  await inter.load();
  final vazir = FontLoader('Vazirmatn');
  for (final w in ['Regular', 'Medium', 'SemiBold', 'Bold']) {
    vazir.addFont(file('assets/fonts/Vazirmatn-$w.ttf'));
  }
  await vazir.load();
  final flutterRoot = Platform.environment['FLUTTER_ROOT'] ?? '';
  final icons = FontLoader('MaterialIcons')
    ..addFont(
      file('$flutterRoot/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf'),
    );
  await icons.load();
}

Future<void> _shoot(WidgetTester tester, Locale locale, String out) async {
  final key = GlobalKey();
  await tester.pumpWidget(
    RepaintBoundary(
      key: key,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        locale: locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        theme: ThemeData(
          brightness: Brightness.dark,
          fontFamily: locale.languageCode == 'fa' ? 'Vazirmatn' : 'Inter',
        ),
        home: MediaQuery(
          data: const MediaQueryData(
            size: Size(412, 915),
            padding: EdgeInsets.only(top: 28, bottom: 12),
            devicePixelRatio: 2.625,
          ),
          child: Scaffold(
            body: ServersGlobeView(
              countries: groupByCountry(fakeGlobeServers()),
              initialCountry: 'NL',
              connectedId: 'NL-Amsterdam-3',
              connectedCountry: 'NL',
              download: '12.7 MB/s',
              upload: '1.77 MB/s',
              pingMs: 41,
              connectedSince: DateTime(2026, 1, 1, 0),
              clock: () => DateTime(2026, 1, 1, 12, 32, 6),
              animate: false,
              onConnect: (_) {},
            ),
          ),
        ),
      ),
    ),
  );
  // The flags are SVG files read from the bundle.
  for (var i = 0; i < 6; i++) {
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 120)));
    await tester.pump(const Duration(milliseconds: 50));
  }
  await tester.pumpAndSettle();
  await tester.runAsync(() async {
    final boundary =
        key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    final image = await boundary.toImage(pixelRatio: 2.625);
    final png = await image.toByteData(format: ui.ImageByteFormat.png);
    await File(out).create(recursive: true);
    await File(out).writeAsBytes(png!.buffer.asUint8List());
  });
}

void main() {
  testWidgets('servers globe preview', (tester) async {
    tester.view.physicalSize = const Size(412 * 2.625, 915 * 2.625);
    tester.view.devicePixelRatio = 2.625;
    addTearDown(tester.view.reset);
    await tester.runAsync(_loadFonts);
    await _shoot(tester, const Locale('en'), _out);
    await _shoot(
      tester,
      const Locale('fa'),
      _out.replaceFirst(RegExp(r'\.png$'), '_fa.png'),
    );
  });
}
