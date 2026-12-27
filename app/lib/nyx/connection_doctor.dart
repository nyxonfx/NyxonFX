import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';

import '../core/core_controller.dart';
import '../core/models.dart';
import '../l10n/app_localizations.dart';
import '../ui/format.dart';
import 'nyx_theme.dart';
import 'nyx_widgets.dart';
import 'public_tunnel.dart';

/// One check's outcome.
enum CheckState { waiting, running, ok, failed, skipped }

/// The likely cause the doctor names, in order of what to fix first.
enum DoctorCause { offline, dns, tcp, tls, relay, tunnel, udp, ok }

/// What the checks found, read into one [DoctorCause]. Pure, for tests.
DoctorCause diagnose({
  required bool internet,
  required bool dns,
  required bool tcp,
  required bool tls,
  required bool udp,
  bool? relay,
  bool? tunnel,
}) {
  if (!internet && !dns) return DoctorCause.offline;
  if (!dns) return DoctorCause.dns;
  if (!tcp) return DoctorCause.tcp;
  if (!tls) return DoctorCause.tls;
  if (relay == false) return DoctorCause.relay;
  if (tunnel == false) return DoctorCause.tunnel;
  if (!udp) return DoctorCause.udp;
  return DoctorCause.ok;
}

/// Mozilla's VPN service, which the Firefox 50GB mode reaches.
const _mozillaHost = 'vpn.mozilla.org';
const _timeout = Duration(seconds: 6);

/// Connection Doctor: one button runs DNS, TCP, TLS, UDP, the relay and
/// the tunnel test, then says in plain words what is likely wrong and
/// opens the setting that fixes it. It changes nothing by itself.
///
/// The app is outside its own VPN (CoreService), so the DNS/TCP/TLS/UDP
/// checks see the phone's own network; the tunnel check is the core's
/// connection test through Mozilla.
class ConnectionDoctorPage extends StatefulWidget {
  const ConnectionDoctorPage({
    super.key,
    required this.core,
    required this.onOpenDns,
    required this.onOpenFragment,
    required this.onOpenWarp,
    required this.onOpenRelay,
    required this.onOpenAccounts,
    this.autoRun = false,
    this.footer = const [],
  });

  /// Runs the checks as soon as the page opens (Settings › Tools ›
  /// Diagnose: one tap).
  final bool autoRun;

  /// Rows under the checks: the ping test's settings and the error report.
  final List<Widget> footer;

  final CoreController core;
  final VoidCallback onOpenDns;
  final VoidCallback onOpenFragment;
  final VoidCallback onOpenWarp;
  final VoidCallback onOpenRelay;
  final VoidCallback onOpenAccounts;

  @override
  State<ConnectionDoctorPage> createState() => _ConnectionDoctorPageState();
}

class _ConnectionDoctorPageState extends State<ConnectionDoctorPage> {
  final _state = <String, CheckState>{};
  final _detail = <String, String>{};
  bool _busy = false;
  DoctorCause? _cause;

  static const _order = [
    'dns',
    'tcp',
    'tls',
    'udp',
    'relay',
    'tunnel',
    'public',
  ];

