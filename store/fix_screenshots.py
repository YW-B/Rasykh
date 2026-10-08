"""Make phone screenshots acceptable to Google Play.

Play rejects images whose long side is more than 2x the short side.
Modern phones (e.g. S23 Ultra, 1440x3088) are taller than that, so this
trims the status bar and gesture bar equally to reach exactly 2:1.

Usage:
    python store/fix_screenshots.py [input_folder]
input_folder defaults to store/screenshots. Results go to a
"Play Store" folder inside it. Square images (logos) are skipped.
"""
import pathlib
import sys
from PIL import Image

src = pathlib.Path(sys.argv[1]) if len(sys.argv) > 1 else pathlib.Path(__file__).parent / 'screenshots'
out = src / 'Play Store'
out.mkdir(parents=True, exist_ok=True)

for i, p in enumerate(sorted(f for f in src.iterdir() if f.is_file()), 1):
    if p.suffix.lower() not in ('.png', '.jpg', '.jpeg'):
        continue
    im = Image.open(p).convert('RGB')
    w, h = im.size
    if w == h:
        print(f'skipped (square): {p.name}')
        continue
    short, long_ = min(w, h), max(w, h)
    if long_ > 2 * short:
        excess = long_ - 2 * short
        if h > w:
            im = im.crop((0, excess // 2, w, h - (excess - excess // 2)))
        else:
            im = im.crop((excess // 2, 0, w - (excess - excess // 2), h))
    name = f'{i:02d}_{p.stem}.png'
    im.save(out / name)
    print(f'{p.name}: {w}x{h} -> {im.size[0]}x{im.size[1]}')
