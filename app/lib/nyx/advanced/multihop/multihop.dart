import 'dart:convert';
import 'dart:io';

import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../../nyx_saver.dart';
import '../../nyx_theme.dart';
import '../../nyx_widgets.dart';
import '../../public_configs.dart';
import '../../public_tunnel.dart';
import '../advanced_prefs.dart';

/// The Multi-Hop link the core reads (core publicbox/chain.go):
/// `nyxchain://?entry=<base64url>&exit=<base64url>#name`. Pure, for tests.
String chainLink(String entry, String exit, {String name = ''}) {
  String enc(String s) =>
      base64Url.encode(utf8.encode(s.trim())).replaceAll('=', '');
  final tail = name.isEmpty ? '' : '#${Uri.encodeComponent(name)}';
  return 'nyxchain://?entry=${enc(entry)}&exit=${enc(exit)}$tail';
}

/// Reads a link [chainLink] wrote: (entry, exit), or null.
(String, String)? parseChainLink(String link) {
  if (!link.startsWith('nyxchain://')) return null;
  var rest = link.substring('nyxchain://'.length);
  final hash = rest.indexOf('#');
  if (hash >= 0) rest = rest.substring(0, hash);
  rest = rest.replaceFirst(RegExp(r'^/?\?'), '');
  final q = Uri.splitQueryString(rest);
  String? dec(String? v) {
    if (v == null || v.isEmpty) return null;
    try {
      return utf8.decode(base64Url.decode(base64Url.normalize(v)));
    } on FormatException {
      return null;
    }
  }

  final a = dec(q['entry']), b = dec(q['exit']);
  return a == null || b == null ? null : (a, b);
}

extension HopChainLink on HopChain {
  String get link => chainLink(entry, this.exit, name: name);
}

/// Settings › Advanced features › Multi-Hop: two of the user's own configs
/// chained (entry → exit) on the public configs' engine, and the Firefox
/// 50GB front hop (a public config before Mozilla), which already chains.
class MultiHopPage extends StatefulWidget {
  const MultiHopPage({super.key, required this.store});

  final PublicConfigStore store;

  @override
  State<MultiHopPage> createState() => _MultiHopPageState();
}

class _MultiHopPageState extends State<MultiHopPage> {
  bool _engine = false;
  final Map<String, int> _tested = {};
  final Set<String> _testing = {};

  @override
  void initState() {
    super.initState();
    PublicTunnel.available().then((v) {
      if (mounted) setState(() => _engine = v);
    });
  }

  String _nameOf(String uri) =>
      widget.store.configs.where((c) => c.uri == uri).firstOrNull?.name ??
      parseConfigUri(uri)?.name ??
      '?';

