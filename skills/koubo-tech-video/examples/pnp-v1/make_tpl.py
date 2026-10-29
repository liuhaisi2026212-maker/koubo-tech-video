"""Put the P=NP film's template together from src/ plus the shared scripts of the Microsoft v14 template.

Usage:
    python3 make_tpl.py [path/to/microsoft-v14/template.tpl] [out.tpl]

src/style.css   page-specific CSS (added to the shared CSS)
src/body.html   the composition: presenter frame, scenes, HUD
src/main.js     the GSAP timeline (word cues @{...} are filled by tools/build.py)
src/three_*.js  the Three.js room, galaxy, dominoes and particle bursts
"""
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
SRC = HERE / 'src'
REG = Path(sys.argv[1]) if len(sys.argv) > 1 else HERE.parent / 'microsoft-v14' / 'template.tpl'
OUT = Path(sys.argv[2]) if len(sys.argv) > 2 else HERE / 'template.tpl'

L = REG.read_text(encoding='utf-8').split('\n')
# shared parts of the v14 template: CSS head (1-206), EK ease (433-953), motion blur (1314-1955)
head = '\n'.join(L[0:206]).replace('微软主动离职', 'P 等于 NP 吗').replace('</style>', (SRC / 'style.css').read_text(encoding='utf-8') + '</style>')
reg = '\n'.join(L[432:953]) + '\n' + '\n'.join(L[1313:1955])
main = (SRC / 'main.js').read_text(encoding='utf-8').replace("const CH=[[0,", "window.__gold={on:@{prize+0.1},off:@{world}};\n  const CH=[[0,", 1)
parts = [head, (SRC / 'body.html').read_text(encoding='utf-8'), reg, main,
         (SRC / 'three_head.js').read_text(encoding='utf-8'), (SRC / 'three_tail.js').read_text(encoding='utf-8')]
OUT.write_text('\n'.join(parts), encoding='utf-8')
print('written', OUT)
