import 'package:material_ui/material_ui.dart';

import '../app_settings.dart';
import '../l10n/app_localizations.dart';
import 'nyx_platform.dart';
import 'nyx_theme.dart';
import 'nyx_widgets.dart';

/// The Samsung Edge panel step. Samsung offers no way for an app to add
/// itself to the Edge panel, so this guides the user: the steps, a picture,
/// a button that opens Samsung's Edge panel settings (or the display
/// settings, or Settings), and the user's own "I've added it".
class EdgePanelCard extends StatelessWidget {
  const EdgePanelCard({
    super.key,
    required this.confirmed,
    required this.onConfirmed,
    this.required = false,
  });

  final bool confirmed;
  final ValueChanged<bool> onConfirmed;

  /// Shown as required (the first-run screen).
  final bool required;

  Future<void> _open(BuildContext context) async {
    final l = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final opened = await NyxPlatform.openEdgePanelSettings();
    final hint = switch (opened) {
      'edge' => null,
      'display' => l.nyxEdgeOpenedDisplay,
      'settings' => l.nyxEdgeOpenedSettings,
      _ => l.nyxEdgeNotOpened,
    };
    if (hint != null) {
      messenger.showSnackBar(SnackBar(content: Text(hint)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    const magenta = Color(0xFFE040FB);
    return NyxGlass(
      skew: -0.06,
      color: magenta,
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const Icon(Icons.lock_rounded, color: magenta),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  l.nyxEdgeTitle,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 16.5,
                    color: NyxColors.text,
                  ),
                ),
              ),
            ],
          ),
          if (required)
            Padding(
              padding: const EdgeInsetsDirectional.only(start: 32),
              child: Text(
                l.nyxRequired,
                style: const TextStyle(color: magenta, fontSize: 13),
              ),
            ),
          const SizedBox(height: 10),
          const SizedBox(height: 130, child: _EdgeIllustration()),
          const SizedBox(height: 10),
          for (final (i, step) in [
            l.nyxEdgeStep1,
            l.nyxEdgeStep2,
            l.nyxEdgeStep3,
          ].indexed)
            Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${i + 1}.',
                    style: const TextStyle(
                      color: magenta,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      step,
                      style: const TextStyle(color: NyxColors.muted),
                    ),
                  ),
                ],
              ),
            ),
          const SizedBox(height: 8),
          NyxButton(
            color: magenta,
            icon: Icons.open_in_new_rounded,
            label: l.nyxEdgeOpen,
            onPressed: () => _open(context),
          ),
          const SizedBox(height: 4),
          CheckboxListTile(
            value: confirmed,
            onChanged: (v) => onConfirmed(v ?? false),
            contentPadding: EdgeInsets.zero,
            controlAffinity: ListTileControlAffinity.leading,
            activeColor: magenta,
            title: Text(
              l.nyxEdgeConfirm,
              style: const TextStyle(color: NyxColors.text),
            ),
          ),
        ],
      ),
    );
  }
}

/// A phone lying down, and one standing with its Edge panel open and the
/// NyxonFX icon in it.
class _EdgeIllustration extends StatelessWidget {
  const _EdgeIllustration();

  @override
  Widget build(BuildContext context) {
    final accent = NyxScope.of(context).accent;
    final l = AppLocalizations.of(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Transform(
          alignment: Alignment.center,
          transform: Matrix4.identity()
            ..setEntry(3, 2, 0.002)
            ..rotateX(0.9)
            ..rotateZ(-0.35),
          child: _phone(accent, 60, 110, panel: false),
        ),
        const SizedBox(width: 18),
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              l.nyxEdgePanel,
              style: const TextStyle(color: NyxColors.muted, fontSize: 12),
            ),
            const Icon(Icons.arrow_forward_rounded, color: NyxColors.muted),
          ],
        ),
        const SizedBox(width: 10),
        _phone(accent, 64, 124, panel: true),
      ],
    );
  }

  Widget _phone(Color accent, double w, double h, {required bool panel}) =>
      Container(
        width: w,
        height: h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.6),
            width: 2,
          ),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.white.withValues(alpha: 0.12),
              Colors.white.withValues(alpha: 0.02),
            ],
          ),
          boxShadow: [
            BoxShadow(color: accent.withValues(alpha: 0.3), blurRadius: 14),
          ],
        ),
        child: panel
            ? Align(
                alignment: Alignment.centerRight,
                child: Container(
                  margin: const EdgeInsets.only(right: 4),
                  width: 24,
                  height: h * 0.62,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: Colors.white.withValues(alpha: 0.12),
                    border: Border.all(color: accent.withValues(alpha: 0.6)),
                  ),
                  child: const Center(child: NyxLogo(size: 18)),
                ),
              )
            : null,
      );
}

/// The Edge panel guide as a page of its own (Settings).
class EdgePanelGuide extends StatelessWidget {
  const EdgePanelGuide({super.key, required this.settings});

  final AppSettings settings;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: settings,
    builder: (context, _) => ListView(
      padding: const EdgeInsets.all(16),
      children: [
        EdgePanelCard(
          confirmed: settings.edgePanelConfirmed,
          onConfirmed: (v) => settings.update(edgePanelConfirmed: v),
        ),
      ],
    ),
  );
}
