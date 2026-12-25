import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';

/// The protocols a public config link can be, by its scheme.
enum ConfigProtocol {
  vless('VLESS'),
  vmess('VMess'),
  trojan('Trojan'),
  shadowsocks('Shadowsocks'),
  hysteria2('Hysteria2'),
  tuic('TUIC');

  const ConfigProtocol(this.label);

  final String label;

  /// Hysteria2 and TUIC run over QUIC (UDP): a TCP ping says nothing.
  bool get udp => this == hysteria2 || this == tuic;
}

/// One server from a config link (vless://, vmess://, trojan://, ss://,
/// hysteria2:// or hy2://, tuic://). [uri] is the link as given, which is
/// what a future core takes; the rest is read from it for the list.
@immutable
class PublicConfig {
  const PublicConfig({
    required this.id,
    required this.uri,
    required this.protocol,
    required this.name,
    required this.host,
    required this.port,
    this.params = const {},
    this.subscriptionId,
    this.pingMs,
    this.pingAt,
  });

  final String id;
  final String uri;
  final ConfigProtocol protocol;
  final String name;
  final String host;
  final int port;

  /// The link's settings by name (security, sni, type, path, ...), and for
  /// each protocol its secret: uuid, password, method.
  final Map<String, String> params;

  /// The subscription it came from; null when added by hand.
  final String? subscriptionId;

  /// The last ping: milliseconds to open a TCP connection to the server;
  /// -1 when it failed; null when never tested.
  final int? pingMs;
  final DateTime? pingAt;

  /// A short line for the list: the transport and security, such as
  /// "Reality · tcp" or "ws · tls".
  String get detail {
    final parts = <String>[
      if ((params['security'] ?? '') == 'reality')
        'Reality'
      else if ((params['security'] ?? '').isNotEmpty &&
          params['security'] != 'none')
        params['security']!.toUpperCase(),
      if ((params['type'] ?? '').isNotEmpty && params['type'] != 'tcp')
        params['type']!,
    ];
    return parts.join(' · ');
  }

  PublicConfig withPing(int? ms) => PublicConfig(
    id: id,
    uri: uri,
    protocol: protocol,
    name: name,
    host: host,
    port: port,
    params: params,
    subscriptionId: subscriptionId,
    pingMs: ms,
    pingAt: DateTime.now(),
  );

  Map<String, Object?> toJson() => {
    'id': id,
    'uri': uri,
    'subscription': subscriptionId,
    'ping_ms': pingMs,
    'ping_at': pingAt?.toIso8601String(),
  };

  static PublicConfig? fromJson(Object? j) {
    if (j is! Map<String, Object?>) return null;
    final uri = j['uri'];
    if (uri is! String) return null;
    final parsed = parseConfigUri(
      uri,
      id: j['id'] is String ? j['id']! as String : null,
      subscriptionId: j['subscription'] is String
          ? j['subscription']! as String
          : null,
    );
    if (parsed == null) return null;
    return PublicConfig(
      id: parsed.id,
      uri: parsed.uri,
      protocol: parsed.protocol,
      name: parsed.name,
      host: parsed.host,
      port: parsed.port,
      params: parsed.params,
      subscriptionId: parsed.subscriptionId,
      pingMs: j['ping_ms'] is int ? j['ping_ms']! as int : null,
      pingAt: j['ping_at'] is String
          ? DateTime.tryParse(j['ping_at']! as String)
          : null,
    );
  }

