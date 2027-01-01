import 'dart:ui' show ImageFilter;

import 'package:material_ui/material_ui.dart';

import 'nyx_layout.dart';
import 'nyx_layout_art.dart';
import 'nyx_look.dart';
import 'nyx_proton_core.dart';
import 'nyx_theme.dart';

/// The building blocks of the designed layouts (NyxSpec.layout): the card
/// surface every NyxGlass becomes, the buttons, the segmented tabs, the
/// bottom bar and a settings row's icon badge. Each follows its board:
/// Neon Glass's frosted violet glass, AMOLED Pulse's black panels with
/// violet hairlines and magenta brackets (with depth), Dynamic Aurora's
/// tonal Material You surfaces.

/// The ink on a filled ([NyxGlass.solid]) surface of [spec]'s layout in
/// [neon]: white on Neon Glass's gradient, a pale tint of the neon on
/// AMOLED Pulse's lit outline, deep violet on Aurora's light pill.
Color layoutSolidInk(NyxSpec spec, Color neon) => switch (spec.layout) {
  NyxLayout.classic => onAccent(neon),
  NyxLayout.neonGlass => Colors.white,
  NyxLayout.amoledPulse => Color.lerp(neon, Colors.white, 0.45)!,
  NyxLayout.dynamicAurora => const Color(0xFF1A1030),
  NyxLayout.earthOrbit => spec.text,
  NyxLayout.mintShield ||
  NyxLayout.protonCore ||
  NyxLayout.emberOrbit ||
  NyxLayout.daylight => const Color(0xFF07110E),
};

/// The fill of a filled surface: Neon Glass's accent-to-partner gradient,
/// AMOLED Pulse's faint lit black, Aurora's light tone of the neon.
Gradient layoutSolidFill(NyxSpec spec, Color neon) {
  switch (spec.layout) {
    case NyxLayout.neonGlass:
      return LinearGradient(
        colors: [
          Color.lerp(neon, Colors.black, 0.08)!,
          Color.lerp(
            neon == spec.accent ? spec.partner : neon,
            spec.partner,
            0.35,
          )!,
        ],
      );
    case NyxLayout.amoledPulse:
      return LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [neon.withValues(alpha: 0.13), neon.withValues(alpha: 0.03)],
      );
    case NyxLayout.dynamicAurora:
      return LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color.lerp(neon, Colors.white, 0.45)!,
          Color.lerp(neon, Colors.white, 0.25)!,
        ],
      );
    case NyxLayout.earthOrbit:
      // A raised slate pill, only touched by the color.
      return LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color.lerp(Color.lerp(spec.cardTop, Colors.white, 0.06)!, neon, 0.2)!,
          Color.lerp(spec.cardBottom, neon, 0.1)!,
        ],
      );
    case NyxLayout.mintShield ||
        NyxLayout.protonCore ||
        NyxLayout.emberOrbit ||
        NyxLayout.daylight:
      return LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color.lerp(neon, Colors.white, 0.08)!,
          Color.lerp(neon, const Color(0xFF2FD3E6), 0.3)!,
        ],
      );
    case NyxLayout.classic:
      return LinearGradient(colors: [neon, neon]);
  }
}

/// Earth Orbit's soft shadows: a dark drop to the lower right and a faint
/// light lift to the upper left (neumorphism on slate).
List<BoxShadow> orbitShadows({double k = 1}) => [
  BoxShadow(
    color: Colors.black.withValues(alpha: 0.42 * k),
    offset: Offset(6 * k, 8 * k),
    blurRadius: 18 * k,
    spreadRadius: -2,
  ),
  BoxShadow(
    color: Colors.white.withValues(alpha: 0.035 * k),
    offset: Offset(-4 * k, -4 * k),
    blurRadius: 12 * k,
    spreadRadius: -2,
  ),
];

