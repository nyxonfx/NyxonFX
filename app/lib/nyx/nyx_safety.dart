import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../app_info.dart';
import '../core/android_core.dart';
import '../core/core_controller.dart';
import '../l10n/app_localizations.dart';
import '../ui/widgets.dart';
import 'nyx_theme.dart';
import 'nyx_tools.dart';
import 'nyx_widgets.dart';
import 'support_page.dart';

/// NyxonFX's repository, for the trust page's links.
const nyxRepoUrl = 'https://github.com/nyxonfx/NyxonFX';

// ------------------------------------------------------- account notice

/// Before the first Firefox sign-in on Android: the account notice (an
/// unofficial client; Mozilla could limit or ban the account). Shown once;
/// true when the user accepted it now or before. Elsewhere (the desktop
/// apps keep upstream's flow) it is always true.
Future<bool> confirmAccountNotice(BuildContext context) async {
  if (!Platform.isAndroid || NyxPrefs.instance.accountNoticeOk) return true;
  final ok = await showAccountNotice(context, asking: true);
  if (ok) await NyxPrefs.instance.update(accountNoticeOk: true);
  return ok;
}

/// The account notice; with [asking], Cancel and "I understand" buttons,
/// else a single OK (read again from Settings).
Future<bool> showAccountNotice(
  BuildContext context, {
  bool asking = false,
}) async {
  final l = AppLocalizations.of(context);
  final ok = await showDialog<bool>(
    context: context,
    barrierDismissible: !asking,
    builder: (dialog) => AlertDialog(
      icon: const Icon(Icons.privacy_tip_outlined, color: NyxColors.warn),
      title: Text(l.nyxAccountNoticeTitle),
      content: SingleChildScrollView(child: Text(l.nyxAccountNoticeBody)),
      actions: [
        if (asking)
          TextButton(
            onPressed: () => Navigator.of(dialog).pop(false),
            child: Text(MaterialLocalizations.of(dialog).cancelButtonLabel),
          ),
        FilledButton(
          onPressed: () => Navigator.of(dialog).pop(true),
          child: Text(
            asking
                ? l.nyxAccountNoticeAgree
                : MaterialLocalizations.of(dialog).okButtonLabel,
          ),
        ),
      ],
    ),
  );
  return ok ?? false;
}

// --------------------------------------------------------- sanitizing

final _email = RegExp(r'[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}');
final _ipv4 = RegExp(r'\b(?:\d{1,3}\.){3}\d{1,3}\b');
final _ipv6 = RegExp(
  r'\b(?:[0-9A-Fa-f]{1,4}:){2,7}[0-9A-Fa-f]{0,4}\b|\b(?:[0-9A-Fa-f]{1,4}:){1,6}:[0-9A-Fa-f:]*',
);
final _secretField = RegExp(
  r'((?:token|password|passwd|secret|key|auth|session|cookie|bearer|uuid|code)["\x27]?\s*[:=]\s*["\x27]?)[^\s"\x27,;&}]+',
  caseSensitive: false,
);
final _bearer = RegExp(r'(Bearer\s+)\S+', caseSensitive: false);
final _query = RegExp(r'(https?://[^\s?#]+)\?[^\s#]*');
final _configLink = RegExp(
  r'\b(vless|vmess|trojan|ss|hysteria2|hy2|tuic|wireguard)://\S+',
  caseSensitive: false,
);
final _longToken = RegExp(r'\b[A-Za-z0-9_\-]{32,}\b');

