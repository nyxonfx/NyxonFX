import 'dart:async';
import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import '../ui/format.dart';
import '../ui/widgets.dart' show CountryFlag;
import 'nyx_layout.dart';
import 'nyx_layout_art.dart';
import 'nyx_proton_core.dart';
import 'nyx_layout_widgets.dart';
import 'nyx_look.dart';
import 'nyx_theme.dart';
import 'nyx_tools.dart';
import 'nyx_widgets.dart';

part 'nyx_layout_home_orbit_mint.dart';
part 'nyx_layout_home_ember.dart';

/// What the home's shell hands each mode's hero in a designed layout:
/// Smart Activate (shown under the power button while not connected) and
/// the way to the Configs tab (the hero's grid button).
class NyxHomeSlot extends InheritedWidget {
  const NyxHomeSlot({
    super.key,
    this.smart,
    this.onOpenConfigs,
    required super.child,
  });

  final Widget? smart;
  final VoidCallback? onOpenConfigs;

  static NyxHomeSlot? of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<NyxHomeSlot>();

  @override
  bool updateShouldNotify(NyxHomeSlot old) =>
      old.smart != smart || old.onOpenConfigs != onOpenConfigs;
}

/// One card of the hero's location row: a flag (or an icon), the place's
/// name and a detail, and whether it is the connected or chosen one.
class NyxLocationCardData {
  const NyxLocationCardData({
    required this.title,
    required this.subtitle,
    this.country,
    this.icon,
    this.active = false,
    this.onTap,
    this.pingMs,
  });

  final String title;
  final String subtitle;
  final String? country;
  final IconData? icon;
  final bool active;
  final VoidCallback? onTap;

  /// The place's last measured delay, when there is one (Mint Shield's
  /// server cards show it large).
  final int? pingMs;
}

/// The home of a designed layout, as on its board: the speed stats with
/// their sparklines, the connected time, the status and exit address, the
/// layout's power button (Neon Glass's ring on the dotted globe, AMOLED
/// Pulse's tick-mark HUD, Dynamic Aurora's cookie-9), the quick toggles,
/// Smart Activate while off, and the row of locations.
class NyxLayoutHero extends StatelessWidget {
  const NyxLayoutHero({
    super.key,
    required this.on,
    required this.busy,
    required this.onTap,
    required this.status,
    this.semanticLabel,
    this.since,
    this.ip,
    this.place,
    this.downRate,
    this.upRate,
    this.pingMs,
    this.locations = const [],
    this.footer,
    this.onLocations,
  });

  final bool on;
  final bool busy;
  final VoidCallback? onTap;
  final String status;
  final String? semanticLabel;

  /// When the tunnel came up (the timer); null shows 00:00:00.
  final DateTime? since;

  /// The exit address, shown beside the status while connected.
  final String? ip;

  /// A short place tag for the HUD (a country code).
  final String? place;

  /// Bytes a second down and up; null when this engine does not say.
  final int? downRate;
  final int? upRate;
  final int? pingMs;
  final List<NyxLocationCardData> locations;

  /// Under the power button (an error, a hint).
  final Widget? footer;

