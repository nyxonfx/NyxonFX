import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';

/// The kinds of VPN profile files NyxonFX imports besides config links.
enum ProfileKind {
  wireguard('WireGuard'),
  openvpn('OpenVPN');

  const ProfileKind(this.label);

  final String label;
}

/// A WireGuard (.conf) or OpenVPN (.ovpn) profile, kept as the user gave
/// it. [host] and [port] are read from it for the list.
///
/// TODO(nyxonfx): no built-in tunnel for these yet. WireGuard can run in
/// sing-box (its WireGuard endpoint) once the core has it
/// (docs/NYXONFX_PUBLIC_CONFIGS.md); OpenVPN needs its own native library
/// (OpenVPN 3 core). Until then the profile is stored, shown and exported
/// (to use in the official WireGuard / OpenVPN app).
@immutable
class TunnelProfile {
  const TunnelProfile({
    required this.id,
    required this.kind,
    required this.name,
    required this.text,
    required this.host,
    required this.port,
    this.source = '',
  });

  final String id;
  final ProfileKind kind;
  final String name;

  /// The whole file.
  final String text;
  final String host;
  final int port;

  /// Where it came from: a provider's id (proton) or empty.
  final String source;

  Map<String, Object?> toJson() => {
    'id': id,
    'kind': kind.name,
    'name': name,
    'text': text,
    'source': source,
  };

  static TunnelProfile? fromJson(Object? j) {
    if (j is! Map<String, Object?>) return null;
    final text = j['text'];
    if (text is! String) return null;
    final p = parseProfile(
      text,
      name: j['name'] is String ? j['name']! as String : '',
      source: j['source'] is String ? j['source']! as String : '',
    );
    if (p == null) return null;
    return TunnelProfile(
      id: j['id'] is String ? j['id']! as String : p.id,
      kind: p.kind,
      name: p.name,
      text: p.text,
      host: p.host,
      port: p.port,
      source: p.source,
    );
  }
}

String _id(String text) {
  var h = 0x811c9dc5;
  for (final c in utf8.encode(text)) {
    h = ((h ^ c) * 0x01000193) & 0xffffffff;
  }
  return 'p${h.toRadixString(16)}';
}

/// Splits "host:port" and "[v6]:port".
(String, int)? _hostPort(String s) {
  final t = s.trim();
  final colon = t.lastIndexOf(':');
  if (colon <= 0) return null;
  var host = t.substring(0, colon);
  if (host.startsWith('[') && host.endsWith(']')) {
    host = host.substring(1, host.length - 1);
  }
  final port = int.tryParse(t.substring(colon + 1));
  if (host.isEmpty || port == null) return null;
  return (host, port);
}

/// A WireGuard .conf: [Interface] with a PrivateKey and [Peer] with an
/// Endpoint and a PublicKey.
TunnelProfile? _wireguard(String text, String name, String source) {
  String? section;
  final values = <String, String>{};
  for (final raw in const LineSplitter().convert(text)) {
    final line = raw.split('#').first.trim();
    if (line.isEmpty) continue;
    if (line.startsWith('[') && line.endsWith(']')) {
      section = line.substring(1, line.length - 1).toLowerCase();
      continue;
    }
    final eq = line.indexOf('=');
    if (eq < 0 || section == null) continue;
    final key = '$section.${line.substring(0, eq).trim().toLowerCase()}';
    // The first peer is the one listed.
    values.putIfAbsent(key, () => line.substring(eq + 1).trim());
  }
  if (!values.containsKey('interface.privatekey') ||
      !values.containsKey('peer.publickey')) {
    return null;
  }
  final endpoint = _hostPort(values['peer.endpoint'] ?? '');
  if (endpoint == null) return null;
  return TunnelProfile(
    id: _id(text),
    kind: ProfileKind.wireguard,
    name: name.isEmpty ? 'WireGuard ${endpoint.$1}' : name,
    text: text,
    host: endpoint.$1,
    port: endpoint.$2,
    source: source,
  );
}

/// An OpenVPN .ovpn: "client" or "remote host port".
TunnelProfile? _openvpn(String text, String name, String source) {
  String? host;
  var port = 1194;
  var isOvpn = false;
  for (final raw in const LineSplitter().convert(text)) {
    final line = raw.trim();
    if (line.startsWith('#') || line.startsWith(';')) continue;
    final parts = line.split(RegExp(r'\s+'));
    if (parts.first == 'client' || parts.first == 'dev') isOvpn = true;
    if (parts.first == 'remote' && parts.length >= 2 && host == null) {
      isOvpn = true;
      host = parts[1];
      if (parts.length >= 3) port = int.tryParse(parts[2]) ?? port;
    }
    if (parts.first == 'port' && parts.length >= 2) {
      port = int.tryParse(parts[1]) ?? port;
    }
  }
  if (!isOvpn || host == null) return null;
  return TunnelProfile(
    id: _id(text),
    kind: ProfileKind.openvpn,
    name: name.isEmpty ? 'OpenVPN $host' : name,
    text: text,
    host: host,
    port: port,
    source: source,
  );
}

/// Reads a WireGuard or OpenVPN profile; null when [text] is neither.
TunnelProfile? parseProfile(
  String text, {
  String name = '',
  String source = '',
}) {
  final t = text.replaceAll('\r\n', '\n').trim();
  if (t.isEmpty) return null;
  if (t.contains('[Interface]') || t.contains('[interface]')) {
    return _wireguard(t, name, source);
  }
  return _openvpn(t, name, source);
}

/// The saved WireGuard and OpenVPN profiles: nyx-profiles.json in the data
/// folder, apart from the core's and the public configs' files.
class TunnelProfileStore extends ChangeNotifier {
  TunnelProfileStore({this.file});

  final File? file;
  List<TunnelProfile> profiles = [];

  static Future<TunnelProfileStore> load(String dataDir) async {
    final store = TunnelProfileStore(
      file: File('$dataDir${Platform.pathSeparator}nyx-profiles.json'),
    );
    try {
      final j = jsonDecode(await store.file!.readAsString());
      if (j is List<Object?>) {
        store.profiles = [for (final p in j) ?TunnelProfile.fromJson(p)];
      }
    } on FileSystemException {
      // None yet.
    } on FormatException {
      // A torn file: start empty.
    }
    return store;
  }

  Future<void> _save() async {
    notifyListeners();
    final f = file;
    if (f == null) return;
    try {
      await f.parent.create(recursive: true);
      final tmp = File('${f.path}.tmp');
      await tmp.writeAsString(
        jsonEncode([for (final p in profiles) p.toJson()]),
        flush: true,
      );
      await tmp.rename(f.path);
    } on FileSystemException {
      // Kept in memory until the next save.
    }
  }

  /// Adds the profile in [text]; null when it is not one.
  Future<TunnelProfile?> add(
    String text, {
    String name = '',
    String source = '',
  }) async {
    final p = parseProfile(text, name: name, source: source);
    if (p == null) return null;
    profiles = [
      for (final x in profiles)
        if (x.id != p.id) x,
      p,
    ];
    await _save();
    return p;
  }

  Future<void> remove(TunnelProfile p) async {
    profiles = [
      for (final x in profiles)
        if (x.id != p.id) x,
    ];
    await _save();
  }
}
