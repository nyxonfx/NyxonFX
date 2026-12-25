import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import 'nyx_theme.dart';
import 'nyx_widgets.dart';

/// A settings section that opens and closes on tap: a glass card with an
/// icon badge, the title, how many rows it holds, and a turning chevron;
/// its rows slide open and fade in. Closed, the rows are not built.
class NyxAccordion extends StatefulWidget {
  const NyxAccordion({
    super.key,
    required this.icon,
    required this.title,
    required this.children,
    this.initiallyExpanded = false,
  });

  final IconData icon;
  final String title;
  final List<Widget> children;
  final bool initiallyExpanded;

  @override
  State<NyxAccordion> createState() => _NyxAccordionState();
}

class _NyxAccordionState extends State<NyxAccordion>
    with SingleTickerProviderStateMixin {
  late final AnimationController _open = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 340),
    reverseDuration: const Duration(milliseconds: 260),
    value: widget.initiallyExpanded ? 1 : 0,
  );
  late final Animation<double> _size = CurvedAnimation(
    parent: _open,
    curve: Curves.easeOutCubic,
    reverseCurve: Curves.easeInCubic,
  );
  late final Animation<double> _fade = CurvedAnimation(
    parent: _open,
    curve: const Interval(0.25, 1, curve: Curves.easeOut),
  );

  /// Less motion: no perspective, no slide.
  bool get _still => MediaQuery.maybeDisableAnimationsOf(context) ?? false;

  bool get _expanded =>
      _open.status == AnimationStatus.completed ||
      _open.status == AnimationStatus.forward;

  void _toggle() {
    setState(() {
      if (_still) {
        _open.value = _expanded ? 0 : 1;
      } else if (_expanded) {
        _open.reverse();
      } else {
        _open.forward();
      }
    });
  }

  @override
  void dispose() {
    _open.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final accent = NyxScope.of(context).accent;
    final open = _expanded;
    final header = Material(
      type: MaterialType.transparency,
      child: InkWell(
        onTap: _toggle,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(10, 10, 8, 10),
          child: Row(
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      accent.withValues(alpha: open ? 0.42 : 0.24),
                      accent.withValues(alpha: open ? 0.14 : 0.06),
                    ],
                  ),
                  border: Border.all(
                    color: accent.withValues(alpha: open ? 0.7 : 0.35),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: accent.withValues(alpha: open ? 0.35 : 0.12),
                      blurRadius: open ? 14 : 6,
                    ),
                  ],
                ),
                child: Icon(widget.icon, color: accent, size: 21),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.title,
                      style: const TextStyle(
                        fontSize: 16.5,
                        fontWeight: FontWeight.w700,
                        color: NyxColors.text,
                      ),
                    ),
                    Text(
                      l.nyxSecCount(widget.children.length),
                      style: const TextStyle(
                        fontSize: 12,
                        color: NyxColors.muted,
                      ),
                    ),
                  ],
                ),
              ),
              RotationTransition(
                turns: Tween<double>(begin: 0, end: 0.5).animate(_size),
                child: Icon(
                  Icons.expand_more_rounded,
                  color: open ? accent : NyxColors.muted,
                ),
              ),
            ],
          ),
        ),
      ),
    );
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: NyxGlass(
        skew: -0.03,
        tilt: open,
        glow: open ? 1 : 0.45,
        padding: const EdgeInsets.fromLTRB(4, 4, 4, 4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            header,
            AnimatedBuilder(
              animation: _open,
              builder: (context, _) => _open.isDismissed
                  ? const SizedBox(width: double.infinity)
                  : ClipRect(
                      child: Align(
                        alignment: AlignmentDirectional.topStart,
                        heightFactor: _size.value,
                        child: Opacity(
                          opacity: _fade.value,
                          // The rows unfold toward the viewer from the
                          // header's edge, in perspective.
                          child: Transform(
                            alignment: Alignment.topCenter,
                            transform: _still
                                ? Matrix4.identity()
                                : (Matrix4.identity()
                                    ..setEntry(3, 2, 0.0016)
                                    ..rotateX(-1.05 * (1 - _size.value))),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Divider(
                                  height: 1,
                                  indent: 12,
                                  endIndent: 12,
                                  color: accent.withValues(alpha: 0.18),
                                ),
                                const SizedBox(height: 4),
                                ...widget.children,
                                const SizedBox(height: 4),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
