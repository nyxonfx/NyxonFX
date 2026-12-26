import 'package:flutter_test/flutter_test.dart';
import 'package:arman_vpn/l10n/app_localizations.dart';
import 'package:arman_vpn/nyx/public_configs.dart';
import 'package:arman_vpn/nyx/public_configs_ui.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  final en = lookupAppLocalizations(const Locale('en'));
  test('provider brands leave config names', () {
    expect(stripConfigBrand('Hiddify · Reality'), 'Reality');
    expect(stripConfigBrand('hiddify | NL-1'), 'NL-1');
    expect(stripConfigBrand('My server'), 'My server');
  });

  test('a config shows as protocol and country, without brands', () {
    final list = parseConfigList(
      'vless://a@de.example.com:443?security=reality#Hiddify%20%C2%B7%20Reality%20%F0%9F%87%A9%F0%9F%87%AA\n'
      'vless://b@nl.example.com:443?type=ws&security=tls#Hiddify%20Netherlands\n'
      'trojan://c@x.example.com:443#Hiddify',
    );
    final names = [for (final c in list) displayConfigName(en, c)];
    for (final n in names) {
      expect(n.toLowerCase(), isNot(contains('hiddify')));
    }
    expect(names.last, 'Trojan');
    expect(names.first, startsWith('Reality'));
  });
}
