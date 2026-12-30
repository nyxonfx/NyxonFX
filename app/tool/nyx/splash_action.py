"""The launch splash's artwork (NyxActionSplash): cleans the user's
artwork (632 x 1355, cropped from a phone screenshot) and ships it twice
the size as assets/nyx/splash/splash_action.webp.

  python3 tool/nyx/splash_action.py <splash_ref_crop.png> [out dir]

Cleaning: the screenshot's rounded frame at the edges and top corners is
blended into the background, every edge runs into the background color
(so it can be letterboxed on any screen), and the progress bar is cut
out (the app draws its own, live, at the same place). Then 2x Lanczos, a
mild unsharp mask, WebP quality 90.
"""
import sys

from PIL import Image, ImageFilter
import numpy as np

src = Image.open(sys.argv[1]).convert('RGB')
out_dir = sys.argv[2] if len(sys.argv) > 2 else 'assets/nyx/splash'

a = np.asarray(src).astype(np.float32)
H, W, _ = a.shape
# per-row background: median of a clean band near the left edge (cols 8..24)
rowbg = np.median(a[:, 8:24, :], axis=1)            # (H,3)
rowbg[:60] = np.median(a[:60, 40:120, :], axis=1)
# smooth it vertically
k = 41
pad = np.pad(rowbg, ((k//2, k//2), (0, 0)), mode='edge')
rowbg = np.stack([np.convolve(pad[:, c], np.ones(k)/k, mode='valid') for c in range(3)], 1)
bgimg = np.repeat(rowbg[:, None, :], W, axis=1)
# frame: blend the outer columns/rows and top corners towards the bg
yy, xx = np.mgrid[0:H, 0:W].astype(np.float32)
def ramp(d, a0, a1):  # 1 at d<=a0 (replace), 0 at d>=a1 (keep)
    return np.clip((a1 - d) / (a1 - a0), 0, 1)
m = np.maximum(ramp(xx, 4, 14), ramp(W - 1 - xx, 6, 16))
m = np.maximum(m, ramp(yy, 3, 12))
m = np.maximum(m, ramp(H - 1 - yy, 3, 12))
# top corners: 40px rounded frame
for cx in (0, W - 1):
    d = np.hypot(xx - cx, yy)
    m = np.maximum(m, ramp(d, 46, 60) * (yy < 60))
# progress bar (drawn live): x 50..582, y 1258..1310 with soft edge
def box(x0, y0, x1, y1, f):
    dx = np.maximum(np.maximum(x0 - xx, xx - x1), 0)
    dy = np.maximum(np.maximum(y0 - yy, yy - y1), 0)
    return ramp(np.hypot(dx, dy), 0, f)
m = np.maximum(m, box(56, 1264, 574, 1303, 12))
out = a * (1 - m[..., None]) + bgimg * m[..., None]
img = Image.fromarray(np.clip(out, 0, 255).astype(np.uint8))
big = img.resize((W * 2, H * 2), Image.LANCZOS)
big = big.filter(ImageFilter.UnsharpMask(radius=1.4, percent=55, threshold=2))
big.save(f'{out_dir}/splash_action.webp', 'WEBP', quality=90, method=6)
print('background, top and bottom:', rowbg[0], rowbg[-1])
