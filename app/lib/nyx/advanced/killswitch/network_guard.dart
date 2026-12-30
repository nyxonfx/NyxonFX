import 'dart:async';

import '../../../core/core_controller.dart';
import '../../../core/models.dart';
import '../../public_tunnel.dart';
import '../advanced_native.dart';
import '../advanced_prefs.dart';

/// What Network Lock makes of a network.
enum NetworkVerdict { trusted, untrusted, offline }

/// Pure, for tests: a Wi-Fi on the trusted list, or mobile data when the
/// user trusts it, is trusted; any other network is not. A Wi-Fi whose
/// name Android hides is not trusted (it cannot be told apart).
NetworkVerdict judgeNetwork(
  NetworkInfo n, {
  required List<String> trustedWifi,
  required bool trustMobile,
}) {
  if (!n.online) return NetworkVerdict.offline;
  if (n.wifi && n.ssid.isNotEmpty && trustedWifi.contains(n.ssid)) {
    return NetworkVerdict.trusted;
  }
  if (n.cellular && trustMobile) return NetworkVerdict.trusted;
  return NetworkVerdict.untrusted;
}

/// Auto-reconnect's back-off: 15 s, 30 s, 60 s, ... at most 5 minutes.
Duration reconnectDelay(int attempt) {
  final s = 15 * (1 << attempt.clamp(0, 5));
  return Duration(seconds: s > 300 ? 300 : s);
}

/// Smart Kill Switch's in-app part: Network Lock (watch the phone's
/// network; on an untrusted one with no VPN, connect or warn) and
/// auto-reconnect (a tunnel that dropped by itself, not by the user, is
/// started again). Runs only while its module and one of the two are on,
/// and only while the app's process lives (the VPN service keeps it alive
/// while connected). Android's Always-on VPN with "Block connections
/// without VPN" is the system-level kill switch; this does not replace it.
class NetworkGuard {
  NetworkGuard._();

  static final instance = NetworkGuard._();

  CoreController? _core;
  Timer? _timer;
  bool _busy = false;
  String _lastKey = '';
  bool _publicWasUp = false;
  int _attempt = 0;
  DateTime _nextTry = DateTime.fromMillisecondsSinceEpoch(0);

  /// The last thing Network Lock saw or did, for its page.
  String lastEvent = '';
  NetworkInfo? lastNetwork;

  /// Message texts, set by the app in the user's language.
  String Function(String network) warnTitle = (n) => 'Untrusted network';
  String Function(String network) warnBody = (n) =>
      '$n is not on your trusted list and the VPN is off.';

  bool get running => _timer != null;

  bool get _wanted {
    final p = AdvancedPrefs.instance;
    return p.isOn(AdvancedModule.killSwitch) &&
        (p.networkLock || p.autoReconnect);
  }

  /// Starts or stops with the settings (called at start and on changes).
  void sync(CoreController core) {
    _core = core;
    if (_wanted) {
      _timer ??= Timer.periodic(const Duration(seconds: 10), (_) => _tick());
      unawaited(_tick());
    } else {
      _timer?.cancel();
      _timer = null;
      _lastKey = '';
    }
  }

  bool get _firefoxUp {
    final s = _core?.status;
    return s != null && s.proxyOn && s.state.phase == Phase.running;
  }

  Future<void> _tick() async {
    if (_busy) return;
    _busy = true;
    try {
      final p = AdvancedPrefs.instance;
      final pub = await PublicTunnel.status();
      final firefox = _firefoxUp;
      if (pub.connected) {
        _publicWasUp = true;
        _attempt = 0;
        if (p.lastEngine != 'public' || p.lastUri != pub.uri) {
          await p.edit((x) {
            x.lastEngine = 'public';
            x.lastUri = pub.uri;
          });
        }
      } else if (firefox && p.lastEngine != 'firefox') {
        await p.edit((x) => x.lastEngine = 'firefox');
      }
      if (p.autoReconnect) await _reconnect(pub, firefox);
      if (p.networkLock) await _lock(pub.connected || firefox);
    } on Object {
      // The next tick tries again.
    } finally {
      _busy = false;
    }
  }

  /// A drop the user did not ask for: the public VPN is up with no config
  /// running, or it went down with an error. A clean stop (the power
  /// button, the notification's Stop) leaves no error and is respected.
  /// The Firefox engine retries by itself; an error there gets a nudge.
  Future<void> _reconnect(PublicStatus pub, bool firefox) async {
    if (DateTime.now().isBefore(_nextTry) || pub.starting) return;
    final dropped =
        (pub.vpn && !pub.running) ||
        (_publicWasUp && !pub.vpn && pub.error.isNotEmpty);
    final core = _core;
    final s = core?.status;
    if (s != null && s.proxyOn && s.state.phase == Phase.error) {
      await core!.retryNow();
    }
    if (!dropped) {
      if (!pub.vpn && pub.error.isEmpty) _publicWasUp = false;
      return;
    }
    _nextTry = DateTime.now().add(reconnectDelay(_attempt++));
    final uri = AdvancedPrefs.instance.lastUri;
    lastEvent = 'reconnect';
    if (uri.isNotEmpty) {
      await PublicEngine.instance.connectUri(uri);
    } else {
      await PublicEngine.instance.connectAuto();
    }
  }

  Future<void> _lock(bool connected) async {
    final n = await NyxAdvancedApi.network();
    if (n == null) return;
    lastNetwork = n;
    final changed = n.key != _lastKey;
    _lastKey = n.key;
    if (!changed || connected || n.vpn) return;
    final p = AdvancedPrefs.instance;
    final verdict = judgeNetwork(
      n,
      trustedWifi: p.trustedWifi,
      trustMobile: p.trustMobile,
    );
    if (verdict != NetworkVerdict.untrusted) return;
    final name = n.ssid.isNotEmpty ? n.ssid : n.type;
    if (p.lockAction == 'connect') {
      lastEvent = 'connect:$name';
      await connectLast();
    } else {
      lastEvent = 'warn:$name';
      await NyxAdvancedApi.notify(warnTitle(name), warnBody(name));
    }
  }

  /// Connects with the engine last seen connected: the public config (or
  /// the pool's best), or Firefox 50GB.
  Future<void> connectLast() async {
    final p = AdvancedPrefs.instance;
    try {
      if (p.lastEngine == 'firefox' && _core != null) {
        await _core!.setOn(true);
      } else if (p.lastUri.isNotEmpty) {
        await PublicEngine.instance.connectUri(p.lastUri);
      } else if (_core != null &&
          (_core!.accounts?.accounts ?? const []).isNotEmpty) {
        await _core!.setOn(true);
      } else {
        await PublicEngine.instance.connectAuto();
      }
    } on Object {
      // No VPN permission yet, or no engine: the warning is the fallback.
      final n = lastNetwork;
      final name = n == null ? '' : (n.ssid.isNotEmpty ? n.ssid : n.type);
      await NyxAdvancedApi.notify(warnTitle(name), warnBody(name));
    }
  }
}
