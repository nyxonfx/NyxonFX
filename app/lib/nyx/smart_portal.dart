import 'dart:async';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../core/core_controller.dart';
import '../core/models.dart';
import '../l10n/app_localizations.dart';
import 'nyx_platform.dart';
import 'nyx_tools.dart';
import 'public_configs.dart';
import 'public_tunnel.dart';

/// What Smart Activate is doing now (its button shows it).
enum SmartStep { idle, saved, pool, firefox, mirrors, fragment, sni, record }

/// Where Smart Activate ended.
enum SmartOutcome { public, firefox, none, denied }

/// What Smart Activate needs from the engines; the real ones by default,
/// fakes in tests.
class SmartBackend {
  const SmartBackend();

  Future<bool> publicAvailable() => PublicTunnel.available();
  Future<List<int>?> batchTest(List<String> uris) =>
      PublicTunnel.batchTest(uris);
  PublicPool pool() => PublicEngine.instance.pool;
  Future<void> connectUri(String uri) => PublicEngine.instance.connectUri(uri);
  Future<void> connectAuto() => PublicEngine.instance.connectAuto();
  Future<void> refreshPool() => PublicEngine.instance.refresh();
  Future<PublicStatus> publicStatus() => PublicTunnel.status();
  Future<bool> allowVpn() => NyxPlatform.requestVpn();
}

/// Smart Activate: one tap picks the mode and the fastest working config.
/// Public configs first: the saved good configs, the chosen one and the
/// pool's fastest are tested together and the quickest that answers
/// connects; then the engine's own pick from its pool; then Firefox 50 GB
/// when an account is signed in. With Iran emergency mode on and still
/// nothing, it tries the anti-filter methods in turn ([emergency]).
class SmartPortal extends ChangeNotifier {
  SmartPortal({this.backend = const SmartBackend(), Duration? settle})
    : _settle = settle ?? const Duration(seconds: 20);

  static final instance = SmartPortal();

  final SmartBackend backend;
  final Duration _settle;

  SmartStep step = SmartStep.idle;
  bool get busy => step != SmartStep.idle;

  void _at(SmartStep s) {
    step = s;
    notifyListeners();
  }

  /// Polls [check] until it is true or [_settle] passes.
  Future<bool> _waitFor(Future<bool> Function() check) async {
    final end = DateTime.now().add(_settle);
    while (DateTime.now().isBefore(end)) {
      if (await check()) return true;
      await Future<void>.delayed(const Duration(milliseconds: 500));
    }
    return false;
  }

  Future<bool> _publicUp() async => (await backend.publicStatus()).connected;

  /// The links to test first: saved good configs, the chosen config, then
  /// the pool's fastest; at most [max], each once.
  static List<String> candidates({
    required List<String> good,
    String? chosen,
    required PublicPool pool,
    int max = 8,
  }) {
    final out = <String>[];
    void add(String? u) {
      if (u != null && u.isNotEmpty && !out.contains(u) && out.length < max) {
        out.add(u);
      }
    }

    for (final u in good.take(5)) {
      add(u);
    }
    add(chosen);
    for (final e in pool.fastest.take(max)) {
      add(e.uri);
    }
    return out;
  }

  /// Tests [uris] and connects the quickest that answers; true once the
  /// engine says it is connected. Links that failed leave the saved good
  /// configs.
  Future<bool> _tryFastest(List<String> uris) async {
    if (uris.isEmpty) return false;
    final ms = await backend.batchTest(uris);
    if (ms == null) return false;
    String? best;
    var bestMs = 1 << 30;
    for (var i = 0; i < uris.length && i < ms.length; i++) {
      if (ms[i] > 0 && ms[i] < bestMs) {
        best = uris[i];
        bestMs = ms[i];
      } else if (ms[i] <= 0) {
        unawaited(NyxPrefs.instance.forgetGood(uris[i]));
      }
    }
    if (best == null) return false;
    await backend.connectUri(best);
    if (!await _waitFor(_publicUp)) return false;
    await NyxPrefs.instance.rememberGood(best);
    return true;
  }

  Future<bool> _tryPublic(PublicConfigStore store) async {
    if (!await backend.publicAvailable()) return false;
    _at(SmartStep.saved);
    final uris = candidates(
      good: NyxPrefs.instance.goodConfigs,
      chosen: store.selected?.uri,
      pool: backend.pool(),
    );
    if (await _tryFastest(uris)) return true;
    _at(SmartStep.pool);
    if (backend.pool().count == 0) return false;
    await backend.connectAuto();
    if (!await _waitFor(_publicUp)) return false;
    final s = await backend.publicStatus();
    await NyxPrefs.instance.rememberGood(s.uri);
    return true;
  }

  static bool _firefoxUp(CoreController core) =>
      core.status?.proxyOn == true && core.status?.state.phase == Phase.running;

  Future<bool> _tryFirefox(CoreController core) async {
    final accounts = core.accounts?.accounts ?? const <Account>[];
    if (core.status == null || accounts.isEmpty) return false;
    _at(SmartStep.firefox);
    if (!_firefoxUp(core)) {
      try {
        await core.setOn(true);
      } on Object {
        return false;
      }
    }
    return _waitFor(() async => _firefoxUp(core));
  }