  /// The location row's "all" tile.
  final VoidCallback? onLocations;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final scope = NyxScope.of(context);
    final spec = scope.look.spec;
    final layout = spec.layout;
    final slot = NyxHomeSlot.of(context);
    final width = MediaQuery.sizeOf(context).width;
    final captionText = on
        ? l.nyxHeroProtected
        : (busy ? l.nyxConnecting : l.nyxHeroTapToConnect);
    final power = NyxLayoutPower(
      label: layout == NyxLayout.emberOrbit ? captionText : null,
      on: on,
      busy: busy,
      onTap: onTap,
      semanticLabel: semanticLabel,
      size: switch (layout) {
        NyxLayout.neonGlass => math.min(width - 40, 340.0),
        NyxLayout.amoledPulse => math.min(width - 90, 272.0),
        NyxLayout.earthOrbit => math.min(width - 96, 290.0),
        NyxLayout.mintShield => math.min(width - 160, 216.0),
        NyxLayout.protonCore => math.min(width - 110, 256.0),
        NyxLayout.emberOrbit => math.min(width * 0.58, 232.0),
        NyxLayout.daylight => math.min(width - 130, 236.0),
        _ => math.min(width - 150, 214.0),
      },
      load: _load,
      hudLeft: (
        l.nyxStatPing.toUpperCase(),
        pingMs == null || pingMs! <= 0 ? '—' : '$pingMs ms',
      ),
      hudRight: (l.nyxHeroExit.toUpperCase(), place?.toUpperCase() ?? '—'),
    );
    final stats = _LayoutStats(
      spec: spec,
      down: on ? downRate : null,
      up: on ? upRate : null,
      ping: on ? pingMs : null,
    );
    final clock = _LayoutClock(spec: spec, since: on ? since : null);
    final line = _StatusLine(
      spec: spec,
      on: on,
      text: status,
      ip: on ? ip : null,
      place: place,
    );
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final caption = Text(
      layout == NyxLayout.dynamicAurora || layout.isMint || rtl
          ? captionText
          : captionText.toUpperCase(),
      textAlign: TextAlign.center,
      style: _caption(context, spec, on),
    );
    final chips = _QuickChips(spec: spec, onGrid: slot?.onOpenConfigs);
    if (layout == NyxLayout.earthOrbit || layout.isMint) {
      final parts = _HeroParts(
        power: power,
        clock: clock,
        chips: chips,
        caption: caption,
        smart: !on && !busy ? slot?.smart : null,
      );
      return layout == NyxLayout.earthOrbit
          ? _orbitHero(context, l, spec, parts)
          : layout == NyxLayout.emberOrbit
          ? _emberHero(context, l, spec, parts)
          : _mintHero(context, l, spec, parts);
    }
    final children = <Widget>[
      switch (layout) {
        NyxLayout.amoledPulse => Column(
          children: [
            const SizedBox(height: 10),
            clock,
            const SizedBox(height: 4),
            line,
            const SizedBox(height: 6),
            Center(child: power),
            caption,
            const SizedBox(height: 14),
            stats,
          ],
        ),
        NyxLayout.dynamicAurora => Column(
          children: [
            const SizedBox(height: 14),
            clock,
            const SizedBox(height: 8),
            line,
            const SizedBox(height: 14),
            Center(child: power),
            const SizedBox(height: 6),
            caption,
            const SizedBox(height: 14),
            stats,
          ],
        ),
        _ => Column(
          children: [
            const SizedBox(height: 12),
            stats,
            const SizedBox(height: 16),
            clock,
            const SizedBox(height: 4),
            line,
            // "PROTECTED" sits on the globe, under the ring.
            Stack(
              alignment: Alignment.center,
              children: [
                Center(child: power),
                Positioned(bottom: power.size * 0.13, child: caption),
              ],
            ),
          ],
        ),
      },
      ?footer,
      const SizedBox(height: 12),
      chips,
      if (!on && !busy && slot?.smart != null) ...[
        const SizedBox(height: 14),
        slot!.smart!,
      ],
      if (locations.isNotEmpty) ...[
        const SizedBox(height: 16),
        _LocationRow(spec: spec, cards: locations, onAll: onLocations),
      ],
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: children,
    );
  }

  /// How lit the HUD is: the download speed on a log scale (1 KB/s to
  /// 10 MB/s), or a steady 60 % when the engine gives no speed.
  double get _load {
    final d = downRate;
    if (!on) return 0;
    if (d == null || d <= 0) return 0.6;
    final v = math.log(d / 1000 + 1) / math.log(10000);
    return v.clamp(0.08, 1.0);
  }

  TextStyle _caption(BuildContext context, NyxSpec spec, bool on) {
    final rtl = Directionality.of(context) == TextDirection.rtl;
    return switch (spec.layout) {
      NyxLayout.amoledPulse => TextStyle(
        fontFamily: rtl ? null : 'JetBrainsMono',
        fontFamilyFallback: layoutFallback,
        fontSize: 10.5,
        letterSpacing: rtl ? 0 : 2.2,
        color: on ? spec.partner : NyxColors.muted,
      ),
      NyxLayout.dynamicAurora => TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: on ? NyxColors.text : NyxColors.muted,
      ),
      NyxLayout.earthOrbit => TextStyle(
        fontSize: 10.5,
        letterSpacing: rtl ? 0 : 3,
        fontWeight: FontWeight.w400,
        color: on ? spec.accent : NyxColors.muted,
      ),
      NyxLayout.mintShield ||
      NyxLayout.protonCore ||
      NyxLayout.emberOrbit ||
      NyxLayout.daylight => TextStyle(
        fontSize: 12.5,
        fontWeight: FontWeight.w500,
        color: on ? spec.accent : NyxColors.muted,
      ),
      _ => TextStyle(
        fontSize: 10,
        letterSpacing: rtl ? 0 : 2.4,
        fontWeight: FontWeight.w600,
        color: on ? spec.accent : NyxColors.muted,
      ),
    };
  }
}

/// The connected time, h:mm:ss in the layout's numerals; AMOLED Pulse
/// lights the seconds in magenta. Ticks once a second only while there
/// is a time to count.
class _LayoutClock extends StatefulWidget {
  const _LayoutClock({required this.spec, required this.since});

  final NyxSpec spec;
  final DateTime? since;

  @override
  State<_LayoutClock> createState() => _LayoutClockState();
}

class _LayoutClockState extends State<_LayoutClock> {
  Timer? _tick;

  @override
  void initState() {
    super.initState();
    _sync();
  }

  @override
  void didUpdateWidget(_LayoutClock old) {
    super.didUpdateWidget(old);
    _sync();
  }

  void _sync() {
    if (widget.since != null) {
      _tick ??= Timer.periodic(
        const Duration(seconds: 1),
        (_) => mounted ? setState(() {}) : null,
      );
    } else {
      _tick?.cancel();
      _tick = null;
    }
  }

  @override
  void dispose() {
    _tick?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final spec = widget.spec;
    final layout = spec.layout;
    final since = widget.since;
    var d = since == null ? Duration.zero : DateTime.now().difference(since);
    if (d.isNegative) d = Duration.zero;
    String two(int n) => n.toString().padLeft(2, '0');
    final hm = '${two(d.inHours)}:${two(d.inMinutes % 60)}:';
    final sec = two(d.inSeconds % 60);
    final live = since != null;
    final style = TextStyle(
      fontFamily: layout.numberFont,
      fontFamilyFallback: layoutFallback,
      fontWeight: layout.numberWeight,
      fontSize: switch (layout) {
        NyxLayout.amoledPulse => 48,
        NyxLayout.dynamicAurora => 52,
        NyxLayout.earthOrbit => 40,
        NyxLayout.mintShield ||
        NyxLayout.protonCore ||
        NyxLayout.emberOrbit ||
        NyxLayout.daylight => 58,
        _ => 50,
      },
      height: 1.05,
      letterSpacing: switch (layout) {
        NyxLayout.amoledPulse => 0,
        NyxLayout.earthOrbit => 0.5,
        _ => -1.2,
      },
      fontFeatures: const [FontFeature.tabularFigures()],
      color: layout == NyxLayout.earthOrbit
          // The board's warm, pale numerals.
          ? const Color(0xFFE2D8C4).withValues(alpha: live ? 1 : 0.5)
          : live
          ? NyxColors.text
          : NyxColors.text.withValues(alpha: 0.42),
      shadows: [
        if (live &&
            layout != NyxLayout.dynamicAurora &&
            layout != NyxLayout.earthOrbit &&
            !layout.isMint)
          Shadow(color: spec.accent.withValues(alpha: 0.55), blurRadius: 22),
      ],
    );
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Text.rich(
        TextSpan(
          children: [
            TextSpan(text: hm),
            TextSpan(
              text: sec,
              style: layout == NyxLayout.amoledPulse && live
                  ? TextStyle(
                      color: spec.partner,
                      shadows: [Shadow(color: spec.partner, blurRadius: 14)],
                    )
                  // Mint Shield greys the seconds.
                  : layout.isMint
                  ? TextStyle(color: NyxColors.muted)
                  : null,
            ),
          ],
        ),
        textAlign: TextAlign.center,
        style: style,
      ),
    );
  }
}

