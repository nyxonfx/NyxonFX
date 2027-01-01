import 'dart:convert';
import 'dart:io';

import 'package:nyxonfx/nyx/public_tunnel.dart';
import 'package:nyxonfx/nyx/remote_config.dart';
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

  test('remote defaults leave what the user set alone', () {
    const remote = RemotePublic(switchMs: 500, refreshMin: 60);
    final current = <String, Object?>{
      'max_delay_ms': 200,
      'refresh_min': 45,
      'per_country': 8,
    };
    expect(remotePublicChanges(remote, current, {}), {
      'max_delay_ms': 500,
      'refresh_min': 60,
    });
    expect(remotePublicChanges(remote, current, {'max_delay_ms'}), {
      'refresh_min': 60,
    });
    // An older remote file (330 ms, 5 per country, the old list) keeps
    // the engine's own values.
    const legacy = RemotePublic(
      switchMs: 330,
      perCountry: 5,
      sources: RemotePublic.legacyDefaultSources,
    );
    expect(remotePublicChanges(legacy, current, {}), isEmpty);
    // The built-in list before 1.0.27 stands for the built-in one too.
    final previous = RemotePublic(sources: RemotePublic.previousDefaultSources);
    expect(remotePublicChanges(previous, current, {}), isEmpty);
    // The published remote file names the built-in list, 200 ms and 8 per
    // country: nothing to send to this version's engine.
    final published = RemotePublic.fromJson(
      (jsonDecode(File('../remote/config.json').readAsStringSync())
          as Map<String, Object?>)['public'],
    );
    expect(published.sources, RemotePublic.defaultSources);
    expect(published.switchMs, 200);
    expect(published.perCountry, 8);
    expect(remotePublicChanges(published, current, {}), isEmpty);
    // Defaults everywhere: nothing to send.
    expect(remotePublicChanges(const RemotePublic(), current, {}), isEmpty);
    // A remote list of its own replaces the built-in one.
    const own = RemotePublic(sources: ['https://example.com/sub']);
    expect(remotePublicChanges(own, current, {})['sources'], [
      'https://example.com/sub',
    ]);
    expect(
      remotePublicChanges(own, {
        ...current,
        'sources': ['https://example.com/sub'],
      }, {}),
      isEmpty,
    );
  });
}
