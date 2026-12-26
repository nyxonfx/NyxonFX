import 'package:material_ui/material_ui.dart';

import 'nyx_theme.dart';
import 'nyx_widgets.dart';

/// A shortcut on a settings rail.
class NyxRailItem {
  const NyxRailItem(this.icon, this.label, this.onTap, {this.value});

  final IconData icon;
  final String label;
  final VoidCallback? onTap;

  /// A short value under the label (Auto, Dark).
  final String? value;
}

/// A narrow glass rail of shortcuts beside the settings cards.
class NyxRail extends StatelessWidget {
  const NyxRail({super.key, required this.items});

  final List<NyxRailItem> items;

  @override
  Widget build(BuildContext context) {
    final accent = NyxScope.of(context).accent;
    return SizedBox(
      width: 62,
      child: NyxGlass(
        skew: 0,
        tilt: false,
        glow: 0.5,
        bevel: 0.4,
        radius: 18,
        padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 2),
        child: Column(
          children: [
            for (var i = 0; i < items.length; i++) ...[
              if (i > 0)
                Divider(
                  height: 6,
                  indent: 10,
                  endIndent: 10,
                  color: accent.withValues(alpha: 0.18),
                ),
              InkWell(
                borderRadius: BorderRadius.circular(12),
                onTap: items[i].onTap,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Column(
                    children: [
                      Icon(
                        items[i].icon,
                        color: items[i].onTap == null
                            ? NyxColors.muted
                            : accent,
                        size: 24,
                        shadows: [
                          Shadow(
                            color: accent.withValues(alpha: 0.5),
                            blurRadius: 10,
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        items[i].label,
                        maxLines: 2,
                        textAlign: TextAlign.center,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 10.5,
                          height: 1.15,
                          color: NyxColors.text,
                        ),
                      ),
                      if (items[i].value != null)
                        Text(
                          items[i].value!,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(fontSize: 10, color: accent),
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// A grouped settings card: a title and compact rows.
class NyxGroupCard extends StatelessWidget {
  const NyxGroupCard({super.key, required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: NyxGlass(
      skew: 0,
      tilt: false,
      bevel: 0.7,
      glow: 0.7,
      radius: 20,
      padding: const EdgeInsets.fromLTRB(12, 10, 8, 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: NyxColors.text,
            ),
          ),
          const SizedBox(height: 4),
          ...children,
        ],
      ),
    ),
  );
}

/// A compact row in a [NyxGroupCard]: icon, title, a value, and a switch
/// or a chevron.
class NyxCardRow extends StatelessWidget {
  const NyxCardRow({
    super.key,
    required this.icon,
    required this.title,
    this.value,
    this.onTap,
    this.toggle,
    this.onToggle,
  });

  final IconData icon;
  final String title;
  final String? value;
  final VoidCallback? onTap;
  final bool? toggle;
  final ValueChanged<bool>? onToggle;

  @override
  Widget build(BuildContext context) {
    final accent = NyxScope.of(context).accent;
    return InkWell(
      borderRadius: BorderRadius.circular(10),
      onTap: onTap ?? (onToggle == null ? null : () => onToggle!(!toggle!)),
      child: SizedBox(
        height: 38,
        child: Row(
          children: [
            Icon(icon, size: 19, color: NyxColors.text.withValues(alpha: 0.85)),
            const SizedBox(width: 8),
            Expanded(
              child: Text.rich(
                TextSpan(
                  text: title,
                  children: [
                    if (value != null)
                      TextSpan(
                        text: ': $value',
                        style: TextStyle(color: accent),
                      ),
                  ],
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 14, color: NyxColors.text),
              ),
            ),
            if (toggle != null)
              Transform.scale(
                scale: 0.8,
                child: Switch(value: toggle!, onChanged: onToggle),
              )
            else if (onTap != null)
              const Icon(
                Icons.chevron_right_rounded,
                size: 20,
                color: NyxColors.muted,
              ),
          ],
        ),
      ),
    );
  }
}
