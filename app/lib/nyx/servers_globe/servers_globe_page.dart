import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../core/android_core.dart';
import '../../l10n/app_localizations.dart';
import '../nyx_theme.dart';
import '../public_configs.dart';
import '../public_configs_ui.dart' show runPublicConnect;
import '../public_tunnel.dart';
import 'globe_model.dart';
import 'globe_painter.dart';
import 'servers_globe_view.dart';

/// Servers by location with the app's data: the saved configs and the
/// public engine's tested ones, grouped by country; Connect goes through
/// the public engine as the Configs list does.
class ServersGlobePage extends StatefulWidget {
  const ServersGlobePage({super.key, required this.store});

  final PublicConfigStore store;

  static Route<void> route(PublicConfigStore store) =>
      MaterialPageRoute<void>(builder: (_) => ServersGlobePage(store: store));

  @override
  State<ServersGlobePage> createState() => _ServersGlobePageState();
}

class _ServersGlobePageState extends State<ServersGlobePage> {
  String? _busy;
  List<GlobeCountry> _countries = const [];
  Object? _key;

  PublicEngine get _engine => PublicEngine.instance;

  /// Grouped again only when the configs, their pings or the pool change.
  List<GlobeCountry> _grouped() {
    final key = (
      identityHashCode(widget.store.configs),
      identityHashCode(_engine.pool),
    );
    if (key != _key) {
      _key = key;
      _countries = groupByCountry(
        globeServers(widget.store.configs, _engine.pool),
      );
    }
    return _countries;
  }

  Future<void> _connect(GlobeServer s) async {
    final st = _engine.status;
    if (st.connected && st.uri == s.uri) {
      await _engine.disconnect();
      return;
    }
    setState(() => _busy = s.id);
    try {
      final c = s.config;
      if (c != null) {
        await widget.store.select(c);
        if (!mounted) return;
        await runPublicConnect(context, () => _engine.connect(c));
      } else if (s.uri != null) {
        await runPublicConnect(context, () => _engine.connectUri(s.uri!));
      }
    } finally {
      if (mounted) setState(() => _busy = null);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: GlobeColors.night,
    body: ListenableBuilder(
      listenable: Listenable.merge([widget.store, _engine]),
      builder: (context, _) {
        final countries = _grouped();
        final st = _engine.status;
        final connected = st.connected;
        GlobeServer? on;
        if (connected) {
          for (final c in countries) {
            for (final s in c.servers) {
              if (s.uri == st.uri) on = s;
            }
          }
        }
        final exit = st.country.length == 2 ? st.country.toUpperCase() : null;
        return ServersGlobeView(
          countries: countries,
          connectedId: on?.id,
          connectedCountry: connected ? (on?.country ?? exit) : null,
          busyId: _busy ?? (_engine.busy ? on?.id : null),
          pingMs: connected && st.delayMs > 0 ? st.delayMs : null,
          connectedSince: connected ? _engine.connectedSince : null,
          onConnect: (s) => unawaited(_connect(s)),
          onBack: () => Navigator.of(context).maybePop(),
          onHome: () {
            Navigator.of(context).popUntil((r) => r.isFirst);
            AndroidCore.homeRequests.value++;
          },
          onTestPings: widget.store.pinging.isNotEmpty
              ? null
              : () => unawaited(widget.store.pingAll()),
          onRefresh: () => unawaited(_refresh(context)),
        );
      },
    ),
  );

  Future<void> _refresh(BuildContext context) async {
    final l = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    try {
      await Future.wait([
        if (widget.store.subscriptions.isNotEmpty) widget.store.updateAll(),
        if (_engine.available) _engine.refresh(),
      ]);
    } on Exception catch (e) {
      messenger.showSnackBar(
        SnackBar(content: Text(l.nyxSubscriptionFailed('$e'))),
      );
    }
  }
}

/// The Configs page's way into Servers by location.
class ServersGlobeEntry extends StatelessWidget {
  const ServersGlobeEntry({super.key, required this.store});

  final PublicConfigStore store;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: () =>
              Navigator.of(context).push(ServersGlobePage.route(store)),
          child: Ink(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              gradient: const LinearGradient(
                colors: [Color(0xFF2A0F5C), Color(0xFF150733)],
              ),
              border: Border.all(
                color: GlobeColors.lilac.withValues(alpha: 0.55),
              ),
              boxShadow: const [
                BoxShadow(color: Color(0x448B3DFF), blurRadius: 16),
              ],
            ),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: [GlobeColors.lilac, GlobeColors.violet],
                    ),
                  ),
                  child: const Icon(Icons.public_rounded, color: Colors.white),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l.nyxGlobeOpen,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        l.nyxGlobeOpenHint,
                        style: const TextStyle(
                          color: Color(0xFFB9A6DD),
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Directionality.of(context) == TextDirection.rtl
                      ? Icons.chevron_left_rounded
                      : Icons.chevron_right_rounded,
                  color: NyxColors.good,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
