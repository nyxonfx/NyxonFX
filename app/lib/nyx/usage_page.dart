import 'dart:async';
import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../core/core_controller.dart';
import '../core/models.dart';
import '../l10n/app_localizations.dart';
import '../ui/format.dart';
import 'nyx_saver.dart';
import 'nyx_theme.dart';
import 'nyx_widgets.dart';
import 'public_tunnel.dart';

/// What the usage summary shows; pure, for tests.
class UsageFacts {
  const UsageFacts({
    this.publicToday,
    this.firefoxToday,
    this.connectedFor,
    this.firefoxLeft,
    this.firefoxLimit,
  });

  /// Bytes today through public configs (tunnel and direct), when known.
  final int? publicToday;

  /// Bytes today in the Firefox 50 GB mode (through the VPN and direct).
  final int? firefoxToday;
  final Duration? connectedFor;
  final int? firefoxLeft;
  final int? firefoxLimit;

  /// Part of the Firefox allowance used, 0..1; null without an account.
  double? get firefoxUsed {
    final limit = firefoxLimit, left = firefoxLeft;
    if (limit == null || left == null || limit <= 0) return null;
    return (1 - left / limit).clamp(0.0, 1.0);
  }
}

/// The active Firefox account's allowance: (left, limit) in bytes, or
/// null without one or when it is unlimited.
(int, int)? firefoxAllowance(List<Account> accounts) {
  final a = accounts.where((a) => a.active).firstOrNull ?? accounts.firstOrNull;
  final u = a?.usage;
  if (u == null || u.unlimited || u.limitBytes <= 0) return null;
  return (u.remainingBytes.clamp(0, u.limitBytes), u.limitBytes);
}

/// Tools › Usage: today's data, how long the VPN has been connected, and
/// the Firefox 50 GB left. Refreshes every few seconds while open.
class UsagePage extends StatefulWidget {
  const UsagePage({super.key, required this.core});

  final CoreController core;

  @override
  State<UsagePage> createState() => _UsagePageState();
}

