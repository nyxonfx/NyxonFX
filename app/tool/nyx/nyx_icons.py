"""NyxonFX launcher icons: the "NFX" neon monogram, one set per preset.

NOTE: the launcher icons are now the 3D tiles made by nyx_icons_3d.py;
running this script overwrites them with the flat neon marks.

From mark_source.png (the NFX mark on a transparent background, straight
on) this script:

1. cleans the mark: keeps the neon strokes and drops the chroma-green
   halo around them (greenish, dim, semi-transparent pixels);
2. recolors it per preset in two tones, left to right, as the original
   cyan-to-magenta neon: the preset's color and a lighter/complementary
   tint; the strokes' white-hot core stays white;
3. adds a fresh soft glow of the same colors under the strokes.

It writes, for each preset in PRESETS:

- res/mipmap-<density>/ic_launcher_<name>_foreground.webp: the adaptive
  icon's foreground, 108 dp, the mark inside the 66 dp safe zone;
- res/mipmap-<density>/ic_launcher_<name>.webp: the legacy (Android 7)
  icon, 48 dp, the mark on a rounded navy tile (also its round icon);
- res/mipmap-anydpi-v26/ic_launcher_<name>.xml: the adaptive icon over
  @drawable/nyx_icon_background (navy #070A1A with a soft glow), with
  the mark's white silhouette as the
  themed icon (ic_launcher_monochrome_mark);
- assets/nyx/logo_<name>.webp: the in-app logo (the tile, 256 px), and
  assets/nyx/mark_<name>.webp: the mark alone (splash).

The cyan set is also written as ic_launcher (the application's own icon).
Also: res/drawable-nodpi/ic_launcher_monochrome_mark.png (the white
silhouette the monochrome layer shows) and drawable-*/ic_stat_logo.png (the
notification icon: white on transparent).

Run from app/: python3 tool/nyx/nyx_icons.py  (needs Pillow)
"""

import colorsys
import os

from PIL import Image, ImageChops, ImageDraw, ImageFilter

HERE = os.path.dirname(os.path.abspath(__file__))
RES = os.path.join(HERE, "..", "..", "android", "app", "src", "main", "res")
ASSETS = os.path.join(HERE, "..", "..", "assets", "nyx")

# name -> (alias, left color, right color). The alias names match
# AndroidManifest.xml and NyxBridge.kt; the order matches NyxPreset in
# lib/nyx/nyx_theme.dart.
PRESETS = {
    "cyan": ("IconCyan", "#00E5FF", "#FF3DE8"),
    "violet": ("IconViolet", "#8B3DFF", "#3DD9FF"),
    "green": ("IconGreen", "#39FF88", "#00D5FF"),
    "magenta": ("IconMagenta", "#FF2E88", "#B45CFF"),
    "gold": ("IconGold", "#FFB547", "#FF4D7A"),
    "ice": ("IconIce", "#7FD8FF", "#D2B8FF"),
}

NAVY = (7, 10, 26)
DENSITIES = {"mdpi": 1, "hdpi": 1.5, "xhdpi": 2, "xxhdpi": 3, "xxxhdpi": 4}
WORK = 768  # the mark's working size, square


def hex_rgb(h):
    h = h.lstrip("#")
    return tuple(int(h[i : i + 2], 16) for i in (0, 2, 4))


def smooth(x, a, b):
    t = 0.0 if x <= a else 1.0 if x >= b else (x - a) / (b - a)
    return t * t * (3 - 2 * t)


