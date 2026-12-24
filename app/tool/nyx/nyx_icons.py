"""NyxonFX launcher icons, one set per neon preset.

From icon_source.png (the NyxonFX shield, 512 x 512, cropped from the splash
design) this makes, for each preset in PRESETS:

- res/mipmap-<density>/ic_launcher_<name>_foreground.webp: the adaptive
  icon's foreground, 108 dp, the shield in the 66 dp safe zone and its edges
  faded out so it blends into the background layer;
- res/mipmap-<density>/ic_launcher_<name>.webp: the legacy (Android 7)
  icon, 48 dp, a rounded square;
- res/mipmap-anydpi-v26/ic_launcher_<name>.xml: the adaptive icon itself,
  over res/values/nyx_colors.xml's nyx_icon_background, with the N as its
  themed (monochrome) layer.

The shield's glow is cyan-blue in the source; each preset's copy turns that
glow to the preset's hue (its spread of hues narrowed around it). Dark and grey pixels (the navy sky, the silver N)
keep their color, so the icon stays recognisable in every preset.

The cyan set is also written as ic_launcher (the application's own icon, the
one Settings > Apps shows).

Run from app/: python3 tool/nyx/nyx_icons.py  (needs Pillow)
"""

import colorsys
import os

from PIL import Image, ImageDraw, ImageFilter

HERE = os.path.dirname(os.path.abspath(__file__))
RES = os.path.join(HERE, "..", "..", "android", "app", "src", "main", "res")
ASSETS = os.path.join(HERE, "..", "..", "assets", "nyx")

# name -> (alias, hex color). The alias names match AndroidManifest.xml and
# NyxBridge.kt; the order matches NyxPreset in lib/nyx/nyx_theme.dart.
PRESETS = {
    "cyan": ("IconCyan", "#00E5FF"),
    "violet": ("IconViolet", "#8B3DFF"),
    "green": ("IconGreen", "#39FF88"),
    "magenta": ("IconMagenta", "#FF2E88"),
    "gold": ("IconGold", "#FFB547"),
    "ice": ("IconIce", "#7FD8FF"),
}

# The source glow's hue (measured: the median hue of its saturated pixels).
SOURCE_HUE = 207 / 360

# How much of the source's hue spread a tinted copy keeps.
SPREAD = 0.35

DENSITIES = {"mdpi": 1, "hdpi": 1.5, "xhdpi": 2, "xxhdpi": 3, "xxxhdpi": 4}


def hex_rgb(h):
    h = h.lstrip("#")
    return tuple(int(h[i : i + 2], 16) for i in (0, 2, 4))


def clamp(x):
    return 0.0 if x < 0 else 1.0 if x > 1 else x


def tint(src, color):
    """The source with its saturated, bright glow turned to [color]'s hue."""
    r0, g0, b0 = (c / 255 for c in hex_rgb(color))
    target_h, target_s, _ = colorsys.rgb_to_hsv(r0, g0, b0)
    out = Image.new("RGB", src.size)
    sp = src.load()
    op = out.load()
    w, h = src.size
    for y in range(h):
        for x in range(w):
            r, g, b = (c / 255 for c in sp[x, y][:3])
            hh, s, v = colorsys.rgb_to_hsv(r, g, b)
            # How much this pixel is glow: saturated and not too dark.
            weight = clamp((s - 0.18) / 0.35) * clamp((v - 0.22) / 0.35)
            if weight <= 0:
                op[x, y] = sp[x, y][:3]
                continue
            ns = clamp(s * (0.75 + 0.5 * target_s))
            # Around the target hue, the source's spread narrowed, so the
            # whole glow reads as the preset's color.
            delta = ((hh - SOURCE_HUE + 0.5) % 1.0) - 0.5
            nr, ng, nb = colorsys.hsv_to_rgb((target_h + delta * SPREAD) % 1.0, ns, v)
            op[x, y] = (
                round(255 * (r + (nr - r) * weight)),
                round(255 * (g + (ng - g) * weight)),
                round(255 * (b + (nb - b) * weight)),
            )
    return out


def faded(img):
    """[img] with a soft round edge: opaque in the middle, clear at the rim."""
    w, h = img.size
    mask = Image.new("L", (w, h), 0)
    ImageDraw.Draw(mask).ellipse((w * 0.06, h * 0.06, w * 0.94, h * 0.94), fill=255)
    mask = mask.filter(ImageFilter.GaussianBlur(w * 0.06))
    rgba = img.convert("RGBA")
    rgba.putalpha(mask)
    return rgba


def foreground(art, px):
    """The 108 dp foreground: the art in the middle 72 dp (the shield itself
    is about 60 % of the art, inside the 66 dp safe zone)."""
    canvas = Image.new("RGBA", (px, px), (0, 0, 0, 0))
    size = round(px * 72 / 108)
    piece = faded(art).resize((size, size), Image.LANCZOS)
    off = (px - size) // 2
    canvas.alpha_composite(piece, (off, off))
    return canvas


def legacy(art, px):
    """The 48 dp icon of Android 7: the art in a rounded square."""
    tile = art.resize((px, px), Image.LANCZOS).convert("RGBA")
    mask = Image.new("L", (px * 4, px * 4), 0)
    ImageDraw.Draw(mask).rounded_rectangle((0, 0, px * 4 - 1, px * 4 - 1), radius=px * 4 * 0.22, fill=255)
    tile.putalpha(mask.resize((px, px), Image.LANCZOS))
    return tile


ADAPTIVE = """<?xml version="1.0" encoding="utf-8"?>
<!-- NyxonFX's launcher icon, {name} preset (tool/nyx/nyx_icons.py). -->
<adaptive-icon xmlns:android="http://schemas.android.com/apk/res/android">
    <background android:drawable="@color/nyx_icon_background" />
    <foreground android:drawable="@mipmap/{fg}" />
    <monochrome android:drawable="@drawable/ic_launcher_monochrome" />
</adaptive-icon>
"""


def main():
    src = Image.open(os.path.join(HERE, "icon_source.png")).convert("RGB")
    os.makedirs(ASSETS, exist_ok=True)
    for name, (_alias, color) in PRESETS.items():
        art = tint(src, color)
        # The in-app logo (lib/nyx/nyx_widgets.dart, NyxLogo).
        legacy(art, 256).save(os.path.join(ASSETS, f"logo_{name}.webp"), quality=88, method=6)
        names = [f"ic_launcher_{name}"] + (["ic_launcher"] if name == "cyan" else [])
        for base in names:
            for density, scale in DENSITIES.items():
                folder = os.path.join(RES, f"mipmap-{density}")
                os.makedirs(folder, exist_ok=True)
                foreground(art, round(108 * scale)).save(
                    os.path.join(folder, f"{base}_foreground.webp"), quality=86, method=6
                )
                legacy(art, round(48 * scale)).save(
                    os.path.join(folder, f"{base}.webp"), quality=88, method=6
                )
            folder = os.path.join(RES, "mipmap-anydpi-v26")
            with open(os.path.join(folder, f"{base}.xml"), "w") as f:
                f.write(ADAPTIVE.format(name=name, fg=f"{base}_foreground"))
        print("made", name)


if __name__ == "__main__":
    main()
