import 'dart:math' as math;

import '../../public_configs.dart';
import '../../public_tunnel.dart';
import '../advanced_native.dart';

/// The core's quality score, for TCP pings where there is no engine:
/// median + 2 × jitter + 15 ms per lost percent; -1 when nothing answered.
/// Pure, for tests; the same formula as publicbox.QualityScore.
ProbeResult scoreSamples(List<int> samples) {
  final got = [
    for (final s in samples)
      if (s > 0) s,
  ];
  final loss = samples.isEmpty
      ? 100
      : (samples.length - got.length) * 100 ~/ samples.length;
  if (got.isEmpty) return ProbeResult(samples: samples, lossPct: loss);
  var diff = 0.0;
  for (var i = 1; i < got.length; i++) {
    diff += (got[i] - got[i - 1]).abs();
  }
  final jitter = got.length > 1 ? (diff / (got.length - 1)).round() : 0;
  final sorted = [...got]..sort();
  final median = sorted[sorted.length ~/ 2];
  final score = loss >= 100 ? -1 : median + 2 * jitter + 15 * loss;
  return ProbeResult(
    samples: samples,
    medianMs: median,
    jitterMs: jitter,
    lossPct: loss,
    score: score,
  );
}

/// A config with its measured quality.
class ScoredConfig {
  const ScoredConfig(this.config, this.probe);
  final PublicConfig config;
  final ProbeResult probe;
}

/// Orders [scored] best first: usable ones by score, then the rest.
List<ScoredConfig> rankScored(List<ScoredConfig> scored) =>
    [...scored]..sort((a, b) {
      final x = a.probe.usable ? a.probe.score : 1 << 30;
      final y = b.probe.usable ? b.probe.score : 1 << 30;
      return x.compareTo(y);
    });

/// Smart select: several probes per config (latency, jitter and loss,
/// not one ping), through the engine on Android; TCP pings elsewhere.
abstract final class SmartSelect {
  /// The configs worth measuring: the ones that answered last time first,
  /// at most [limit].
  static List<PublicConfig> candidates(
    List<PublicConfig> configs, {
    int limit = 12,
  }) {
    final list = [...configs]
      ..sort((a, b) {
        int k(PublicConfig c) => (c.pingMs ?? -1) > 0
            ? c.pingMs!
            : (c.pingMs == null ? 50000 : 99999);
        return k(a).compareTo(k(b));
      });
    return list.take(limit).toList();
  }

  static Future<List<ScoredConfig>> rank(
    List<PublicConfig> configs, {
    int samples = 5,
    int limit = 12,
    void Function(int done, int total)? progress,
  }) async {
    final engine = await PublicTunnel.available();
    final todo = candidates([
      for (final c in configs)
        if (engine || !c.protocol.udp) c,
    ], limit: limit);
    final out = <ScoredConfig>[];
    var done = 0;
    // A few at a time: each probe is a short-lived sing-box of its own.
    Future<void> worker(List<PublicConfig> queue) async {
      while (queue.isNotEmpty) {
        final c = queue.removeLast();
        final ProbeResult r;
        if (engine) {
          r = await AdvancedTunnel.probe(c.uri, samples: samples);
        } else {
          final s = <int>[];
          for (var i = 0; i < samples; i++) {
            s.add(await tcpPing(c.host, c.port));
          }
          r = scoreSamples(s);
        }
        out.add(ScoredConfig(c, r));
        progress?.call(++done, todo.length);
      }
    }

    final queue = [...todo.reversed];
    await Future.wait([
      for (var i = 0; i < math.min(3, todo.length); i++) worker(queue),
    ]);
    return rankScored(out);
  }

  /// Measures, then makes the best config the chosen one (the power
  /// button connects to it). Answers it, or null when none answered.
  static Future<ScoredConfig?> selectBest(
    PublicConfigStore store, {
    int samples = 5,
  }) async {
    final ranked = await rank(store.configs, samples: samples);
    final best = ranked.where((s) => s.probe.usable).firstOrNull;
    if (best != null) await store.select(best.config);
    return best;
  }
}
