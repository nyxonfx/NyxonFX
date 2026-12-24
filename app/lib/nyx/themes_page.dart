import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../app_settings.dart';
import '../l10n/app_localizations.dart';
import 'nyx_look.dart';
import 'nyx_platform.dart';
import 'nyx_theme.dart';
import 'nyx_widgets.dart';

/// Applies [look] and, when its icon preset changed, the launcher icon.
void applyLook(AppSettings settings, NyxLook look) {
  final before = settings.look.iconPreset;
  settings.update(look: look);
  if (look.iconPreset != before) NyxPlatform.setIcon(look.iconPreset);
}

String presetName(AppLocalizations l, NyxPreset p) => switch (p) {
  NyxPreset.cyberCyan => l.nyxPresetCyberCyan,
  NyxPreset.neonViolet => l.nyxPresetNeonViolet,
  NyxPreset.toxicGreen => l.nyxPresetToxicGreen,
  NyxPreset.hotMagenta => l.nyxPresetHotMagenta,
  NyxPreset.solarGold => l.nyxPresetSolarGold,
  NyxPreset.iceBlue => l.nyxPresetIceBlue,
};

String hexOf(Color c) =>
    '#${(c.toARGB32() & 0xFFFFFF).toRadixString(16).padLeft(6, '0').toUpperCase()}';

Color? parseHex(String s) {
  final t = s.trim().replaceFirst('#', '');
  if (!RegExp(r'^[0-9a-fA-F]{6}$').hasMatch(t)) return null;
  return Color(0xFF000000 | int.parse(t, radix: 16));
}

/// Themes & Colors: the presets, a custom color, the glass, 3D depth and
/// the animated background. The launcher icon follows the preset (a
/// custom color takes the nearest preset's icon).
class ThemesPage extends StatelessWidget {
  const ThemesPage({super.key, required this.settings});

