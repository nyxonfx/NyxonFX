import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';

/// The opt-in modules of Settings › Advanced features. Each is off until
/// the user turns it on; a module that is off starts nothing (no timer, no
/// native call) and its page is never built.
enum AdvancedModule {
  killSwitch('kill_switch'),
  speedTest('speed_test'),
  profiles('profiles'),
  smartSplit('smart_split'),
  stealth('stealth'),
  multiHop('multi_hop'),
  privacyReport('privacy_report');

  const AdvancedModule(this.key);

  final String key;
}

/// Two of the user's own configs chained, entry → exit (Multi-Hop).
@immutable
class HopChain {
  const HopChain({
    required this.id,
    required this.name,
    required this.entry,
    required this.exit,
  });

  final String id;
  final String name;

  /// Share links: the first hop and the one the internet sees.
  final String entry;
  final String exit;

  Map<String, Object?> toJson() => {
    'id': id,
    'name': name,
    'entry': entry,
    'exit': exit,
  };

  static HopChain? fromJson(Object? j) {
    if (j is! Map<String, Object?>) return null;
    final id = j['id'], entry = j['entry'], exit = j['exit'];
    if (id is! String || entry is! String || exit is! String) return null;
    return HopChain(
      id: id,
      name: j['name'] is String ? j['name']! as String : '',
      entry: entry,
      exit: exit,
    );
  }
}

/// The modules' switches and settings, in `nyx-advanced.json` beside the
/// app's other files. Nothing here leaves the phone.
class AdvancedPrefs extends ChangeNotifier {
  AdvancedPrefs._();

  static final instance = AdvancedPrefs._();

  @visibleForTesting
  static AdvancedPrefs fresh() => AdvancedPrefs._();

  File? _file;

  /// The modules turned on.
  Set<AdvancedModule> enabled = {};

  // Smart Kill Switch & Network Lock.
  bool autoReconnect = false;
  bool networkLock = false;

  /// What Network Lock does on an untrusted network: 'warn' or 'connect'.
  String lockAction = 'warn';
  List<String> trustedWifi = [];
  bool trustMobile = false;

  /// The engine last seen connected ('public' or 'firefox') and its config,
  /// for auto-connect and auto-reconnect.
  String lastEngine = '';
  String lastUri = '';

  // Speed test & smart select.
  bool autoSelect = false;
  int probeSamples = 5;

  // One-click profiles: the one applied last ('' none).
  String activeProfile = '';

  // Stealth: the Firefox engine's values before it was turned on.
  Map<String, Object?> stealthSnapshot = {};

  // Multi-Hop.
  List<HopChain> chains = [];

  bool isOn(AdvancedModule m) => enabled.contains(m);

  Future<void> load(String dataDir) async {
    _file = File('$dataDir${Platform.pathSeparator}nyx-advanced.json');
    try {
      final j = jsonDecode(await _file!.readAsString());
      if (j is Map<String, Object?>) fromJson(j);
    } on FileSystemException {
      // Defaults: everything off.
    } on FormatException {
      // A torn file: defaults.
    }
    notifyListeners();
  }

  void fromJson(Map<String, Object?> j) {
    final on = j['enabled'];
    enabled = {
      if (on is List)
        for (final m in AdvancedModule.values)
          if (on.contains(m.key)) m,
    };
    autoReconnect = j['auto_reconnect'] == true;
    networkLock = j['network_lock'] == true;
    lockAction = j['lock_action'] == 'connect' ? 'connect' : 'warn';
    trustedWifi = [
      if (j['trusted_wifi'] case final List<Object?> l)
        ...l.whereType<String>(),
    ];
    trustMobile = j['trust_mobile'] == true;
    lastEngine = j['last_engine'] is String ? j['last_engine']! as String : '';
    lastUri = j['last_uri'] is String ? j['last_uri']! as String : '';
    autoSelect = j['auto_select'] == true;
    if (j['probe_samples'] case final int n) probeSamples = n.clamp(3, 10);
    activeProfile = j['active_profile'] is String
        ? j['active_profile']! as String
        : '';
    if (j['stealth_snapshot'] case final Map<String, Object?> m) {
      stealthSnapshot = Map.of(m);
    }
    chains = [
      if (j['chains'] case final List<Object?> l)
        for (final c in l) ?HopChain.fromJson(c),
    ];
  }

  Map<String, Object?> toJson() => {
    'enabled': [for (final m in enabled) m.key]..sort(),
    if (autoReconnect) 'auto_reconnect': true,
    if (networkLock) 'network_lock': true,
    'lock_action': lockAction,
    if (trustedWifi.isNotEmpty) 'trusted_wifi': trustedWifi,
    if (trustMobile) 'trust_mobile': true,
    if (lastEngine.isNotEmpty) 'last_engine': lastEngine,
    if (lastUri.isNotEmpty) 'last_uri': lastUri,
    if (autoSelect) 'auto_select': true,
    'probe_samples': probeSamples,
    if (activeProfile.isNotEmpty) 'active_profile': activeProfile,
    if (stealthSnapshot.isNotEmpty) 'stealth_snapshot': stealthSnapshot,
    if (chains.isNotEmpty) 'chains': [for (final c in chains) c.toJson()],
  };

  /// Changes what [change] changes, tells the listeners and saves.
  Future<void> edit(void Function(AdvancedPrefs p) change) async {
    change(this);
    notifyListeners();
    final f = _file;
    if (f == null) return;
    try {
      await f.parent.create(recursive: true);
      final tmp = File('${f.path}.tmp');
      await tmp.writeAsString(jsonEncode(toJson()), flush: true);
      await tmp.rename(f.path);
    } on FileSystemException {
      // Kept for this run.
    }
  }

  Future<void> setModule(AdvancedModule m, bool on) => edit((p) {
    on ? p.enabled.add(m) : p.enabled.remove(m);
  });
}
