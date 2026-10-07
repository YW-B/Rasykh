"""Make S23 Ultra screenshots acceptable to Google Play.

Play rejects images whose long side is more than 2x the short side.
The S23 Ultra shoots 1440x3088 (2.14:1), so this trims the status bar
and gesture bar equally to reach 1440x2880 (2:1).

Usage: put the screenshots in store/screenshots/, then run
    python store/fix_screenshots.py
Results are written to store/screenshots/play/.
"""
import pathlib
from PIL import Image

here = pathlib.Path(__file__).parent / 'screenshots'
out = here / 'play'
out.mkdir(parents=True, exist_ok=True)

for p in sorted(here.glob('*')):
    if p.suffix.lower() not in ('.png', '.jpg', '.jpeg'):
        continue
    im = Image.open(p).convert('RGB')
    w, h = im.size
    short, long_ = min(w, h), max(w, h)
    if long_ > 2 * short:
        excess = long_ - 2 * short
        if h > w:
            im = im.crop((0, excess // 2, w, h - (excess - excess // 2)))
        else:
            im = im.crop((excess // 2, 0, w - (excess - excess // 2), h))
    im.save(out / (p.stem + '.png'))
    print(f'{p.name}: {w}x{h} -> {im.size[0]}x{im.size[1]}')