  final AppSettings settings;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return ListenableBuilder(
      listenable: settings,
      builder: (context, _) {
        final look = settings.look;
        final accent = look.accent;
        return ListView(
          padding: const EdgeInsets.fromLTRB(16, 6, 16, 24),
          children: [
            NyxGlass(
              skew: -0.1,
              padding: const EdgeInsets.symmetric(vertical: 22),
              child: Column(
                children: [
                  const NyxLogo(size: 112),
                  const SizedBox(height: 14),
                  Text(
                    look.customAccent == null
                        ? l.nyxIconFollowsTheme
                        : l.nyxIconNearest(presetName(l, look.iconPreset)),
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: NyxColors.muted),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            GridView.count(
              crossAxisCount: 3,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 1.25,
              children: [
                for (final p in NyxPreset.values)
                  _PresetTile(
                    preset: p,
                    name: presetName(l, p),
                    selected:
                        look.customAccent == null && look.presetValue == p,
                    onTap: () => applyLook(
                      settings,
                      look.copyWith(preset: p.name, clearCustom: true),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 16),
            NyxGlass(
              skew: -0.06,
              tilt: false,
              selected: false,
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
              onTap: () => _pickCustom(context),
              child: Row(
                children: [
                  const _HueWheel(size: 46),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      l.nyxCustomColor,
                      style: const TextStyle(
                        color: NyxColors.text,
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: accent.withValues(alpha: 0.6)),
                    ),
                    child: Text(
                      hexOf(accent),
                      textDirection: TextDirection.ltr,
                      style: TextStyle(color: accent, fontFamily: 'Inter'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: accent,
                      boxShadow: [BoxShadow(color: accent, blurRadius: 12)],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            NyxGroup(
              title: l.nyxGlass,
              children: [
                _SliderRow(
                  icon: Icons.layers_rounded,
                  label: l.nyxGlassOpacity,
                  value: look.glassOpacity,
                  min: NyxLook.minOpacity,
                  max: NyxLook.maxOpacity,
                  shown: '${(look.glassOpacity * 100).round()}%',
                  onChanged: (v) =>
                      settings.update(look: look.copyWith(glassOpacity: v)),
                ),
                _SliderRow(
                  icon: Icons.blur_on_rounded,
                  label: l.nyxBlurStrength,
                  value: look.blur,
                  min: 0,
                  max: NyxLook.maxBlur,
                  shown: '${look.blur.round()}',
                  onChanged: (v) =>
                      settings.update(look: look.copyWith(blur: v)),
                ),
                NyxRow(
                  icon: Icons.view_in_ar_rounded,
                  title: l.nyx3dDepth,
                  toggle: look.depth3d,
                  onToggle: (v) =>
                      settings.update(look: look.copyWith(depth3d: v)),
                ),
                NyxRow(
                  icon: Icons.auto_awesome_rounded,
                  title: l.nyxAnimatedBackground,
                  toggle: look.animatedBackground,
                  onToggle: (v) => settings.update(
                    look: look.copyWith(animatedBackground: v),
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }

  Future<void> _pickCustom(BuildContext context) async {
    final picked = await showDialog<Color>(
      context: context,
      builder: (_) => _ColorPickerDialog(initial: settings.look.accent),
    );
    if (picked == null) return;
    applyLook(
      settings,
      settings.look.copyWith(customAccent: picked.toARGB32()),
    );
  }
}

class _PresetTile extends StatelessWidget {
  const _PresetTile({
    required this.preset,
    required this.name,
    required this.selected,
    required this.onTap,
  });

  final NyxPreset preset;
  final String name;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => NyxGlass(
    skew: -0.14,
    tilt: false,
    color: preset.color,
    glow: selected ? 1 : 0.7,
    selected: selected,
    onTap: onTap,
    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.asset(
            preset.asset,
            width: 34,
            height: 34,
            errorBuilder: (_, _, _) =>
                Icon(Icons.shield_rounded, color: preset.color, size: 30),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          name,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w600,
            color: selected ? onAccent(preset.color) : NyxColors.text,
          ),
        ),
        if (selected)
          Icon(Icons.check_rounded, size: 16, color: onAccent(preset.color)),
      ],
    ),
  );
}

class _SliderRow extends StatelessWidget {
  const _SliderRow({
    required this.icon,
    required this.label,
    required this.value,
    required this.min,
    required this.max,
    required this.shown,
    required this.onChanged,
  });

  final IconData icon;
  final String label;
  final double value;
  final double min;
  final double max;
  final String shown;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    final accent = NyxScope.of(context).accent;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 6, 12, 0),
      child: Column(
        children: [
          Row(
            children: [
              Icon(icon, color: accent, size: 20),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  label,
                  style: const TextStyle(color: NyxColors.text),
                ),
              ),
              Text(
                shown,
                textDirection: TextDirection.ltr,
                style: TextStyle(color: accent, fontWeight: FontWeight.w600),
              ),
            ],
          ),
          Slider(
            value: value.clamp(min, max),
            min: min,
            max: max,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}

/// A small color wheel, for the custom color's button.
class _HueWheel extends StatelessWidget {
  const _HueWheel({required this.size});

  final double size;

  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    decoration: const BoxDecoration(
      shape: BoxShape.circle,
      gradient: SweepGradient(
        colors: [
          Color(0xFFFF0000),
          Color(0xFFFFFF00),
          Color(0xFF00FF00),
          Color(0xFF00FFFF),
          Color(0xFF0000FF),
          Color(0xFFFF00FF),
          Color(0xFFFF0000),
        ],
      ),
    ),
  );
}

/// Any color: a hue ring to drag, saturation and brightness sliders, and
/// the hex code to type.
class _ColorPickerDialog extends StatefulWidget {
  const _ColorPickerDialog({required this.initial});

  final Color initial;

  @override
  State<_ColorPickerDialog> createState() => _ColorPickerDialogState();
}

class _ColorPickerDialogState extends State<_ColorPickerDialog> {
  late HSVColor _hsv = HSVColor.fromColor(widget.initial);
  late final _hex = TextEditingController(text: hexOf(widget.initial));

  Color get _color => _hsv.toColor();

  void _set(HSVColor hsv) => setState(() {
    _hsv = hsv;
    _hex.text = hexOf(hsv.toColor());
  });

  void _hueAt(Offset local, double size) {
    final c = Offset(size / 2, size / 2);
    final d = local - c;
    var deg = math.atan2(d.dy, d.dx) * 180 / math.pi;
    if (deg < 0) deg += 360;
    _set(_hsv.withHue(deg));
  }

  @override
  void dispose() {
    _hex.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    const size = 200.0;
    return AlertDialog(
      title: Text(l.nyxCustomColor),
      content: SizedBox(
        width: 300,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              GestureDetector(
                onPanDown: (d) => _hueAt(d.localPosition, size),
                onPanUpdate: (d) => _hueAt(d.localPosition, size),
                child: SizedBox.square(
                  dimension: size,
                  child: CustomPaint(
                    painter: _HueRingPainter(hue: _hsv.hue),
                    child: Center(
                      child: Container(
                        width: 84,
                        height: 84,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: _color,
                          boxShadow: [BoxShadow(color: _color, blurRadius: 22)],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  const Icon(Icons.water_drop_outlined, size: 20),
                  Expanded(
                    child: Slider(
                      value: _hsv.saturation,
                      onChanged: (v) => _set(_hsv.withSaturation(v)),
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  const Icon(Icons.brightness_6_outlined, size: 20),
                  Expanded(
                    child: Slider(
                      value: _hsv.value,
                      min: 0.2,
                      onChanged: (v) => _set(_hsv.withValue(v)),
                    ),
                  ),
                ],
              ),
              TextField(
                controller: _hex,
                textDirection: TextDirection.ltr,
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.tag_rounded),
                ),
                onChanged: (v) {
                  final c = parseHex(v);
                  if (c != null) setState(() => _hsv = HSVColor.fromColor(c));
                },
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(MaterialLocalizations.of(context).cancelButtonLabel),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(_color),
          child: Text(MaterialLocalizations.of(context).okButtonLabel),
        ),
      ],
    );
  }
}

class _HueRingPainter extends CustomPainter {
  _HueRingPainter({required this.hue});

  final double hue;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = (Offset.zero & size).deflate(14);
    canvas.drawArc(
      rect,
      0,
      2 * math.pi,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 24
        ..shader = SweepGradient(
          colors: [
            for (var h = 0; h <= 360; h += 60)
              HSVColor.fromAHSV(
                1,
                h % 360 == 0 && h > 0 ? 0 : h.toDouble(),
                1,
                1,
              ).toColor(),
          ],
        ).createShader(rect),
    );
    final a = hue * math.pi / 180;
    final c = rect.center + Offset(math.cos(a), math.sin(a)) * rect.width / 2;
    canvas.drawCircle(
      c,
      13,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3
        ..color = Colors.white,
    );
  }

  @override
  bool shouldRepaint(_HueRingPainter old) => old.hue != hue;
}