/// A NyxGlass card in a designed layout.
Widget layoutGlass({
  required NyxLook look,
  required NyxSpec spec,
  required Color neon,
  required Widget child,
  required EdgeInsetsGeometry padding,
  required double radius,
  required bool selected,
  required bool solid,
  required bool tinted,
  required double glow,
  VoidCallback? onTap,
}) {
  final layout = spec.layout;
  final shape = BorderRadius.circular(radius);
  final o = look.glassOpacity;
  Widget body = Padding(padding: padding, child: child);
  if (onTap != null) {
    body = Material(
      type: MaterialType.transparency,
      child: InkWell(onTap: onTap, borderRadius: shape, child: body),
    );
  }
  final Gradient fill;
  final Color rim;
  double rimWidth = 1;
  final shadows = <BoxShadow>[];
  switch (layout) {
    case NyxLayout.neonGlass:
      // Glass 8 % to 2 % white over a faint violet body, a 9 % hairline.
      fill = solid || selected
          ? layoutSolidFill(spec, neon)
          : LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color.alphaBlend(
                  Colors.white.withValues(alpha: 0.02 + 0.09 * o),
                  spec.cardTop.withValues(alpha: 0.15 + 0.55 * o),
                ),
                Color.alphaBlend(
                  Colors.white.withValues(alpha: 0.005 + 0.022 * o),
                  spec.cardBottom.withValues(alpha: 0.12 + 0.5 * o),
                ),
              ],
            );
      rim = solid || selected
          ? Colors.white.withValues(alpha: 0.28)
          : tinted
          ? Color.lerp(spec.hairline, neon.withValues(alpha: 0.6), 0.5)!
          : spec.hairline;
      if (solid || selected) {
        // The board's accent shadow: 0 14 40 -14, 55 % violet.
        shadows.add(
          BoxShadow(
            color: neon.withValues(alpha: 0.55 * glow.clamp(0.4, 1.0)),
            offset: const Offset(0, 14),
            blurRadius: 40,
            spreadRadius: -14,
          ),
        );
      }
    // (No drop shadow under clear glass: it would show through it.)
    case NyxLayout.amoledPulse:
      fill = solid
          ? layoutSolidFill(spec, neon)
          : LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: selected
                  ? [
                      Color.alphaBlend(
                        neon.withValues(alpha: 0.16),
                        Colors.black,
                      ),
                      Color.alphaBlend(
                        neon.withValues(alpha: 0.05),
                        Colors.black,
                      ),
                    ]
                  : [
                      // Opaque, so the depth shadow under it stays hidden.
                      Color.alphaBlend(
                        spec.cardTop.withValues(alpha: 0.6 + 0.4 * o),
                        Colors.black,
                      ),
                      Color.alphaBlend(
                        spec.cardBottom.withValues(alpha: 0.6 + 0.4 * o),
                        Colors.black,
                      ),
                    ],
            );
      rim = solid
          ? neon
          : selected
          ? neon.withValues(alpha: 0.8)
          : tinted
          ? neon.withValues(alpha: 0.4)
          : spec.hairline;
      rimWidth = solid ? 1.5 : 1;
      // Depth: a layered drop under the panel and a faint lit halo.
      if (look.depth3d) {
        shadows.addAll([
          const BoxShadow(
            color: Color(0xCC000000),
            offset: Offset(0, 12),
            blurRadius: 18,
            spreadRadius: -6,
          ),
          BoxShadow(
            color: spec.accent.withValues(alpha: 0.07),
            offset: const Offset(0, 4),
            blurRadius: 16,
          ),
        ]);
      }
      if (solid || selected) {
        shadows.add(
          BoxShadow(
            color: neon.withValues(alpha: 0.35 * glow.clamp(0.4, 1.0)),
            blurRadius: 14,
            spreadRadius: -2,
          ),
        );
      }
    case NyxLayout.dynamicAurora:
      // Tonal: 8.5 % accent on black, 14 % when chosen; no outline.
      fill = solid
          ? layoutSolidFill(spec, neon)
          : LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: selected
                  ? [
                      Color.alphaBlend(
                        neon.withValues(alpha: 0.24),
                        spec.cardBottom,
                      ),
                      Color.alphaBlend(
                        neon.withValues(alpha: 0.14),
                        spec.cardBottom,
                      ),
                    ]
                  : [
                      spec.cardTop.withValues(alpha: 0.5 + 0.5 * o),
                      spec.cardBottom.withValues(alpha: 0.5 + 0.5 * o),
                    ],
            );
      rim = selected
          ? neon.withValues(alpha: 0.55)
          : tinted
          ? neon.withValues(alpha: 0.3)
          : spec.hairline;
      if (solid) {
        shadows.add(
          BoxShadow(
            color: neon.withValues(alpha: 0.35),
            offset: const Offset(0, 8),
            blurRadius: 22,
            spreadRadius: -8,
          ),
        );
      }
    case NyxLayout.earthOrbit:
      // Opaque slate, raised by soft shadows rather than outlined.
      fill = solid
          ? layoutSolidFill(spec, neon)
          : LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color.lerp(
                  spec.cardTop,
                  neon,
                  selected ? 0.1 : 0,
                )!.withValues(alpha: 0.75 + 0.25 * o),
                Color.lerp(
                  spec.cardBottom,
                  neon,
                  selected ? 0.05 : 0,
                )!.withValues(alpha: 0.75 + 0.25 * o),
              ],
            );
      rim = selected
          ? neon.withValues(alpha: 0.45)
          : tinted
          ? neon.withValues(alpha: 0.22)
          : Colors.white.withValues(alpha: 0.035);
      shadows.addAll(orbitShadows(k: 0.8));
    case NyxLayout.mintShield ||
        NyxLayout.protonCore ||
        NyxLayout.emberOrbit ||
        NyxLayout.daylight:
      // Flat dark grey with a hairline; a chosen card's rim glows mint.
      fill = solid
          ? layoutSolidFill(spec, neon)
          : LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color.alphaBlend(
                  neon.withValues(alpha: selected ? 0.08 : 0),
                  spec.cardTop,
                ).withValues(alpha: 0.7 + 0.3 * o),
                Color.alphaBlend(
                  neon.withValues(alpha: selected ? 0.04 : 0),
                  spec.cardBottom,
                ).withValues(alpha: 0.7 + 0.3 * o),
              ],
            );
      rim = solid
          ? Colors.transparent
          : selected
          ? neon.withValues(alpha: 0.6)
          : tinted
          ? neon.withValues(alpha: 0.3)
          : layout.isBracketed
          ? neon.withValues(alpha: 0.14)
          : spec.hairline;
      if (solid || selected) {
        shadows.add(
          BoxShadow(
            color: neon.withValues(alpha: 0.35 * glow.clamp(0.4, 1.0)),
            blurRadius: 22,
            spreadRadius: -6,
          ),
        );
      }
    case NyxLayout.classic:
      fill = LinearGradient(colors: [spec.cardTop, spec.cardBottom]);
      rim = spec.hairline;
  }
  Widget surface = DecoratedBox(
    decoration: BoxDecoration(
      borderRadius: shape,
      gradient: fill,
      border: Border.all(color: rim, width: rimWidth),
    ),
    child: layout == NyxLayout.neonGlass && !solid && !selected
        // Glass catches light along its top edge.
        ? DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: shape,
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: const Alignment(0, -0.2),
                colors: [
                  Colors.white.withValues(alpha: 0.06),
                  Colors.white.withValues(alpha: 0),
                ],
              ),
            ),
            child: body,
          )
        : body,
  );
  if (layout == NyxLayout.amoledPulse) {
    surface = CustomPaint(
      foregroundPainter: _PulseBevelPainter(
        shape: shape,
        neon: neon,
        brackets: selected || solid,
        bevel: look.depth3d,
      ),
      child: surface,
    );
  }
  if (layout.isBracketed) {
    // Proton Secure Core: glowing metallic brackets at the four corners,
    // full strength on a chosen or filled card.
    surface = NyxBracketFrame(
      color: bracketColor(layout, neon),
      radius: radius,
      strength: solid || selected ? 1 : (tinted ? 0.75 : 0.55),
      child: surface,
    );
  }
  final blur = look.liveBlur;
  final glass =
      blur > 0.5 &&
          layout != NyxLayout.amoledPulse &&
          layout != NyxLayout.earthOrbit &&
          !layout.isMint
      ? BackdropFilter(
          filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
          child: surface,
        )
      : surface;
  return DecoratedBox(
    decoration: BoxDecoration(borderRadius: shape, boxShadow: shadows),
    child: ClipRRect(borderRadius: shape, child: glass),
  );
}