/// "● Connected · IP 1.2.3.4" (Neon Glass), in mono capitals (AMOLED
/// Pulse) or in a tonal pill (Dynamic Aurora).
class _StatusLine extends StatelessWidget {
  const _StatusLine({
    required this.spec,
    required this.on,
    required this.text,
    this.ip,
    this.place,
  });

  final NyxSpec spec;
  final bool on;
  final String text;
  final String? ip;
  final String? place;

  @override
  Widget build(BuildContext context) {
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final pulse = spec.layout == NyxLayout.amoledPulse;
    final parts = [
      pulse && !rtl ? text.toUpperCase() : text,
      if (ip != null && ip!.isNotEmpty) ltr(ip!),
      if (pulse && on && place != null && place!.isNotEmpty)
        place!.toUpperCase(),
    ];
    final content = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 7,
          height: 7,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: on ? _good(spec) : NyxColors.muted,
            boxShadow: [if (on) BoxShadow(color: _good(spec), blurRadius: 8)],
          ),
        ),
        const SizedBox(width: 8),
        Flexible(
          child: Text(
            parts.join(pulse ? '  /  ' : '  ·  '),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontFamily: pulse && !rtl ? 'JetBrainsMono' : null,
              fontFamilyFallback: layoutFallback,
              fontSize: pulse ? 11 : 12.5,
              letterSpacing: pulse && !rtl ? 0.8 : 0,
              color: on
                  ? NyxColors.text.withValues(alpha: 0.85)
                  : NyxColors.muted,
            ),
          ),
        ),
      ],
    );
    if (spec.layout == NyxLayout.dynamicAurora) {
      return Center(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(999),
            color: spec.accent.withValues(alpha: on ? 0.2 : 0.1),
          ),
          child: content,
        ),
      );
    }
    return Center(child: content);
  }
}

/// The green of "connected" in a layout: the HUD's mint, the boards' teal.
Color _good(NyxSpec spec) => switch (spec.layout) {
  NyxLayout.amoledPulse => const Color(0xFF33FFB4),
  NyxLayout.earthOrbit ||
  NyxLayout.mintShield ||
  NyxLayout.protonCore ||
  NyxLayout.emberOrbit ||
  NyxLayout.daylight => spec.accent,
  _ => const Color(0xFF3DF5A0),
};

/// The power button of a designed layout. Animations run only while
/// connecting (the ring's 1.2 s sweep) and, with full effects, the globe's
/// 40 s drift; reduced motion stills both.
class NyxLayoutPower extends StatefulWidget {
  const NyxLayoutPower({
    super.key,
    required this.on,
    required this.busy,
    required this.onTap,
    required this.size,
    this.semanticLabel,
    this.load = 0.6,
    this.hudLeft,
    this.hudRight,
    this.label,
  });

  /// A line inside the button under its icon (Ember Orbit's orb).
  final String? label;

  final bool on;
  final bool busy;
  final VoidCallback? onTap;
  final double size;
  final String? semanticLabel;
  final double load;
  final (String, String)? hudLeft;
  final (String, String)? hudRight;

  @override
  State<NyxLayoutPower> createState() => _NyxLayoutPowerState();
}