/// [text] with what could identify the user or open an account removed:
/// emails, IP addresses, tokens and passwords, URL queries, config links
/// and long opaque strings. Loopback and the tunnel's own addresses stay,
/// since they say nothing about the user and help reading the log.
String sanitizeLog(String text) {
  var s = text;
  s = s.replaceAllMapped(_configLink, (m) => '${m[1]}://[config]');
  s = s.replaceAllMapped(_bearer, (m) => '${m[1]}[token]');
  s = s.replaceAllMapped(_secretField, (m) => '${m[1]}[hidden]');
  s = s.replaceAllMapped(_query, (m) => '${m[1]}?[query]');
  s = s.replaceAll(_email, '[email]');
  s = s.replaceAllMapped(_ipv4, (m) {
    final ip = m[0]!;
    return ip.startsWith('127.') || ip.startsWith('172.19.0.') ? ip : '[ip]';
  });
  s = s.replaceAllMapped(_ipv6, (m) {
    final ip = m[0]!;
    // A time like 12:30:45 is not an address.
    if (!ip.contains(RegExp('[A-Fa-f]')) && ip.split(':').length <= 3) {
      return ip;
    }
    return ip == '::1' ? ip : '[ip6]';
  });
  s = s.replaceAll(_longToken, '[id]');
  return s;
}

// ------------------------------------------------------- error report

