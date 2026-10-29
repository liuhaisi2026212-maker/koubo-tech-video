"""Build the texture atlases for the 3D walls (8x8 cells of 320x180).

Usage (project root): python3 tools/build_atlas.py <photo dir> <logo dir>
Writes assets/img/atlas-wall.jpg (cell 0 = the news page, last cell = a chip) and assets/img/atlas-logo.png (cell 0 = Microsoft).
"""
import subprocess
import sys
from pathlib import Path
from PIL import Image, ImageDraw, ImageOps

ROOT = Path(__file__).resolve().parent.parent
IMG = ROOT / 'assets' / 'img'
CW, CH, N = 320, 180, 8


def cover(im, w, h):
    return ImageOps.fit(im.convert('RGB'), (w, h), Image.LANCZOS)


def chip_cell():
    c = Image.new('RGB', (CW, CH), (8, 12, 24))
    d = ImageDraw.Draw(c)
    d.rounded_rectangle((95, 25, 225, 155), 10, fill=(18, 24, 40), outline=(120, 160, 255), width=4)
    for i in range(6):
        for j in range(6):
            d.rectangle((112 + i * 17, 42 + j * 17, 124 + i * 17, 54 + j * 17), fill=(60 + (i * 7 + j * 13) % 5 * 30, 120, 255))
    for k in range(7):
        x = 105 + k * 17
        d.rectangle((x, 12, x + 6, 25), fill=(210, 180, 110)); d.rectangle((x, 155, x + 6, 168), fill=(210, 180, 110))
    return c


def wall(photo_dir):
    cells = [cover(Image.open(IMG / 'news-crop.png'), CW, CH)]
    photos = sorted(p for p in Path(photo_dir).glob('*') if p.suffix.lower() in ('.jpg', '.jpeg', '.png'))
    photos += [IMG / f for f in ('01.jpg', '02.jpg', '03.jpg', '04.jpg', 'taishang.png')]
    for p in photos:
        try:
            im = Image.open(p)
        except Exception:
            continue
        cells.append(cover(im, CW, CH))
        w, h = im.size  # a second, tighter crop of the same photo for variety
        cells.append(cover(im.crop((w // 4, h // 4, w * 3 // 4, h * 3 // 4)), CW, CH))
    # stills of the presenter, cropped to 16:9 around the face
    tmp = ROOT / 'work' / 'frames'
    tmp.mkdir(parents=True, exist_ok=True)
    subprocess.run(['ffmpeg', '-v', 'error', '-y', '-i', str(ROOT / 'assets' / 'host.mp4'), '-vf', 'fps=1/5,crop=1080:608:0:300', str(tmp / 'f%02d.jpg')], check=True)
    frames = sorted(tmp.glob('f*.jpg'))
    out, fi = [], 0
    while len(cells) + len(out) < N * N - 1 and (frames or photos):
        if frames and len(out) % 2 == 0:
            out.append(cover(Image.open(frames[fi % len(frames)]), CW, CH)); fi += 1
        else:
            out.append(cells[1 + len(out) % (len(cells) - 1)])
    cells = (cells + out)[:N * N - 1] + [chip_cell()]
    atlas = Image.new('RGB', (CW * N, CH * N))
    for i, c in enumerate(cells):
        atlas.paste(c, ((i % N) * CW, (i // N) * CH))
    atlas.save(IMG / 'atlas-wall.jpg', quality=88)
    print('atlas-wall', len(cells), 'cells')


def logos(logo_dir):
    files = sorted(p for p in Path(logo_dir).glob('*.png'))
    files.sort(key=lambda p: 0 if p.name.lower().startswith('microsoft') else 1)
    atlas = Image.new('RGBA', (CW * N, CH * N), (0, 0, 0, 0))
    for i in range(N * N):
        p = files[i % len(files)]
        card = Image.new('RGBA', (CW, CH), (0, 0, 0, 0))
        ImageDraw.Draw(card).rounded_rectangle((6, 6, CW - 6, CH - 6), 18, fill=(244, 244, 242, 255))
        lg = Image.open(p).convert('RGBA')
        lg.thumbnail((230, 100), Image.LANCZOS)
        card.alpha_composite(lg, ((CW - lg.width) // 2, (CH - lg.height) // 2))
        atlas.paste(card, ((i % N) * CW, (i // N) * CH))
    atlas.save(IMG / 'atlas-logo.png')
    print('atlas-logo', len(files), 'logos')


wall(sys.argv[1])
logos(sys.argv[2])