class _NyxLayoutPowerState extends State<NyxLayoutPower>
    with TickerProviderStateMixin {
  late final AnimationController _sweep = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1200),
  );
  late final AnimationController _drift = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 40),
  );
  bool _down = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _sync();
  }

  @override
  void didUpdateWidget(NyxLayoutPower old) {
    super.didUpdateWidget(old);
    _sync();
  }

  void _sync() {
    final still = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    final look = NyxScope.of(context).look;
    final busy = !still && widget.busy;
    if (busy && !_sweep.isAnimating) {
      _sweep.repeat();
    } else if (!busy && _sweep.isAnimating) {
      _sweep.stop();
    }
    final drift =
        !still && look.fullEffects && look.spec.layout == NyxLayout.neonGlass;
    if (drift && !_drift.isAnimating) {
      _drift.repeat();
    } else if (!drift && _drift.isAnimating) {
      _drift.stop();
    }
  }

  @override
  void dispose() {
    _sweep.dispose();
    _drift.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final look = NyxScope.of(context).look;
    final spec = look.spec;
    final s = widget.size;
    final Widget art = switch (spec.layout) {
      NyxLayout.amoledPulse => _pulse(spec, look.depth3d),
      NyxLayout.dynamicAurora => _aurora(spec),
      NyxLayout.earthOrbit => _orbit(spec),
      NyxLayout.daylight => _daylight(spec),
      NyxLayout.protonCore || NyxLayout.emberOrbit => NyxAtomOrb(
        size: s,
        accent: spec.accent,
        partner: spec.partner,
        on: widget.on,
        busy: widget.busy,
        orbits: spec.layout == NyxLayout.emberOrbit ? 3 : 2,
        label: widget.label,
      ),
      NyxLayout.mintShield => _mint(spec),
      _ => _neon(spec),
    };
    return Semantics(
      button: true,
      toggled: widget.on,
      label: widget.semanticLabel,
      child: GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTapDown: (_) => setState(() => _down = true),
        onTapCancel: () => setState(() => _down = false),
        onTapUp: (_) => setState(() => _down = false),
        onTap: widget.onTap,
        child: AnimatedScale(
          scale: _down ? 0.96 : 1,
          duration: const Duration(milliseconds: 120),
          child: SizedBox(
            width: spec.layout == NyxLayout.amoledPulse ? s + 70 : s,
            height: s,
            child: art,
          ),
        ),
      ),
    );
  }

  /// Neon Glass: the dotted globe, the glowing ring and the glass disc.
  Widget _neon(NyxSpec spec) {
    final s = widget.size;
    final lit = widget.on || widget.busy;
    final ring = s * 0.56;
    return Stack(
      alignment: Alignment.center,
      children: [
        Positioned.fill(
          child: RepaintBoundary(
            child: CustomPaint(
              painter: NyxGlobePainter(
                color: spec.accent,
                glow: spec.accent,
                spin: _drift,
                lit: lit,
              ),
            ),
          ),
        ),
        // The ring's halo.
        Container(
          width: ring * 1.25,
          height: ring * 1.25,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(
              colors: [
                spec.accent.withValues(alpha: lit ? 0.38 : 0.16),
                spec.accent.withValues(alpha: 0),
              ],
            ),
          ),
        ),
        SizedBox.square(
          dimension: ring,
          child: RepaintBoundary(
            child: CustomPaint(
              painter: NyxGlowRingPainter(
                accent: spec.accent,
                partner: spec.partner,
                on: widget.on,
                busy: widget.busy,
                sweep: _sweep,
              ),
            ),
          ),
        ),
        Container(
          width: ring * 0.6,
          height: ring * 0.6,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(
              center: const Alignment(-0.3, -0.4),
              colors: [
                Color.lerp(spec.cardTop, spec.accent, lit ? 0.35 : 0.15)!,
                Color.lerp(spec.baseBottom, spec.accent, 0.08)!,
              ],
            ),
            border: Border.all(color: Colors.white.withValues(alpha: 0.14)),
            boxShadow: [
              BoxShadow(
                color: spec.accent.withValues(alpha: lit ? 0.6 : 0.25),
                blurRadius: 26,
              ),
            ],
          ),
          child: Icon(
            Icons.power_settings_new_rounded,
            size: ring * 0.24,
            color: lit ? Colors.white : spec.text.withValues(alpha: 0.8),
            shadows: [if (lit) Shadow(color: spec.partner, blurRadius: 14)],
          ),
        ),
      ],
    );
  }

  /// AMOLED Pulse: the tick-mark HUD, tilted back in perspective with a
  /// faint lower copy for its thickness when depth is on, framed by the
  /// magenta corner brackets, the bolt button raised in the middle.
  Widget _pulse(NyxSpec spec, bool depth) {
    final s = widget.size;
    final lit = widget.on || widget.busy;
    final rtl = Directionality.of(context) == TextDirection.rtl;
    Widget hud({bool shadow = false}) => RepaintBoundary(
      child: CustomPaint(
        size: Size.square(s),
        painter: NyxPulseHudPainter(
          accent: spec.accent,
          partner: spec.partner,
          load: widget.load,
          on: widget.on,
          busy: widget.busy,
          sweep: _sweep,
          shadow: shadow,
        ),
      ),
    );
    Widget tilted(Widget child, {double dy = 0}) => depth
        ? Transform(
            alignment: Alignment.center,
            transform: Matrix4.identity()
              ..setEntry(3, 2, 0.0016)
              ..translateByDouble(0, dy, 0, 1)
              ..rotateX(0.42),
            child: child,
          )
        : child;
    Widget side((String, String)? v, bool start) {
      if (v == null) return const SizedBox.shrink();
      return Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: start
            ? CrossAxisAlignment.start
            : CrossAxisAlignment.end,
        children: [
          Text(
            v.$1,
            style: TextStyle(
              fontFamily: rtl ? null : 'JetBrainsMono',
              fontFamilyFallback: layoutFallback,
              fontSize: 9,
              letterSpacing: rtl ? 0 : 1,
              color: NyxColors.muted,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            v.$2,
            textDirection: TextDirection.ltr,
            style: TextStyle(
              fontFamily: 'JetBrainsMono',
              fontFamilyFallback: layoutFallback,
              fontSize: 11,
              color: const Color(0xFF33FFB4).withValues(alpha: lit ? 1 : 0.5),
            ),
          ),
        ],
      );
    }

    final core = s * 0.4;
    return Stack(
      alignment: Alignment.center,
      children: [
        // A soft floor glow under the disc.
        Positioned(
          bottom: s * 0.04,
          child: Container(
            width: s * 0.8,
            height: s * 0.16,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.all(
                Radius.elliptical(s * 0.4, s * 0.08),
              ),
              gradient: RadialGradient(
                colors: [
                  spec.partner.withValues(alpha: lit ? 0.22 : 0.08),
                  spec.partner.withValues(alpha: 0),
                ],
              ),
            ),
          ),
        ),
        if (depth) ...[
          tilted(hud(shadow: true), dy: 9),
          tilted(hud(shadow: true), dy: 5),
        ],
        tilted(hud()),
        Positioned.fill(
          child: IgnorePointer(
            child: CustomPaint(
              painter: NyxCornerBracketsPainter(
                color: spec.partner.withValues(alpha: 0.85),
                length: 16,
                inset: 2,
              ),
            ),
          ),
        ),
        PositionedDirectional(
          start: 0,
          top: s * 0.44,
          child: side(widget.hudLeft, true),
        ),
        PositionedDirectional(
          end: 0,
          top: s * 0.44,
          child: side(widget.hudRight, false),
        ),
        // The raised bolt button: a bevelled black disc in a lit ring.
        Container(
          width: core,
          height: core,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(
              center: const Alignment(-0.25, -0.45),
              radius: 1.0,
              colors: [
                Color.lerp(Colors.black, spec.accent, depth ? 0.22 : 0.1)!,
                Colors.black,
              ],
            ),
            border: Border.all(
              color: lit ? spec.partner : spec.accent.withValues(alpha: 0.5),
              width: 1.6,
            ),
            boxShadow: [
              BoxShadow(
                color: (lit ? spec.partner : spec.accent).withValues(
                  alpha: lit ? 0.55 : 0.2,
                ),
                blurRadius: lit ? 24 : 12,
              ),
              if (depth)
                const BoxShadow(
                  color: Color(0xE6000000),
                  offset: Offset(0, 10),
                  blurRadius: 14,
                ),
            ],
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              if (depth)
                // The bevel: a lit upper rim.
                Positioned.fill(
                  child: Padding(
                    padding: const EdgeInsets.all(3),
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.white.withValues(alpha: 0.12),
                            Colors.white.withValues(alpha: 0),
                          ],
                          stops: const [0, 0.5],
                        ),
                      ),
                    ),
                  ),
                ),
              Icon(
                Icons.bolt_rounded,
                size: core * 0.46,
                color: lit
                    ? Color.lerp(spec.partner, Colors.white, 0.25)
                    : spec.accent,
                shadows: [
                  Shadow(
                    color: lit ? spec.partner : spec.accent,
                    blurRadius: lit ? 16 : 8,
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// Earth Orbit: the dark planet with its rim of light. The hero writes
  /// the place, the timer and the address on it.
  Widget _orbit(NyxSpec spec) => RepaintBoundary(
    child: CustomPaint(
      painter: NyxPlanetPainter(
        accent: spec.accent,
        lit: widget.on || widget.busy,
      ),
    ),
  );

  /// Mint Shield: a mint disc in a dark ring, in a soft halo of dots;
  /// dimmed while off.
  Widget _mint(NyxSpec spec) {
    final s = widget.size;
    final lit = widget.on || widget.busy;
    final a = spec.accent;
    final disc = s * 0.52;
    return Stack(
      alignment: Alignment.center,
      children: [
        Container(
          width: s,
          height: s,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(
              colors: [
                a.withValues(alpha: lit ? 0.2 : 0.08),
                a.withValues(alpha: lit ? 0.08 : 0.03),
                a.withValues(alpha: 0),
              ],
              stops: const [0.4, 0.7, 1],
            ),
          ),
        ),
        Positioned.fill(
          child: CustomPaint(
            painter: NyxDotHaloPainter(color: lit ? a : spec.muted),
          ),
        ),
        // The dark ring.
        Container(
          width: s * 0.7,
          height: s * 0.7,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: const Color(0xFF0C0E0F),
            border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
            boxShadow: const [
              BoxShadow(color: Color(0xCC000000), blurRadius: 24),
            ],
          ),
        ),
        Container(
          width: disc,
          height: disc,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: lit
                  ? [
                      Color.lerp(a, Colors.white, 0.1)!,
                      Color.lerp(a, const Color(0xFF2FD3E6), 0.35)!,
                    ]
                  : [
                      Color.lerp(a, const Color(0xFF2A2D30), 0.62)!,
                      Color.lerp(a, const Color(0xFF1E2123), 0.72)!,
                    ],
            ),
            border: Border.all(
              color: Colors.black.withValues(alpha: 0.5),
              width: 3,
            ),
            boxShadow: [
              BoxShadow(
                color: a.withValues(alpha: lit ? 0.55 : 0.15),
                blurRadius: lit ? 34 : 14,
              ),
            ],
          ),
          child: Icon(
            Icons.power_settings_new_rounded,
            size: disc * 0.42,
            color: lit
                ? const Color(0xFF0B3A30)
                : Color.lerp(a, Colors.white, 0.3),
          ),
        ),
      ],
    );
  }

  /// Daylight: a big teal disc with a white power icon in a soft halo,
  /// under a thin teal arc, over a faint dotted world; paler while off.
  Widget _daylight(NyxSpec spec) {
    final s = widget.size;
    final lit = widget.on || widget.busy;
    final a = spec.accent;
    final disc = s * 0.56;
    return Stack(
      alignment: Alignment.center,
      children: [
        Positioned.fill(
          child: CustomPaint(
            painter: NyxDottedMapPainter(
              color: const Color(0xFF8A93A6),
              step: 6,
            ),
          ),
        ),
        Container(
          width: s * 0.86,
          height: s * 0.86,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(
              colors: [
                a.withValues(alpha: lit ? 0.28 : 0.14),
                a.withValues(alpha: lit ? 0.10 : 0.05),
                a.withValues(alpha: 0),
              ],
              stops: const [0.45, 0.75, 1],
            ),
          ),
        ),
        Positioned(
          top: 0,
          child: SizedBox(
            width: s * 0.78,
            height: s * 0.2,
            child: CustomPaint(
              painter: _ThinArcPainter(color: a, lit: lit),
            ),
          ),
        ),
        Container(
          width: disc,
          height: disc,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: lit
                  ? [spec.partner, a]
                  : [
                      Color.lerp(spec.partner, Colors.white, 0.35)!,
                      Color.lerp(a, Colors.white, 0.3)!,
                    ],
            ),
            border: Border.all(color: Colors.white, width: 4),
            boxShadow: [
              BoxShadow(
                color: a.withValues(alpha: lit ? 0.45 : 0.25),
                blurRadius: lit ? 30 : 18,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Icon(
            Icons.power_settings_new_rounded,
            size: disc * 0.42,
            color: Colors.white,
          ),
        ),
      ],
    );
  }

  /// Dynamic Aurora: the cookie-9 in the wavy ring.
  Widget _aurora(NyxSpec spec) {
    final s = widget.size;
    final lit = widget.on || widget.busy;
    return Stack(
      alignment: Alignment.center,
      children: [
        Positioned.fill(
          child: RepaintBoundary(
            child: CustomPaint(
              painter: NyxCookiePainter(
                accent: spec.accent,
                partner: spec.partner,
                tertiary: spec.third,
                on: widget.on,
                busy: widget.busy,
                phase: _sweep,
              ),
            ),
          ),
        ),
        Icon(
          Icons.power_settings_new_rounded,
          size: s * 0.2,
          color: lit ? const Color(0xFF2A1048) : spec.text,
        ),
      ],
    );
  }
}

