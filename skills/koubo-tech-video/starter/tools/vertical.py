"""Make a 9:16 version of the built film (experimental).

Usage (project root, after tools/build.py):  python3 tools/vertical.py
Writes vertical/index.html (assets are linked, not copied). Render it from that folder:
    cd vertical && hyperframes render -f 60 -q high -o ../renders/<name>-竖屏.mp4

Layout: the whole 16:9 picture (graphics, dock, chapter bar) is scaled to the phone width and sits in the
upper part; the presenter stays in one large frame below it for the whole film, so on a phone he is
always big. The small circular avatar is not used here: below the graphics there is room for the
full frame, and a circle on top of a phone-width picture would be too small to read.
"""
import os
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
src = (ROOT / 'index.html').read_text(encoding='utf-8')

# 1. cut the presenter out of the 16:9 picture
start = src.index('<div id="hostwrap">')
depth, i = 0, start
while True:
    o, c = src.find('<div', i), src.find('</div>', i)
    if o != -1 and o < c:
        depth, i = depth + 1, o + 4
    else:
        depth, i = depth - 1, c + 6
        if depth == 0:
            break
host = src[start:i]
src = src[:start] + src[i:]

# 2. canvas becomes 1080x1920; the 16:9 picture is scaled into the top part
src = src.replace('content="width=1920, height=1080"', 'content="width=1080, height=1920"')
src = src.replace('data-width="1920" data-height="1080"', 'data-width="1080" data-height="1920"')
root_open = re.search(r'<div id="root"[^>]*>', src)
root_close = src.rindex('</div>', 0, src.index('<script>\n(function(){'))
inner = src[root_open.end():root_close]
stage = ('<div id="vstage" style="position:absolute;left:0;top:150px;width:1920px;height:1080px;'
         'transform:scale(0.5625);transform-origin:0 0;overflow:hidden;">' + inner + '</div>\n'
         '  <div id="vbg" style="position:absolute;left:0;top:758px;width:1080px;height:1162px;'
         'background:linear-gradient(180deg,#0D1430,#070A16);"></div>\n  ' + host + '\n')
src = src[:root_open.end()] + stage + src[root_close:]

# 3. the presenter: one big frame under the picture in every scene
big = '{x:225,y:782,scale:0.586,opacity:1,rotationY:0,zIndex:3}'
src = re.sub(r'const H=\{.*?\};', 'const H={full:%s, stage:%s, big:%s, right:%s, left:%s, pip:%s};' % ((big,) * 6), src, count=1)
src = src.replace("if(m==='pip' && hostMode!=='pip')", "if(false)").replace("else if(m!=='pip' && hostMode==='pip')", "else if(false)")
src = re.sub(r"gsap\.set\('#hostwrap',\{\.\.\.H\.stage,x:-?\d+,", "gsap.set('#hostwrap',{...H.stage,", src)

out = ROOT / 'vertical'
out.mkdir(exist_ok=True)
(out / 'index.html').write_text(src, encoding='utf-8')
link = out / 'assets'
if not link.exists():
    os.symlink(os.path.relpath(ROOT / 'assets', out), link)
print('vertical/index.html written')