  /// The sing-box outbound this config is (https://sing-box.sagernet.org/configuration/outbound/).
  /// The core reads the link itself ([uri], core/internal/publicbox); this
  /// stands in only for a link the core cannot read. Only the common fields.
  Map<String, Object?> toSingBoxOutbound() {
    final p = params;
    Map<String, Object?>? tls() {
      final security = p['security'] ?? '';
      final needs =
          security == 'tls' ||
          security == 'reality' ||
          protocol == ConfigProtocol.trojan ||
          protocol.udp;
      if (!needs) return null;
      return {
        'enabled': true,
        'server_name': p['sni'] ?? p['peer'] ?? host,
        if (p['allowInsecure'] == '1' || p['insecure'] == '1') 'insecure': true,
        if ((p['alpn'] ?? '').isNotEmpty) 'alpn': p['alpn']!.split(','),
        if ((p['fp'] ?? '').isNotEmpty)
          'utls': {'enabled': true, 'fingerprint': p['fp']},
        if (security == 'reality')
          'reality': {
            'enabled': true,
            'public_key': p['pbk'] ?? '',
            'short_id': p['sid'] ?? '',
          },
      };
    }

    Map<String, Object?>? transport() => switch (p['type'] ?? 'tcp') {
      'ws' => {
        'type': 'ws',
        'path': p['path'] ?? '/',
        if ((p['host'] ?? '').isNotEmpty) 'headers': {'Host': p['host']},
      },
      'grpc' => {'type': 'grpc', 'service_name': p['serviceName'] ?? ''},
      'http' || 'h2' => {
        'type': 'http',
        'path': p['path'] ?? '/',
        if ((p['host'] ?? '').isNotEmpty) 'host': [p['host']],
      },
      'httpupgrade' => {
        'type': 'httpupgrade',
        'path': p['path'] ?? '/',
        if ((p['host'] ?? '').isNotEmpty) 'host': p['host'],
      },
      _ => null,
    };

    final base = <String, Object?>{
      'tag': id,
      'server': host,
      'server_port': port,
    };
    return switch (protocol) {
      ConfigProtocol.vless => {
        'type': 'vless',
        ...base,
        'uuid': p['uuid'] ?? '',
        if ((p['flow'] ?? '').isNotEmpty) 'flow': p['flow'],
        'tls': ?tls(),
        'transport': ?transport(),
      },
      ConfigProtocol.vmess => {
        'type': 'vmess',
        ...base,
        'uuid': p['uuid'] ?? '',
        'security': p['scy'] ?? 'auto',
        'alter_id': int.tryParse(p['aid'] ?? '0') ?? 0,
        'tls': ?tls(),
        'transport': ?transport(),
      },
      ConfigProtocol.trojan => {
        'type': 'trojan',
        ...base,
        'password': p['password'] ?? '',
        'tls': ?tls(),
        'transport': ?transport(),
      },
      ConfigProtocol.shadowsocks => {
        'type': 'shadowsocks',
        ...base,
        'method': p['method'] ?? '',
        'password': p['password'] ?? '',
        if ((p['plugin'] ?? '').isNotEmpty) 'plugin': p['plugin'],
      },
      ConfigProtocol.hysteria2 => {
        'type': 'hysteria2',
        ...base,
        'password': p['password'] ?? '',
        if ((p['obfs'] ?? '').isNotEmpty)
          'obfs': {'type': p['obfs'], 'password': p['obfs-password'] ?? ''},
        'tls': ?tls(),
      },
      ConfigProtocol.tuic => {
        'type': 'tuic',
        ...base,
        'uuid': p['uuid'] ?? '',
        'password': p['password'] ?? '',
        if ((p['congestion_control'] ?? '').isNotEmpty)
          'congestion_control': p['congestion_control'],
        'tls': ?tls(),
      },
    };
  }
}

/// A subscription link: a URL whose page lists config links (as plain
/// lines or base64, as v2rayN, Hiddify and most panels serve them).
@immutable
class Subscription {
  const Subscription({
    required this.id,
    required this.url,
    required this.name,
    this.updatedAt,
  });

  final String id;
  final String url;
  final String name;
  final DateTime? updatedAt;

  Map<String, Object?> toJson() => {
    'id': id,
    'url': url,
    'name': name,
    'updated_at': updatedAt?.toIso8601String(),
  };

  static Subscription? fromJson(Object? j) {
    if (j is! Map<String, Object?>) return null;
    if (j['id'] is! String || j['url'] is! String) return null;
    return Subscription(
      id: j['id']! as String,
      url: j['url']! as String,
      name: j['name'] is String ? j['name']! as String : '',
      updatedAt: j['updated_at'] is String
          ? DateTime.tryParse(j['updated_at']! as String)
          : null,
    );
  }
}

/// Base64 in either alphabet, with or without its padding; null when [s]
/// is not base64 text.
String? decodeBase64Text(String s) {
  var t = s.trim().replaceAll(RegExp(r'\s'), '');
  if (t.isEmpty || !RegExp(r'^[A-Za-z0-9+/_\-]+=*$').hasMatch(t)) return null;
  t = t.replaceAll('-', '+').replaceAll('_', '/').replaceAll('=', '');
  t = t.padRight(t.length + (4 - t.length % 4) % 4, '=');
  try {
    return utf8.decode(base64.decode(t), allowMalformed: false);
  } on FormatException {
    return null;
  }
}

