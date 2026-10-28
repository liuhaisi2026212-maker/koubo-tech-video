"""Build index.html from tools/frame.tpl + tools/scenes/ (see assemble.py).

Usage (run from the project root):
    python3 tools/build.py                      # no burned-in captions (default)
    python3 tools/build.py --captions talk.srt  # optional: burn the SRT in as captions

Captions are off by default: most creators add their own subtitles in their editor.

Word cues: wherever the template says @{name}, @{name+0.2} or @{name.end-0.1}, the time comes from
cues.json (made by tools/cues.py from the talk's per-character times). Plain numbers still work.
"""
import html
import json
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


CUE = re.compile(r'@\{([^}]+)\}')
TERM = re.compile(r'\s*([+-]?)\s*([A-Za-z_]\w*(?:\.end)?|[0-9]*\.?[0-9]+)\s*')


def fill_cues(text):
    """@{name}, @{name.end+0.1}, @{next-name} (a duration): sums of cue times and plain numbers."""
    exprs = CUE.findall(text)
    if not exprs:
        return text, 0
    path = ROOT / 'cues.json'
    if not path.exists():
        sys.exit('template uses @{...} word cues but cues.json is missing: run python3 tools/cues.py first')
    cues = json.loads(path.read_text(encoding='utf-8'))

    def value(m):
        expr, total, pos = m.group(1), 0.0, 0
        while pos < len(expr):
            term = TERM.match(expr, pos)
            if not term or term.end() == pos:
                sys.exit(f'cannot read word cue @{{{expr}}}')
            sign, item = term.groups()
            if item[0].isdigit() or item[0] == '.':
                amount = float(item)
            else:
                name, _, edge = item.partition('.')
                if name not in cues:
                    sys.exit(f'cues.json has no cue named {name} (in @{{{expr}}})')
                amount = cues[name]['end' if edge else 'start']
            total += -amount if sign == '-' else amount
            pos = term.end()
        return f'{total:.3f}'
    return CUE.sub(value, text), len(exprs)


sys.path.insert(0, str(ROOT / 'tools'))
from assemble import assemble
src = assemble(ROOT)
src, cue_count = fill_cues(src)
caps = []
if '--captions' in sys.argv:
    caps = captions(sys.argv[sys.argv.index('--captions') + 1])
(ROOT / 'index.html').write_text(src.replace('<!--CAPTIONS-->', '\n  '.join(caps)), encoding='utf-8')
print('index.html written,', len(caps), 'captions,', cue_count, 'word cues')