/// AMOLED Pulse's panel edge: with depth a lit top bevel and a shadowed
/// bottom; a chosen or filled panel gets the magenta corner brackets.
class _PulseBevelPainter extends CustomPainter {
  const _PulseBevelPainter({
    required this.shape,
    required this.neon,
    required this.brackets,
    required this.bevel,
  });

  final BorderRadius shape;
  final Color neon;
  final bool brackets;
  final bool bevel;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    if (bevel) {
      canvas.drawRRect(
        shape.toRRect(rect.deflate(1.5)),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1
          ..shader = LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.white.withValues(alpha: 0.09),
              Colors.white.withValues(alpha: 0),
              neon.withValues(alpha: 0.10),
            ],
            stops: const [0, 0.45, 1],
          ).createShader(rect),
      );
    }
    if (brackets) {
      NyxCornerBracketsPainter(
        color: neon,
        length: 10,
        inset: 3,
        glow: true,
      ).paint(canvas, size);
    }
  }

  @override
  bool shouldRepaint(_PulseBevelPainter old) =>
      old.shape != shape ||
      old.neon != neon ||
      old.brackets != brackets ||
      old.bevel != bevel;
}

/// A layout's button: Neon Glass a gradient pill, AMOLED Pulse a lit
/// outline, Dynamic Aurora a light Material You pill; unfilled, a glass or
/// tonal one.
class LayoutButton extends StatelessWidget {
  const LayoutButton({
    super.key,
    required this.spec,
    required this.label,
    required this.onPressed,
    required this.filled,
    required this.neon,
    this.icon,
    this.compact = false,
  });

