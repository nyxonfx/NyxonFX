import 'package:material_ui/material_ui.dart';

import 'nyx_theme.dart';
import 'nyx_widgets.dart';

/// One mode on the hub: its icon, name and own color.
class NyxHubMode {
  const NyxHubMode(this.icon, this.label, this.color, {this.art});

  final IconData icon;
  final String label;
  final Color color;

  /// The mode's own logo, drawn in place of [icon] at the given size.
  final Widget Function(double size, bool selected)? art;
}

/// The mode hub on the home: one beveled 3D card holding every mode
/// (Public configs, Firefox 50GB, WireGuard / Proton) side by side as
/// tiles; the card tilts on press and a tap opens that mode's own home.
class NyxModeHub extends StatelessWidget {
  const NyxModeHub({
    super.key,
    required this.index,
    required this.modes,
    required this.onChanged,
  });

  final int index;
  final List<NyxHubMode> modes;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final scope = NyxScope.of(context);
    final tall = scope.look.is3d;
    return NyxPressDepth(
      child: NyxGlass(
        skew: tall ? -0.06 : 0,
        bevel: tall ? 1 : 0.4,
        glow: 0.7,
        padding: const EdgeInsets.all(8),
        child: Row(
          children: [
            for (var i = 0; i < modes.length; i++) ...[
              if (i > 0) const SizedBox(width: 8),
              Expanded(
                child: _Tile(
                  mode: modes[i],
                  selected: i == index,
                  tall: tall,
                  onTap: () => onChanged(i),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _Tile extends StatelessWidget {
  const _Tile({
    required this.mode,
    required this.selected,
    required this.tall,
    required this.onTap,
  });

  final NyxHubMode mode;
  final bool selected;
  final bool tall;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = mode.color;
    final still = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    return Semantics(
      button: true,
      selected: selected,
      label: mode.label,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Transform(
          alignment: Alignment.center,
          // The tiles lean like the 3D design's parallelograms.
          transform: Matrix4.skewX(tall ? -0.12 : 0),
          child: AnimatedContainer(
            duration: still ? Duration.zero : const Duration(milliseconds: 260),
            curve: Curves.easeOutCubic,
            padding: EdgeInsets.symmetric(
              vertical: tall ? 16 : 11,
              horizontal: 6,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: selected
                    ? [
                        Color.lerp(
                          c,
                          Colors.white,
                          0.18,
                        )!.withValues(alpha: 0.9),
                        c.withValues(alpha: 0.55),
                        Color.lerp(
                          c,
                          Colors.black,
                          0.55,
                        )!.withValues(alpha: 0.8),
                      ]
                    : [
                        Colors.white.withValues(alpha: 0.08),
                        Colors.white.withValues(alpha: 0.02),
                        Colors.black.withValues(alpha: 0.3),
                      ],
              ),
              border: Border.all(
                color: c.withValues(alpha: selected ? 0.95 : 0.35),
                width: selected ? 1.5 : 1,
              ),
              boxShadow: [
                if (selected)
                  BoxShadow(color: c.withValues(alpha: 0.55), blurRadius: 18),
                const BoxShadow(
                  color: Color(0x88000000),
                  offset: Offset(0, 6),
                  blurRadius: 10,
                ),
              ],
            ),
            child: Transform(
              alignment: Alignment.center,
              transform: Matrix4.skewX(tall ? 0.12 : 0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (mode.art != null)
                    mode.art!(tall ? 40 : 30, selected)
                  else
                    Icon(
                      mode.icon,
                      size: tall ? 30 : 24,
                      color: selected ? Colors.white : c,
                      shadows: [
                        Shadow(color: c.withValues(alpha: 0.8), blurRadius: 12),
                      ],
                    ),
                  const SizedBox(height: 6),
                  Text(
                    mode.label,
                    maxLines: 2,
                    textAlign: TextAlign.center,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 13,
                      height: 1.15,
                      color: selected ? Colors.white : NyxColors.text,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
