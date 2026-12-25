"""NyxonFX's 3D launcher icons, from the approved sheet icons_3d_sheet.png.

The sheet is 2 columns x 4 rows of 3D "NFX" glass tiles with a caption
under each. This script crops each tile (without the caption and the
background around it: a rounded-square mask), then writes, per icon:

- res/mipmap-<density>/ic_launcher_<name>.webp: the legacy icon (48 dp),
  the tile on transparent corners;
- res/mipmap-<density>/ic_launcher_<name>_foreground.webp: the adaptive
  icon's foreground (108 dp), the tile inside the visible 72 dp;
- res/mipmap-anydpi-v26/ic_launcher_<name>.xml: the adaptive icon over
  @drawable/nyx_icon_background, with the themed (monochrome) layer;
- assets/nyx/icon_<name>.webp: the tile at 256 px for the in-app icon
  picker.

The cyan set is also written as ic_launcher (the application's icon).
The aliases (AndroidManifest.xml, NyxBridge.kt) are IconCyan, IconTeal,
IconViolet, IconGreen, IconMagenta, IconGold, IconIce and IconObsidian.

Run from app/: python3 tool/nyx/nyx_icons_3d.py  (needs Pillow)
"""

import os

from PIL import Image, ImageChops, ImageDraw, ImageFilter

HERE = os.path.dirname(os.path.abspath(__file__))
RES = os.path.join(HERE, "..", "..", "android", "app", "src", "main", "res")
ASSETS = os.path.join(HERE, "..", "..", "assets", "nyx")
SHEET = os.path.join(HERE, "icons_3d_sheet.png")

# name -> (column, row) on the sheet, in its caption order.
ICONS = {
    "cyan": (0, 0),
    "teal": (1, 0),
    "violet": (0, 1),
    "green": (1, 1),
    "magenta": (0, 2),
    "gold": (1, 2),
    "ice": (0, 3),
    "obsidian": (1, 3),
}

# The tiles' centres on the 768 x 1376 sheet and their size there.
COL_X = (219, 553)
ROW_Y = (190, 515, 840, 1165)
SIDE = 276
DENSITIES = {"mdpi": 1, "hdpi": 1.5, "xhdpi": 2, "xxhdpi": 3, "xxxhdpi": 4}
WORK = 1024


def rounded_mask(size, radius, inset):
    mask = Image.new("L", (size, size), 0)
    ImageDraw.Draw(mask).rounded_rectangle(
        (inset, inset, size - 1 - inset, size - 1 - inset), radius=radius, fill=255
    )
    return mask.filter(ImageFilter.GaussianBlur(size / 400))


def background_mask(tile):
    """The sheet's dark background around the tile, reached from the crop's
    edges through dim pixels (the tile's bright neon rim stops it)."""
    dim = tile.convert("L").point(lambda v: 255 if v < 58 else 0)
    w, h = dim.size
    for x, y in [(0, 0), (w - 1, 0), (0, h - 1), (w - 1, h - 1)] + [
        (i * w // 16, 0) for i in range(16)
    ] + [(i * w // 16, h - 1) for i in range(16)] + [
        (0, i * h // 16) for i in range(16)
    ] + [(w - 1, i * h // 16) for i in range(16)]:
        if dim.getpixel((x, y)) == 255:
            ImageDraw.floodfill(dim, (x, y), 128)
    return dim.point(lambda v: 255 if v == 128 else 0)


def crop_tile(sheet, col, row):
    cx, cy = COL_X[col], ROW_Y[row]
    box = (cx - SIDE // 2, cy - SIDE // 2, cx + SIDE // 2, cy + SIDE // 2)
    tile = sheet.crop(box).resize((WORK, WORK), Image.LANCZOS).convert("RGBA")
    shape = rounded_mask(WORK, round(WORK * 0.25), round(WORK * 0.02))
    outside = background_mask(tile).filter(ImageFilter.MaxFilter(5))
    outside = outside.filter(ImageFilter.GaussianBlur(3))
    alpha = ImageChops.subtract(shape, outside)
    tile.putalpha(alpha)
    return tile


def legacy(tile, px):
    return tile.resize((px, px), Image.LANCZOS)


def foreground(tile, px):
    canvas = Image.new("RGBA", (px, px), (0, 0, 0, 0))
    inner = round(px * 70 / 108)
    t = tile.resize((inner, inner), Image.LANCZOS)
    canvas.paste(t, ((px - inner) // 2, (px - inner) // 2), t)
    return canvas


ADAPTIVE = """<?xml version="1.0" encoding="utf-8"?>
<!-- NyxonFX's 3D launcher icon, {name} (tool/nyx/nyx_icons_3d.py). -->
<adaptive-icon xmlns:android="http://schemas.android.com/apk/res/android">
    <background android:drawable="@drawable/nyx_icon_background" />
    <foreground android:drawable="@mipmap/ic_launcher_{name}_foreground" />
    <monochrome android:drawable="@drawable/ic_launcher_monochrome_mark" />
</adaptive-icon>
"""


def main():
    sheet = Image.open(SHEET).convert("RGB")
    for name, (col, row) in ICONS.items():
        tile = crop_tile(sheet, col, row)
        tile.resize((256, 256), Image.LANCZOS).save(
            os.path.join(ASSETS, f"icon_{name}.webp"), quality=90, method=6
        )
        names = [name] + (["", ] if name == "cyan" else [])
        for density, scale in DENSITIES.items():
            folder = os.path.join(RES, f"mipmap-{density}")
            os.makedirs(folder, exist_ok=True)
            for n in names:
                suffix = f"_{n}" if n else ""
                legacy(tile, round(48 * scale)).save(
                    os.path.join(folder, f"ic_launcher{suffix}.webp"), quality=92, method=6
                )
                foreground(tile, round(108 * scale)).save(
                    os.path.join(folder, f"ic_launcher{suffix}_foreground.webp"),
                    quality=92,
                    method=6,
                )
        with open(
            os.path.join(RES, "mipmap-anydpi-v26", f"ic_launcher_{name}.xml"), "w"
        ) as f:
            f.write(ADAPTIVE.format(name=name))


if __name__ == "__main__":
    main()
