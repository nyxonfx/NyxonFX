import 'package:arman_vpn/l10n/app_localizations.dart';
import 'package:arman_vpn/nyx/public_configs.dart';
import 'package:arman_vpn/nyx/public_tunnel.dart';
import 'package:arman_vpn/nyx/servers_globe/globe_data.dart';
import 'package:arman_vpn/nyx/servers_globe/globe_model.dart';
import 'package:arman_vpn/nyx/servers_globe/globe_painter.dart';
import 'package:arman_vpn/nyx/servers_globe/servers_globe_view.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'servers_globe_fakes.dart';

Widget _app(Widget child, {Locale locale = const Locale('en')}) => MaterialApp(
  locale: locale,
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  home: Scaffold(body: child),
);

void main() {
  test('servers are grouped by country, fastest first', () {
    final countries = groupByCountry(fakeGlobeServers());
    expect(countries.length, 9);
    final nl = countries.firstWhere((c) => c.code == 'NL');
    expect(nl.servers.length, 5);
    expect(nl.bestPing, 41);
    expect(nl.servers.first.name, 'NL-Amsterdam #3');
    // Untested servers go last.
    expect(nl.servers.last.pingMs, isNull);
    // Countries by their best ping: GB (33) first.
    expect(countries.first.code, 'GB');
    // A failed ping (-1) is not a best ping.
    expect(countries.firstWhere((c) => c.code == 'FI').bestPing, 40);
  });

  test('saved configs and the pool are merged, a saved one once', () {
    final c = parseConfigUri(
      'trojan://secret@nl1.example.com:443#NL-Amsterdam%20%233',
    )!;
    final pool = PublicPool(
      countries: {
        'DE': [
          const PoolEntry(
            uri: 'vless://u@de.example.org:443#de',
            name: 'DE pool',
            protocol: 'vless',
            country: 'DE',
            delayMs: 70,
          ),
        ],
        'NL': [
          PoolEntry(
            uri: c.uri,
            name: 'dup',
            protocol: 'trojan',
            country: 'NL',
            delayMs: 50,
          ),
        ],
      },
    );
    final servers = globeServers([c], pool);
    expect(servers.length, 2);
    expect(servers.first.country, 'NL');
    expect(servers.first.config, c);
    expect(servers.last.country, 'DE');
    expect(servers.last.uri, 'vless://u@de.example.org:443#de');
  });

  test('land dots decode onto the unit sphere', () {
    expect(globeLand.length, greaterThan(3000 * 3));
    for (var i = 0; i < globeLand.length; i += 300) {
      final x = globeLand[i], y = globeLand[i + 1], z = globeLand[i + 2];
      expect(x * x + y * y + z * z, closeTo(1, 1e-3));
    }
    for (final code in ['NL', 'DE', 'GB', 'US', 'JP', 'FR', 'TR', 'SE', 'FI']) {
      expect(countryCentroids[code], isNotNull, reason: code);
    }
  });

  test('the view puts its center in front', () {
    const v = GlobeView(lat: 30, lon: 10);
    final (o, z) = v.project(30, 10, Offset.zero, 100);
    expect(z, closeTo(1, 1e-9));
    expect(o.distance, closeTo(0, 1e-6));
    // East is to the right, north up.
    expect(v.project(30, 20, Offset.zero, 100).$1.dx, greaterThan(0));
    expect(v.project(40, 10, Offset.zero, 100).$1.dy, lessThan(0));
  });

  testWidgets('the carousel chooses a country and lists its configs', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(412, 915) * 3;
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    GlobeServer? connected;
    await tester.pumpWidget(
      _app(
        ServersGlobeView(
          countries: groupByCountry(fakeGlobeServers()),
          initialCountry: 'NL',
          animate: false,
          onConnect: (s) => connected = s,
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('NETHERLANDS'), findsOneWidget);
    expect(find.text('NL-Amsterdam #3'), findsOneWidget);
    expect(find.text('Best ping'), findsWidgets);
    expect(find.text('00:00:00', findRichText: true), findsNothing);
    await tester.tap(find.text('Connect').first);
    expect(connected?.name, 'NL-Amsterdam #3');

    // Swiping the carousel to the next country lists that one's configs.
    await tester.drag(find.text('NETHERLANDS'), const Offset(-160, 0));
    await tester.pumpAndSettle();
    expect(find.text('NL-Amsterdam #3'), findsNothing);
  });

  testWidgets('it lays out in Persian, right to left', (tester) async {
    tester.view.physicalSize = const Size(412, 915) * 3;
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      _app(
        ServersGlobeView(
          countries: groupByCountry(fakeGlobeServers()),
          initialCountry: 'DE',
          animate: false,
          connectedSince: DateTime(2026, 1, 1, 10),
          clock: () => DateTime(2026, 1, 1, 12, 32, 6),
          onConnect: (_) {},
        ),
        locale: const Locale('fa'),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('آلمان'), findsOneWidget);
    expect(find.text('اتصال'), findsWidgets);
    expect(tester.takeException(), isNull);
  });

  testWidgets('no servers: it says how to get some', (tester) async {
    await tester.pumpWidget(
      _app(
        ServersGlobeView(countries: const [], animate: false, onConnect: (_) {}),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.textContaining('No configs yet'), findsOneWidget);
  });
}