String _stableId(String uri) {
  // FNV-1a, 64 bits as two halves: the same link keeps its id.
  var h1 = 0x811c9dc5, h2 = 0x01000193;
  for (final c in utf8.encode(uri)) {
    h1 = ((h1 ^ c) * 0x01000193) & 0xffffffff;
    h2 = ((h2 ^ c) * 0x811c9dc5 + 7) & 0xffffffff;
  }
  return 'c${h1.toRadixString(16)}${h2.toRadixString(16)}';
}

String _fragmentName(String uri) {
  final hash = uri.indexOf('#');
  if (hash < 0) return '';
  try {
    return Uri.decodeComponent(uri.substring(hash + 1)).trim();
  } on ArgumentError {
    return uri.substring(hash + 1).trim();
  }
}

/// Reads one config link; null when it is not one this app knows.
PublicConfig? parseConfigUri(String raw, {String? id, String? subscriptionId}) {
  final uri = raw.trim();
  final scheme = uri.split('://').first.toLowerCase();
  if (!uri.contains('://')) return null;
  try {
    return switch (scheme) {
      'vmess' => _vmess(uri, id, subscriptionId),
      'ss' => _shadowsocks(uri, id, subscriptionId),
      'vless' ||
      'trojan' ||
      'hysteria2' ||
      'hy2' ||
      'tuic' => _userAtHost(uri, scheme, id, subscriptionId),
      _ => null,
    };
  } on FormatException {
    return null;
  } on ArgumentError {
    return null;
  }
}

PublicConfig? _userAtHost(
  String uri,
  String scheme,
  String? id,
  String? subscriptionId,
) {
  final u = Uri.parse(uri);
  if (u.host.isEmpty || !u.hasPort) return null;
  final protocol = switch (scheme) {
    'vless' => ConfigProtocol.vless,
    'trojan' => ConfigProtocol.trojan,
    'tuic' => ConfigProtocol.tuic,
    _ => ConfigProtocol.hysteria2,
  };
  final user = Uri.decodeComponent(u.userInfo);
  final params = <String, String>{...u.queryParameters};
  switch (protocol) {
    case ConfigProtocol.vless:
      params['uuid'] = user;
    case ConfigProtocol.tuic:
      final colon = user.indexOf(':');
      params['uuid'] = colon < 0 ? user : user.substring(0, colon);
      params['password'] = colon < 0 ? '' : user.substring(colon + 1);
    default:
      params['password'] = user;
  }
  final name = _fragmentName(uri);
  return PublicConfig(
    id: id ?? _stableId(uri),
    uri: uri,
    protocol: protocol,
    name: name.isEmpty ? '${protocol.label} ${u.host}' : name,
    host: u.host,
    port: u.port,
    params: params,
    subscriptionId: subscriptionId,
  );
}

PublicConfig? _vmess(String uri, String? id, String? subscriptionId) {
  final body = uri.substring('vmess://'.length).split('#').first;
  final text = decodeBase64Text(body);
  if (text == null) return null;
  final j = jsonDecode(text);
  if (j is! Map<String, Object?>) return null;
  String str(String k) => switch (j[k]) {
    final String s => s,
    final num n => '$n',
    _ => '',
  };
  final host = str('add');
  final port = int.tryParse(str('port'));
  if (host.isEmpty || port == null) return null;
  final tls = str('tls');
  return PublicConfig(
    id: id ?? _stableId(uri),
    uri: uri,
    protocol: ConfigProtocol.vmess,
    name: str('ps').isEmpty ? 'VMess $host' : str('ps'),
    host: host,
    port: port,
    params: {
      'uuid': str('id'),
      'aid': str('aid'),
      'scy': str('scy'),
      'type': str('net'),
      'host': str('host'),
      'path': str('path'),
      'security': tls.isEmpty ? 'none' : tls,
      'sni': str('sni'),
      'alpn': str('alpn'),
      'fp': str('fp'),
    }..removeWhere((_, v) => v.isEmpty),
    subscriptionId: subscriptionId,
  );
}

