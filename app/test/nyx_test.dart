import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:arman_vpn/app_settings.dart';
import 'package:arman_vpn/nyx/nyx_look.dart';
import 'package:arman_vpn/nyx/nyx_theme.dart';
import 'package:arman_vpn/nyx/public_configs.dart';

void main() {
  test('config links of each protocol are read', () {
    final vless = parseConfigUri(
      'vless://11111111-2222-3333-4444-555555555555@de.example.com:443'
      '?security=reality&type=tcp&sni=www.google.com&pbk=KEY&sid=ab&fp=chrome'
      '&flow=xtls-rprx-vision#Hiddify%20%C2%B7%20Reality',
    )!;
    expect(vless.protocol, ConfigProtocol.vless);
    expect(vless.host, 'de.example.com');
    expect(vless.port, 443);
    expect(vless.name, 'Hiddify · Reality');
    expect(vless.detail, 'Reality');
    final out = vless.toSingBoxOutbound();
    expect(out['type'], 'vless');
    expect(out['uuid'], '11111111-2222-3333-4444-555555555555');
    expect((out['tls']! as Map)['reality'], {
      'enabled': true,
      'public_key': 'KEY',
      'short_id': 'ab',
    });

    final vmessJson = jsonEncode({
      'v': '2',
      'ps': 'NL',
      'add': 'nl.example.com',
      'port': '8080',
      'id': 'abc',
      'net': 'ws',
      'path': '/ws',
      'tls': 'tls',
    });
    final vmess = parseConfigUri(
      'vmess://${base64.encode(utf8.encode(vmessJson))}',
    )!;
    expect(vmess.protocol, ConfigProtocol.vmess);
    expect(vmess.port, 8080);
    expect(vmess.name, 'NL');
    expect((vmess.toSingBoxOutbound()['transport']! as Map)['type'], 'ws');

    final trojan = parseConfigUri('trojan://pw@t.example.com:443?sni=a.b#T')!;
    expect(trojan.protocol, ConfigProtocol.trojan);
    expect(trojan.params['password'], 'pw');

    // SIP002 and the legacy all-base64 form.
    final userInfo = base64Url.encode(utf8.encode('aes-256-gcm:secret'));
    final ss = parseConfigUri('ss://$userInfo@s.example.com:8388#SS')!;
    expect(ss.params['method'], 'aes-256-gcm');
    expect(ss.params['password'], 'secret');
    final legacy = parseConfigUri(
      'ss://${base64.encode(utf8.encode('chacha20-ietf-poly1305:p@1.2.3.4:999'))}',
    )!;
    expect(legacy.host, '1.2.3.4');
    expect(legacy.port, 999);

    final hy2 = parseConfigUri('hy2://auth@h.example.com:8443?sni=h#FI')!;
    expect(hy2.protocol, ConfigProtocol.hysteria2);
    expect(hy2.protocol.udp, isTrue);
    final tuic = parseConfigUri('tuic://uuid:pass@u.example.com:443#U')!;
    expect(tuic.params['uuid'], 'uuid');
    expect(tuic.params['password'], 'pass');

    expect(parseConfigUri('https://example.com'), isNull);
    expect(parseConfigUri('vless://nohost'), isNull);
  });

  test('a subscription page in base64 lists its configs once each', () {
    const lines =
        'vless://a@x.example.com:443#A\n'
        'trojan://b@y.example.com:443#B\n'
        'vless://a@x.example.com:443#A\n'
        'garbage line';
    final page = base64.encode(utf8.encode(lines));
    final configs = parseConfigList(page, subscriptionId: 's1');
    expect(configs.map((c) => c.name), ['A', 'B']);
    expect(configs.every((c) => c.subscriptionId == 's1'), isTrue);
    expect(isSubscriptionUrl('https://sub.example.com/abc'), isTrue);
    expect(isSubscriptionUrl('vless://a@b:1'), isFalse);
  });

  test('a custom color takes the nearest preset icon', () {
    expect(NyxPreset.nearest(const Color(0xFF00D0FF)), NyxPreset.cyberCyan);
    expect(NyxPreset.nearest(const Color(0xFF7A30F0)), NyxPreset.neonViolet);
    expect(NyxPreset.nearest(const Color(0xFF20E070)), NyxPreset.toxicGreen);
    expect(NyxPreset.nearest(const Color(0xFFFF2060)), NyxPreset.hotMagenta);
    expect(NyxPreset.nearest(const Color(0xFFFFA020)), NyxPreset.solarGold);
    const look = NyxLook(customAccent: 0xFFFF00A0);
    expect(look.iconPreset, NyxPreset.hotMagenta);
    expect(look.accent, const Color(0xFFFF00A0));
  });

  test('the look survives a save', () {
    const look = NyxLook(
      preset: 'solarGold',
      glassOpacity: 0.4,
      blur: 12,
      depth3d: false,
      animatedBackground: false,
    );
    final back = NyxLook.fromJson(jsonDecode(jsonEncode(look.toJson())));
    expect(back.preset, 'solarGold');
    expect(back.glassOpacity, 0.4);
    expect(back.blur, 12);
    expect(back.depth3d, isFalse);
    expect(back.animatedBackground, isFalse);
    expect(back.customAccent, isNull);
    // Out of range values are clamped.
    expect(const NyxLook().copyWith(glassOpacity: 5).glassOpacity, 0.95);
  });

  test('the language menus offer Persian and English only', () {
    expect(AppSettings.pickerLanguages, ['fa', 'en']);
    for (final code in AppSettings.pickerLanguages) {
      expect(AppSettings.supportedLanguages, contains(code));
    }
  });
}