/// The three stats: download, upload, ping. Neon Glass: a glass tile each
/// with a sparkline; AMOLED Pulse: mono figures over bar meters; Dynamic
/// Aurora: one tonal pill. A sparkline keeps the last 24 readings.
class _LayoutStats extends StatelessWidget {
  const _LayoutStats({
    required this.spec,
    required this.down,
    required this.up,
    required this.ping,
  });

  final NyxSpec spec;
  final int? down;
  final int? up;
  final int? ping;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    String rate(int? v) => v == null || v < 0 ? '—' : formatRate(v);
    final items = [
      (Icons.south_rounded, l.nyxStatDown, rate(down), down?.toDouble()),
      (Icons.north_rounded, l.nyxStatUp, rate(up), up?.toDouble()),
      (
        Icons.timeline_rounded,
        l.nyxStatPing,
        ping == null || ping! <= 0 ? '—' : l.nyxMs(ping!),
        ping == null || ping! <= 0 ? null : ping!.toDouble(),
      ),
    ];
    if (spec.layout == NyxLayout.dynamicAurora) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(999),
          color: spec.accent.withValues(alpha: 0.1),
        ),
        child: Row(
          children: [
            for (final (icon, _, value, _) in items)
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(icon, size: 15, color: spec.accent),
                    const SizedBox(width: 6),
                    Flexible(
                      child: Text(
                        value,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontFamily: 'Sora',
                          fontFamilyFallback: layoutFallback,
                          fontWeight: FontWeight.w700,
                          fontSize: 13,
                          color: NyxColors.text,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      );
    }
    return Row(
      children: [
        for (var i = 0; i < items.length; i++) ...[
          if (i > 0)
            SizedBox(width: spec.layout == NyxLayout.amoledPulse ? 14 : 8),
          Expanded(
            child: _StatTile(
              spec: spec,
              icon: items[i].$1,
              label: items[i].$2,
              value: items[i].$3,
              reading: items[i].$4,
            ),
          ),
        ],
      ],
    );
  }
}