  Future<void> _add(AppLocalizations l) async {
    final configs = widget.store.configs;
    if (configs.length < 2) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(l.nyxAdvHopNeedTwo)));
      return;
    }
    PublicConfig entry = configs[0], exit = configs[1];
    final name = TextEditingController();
    final ok = await showDialog<bool>(
      context: context,
      builder: (dialog) => StatefulBuilder(
        builder: (dialog, set) {
          DropdownButtonFormField<PublicConfig> pick(
            String label,
            PublicConfig value,
            ValueChanged<PublicConfig> on,
          ) => DropdownButtonFormField<PublicConfig>(
            initialValue: value,
            isExpanded: true,
            decoration: InputDecoration(labelText: label),
            items: [
              for (final c in configs)
                DropdownMenuItem(
                  value: c,
                  child: Text(
                    '${c.name} · ${c.protocol.label}',
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
            ],
            onChanged: (c) {
              if (c != null) set(() => on(c));
            },
          );
          return AlertDialog(
            title: Text(l.nyxAdvHopNew),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  pick(l.nyxAdvHopEntry, entry, (c) => entry = c),
                  const SizedBox(height: 8),
                  pick(l.nyxAdvHopExit, exit, (c) => exit = c),
                  const SizedBox(height: 8),
                  TextField(
                    controller: name,
                    decoration: InputDecoration(labelText: l.nyxAdvHopName),
                  ),
                  if (exit.protocol.udp)
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Text(
                        l.nyxAdvHopUdpNote,
                        style: TextStyle(color: NyxColors.muted, fontSize: 12),
                      ),
                    ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(dialog).pop(false),
                child: Text(MaterialLocalizations.of(dialog).cancelButtonLabel),
              ),
              FilledButton(
                onPressed: entry.id == exit.id
                    ? null
                    : () => Navigator.of(dialog).pop(true),
                child: Text(MaterialLocalizations.of(dialog).okButtonLabel),
              ),
            ],
          );
        },
      ),
    );
    final n = name.text.trim();
    name.dispose();
    if (ok != true) return;
    final chain = HopChain(
      id: DateTime.now().microsecondsSinceEpoch.toRadixString(36),
      name: n.isEmpty ? '${entry.name} → ${exit.name}' : n,
      entry: entry.uri,
      exit: exit.uri,
    );
    await AdvancedPrefs.instance.edit((p) => p.chains = [...p.chains, chain]);
    if (mounted) setState(() {});
  }

  Future<void> _test(HopChain c) async {
    setState(() => _testing.add(c.id));
    final ms = await PublicTunnel.test(c.link);
    if (!mounted) return;
    setState(() {
      _testing.remove(c.id);
      _tested[c.id] = ms;
    });
  }

  Future<void> _connect(AppLocalizations l, HopChain c) async {
    final messenger = ScaffoldMessenger.of(context);
    try {
      final ok = await PublicEngine.instance.connectUri(c.link);
      if (!ok) {
        messenger.showSnackBar(SnackBar(content: Text(l.nyxAdvHopFailed)));
      }
    } on Object catch (e) {
      messenger.showSnackBar(SnackBar(content: Text('$e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final accent = NyxScope.of(context).accent;
    final chains = AdvancedPrefs.instance.chains;
    final muted = TextStyle(color: NyxColors.muted, fontSize: 12.5);
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
      children: [
        NyxGroup(
          title: l.nyxAdvHopTitle,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
              child: Text(
                _engine ? l.nyxAdvHopHint : l.nyxAdvNeedsEngine,
                style: muted,
              ),
            ),
            for (final c in chains)
              ListTile(
                dense: true,
                leading: Icon(Icons.link_rounded, color: accent),
                title: Text(c.name, style: TextStyle(color: NyxColors.text)),
                subtitle: Text(
                  '${_nameOf(c.entry)} → ${_nameOf(c.exit)}'
                  '${_tested[c.id] == null ? '' : '  ·  ${_tested[c.id]! > 0 ? l.nyxMs(_tested[c.id]!) : l.nyxAdvProbeDead}'}',
                  style: muted,
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      tooltip: l.nyxAdvTest,
                      icon: _testing.contains(c.id)
                          ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : Icon(Icons.network_ping_rounded, color: accent),
                      onPressed: !_engine || _testing.contains(c.id)
                          ? null
                          : () => _test(c),
                    ),
                    IconButton(
                      tooltip: l.nyxAdvConnect,
                      icon: Icon(
                        Icons.power_settings_new_rounded,
                        color: accent,
                      ),
                      onPressed: _engine ? () => _connect(l, c) : null,
                    ),
                    IconButton(
                      tooltip: l.nyxAdvRemove,
                      icon: Icon(Icons.close_rounded, color: NyxColors.muted),
                      onPressed: () async {
                        await AdvancedPrefs.instance.edit(
                          (p) => p.chains = [
                            for (final x in p.chains)
                              if (x.id != c.id) x,
                          ],
                        );
                        if (mounted) setState(() {});
                      },
                    ),
                  ],
                ),
              ),
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 4, 8, 8),
              child: NyxButton(
                icon: Icons.add_link_rounded,
                label: l.nyxAdvHopNew,
                onPressed: () => _add(l),
              ),
            ),
          ],
        ),
        if (Platform.isAndroid)
          NyxGroup(
            title: l.nyxAdvHopFirefox,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 0, 12, 4),
                child: Text(l.nyxAdvHopFirefoxHint, style: muted),
              ),
              const FrontHopRow(),
            ],
          ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6),
          child: Text(l.nyxAdvHopNote, style: muted),
        ),
      ],
    );
  }
}
