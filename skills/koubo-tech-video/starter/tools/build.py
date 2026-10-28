"""Build index.html from tools/template.tpl.

Usage (run from the project root):
    python3 tools/build.py                      # no burned-in captions (default)
    python3 tools/build.py --captions talk.srt  # optional: burn the SRT in as captions

Captions are off by default: most creators add their own subtitles in their editor.
"""
import html
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
FIX = {}  # optional typo fixes for caption text, e.g. {'混的不行': '混得不行'}


def ts(s):
    h, m, rest = s.strip().replace(',', '.').split(':')
    return int(h) * 3600 + int(m) * 60 + float(rest)


def captions(srt_path):
    cues = []
    for block in re.split(r'\n\s*\n', Path(srt_path).read_text(encoding='utf-8').strip()):
        lines = block.strip().splitlines()
        if len(lines) < 3 or '-->' not in lines[1]:
            continue
        a, b = (ts(x) for x in lines[1].split('-->'))
        text = ''.join(lines[2:]).strip()
        for k, v in FIX.items():
            text = text.replace(k, v)
        cues.append([a, b, text])
    cues.sort()
    for i in range(len(cues) - 1):
        if 0 < cues[i + 1][0] - cues[i][1] < 0.25:
            cues[i][1] = cues[i + 1][0]
    out = []
    for i, (a, b, text) in enumerate(cues):
        t = html.escape(text)
        t = re.sub(r'([0-9][0-9,.]*\s*(?:%|亿|万|号|月|/4)?)', r'<em>\1</em>', t)
        out.append(f'<div id="cap{i}" class="clip cap" data-start="{a:.3f}" data-duration="{b - a:.3f}" data-track-index="6"><span class="t">{t}</span></div>')
    return out


src = (ROOT / 'tools' / 'template.tpl').read_text(encoding='utf-8')
caps = []
if '--captions' in sys.argv:
    caps = captions(sys.argv[sys.argv.index('--captions') + 1])
(ROOT / 'index.html').write_text(src.replace('<!--CAPTIONS-->', '\n  '.join(caps)), encoding='utf-8')
print('index.html written,', len(caps), 'captions')
