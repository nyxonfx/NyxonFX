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
    this.color,
  });

  /// The section's own color: its rim, icon badge and rows' icons. Null
  /// follows the theme's accent.
  final Color? color;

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
    final scope = NyxScope.of(context);
    final accent = widget.color ?? scope.accent;
    final open = _expanded;
    final rows = widget.children.where((w) => w is! NyxSubHeader).length;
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
                  // A raised badge: lit at the top-left, in the
                  // section's color.
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    // On a light theme, a pale tint of the color.
                    colors: NyxColors.light
                        ? [
                            accent.withValues(alpha: open ? 0.2 : 0.12),
                            accent.withValues(alpha: open ? 0.1 : 0.06),
                            Colors.white,
                          ]
                        : [
                            Color.lerp(
                              accent,
                              Colors.white,
                              0.25,
                            )!.withValues(alpha: open ? 0.5 : 0.3),
                            accent.withValues(alpha: open ? 0.2 : 0.1),
                            Colors.black.withValues(alpha: 0.35),
                          ],
                  ),
                  border: Border.all(
                    color: accent.withValues(alpha: open ? 0.7 : 0.35),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: accent.withValues(alpha: open ? 0.45 : 0.22),
                      blurRadius: open ? 16 : 9,
                    ),
                    BoxShadow(
                      color: Color(NyxColors.light ? 0x14000000 : 0x66000000),
                      offset: Offset(0, 3),
                      blurRadius: 4,
                    ),
                  ],
                ),
                child: Icon(
                  widget.icon,
                  color: NyxColors.light
                      ? accent
                      : Color.lerp(accent, Colors.white, 0.12),
                  size: 21,
                  shadows: [
                    Shadow(
                      color: accent.withValues(alpha: 0.8),
                      blurRadius: 10,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.title,
                      style: TextStyle(
                        fontSize: 16.5,
                        fontWeight: FontWeight.w700,
                        color: NyxColors.text,
                      ),
                    ),
                    Text(
                      l.nyxSecCount(rows),
                      style: TextStyle(fontSize: 12, color: NyxColors.muted),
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
    final section = Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: NyxGlass(
        skew: -0.03,
        tilt: open,
        // The section's color stays subtle: a quiet rim closed, a fuller
        // one open.
        glow: open ? 0.85 : 0.4,
        color: accent,
        bevel: open ? 0.8 : 0.45,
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
    // Below the section its color stands in for the accent, so the rows'
    // icons and values match the rim.
    return widget.color == null
        ? section
        : NyxScope(look: scope.look, tint: accent, child: section);
  }
}

/// A small heading that groups related rows inside a [NyxAccordion], in
/// the section's color.
class NyxSubHeader extends StatelessWidget {
  const NyxSubHeader(this.title, {super.key});

  final String title;

  @override
  Widget build(BuildContext context) {
    final accent = NyxScope.of(context).accent;
    return Semantics(
      header: true,
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(16, 12, 16, 2),
        child: Row(
          children: [
            Container(
              width: 3,
              height: 12,
              decoration: BoxDecoration(
                color: accent,
                borderRadius: BorderRadius.circular(2),
                boxShadow: [
                  BoxShadow(
                    color: accent.withValues(alpha: 0.7),
                    blurRadius: 6,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Text(
              title,
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w700,
                color: Color.lerp(accent, NyxColors.text, 0.35),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Container(
                height: 1,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      accent.withValues(alpha: 0.35),
                      accent.withValues(alpha: 0),
                    ],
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
