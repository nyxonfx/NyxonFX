import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:qr/qr.dart';

import '../l10n/app_localizations.dart';
import '../ui/format.dart';
import 'nyx_platform.dart';
import 'nyx_theme.dart';

/// The QR code of [data] as rows of dark (true) and light modules; null
/// when it is too long for a QR code.
List<List<bool>>? qrModules(String data) {
  try {
    final image = QrImage(
      QrCode(
        payload: QrPayload.fromString(data),
        errorCorrectLevel: QrErrorCorrectLevel.low,
      ),
    );
    final n = image.moduleCount;
    return [
      for (var r = 0; r < n; r++)
        [for (var c = 0; c < n; c++) image.isDark(r, c)],
    ];
  } on Object {
    return null;
  }
}

class _QrPainter extends CustomPainter {
  _QrPainter(this.modules);

  final List<List<bool>> modules;

  @override
  void paint(Canvas canvas, Size size) {
    final n = modules.length;
    final cell = size.width / n;
    final paint = Paint()..color = const Color(0xFF0B1014);
    for (var r = 0; r < n; r++) {
      for (var c = 0; c < n; c++) {
        if (modules[r][c]) {
          canvas.drawRect(
            Rect.fromLTWH(c * cell, r * cell, cell + 0.3, cell + 0.3),
            paint,
          );
        }
      }
    }
  }

  @override
  bool shouldRepaint(_QrPainter old) => old.modules != modules;
}

/// A public config's link as a QR code, with the share sheet and copy.
/// Only for public config links (vless://, vmess://, ss://, …): never a
/// Firefox account or its tokens.
Future<void> showConfigShareSheet(
  BuildContext context, {
  required String uri,
  required String name,
}) {
  final modules = qrModules(uri);
  return showModalBottomSheet<void>(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (context) {
      final l = AppLocalizations.of(context);
      final accent = NyxScope.of(context).accent;
      final messenger = ScaffoldMessenger.of(context);
      return SafeArea(
        child: Container(
          margin: const EdgeInsets.fromLTRB(12, 0, 12, 12),
          padding: const EdgeInsets.fromLTRB(18, 16, 18, 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: accent.withValues(alpha: 0.45)),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xF21A2228), Color(0xF20D1216)],
            ),
            boxShadow: const [
              BoxShadow(
                color: Colors.black54,
                offset: Offset(0, 10),
                blurRadius: 24,
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                l.nyxShareQr,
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
              const SizedBox(height: 12),
              if (modules != null)
                Container(
                  width: 236,
                  height: 236,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: CustomPaint(
                    key: const ValueKey('config-qr'),
                    painter: _QrPainter(modules),
                  ),
                )
              else
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    l.nyxShareQrTooLong,
                    style: const TextStyle(color: NyxColors.muted),
                  ),
                ),
              const SizedBox(height: 10),
              Text(
                l.nyxShareQrNote,
                textAlign: TextAlign.center,
                style: const TextStyle(color: NyxColors.muted, fontSize: 12),
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton.icon(
                    onPressed: () async {
                      await Clipboard.setData(ClipboardData(text: uri));
                      messenger.showSnackBar(
                        SnackBar(content: Text(l.nyxLinkCopied)),
                      );
                    },
                    icon: const Icon(Icons.copy_rounded),
                    label: Text(l.nyxCopyLink),
                  ),
                  const SizedBox(width: 4),
                  FilledButton.icon(
                    onPressed: () async {
                      if (!await NyxPlatform.shareText(uri)) {
                        await Clipboard.setData(ClipboardData(text: uri));
                        messenger.showSnackBar(
                          SnackBar(content: Text(l.nyxLinkCopied)),
                        );
                      }
                    },
                    icon: const Icon(Icons.share_rounded),
                    label: Text(l.nyxShareLink),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    },
  );
}

/// A config's menu (⋮): share as QR, and delete where the list allows it.
class ConfigMenu extends StatelessWidget {
  const ConfigMenu({
    super.key,
    required this.uri,
    required this.name,
    this.onDelete,
  });

  final String uri;
  final String name;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return PopupMenuButton<String>(
      tooltip: l.nyxConfigMenu,
      icon: const Icon(Icons.more_vert_rounded, color: NyxColors.muted),
      padding: EdgeInsets.zero,
      onSelected: (v) => switch (v) {
        'qr' => showConfigShareSheet(context, uri: uri, name: name),
        'delete' => onDelete?.call(),
        _ => null,
      },
      itemBuilder: (context) => [
        PopupMenuItem(
          value: 'qr',
          child: ListTile(
            dense: true,
            leading: const Icon(Icons.qr_code_2_rounded),
            title: Text(l.nyxShareQr),
          ),
        ),
        if (onDelete != null)
          PopupMenuItem(
            value: 'delete',
            child: ListTile(
              dense: true,
              leading: const Icon(Icons.delete_outline_rounded),
              title: Text(l.nyxDelete),
            ),
          ),
      ],
    );
  }
}
