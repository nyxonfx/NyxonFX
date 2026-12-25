import 'package:arman_vpn/nyx/public_tunnel.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('status reads the engine and the service', () {
    final s = PublicStatus.parse(
      '{"vpn":true,"running":true,"auto":true,"name":"x","country":"DE",'
      '"delay_ms":120,"switches":2,"error":"","service_error":"",'
      '"refreshing":false,"pool_size":7}',
    );
    expect(s.connected, isTrue);
    expect(s.country, 'DE');
    expect(s.delayMs, 120);
    expect(s.poolSize, 7);
    expect(PublicStatus.parse('not json').connected, isFalse);
    expect(
      PublicStatus.parse('{"error":"a","service_error":"vpn_denied"}').error,
      'vpn_denied',
    );
  });

  test('pool groups by country, fastest first', () {
    final p = PublicPool.parse(
      '{"updated_at":"2026-12-25T10:00:00Z","countries":{'
      '"NL":[{"uri":"a","name":"A","protocol":"vless","delay_ms":300}],'
      '"DE":[{"uri":"b","delay_ms":90},{"uri":"c","delay_ms":40}]}}',
    );
    expect(p.count, 3);
    expect(p.order, ['DE', 'NL']);
    expect(p.countries['DE']!.first.uri, 'c');
    expect(const PublicPool().count, 0);
  });

  test('flags', () {
    expect(countryFlag('de'), '🇩🇪');
    expect(countryFlag('ZZ'), '🌐');
    expect(countryFlag(''), '🌐');
  });
}