class _StatTile extends StatefulWidget {
  const _StatTile({
    required this.spec,
    required this.icon,
    required this.label,
    required this.value,
    required this.reading,
  });

  final NyxSpec spec;
  final IconData icon;
  final String label;
  final String value;
  final double? reading;

  @override
  State<_StatTile> createState() => _StatTileState();
}

class _StatTileState extends State<_StatTile> {
  final _history = <double>[];

  @override
  void initState() {
    super.initState();
    _add();
  }

  @override
  void didUpdateWidget(_StatTile old) {
    super.didUpdateWidget(old);
    if (old.value != widget.value) _add();
  }

  void _add() {
    final r = widget.reading;
    if (r == null) {
      _history.clear();
      return;
    }
    _history.add(r);
    if (_history.length > 24) _history.removeAt(0);
  }

  @override
  Widget build(BuildContext context) {
    final spec = widget.spec;
    final pulse = spec.layout == NyxLayout.amoledPulse;
    final rtl = Directionality.of(context) == TextDirection.rtl;
    // One reading draws a short rise, so a fresh figure is not a flat line.
    final values = _history.length == 1 && !pulse
        ? [_history.first * 0.4, _history.first * 0.7, _history.first]
        : _history;
    final spark = SizedBox(
      width: double.infinity,
      height: pulse ? 12 : 18,
      child: CustomPaint(
        painter: NyxSparklinePainter(
          values: values,
          color: spec.accent,
          partner: spec.partner,
          bars: pulse,
        ),
      ),
    );
    final value = Text(
      widget.value,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        fontFamily: spec.layout.numberFont,
        fontFamilyFallback: layoutFallback,
        fontWeight: pulse ? FontWeight.w400 : FontWeight.w700,
        fontSize: pulse ? 14 : 14.5,
        fontFeatures: const [FontFeature.tabularFigures()],
        color: NyxColors.text,
      ),
    );
    final label = Text(
      pulse && !rtl ? widget.label.toUpperCase() : widget.label,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        fontFamily: pulse && !rtl ? 'JetBrainsMono' : null,
        fontFamilyFallback: layoutFallback,
        fontSize: pulse ? 9.5 : 11,
        letterSpacing: pulse && !rtl ? 1 : 0,
        color: NyxColors.muted,
      ),
    );
    if (pulse) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(widget.icon, size: 11, color: spec.partner),
              const SizedBox(width: 4),
              Expanded(child: label),
            ],
          ),
          const SizedBox(height: 4),
          value,
          const SizedBox(height: 6),
          spark,
        ],
      );
    }
    return NyxGlass(
      radius: spec.layout.tileRadius / spec.radiusScale,
      padding: const EdgeInsets.fromLTRB(10, 10, 10, 9),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 22,
                height: 22,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: spec.accent.withValues(alpha: 0.18),
                ),
                child: Icon(widget.icon, size: 13, color: spec.accent),
              ),
              const SizedBox(width: 6),
              Expanded(child: spark),
            ],
          ),
          const SizedBox(height: 8),
          value,
          const SizedBox(height: 1),
          label,
        ],
      ),
    );
  }
}

