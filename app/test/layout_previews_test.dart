import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:arman_vpn/app_settings.dart';
import 'package:arman_vpn/core/core_api.dart';
import 'package:arman_vpn/core/core_controller.dart';
import 'package:arman_vpn/l10n/app_localizations.dart';
import 'package:arman_vpn/nyx/nyx_layout.dart';
import 'package:arman_vpn/nyx/nyx_look.dart';
import 'package:arman_vpn/nyx/nyx_settings_page.dart';
import 'package:arman_vpn/nyx/nyx_shell.dart';
import 'package:arman_vpn/nyx/nyx_theme.dart';
import 'package:arman_vpn/nyx/nyx_widgets.dart';
import 'package:arman_vpn/nyx/public_configs.dart';
import 'package:arman_vpn/nyx/public_configs_ui.dart';
import 'package:arman_vpn/nyx/public_tunnel.dart';
import 'package:arman_vpn/nyx/themes_page.dart';
import 'package:arman_vpn/ui/app.dart';

/// Renders each layout's screens at 412 × 915 logical pixels with the real
/// fonts, as PNGs, for comparing with the design boards. Runs only when
/// NYX_PREVIEW_DIR names the folder to write to:
///
///   NYX_PREVIEW_DIR=/path/to/08_layouts flutter test test/layout_previews_test.dart
///
/// Without it, every screen is still built and checked for layout errors
/// (an overflow fails the test).
void main() {
  final out = Platform.environment['NYX_PREVIEW_DIR'];

  setUpAll(_loadFonts);

  final configs = [
    _config('vless://a@de.example.com:443?security=tls#🇩🇪 Frankfurt', 84),
    _config('trojan://b@nl.example.com:443#🇳🇱 Amsterdam', 112),
    _config('vmess-hy2://c@fi.example.com:8443#🇫🇮 Helsinki', 67),
    _config('trojan://d@se.example.com:443#🇸🇪 Stockholm', 96),
    _config('vless://e@tr.example.com:443#🇹🇷 Istanbul', 143),
  ];

  for (final layout in NyxLayout.values) {
    for (final lang in ['en', 'fa']) {
      for (final screen in [
        'home_off',
        'home_on',
        'themes',
        'settings',
        'configs',
      ]) {
        if (lang == 'fa' && (screen == 'settings' || screen == 'configs')) {
          continue;
        }
        testWidgets('${layout.name} $screen $lang', (tester) async {
          final name = '${layout.name}_$screen${lang == 'fa' ? '_fa' : ''}.png';
          await _render(
            tester,
            layout: layout,
            lang: lang,
            screen: screen,
            configs: configs,
            file: out == null ? null : '$out/$name',
          );
        });
      }
    }
  }
}

PublicConfig _config(String uri, int ping) =>
    parseConfigUri(uri.replaceFirst('vmess-hy2', 'hy2'))!.withPing(ping);

Future<void> _loadFonts() async {
  Future<void> family(String name, List<String> files) async {
    final loader = FontLoader(name);
    for (final f in files) {
      final bytes = File(f).readAsBytesSync();
      loader.addFont(Future.value(ByteData.view(bytes.buffer)));
    }
    await loader.load();
  }

  const fonts = 'assets/fonts';
  await family('Inter', [
    for (final w in ['Regular', 'Medium', 'SemiBold', 'Bold'])
      '$fonts/Inter/Inter-$w.ttf',
  ]);
  await family('Vazirmatn', [
    for (final w in ['Regular', 'Medium', 'SemiBold', 'Bold'])
      '$fonts/Vazirmatn-$w.ttf',
  ]);
  await family('SpaceGrotesk', [
    for (final w in ['Medium', 'SemiBold', 'Bold'])
      '$fonts/SpaceGrotesk/SpaceGrotesk-$w.ttf',
  ]);
  await family('JetBrainsMono', [
    for (final w in ['Light', 'Regular', 'SemiBold'])
      '$fonts/JetBrainsMono/JetBrainsMono-$w.ttf',
  ]);
  await family('Sora', [
    for (final w in ['SemiBold', 'Bold', 'ExtraBold'])
      '$fonts/Sora/Sora-$w.ttf',
  ]);
  await family('Orbitron', ['$fonts/Orbitron/Orbitron.ttf']);
  // The Material icons, from the Flutter SDK beside the app.
  final artifacts = File(Platform.resolvedExecutable).parent.parent.parent.path;
  for (final path in [
    '$artifacts/material_fonts/MaterialIcons-Regular.otf',
    '${Platform.environment['FLUTTER_ROOT']}/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf',
  ]) {
    if (File(path).existsSync()) {
      await family('MaterialIcons', [path]);
      break;
    }
  }
}

