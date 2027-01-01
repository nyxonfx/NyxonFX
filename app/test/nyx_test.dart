import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nyxonfx/app_settings.dart';
import 'package:nyxonfx/nyx/nyx_layout.dart';
import 'package:nyxonfx/nyx/nyx_look.dart';
import 'package:nyxonfx/nyx/nyx_theme.dart';
import 'package:nyxonfx/nyx/config_badges.dart';
import 'package:nyxonfx/nyx/public_configs.dart';
import 'package:nyxonfx/nyx/tunnel_profiles.dart';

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

  test('a color takes the nearest preset icon', () {
    expect(NyxPreset.nearest(const Color(0xFF00D0FF)), NyxPreset.cyberCyan);
    expect(NyxPreset.nearest(const Color(0xFF7A30F0)), NyxPreset.neonViolet);
    expect(NyxPreset.nearest(const Color(0xFF20E070)), NyxPreset.toxicGreen);
    expect(NyxPreset.nearest(const Color(0xFFFF2060)), NyxPreset.hotMagenta);
    expect(NyxPreset.nearest(const Color(0xFFFFA020)), NyxPreset.solarGold);
  });

  test('the look survives a save', () {
    const look = NyxLook(style: 'nxGold', fullEffects: true);
    final back = NyxLook.fromJson(jsonDecode(jsonEncode(look.toJson())));
    expect(back.styleValue, NyxStyle.nxGold);
    expect(back.fullEffects, isTrue);
    expect(back.customAccent, isNull);
    // Out of range values are clamped.
    expect(const NyxLook().copyWith(glassOpacity: 5).glassOpacity, 0.95);
  });

  test('six NX themes and Custom; older looks move to NX Teal', () {
    expect(NyxStyle.values, [
      NyxStyle.nxTeal,
      NyxStyle.nxGold,
      NyxStyle.nxViolet,
      NyxStyle.nxLight,
      NyxStyle.nxDark,
      NyxStyle.nxFireGold,
      NyxStyle.custom,
    ]);
    expect(NyxLook.fresh.styleValue, NyxStyle.nxTeal);
    expect(NyxLook.fromJson(null).styleValue, NyxStyle.nxTeal);
    // A look saved with an older style, palette, wallpaper color or
    // AMOLED black is NX Teal now (a custom color is kept for Custom).
    final old = NyxLook.fromJson({
      'layout': 'classic',
      'style': 'obsidian',
      'palette': 'obsidianMagenta',
      'custom_accent': 0xFFFF2BD6,
      'dynamic_color': true,
      'amoled': true,
      'preset': 'iceBlue',
    });
    expect(old.styleValue, NyxStyle.nxTeal);
    // Classic is retired: the look loads as the main design.
    expect(old.layoutValue, NyxLayout.protonCore);
    expect(old.copyWith(layout: 'classic').accent, NyxStyle.nxTeal.accent);
    expect(old.amoled, isFalse);
    expect(old.dynamicColor, isFalse);
    // The accent is the theme's; cards stand upright.
    final violet = NyxLook.fresh
        .copyWith(layout: 'classic')
        .withStyle(NyxStyle.nxViolet);
    expect(violet.accent, NyxStyle.nxViolet.accent);
    expect(violet.is3d, isFalse);
    expect(
      NyxLook.fresh
          .copyWith(layout: 'classic')
          .withStyle(NyxStyle.nxGold)
          .iconPreset,
      NyxPreset.solarGold,
    );
  });

  test('the language menus offer Persian and English only', () {
    expect(AppSettings.pickerLanguages, ['fa', 'en']);
    for (final code in AppSettings.pickerLanguages) {
      expect(AppSettings.supportedLanguages, contains(code));
    }
  });

  test('WireGuard and OpenVPN profiles are read', () {
    final wg = parseProfile('''
[Interface]
PrivateKey = aaa=
Address = 10.2.0.2/32
DNS = 10.2.0.1

[Peer]
PublicKey = bbb=
AllowedIPs = 0.0.0.0/0
Endpoint = 185.1.2.3:51820
''', name: 'NL-FREE#1')!;
    expect(wg.kind, ProfileKind.wireguard);
    expect(wg.host, '185.1.2.3');
    expect(wg.port, 51820);
    expect(wg.name, 'NL-FREE#1');
    final ovpn = parseProfile(
      'client\ndev tun\nproto udp\nremote nl.example.com 1194\n',
    )!;
    expect(ovpn.kind, ProfileKind.openvpn);
    expect(ovpn.host, 'nl.example.com');
    expect(parseProfile('hello'), isNull);
    expect(parseProfile('[Interface]\nPrivateKey = x\n'), isNull);
  });

  test('VIP is the lowest successful ping; Gemini by name', () {
    final list = parseConfigList(
      'vless://a@a.example.com:443#A\n'
      'vless://b@b.example.com:443#Gemini-B\n'
      'vless://c@c.example.com:443#C',
    );
    expect(ConfigBadges.vipId(list), isNull);
    final pinged = [
      list[0].withPing(90),
      list[1].withPing(-1),
      list[2].withPing(40),
    ];
    expect(ConfigBadges.vipId(pinged), list[2].id);
    expect(ConfigBadges.gemini(list[1]), isTrue);
    expect(ConfigBadges.gemini(list[0]), isFalse);
  });

  test('a filled button\'s text is readable on each theme\'s accent', () {
    for (final st in NyxStyle.presets) {
      final fg = onAccent(st.accent);
      expect(
        contrastRatio(fg, st.accent),
        greaterThanOrEqualTo(4.5),
        reason: st.name,
      );
    }
  });
}
