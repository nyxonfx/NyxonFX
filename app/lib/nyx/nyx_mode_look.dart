import 'package:material_ui/material_ui.dart';

import '../ui/app.dart' show rebuildAll;
import '../ui/widgets.dart' show languageFont;
import 'nyx_layout.dart';
import 'nyx_look.dart';
import 'nyx_theme.dart';

/// The home's modes that wear a look of their own. Firefox 50 GB wears
/// Proton Secure Core, the app's main design, in the combination chosen for
/// it (Northern Green unless another was picked); Proton VPN keeps Dynamic
/// Aurora in Northern Green. Public Configs (mode 0) keeps the layout the
/// user chose, which is Proton Secure Core unless they picked another.
NyxLook? modeLook(NyxLook look, int mode) => switch (mode) {
  // Daylight (chosen, or the phone in light mode with Follow system) stays
  // on the Firefox home too.
  1 when look.layoutValue == NyxLayout.daylight => null,
  1 => _main(look),
  2 => _aurora(look, northernGreenPalette.id),
  _ => null,
};

NyxLook _main(NyxLook look) =>
    look.withLayout(NyxLayout.main).copyWith(dynamicColor: false);

NyxLook _aurora(NyxLook look, String paletteId) => look
    .withLayout(NyxLayout.dynamicAurora)
    .copyWith(
      layoutPalettes: {
        ...look.layoutPalettes,
        NyxLayout.dynamicAurora.name: paletteId,
      },
      dynamicColor: false,
      amoled: false,
    );

/// Puts [mode]'s look ([modeLook]) on everything below: the look itself
/// (NyxScope), the Material theme built from it, and the NX text colors
/// (NyxColors), which follow it while this part is on screen and go back
/// to the app's own when it is covered by a page or leaves. With mode 0
/// the app's look passes through unchanged; the tree below stays the same
/// either way, so switching modes keeps its state.
class NyxModeLook extends StatefulWidget {
  const NyxModeLook({super.key, required this.mode, required this.child});

  /// 0 Public Configs, 1 Firefox 50 GB, 2 Proton VPN.
  final int mode;
  final Widget child;

  @override
  State<NyxModeLook> createState() => _NyxModeLookState();
}

class _NyxModeLookState extends State<NyxModeLook> {
  /// Whether this scope set NyxColors' scoped spec.
  bool _owns = false;

  void _scope(NyxSpec? spec) {
    if (spec == null && !_owns) return;
    _owns = spec != null;
    if (NyxColors.scopeSpec(spec)) {
      WidgetsBinding.instance.addPostFrameCallback((_) => rebuildAll());
    }
  }

  @override
  void dispose() {
    _scope(null);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final outer = NyxScope.of(context);
    final look = modeLook(outer.look, widget.mode);
    // Covered by a pushed page (its ticker off), the page's own inks
    // come back; a dialog over it keeps this look.
    final onScreen = TickerMode.valuesOf(context).enabled;
    _scope(look != null && onScreen ? look.spec : null);
    if (look == null) {
      return NyxScope(
        look: outer.look,
        tint: outer.tint,
        child: Theme(data: Theme.of(context), child: widget.child),
      );
    }
    final spec = look.spec;
    final theme = nyxThemeData(
      spec.accent,
      font: languageFont(Localizations.localeOf(context).languageCode),
      spec: spec,
    );
    return NyxScope(
      look: look,
      child: Theme(data: theme, child: widget.child),
    );
  }
}
