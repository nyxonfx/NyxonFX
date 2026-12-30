"""NyxonFX's launcher icons from the artwork in tool/nyx/icon_sources.

Five icons, each an emblem cut out of its picture:

- nx (the main icon, IconNX): the NX shield with the speedometer arc,
  cyan rim and violet edge (shield.webp);
- hex (IconHex): the blue-violet NX in a circuit hexagon (hex.jpg, a phone
  screenshot: only the tile is used);
- neon (IconNeon): the cyan neon NX tubes and the NX caption of the dark
  rounded tile (neon.jpg: the smoke and flames around it are dropped);
- halo (IconHalo): the teal NX in a glowing ring (halo.jpg: the NyxonFX
  caption under it and the brushed background are dropped);
- silver (IconSilver): the cyan and silver X-N and its NX caption
  (silver.jpg: the tile's rim and the smoke are dropped).

How the background goes: each picture's background is modelled as a smooth
surface (a polynomial fitted to pixels well away from the emblem); every
pixel is then un-blended from it (colour to alpha against the local
background), so a neon glow keeps a soft alpha and recomposes over the same
dark colour exactly. The solid parts (the shield, the hexagon plate, the
ring's disc, bright letters) are made opaque with the colour that still
recomposes exactly.

For each icon it writes:

- res/mipmap-<density>/ic_launcher_<name>_foreground.webp: the adaptive
  icon's foreground, 108 dp; the emblem's enclosing circle is [diameter]
  dp across, inside the 66 dp safe zone (its glow may reach further);
- res/drawable/nyx_icon_bg_<name>.xml: the background layer, a radial
  gradient of the picture's own dark colours;
- res/drawable-nodpi/ic_launcher_<name>_monochrome.png: the themed icon's
  layer (Android 13+): the emblem's bright parts as alpha;
- res/mipmap-anydpi-v26/ic_launcher_<name>.xml and _round.xml;
- res/mipmap-<density>/ic_launcher_<name>.webp and _round.webp: the
  icon for Android 7 and older, a rounded square and a circle, 48 dp;
- assets/nyx/icon_<name>.webp: the rounded tile at 256 px for Settings >
  App icon.

The main icon (nx) is also the application's icon (ic_launcher*), the
Play store icon (android/app/src/main/ic_launcher-playstore.png, 512 px),
the Windows icon (windows/runner/resources/app_icon.ico) and the Linux one
(linux/runner/resources/app_icon.png).

With --preview DIR it also writes, per icon, the emblem on transparency
(DIR/icon_<name>_transparent.png) and a sheet of the adaptive icon in the
launchers' shapes (DIR/icon_<name>_adaptive.png).

Run from app/:  python3 tool/nyx/nyx_launcher_icons.py [--preview DIR]
(needs numpy, scipy, opencv-python-headless, Pillow)
"""

import argparse
import os

import cv2
import numpy as np
from PIL import Image, ImageDraw, ImageFilter
from scipy import ndimage as ndi

HERE = os.path.dirname(os.path.abspath(__file__))
APP = os.path.join(HERE, "..", "..")
SRC = os.path.join(HERE, "icon_sources")
RES = os.path.join(APP, "android", "app", "src", "main", "res")
ASSETS = os.path.join(APP, "assets", "nyx")
DENSITIES = {"mdpi": 1, "hdpi": 1.5, "xhdpi": 2, "xxhdpi": 3, "xxxhdpi": 4}

# Pixels per dp of the master canvas everything is drawn on.
MASTER = 12


# ------------------------------------------------------------- extraction


def load(name):
    return np.asarray(Image.open(os.path.join(SRC, name)).convert("RGB")).astype(
        np.float64
    )


def smoothstep(e0, e1, x):
    t = np.clip((x - e0) / (e1 - e0), 0, 1)
    return t * t * (3 - 2 * t)


def fit_background(src, fit_mask, degree=4, step=5):
    """A smooth surface through the pixels of [fit_mask], per channel."""
    h, w, _ = src.shape
    yy, xx = np.mgrid[0:h, 0:w]
    X = (xx / w - 0.5) * 2
    Y = (yy / h - 0.5) * 2
    F = np.stack(
        [X**i * Y**j for i in range(degree + 1) for j in range(degree + 1 - i)], -1
    )
    idx = np.nonzero(fit_mask.ravel())[0][::step]
    A = F.reshape(-1, F.shape[-1])[idx]
    bg = np.zeros_like(src)
    for c in range(3):
        coef, *_ = np.linalg.lstsq(A, src[..., c].ravel()[idx], rcond=None)
        bg[..., c] = F @ coef
    return np.clip(bg, 0, 255)


