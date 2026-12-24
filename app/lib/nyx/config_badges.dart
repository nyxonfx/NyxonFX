import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import '../ui/widgets.dart';
import 'nyx_theme.dart';
import 'nyx_widgets.dart';
import 'public_configs.dart';

/// The badges of the config list, kept apart from the list itself:
///
/// - Gemini (gold): a config through which Google Gemini is reachable.
///   Public configs cannot carry traffic in this build yet, so for now a
///   config counts when its name says "gemini" (any case).
///   TODO(nyxonfx): once PublicTunnel works, test https://gemini.google.com
///   through the config during its ping, in the background, and keep the
///   answer beside the ping.
/// - VIP (dark purple): the one config with the lowest successful ping,
///   worked out again from the pings whenever they change. It is locked
///   until the user stars the project on GitHub ([VipUnlock]).
abstract final class ConfigBadges {
  static const gold = Color(0xFFFFB547);
  static const vipDeep = Color(0xFF3A0CA3);
  static const vip = Color(0xFF5B21B6);
  static const vipGlow = Color(0xFF8B3DFF);

  static bool gemini(PublicConfig c) => c.name.toLowerCase().contains('gemini');

  /// The id of the config with the lowest successful ping; null before any.
  static String? vipId(List<PublicConfig> configs) {
    PublicConfig? best;
    for (final c in configs) {
      final ms = c.pingMs;
      if (ms == null || ms < 0) continue;
      if (best == null || ms < best.pingMs!) best = c;
    }
    return best?.id;
  }
}

/// What a star check answered.
enum StarCheck { starred, notStarred, rateLimited, offline, invalid }

/// The VIP config's lock: open once the user starred nyxonfx/NyxonFX on
/// GitHub. Kept in nyx-vip.json in the data folder.
class VipUnlock extends ChangeNotifier {
  VipUnlock._();

  static final instance = VipUnlock._();

  static const repo = 'nyxonfx/NyxonFX';
  static const repoUrl = 'https://github.com/$repo';

  File? _file;
  bool unlocked = false;
  String username = '';

  Future<void> load(String dataDir) async {
    _file = File('$dataDir${Platform.pathSeparator}nyx-vip.json');
    try {
      final j = jsonDecode(await _file!.readAsString());
      if (j is Map<String, Object?>) {
        unlocked = j['unlocked'] == true;
        if (j['username'] case final String u) username = u;
        notifyListeners();
      }
    } on FileSystemException {
      // Not unlocked yet.
    } on FormatException {
      // A torn file: locked; the next unlock rewrites it.
    }
  }

  Future<void> _save() async {
    notifyListeners();
    final f = _file;
    if (f == null) return;
    try {
      await f.parent.create(recursive: true);
      await f.writeAsString(
        jsonEncode({'unlocked': unlocked, 'username': username}),
        flush: true,
      );
    } on FileSystemException {
      // Unlocked for this run.
    }
  }

  static final _validName = RegExp(r'^[A-Za-z0-9](?:[A-Za-z0-9-]{0,38})$');

  /// Asks GitHub's public API whether [name] starred the repository: 204
  /// yes, 404 no. No token: 60 requests an hour per address.
  Future<StarCheck> verify(String name) async {
    final user = name.trim().replaceFirst('@', '');
    if (!_validName.hasMatch(user)) return StarCheck.invalid;
    final client = HttpClient()
      ..connectionTimeout = const Duration(seconds: 12)
      ..userAgent = 'NyxonFX';
    try {
      final request = await client.getUrl(
        Uri.https('api.github.com', '/users/$user/starred/$repo'),
      );
      request.headers.set('Accept', 'application/vnd.github+json');
      final response = await request.close().timeout(
        const Duration(seconds: 15),
      );
      await response.drain<void>();
      switch (response.statusCode) {
        case 204:
          unlocked = true;
          username = user;
          await _save();
          return StarCheck.starred;
        case 404:
          return StarCheck.notStarred;
        case 403 || 429:
          return StarCheck.rateLimited;
        default:
          return StarCheck.offline;
      }
    } on Object {
      return StarCheck.offline;
    } finally {
      client.close(force: true);
    }
  }
}

