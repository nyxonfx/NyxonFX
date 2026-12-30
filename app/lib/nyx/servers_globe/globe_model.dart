import 'package:flutter/foundation.dart';

import '../public_configs.dart';
import '../public_configs_ui.dart' show configCountry;
import '../public_tunnel.dart';

/// The code a server without a known country is grouped under.
const unknownCountry = 'ZZ';

/// One server of the globe page: a saved config or one of the public
/// pool's tested configs, with what the page shows of it.
@immutable
class GlobeServer {
  const GlobeServer({
    required this.id,
    required this.name,
    required this.country,
    this.protocol = '',
    this.pingMs,
    this.lossPercent,
    this.config,
    this.uri,
  });

  /// A saved config ([PublicConfigStore]).
  factory GlobeServer.fromConfig(PublicConfig c) => GlobeServer(
    id: c.id,
    name: c.name.isEmpty ? c.host : c.name,
    country: configCountry(c.name, c.host) ?? unknownCountry,
    protocol: c.protocol.label,
    pingMs: c.pingMs,
    config: c,
    uri: c.uri,
  );

  /// One of the public engine's tested configs.
  factory GlobeServer.fromPool(PoolEntry e) => GlobeServer(
    id: 'pool:${e.uri.hashCode}',
    name: e.name.isEmpty ? e.protocol : e.name,
    country: e.country.length == 2 ? e.country.toUpperCase() : unknownCountry,
    protocol: e.protocol,
    pingMs: e.delayMs,
    uri: e.uri,
  );

  final String id;
  final String name;

  /// ISO 3166-1 alpha-2, upper case; [unknownCountry] when nothing says.
  final String country;
  final String protocol;

  /// Milliseconds; -1 when the last test failed; null when never tested.
  final int? pingMs;

  /// Packet loss in percent; null where nothing measures it (this build
  /// measures none yet).
  final double? lossPercent;

  /// The saved config, for a connect through the store; null for a pool
  /// entry, which connects by [uri].
  final PublicConfig? config;
  final String? uri;

  bool get answered => (pingMs ?? -1) >= 0;
}

/// A country of the globe page: its servers, fastest first.
@immutable
class GlobeCountry {
  const GlobeCountry(this.code, this.servers);

  final String code;
  final List<GlobeServer> servers;

  /// The lowest successful ping; null before any.
  int? get bestPing {
    int? best;
    for (final s in servers) {
      final ms = s.pingMs;
      if (ms == null || ms < 0) continue;
      if (best == null || ms < best) best = ms;
    }
    return best;
  }
}

int _pingKey(int? ms) => ms == null || ms < 0 ? 1 << 30 : ms;

/// [servers] by country: each country's servers fastest first, and the
/// countries by their best ping (untested ones after, by size), the
/// unknown location last.
List<GlobeCountry> groupByCountry(Iterable<GlobeServer> servers) {
  final by = <String, List<GlobeServer>>{};
  for (final s in servers) {
    (by[s.country] ??= []).add(s);
  }
  final out = [
    for (final MapEntry(:key, :value) in by.entries)
      GlobeCountry(
        key,
        value..sort((a, b) => _pingKey(a.pingMs).compareTo(_pingKey(b.pingMs))),
      ),
  ];
  out.sort((a, b) {
    if ((a.code == unknownCountry) != (b.code == unknownCountry)) {
      return a.code == unknownCountry ? 1 : -1;
    }
    final p = _pingKey(a.bestPing).compareTo(_pingKey(b.bestPing));
    if (p != 0) return p;
    final n = b.servers.length.compareTo(a.servers.length);
    return n != 0 ? n : a.code.compareTo(b.code);
  });
  return out;
}

/// The saved configs, then the pool's configs that are not saved too.
List<GlobeServer> globeServers(List<PublicConfig> configs, PublicPool pool) {
  final saved = [for (final c in configs) GlobeServer.fromConfig(c)];
  final uris = {for (final c in configs) c.uri};
  return [
    ...saved,
    for (final e in pool.fastest)
      if (!uris.contains(e.uri)) GlobeServer.fromPool(e),
  ];
}