def color_to_alpha(src, bg):
    d = np.clip(src - bg, 0, None)
    return np.max(d / np.clip(255 - bg, 1, None), axis=-1)


def extract(src, bg, floor, lo, hi, solid=None, keep=None):
    """RGBA: the glow soft, the bright cores and [solid] opaque, each pixel
    the colour that recomposes the picture over [bg]."""
    a = color_to_alpha(src, bg)
    a = np.clip((a - floor) / (1 - floor), 0, 1)
    a2 = np.maximum(a, smoothstep(lo, hi, a))
    if solid is not None:
        a2 = np.maximum(a2, solid)
    if keep is not None:
        a2 = a2 * keep
    safe = np.clip(a2, 1e-4, 1)[..., None]
    rgb = np.clip(bg + (src - bg) / safe, 0, 255)
    return np.dstack([rgb, a2 * 255]).round().clip(0, 255).astype(np.uint8)


def soft_mask(mask, smooth=3.0, aa=0.9):
    m = ndi.gaussian_filter(mask.astype(float), smooth) > 0.5
    return ndi.gaussian_filter(m.astype(float), aa)


def largest(mask):
    lab, n = ndi.label(mask)
    if n == 0:
        return mask
    sizes = ndi.sum(mask, lab, range(1, n + 1))
    return lab == (np.argmax(sizes) + 1)


def near(core, radius):
    """1 on and near [core], fading to 0 at [radius] px: stray haze away
    from the emblem goes."""
    d = ndi.distance_transform_edt(~core)
    return 1 - smoothstep(radius * 0.45, radius, d)


def rounded_rect(h, w, box, r):
    x0, y0, x1, y1 = box
    m = np.zeros((h, w), np.uint8)
    cv2.rectangle(m, (x0 + r, y0), (x1 - r, y1), 1, -1)
    cv2.rectangle(m, (x0, y0 + r), (x1, y1 - r), 1, -1)
    for cx, cy in [(x0 + r, y0 + r), (x1 - r, y0 + r), (x0 + r, y1 - r), (x1 - r, y1 - r)]:
        cv2.circle(m, (cx, cy), r, 1, -1)
    return m.astype(bool)


def tile_emblem(src, inner_box, radius, emblem_jump, emblem_grow, degree, floor, lo, hi, near_px):
    """An emblem on a dark tile: the tile's inside is the background."""
    h, w, _ = src.shape
    inner = rounded_rect(h, w, inner_box, radius)
    rough = ndi.median_filter(src.mean(-1), size=61)
    emblem = ndi.binary_dilation((src.max(-1) - rough) > emblem_jump, iterations=emblem_grow)
    bg = fit_background(src, inner & ~emblem, degree=degree)
    keep = soft_mask(ndi.binary_erosion(inner, iterations=8), 2, 3)
    core = ndi.binary_opening(color_to_alpha(src, bg) > 0.45, iterations=1)
    return extract(src, bg, floor, lo, hi, keep=keep * near(core, near_px))