Future<void> _render(
  WidgetTester tester, {
  required NyxLayout layout,
  required String lang,
  required String screen,
  required List<PublicConfig> configs,
  String? file,
}) async {
  const size = Size(412, 915);
  const ratio = 2.5;
  tester.view.physicalSize = size * ratio;
  tester.view.devicePixelRatio = ratio;
  tester.platformDispatcher.accessibilityFeaturesTestValue =
      const FakeAccessibilityFeatures(disableAnimations: true);
  addTearDown(() {
    tester.view.reset();
    tester.platformDispatcher.clearAccessibilityFeaturesTestValue();
    NyxColors.useSpec(NyxStyle.nxTeal.spec);
    NyxDynamic.color.value = null;
  });
  // A wallpaper color, so the Dynamic color swatch shows.
  NyxDynamic.color.value = const Color(0xFF8E7CFF);

  final settings = AppSettings();
  final look = layout.isClassic
      ? const NyxLook(style: 'nxViolet')
      : NyxLook(layout: layout.name);
  settings.update(look: look, language: lang, nyxOnboarded: true);
  final spec = look.spec;
  NyxColors.useSpec(spec);

  final on = screen == 'home_on';
  final engine = PublicEngine.instance
    ..available = true
    ..status = on
        ? PublicStatus(
            vpn: true,
            running: true,
            country: 'DE',
            delayMs: 84,
            uri: configs.first.uri,
            name: configs.first.name,
          )
        : const PublicStatus()
    ..connectedSince = on
        ? DateTime.now().subtract(
            const Duration(hours: 1, minutes: 24, seconds: 37),
          )
        : null
    ..downRate = on ? 6075000 : null
    ..upRate = on ? 1537500 : null;
  final store = PublicConfigStore()
    ..configs = configs
    ..selectedId = configs.first.id;
  final core = CoreController(
    () async => throw const CoreUnavailable(CoreProblem.starting),
    pollInterval: const Duration(hours: 1),
  );

  final l = await AppLocalizations.delegate.load(Locale(lang));
  final pages = [
    (Icons.home_rounded, l.navHome),
    (Icons.dns_rounded, l.nyxConfigs),
    (Icons.palette_rounded, l.nyxThemes),
    (Icons.settings_rounded, l.navSettings),
  ];
  final tab = switch (screen) {
    'configs' => 1,
    'themes' => 2,
    'settings' => 3,
    _ => 0,
  };
  Widget titled(String title, Widget child) => Column(
    children: [
      Padding(
        padding: const EdgeInsets.fromLTRB(14, 8, 14, 8),
        child: NyxHeader(title: title),
      ),
      Expanded(child: child),
    ],
  );
  final page = switch (screen) {
    'themes' => titled(l.nyxThemes, ThemesPage(settings: settings)),
    'configs' => titled(l.nyxConfigs, ConfigsPage(store: store)),
    'settings' => titled(
      l.navSettings,
      NyxSettingsPage(
        core: core,
        settings: settings,
        store: store,
        onOpenClassic: () {},
      ),
    ),
    _ => NyxHomeView(
      core: core,
      settings: settings,
      store: store,
      profiles: null,
      mode: 0,
      connected: on ? 0 : null,
      onMode: (_) {},
      onOpenConfigs: () {},
      onOpenAccounts: () {},
      onOpenServers: () {},
    ),
  };
  final key = GlobalKey();
  await tester.pumpWidget(
    RepaintBoundary(
      key: key,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        locale: Locale(lang),
        localizationsDelegates: VpnApp.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        theme: nyxThemeData(
          spec.accent,
          font: lang == 'fa' ? 'Vazirmatn' : 'Inter',
          amoled: look.amoled,
          spec: spec,
        ),
        builder: (context, child) => NyxScope(look: look, child: child!),
        home: ListenableBuilder(
          listenable: settings,
          builder: (context, _) => NyxScope(
            look: settings.look,
            child: Scaffold(
              backgroundColor: Colors.transparent,
              extendBody: true,
              body: NyxBackground(child: SafeArea(bottom: false, child: page)),
              bottomNavigationBar: NyxNavBar(
                tiles: false,
                index: tab,
                items: pages,
                onTap: (_) {},
              ),
            ),
          ),
        ),
      ),
    ),
  );
  // Flags (SVG) and logos decode outside the fake clock.
  for (var i = 0; i < 3; i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 80)),
    );
    await tester.pump(const Duration(milliseconds: 300));
  }
  expect(tester.takeException(), isNull);
  if (file != null) {
    final boundary =
        key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    await tester.runAsync(() async {
      final image = await boundary.toImage(pixelRatio: ratio);
      final png = await image.toByteData(format: ui.ImageByteFormat.png);
      File(file)
        ..parent.createSync(recursive: true)
        ..writeAsBytesSync(png!.buffer.asUint8List());
    });
  }
  // Dispose: the engine stops polling, the clock stops ticking.
  await tester.pumpWidget(const SizedBox());
  engine
    ..status = const PublicStatus()
    ..available = false
    ..connectedSince = null;
}