  @override
  void initState() {
    super.initState();
    if (widget.autoRun) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && !_busy) _run();
      });
    }
  }

  void _set(String id, CheckState s, [String detail = '']) {
    if (!mounted) return;
    setState(() {
      _state[id] = s;
      _detail[id] = detail;
    });
  }

  Future<bool> _check(String id, Future<String> Function() run) async {
    _set(id, CheckState.running);
    final watch = Stopwatch()..start();
    try {
      final detail = await run().timeout(_timeout);
      _set(
        id,
        CheckState.ok,
        detail.isEmpty ? '${watch.elapsedMilliseconds} ms' : detail,
      );
      return true;
    } on Object catch (e) {
      _set(id, CheckState.failed, _short(e));
      return false;
    }
  }

  static String _short(Object e) {
    final s = switch (e) {
      TimeoutException() => 'timeout',
      SocketException(:final osError?) => osError.message,
      SocketException(:final message) => message,
      HandshakeException() => 'handshake cut',
      TlsException(:final message) => message,
      _ => e.runtimeType.toString(),
    };
    return s.length > 60 ? '${s.substring(0, 60)}…' : s;
  }

  /// Any of a few well-known addresses answers on TCP: the network itself
  /// works.
  Future<bool> _internet() async {
    for (final (host, port) in [
      ('1.1.1.1', 443),
      ('8.8.8.8', 443),
      ('9.9.9.9', 443),
    ]) {
      try {
        final s = await Socket.connect(
          host,
          port,
          timeout: const Duration(seconds: 3),
        );
        s.destroy();
        return true;
      } on Object {
        // The next one.
      }
    }
    return false;
  }

  /// A DNS query over UDP to a public resolver that answers.
  Future<String> _udp() async {
    final socket = await RawDatagramSocket.bind(InternetAddress.anyIPv4, 0);
    try {
      // A query for example.com, type A.
      final query = Uint8List.fromList([
        0x4e, 0x58, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, //
        7, ...'example'.codeUnits, 3, ...'com'.codeUnits, 0, 0, 1, 0, 1,
      ]);
      final answered = Completer<void>();
      final sub = socket.listen((event) {
        if (event == RawSocketEvent.read &&
            socket.receive() != null &&
            !answered.isCompleted) {
          answered.complete();
        }
      });
      for (final ip in ['1.1.1.1', '8.8.8.8']) {
        socket.send(query, InternetAddress(ip), 53);
      }
      try {
        await answered.future.timeout(const Duration(seconds: 3));
      } finally {
        await sub.cancel();
      }
      return '';
    } finally {
      socket.close();
    }
  }

  Future<void> _run() async {
    setState(() {
      _busy = true;
      _cause = null;
      _state
        ..clear()
        ..addEntries(_order.map((id) => MapEntry(id, CheckState.waiting)));
      _detail.clear();
    });
    final l = AppLocalizations.of(context);
    final internet = await _internet();
    final dns = await _check('dns', () async {
      final a = await InternetAddress.lookup('accounts.firefox.com');
      if (a.isEmpty) throw const SocketException('no address');
      return '';
    });
    final tcp = await _check('tcp', () async {
      final s = await Socket.connect(_mozillaHost, 443, timeout: _timeout);
      s.destroy();
      return '';
    });
    final tls = !tcp
        ? (() {
            _set('tls', CheckState.skipped);
            return false;
          })()
        : await _check('tls', () async {
            final s = await SecureSocket.connect(
              _mozillaHost,
              443,
              timeout: _timeout,
            );
            s.destroy();
            return '';
          });
    final udp = await _check('udp', _udp);

    // The relay, when one is set and on.
    bool? relay;
    var relayUrl = '';
    try {
      final config = await widget.core.settings();
      final network = config['network'];
      if (network is Map<String, Object?> &&
          network['api_relay_enabled'] == true &&
          network['api_relay'] is String) {
        relayUrl = (network['api_relay']! as String).trim();
      }
    } on Object {
      // No core: no relay check.
    }
    if (relayUrl.isEmpty) {
      _set('relay', CheckState.skipped, l.nyxDoctorNoRelay);
    } else {
      relay = await _check('relay', () async {
        final api = widget.core.api;
        if (api == null) throw const SocketException('core');
        bool? ok;
        await for (final e
            in api.testRelay(relayUrl).timeout(const Duration(seconds: 30))) {
          if (e.result case final r?) ok = r.ok;
        }
        if (ok != true) throw const SocketException('relay');
        return '';
      });
    }

    // The tunnel, when the VPN is on.
    bool? tunnel;
    final status = widget.core.status;
    if (status == null || status.state.phase != Phase.running) {
      _set('tunnel', CheckState.skipped, l.nyxDoctorNotConnected);
    } else {
      tunnel = await _check('tunnel', () async {
        final t = await widget.core.call((api) => api.test());
        if (!t.ok) {
          throw SocketException(t.errorCode.isEmpty ? t.error : t.errorCode);
        }
        final ip = [
          t.exitIpv4,
          t.exitIpv6,
        ].where((s) => s.isNotEmpty).join(' · ');
        final where = [
          t.exitCountry,
          t.exitCity,
        ].where((s) => s.isNotEmpty).join(', ');
        return [
          if (ip.isNotEmpty) l.nyxDoctorExit(ltr(ip)),
          where,
          '${t.totalMs} ms',
        ].where((s) => s.isNotEmpty).join(' · ');
      });
    }
    // The public config, when one is connected: its delay through it.
    final engine = PublicEngine.instance;
    if (!engine.status.connected) {
      _set('public', CheckState.skipped, l.nyxDoctorNotConnected);
    } else {
      // Shown on its row; the verdict stays about the network itself.
      await _check('public', () async {
        final ms = await PublicTunnel.delay();
        if (ms <= 0) throw const SocketException('timeout');
        return '$ms ms';
      });
    }
    if (!mounted) return;
    setState(() {
      _busy = false;
      _cause = diagnose(
        internet: internet,
        dns: dns,
        tcp: tcp,
        tls: tls,
        udp: udp,
        relay: relay,
        tunnel: tunnel,
      );
    });
  }

  String _label(AppLocalizations l, String id) => switch (id) {
    'dns' => l.nyxDoctorDns,
    'tcp' => l.nyxDoctorTcp,
    'tls' => l.nyxDoctorTls,
    'udp' => l.nyxDoctorUdp,
    'relay' => l.nyxDoctorRelay,
    'public' => l.nyxDiagnosePublic,
    _ => l.nyxDoctorTunnel,
  };

  (String, VoidCallback?) _verdict(AppLocalizations l, DoctorCause c) =>
      switch (c) {
        DoctorCause.offline => (l.nyxCauseOffline, null),
        DoctorCause.dns => (l.nyxCauseDns, widget.onOpenDns),
        DoctorCause.tcp => (l.nyxCauseTcp, widget.onOpenWarp),
        DoctorCause.tls => (l.nyxCauseTls, widget.onOpenFragment),
        DoctorCause.relay => (l.nyxCauseRelay, widget.onOpenRelay),
        DoctorCause.tunnel => (l.nyxCauseTunnel, widget.onOpenAccounts),
        DoctorCause.udp => (l.nyxCauseUdp, null),
        DoctorCause.ok => (l.nyxCauseOk, null),
      };

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final accent = NyxScope.of(context).accent;
    final cause = _cause;
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
      children: [
        Text(
          l.nyxDoctorHint,
          style: const TextStyle(color: NyxColors.muted, height: 1.4),
        ),
        const SizedBox(height: 14),
        NyxButton(
          filled: true,
          icon: Icons.health_and_safety_rounded,
          label: _busy ? l.nyxDoctorRunning : l.nyxDoctorRun,
          onPressed: _busy ? null : _run,
        ),
        const SizedBox(height: 16),
        if (_state.isNotEmpty)
          NyxGroup(
            title: l.nyxDoctor,
            children: [
              for (final id in _order)
                ListTile(
                  dense: true,
                  leading: _StateIcon(
                    state: _state[id] ?? CheckState.waiting,
                    accent: accent,
                  ),
                  title: Text(
                    _label(l, id),
                    style: const TextStyle(color: NyxColors.text, fontSize: 15),
                  ),
                  subtitle: (_detail[id] ?? '').isEmpty
                      ? null
                      : Text(
                          _detail[id]!,
                          style: const TextStyle(
                            color: NyxColors.muted,
                            fontSize: 12.5,
                          ),
                        ),
                ),
            ],
          ),
        if (cause != null) ...[
          NyxGlass(
            skew: -0.03,
            tilt: false,
            color: cause == DoctorCause.ok ? NyxColors.good : NyxColors.warn,
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l.nyxDoctorVerdict,
                  style: const TextStyle(
                    color: NyxColors.text,
                    fontWeight: FontWeight.w700,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  _verdict(l, cause).$1,
                  style: const TextStyle(color: NyxColors.text, height: 1.5),
                ),
                if (_verdict(l, cause).$2 case final fix?)
                  Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: FilledButton.icon(
                      onPressed: fix,
                      icon: const Icon(Icons.build_rounded, size: 18),
                      label: Text(l.nyxDoctorFix),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Text(
            l.nyxDoctorIpv6Note,
            style: const TextStyle(
              color: NyxColors.muted,
              fontSize: 12.5,
              height: 1.4,
            ),
          ),
        ],
        if (widget.footer.isNotEmpty) ...[
          const SizedBox(height: 16),
          NyxGroup(title: l.nyxSubDiagnostics, children: widget.footer),
        ],
      ],
    );
  }
}

class _StateIcon extends StatelessWidget {
  const _StateIcon({required this.state, required this.accent});

  final CheckState state;
  final Color accent;

  @override
  Widget build(BuildContext context) => switch (state) {
    CheckState.running => SizedBox.square(
      dimension: 20,
      child: CircularProgressIndicator(strokeWidth: 2.2, color: accent),
    ),
    CheckState.ok => const Icon(
      Icons.check_circle_rounded,
      color: NyxColors.good,
    ),
    CheckState.failed => const Icon(Icons.cancel_rounded, color: NyxColors.bad),
    CheckState.skipped => const Icon(
      Icons.remove_circle_outline_rounded,
      color: NyxColors.muted,
    ),
    CheckState.waiting => const Icon(
      Icons.radio_button_unchecked_rounded,
      color: NyxColors.muted,
    ),
  };
}
