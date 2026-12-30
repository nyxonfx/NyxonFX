import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../../../ui/format.dart';
import '../../nyx_saver.dart' show saverBytes;
import '../../nyx_theme.dart';
import '../../nyx_widgets.dart';
import '../../public_configs.dart';
import '../../public_tunnel.dart';
import '../advanced_native.dart';
import '../advanced_prefs.dart';
import 'smart_select.dart';

/// Settings › Advanced features › Speed test & smart select.
class SpeedTestPage extends StatefulWidget {
  const SpeedTestPage({super.key, required this.store});

  final PublicConfigStore store;

  @override
  State<SpeedTestPage> createState() => _SpeedTestPageState();
}

class _SpeedTestPageState extends State<SpeedTestPage> {
  bool _engine = false;
  bool _speedBusy = false;
  SpeedResult? _speed;
  String _speedOf = '';
  bool _rankBusy = false;
  (int, int) _progress = (0, 0);
  List<ScoredConfig> _ranked = const [];

  @override
  void initState() {
    super.initState();
    PublicTunnel.available().then((v) {
      if (mounted) setState(() => _engine = v);
    });
  }

  Future<void> _runSpeed(AppLocalizations l) async {
    setState(() => _speedBusy = true);
    final s = await PublicTunnel.status();
    final chosen = widget.store.selected;
    final String uri;
    final String name;
    if (s.connected) {
      uri = '';
      name = s.name;
    } else if (chosen != null) {
      uri = chosen.uri;
      name = chosen.name;
    } else {
      uri = '';
      name = '';
    }
    final r = s.connected || chosen != null
        ? await AdvancedTunnel.speedTest(uri)
        : SpeedResult(error: l.nyxAdvSpeedNothing);
    if (!mounted) return;
    setState(() {
      _speed = r;
      _speedOf = name;
      _speedBusy = false;
    });
  }

  Future<void> _rank() async {
    setState(() {
      _rankBusy = true;
      _progress = (0, 0);
    });
    final r = await SmartSelect.rank(
      widget.store.configs,
      samples: AdvancedPrefs.instance.probeSamples,
      progress: (d, t) {
        if (mounted) setState(() => _progress = (d, t));
      },
    );
    if (mounted) {
      setState(() {
        _ranked = r;
        _rankBusy = false;
      });
    }
  }