def clean_mark(src):
    """The strokes alone: (alpha mask, whiteness) on a WORK square."""
    box = src.split()[3].getbbox()
    mark = src.crop(box)
    w, h = mark.size
    # Room around the mark for its glow.
    side = round(max(w, h) * 1.3)
    square = Image.new("RGBA", (side, side), (0, 0, 0, 0))
    square.paste(mark, ((side - w) // 2, (side - h) // 2))
    square = square.resize((WORK, WORK), Image.LANCZOS)
    px = square.load()
    alpha = Image.new("L", (WORK, WORK), 0)
    white = Image.new("L", (WORK, WORK), 0)
    ap, wp = alpha.load(), white.load()
    for y in range(WORK):
        for x in range(WORK):
            r, g, b, a = px[x, y]
            if a < 8:
                continue
            hue, s, v = colorsys.rgb_to_hsv(r / 255, g / 255, b / 255)
            deg = hue * 360
            # The green fringe: hues between yellow and teal, mostly dim.
            green = 1.0 - smooth(abs(deg - 105), 30, 48)
            keep = smooth(v, 0.5, 0.82) * (1 - green * (1 - smooth(v, 0.9, 0.98)))
            ap[x, y] = round(255 * keep * a / 255)
            wp[x, y] = round(255 * smooth(1 - s, 0.35, 0.85))
    # A hair of softening on the cut edges.
    alpha = alpha.filter(ImageFilter.GaussianBlur(0.6))
    return alpha, white


def gradient(left, right, size):
    """A left-to-right blend, slightly diagonal, as the neon in the mark."""
    g = Image.new("RGB", (size, size))
    gp = g.load()
    l, r = hex_rgb(left), hex_rgb(right)
    for y in range(size):
        for x in range(size):
            t = smooth(0.85 * x / size + 0.15 * (1 - y / size), 0.28, 0.72)
            gp[x, y] = tuple(round(l[i] + (r[i] - l[i]) * t) for i in range(3))
    return g


def colored_mark(alpha, white, left, right):
    """The mark in its colors with a soft glow, RGBA on WORK."""
    tint = gradient(left, right, WORK)
    core = Image.composite(Image.new("RGB", tint.size, (255, 255, 255)), tint, white.point(lambda v: v * 0.85))
    glow_alpha = alpha.filter(ImageFilter.GaussianBlur(WORK * 0.025)).point(lambda v: min(255, v * 1.6))
    wide_alpha = alpha.filter(ImageFilter.GaussianBlur(WORK * 0.06)).point(lambda v: min(255, v * 1.2))
    out = Image.new("RGBA", (WORK, WORK), (0, 0, 0, 0))
    for a, color in ((wide_alpha.point(lambda v: v * 0.5), tint), (glow_alpha, tint), (alpha, core)):
        layer = color.convert("RGBA")
        layer.putalpha(a)
        out.alpha_composite(layer)
    return out


def background(px):
    """The adaptive background: navy with a faint glow in the middle."""
    bg = Image.new("RGB", (px, px), NAVY)
    glow = Image.new("L", (px, px), 0)
    ImageDraw.Draw(glow).ellipse((px * 0.2, px * 0.2, px * 0.8, px * 0.8), fill=70)
    glow = glow.filter(ImageFilter.GaussianBlur(px * 0.12))
    bg.paste((30, 36, 90), (0, 0), glow)
    return bg


def foreground(mark, px):
    """108 dp: the padded mark in the middle 72 dp; the strokes stay inside
    the 66 dp safe zone."""
    canvas = Image.new("RGBA", (px, px), (0, 0, 0, 0))
    size = round(px * 72 / 108)
    piece = mark.resize((size, size), Image.LANCZOS)
    off = (px - size) // 2
    canvas.alpha_composite(piece, (off, off))
    return canvas


def tile(mark, px, glow_color):
    """The legacy icon and in-app logo: the mark on a rounded navy tile
    with a neon rim."""
    s = px * 4
    base = background(s).convert("RGBA")
    rim = Image.new("RGBA", (s, s), (0, 0, 0, 0))
    ImageDraw.Draw(rim).rounded_rectangle(
        (s * 0.03, s * 0.03, s * 0.97, s * 0.97), radius=s * 0.22, outline=glow_color + (150,), width=max(2, s // 64)
    )
    base.alpha_composite(rim.filter(ImageFilter.GaussianBlur(s * 0.008)))
    size = round(s * 0.92)
    base.alpha_composite(mark.resize((size, size), Image.LANCZOS), ((s - size) // 2, (s - size) // 2))
    mask = Image.new("L", (s, s), 0)
    ImageDraw.Draw(mask).rounded_rectangle((0, 0, s - 1, s - 1), radius=s * 0.22, fill=255)
    base.putalpha(ImageChops.multiply(base.split()[3], mask))
    return base.resize((px, px), Image.LANCZOS)


ADAPTIVE = """<?xml version="1.0" encoding="utf-8"?>
<!-- NyxonFX's launcher icon, {name} preset (tool/nyx/nyx_icons.py). -->
<adaptive-icon xmlns:android="http://schemas.android.com/apk/res/android">
    <background android:drawable="@drawable/nyx_icon_background" />
    <foreground android:drawable="@mipmap/{fg}" />
    <monochrome android:drawable="@drawable/ic_launcher_monochrome_mark" />
</adaptive-icon>
"""


def main():
    src = Image.open(os.path.join(HERE, "mark_source.png")).convert("RGBA")
    alpha, white = clean_mark(src)
    os.makedirs(ASSETS, exist_ok=True)

    # The white silhouette: the themed (monochrome) icon and the
    # notification icon.
    silhouette = Image.new("RGBA", (WORK, WORK), (255, 255, 255, 0))
    silhouette.putalpha(alpha.point(lambda v: 255 if v > 150 else (0 if v < 60 else round((v - 60) * 255 / 90))))
    nodpi = os.path.join(RES, "drawable-nodpi")
    os.makedirs(nodpi, exist_ok=True)
    mono = Image.new("RGBA", (432, 432), (0, 0, 0, 0))
    mono.alpha_composite(silhouette.resize((240, 240), Image.LANCZOS), (96, 96))
    mono.save(os.path.join(nodpi, "ic_launcher_monochrome_mark.png"), optimize=True)
    for density, scale in DENSITIES.items():
        folder = os.path.join(RES, f"drawable-{density}")
        os.makedirs(folder, exist_ok=True)
        size = round(24 * scale)
        icon = Image.new("RGBA", (size, size), (0, 0, 0, 0))
        inner = round(size * 0.92)
        icon.alpha_composite(silhouette.resize((inner, inner), Image.LANCZOS), ((size - inner) // 2,) * 2)
        icon.save(os.path.join(folder, "ic_stat_logo.png"), optimize=True)

    for name, (_alias, left, right) in PRESETS.items():
        mark = colored_mark(alpha, white, left, right)
        tile(mark, 256, hex_rgb(left)).save(os.path.join(ASSETS, f"logo_{name}.webp"), quality=90, method=6)
        mark.resize((384, 384), Image.LANCZOS).save(os.path.join(ASSETS, f"mark_{name}.webp"), quality=90, method=6)
        names = [f"ic_launcher_{name}"] + (["ic_launcher"] if name == "cyan" else [])
        for base in names:
            for density, scale in DENSITIES.items():
                folder = os.path.join(RES, f"mipmap-{density}")
                os.makedirs(folder, exist_ok=True)
                foreground(mark, round(108 * scale)).save(
                    os.path.join(folder, f"{base}_foreground.webp"), quality=90, method=6
                )
                tile(mark, round(48 * scale), hex_rgb(left)).save(
                    os.path.join(folder, f"{base}.webp"), quality=90, method=6
                )
            with open(os.path.join(RES, "mipmap-anydpi-v26", f"{base}.xml"), "w") as f:
                f.write(ADAPTIVE.format(name=name, fg=f"{base}_foreground"))
        print("made", name)


if __name__ == "__main__":
    main()
