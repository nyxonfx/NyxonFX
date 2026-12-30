import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../app_info.dart' as info;
import 'nyx_saver.dart';
import 'remote_config.dart';

/// NyxonFX: "automatic email creation". A user who cannot reach the
/// sign-up page, or does not know how to make an email address, asks
/// support for one: their Telegram or Rubika ID and a contact email go to
/// the support relay (docs/relay/email-request-worker), which forwards them
/// to the support Telegram chat. Nothing is sent without the user pressing
/// Submit, and no password is ever asked for or sent.
///
/// This file holds the logic (validation, the puzzle, the request and its
/// delivery); email_request_ui.dart holds the card, dialog, form and
/// puzzle widgets.

/// Which account the email is for.
enum EmailRequestService {
  /// An email for a Firefox (Mozilla) account.
  firefox,

  /// A Proton account (Proton Mail / Proton VPN).
  proton;

  String get wire => name;
}

// ------------------------------------------------------------ validation

final _telegram = RegExp(r'^[A-Za-z](?:[A-Za-z0-9_]{3,30})[A-Za-z0-9]$');
final _rubika = RegExp(r'^[A-Za-z](?:[A-Za-z0-9_.]{1,30})[A-Za-z0-9]$');
final _email = RegExp(
  r"^[A-Za-z0-9.!#$%&'*+/=?^_`{|}~-]+@[A-Za-z0-9](?:[A-Za-z0-9-]{0,61}[A-Za-z0-9])?(?:\.[A-Za-z0-9](?:[A-Za-z0-9-]{0,61}[A-Za-z0-9])?)*\.[A-Za-z]{2,24}$",
);

/// [v] without spaces and without one leading @.
String normalizeHandle(String v) {
  final t = v.trim();
  return t.startsWith('@') ? t.substring(1) : t;
}

/// Why a field is not valid, or null when it is (or is empty and
/// optional).
enum FieldProblem { required, invalid }

/// A Telegram username: 5–32 characters, letters, digits and underscores,
/// starting with a letter and not ending with an underscore; the @ is
/// optional. Empty is fine (Telegram or Rubika is required, see
/// [contactProblem]).
FieldProblem? telegramProblem(String v) {
  final h = normalizeHandle(v);
  if (h.isEmpty) return null;
  return _telegram.hasMatch(h) && !h.contains('__')
      ? null
      : FieldProblem.invalid;
}

/// A Rubika ID: 3–32 characters, letters, digits, underscores and dots,
/// starting with a letter; the @ is optional. Empty is fine.
FieldProblem? rubikaProblem(String v) {
  final h = normalizeHandle(v);
  if (h.isEmpty) return null;
  return _rubika.hasMatch(h) ? null : FieldProblem.invalid;
}

/// The user's current email, for support's answer: required.
FieldProblem? emailProblem(String v) {
  final t = v.trim();
  if (t.isEmpty) return FieldProblem.required;
  return t.length <= 254 && _email.hasMatch(t) ? null : FieldProblem.invalid;
}

/// At least one of Telegram and Rubika.
bool contactGiven(String telegram, String rubika) =>
    normalizeHandle(telegram).isNotEmpty || normalizeHandle(rubika).isNotEmpty;

/// Whether the form can be sent (the puzzle aside).
bool emailRequestFormValid({
  required String telegram,
  required String rubika,
  required String email,
}) =>
    contactGiven(telegram, rubika) &&
    telegramProblem(telegram) == null &&
    rubikaProblem(rubika) == null &&
    emailProblem(email) == null;

// ---------------------------------------------------------------- puzzle

/// The security puzzle: NYX_NFX with the O missing, and three letter tiles
/// (the O and two decoys from A–Z without O, Q and D) in random order. Dropping the
/// O in the slot solves it; a wrong tile reshuffles with new decoys.
class LetterPuzzle extends ChangeNotifier {
  LetterPuzzle({math.Random? random}) : _random = random ?? math.Random() {
    _deal();
  }

  /// The missing letter.
  static const answer = 'O';