def shield():
    src = load("shield.webp")
    R, G, B = src[..., 0], src[..., 1], src[..., 2]
    # The violet edge is the shield's outline: a thin line brighter in red
    # and blue than in green.
    f = (R + B) / 2 - G
    edge = f - ndi.grey_opening(f, size=(15, 15))
    edge = ndi.binary_closing(edge > 8, structure=np.ones((3, 3)), iterations=3)
    lab, _ = ndi.label(ndi.binary_fill_holes(edge))
    h, w = G.shape
    body = lab == lab[h // 2, w // 2]
    bg = fit_background(src, ndi.distance_transform_edt(~body) > 280)
    return extract(src, bg, 0.012, 0.9, 1.0, solid=soft_mask(body, 4.0))


def hexagon():
    full = load("hex.jpg")
    src = full[590:1457, 40:906]  # the tile, without the status bar and sky
    h, w, _ = src.shape
    inner = rounded_rect(h, w, (14, 14, w - 15, h - 15), 70)
    rough = ndi.median_filter(src.mean(-1), size=61)
    emblem = ndi.binary_dilation((src.max(-1) - rough) > 45, iterations=55)
    bg = fit_background(src, inner & ~emblem)
    keep = soft_mask(ndi.binary_erosion(inner, iterations=6), 2, 3)
    plate = largest(ndi.binary_fill_holes(ndi.binary_closing(src.max(-1) > 150, iterations=4)))
    plate = ndi.binary_erosion(plate, iterations=3)
    return extract(src, bg, 0.05, 0.3, 0.7, solid=soft_mask(plate, 2), keep=keep * near(plate, 50))


def neon():
    src = load("neon.jpg")[325:905, 150:700]  # the rounded tile
    h, w, _ = src.shape
    return tile_emblem(src, (18, 22, w - 18, h - 14), 85, 40, 45, 4, 0.07, 0.3, 0.65, 42)


def halo():
    src = load("halo.jpg")
    h, w, _ = src.shape
    G = src[..., 1]
    # The ring: a circle fitted to its bright tube.
    ys, xs = np.nonzero(G > 200)
    r = np.hypot(xs - w / 2, ys - h / 2)
    x, y = xs[r > 300], ys[r > 300]
    A = np.c_[2 * x, 2 * y, np.ones_like(x)]
    c, *_ = np.linalg.lstsq(A, x * x + y * y, rcond=None)
    cx, cy = c[0], c[1]
    rad = np.sqrt(c[2] + cx * cx + cy * cy)
    yy, xx = np.mgrid[0:h, 0:w]
    rr = np.hypot(xx - cx, yy - cy)
    disc = np.clip(rad - rr + 0.5, 0, 1)
    caption = yy > 905  # "NyxonFX" under the ring
    bg = fit_background(src, (rr > rad + 110) & ~caption)
    return extract(src, bg, 0.03, 0.35, 0.7, solid=disc, keep=soft_mask(~caption, 1, 2))


def silver():
    src = load("silver.jpg")[70:580, 60:580]  # the tile
    h, w, _ = src.shape
    return tile_emblem(src, (46, 46, 455, 470), 60, 40, 30, 3, 0.04, 0.3, 0.6, 34)


def trim(rgba, thresh=6, pad=4):
    a = rgba[..., 3]
    ys, xs = np.nonzero(a > thresh)
    y0, y1 = max(ys.min() - pad, 0), min(ys.max() + pad + 1, a.shape[0])
    x0, x1 = max(xs.min() - pad, 0), min(xs.max() + pad + 1, a.shape[1])
    return rgba[y0:y1, x0:x1]


# ------------------------------------------------------------- the icons

# name: (alias, extractor, enclosing-circle diameter in dp, background
# gradient (start, center, end, centerY), monochrome brightness ramp)
ICONS = {
    "nx": ("IconNX", shield, 58, ("#FF30343A", "#FF22252A", "#FF131518", 0.4), (55, 140)),
    "hex": ("IconHex", hexagon, 60, ("#FF16286A", "#FF0B1745", "#FF040922", 0.45), (70, 170)),
    "neon": ("IconNeon", neon, 54, ("#FF383B41", "#FF26282D", "#FF151618", 0.42), (70, 160)),
    "halo": ("IconHalo", halo, 62, ("#FF2B2F34", "#FF1D2024", "#FF0F1114", 0.45), (70, 170)),
    "silver": ("IconSilver", silver, 54, ("#FF2A2C31", "#FF18191D", "#FF0A0B0D", 0.42), (40, 105)),
}

TITLES = {
    "nx": "the NX shield (main)",
    "hex": "NX hexagon",
    "neon": "NX neon",
    "halo": "NX halo",
    "silver": "NX silver",
}


def hex_color(s):
    v = int(s[1:], 16)
    return np.array([(v >> 16) & 255, (v >> 8) & 255, v & 255], np.float64)


GRADIENT_RADIUS_DP = 64


def background(px_per_dp, grad, size_dp=108):
    """The background layer as Android draws the radial gradient below."""
    start, center, end, cy = grad
    n = round(size_dp * px_per_dp)
    yy, xx = np.mgrid[0:n, 0:n] + 0.5
    d = np.hypot(xx - n * 0.5, yy - n * cy) / (GRADIENT_RADIUS_DP * px_per_dp)
    s, c, e = hex_color(start), hex_color(center), hex_color(end)
    t1 = np.clip(d / 0.5, 0, 1)[..., None]
    t2 = np.clip((d - 0.5) / 0.5, 0, 1)[..., None]
    rgb = np.where(d[..., None] < 0.5, s + (c - s) * t1, c + (e - c) * t2)
    return Image.fromarray(np.dstack([rgb, np.full((n, n), 255)]).round().astype(np.uint8))


def place(emblem, diameter_dp, px_per_dp, size_dp=108):
    """The emblem on the transparent 108 dp canvas, its enclosing circle
    [diameter_dp] across and centred."""
    a = np.asarray(emblem)[..., 3]
    pts = np.column_stack(np.nonzero(a > 128))[:, ::-1].astype(np.float32)
    (cx, cy), r = cv2.minEnclosingCircle(pts)
    n = round(size_dp * px_per_dp)
    s = diameter_dp * px_per_dp / (2 * r)
    w, h = emblem.size
    scaled = emblem.resize((max(1, round(w * s)), max(1, round(h * s))), Image.LANCZOS)
    canvas = Image.new("RGBA", (n, n), (0, 0, 0, 0))
    canvas.alpha_composite(scaled, (round(n / 2 - cx * s), round(n / 2 - cy * s)))
    return canvas


def monochrome(fg, ramp):
    """The themed icon's layer: the emblem's bright parts, white on alpha."""
    arr = np.asarray(fg).astype(np.float64)
    a = arr[..., 3] / 255
    lum = (0.2126 * arr[..., 0] + 0.7152 * arr[..., 1] + 0.0722 * arr[..., 2]) * a
    m = smoothstep(ramp[0], ramp[1], lum) * a
    out = np.zeros(arr.shape, np.uint8)
    out[..., :3] = 255
    out[..., 3] = (m * 255).round().astype(np.uint8)
    return Image.fromarray(out)


def mask_image(img, shape, inset=0.0, radius=0.22):
    """[img] in a rounded square or a circle, the corners transparent."""
    n = img.size[0]
    big = n * 4
    m = Image.new("L", (big, big), 0)
    d = ImageDraw.Draw(m)
    box = (inset * big, inset * big, big - inset * big - 1, big - inset * big - 1)
    if shape == "circle":
        d.ellipse(box, fill=255)
    else:
        d.rounded_rectangle(box, radius=radius * (box[2] - box[0]), fill=255)
    m = m.resize((n, n), Image.LANCZOS)
    out = img.copy()
    out.putalpha(Image.fromarray(np.minimum(np.asarray(img)[..., 3], np.asarray(m))))
    return out


def crop_center(img, size_dp, of_dp=108):
    n = img.size[0]
    k = n * size_dp / of_dp
    o = (n - k) / 2
    return img.crop((round(o), round(o), round(o + k), round(o + k)))


def composite(fg, grad, px):
    full = background(px, grad)
    full.alpha_composite(fg)
    return full


def tile(full, size, shape="square", region_dp=80, inset=2 / 48):
    """The legacy look: [region_dp] of the 108 dp icon in a rounded square
    (or circle) [size] px across, [inset] of it left clear."""
    img = crop_center(full, region_dp).resize((size, size), Image.LANCZOS)
    return mask_image(img, shape, inset=inset)


def write_xml(name, grad):
    start, center, end, cy = grad
    with open(os.path.join(RES, "drawable", f"nyx_icon_bg_{name}.xml"), "w") as f:
        f.write(
            f"""<?xml version="1.0" encoding="utf-8"?>
<!-- The background layer of {TITLES[name]} launcher icon: the dark colours of
     its artwork (tool/nyx/nyx_launcher_icons.py). -->
<shape xmlns:android="http://schemas.android.com/apk/res/android"
    android:shape="rectangle">
    <gradient
        android:type="radial"
        android:gradientRadius="{GRADIENT_RADIUS_DP}dp"
        android:centerX="0.5"
        android:centerY="{cy}"
        android:startColor="{start}"
        android:centerColor="{center}"
        android:endColor="{end}" />
</shape>
"""
        )
    for suffix in ("", "_round"):
        targets = [f"ic_launcher_{name}{suffix}"]
        if name == "nx":
            targets.append(f"ic_launcher{suffix}")
        for target in targets:
            with open(os.path.join(RES, "mipmap-anydpi-v26", f"{target}.xml"), "w") as f:
                f.write(
                    f"""<?xml version="1.0" encoding="utf-8"?>
<!-- NyxonFX's launcher icon: {TITLES[name]} (tool/nyx/nyx_launcher_icons.py). -->
<adaptive-icon xmlns:android="http://schemas.android.com/apk/res/android">
    <background android:drawable="@drawable/nyx_icon_bg_{name}" />
    <foreground android:drawable="@mipmap/ic_launcher_{name}_foreground" />
    <monochrome android:drawable="@drawable/ic_launcher_{name}_monochrome" />
</adaptive-icon>
"""
                )


def checker(n, cell=16):
    c = (np.indices((n, n)).sum(0) // cell) % 2
    g = np.where(c[..., None], 205, 160).astype(np.uint8).repeat(3, -1)
    return Image.fromarray(g).convert("RGBA")


def previews(name, emblem, fg_master, full_master, mono_master, out):
    # The emblem alone, on transparency, at most 1024 px.
    e = emblem.copy()
    e.thumbnail((1024, 1024), Image.LANCZOS)
    e.save(os.path.join(out, f"icon_{name}_transparent.png"))
    # A sheet: the layers and the launchers' shapes, 300 px each.
    s = 300
    cell = s + 40
    sheet = Image.new("RGBA", (cell * 6 + 20, cell + 10), (236, 239, 242, 255))
    fg = fg_master.resize((s, s), Image.LANCZOS)
    chk = checker(s)
    chk.alpha_composite(fg)
    visible = crop_center(full_master, 72).resize((s, s), Image.LANCZOS)
    mono = Image.new("RGBA", (s, s), (40, 44, 52, 255))
    mono_layer = crop_center(mono_master, 72).resize((s, s), Image.LANCZOS)
    tinted = Image.new("RGBA", (s, s), (200, 226, 255, 255))
    tinted.putalpha(mono_layer.getchannel("A"))
    mono.alpha_composite(tinted)
    shapes = [
        chk,  # the foreground layer on its 108 dp canvas
        mask_image(visible, "circle"),
        mask_image(visible, "square", radius=0.3),  # squircle-ish
        mask_image(visible, "square", radius=0.12),
        tile(full_master, s),  # legacy / picker
        mask_image(mono, "circle"),  # themed icon
    ]
    for i, img in enumerate(shapes):
        sheet.alpha_composite(img, (20 + i * cell, 20))
    sheet.convert("RGB").save(os.path.join(out, f"icon_{name}_adaptive.png"))


def main():
    p = argparse.ArgumentParser()
    p.add_argument("--preview", help="also write previews to this folder")
    p.add_argument("--only", nargs="*", help="only these icons")
    args = p.parse_args()
    if args.preview:
        os.makedirs(args.preview, exist_ok=True)
    for name, (alias, extractor, diameter, grad, ramp) in ICONS.items():
        if args.only and name not in args.only:
            continue
        print(name, alias)
        emblem = Image.fromarray(trim(extractor()))
        fg_master = place(emblem, diameter, MASTER)
        full_master = composite(fg_master, grad, MASTER)
        mono_master = monochrome(fg_master, ramp)
        write_xml(name, grad)
        mono_master.resize((432, 432), Image.LANCZOS).save(
            os.path.join(RES, "drawable-nodpi", f"ic_launcher_{name}_monochrome.png"),
            optimize=True,
        )
        prefixes = [f"ic_launcher_{name}"] + (["ic_launcher"] if name == "nx" else [])
        for folder, k in DENSITIES.items():
            d = os.path.join(RES, f"mipmap-{folder}")
            fg = fg_master.resize((round(108 * k),) * 2, Image.LANCZOS)
            sq = tile(full_master, round(48 * k))
            rd = tile(full_master, round(48 * k), "circle")
            fg.save(os.path.join(d, f"ic_launcher_{name}_foreground.webp"), quality=94, method=6)
            for pre in prefixes:
                sq.save(os.path.join(d, f"{pre}.webp"), quality=94, method=6)
                rd.save(os.path.join(d, f"{pre}_round.webp"), quality=94, method=6)
        tile(full_master, 256, inset=0).save(
            os.path.join(ASSETS, f"icon_{name}.webp"), quality=92, method=6
        )
        if name == "nx":
            crop_center(full_master, 84).resize((512, 512), Image.LANCZOS).convert("RGB").save(
                os.path.join(APP, "android", "app", "src", "main", "ic_launcher-playstore.png"),
                optimize=True,
            )
            desk = tile(full_master, 256, inset=8 / 256)
            desk.save(os.path.join(APP, "linux", "runner", "resources", "app_icon.png"), optimize=True)
            # Windows: every size Explorer and the taskbar use, the small
            # ones drawn from the tile and sharpened.
            sizes = [16, 20, 24, 32, 40, 48, 64, 128, 256]
            frames = []
            for n in sizes:
                im = desk.resize((n, n), Image.LANCZOS)
                if n <= 48:
                    im = im.filter(ImageFilter.UnsharpMask(radius=0.8, percent=70, threshold=1))
                frames.append(im)
            frames[-1].save(
                os.path.join(APP, "windows", "runner", "resources", "app_icon.ico"),
                sizes=[(n, n) for n in sizes],
                append_images=frames[:-1],
            )
        if args.preview:
            previews(name, emblem, fg_master, full_master, mono_master, args.preview)


if __name__ == "__main__":
    main()
