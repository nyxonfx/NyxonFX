import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../../core/core_controller.dart';
import '../../../core/models.dart';
import '../../../l10n/app_localizations.dart';
import '../../../ui/format.dart';
import '../../nyx_saver.dart';
import '../../nyx_theme.dart';
import '../../nyx_widgets.dart';
import '../../public_tunnel.dart';

/// The numbers the report shows, all counted on this phone.
class PrivacyFacts {
  const PrivacyFacts({
    this.publicToday,
    this.publicMonth,
    this.firefoxToday,
    this.firefoxWeek,
    this.session,
    this.engine = '',
    this.server = '',
  });

  /// Public configs: through the tunnel and direct (Data Saver's meter).
  final SaverPeriod? publicToday;
  final SaverPeriod? publicMonth;

  /// Firefox 50GB: the core's own counter, today and the last 7 days.
  final int? firefoxToday;
  final int? firefoxWeek;

  /// How long the current connection has lasted.
  final Duration? session;

  /// Who carries the traffic now: 'public', 'firefox' or ''.
  final String engine;
  final String server;
}

/// Settings › Advanced features › Privacy report: on this phone only. It
/// reads the usage meters the app already keeps and says plainly who sees
/// what. It sends nothing anywhere.
class PrivacyReportPage extends StatefulWidget {
  const PrivacyReportPage({super.key, required this.core});

  final CoreController core;

  @override
  State<PrivacyReportPage> createState() => _PrivacyReportPageState();
}

class _PrivacyReportPageState extends State<PrivacyReportPage> {
  PrivacyFacts _f = const PrivacyFacts();
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _load();
    _timer = Timer.periodic(const Duration(seconds: 10), (_) => _load());
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Future<void> _load() async {
    final saver = await NyxSaverApi.usage();
    int? today, week;
    try {
      final usage = await widget.core.call((api) => api.usage());
      final now = DateTime.now();
      final start = DateTime(now.year, now.month, now.day);
      today = 0;
      week = 0;
      for (final d in usage.days) {
        final date = d.date;
        if (date == null) continue;
        final total = d.counts.vpn.total + d.counts.direct.total;
        if (!date.isBefore(start)) today = today! + total;
        if (!date.isBefore(start.subtract(const Duration(days: 6)))) {
          week = week! + total;
        }
      }
    } on Object {
      // No core: shown as a dash.
    }
    final pub = await PublicTunnel.status();
    final st = widget.core.status;
    final firefoxOn =
        st != null && st.proxyOn && st.state.phase == Phase.running;
    Duration? session;
    if (firefoxOn && st.state.since != null) {
      session = DateTime.now().difference(st.state.since!);
    } else if (PublicEngine.instance.connectedSince case final s?) {
      session = DateTime.now().difference(s);
    }
    if (!mounted) return;
    setState(() {
      _f = PrivacyFacts(
        publicToday: saver?.today,
        publicMonth: saver?.month,
        firefoxToday: today,
        firefoxWeek: week,
        session: session,
        engine: pub.connected ? 'public' : (firefoxOn ? 'firefox' : ''),
        server: pub.connected ? pub.name : '',
      );
    });
  }

  String _dur(Duration d) {
    final h = d.inHours, m = d.inMinutes % 60;
    return h > 0 ? '$h:${m.toString().padLeft(2, '0')} h' : '$m min';
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final accent = NyxScope.of(context).accent;
    final f = _f;
    final muted = TextStyle(color: NyxColors.muted, fontSize: 12.5);
    String b(int? v) => ltr(v == null ? '—' : saverBytes(v));
    Widget fact(IconData icon, String text) => ListTile(
      dense: true,
      leading: Icon(icon, color: accent),
      title: Text(text, style: TextStyle(color: NyxColors.text)),
    );
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
      children: [
        NyxGroup(
          title: l.nyxAdvPrivacyTraffic,
          children: [
            NyxRow(
              icon: Icons.timer_outlined,
              title: l.nyxAdvPrivacySession,
              value: ltr(f.session == null ? '—' : _dur(f.session!)),
            ),
            NyxRow(
              icon: Icons.public_rounded,
              title: l.nyxAdvPrivacyPublicToday,
              value: b(f.publicToday?.tunnel.total),
            ),
            NyxRow(
              icon: Icons.flag_circle_outlined,
              title: l.nyxAdvPrivacyDirectToday,
              value: b(f.publicToday?.direct.total),
            ),
            NyxRow(
              icon: Icons.calendar_month_outlined,
              title: l.nyxAdvPrivacyPublicMonth,
              value: b(f.publicMonth?.tunnel.total),
            ),
            NyxRow(
              icon: Icons.local_fire_department_outlined,
              title: l.nyxAdvPrivacyFirefoxToday,
              value: b(f.firefoxToday),
            ),
            NyxRow(
              icon: Icons.date_range_outlined,
              title: l.nyxAdvPrivacyFirefoxWeek,
              value: b(f.firefoxWeek),
            ),
          ],
        ),
        NyxGroup(
          title: l.nyxAdvPrivacyWho,
          children: [
            fact(Icons.dns_outlined, switch (f.engine) {
              'public' => l.nyxAdvPrivacyNowPublic(f.server),
              'firefox' => l.nyxAdvPrivacyNowFirefox,
              _ => l.nyxAdvPrivacyNowOff,
            }),
            fact(Icons.local_fire_department_outlined, l.nyxAdvPrivacyMozilla),
            fact(Icons.public_rounded, l.nyxAdvPrivacyPublic),
            fact(Icons.cloud_outlined, l.nyxAdvPrivacyWarp),
          ],
        ),
        NyxGroup(
          title: l.nyxAdvPrivacyApp,
          children: [
            fact(Icons.block_rounded, l.nyxAdvPrivacyNoAnalytics),
            fact(Icons.phone_android_rounded, l.nyxAdvPrivacyLogs),
            fact(Icons.download_rounded, l.nyxAdvPrivacyFetches),
            fact(Icons.lock_outline_rounded, l.nyxAdvPrivacyThisReport),
          ],
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6),
          child: Text(l.nyxAdvPrivacyNote, style: muted),
        ),
      ],
    );
  }
}
