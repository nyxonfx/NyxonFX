import 'dart:async';
import 'dart:convert';

import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import '../ui/format.dart';
import 'nyx_theme.dart';
import 'public_tunnel.dart';

/// One service's outcome through one config (core/internal/publicbox
/// services.go).
enum ServiceState { ok, blocked, fail }

@immutable
class ServiceResult {
  const ServiceResult(this.id, this.state, this.delayMs, {this.code = 0});

  final String id;
  final ServiceState state;
  final int delayMs;
  final int code;

  static List<ServiceResult> parseList(String s) {
    final j = jsonDecode(s);
    if (j is! List) return const [];
    return [
      for (final e in j)
        if (e is Map && e['id'] is String)
          ServiceResult(
            e['id'] as String,
            switch (e['state']) {
              'ok' => ServiceState.ok,
              'blocked' => ServiceState.blocked,
              _ => ServiceState.fail,
            },
            (e['delay_ms'] as num?)?.toInt() ?? -1,
            code: (e['code'] as num?)?.toInt() ?? 0,
          ),
    ];
  }
}

/// The services the test fetches, in the order the sheet shows them; the
/// core's own list (DefaultServices) has the same ids.
const serviceIds = [
  'gemini',
  'chatgpt',
  'claude',
  'youtube',
  'instagram',
  'telegram',
  'google',
];

String serviceName(String id) => switch (id) {
  'gemini' => 'Gemini',
  'chatgpt' => 'ChatGPT',
  'claude' => 'Claude',
  'youtube' => 'YouTube',
  'instagram' => 'Instagram',
  'telegram' => 'Telegram',
  'google' => 'Google',
  _ => id,
};

IconData serviceIcon(String id) => switch (id) {
  'gemini' => Icons.auto_awesome_rounded,
  'chatgpt' => Icons.chat_bubble_outline_rounded,
  'claude' => Icons.psychology_alt_outlined,
  'youtube' => Icons.smart_display_outlined,
  'instagram' => Icons.camera_alt_outlined,
  'telegram' => Icons.send_rounded,
  _ => Icons.travel_explore_rounded,
};

/// Each config's last service test, for as long as the app runs.
class ServiceTests extends ChangeNotifier {
  ServiceTests._();

  static final instance = ServiceTests._();

  /// The tester; the engine's by default, a fake in tests.
  @visibleForTesting
  static Future<List<ServiceResult>?> Function(String uri) run =
      PublicTunnel.serviceTest;

  final _results = <String, List<ServiceResult>>{};
  final _running = <String>{};

  List<ServiceResult>? resultsFor(String uri) => _results[uri];
  bool running(String uri) => _running.contains(uri);

  /// Tests [uri] (once at a time per config); null without the engine.
  Future<List<ServiceResult>?> test(String uri) async {
    if (_running.contains(uri)) return _results[uri];
    _running.add(uri);
    notifyListeners();
    try {
      final r = await run(uri);
      if (r != null) _results[uri] = r;
      return r;
    } finally {
      _running.remove(uri);
      notifyListeners();
    }
  }
}

/// The small glass "Test" chip beside a config.
class ServiceTestChip extends StatelessWidget {
  const ServiceTestChip({super.key, required this.uri, required this.name});

