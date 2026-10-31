# Writes the opening wall into index.html (between the WALL markers).
# Every tile is a flip card: front = a code card, back = a web clip / still.
# Videos must be static markup, the renderer ignores <video> made at runtime.
import re, pathlib, math

root = pathlib.Path(__file__).resolve().parent
html_p = root / "index.html"

COLS, ROWS, W, H, G = 13, 9, 160, 120, 6          # 13 cols, offset half a cell so one card sits dead centre
HOT = {(3, 2): ("BV16MJY6yEKq", 4.6, 115), (9, 2): ("BV186pc65E68", 5.9, 78),
       (3, 6): ("BV1b9ad6xEnD", 2.5, 72), (9, 6): ("BV12Zhm6oE6m", 2.6, 49)}
CENTRE = (6, 4)
# most dynamic window of each clip (scene-score scan), clamped so 3.4 s fits in the 12 s clip
CLIPS = [("BV18ta86EEHb", 1.6), ("BV1Cvaz6eEP4", 5.2), ("BV1SDaJ6QE3P", 6.0), ("BV1C5np69E2V", 5.2),
         ("BV16MJY6yEKq", 2.0), ("BV186pc65E68", 3.0), ("BV1Tsps6kE6z", 2.4), ("BV1KChX6kEmE", 1.0),
         ("BV1EBhb6ZEfc", 0.4), ("BV12fp869EXm", 3.4), ("BV1vQpi6XE2z", 5.0), ("BV1VMng6gEdr", 2.8),
         ("BV12Zhm6oE6m", 2.6), ("BV1TdpT6tEzf", 5.0), ("BV1b9ad6xEnD", 0.5)]

def cell(c, r):
    return c * W - W // 2 + G, r * H + G, W - 2 * G, H - 2 * G

vid_n = 0
def video(bv, ms, track):
    global vid_n; vid_n += 1
    return (f'<video id="wv{vid_n}" class="clip" src="assets/web/clean/{bv}.mp4" muted playsinline data-start="0" '
            f'data-duration="3.4" data-media-start="{ms}" data-track-index="{track}"></video>')

cells = [(c, r) for r in range(ROWS) for c in range(COLS) if (c, r) not in HOT]
dist = lambda cr: math.hypot((cr[0] - CENTRE[0]) * W, (cr[1] - CENTRE[1]) * H) / H
by_dist = sorted(cells, key=dist)
vid_at = {cr: CLIPS[i] for i, cr in enumerate(by_dist[:len(CLIPS)])}

out, k = [], 0
for cr in cells:
    l, t, w, h = cell(*cr)
    if cr in vid_at:
        back = video(*vid_at[cr], 4)
    else:
        k = k % 30 + 1
        back = f'<img src="assets/web/tiles/t{(k * 7) % 30 + 1:02d}.jpg">'
    out.append(f'<div class="tile" data-d="{dist(cr):.2f}" style="left:{l}px;top:{t}px;width:{w}px;height:{h}px">'
               f'<div class="bk">{back}</div><div class="fr"></div></div>')
out.append("</div>")
for (c, r), (bv, ms, v) in HOT.items():
    l, t, w, h = cell(c, r)
    out.append(f'<div class="tile hot" data-c="{c}" data-r="{r}" data-v="{v}" data-d="{dist((c, r)):.2f}" '
               f'style="left:{l}px;top:{t}px;width:{w}px;height:{h}px"><div class="bk">{video(bv, ms, 5)}</div><div class="fr"></div></div>')

block = '<div id="wall"><div id="tiles">\n' + "\n".join(out) + "\n</div>\n"
src = html_p.read_text()
src = re.sub(r'<div id="wall"><div id="tiles">.*?</div>\n(?=\n  <div id="hostwrap">)', lambda m: block, src, flags=re.S)
html_p.write_text(src)
print(len(cells), "tiles,", len(vid_at), "video tiles")