  /// The word around the slot.
  static const before = 'NYX', after = 'NFX';

  final math.Random _random;
  List<String> _tiles = const [];
  bool _solved = false;
  int _misses = 0;

  /// The three tiles, in the order shown.
  List<String> get tiles => _tiles;
  bool get solved => _solved;

  /// Wrong tiles dropped so far.
  int get misses => _misses;

  void _deal() {
    // A–Z without O, and without Q and D, which look like an O in the
    // puzzle's typeface.
    const letters = 'ABCEFGHIJKLMNPRSTUVWXYZ';
    final decoys = <String>{};
    while (decoys.length < 2) {
      decoys.add(letters[_random.nextInt(letters.length)]);
    }
    final tiles = [answer, ...decoys]..shuffle(_random);
    _tiles = List.unmodifiable(tiles);
  }

  /// [letter] dropped in the slot: true when it was the O.
  bool drop(String letter) {
    if (_solved) return true;
    if (letter == answer) {
      _solved = true;
      notifyListeners();
      return true;
    }
    _misses++;
    _deal();
    notifyListeners();
    return false;
  }

  /// A new puzzle (after a send, or to start over).
  void reset() {
    _solved = false;
    _deal();
    notifyListeners();
  }
}

// --------------------------------------------------------------- request

/// One request to support.
@immutable
class EmailRequest {
  const EmailRequest({
    required this.service,
    required this.telegram,
    required this.rubika,
    required this.email,
    required this.locale,
    required this.nonce,
    required this.ts,
    this.appVersion = info.appVersion,
  });

  /// A request from the form's fields: handles get their @, the email is
  /// trimmed, a fresh nonce and the time are added.
  factory EmailRequest.fromForm({
    required EmailRequestService service,
    required String telegram,
    required String rubika,
    required String email,
    required String locale,
    math.Random? random,
    DateTime? now,
  }) {
    String handle(String v) {
      final h = normalizeHandle(v);
      return h.isEmpty ? '' : '@$h';
    }

    final r = random ?? math.Random.secure();
    return EmailRequest(
      service: service,
      telegram: handle(telegram),
      rubika: handle(rubika),
      email: email.trim(),
      locale: locale,
      nonce: [
        for (var i = 0; i < 16; i++)
          r.nextInt(256).toRadixString(16).padLeft(2, '0'),
      ].join(),
      ts: (now ?? DateTime.now()).toUtc().millisecondsSinceEpoch ~/ 1000,
    );
  }

  final EmailRequestService service;
  final String telegram;
  final String rubika;
  final String email;
  final String appVersion;
  final String locale;
  final String nonce;

  /// Seconds since the epoch (UTC).
  final int ts;

  Map<String, Object?> toJson() => {
    'service': service.wire,
    'telegram': telegram,
    'rubika': rubika,
    'email': email,
    'appVersion': appVersion,
    'locale': locale,
    'nonce': nonce,
    'ts': ts,
  };

  /// The request as text, for sending it to support by hand (Telegram).
  String toText() => [
    'NyxonFX — email request',
    'Service: ${service == EmailRequestService.proton ? 'Proton' : 'Firefox account'}',
    if (telegram.isNotEmpty) 'Telegram: $telegram',
    if (rubika.isNotEmpty) 'Rubika: $rubika',
    'Email: $email',
    'App: $appVersion · $locale',
  ].join('\n');
}

/// How a send ended.
sealed class EmailRequestResult {
  const EmailRequestResult();
}

class EmailRequestSent extends EmailRequestResult {
  const EmailRequestSent(this.requestId);
  final String requestId;
}

/// Why a send did not go through: [notConfigured] (no relay deployed yet),
/// [rateLimited] (too many requests from this network; [retryAfter] when
/// the relay said), [rejected] (the relay refused a field), [network].
enum EmailRequestFailure { notConfigured, rateLimited, rejected, network }

class EmailRequestFailed extends EmailRequestResult {
  const EmailRequestFailed(this.reason, {this.detail = '', this.retryAfter});
  final EmailRequestFailure reason;
  final String detail;
  final Duration? retryAfter;
}

