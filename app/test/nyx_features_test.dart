import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import 'package:arman_vpn/nyx/connection_doctor.dart';
import 'package:arman_vpn/nyx/nyx_safety.dart';
import 'package:arman_vpn/nyx/remote_config.dart';

void main() {
  test('the error report hides what could identify the user', () {
    final out = sanitizeLog(
      'signed in user@example.com from 5.160.12.34 via '
      'https://relay.example.org/api?url=secret&token=abc '
      'token=AbCdEf123456 password: hunter2 Bearer eyJhbGciOi.x.y '
      'vless://uuid@host:443?security=reality#name '
      'session 0123456789abcdef0123456789abcdef01 '
      'addr 2a01:5ec0:1000::1 at 12:30:45 local 127.0.0.1 tun 172.19.0.1',
    );
    expect(out, isNot(contains('user@example.com')));
    expect(out, isNot(contains('5.160.12.34')));
    expect(out, isNot(contains('secret')));
    expect(out, isNot(contains('AbCdEf123456')));
    expect(out, isNot(contains('hunter2')));
    expect(out, isNot(contains('eyJhbGciOi')));
    expect(out, isNot(contains('uuid@host')));
    expect(out, isNot(contains('0123456789abcdef0123456789abcdef01')));
    expect(out, isNot(contains('2a01:5ec0')));
    expect(out, contains('12:30:45'));
    expect(out, contains('127.0.0.1'));
    expect(out, contains('172.19.0.1'));
    expect(out, contains('https://relay.example.org/api?[query]'));
  });

  test('the doctor names the first thing to fix', () {
    DoctorCause d({
      bool internet = true,
      bool dns = true,
      bool tcp = true,
      bool tls = true,
      bool udp = true,
      bool? relay,
      bool? tunnel,
    }) => diagnose(
      internet: internet,
      dns: dns,
      tcp: tcp,
      tls: tls,
      udp: udp,
      relay: relay,
      tunnel: tunnel,
    );
    expect(
      d(internet: false, dns: false, tcp: false, tls: false),
      DoctorCause.offline,
    );
    expect(d(dns: false, tcp: false), DoctorCause.dns);
    expect(d(tcp: false, tls: false), DoctorCause.tcp);
    expect(d(tls: false), DoctorCause.tls);
    expect(d(relay: false, tunnel: false), DoctorCause.relay);
    expect(d(tunnel: false), DoctorCause.tunnel);
    expect(d(udp: false), DoctorCause.udp);
    expect(d(relay: true, tunnel: true), DoctorCause.ok);
  });

  test('the remote config is read safely', () {
    expect(validRemoteConfig(null), isNull);
    expect(validRemoteConfig({'schema': 2}), isNull);
    expect(validRemoteConfig({'schema': 1, 'update': 'x'}), isNull);
    final c = validRemoteConfig({
      'schema': 1,
      'announcement': null,
      'update': {
        'latest': '9.0.0',
        'major': true,
        'url': 'https://github.com/nyxonfx/NyxonFX/releases/latest',
        'notes_fa': 'تازه',
        'notes_en': 'New',
      },
      'public': {
        'sources': ['https://example.com/sub.txt', 'http://insecure', 7],
        'switch_ms': 400,
        'refresh_min': 0,
        'per_country': 3,
      },
      'maintenance': null,
    })!;
    final p = RemotePublic.fromJson(c['public']);
    expect(p.sources, ['https://example.com/sub.txt']);
    expect(p.switchMs, 400);
    expect(p.refreshMin, 45);
    expect(p.perCountry, 3);
    expect(RemotePublic.fromJson(null).sources, RemotePublic.defaultSources);

    final shown = remoteNotices(c, '1.0.24', {});
    expect(shown.single.key, 'update:9.0.0');
    expect(shown.single.body('fa'), 'تازه');
    expect(remoteNotices(c, '1.0.24', {'update:9.0.0'}), isEmpty);
    expect(remoteNotices(c, '9.0.0', {}), isEmpty);
    final minor = {
      ...c,
      'update': {...(c['update']! as Map<String, Object?>), 'major': false},
    };
    expect(remoteNotices(minor, '1.0.24', {}), isEmpty);
    expect(versionNewer('1.0.10', '1.0.9'), isTrue);
    expect(versionNewer('v1.1', '1.0.24'), isTrue);
    expect(versionNewer('1.0.24', '1.0.24'), isFalse);
  });

  test('the published remote config is valid', () {
    final j = jsonDecode(File('../remote/config.json').readAsStringSync());
    final c = validRemoteConfig(j);
    expect(c, isNotNull);
    expect(RemotePublic.fromJson(c!['public']).sources, isNotEmpty);
  });
}