PublicConfig? _shadowsocks(String uri, String? id, String? subscriptionId) {
  var body = uri.substring('ss://'.length);
  final hash = body.indexOf('#');
  if (hash >= 0) body = body.substring(0, hash);
  var query = '';
  final q = body.indexOf('?');
  if (q >= 0) {
    query = body.substring(q + 1);
    body = body.substring(0, q);
  }
  // Legacy: the whole method:password@host:port in base64.
  if (!body.contains('@')) {
    final decoded = decodeBase64Text(body.replaceAll('/', ''));
    if (decoded == null) return null;
    body = decoded;
  }
  final at = body.lastIndexOf('@');
  if (at < 0) return null;
  var user = body.substring(0, at);
  final address = body.substring(at + 1).replaceAll('/', '');
  // SIP002: the user part is base64 of method:password, or percent-encoded.
  user = decodeBase64Text(user) ?? Uri.decodeComponent(user);
  final colon = user.indexOf(':');
  if (colon < 0) return null;
  final portAt = address.lastIndexOf(':');
  if (portAt < 0) return null;
  var host = address.substring(0, portAt);
  if (host.startsWith('[') && host.endsWith(']')) {
    host = host.substring(1, host.length - 1);
  }
  final port = int.tryParse(address.substring(portAt + 1));
  if (host.isEmpty || port == null) return null;
  final name = _fragmentName(uri);
  return PublicConfig(
    id: id ?? _stableId(uri),
    uri: uri,
    protocol: ConfigProtocol.shadowsocks,
    name: name.isEmpty ? 'Shadowsocks $host' : name,
    host: host,
    port: port,
    params: {
      'method': user.substring(0, colon),
      'password': user.substring(colon + 1),
      if (query.isNotEmpty) ...Uri.splitQueryString(query),
    },
    subscriptionId: subscriptionId,
  );
}

/// Every config link in [text]: one per line, as given, or the whole text
/// in base64 (a subscription's page). Lines it cannot read are skipped.
List<PublicConfig> parseConfigList(String text, {String? subscriptionId}) {
  var body = text.trim();
  if (!body.contains('://')) body = decodeBase64Text(body) ?? body;
  final out = <PublicConfig>[];
  final seen = <String>{};
  for (final line in const LineSplitter().convert(body)) {
    final c = parseConfigUri(line, subscriptionId: subscriptionId);
    if (c != null && seen.add(c.id)) out.add(c);
  }
  return out;
}

/// Whether [text] is a subscription link (http or https) rather than
/// config links.
bool isSubscriptionUrl(String text) {
  final t = text.trim();
  if (t.contains('\n')) return false;
  final u = Uri.tryParse(t);
  return u != null &&
      (u.scheme == 'https' || u.scheme == 'http') &&
      u.host.isNotEmpty;
}

/// Times a TCP connection to [host]:[port]: milliseconds, or -1 when it
/// did not connect within [timeout].
Future<int> tcpPing(
  String host,
  int port, {
  Duration timeout = const Duration(seconds: 4),
}) async {
  final watch = Stopwatch()..start();
  try {
    final socket = await Socket.connect(host, port, timeout: timeout);
    watch.stop();
    socket.destroy();
    return watch.elapsedMilliseconds;
  } on Object {
    return -1;
  }
}

/// The saved subscriptions and configs, and the one chosen: in
/// nyx-public-configs.json in the app's data folder.
class PublicConfigStore extends ChangeNotifier {
  PublicConfigStore({this.file});

  final File? file;

  List<Subscription> subscriptions = [];
  List<PublicConfig> configs = [];
  String? selectedId;

  /// The configs being pinged now.
  final Set<String> pinging = {};

  /// A subscription being fetched now.
  final Set<String> updating = {};

  /// How long a ping waits (Settings › Ping test).
  Duration pingTimeout = const Duration(seconds: 4);

  /// A real test through the config (the sing-box engine, on Android):
  /// milliseconds, or -1. Null where there is no engine: pings are TCP
  /// connects then, and QUIC configs are not measured.
  static Future<int> Function(PublicConfig c)? realTest;

  PublicConfig? get selected =>
      configs.where((c) => c.id == selectedId).firstOrNull;