/// The quick toggles under the power button: Rotate exit and Iran
/// emergency mode (Settings' own switches), and the way to the configs.
class _QuickChips extends StatelessWidget {
  const _QuickChips({required this.spec, this.onGrid});

  final NyxSpec spec;
  final VoidCallback? onGrid;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final prefs = NyxPrefs.instance;
    return ListenableBuilder(
      listenable: prefs,
      builder: (context, _) => Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Flexible(
            child: _Chip(
              spec: spec,
              icon: Icons.sync_alt_rounded,
              label: l.nyxRotateExit,
              on: prefs.rotateMinutes > 0,
              onTap: () =>
                  prefs.update(rotateMinutes: prefs.rotateMinutes > 0 ? 0 : 10),
            ),
          ),
          const SizedBox(width: 8),
          Flexible(
            child: _Chip(
              spec: spec,
              icon: Icons.emergency_outlined,
              label: l.nyxEmergencyShort,
              on: prefs.emergency,
              onTap: () => prefs.update(emergency: !prefs.emergency),
            ),
          ),
          if (onGrid != null) ...[
            const SizedBox(width: 8),
            _Chip(
              spec: spec,
              icon: Icons.grid_view_rounded,
              tooltip: l.nyxConfigs,
              on: false,
              onTap: onGrid!,
            ),
          ],
        ],
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({
    required this.spec,
    required this.icon,
    required this.on,
    required this.onTap,
    this.label,
    this.tooltip,
  });