/// The error report: the app's version and the core's recent log,
/// sanitized, shown in full; it leaves the phone only when the user
/// copies, saves or emails it.
Future<void> showErrorReport(BuildContext context, CoreController core) async {
  final l = AppLocalizations.of(context);
  final messenger = ScaffoldMessenger.of(context);
  var log = '';
  try {
    final entries = await core.call((api) => api.logs(0));
    final last = entries.length > 400
        ? entries.sublist(entries.length - 400)
        : entries;
    log = [
      for (final e in last)
        '${e.time?.toUtc().toIso8601String() ?? ''} ${e.level} ${e.message}',
    ].join('\n');
  } on Exception catch (e) {
    log = 'log unavailable: ${e.runtimeType}';
  }
  final report = sanitizeLog(
    'NyxonFX $appVersion · ${Platform.operatingSystem} '
    '${Platform.operatingSystemVersion}\n\n$log',
  );
  if (!context.mounted) return;
  final action = await showDialog<String>(
    context: context,
    builder: (dialog) => AlertDialog(
      title: Text(l.nyxErrorReport),
      content: SizedBox(
        width: 520,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l.nyxErrorReportConsent,
              style: const TextStyle(color: NyxColors.muted),
            ),
            const SizedBox(height: 10),
            Flexible(
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.35),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: SingleChildScrollView(
                  child: SelectableText(
                    report,
                    textDirection: TextDirection.ltr,
                    style: const TextStyle(
                      fontFamily: 'monospace',
                      fontSize: 11,
                      color: NyxColors.text,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              l.nyxReportSendTo,
              style: const TextStyle(
                color: NyxColors.text,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            ReportContacts(
              onTelegram: () => Navigator.of(dialog).pop('telegram'),
              onEmail: () => Navigator.of(dialog).pop('email'),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(dialog).pop(),
          child: Text(MaterialLocalizations.of(dialog).closeButtonLabel),
        ),
        if (Platform.isAndroid)
          TextButton(
            onPressed: () => Navigator.of(dialog).pop('save'),
            child: Text(l.nyxReportSave),
          ),
        TextButton(
          onPressed: () => Navigator.of(dialog).pop('copy'),
          child: Text(l.nyxReportCopy),
        ),
      ],
    ),
  );
  switch (action) {
    case 'copy':
      await Clipboard.setData(ClipboardData(text: report));
      messenger.showSnackBar(SnackBar(content: Text(l.nyxReportCopied)));
    case 'save':
      try {
        await AndroidCore.saveFile(
          'nyxonfx-report.txt',
          Uint8List.fromList(utf8.encode(report)),
          mime: 'text/plain',
        );
      } on Exception catch (e) {
        messenger.showSnackBar(SnackBar(content: Text('$e')));
      }
    case 'telegram':
      await Clipboard.setData(ClipboardData(text: report));
      messenger.showSnackBar(SnackBar(content: Text(l.nyxReportCopied)));
      if (context.mounted) await NyxSupport.openTelegram(context);
    case 'email':
      await Clipboard.setData(ClipboardData(text: report));
      messenger.showSnackBar(SnackBar(content: Text(l.nyxReportEmailHint)));
      if (context.mounted) await NyxSupport.openEmail(context);
  }
}

/// The support contacts under the error report: Telegram first, as the
/// filled button, and Gmail under it.
class ReportContacts extends StatelessWidget {
  const ReportContacts({
    super.key,
    required this.onTelegram,
    required this.onEmail,
  });

  final VoidCallback onTelegram;
  final VoidCallback onEmail;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    const shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.all(Radius.circular(12)),
    );
    const pad = EdgeInsets.symmetric(horizontal: 14, vertical: 12);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        FilledButton.icon(
          style: FilledButton.styleFrom(
            backgroundColor: NyxColors.telegram,
            foregroundColor: Colors.white,
            alignment: AlignmentDirectional.centerStart,
            padding: pad,
            shape: shape,
          ),
          onPressed: onTelegram,
          icon: const Icon(Icons.send_rounded, size: 18),
          label: Text(
            l.nyxReportTelegram('\u2066@${NyxSupport.telegram}\u2069'),
          ),
        ),
        const SizedBox(height: 8),
        OutlinedButton.icon(
          style: OutlinedButton.styleFrom(
            foregroundColor: NyxColors.text,
            side: BorderSide(color: NyxColors.gmail.withValues(alpha: 0.7)),
            alignment: AlignmentDirectional.centerStart,
            padding: pad,
            shape: shape,
          ),
          onPressed: onEmail,
          icon: const Icon(
            Icons.mail_rounded,
            size: 18,
            color: NyxColors.gmail,
          ),
          label: Text(l.nyxReportGmail('\u2066${NyxSupport.email}\u2069')),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------- trust page

/// Trust & privacy: what NyxonFX keeps, where traffic goes, how to check
/// the files, and how to report a vulnerability.
class TrustPage extends StatelessWidget {
  const TrustPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final accent = NyxScope.of(context).accent;
    Widget card(IconData icon, String title, String body, [Widget? extra]) =>
        Padding(
          padding: const EdgeInsets.only(bottom: 14),
          child: NyxGlass(
            skew: -0.03,
            tilt: false,
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(icon, color: accent),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        title,
                        style: const TextStyle(
                          color: NyxColors.text,
                          fontWeight: FontWeight.w700,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  body,
                  style: const TextStyle(color: NyxColors.muted, height: 1.5),
                ),
                ?extra,
              ],
            ),
          ),
        );
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
      children: [
        card(
          Icons.lock_outline_rounded,
          l.nyxTrustPrivacyTitle,
          l.nyxTrustPrivacy,
        ),
        card(Icons.route_rounded, l.nyxTrustPathTitle, l.nyxTrustPath),
        card(
          Icons.fingerprint_rounded,
          l.nyxTrustHashesTitle,
          l.nyxTrustHashes,
          Wrap(
            spacing: 8,
            children: [
              TextButton.icon(
                onPressed: () => openLink(context, '$nyxRepoUrl/releases'),
                icon: const Icon(Icons.new_releases_outlined, size: 18),
                label: Text(l.nyxTrustReleases),
              ),
              TextButton.icon(
                onPressed: () => openLink(context, nyxRepoUrl),
                icon: const Icon(Icons.code_rounded, size: 18),
                label: Text(l.nyxTrustSource),
              ),
            ],
          ),
        ),
        card(
          Icons.bug_report_outlined,
          l.nyxTrustVulnTitle,
          l.nyxTrustVuln,
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: TextButton.icon(
              onPressed: () => NyxSupport.openEmail(context),
              icon: const Icon(Icons.mail_outline_rounded, size: 18),
              label: Text(l.nyxReportEmail),
            ),
          ),
        ),
        card(
          Icons.privacy_tip_outlined,
          l.nyxAccountNotice,
          l.nyxAccountNoticeBody,
        ),
      ],
    );
  }
}
