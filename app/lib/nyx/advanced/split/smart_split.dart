import 'package:material_ui/material_ui.dart';

import '../../../core/android_core.dart';
import '../../../l10n/app_localizations.dart';
import '../../nyx_theme.dart';
import '../../nyx_widgets.dart';
import '../advanced_native.dart';

/// App groups for the presets: Android's own category first, then known
/// packages (many games and players do not declare one).
enum AppGroup { games, video, audio, social, other }

const _knownGames = [
  'com.tencent.ig',
  'com.pubg.',
  'com.activision.',
  'com.supercell.',
  'com.mihoyo.',
  'com.hoyoverse.',
  'com.garena.',
  'com.miniclip.',
  'com.king.',
  'com.ea.',
  'com.epicgames.',
  'com.roblox.',
  'com.mojang.',
  'com.riotgames.',
  'com.netease.',
  'com.levelinfinite.',
  'com.nianticlabs.',
  'com.innersloth.',
  'com.dts.freefire',
  'com.mobile.legends',
];
const _knownVideo = [
  'com.google.android.youtube',
  'com.netflix.',
  'tv.twitch.',
  'com.amazon.avod',
  'com.disney.',
  'com.hbo.',
  'org.videolan.',
  'com.mxtech.',
  'com.zhiliaoapp.musically',
  'com.ss.android.ugc.',
  'com.vimeo.',
  'com.aparat',
];
const _knownAudio = [
  'com.spotify.',
  'com.soundcloud.',
  'deezer.android.',
  'com.apple.android.music',
  'com.google.android.apps.youtube.music',
  'com.shazam.',
];
const _knownSocial = [
  'org.telegram.',
  'com.instagram.',
  'com.whatsapp',
  'com.twitter.',
  'com.discord',
  'com.facebook.',
  'com.snapchat.',
  'com.reddit.',
];

bool _matches(String package, List<String> list) => list.any(
  (p) => p.endsWith('.') ? package.startsWith(p) : package.startsWith(p),
);

/// Pure, for tests: the group of [package] given Android's [category].
AppGroup groupOf(String package, String? category) {
  switch (category) {
    case 'game':
      return AppGroup.games;
    case 'video':
      return AppGroup.video;
    case 'audio':
      return AppGroup.audio;
    case 'social':
      return AppGroup.social;
  }
  if (_matches(package, _knownGames)) return AppGroup.games;
  if (_matches(package, _knownVideo)) return AppGroup.video;
  if (_matches(package, _knownAudio)) return AppGroup.audio;
  if (_matches(package, _knownSocial)) return AppGroup.social;
  return AppGroup.other;
}

/// The groups a preset picks: Gaming mode the games; Streaming mode the
/// video and music apps.
Set<AppGroup> presetGroups(String preset) => switch (preset) {
  'gaming' => {AppGroup.games},
  'streaming' => {AppGroup.video, AppGroup.audio},
  _ => const {},
};

/// Settings › Advanced features › Smart split tunneling: the per-app list
/// (upstream's, the same one as Settings › Routing › Per-app) with
/// presets, app groups, search and quick switches.
class SmartSplitPage extends StatefulWidget {
  const SmartSplitPage({super.key});

  @override
  State<SmartSplitPage> createState() => _SmartSplitPageState();
}