  final NyxSpec spec;
  final String label;
  final VoidCallback? onPressed;
  final bool filled;
  final Color neon;
  final IconData? icon;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final layout = spec.layout;
    final r = switch (layout) {
      NyxLayout.amoledPulse => 8.0,
      _ => 999.0,
    };
    final shape = BorderRadius.circular(r);
    final fg = filled ? layoutSolidInk(spec, neon) : NyxColors.text;
    final pulse = layout == NyxLayout.amoledPulse;
    final orbit = layout == NyxLayout.earthOrbit;
    final mint = layout.isMint;
    final decoration = BoxDecoration(
      borderRadius: shape,
      gradient: filled
          ? layoutSolidFill(spec, neon)
          : orbit || mint
          ? LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [spec.cardTop, spec.cardBottom],
            )
          : LinearGradient(
              colors: [
                Color.alphaBlend(
                  Colors.white.withValues(
                    alpha: layout == NyxLayout.neonGlass ? 0.07 : 0.0,
                  ),
                  Color.alphaBlend(
                    neon.withValues(
                      alpha: layout == NyxLayout.dynamicAurora ? 0.16 : 0.06,
                    ),
                    spec.cardBottom.withValues(alpha: 0.7),
                  ),
                ),
                Color.alphaBlend(
                  neon.withValues(
                    alpha: layout == NyxLayout.dynamicAurora ? 0.12 : 0.03,
                  ),
                  spec.cardBottom.withValues(alpha: 0.7),
                ),
              ],
            ),
      border: Border.all(
        color: orbit
            ? Colors.white.withValues(alpha: 0.04)
            : mint && filled
            ? Colors.transparent
            : filled
            ? (pulse ? neon : Colors.white.withValues(alpha: 0.2))
            : (pulse ? neon.withValues(alpha: 0.45) : spec.hairline),
        width: filled && pulse ? 1.5 : 1,
      ),
      boxShadow: [
        if (filled && layout == NyxLayout.neonGlass)
          BoxShadow(
            color: neon.withValues(alpha: 0.55),
            offset: const Offset(0, 14),
            blurRadius: 40,
            spreadRadius: -14,
          ),
        if (filled && pulse)
          BoxShadow(color: neon.withValues(alpha: 0.45), blurRadius: 12),
        if (filled && layout == NyxLayout.dynamicAurora)
          BoxShadow(
            color: neon.withValues(alpha: 0.3),
            offset: const Offset(0, 6),
            blurRadius: 18,
            spreadRadius: -6,
          ),
        if (orbit) ...orbitShadows(k: 0.7),
        if (filled && mint)
          BoxShadow(
            color: neon.withValues(alpha: 0.45),
            offset: const Offset(0, 6),
            blurRadius: 22,
            spreadRadius: -6,
          ),
      ],
    );
    final text = pulse ? label.toUpperCase() : label;
    final rtl = Directionality.of(context) == TextDirection.rtl;
    return Opacity(
      opacity: onPressed == null ? 0.5 : 1,
      child: DecoratedBox(
        decoration: decoration,
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            borderRadius: shape,
            onTap: onPressed,
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: compact ? 12 : 16,
                vertical: compact ? 9 : 14,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (icon != null) ...[
                    Icon(icon, size: compact ? 16 : 19, color: fg),
                    SizedBox(width: compact ? 6 : 8),
                  ],
                  Flexible(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        text,
                        maxLines: 1,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: fg,
                          fontWeight: pulse
                              ? FontWeight.w600
                              : orbit
                              ? FontWeight.w400
                              : FontWeight.w700,
                          fontSize: compact ? 13 : 15,
                          letterSpacing: (pulse || orbit) && !rtl ? 1.0 : 0,
                          fontFamily: rtl ? null : spec.layout.displayFont,
                          fontFamilyFallback: layoutFallback,
                        ),
                      ),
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

/// A layout's segmented tabs (the home's modes and the like): Neon Glass a
/// glass track with a gradient pill, AMOLED Pulse text tabs with a lit
/// underline, Dynamic Aurora Material You's segmented buttons with a check.
class LayoutSegmented extends StatelessWidget {
  const LayoutSegmented({
    super.key,
    required this.spec,
    required this.index,
    required this.items,
    required this.onChanged,
    this.icons = true,
  });

  final NyxSpec spec;
  final int index;
  final List<(IconData, String)> items;
  final ValueChanged<int> onChanged;
  final bool icons;

  @override
  Widget build(BuildContext context) {
    final a = spec.accent;
    Widget label(int i, Color color, {bool check = false}) => Row(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (check) ...[
          Icon(Icons.check_rounded, size: 15, color: color),
          const SizedBox(width: 4),
        ] else if (icons) ...[
          Icon(items[i].$1, size: 15, color: color),
          const SizedBox(width: 5),
        ],
        Flexible(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              items[i].$2,
              maxLines: 1,
              style: TextStyle(
                color: color,
                fontSize: 12.5,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ],
    );
    Widget tap(int i, Widget child) => Semantics(
      selected: i == index,
      button: true,
      child: InkWell(
        borderRadius: BorderRadius.circular(999),
        onTap: () => onChanged(i),
        child: child,
      ),
    );
    switch (spec.layout) {
      case NyxLayout.amoledPulse:
        return Container(
          decoration: BoxDecoration(
            border: Border(bottom: BorderSide(color: spec.hairline)),
          ),
          child: Row(
            children: [
              for (var i = 0; i < items.length; i++)
                Expanded(
                  child: tap(
                    i,
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          label(
                            i,
                            i == index ? NyxColors.text : NyxColors.muted,
                          ),
                          const SizedBox(height: 8),
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 220),
                            height: 2,
                            margin: const EdgeInsets.symmetric(horizontal: 18),
                            decoration: BoxDecoration(
                              color: i == index
                                  ? spec.partner
                                  : Colors.transparent,
                              boxShadow: [
                                if (i == index)
                                  BoxShadow(color: spec.partner, blurRadius: 8),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          ),
        );
      case NyxLayout.dynamicAurora:
        return Container(
          height: 40,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: a.withValues(alpha: 0.22)),
            color: spec.cardBottom.withValues(alpha: 0.5),
          ),
          clipBehavior: Clip.antiAlias,
          child: Row(
            children: [
              for (var i = 0; i < items.length; i++) ...[
                if (i > 0)
                  Container(width: 1, color: a.withValues(alpha: 0.22)),
                Expanded(
                  child: tap(
                    i,
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 220),
                      alignment: Alignment.center,
                      color: i == index
                          ? a.withValues(alpha: 0.26)
                          : Colors.transparent,
                      padding: const EdgeInsets.symmetric(horizontal: 6),
                      child: label(
                        i,
                        i == index ? NyxColors.text : NyxColors.muted,
                        check: i == index,
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
        );
      case NyxLayout.earthOrbit:
      case NyxLayout.mintShield ||
          NyxLayout.protonCore ||
          NyxLayout.emberOrbit ||
          NyxLayout.daylight:
        // Earth Orbit: a recessed slate track with the chosen tab raised.
        // Mint Shield: a dark pill track, the chosen tab a lighter pill.
        final orbit = spec.layout == NyxLayout.earthOrbit;
        final proton = spec.layout.isBracketed;
        final ember = spec.layout == NyxLayout.emberOrbit;
        return Container(
          height: 44,
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(999),
            color: orbit
                ? Colors.black.withValues(alpha: 0.22)
                : spec.light
                ? const Color(0xFFEEF1F6)
                : const Color(0xFF131516),
            border: Border.all(
              color: orbit
                  ? Colors.white.withValues(alpha: 0.03)
                  : spec.hairline,
            ),
          ),
          child: Row(
            children: [
              for (var i = 0; i < items.length; i++)
                Expanded(
                  child: tap(
                    i,
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 220),
                      alignment: Alignment.center,
                      padding: const EdgeInsets.symmetric(horizontal: 6),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(999),
                        gradient: i != index
                            ? null
                            : LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: orbit
                                    ? [spec.cardTop, spec.cardBottom]
                                    : ember
                                    ? [
                                        Color.lerp(a, Colors.black, 0.1)!,
                                        Color.lerp(a, spec.partner, 0.5)!,
                                      ]
                                    : [
                                        spec.light
                                            ? Colors.white
                                            : const Color(0xFF2A2D30),
                                        spec.light
                                            ? const Color(0xFFF7F9FB)
                                            : const Color(0xFF222527),
                                      ],
                              ),
                        border: i == index
                            ? Border.all(
                                color: orbit
                                    ? Colors.white.withValues(alpha: 0.05)
                                    : proton
                                    ? a.withValues(alpha: 0.55)
                                    : spec.light
                                    ? spec.hairline
                                    : Colors.white.withValues(alpha: 0.1),
                              )
                            : null,
                        boxShadow: [
                          if (i == index && orbit) ...orbitShadows(k: 0.45),
                          // Proton Secure Core: the chosen segment glows.
                          if (i == index && proton)
                            BoxShadow(
                              color: a.withValues(alpha: 0.35),
                              blurRadius: 14,
                              spreadRadius: -4,
                            ),
                        ],
                      ),
                      child: label(
                        i,
                        i == index
                            ? (orbit
                                  ? a
                                  : ember
                                  ? const Color(0xFF1A0E05)
                                  : NyxColors.text)
                            : NyxColors.muted,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        );
      case NyxLayout.neonGlass:
      case NyxLayout.classic:
        return Container(
          height: 42,
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(999),
            color: Colors.white.withValues(alpha: 0.05),
            border: Border.all(color: spec.hairline),
          ),
          child: Row(
            children: [
              for (var i = 0; i < items.length; i++)
                Expanded(
                  child: tap(
                    i,
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 220),
                      alignment: Alignment.center,
                      padding: const EdgeInsets.symmetric(horizontal: 6),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(999),
                        gradient: i == index ? layoutSolidFill(spec, a) : null,
                        boxShadow: [
                          if (i == index)
                            BoxShadow(
                              color: a.withValues(alpha: 0.5),
                              offset: const Offset(0, 6),
                              blurRadius: 16,
                              spreadRadius: -6,
                            ),
                        ],
                      ),
                      child: label(
                        i,
                        i == index ? Colors.white : NyxColors.muted,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        );
    }
  }
}

/// A layout's bottom bar. Neon Glass: a floating glass pill whose chosen
/// tab opens into a gradient pill with its name. AMOLED Pulse: a black
/// panel, mono captions, a lit bar over the chosen tab. Dynamic Aurora:
/// Material You's bar, the chosen icon in a tonal pill.
class LayoutNavBar extends StatelessWidget {
  const LayoutNavBar({
    super.key,
    required this.spec,
    required this.look,
    required this.index,
    required this.items,
    required this.onTap,
  });

  final NyxSpec spec;
  final NyxLook look;
  final int index;
  final List<(IconData, String)> items;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    final a = spec.accent;
    final rtl = Directionality.of(context) == TextDirection.rtl;
    Widget item(int i, Widget child) => Semantics(
      selected: i == index,
      button: true,
      label: items[i].$2,
      excludeSemantics: true,
      child: InkWell(
        borderRadius: BorderRadius.circular(999),
        onTap: () => onTap(i),
        child: child,
      ),
    );
    final Widget bar;
    switch (spec.layout) {
      case NyxLayout.amoledPulse:
        bar = Row(
          children: [
            for (var i = 0; i < items.length; i++)
              Expanded(
                child: item(
                  i,
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 220),
                        height: 2,
                        width: i == index ? 22 : 0,
                        decoration: BoxDecoration(
                          color: spec.partner,
                          boxShadow: [
                            BoxShadow(color: spec.partner, blurRadius: 8),
                          ],
                        ),
                      ),
                      const SizedBox(height: 8),
                      Icon(
                        items[i].$1,
                        size: 21,
                        color: i == index ? spec.partner : NyxColors.muted,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        rtl ? items[i].$2 : items[i].$2.toUpperCase(),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontFamily: rtl ? null : 'JetBrainsMono',
                          fontFamilyFallback: layoutFallback,
                          fontSize: rtl ? 11 : 9.5,
                          letterSpacing: rtl ? 0 : 0.8,
                          color: i == index ? NyxColors.text : NyxColors.muted,
                        ),
                      ),
                      const SizedBox(height: 8),
                    ],
                  ),
                ),
              ),
          ],
        );
      case NyxLayout.dynamicAurora:
        bar = Row(
          children: [
            for (var i = 0; i < items.length; i++)
              Expanded(
                child: item(
                  i,
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 220),
                          width: 54,
                          height: 30,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(999),
                            color: i == index
                                ? a.withValues(alpha: 0.28)
                                : Colors.transparent,
                          ),
                          child: Icon(
                            items[i].$1,
                            size: 21,
                            color: i == index
                                ? NyxColors.text
                                : NyxColors.muted,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          items[i].$2,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: i == index
                                ? FontWeight.w700
                                : FontWeight.w500,
                            color: i == index
                                ? NyxColors.text
                                : NyxColors.muted,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        );
      case NyxLayout.earthOrbit:
        // Thin and quiet: the chosen tab a raised slate tile in the accent.
        bar = Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
          child: Row(
            children: [
              for (var i = 0; i < items.length; i++)
                Expanded(
                  child: item(
                    i,
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 220),
                          width: 46,
                          height: 34,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(14),
                            gradient: i == index
                                ? LinearGradient(
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                    colors: [
                                      Color.lerp(
                                        spec.cardTop,
                                        Colors.white,
                                        0.04,
                                      )!,
                                      spec.cardBottom,
                                    ],
                                  )
                                : null,
                            boxShadow: i == index
                                ? orbitShadows(k: 0.5)
                                : const [],
                          ),
                          child: Icon(
                            items[i].$1,
                            size: 20,
                            color: i == index ? a : NyxColors.muted,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          items[i].$2,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 10.5,
                            letterSpacing: rtl ? 0 : 0.4,
                            fontWeight: FontWeight.w400,
                            color: i == index
                                ? NyxColors.text
                                : NyxColors.muted,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        );
      case NyxLayout.mintShield ||
          NyxLayout.protonCore ||
          NyxLayout.emberOrbit ||
          NyxLayout.daylight:
        // The chosen tab a glowing mint disc in a dark ring (the board's
        // centre Connect), the others grey icons with their names.
        bar = Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 7),
          child: Row(
            children: [
              for (var i = 0; i < items.length; i++)
                Expanded(
                  child: item(
                    i,
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 220),
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: i == index
                                ? (spec.light
                                      ? Color.lerp(a, Colors.white, 0.88)
                                      : const Color(0xFF0B0D0E))
                                : Colors.transparent,
                            border: i == index
                                ? Border.all(
                                    color: a.withValues(alpha: 0.55),
                                    width: 1.4,
                                  )
                                : null,
                            boxShadow: [
                              if (i == index)
                                BoxShadow(
                                  color: a.withValues(alpha: 0.45),
                                  blurRadius: 18,
                                  spreadRadius: -2,
                                ),
                            ],
                          ),
                          child: Icon(
                            items[i].$1,
                            size: 21,
                            color: i == index ? a : NyxColors.muted,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          items[i].$2,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: i == index
                                ? FontWeight.w600
                                : FontWeight.w400,
                            color: i == index
                                ? NyxColors.text
                                : NyxColors.muted,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        );
      case NyxLayout.neonGlass:
      case NyxLayout.classic:
        bar = Padding(
          padding: const EdgeInsets.all(6),
          child: Row(
            children: [
              for (var i = 0; i < items.length; i++)
                Expanded(
                  flex: i == index ? 2 : 1,
                  child: item(
                    i,
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 260),
                      curve: Curves.easeOutCubic,
                      height: 46,
                      margin: const EdgeInsets.symmetric(horizontal: 2),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(999),
                        gradient: i == index ? layoutSolidFill(spec, a) : null,
                        boxShadow: [
                          if (i == index)
                            BoxShadow(
                              color: a.withValues(alpha: 0.5),
                              offset: const Offset(0, 8),
                              blurRadius: 20,
                              spreadRadius: -8,
                            ),
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            items[i].$1,
                            size: 21,
                            color: i == index ? Colors.white : NyxColors.muted,
                          ),
                          if (i == index) ...[
                            const SizedBox(width: 6),
                            Flexible(
                              child: Text(
                                items[i].$2,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          ),
        );
    }
    final r = BorderRadius.circular(spec.layout.navRadius);
    final o = look.glassOpacity;
    final pulse = spec.layout == NyxLayout.amoledPulse;
    final flat = spec.layout == NyxLayout.earthOrbit || spec.layout.isMint;
    Widget surface = DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: r,
        color: pulse
            ? Colors.black.withValues(alpha: 0.85 + 0.15 * o)
            : spec.layout.isMint
            ? (spec.light ? Colors.white : const Color(0xFF111314)).withValues(
                alpha: 0.9 + 0.1 * o,
              )
            : spec.layout == NyxLayout.earthOrbit
            ? spec.cardBottom.withValues(alpha: 0.9 + 0.1 * o)
            : Color.alphaBlend(
                Colors.white.withValues(
                  alpha: spec.layout == NyxLayout.neonGlass ? 0.06 : 0.0,
                ),
                spec.cardBottom.withValues(alpha: 0.55 + 0.4 * o),
              ),
        border: Border.all(
          color: spec.layout.isBracketed
              ? spec.accent.withValues(alpha: 0.22)
              : spec.hairline,
        ),
      ),
      child: Material(type: MaterialType.transparency, child: bar),
    );
    final blur = look.liveBlur;
    if (blur > 0.5 && !pulse && !flat) {
      surface = BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
        child: surface,
      );
    }
    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          pulse ? 8 : 14,
          0,
          pulse ? 8 : 14,
          pulse ? 6 : 10,
        ),
        child: DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: r,
            boxShadow: const [
              BoxShadow(
                color: Color(0x99000000),
                offset: Offset(0, 12),
                blurRadius: 28,
                spreadRadius: -8,
              ),
            ],
          ),
          child: ClipRRect(borderRadius: r, child: surface),
        ),
      ),
    );
  }
}

/// A settings row's icon in a layout: a glass tile (Neon Glass), a thin
/// outlined square (AMOLED Pulse) or a tonal circle (Dynamic Aurora).
Widget layoutRowIcon(NyxSpec spec, IconData icon, Color accent) {
  final (BoxShape shape, BorderRadius? r) = switch (spec.layout) {
    NyxLayout.dynamicAurora => (BoxShape.circle, null),
    NyxLayout.earthOrbit => (BoxShape.rectangle, BorderRadius.circular(12)),
    NyxLayout.mintShield ||
    NyxLayout.protonCore ||
    NyxLayout.emberOrbit ||
    NyxLayout.daylight => (BoxShape.rectangle, BorderRadius.circular(12)),
    NyxLayout.amoledPulse => (BoxShape.rectangle, BorderRadius.circular(4)),
    _ => (BoxShape.rectangle, BorderRadius.circular(11)),
  };
  return Container(
    width: 34,
    height: 34,
    decoration: BoxDecoration(
      shape: shape,
      borderRadius: r,
      color: switch (spec.layout) {
        NyxLayout.dynamicAurora => accent.withValues(alpha: 0.18),
        NyxLayout.amoledPulse => Colors.black,
        NyxLayout.earthOrbit => Color.lerp(spec.cardTop, Colors.white, 0.04),
        NyxLayout.mintShield ||
        NyxLayout.protonCore ||
        NyxLayout.emberOrbit => const Color(0xFF232628),
        NyxLayout.daylight => accent.withValues(alpha: 0.12),
        _ => accent.withValues(alpha: 0.14),
      },
      boxShadow: spec.layout == NyxLayout.earthOrbit
          ? orbitShadows(k: 0.35)
          : null,
      border: spec.layout == NyxLayout.amoledPulse
          ? Border.all(color: accent.withValues(alpha: 0.45))
          : spec.layout == NyxLayout.neonGlass
          ? Border.all(color: Colors.white.withValues(alpha: 0.08))
          : null,
    ),
    child: Icon(icon, size: 18, color: accent),
  );
}