  final String uri;
  final String name;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final accent = NyxScope.of(context).accent;
    return ListenableBuilder(
      listenable: ServiceTests.instance,
      builder: (context, _) {
        final tests = ServiceTests.instance;
        final done = tests.resultsFor(uri);
        final ok = done?.where((r) => r.state == ServiceState.ok).length;
        return Tooltip(
          message: l.nyxServiceTestTitle,
          child: InkWell(
            borderRadius: BorderRadius.circular(12),
            onTap: () => showServiceTestSheet(context, uri: uri, name: name),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: accent.withValues(alpha: 0.55)),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Colors.white.withValues(alpha: 0.10),
                    accent.withValues(alpha: 0.10),
                  ],
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (tests.running(uri))
                    SizedBox.square(
                      dimension: 11,
                      child: CircularProgressIndicator(
                        strokeWidth: 1.6,
                        color: accent,
                      ),
                    )
                  else
                    Icon(Icons.fact_check_outlined, size: 13, color: accent),
                  const SizedBox(width: 4),
                  Text(
                    ok == null ? l.nyxServiceTest : ltr('$ok/${done!.length}'),
                    style: TextStyle(
                      color: accent,
                      fontSize: 11.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

/// The glass sheet: every service through [uri], tested when it opens
/// unless this session tested it already.
Future<void> showServiceTestSheet(
  BuildContext context, {
  required String uri,
  required String name,
}) {
  final tests = ServiceTests.instance;
  if (tests.resultsFor(uri) == null && !tests.running(uri)) {
    unawaited(tests.test(uri));
  }
  return showModalBottomSheet<void>(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (context) => _ServiceSheet(uri: uri, name: name),
  );
}

class _ServiceSheet extends StatelessWidget {
  const _ServiceSheet({required this.uri, required this.name});

  final String uri;
  final String name;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final accent = NyxScope.of(context).accent;
    return ListenableBuilder(
      listenable: ServiceTests.instance,
      builder: (context, _) {
        final tests = ServiceTests.instance;
        final running = tests.running(uri);
        final byId = {
          for (final r in tests.resultsFor(uri) ?? const <ServiceResult>[])
            r.id: r,
        };
        final noEngine = !running && tests.resultsFor(uri) == null;
        return SafeArea(
          child: Container(
            margin: const EdgeInsets.fromLTRB(12, 0, 12, 12),
            padding: const EdgeInsets.fromLTRB(18, 14, 18, 14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: accent.withValues(alpha: 0.45)),
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xF21A2228), Color(0xF20D1216)],
              ),
              boxShadow: [
                BoxShadow(
                  color: accent.withValues(alpha: 0.18),
                  blurRadius: 24,
                  spreadRadius: -4,
                ),
                const BoxShadow(
                  color: Colors.black54,
                  offset: Offset(0, 10),
                  blurRadius: 24,
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  l.nyxServiceTestTitle,
                  style: const TextStyle(
                    color: NyxColors.text,
                    fontWeight: FontWeight.w700,
                    fontSize: 17,
                  ),
                ),
                Text(
                  ltr(name),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(color: accent, fontSize: 12.5),
                ),
                const SizedBox(height: 10),
                if (noEngine)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    child: Text(
                      l.nyxServiceNoEngine,
                      style: const TextStyle(color: NyxColors.muted),
                    ),
                  )
                else
                  for (final id in serviceIds)
                    _ServiceLine(id: id, result: byId[id], running: running),
                const SizedBox(height: 8),
                Text(
                  l.nyxServiceNote,
                  style: const TextStyle(
                    color: NyxColors.muted,
                    fontSize: 11.5,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 8),
                Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: TextButton.icon(
                    onPressed: running ? null : () => tests.test(uri),
                    icon: const Icon(Icons.refresh_rounded),
                    label: Text(
                      running ? l.nyxServiceTesting : l.nyxServiceAgain,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _ServiceLine extends StatelessWidget {
  const _ServiceLine({
    required this.id,
    required this.result,
    required this.running,
  });

  final String id;
  final ServiceResult? result;
  final bool running;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final accent = NyxScope.of(context).accent;
    final r = result;
    final (Widget mark, String text, Color color) = switch (r?.state) {
      _ when running && r == null => (
        SizedBox.square(
          dimension: 18,
          child: CircularProgressIndicator(strokeWidth: 2, color: accent),
        ),
        '',
        NyxColors.muted,
      ),
      ServiceState.ok => (
        const Icon(Icons.check_circle_rounded, color: NyxColors.good, size: 20),
        ltr(l.nyxMs(r!.delayMs)),
        NyxColors.good,
      ),
      ServiceState.blocked => (
        const Icon(Icons.block_rounded, color: NyxColors.warn, size: 20),
        l.nyxServiceBlocked,
        NyxColors.warn,
      ),
      ServiceState.fail => (
        const Icon(Icons.cancel_rounded, color: NyxColors.bad, size: 20),
        l.nyxServiceFail,
        NyxColors.bad,
      ),
      null => (
        const Icon(
          Icons.radio_button_unchecked_rounded,
          color: NyxColors.muted,
          size: 20,
        ),
        '',
        NyxColors.muted,
      ),
    };
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          Icon(serviceIcon(id), color: accent, size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              serviceName(id),
              style: const TextStyle(color: NyxColors.text, fontSize: 15),
            ),
          ),
          if (text.isNotEmpty)
            Padding(
              padding: const EdgeInsetsDirectional.only(end: 8),
              child: Text(
                text,
                style: TextStyle(color: color, fontWeight: FontWeight.w600),
              ),
            ),
          mark,
        ],
      ),
    );
  }
}