class _SmartSplitPageState extends State<SmartSplitPage> {
  List<InstalledApp> _apps = const [];
  Map<String, AppGroup> _groups = const {};
  AppRouting? _routing;
  bool _splitPublic = false;
  String _query = '';
  AppGroup? _filter;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final (apps, cats, routing, pub) = await (
        AndroidCore.installedApps(),
        NyxAdvancedApi.appCategories(),
        AndroidCore.appRouting(),
        NyxAdvancedApi.splitPublic(),
      ).wait;
      final launch = [
        for (final a in apps)
          if (a.launcher) a,
      ]..sort((a, b) => a.label.toLowerCase().compareTo(b.label.toLowerCase()));
      if (!mounted) return;
      setState(() {
        _apps = launch;
        _groups = {
          for (final a in launch)
            a.package: groupOf(a.package, cats[a.package]),
        };
        _routing = routing;
        _splitPublic = pub;
        _loading = false;
      });
    } on Object {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _save() async {
    final r = _routing;
    if (r == null) return;
    await AndroidCore.setAppRouting(r, apply: true);
    await AndroidCore.setRoutingEnabled(r.chosenCount > 0);
    await AndroidCore.loadRouting();
    if (mounted) setState(() {});
  }

  Future<void> _preset(AppLocalizations l, String preset) async {
    final r = _routing;
    if (r == null) return;
    final groups = presetGroups(preset);
    final picked = [
      for (final a in _apps)
        if (groups.contains(_groups[a.package])) a.package,
    ];
    // The preset's apps are the ones that use the VPN.
    r.onlyChosen = true;
    for (final p in picked) {
      r.toggle(p, true);
    }
    await _save();
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(l.nyxAdvSplitPresetDone(picked.length))),
    );
  }

  String _groupName(AppLocalizations l, AppGroup g) => switch (g) {
    AppGroup.games => l.nyxAdvGroupGames,
    AppGroup.video => l.nyxAdvGroupVideo,
    AppGroup.audio => l.nyxAdvGroupAudio,
    AppGroup.social => l.nyxAdvGroupSocial,
    AppGroup.other => l.nyxAdvGroupOther,
  };

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final accent = NyxScope.of(context).accent;
    final r = _routing;
    final muted = TextStyle(color: NyxColors.muted, fontSize: 12.5);
    if (_loading) return const Center(child: CircularProgressIndicator());
    if (r == null) {
      return Center(child: Text(l.nyxAdvAndroidOnly, style: muted));
    }
    final q = _query.toLowerCase();
    final shown = [
      for (final a in _apps)
        if ((_filter == null || _groups[a.package] == _filter) &&
            (q.isEmpty ||
                a.label.toLowerCase().contains(q) ||
                a.package.toLowerCase().contains(q)))
          a,
    ];
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
      children: [
        NyxGroup(
          title: l.nyxAdvSplitPresets,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 0, 8, 8),
              child: Row(
                children: [
                  Expanded(
                    child: NyxButton(
                      icon: Icons.sports_esports_outlined,
                      label: l.nyxAdvSplitGaming,
                      onPressed: () => _preset(l, 'gaming'),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: NyxButton(
                      icon: Icons.live_tv_rounded,
                      label: l.nyxAdvSplitStreaming,
                      onPressed: () => _preset(l, 'streaming'),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 0, 12, 4),
              child: Text(l.nyxAdvSplitPresetHint, style: muted),
            ),
            for (final (only, label) in [
              (false, l.nyxAdvSplitModeBypass),
              (true, l.nyxAdvSplitModeOnly),
            ])
              ListTile(
                dense: true,
                leading: Icon(
                  r.onlyChosen == only
                      ? Icons.radio_button_checked_rounded
                      : Icons.radio_button_off_rounded,
                  color: accent,
                ),
                title: Text(label, style: TextStyle(color: NyxColors.text)),
                onTap: () async {
                  r.onlyChosen = only;
                  await _save();
                },
              ),
            NyxRow(
              icon: Icons.public_rounded,
              title: l.nyxAdvSplitPublic,
              subtitle: l.nyxAdvSplitPublicHint,
              toggle: _splitPublic,
              onToggle: (v) async {
                await NyxAdvancedApi.setSplitPublic(v);
                setState(() => _splitPublic = v);
              },
            ),
          ],
        ),
        TextField(
          onChanged: (v) => setState(() => _query = v),
          style: TextStyle(color: NyxColors.text),
          decoration: InputDecoration(
            prefixIcon: const Icon(Icons.search_rounded),
            hintText: l.nyxAdvSplitSearch,
          ),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: [
            ChoiceChip(
              label: Text(l.nyxAdvGroupAll),
              selected: _filter == null,
              onSelected: (_) => setState(() => _filter = null),
            ),
            for (final g in AppGroup.values)
              ChoiceChip(
                label: Text(_groupName(l, g)),
                selected: _filter == g,
                onSelected: (_) => setState(() => _filter = g),
              ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          r.onlyChosen ? l.nyxAdvSplitListOnly : l.nyxAdvSplitListBypass,
          style: muted,
        ),
        for (final a in shown)
          SwitchListTile(
            dense: true,
            value: r.checked(a.package),
            title: Text(a.label, style: TextStyle(color: NyxColors.text)),
            subtitle: Text(
              '${_groupName(l, _groups[a.package] ?? AppGroup.other)} · ${a.package}',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: muted,
            ),
            onChanged: (v) async {
              r.toggle(a.package, v);
              await _save();
            },
          ),
      ],
    );
  }
}