  static Future<PublicConfigStore> load(String dataDir) async {
    final store = PublicConfigStore(
      file: File('$dataDir${Platform.pathSeparator}nyx-public-configs.json'),
    );
    try {
      final j = jsonDecode(await store.file!.readAsString());
      if (j is Map<String, Object?>) {
        store.subscriptions = [
          for (final s in (j['subscriptions'] as List<Object?>? ?? const []))
            ?Subscription.fromJson(s),
        ];
        store.configs = [
          for (final c in (j['configs'] as List<Object?>? ?? const []))
            ?PublicConfig.fromJson(c),
        ];
        if (j['selected'] case final String id) store.selectedId = id;
      }
    } on FileSystemException {
      // None yet.
    } on FormatException {
      // A torn file: start empty; the next change rewrites it.
    }
    return store;
  }

  Map<String, Object?> toJson() => {
    'subscriptions': [for (final s in subscriptions) s.toJson()],
    'configs': [for (final c in configs) c.toJson()],
    'selected': selectedId,
  };

  Future<void> _save() async {
    notifyListeners();
    final f = file;
    if (f == null) return;
    try {
      await f.parent.create(recursive: true);
      final tmp = File('${f.path}.tmp');
      await tmp.writeAsString(jsonEncode(toJson()), flush: true);
      await tmp.rename(f.path);
    } on FileSystemException {
      // Kept in memory until the next save.
    }
  }

  /// Adds what [text] holds: a subscription URL (fetched now), or config
  /// links. Answers how many configs were added.
  Future<int> import(String text, {String userAgent = 'NyxonFX'}) async {
    if (isSubscriptionUrl(text)) {
      final url = text.trim();
      final existing = subscriptions.where((s) => s.url == url).firstOrNull;
      final sub =
          existing ??
          Subscription(id: _stableId(url), url: url, name: Uri.parse(url).host);
      if (existing == null) subscriptions = [...subscriptions, sub];
      return updateSubscription(sub, userAgent: userAgent);
    }
    final found = parseConfigList(text);
    return _merge(found, null);
  }

  Future<int> _merge(List<PublicConfig> found, String? subscriptionId) async {
    final known = {for (final c in configs) c.id: c};
    final kept = [
      for (final c in configs)
        // A subscription's update replaces its own list.
        if (subscriptionId == null || c.subscriptionId != subscriptionId) c,
    ];
    var added = 0;
    final ids = {for (final c in kept) c.id};
    for (final c in found) {
      if (!ids.add(c.id)) continue;
      final old = known[c.id];
      kept.add(old?.pingMs == null ? c : c.withPing(old!.pingMs));
      if (old == null) added++;
    }
    configs = kept;
    selectedId ??= configs.firstOrNull?.id;
    if (selectedId != null && !configs.any((c) => c.id == selectedId)) {
      selectedId = configs.firstOrNull?.id;
    }
    await _save();
    return added;
  }

  /// Fetches [sub] again and replaces its configs.
  Future<int> updateSubscription(
    Subscription sub, {
    String userAgent = 'NyxonFX',
  }) async {
    updating.add(sub.id);
    notifyListeners();
    final client = HttpClient()
      ..connectionTimeout = const Duration(seconds: 15)
      ..userAgent = userAgent;
    try {
      final request = await client.getUrl(Uri.parse(sub.url));
      final response = await request.close().timeout(
        const Duration(seconds: 25),
      );
      if (response.statusCode != 200) {
        throw HttpException('HTTP ${response.statusCode}');
      }
      final body = await response
          .transform(utf8.decoder)
          .join()
          .timeout(const Duration(seconds: 25));
      final found = parseConfigList(body, subscriptionId: sub.id);
      subscriptions = [
        for (final s in subscriptions)
          if (s.id == sub.id)
            Subscription(
              id: s.id,
              url: s.url,
              name: s.name,
              updatedAt: DateTime.now(),
            )
          else
            s,
      ];
      return await _merge(found, sub.id);
    } finally {
      client.close(force: true);
      updating.remove(sub.id);
      notifyListeners();
    }
  }

  /// Fetches every subscription again; the configs added.
  Future<int> updateAll() async {
    var added = 0;
    for (final s in List.of(subscriptions)) {
      added += await updateSubscription(s);
    }
    return added;
  }

  Future<void> select(PublicConfig c) async {
    selectedId = c.id;
    await _save();
  }

