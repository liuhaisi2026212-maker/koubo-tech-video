"""Put the film together: tools/frame.tpl (shared system) + the scenes listed in tools/scenes.txt.

Each scene file in tools/scenes/ has up to three parts:
    <!-- html -->   its <section> (what is on screen)
    <!-- js -->     its GSAP lines (when things move); starts with CHAP(...), MODE(...), SWEEP(...)
    <!-- three -->  optional Three.js code; it ends with HF.push(t => ...) to draw itself
Projects made before scenes were split keep a single tools/template.tpl; that still works.
"""
import re
from pathlib import Path

PART = re.compile(r'<!-- (html|js|three) -->\n')


def scene_parts(path):
    text = path.read_text(encoding='utf-8')
    pieces = PART.split(text)
    parts = {'html': '', 'js': '', 'three': ''}
    for kind, body in zip(pieces[1::2], pieces[2::2]):
        parts[kind] = body.rstrip() + '\n'
    if not parts['html'] or not parts['js']:
        raise SystemExit(f'{path.name}: needs an <!-- html --> part and a <!-- js --> part')
    return parts


def assemble(root):
    tools = Path(root) / 'tools'
    frame = tools / 'frame.tpl'
    if not frame.exists():
        return (tools / 'template.tpl').read_text(encoding='utf-8')
    names = [line.split('#')[0].strip() for line in (tools / 'scenes.txt').read_text(encoding='utf-8').splitlines()]
    names = [n for n in names if n]
    scenes = []
    for n in names:
        p = tools / 'scenes' / n
        if not p.exists():
            raise SystemExit(f'scenes.txt lists {n}, but tools/scenes/{n} does not exist')
        scenes.append(scene_parts(p))
    text = frame.read_text(encoding='utf-8')
    for key, kind in [('<!--SCENE_HTML-->', 'html'), ('<!--SCENE_JS-->', 'js'), ('<!--SCENE_THREE-->', 'three')]:
        text = text.replace(key, '\n'.join(s[kind] for s in scenes if s[kind]))
    return text