  /// Iran emergency mode, in order: fresh configs through the mirrors
  /// (the engine's sources race jsDelivr, gh-proxy and the rest), the
  /// user's own subscriptions, Firefox with TLS fragmentation, with the
  /// SNI split and with two TLS records, then public configs again. The
  /// split that worked stays set (network.hello_split).
  Future<SmartOutcome> emergency(
    CoreController core,
    PublicConfigStore store,
  ) async {
    final public = await backend.publicAvailable();
    if (public) {
      _at(SmartStep.mirrors);
      try {
        await backend.refreshPool();
        await _waitFor(() async => backend.pool().count > 0);
        if (store.subscriptions.isNotEmpty) await store.updateAll();
      } on Object {
        // Offline or every mirror blocked: the next method.
      }
    }
    final accounts = core.accounts?.accounts ?? const <Account>[];
    if (core.status != null && accounts.isNotEmpty) {
      for (final (s, split) in [
        (SmartStep.fragment, 'first-byte'),
        (SmartStep.sni, 'sni'),
        (SmartStep.record, 'record'),
      ]) {
        _at(s);
        try {
          await core.editSettings((config) {
            final network = switch (config['network']) {
              final Map<String, Object?> m => m,
              _ => config['network'] = <String, Object?>{},
            };
            network['hello_split'] = split;
          });
          if (_firefoxUp(core)) await core.setOn(false);
          await core.setOn(true);
        } on Object {
          continue;
        }
        if (await _waitFor(() async => _firefoxUp(core))) {
          return SmartOutcome.firefox;
        }
      }
    }
    if (public && await _tryPublic(store)) return SmartOutcome.public;
    return SmartOutcome.none;
  }

  /// One tap: the fastest way that connects. Never runs twice at once.
  Future<SmartOutcome> activate(
    CoreController core,
    PublicConfigStore store,
  ) async {
    if (busy) return SmartOutcome.none;
    try {
      if (!await backend.allowVpn()) return SmartOutcome.denied;
      if (await _tryPublic(store)) return SmartOutcome.public;
      if (await _tryFirefox(core)) return SmartOutcome.firefox;
      if (NyxPrefs.instance.emergency) return await emergency(core, store);
      return SmartOutcome.none;
    } on PlatformException catch (e) {
      return e.code == 'vpn_denied' ? SmartOutcome.denied : SmartOutcome.none;
    } finally {
      _at(SmartStep.idle);
    }
  }
}

/// The step's words for the button.
String smartStepLabel(AppLocalizations l, SmartStep s) => switch (s) {
  SmartStep.idle => l.nyxSmartActivate,
  SmartStep.saved => l.nyxSmartStepSaved,
  SmartStep.pool => l.nyxSmartStepPool,
  SmartStep.firefox => l.nyxSmartStepFirefox,
  SmartStep.mirrors => l.nyxSmartStepMirrors,
  SmartStep.fragment => l.nyxSmartStepFragment,
  SmartStep.sni => l.nyxSmartStepSni,
  SmartStep.record => l.nyxSmartStepRecord,
};

/// Runs Smart Activate and says how it ended; [onMode] gets 0 (public)
/// or 1 (Firefox) for the home to show that mode.
Future<void> runSmartActivate(
  BuildContext context, {
  required CoreController core,
  required PublicConfigStore store,
  required ValueChanged<int> onMode,
}) async {
  final l = AppLocalizations.of(context);
  final messenger = ScaffoldMessenger.of(context);
  final out = await SmartPortal.instance.activate(core, store);
  final text = switch (out) {
    SmartOutcome.public => l.nyxSmartDonePublic,
    SmartOutcome.firefox => l.nyxSmartDoneFirefox,
    SmartOutcome.denied => l.nyxPublicVpnDenied,
    SmartOutcome.none =>
      NyxPrefs.instance.emergency ? l.nyxSmartNoneEmergency : l.nyxSmartNone,
  };
  if (out == SmartOutcome.public) onMode(0);
  if (out == SmartOutcome.firefox) onMode(1);
  messenger.showSnackBar(SnackBar(content: Text(text)));
}

/// Rotate exit: while a public config is connected, every
/// [NyxPrefs.rotateMinutes] it moves to another fast config that answers
/// (the pool's fastest and the saved good ones, tested first). It changes
/// the exit address only. Runs while the app's process does.
class ExitRotator {
  ExitRotator._();

  static final instance = ExitRotator._();

  Timer? _timer;
  DateTime _last = DateTime.now();
  bool _running = false;

  void start() {
    _timer ??= Timer.periodic(const Duration(minutes: 1), (_) => _tick());
  }

  Future<void> _tick() async {
    final every = NyxPrefs.instance.rotateMinutes;
    if (every == 0 || _running || SmartPortal.instance.busy) return;
    if (DateTime.now().difference(_last) < Duration(minutes: every)) return;
    _running = true;
    try {
      final engine = PublicEngine.instance;
      if (engine.busy) return;
      final s = await PublicTunnel.status();
      if (!s.connected) return;
      _last = DateTime.now();
      final uris = rotationCandidates(
        current: s.uri,
        pool: engine.pool,
        good: NyxPrefs.instance.goodConfigs,
      );
      final ms = await PublicTunnel.batchTest(uris);
      if (ms == null) return;
      String? best;
      var bestMs = 1 << 30;
      for (var i = 0; i < uris.length && i < ms.length; i++) {
        if (ms[i] > 0 && ms[i] < bestMs) {
          best = uris[i];
          bestMs = ms[i];
        }
      }
      if (best != null) await engine.connectUri(best);
    } on Object {
      // The next turn tries again.
    } finally {
      _running = false;
    }
  }

  /// Up to [max] links other than [current]: the pool's fastest, then the
  /// saved good configs.
  static List<String> rotationCandidates({
    required String current,
    required PublicPool pool,
    required List<String> good,
    int max = 6,
  }) {
    final out = <String>[];
    for (final u in [...pool.fastest.map((e) => e.uri), ...good]) {
      if (u != current && !out.contains(u)) out.add(u);
      if (out.length >= max) break;
    }
    return out;
  }
}