  Future<void> remove(PublicConfig c) async {
    configs = [
      for (final x in configs)
        if (x.id != c.id) x,
    ];
    if (selectedId == c.id) selectedId = configs.firstOrNull?.id;
    await _save();
  }

  Future<void> removeSubscription(Subscription s) async {
    subscriptions = [
      for (final x in subscriptions)
        if (x.id != s.id) x,
    ];
    configs = [
      for (final c in configs)
        if (c.subscriptionId != s.id) c,
    ];
    if (selectedId != null && !configs.any((c) => c.id == selectedId)) {
      selectedId = configs.firstOrNull?.id;
    }
    await _save();
  }

  /// Pings [c]: a real test through it with the engine ([realTest]),
  /// else a TCP connect (QUIC protocols are not measured then).
  Future<void> ping(PublicConfig c) async {
    final real = realTest;
    if ((real == null && c.protocol.udp) || pinging.contains(c.id)) return;
    pinging.add(c.id);
    notifyListeners();
    final ms = real != null
        ? await real(c)
        : await tcpPing(c.host, c.port, timeout: pingTimeout);
    pinging.remove(c.id);
    configs = [
      for (final x in configs)
        if (x.id == c.id) x.withPing(ms) else x,
    ];
    await _save();
  }

  /// Pings every config, a few at a time.
  Future<void> pingAll() async {
    final queue = [
      ...configs.where((c) => realTest != null || !c.protocol.udp),
    ];
    Future<void> worker() async {
      while (queue.isNotEmpty) {
        await ping(queue.removeLast());
      }
    }

    await Future.wait([for (var i = 0; i < 6; i++) worker()]);
  }

  /// Puts [c] on another server address ([host], such as a clean
  /// Cloudflare IP), keeping everything else; false when its kind of link
  /// cannot be changed that way.
  Future<bool> replaceHost(PublicConfig c, String host) async {
    final uri = withHost(c, host);
    if (uri == null) return false;
    final next = parseConfigUri(uri, subscriptionId: c.subscriptionId);
    if (next == null) return false;
    configs = [
      for (final x in configs)
        if (x.id == c.id) next else if (x.id != next.id) x,
    ];
    if (selectedId == c.id) selectedId = next.id;
    await _save();
    return true;
  }

  /// All config links, one per line (Export).
  String exportText() => configs.map((c) => c.uri).join('\n');
}

/// [c]'s link with its server address changed to [host]; the SNI and Host
/// stay as they were, as a clean IP needs. Null for Shadowsocks.
String? withHost(PublicConfig c, String host) {
  try {
    switch (c.protocol) {
      case ConfigProtocol.vmess:
        final body = c.uri.substring('vmess://'.length).split('#').first;
        final text = decodeBase64Text(body);
        if (text == null) return null;
        final j = jsonDecode(text);
        if (j is! Map<String, Object?>) return null;
        j['add'] = host;
        return 'vmess://${base64.encode(utf8.encode(jsonEncode(j)))}';
      case ConfigProtocol.shadowsocks:
        return null;
      default:
        final at = c.uri.lastIndexOf('@');
        if (at < 0) return null;
        final rest = c.uri.substring(at + 1);
        final end = rest.indexOf(RegExp(r'[?#/]'));
        final hostPort = end < 0 ? rest : rest.substring(0, end);
        final colon = hostPort.lastIndexOf(':');
        if (colon < 0) return null;
        final h = host.contains(':') ? '[$host]' : host;
        var tail = end < 0 ? '' : rest.substring(end);
        // Without an SNI the old name was the SNI: keep it.
        final oldIsName = InternetAddress.tryParse(c.host) == null;
        if (oldIsName &&
            !c.params.containsKey('sni') &&
            !c.params.containsKey('peer')) {
          final hash = tail.indexOf('#');
          final query = hash < 0 ? tail : tail.substring(0, hash);
          final fragment = hash < 0 ? '' : tail.substring(hash);
          final sni = 'sni=${Uri.encodeQueryComponent(c.host)}';
          tail = query.contains('?')
              ? '$query&$sni$fragment'
              : '$query?$sni$fragment';
        }
        return '${c.uri.substring(0, at + 1)}$h${hostPort.substring(colon)}$tail';
    }
  } on FormatException {
    return null;
  }
}
