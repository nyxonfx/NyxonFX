import 'package:arman_vpn/nyx/servers_globe/globe_model.dart';

/// Fake servers for the globe page's test and preview: nine countries.
List<GlobeServer> fakeGlobeServers() {
  GlobeServer s(String code, String city, int n, int? ms, double? loss,
          [String protocol = 'VLESS']) =>
      GlobeServer(
        id: '$code-$city-$n',
        name: '$code-$city #$n',
        country: code,
        protocol: protocol,
        pingMs: ms,
        lossPercent: loss,
      );
  return [
    s('NL', 'Amsterdam', 3, 41, 0.01),
    s('NL', 'Rotterdam', 1, 45, 0.02, 'Trojan'),
    s('NL', 'Amsterdam', 5, 63, 0.10),
    s('NL', 'Eindhoven', 2, 88, null, 'VMess'),
    s('NL', 'Haarlem', 1, null, null),
    s('GB', 'London', 2, 33, 0.00),
    s('GB', 'Manchester', 1, 52, 0.05),
    s('DE', 'Frankfurt', 4, 47, 0.03),
    s('DE', 'Berlin', 1, 58, 0.04, 'Hysteria2'),
    s('US', 'New York', 7, 118, 0.20),
    s('US', 'Dallas', 2, 164, 0.40, 'TUIC'),
    s('JP', 'Tokyo', 1, 210, 0.30),
    s('FR', 'Paris', 3, 49, 0.02),
    s('TR', 'Istanbul', 1, 61, 0.06, 'Shadowsocks'),
    s('SE', 'Stockholm', 2, 72, 0.01),
    s('FI', 'Helsinki', 1, 40, 0.01),
    s('FI', 'Espoo', 1, -1, null),
  ];
}