/// The sheet that unlocks the VIP config: star the project, then verify.
Future<void> showVipUnlockSheet(BuildContext context) =>
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF120A2E),
      builder: (_) => const _VipSheet(),
    );

class _VipSheet extends StatefulWidget {
  const _VipSheet();

  @override
  State<_VipSheet> createState() => _VipSheetState();
}

class _VipSheetState extends State<_VipSheet> {
  late final _name = TextEditingController(text: VipUnlock.instance.username);
  bool _checking = false;
  String? _message;
  bool _ok = false;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  Future<void> _verify() async {
    final l = AppLocalizations.of(context);
    setState(() {
      _checking = true;
      _message = null;
    });
    final result = await VipUnlock.instance.verify(_name.text);
    if (!mounted) return;
    setState(() {
      _checking = false;
      _ok = result == StarCheck.starred;
      _message = switch (result) {
        StarCheck.starred => l.nyxVipUnlocked,
        StarCheck.notStarred => l.nyxVipNotStarred,
        StarCheck.rateLimited => l.nyxVipRateLimited,
        StarCheck.offline => l.nyxVipOffline,
        StarCheck.invalid => l.nyxVipInvalidName,
      };
    });
    if (_ok) {
      await Future<void>.delayed(const Duration(milliseconds: 900));
      if (mounted) Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Row(
                children: [
                  VipBadge(),
                  SizedBox(width: 10),
                  Icon(Icons.lock_rounded, color: ConfigBadges.vipGlow),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                l.nyxVipTitle,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: NyxColors.text,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                l.nyxVipText,
                style: const TextStyle(color: NyxColors.muted),
              ),
              const SizedBox(height: 16),
              NyxButton(
                filled: true,
                color: ConfigBadges.vipGlow,
                icon: Icons.star_rounded,
                label: l.nyxVipStar,
                onPressed: () => openLink(context, VipUnlock.repoUrl),
              ),
              const SizedBox(height: 14),
              TextField(
                controller: _name,
                textDirection: TextDirection.ltr,
                autocorrect: false,
                decoration: InputDecoration(
                  labelText: l.nyxVipUsername,
                  prefixIcon: const Icon(Icons.alternate_email_rounded),
                ),
                onSubmitted: (_) => _checking ? null : _verify(),
              ),
              const SizedBox(height: 12),
              NyxButton(
                icon: Icons.verified_rounded,
                label: _checking ? l.nyxVipChecking : l.nyxVipVerify,
                onPressed: _checking ? null : _verify,
              ),
              if (_message != null)
                Padding(
                  padding: const EdgeInsets.only(top: 10),
                  child: Text(
                    _message!,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: _ok ? NyxColors.good : NyxColors.warn,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The small "VIP" corner badge.
class VipBadge extends StatelessWidget {
  const VipBadge({super.key});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(8),
      gradient: const LinearGradient(
        colors: [ConfigBadges.vipDeep, ConfigBadges.vipGlow],
      ),
      boxShadow: const [BoxShadow(color: ConfigBadges.vipGlow, blurRadius: 10)],
    ),
    child: const Text(
      'VIP',
      style: TextStyle(
        color: Colors.white,
        fontWeight: FontWeight.w800,
        fontSize: 11,
        letterSpacing: 1,
        fontFamily: 'Inter',
      ),
    ),
  );
}

/// The small gold "Gemini" chip.
class GeminiChip extends StatelessWidget {
  const GeminiChip({super.key});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(8),
      border: Border.all(color: ConfigBadges.gold),
      color: ConfigBadges.gold.withValues(alpha: 0.15),
    ),
    child: const Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.auto_awesome_rounded, size: 11, color: ConfigBadges.gold),
        SizedBox(width: 3),
        Text(
          'Gemini',
          style: TextStyle(
            color: ConfigBadges.gold,
            fontSize: 10.5,
            fontWeight: FontWeight.w700,
            fontFamily: 'Inter',
          ),
        ),
      ],
    ),
  );
}