  Future<void> _useBest(AppLocalizations l, {required bool connect}) async {
    final messenger = ScaffoldMessenger.of(context);
    final best = _ranked.where((s) => s.probe.usable).firstOrNull;
    if (best == null) {
      messenger.showSnackBar(SnackBar(content: Text(l.nyxAdvSelectNone)));
      return;
    }
    await widget.store.select(best.config);
    if (connect && _engine) {
      try {
        await PublicEngine.instance.connect(best.config);
      } on Object catch (e) {
        messenger.showSnackBar(SnackBar(content: Text('$e')));
        return;
      }
    }
    messenger.showSnackBar(
      SnackBar(content: Text(l.nyxAdvSelectDone(best.config.name))),
    );
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final accent = NyxScope.of(context).accent;
    final p = AdvancedPrefs.instance;
    final muted = TextStyle(color: NyxColors.muted, fontSize: 12.5);
    final sp = _speed;
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
      children: [
        NyxGroup(
          title: l.nyxAdvSpeedTitle,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
              child: Text(
                _engine ? l.nyxAdvSpeedHint : l.nyxAdvNeedsEngine,
                style: muted,
              ),
            ),
            if (sp != null)
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
                child: sp.ok
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            ltr('${sp.mbps.toStringAsFixed(1)} Mbps'),
                            style: TextStyle(
                              color: accent,
                              fontSize: 30,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          Text(
                            '${l.nyxAdvSpeedLatency}: ${ltr(sp.latencyMs > 0 ? l.nyxMs(sp.latencyMs) : '—')}'
                            '  ·  ${ltr(saverBytes(sp.bytes))}'
                            '${_speedOf.isEmpty ? '' : '  ·  $_speedOf'}',
                            style: TextStyle(color: NyxColors.text),
                          ),
                        ],
                      )
                    : Text(
                        l.nyxAdvSpeedFailed(sp.error),
                        style: TextStyle(color: NyxColors.text),
                      ),
              ),
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 0, 8, 8),
              child: NyxButton(
                icon: Icons.speed_rounded,
                label: _speedBusy ? l.nyxAdvTesting : l.nyxAdvSpeedRun,
                filled: true,
                onPressed: _speedBusy || !_engine ? null : () => _runSpeed(l),
              ),
            ),
          ],
        ),
        NyxGroup(
          title: l.nyxAdvSelectTitle,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
              child: Text(l.nyxAdvSelectHint, style: muted),
            ),
            NyxRow(
              icon: Icons.auto_awesome_rounded,
              title: l.nyxAdvAutoSelect,
              subtitle: l.nyxAdvAutoSelectHint,
              toggle: p.autoSelect,
              onToggle: (v) async {
                await p.edit((x) => x.autoSelect = v);
                if (mounted) setState(() {});
              },
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 4, 8, 8),
              child: Row(
                children: [
                  Expanded(
                    child: NyxButton(
                      icon: Icons.leaderboard_rounded,
                      label: _rankBusy
                          ? ltr('${_progress.$1}/${_progress.$2}')
                          : l.nyxAdvSelectRun,
                      onPressed: _rankBusy || widget.store.configs.isEmpty
                          ? null
                          : _rank,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: NyxButton(
                      icon: Icons.bolt_rounded,
                      label: l.nyxAdvSelectConnect,
                      filled: true,
                      onPressed: _rankBusy || _ranked.isEmpty
                          ? null
                          : () => _useBest(l, connect: true),
                    ),
                  ),
                ],
              ),
            ),
            if (widget.store.configs.isEmpty)
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
                child: Text(l.nyxAdvNoConfigs, style: muted),
              ),
            for (final (i, s) in _ranked.indexed)
              ListTile(
                dense: true,
                leading: CircleAvatar(
                  radius: 13,
                  backgroundColor: i == 0 && s.probe.usable
                      ? accent
                      : NyxColors.muted.withValues(alpha: 0.3),
                  child: Text(
                    '${i + 1}',
                    style: TextStyle(
                      fontSize: 12,
                      color: i == 0 && s.probe.usable
                          ? onAccent(accent)
                          : NyxColors.text,
                    ),
                  ),
                ),
                title: Text(
                  s.config.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(color: NyxColors.text),
                ),
                subtitle: Text(
                  s.probe.usable
                      ? l.nyxAdvProbeLine(
                          s.probe.medianMs,
                          s.probe.jitterMs,
                          s.probe.lossPct,
                        )
                      : l.nyxAdvProbeDead,
                  style: muted,
                ),
                trailing: s.probe.usable
                    ? Text(
                        ltr('${s.probe.score}'),
                        style: TextStyle(
                          color: accent,
                          fontWeight: FontWeight.w700,
                        ),
                      )
                    : null,
              ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6),
          child: Text(l.nyxAdvSpeedNote, style: muted),
        ),
      ],
    );
  }
}

/// At start, with Auto select on: the best config becomes the chosen one
/// a little after the first screen, so the power button uses it.
Future<void> runAutoSelect(PublicConfigStore store) async {
  final p = AdvancedPrefs.instance;
  if (!p.isOn(AdvancedModule.speedTest) || !p.autoSelect) return;
  if (store.configs.isEmpty) return;
  await Future<void>.delayed(const Duration(seconds: 8));
  final s = await PublicTunnel.status();
  if (s.connected || s.starting) return;
  try {
    await SmartSelect.selectBest(store, samples: p.probeSamples);
  } on Object {
    // Offline: the choice stays as it was.
  }
}