class _UsagePageState extends State<UsagePage> {
  UsageFacts _facts = const UsageFacts();
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _load();
    _timer = Timer.periodic(const Duration(seconds: 5), (_) => _load());
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Future<void> _load() async {
    final core = widget.core;
    int? publicToday;
    final saver = await NyxSaverApi.usage();
    if (saver != null) {
      publicToday = saver.today.tunnel.total + saver.today.direct.total;
    }
    int? firefoxToday;
    try {
      final usage = await core.call((api) => api.usage());
      final now = DateTime.now();
      final today = usage.days
          .where(
            (d) =>
                d.date != null &&
                d.date!.year == now.year &&
                d.date!.month == now.month &&
                d.date!.day == now.day,
          )
          .firstOrNull;
      firefoxToday = today == null
          ? 0
          : today.counts.vpn.total + today.counts.direct.total;
    } on Object {
      // No core: the row shows a dash.
    }
    Duration? connectedFor;
    final status = core.status;
    final since = status?.state.since;
    if (status != null &&
        status.proxyOn &&
        status.state.phase == Phase.running &&
        since != null) {
      connectedFor = DateTime.now().difference(since);
    } else if (PublicEngine.instance.connectedSince case final s?) {
      connectedFor = DateTime.now().difference(s);
    } else {
      final p = await PublicTunnel.status();
      if (p.connected) connectedFor = Duration.zero;
    }
    final allowance = firefoxAllowance(
      core.accounts?.accounts ?? const <Account>[],
    );
    if (!mounted) return;
    setState(() {
      _facts = UsageFacts(
        publicToday: publicToday,
        firefoxToday: firefoxToday,
        connectedFor: connectedFor,
        firefoxLeft: allowance?.$1,
        firefoxLimit: allowance?.$2,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final f = _facts;
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
      children: [
        UsageSummaryCard(facts: f),
        const SizedBox(height: 12),
        NyxGroup(
          title: l.nyxUsage,
          children: [
            NyxRow(
              icon: Icons.public_rounded,
              title: l.nyxUsagePublicToday,
              value: ltr(
                f.publicToday == null ? '—' : saverBytes(f.publicToday!),
              ),
            ),
            NyxRow(
              icon: Icons.local_fire_department_outlined,
              title: l.nyxUsageFirefoxToday,
              value: ltr(
                f.firefoxToday == null ? '—' : saverBytes(f.firefoxToday!),
              ),
            ),
            NyxRow(
              icon: Icons.restart_alt_rounded,
              title: l.nyxDataSaverReset,
              onTap: () async {
                final messenger = ScaffoldMessenger.of(context);
                await NyxSaverApi.resetUsage();
                messenger.showSnackBar(
                  SnackBar(content: Text(l.nyxDataSaverResetDone)),
                );
                unawaited(_load());
              },
            ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6),
          child: Text(
            l.nyxUsageNote,
            style: const TextStyle(color: NyxColors.muted, fontSize: 12),
          ),
        ),
      ],
    );
  }
}

/// The summary card: the Firefox allowance as a ring, today's data and
/// the connected time beside it. Static: painted once per change.
class UsageSummaryCard extends StatelessWidget {
  const UsageSummaryCard({super.key, required this.facts});

  final UsageFacts facts;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final accent = NyxScope.of(context).accent;
    final f = facts;
    final today = (f.publicToday ?? 0) + (f.firefoxToday ?? 0);
    final used = f.firefoxUsed;
    Widget stat(String label, String value) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(color: NyxColors.muted, fontSize: 12),
          ),
          Text(
            ltr(value),
            style: const TextStyle(
              color: NyxColors.text,
              fontSize: 18,
              fontWeight: FontWeight.w600,
              fontFeatures: [FontFeature.tabularFigures()],
            ),
          ),
        ],
      ),
    );
    return NyxGlass(
      skew: -0.03,
      tilt: false,
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          SizedBox.square(
            dimension: 112,
            child: CustomPaint(
              painter: _RingPainter(used ?? 0, accent),
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'Firefox',
                      style: TextStyle(color: NyxColors.muted, fontSize: 11),
                    ),
                    Text(
                      ltr(
                        f.firefoxLeft == null
                            ? '—'
                            : saverBytes(f.firefoxLeft!),
                      ),
                      style: const TextStyle(
                        color: NyxColors.text,
                        fontWeight: FontWeight.w700,
                        fontSize: 15,
                      ),
                    ),
                    if (f.firefoxLimit != null)
                      Text(
                        l.nyxUsageOf(ltr(saverBytes(f.firefoxLimit!))),
                        style: const TextStyle(
                          color: NyxColors.muted,
                          fontSize: 10.5,
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                stat(l.nyxUsageToday, saverBytes(today)),
                stat(
                  l.nyxUsageConnected,
                  f.connectedFor == null
                      ? l.nyxUsageNotConnected
                      : clockText(f.connectedFor!),
                ),
                stat(
                  l.nyxUsageFirefoxLeft,
                  f.firefoxLeft == null ? '—' : saverBytes(f.firefoxLeft!),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// 00:45:12.
String clockText(Duration d) {
  String two(int n) => n.toString().padLeft(2, '0');
  return '${two(d.inHours)}:${two(d.inMinutes % 60)}:${two(d.inSeconds % 60)}';
}

class _RingPainter extends CustomPainter {
  _RingPainter(this.used, this.color);

  final double used;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final r = rect.deflate(8);
    canvas.drawArc(
      r,
      0,
      math.pi * 2,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 9
        ..color = Colors.white.withValues(alpha: 0.08),
    );
    final left = 1 - used;
    if (left <= 0) return;
    canvas.drawArc(
      r,
      -math.pi / 2,
      math.pi * 2 * left,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 9
        ..strokeCap = StrokeCap.round
        ..color = color,
    );
  }

  @override
  bool shouldRepaint(_RingPainter old) =>
      old.used != used || old.color != color;
}