/// Reads the relay's answer: status [code] and [body] ({ok, requestId} or
/// {ok: false, error}).
EmailRequestResult readRelayAnswer(int code, String body, {String? retry}) {
  Map<String, Object?> j = const {};
  try {
    final d = jsonDecode(body);
    if (d is Map<String, Object?>) j = d;
  } on FormatException {
    // Not JSON: judged by the status.
  }
  final id = j['requestId'];
  if (code == 200 && j['ok'] == true && id is String && id.isNotEmpty) {
    return EmailRequestSent(id);
  }
  final error = j['error'] is String ? j['error']! as String : '';
  if (code == 429) {
    final s = int.tryParse(retry ?? '');
    return EmailRequestFailed(
      EmailRequestFailure.rateLimited,
      detail: error,
      retryAfter: s == null ? null : Duration(seconds: s),
    );
  }
  if (code == 400 || code == 422) {
    return EmailRequestFailed(EmailRequestFailure.rejected, detail: error);
  }
  return EmailRequestFailed(
    EmailRequestFailure.network,
    detail: error.isNotEmpty ? error : 'HTTP $code',
  );
}

/// Sends requests to the relay: through the sign-up proxy first (a public
/// config that reaches the relay where it is filtered), then directly.
abstract final class EmailRequestClient {
  /// The poster; a fake in tests. [proxy] is "host:port" or null (direct).
  @visibleForTesting
  static Future<(int, String, String?)> Function(
    Uri url,
    String body,
    String? proxy,
  )
  post = _post;

  /// The sign-up proxy's address, or null; a fake in tests.
  @visibleForTesting
  static Future<String?> Function() openProxy = NyxSaverApi.signupProxyOpen;
  @visibleForTesting
  static Future<void> Function() closeProxy = NyxSaverApi.signupProxyClose;

  static Future<EmailRequestResult> send(
    EmailRequest request, {
    String? url,
  }) async {
    final target = url ?? RemoteConfig.instance.emailRequestUrl;
    if (!emailRequestUrlUsable(target)) {
      return const EmailRequestFailed(EmailRequestFailure.notConfigured);
    }
    final uri = Uri.parse(target);
    final body = jsonEncode(request.toJson());
    EmailRequestResult? last;
    String? proxy;
    try {
      proxy = Platform.isAndroid ? await openProxy() : null;
    } on Object {
      proxy = null;
    }
    try {
      for (final via in [?proxy, null]) {
        try {
          final (code, text, retry) = await post(uri, body, via);
          final r = readRelayAnswer(code, text, retry: retry);
          // A real answer from the relay: no second try.
          if (r is EmailRequestSent ||
              (r is EmailRequestFailed &&
                  r.reason != EmailRequestFailure.network)) {
            return r;
          }
          last = r;
        } on Object catch (e) {
          last = EmailRequestFailed(
            EmailRequestFailure.network,
            detail: e.runtimeType.toString(),
          );
        }
      }
    } finally {
      if (proxy != null) closeProxy().ignore();
    }
    return last ?? const EmailRequestFailed(EmailRequestFailure.network);
  }

  static Future<(int, String, String?)> _post(
    Uri url,
    String body,
    String? proxy,
  ) async {
    final client = HttpClient()
      ..connectionTimeout = const Duration(seconds: 12)
      ..userAgent = 'NyxonFX/${info.appVersion}';
    if (proxy != null) client.findProxy = (_) => 'PROXY $proxy';
    try {
      final req = await client
          .postUrl(url)
          .timeout(const Duration(seconds: 15));
      req.headers.contentType = ContentType.json;
      req.add(utf8.encode(body));
      final res = await req.close().timeout(const Duration(seconds: 20));
      final text = await res
          .transform(utf8.decoder)
          .join()
          .timeout(const Duration(seconds: 20));
      return (
        res.statusCode,
        text.length > 4096 ? text.substring(0, 4096) : text,
        res.headers.value('retry-after'),
      );
    } finally {
      client.close(force: true);
    }
  }
}