  final NyxSpec spec;
  final IconData icon;
  final String? label;
  final String? tooltip;
  final bool on;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final layout = spec.layout;
    final pulse = layout == NyxLayout.amoledPulse;
    final r = BorderRadius.circular(switch (layout) {
      NyxLayout.amoledPulse => 6.0,
      NyxLayout.dynamicAurora => 10.0,
      _ => 999.0,
    });
    final orbit = layout == NyxLayout.earthOrbit;
    final mint = layout.isMint;
    final color = on ? (pulse ? spec.partner : spec.accent) : NyxColors.text;
    Widget chip = Material(
      type: MaterialType.transparency,
      child: InkWell(
        borderRadius: r,
        onTap: onTap,
        child: Container(
          height: 34,
          padding: EdgeInsets.symmetric(horizontal: label == null ? 9 : 12),
          decoration: BoxDecoration(
            borderRadius: r,
            color: switch (layout) {
              NyxLayout.amoledPulse => Colors.black,
              NyxLayout.dynamicAurora => spec.accent.withValues(
                alpha: on ? 0.28 : 0.12,
              ),
              NyxLayout.earthOrbit => spec.cardTop,
              NyxLayout.mintShield ||
              NyxLayout.protonCore ||
              NyxLayout.emberOrbit ||
              NyxLayout.daylight =>
                on
                    ? Color.alphaBlend(
                        spec.accent.withValues(alpha: 0.12),
                        spec.cardTop,
                      )
                    : spec.cardTop,
              _ => Colors.white.withValues(alpha: on ? 0.1 : 0.05),
            },
            border: Border.all(
              color: orbit && !on
                  ? Colors.white.withValues(alpha: 0.035)
                  : on
                  ? color.withValues(alpha: 0.75)
                  : (pulse
                        ? spec.accent.withValues(alpha: 0.4)
                        : spec.hairline),
              width: on && pulse ? 1.4 : 1,
            ),
            boxShadow: [
              if (on && pulse)
                BoxShadow(
                  color: spec.partner.withValues(alpha: 0.4),
                  blurRadius: 10,
                ),
              if (orbit) ...orbitShadows(k: 0.4),
              if (on && mint)
                BoxShadow(
                  color: spec.accent.withValues(alpha: 0.3),
                  blurRadius: 12,
                  spreadRadius: -4,
                ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 15, color: color),
              if (label != null) ...[
                const SizedBox(width: 6),
                Flexible(
                  child: Text(
                    label!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: NyxColors.text,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
    chip = Semantics(
      toggled: label == null ? null : on,
      button: true,
      child: chip,
    );
    return tooltip == null ? chip : Tooltip(message: tooltip, child: chip);
  }
}

/// The row of location cards, scrolled sideways: the active one filled
/// (Neon Glass's light gradient, AMOLED Pulse's lavender, Aurora's pink).
class _LocationRow extends StatelessWidget {
  const _LocationRow({required this.spec, required this.cards, this.onAll});

  final NyxSpec spec;
  final List<NyxLocationCardData> cards;
  final VoidCallback? onAll;

  @override
  Widget build(BuildContext context) {
    final aurora = spec.layout == NyxLayout.dynamicAurora;
    return SizedBox(
      height: aurora ? 104 : 96,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        itemCount: cards.length,
        separatorBuilder: (_, _) => const SizedBox(width: 10),
        itemBuilder: (context, i) => _LocationCard(
          spec: spec,
          data: cards[i],
          wide: aurora && cards[i].active,
        ),
      ),
    );
  }
}

class _LocationCard extends StatelessWidget {
  const _LocationCard({
    required this.spec,
    required this.data,
    this.wide = false,
  });

  final NyxSpec spec;
  final NyxLocationCardData data;
  final bool wide;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final layout = spec.layout;
    final active = data.active;
    final pulse = layout == NyxLayout.amoledPulse;
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final r = BorderRadius.circular(layout.tileRadius);
    final orbit = layout == NyxLayout.earthOrbit;
    final Gradient? fill = !active
        ? null
        : switch (layout) {
            // Earth Orbit: a raised slate card, the accent only in its rim.
            NyxLayout.earthOrbit => LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color.lerp(spec.cardTop, spec.accent, 0.12)!,
                spec.cardBottom,
              ],
            ),
            NyxLayout.amoledPulse => LinearGradient(
              colors: [spec.text, Color.lerp(spec.text, spec.accent, 0.25)!],
            ),
            NyxLayout.dynamicAurora => LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color.lerp(spec.accent, Colors.white, 0.35)!,
                Color.lerp(spec.partner, Colors.white, 0.3)!,
              ],
            ),
            _ => LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color.lerp(spec.accent, Colors.white, 0.35)!,
                Color.lerp(spec.partner, Colors.white, 0.15)!,
              ],
            ),
          };
    final ink = active && !orbit ? const Color(0xFF1A0E2E) : NyxColors.text;
    final sub = active && !orbit
        ? const Color(0xFF1A0E2E).withValues(alpha: 0.65)
        : NyxColors.muted;
    final flag = data.country != null && data.country!.length == 2
        ? ClipOval(
            child: SizedBox.square(
              dimension: 24,
              child: FittedBox(
                fit: BoxFit.cover,
                child: CountryFlag(code: data.country!, width: 32),
              ),
            ),
          )
        : Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: (active ? Colors.black : spec.accent).withValues(
                alpha: 0.14,
              ),
            ),
            child: Icon(
              data.icon ?? Icons.public_rounded,
              size: 14,
              color: active ? ink : spec.accent,
            ),
          );
    final badge = Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(pulse ? 4 : 999),
        color: active
            ? const Color(0xFF14091F)
            : Colors.white.withValues(alpha: 0.06),
        border: active ? null : Border.all(color: spec.hairline),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (active) ...[
            Container(
              width: 5,
              height: 5,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                // Earth Orbit's tiny orange indicator.
                color: orbit ? spec.third : const Color(0xFF3DF5A0),
              ),
            ),
            const SizedBox(width: 4),
          ],
          Text(
            active ? l.nyxHeroActive : l.nyxConnect,
            style: TextStyle(
              fontSize: 9.5,
              fontWeight: FontWeight.w600,
              color: active ? Colors.white : NyxColors.text,
            ),
          ),
        ],
      ),
    );
    final card = Container(
      width: wide ? 168 : 128,
      padding: const EdgeInsets.fromLTRB(11, 10, 11, 9),
      decoration: BoxDecoration(
        borderRadius: r,
        gradient: fill,
        color: active
            ? null
            : switch (layout) {
                NyxLayout.amoledPulse => Colors.black,
                NyxLayout.dynamicAurora => spec.cardBottom,
                NyxLayout.earthOrbit => spec.cardTop,
                _ => Colors.white.withValues(alpha: 0.05),
              },
        border: orbit
            ? Border.all(
                color: active
                    ? spec.accent.withValues(alpha: 0.4)
                    : Colors.white.withValues(alpha: 0.035),
              )
            : active
            ? null
            : Border.all(color: pulse ? spec.hairline : spec.hairline),
        boxShadow: [
          if (orbit) ...orbitShadows(k: 0.55),
          if (active && !orbit)
            BoxShadow(
              color: (pulse ? spec.text : spec.partner).withValues(alpha: 0.45),
              offset: const Offset(0, 10),
              blurRadius: 26,
              spreadRadius: -10,
            ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [flag, const Spacer(), badge]),
          const Spacer(),
          if (!wide)
            Text(
              pulse && !rtl
                  ? l.nyxHeroLocation.toUpperCase()
                  : l.nyxHeroLocation,
              style: TextStyle(
                fontFamily: pulse && !rtl ? 'JetBrainsMono' : null,
                fontFamilyFallback: layoutFallback,
                fontSize: 8.5,
                letterSpacing: pulse && !rtl ? 1 : 0,
                color: sub,
              ),
            ),
          Text(
            data.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: wide ? 15 : 13,
              fontWeight: FontWeight.w700,
              fontFamily: rtl ? null : layout.displayFont,
              fontFamilyFallback: layoutFallback,
              color: ink,
            ),
          ),
          Text(
            data.subtitle,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontFamily: pulse ? 'JetBrainsMono' : null,
              fontFamilyFallback: layoutFallback,
              fontSize: 9.5,
              color: sub,
            ),
          ),
        ],
      ),
    );
    return Semantics(
      button: data.onTap != null,
      selected: active,
      child: GestureDetector(onTap: data.onTap, child: card),
    );
  }
}

/// The home's mode tabs in a designed layout (Public Configs, Foxy Fast,
/// Proton VPN).
class NyxLayoutModeTabs extends StatelessWidget {
  const NyxLayoutModeTabs({
    super.key,
    required this.index,
    required this.items,
    required this.onChanged,
  });

  final int index;
  final List<(IconData, String)> items;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) => LayoutSegmented(
    spec: NyxScope.of(context).look.spec,
    index: index,
    items: items,
    onChanged: onChanged,
  );
}

/// Whether [look] is a designed layout (the hero replaces the stage).
bool layoutHome(NyxLook look) => !look.layoutValue.isClassic;

/// Daylight's thin teal arc over the power button.
class _ThinArcPainter extends CustomPainter {
  const _ThinArcPainter({required this.color, required this.lit});

  final Color color;
  final bool lit;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Rect.fromLTWH(0, 0, size.width, size.height * 3.2);
    canvas.drawArc(
      rect,
      math.pi * 1.12,
      math.pi * 0.76,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3
        ..strokeCap = StrokeCap.round
        ..shader = LinearGradient(
          colors: [
            color.withValues(alpha: 0),
            color.withValues(alpha: lit ? 1 : 0.5),
            color.withValues(alpha: 0),
          ],
        ).createShader(rect),
    );
  }

  @override
  bool shouldRepaint(_ThinArcPainter old) =>
      old.color != color || old.lit != lit;
}
