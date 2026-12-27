import 'package:flutter_test/flutter_test.dart';

import 'package:arman_vpn/core/core_api.dart';
import 'package:arman_vpn/core/core_controller.dart';
import 'package:arman_vpn/nyx/nyx_tools.dart';
import 'package:arman_vpn/nyx/public_configs.dart';
import 'package:arman_vpn/nyx/public_tunnel.dart';
import 'package:arman_vpn/nyx/smart_portal.dart';

class _Fake extends SmartBackend {
  _Fake(this.delays, {this.poolUris = const []});

  final Map<String, int> delays;
  final List<String> poolUris;
  final tested = <List<String>>[];
  String? connected;
  bool auto = false;

  @override
  Future<bool> publicAvailable() async => true;
  @override
  Future<bool> allowVpn() async => true;
  @override
  Future<List<int>?> batchTest(List<String> uris) async {
    tested.add(uris);
    return [for (final u in uris) delays[u] ?? -1];
  }

  @override
  PublicPool pool() => PublicPool(
    countries: {
      'DE': [
        for (final (i, u) in poolUris.indexed)
          PoolEntry(
            uri: u,
            name: u,
            protocol: 'vless',
            country: 'DE',
            delayMs: 100 + i,
          ),
      ],
    },
  );
  @override
  Future<void> connectUri(String uri) async => connected = uri;
  @override
  Future<void> connectAuto() async {
    auto = true;
    connected = poolUris.firstOrNull;
  }

  @override
  Future<PublicStatus> publicStatus() async => PublicStatus(
    vpn: connected != null,
    running: connected != null,
    uri: connected ?? '',
  );
}

CoreController _noCore() => CoreController(
  () async => throw const CoreUnavailable(CoreProblem.starting),
  pollInterval: const Duration(hours: 1),
);

void main() {
  setUp(() {
    NyxPrefs.instance.goodConfigs = [];
    NyxPrefs.instance.emergency = false;
  });

  test('candidates: saved good ones, the chosen one, then the pool', () {
    final pool = PublicPool(
      countries: {
        'NL': [
          for (final u in ['p1', 'g1', 'p2'])
            PoolEntry(
              uri: u,
              name: u,
              protocol: 'ss',
              country: 'NL',
              delayMs: 1,
            ),
        ],
      },
    );
    expect(
      SmartPortal.candidates(good: ['g1', 'g2'], chosen: 'c', pool: pool),
      ['g1', 'g2', 'c', 'p1', 'p2'],
    );
    expect(
      ExitRotator.rotationCandidates(current: 'p1', pool: pool, good: ['g9']),
      ['g1', 'p2', 'g9'],
    );
  });

  test(
    'Smart Activate connects the fastest that answers and saves it',
    () async {
      NyxPrefs.instance.goodConfigs = ['old-good', 'dead'];
      final fake = _Fake({'old-good': 400, 'p1': 120}, poolUris: ['p1', 'p2']);
      final portal = SmartPortal(
        backend: fake,
        settle: const Duration(milliseconds: 100),
      );
      final out = await portal.activate(_noCore(), PublicConfigStore());
      expect(out, SmartOutcome.public);
      expect(fake.connected, 'p1');
      expect(fake.tested.single, ['old-good', 'dead', 'p1', 'p2']);
      expect(NyxPrefs.instance.goodConfigs.first, 'p1');
      // A saved config that failed its test is forgotten.
      await Future<void>.delayed(Duration.zero);
      expect(NyxPrefs.instance.goodConfigs, isNot(contains('dead')));
      expect(portal.busy, isFalse);
    },
  );

  test('nothing answers: the engine picks from its pool', () async {
    final fake = _Fake({}, poolUris: ['p1']);
    final portal = SmartPortal(
      backend: fake,
      settle: const Duration(milliseconds: 100),
    );
    expect(
      await portal.activate(_noCore(), PublicConfigStore()),
      SmartOutcome.public,
    );
    expect(fake.auto, isTrue);
  });

  test('an empty pool and no Firefox account: nothing, plainly', () async {
    final portal = SmartPortal(
      backend: _Fake({}),
      settle: const Duration(milliseconds: 100),
    );
    expect(
      await portal.activate(_noCore(), PublicConfigStore()),
      SmartOutcome.none,
    );
  });
}
