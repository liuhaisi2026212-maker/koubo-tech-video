"""Timing report: does every animation land on the word it waits for, inside its own scene?

Usage (project root, after tools/cues.py):  python3 tools/timing.py
Prints one row per cue (the word, when it is spoken, how many animations wait for it and how far
after the word they start), then the problems. Exit code 1 when something is wrong.

Checks
  - scene cues s1, s2, ... are spoken in order and each scene lasts at least 2 seconds;
  - a scene's own cues (s7a, s7b, ...) are spoken inside that scene;
  - no animation starts more than 0.6 s before its word or more than 1.6 s after it;
  - no animation of a scene starts after the next scene has begun.
"""
import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
cues = json.loads((ROOT / 'cues.json').read_text(encoding='utf-8'))
sys.path.insert(0, str(ROOT / 'tools'))
from assemble import assemble
tpl = assemble(ROOT)
TERM = re.compile(r'([+-]?)\s*([A-Za-z_]\w*(?:\.end)?|[0-9]*\.?[0-9]+)')

uses = {}      # cue -> list of offsets (animation time - word time)
problems = []
for expr in re.findall(r'@\{([^}]+)\}', tpl):
    terms = TERM.findall(expr.replace(' ', ''))
    names = [(s, n) for s, n in terms if not n[0].isdigit() and n[0] != '.']
    if len(names) != 1 or names[0][0] == '-':
        continue  # durations such as @{s8-s7} are checked through the scene order
    name = names[0][1].split('.')[0]
    if name not in cues:
        problems.append(f'@{{{expr}}}: no cue named {name}')
        continue
    off = sum((-1 if s == '-' else 1) * float(n) for s, n in terms if n[0].isdigit() or n[0] == '.')
    if '.end' in names[0][1]:
        off += cues[name]['end'] - cues[name]['start']
    uses.setdefault(name, []).append(off)

scenes = sorted([k for k in cues if re.fullmatch(r's\d+', k)], key=lambda k: int(k[1:]))
starts = [cues[k]['start'] for k in scenes]
for a, b, ta, tb in zip(scenes, scenes[1:], starts, starts[1:]):
    if tb - ta < 2:
        problems.append(f'{a} → {b}: scene lasts {tb - ta:.2f}s (cues out of order or too close)')
bounds = {k: (starts[i], starts[i + 1] if i + 1 < len(starts) else 1e9) for i, k in enumerate(scenes)}
for name, cue in cues.items():
    m = re.fullmatch(r'(s\d+)[a-z]', name)
    if m and m.group(1) in bounds:
        lo, hi = bounds[m.group(1)]
        if not lo - 0.6 <= cue['start'] < hi:
            problems.append(f'{name} “{cue["text"]}” is spoken at {cue["start"]:.2f}s, outside scene {m.group(1)} ({lo:.2f}–{hi:.2f}s)')
    for off in uses.get(name, []):
        t = cue['start'] + off
        if off < -0.6 or off > 1.6:
            problems.append(f'{name}: an animation starts {off:+.2f}s from its word (keep it within -0.6…+1.6s)')
        if m and m.group(1) in bounds and t >= bounds[m.group(1)][1] + 0.05:
            problems.append(f'{name}: an animation at {t:.2f}s starts after the next scene began')

print(f'{"cue":<6} {"time":>7}  {"anims":>5}  {"after word":>12}  phrase')
for name, cue in sorted(cues.items(), key=lambda kv: kv[1]['start']):
    offs = uses.get(name, [])
    span = f'{min(offs):+.2f}…{max(offs):+.2f}' if offs else '—'
    print(f'{name:<6} {cue["start"]:7.2f}  {len(offs):5d}  {span:>12}  {cue["text"]}')
unused = [k for k in cues if k not in uses and not re.fullmatch(r's\d+', k)]
if unused:
    print('\nunused cues:', ', '.join(unused))
for p in problems:
    print('✗', p)
print(f'\ntiming: {sum(len(v) for v in uses.values())} animations on {len(uses)} cues, {len(problems)} problems')
sys.exit(1 if problems else 0)
