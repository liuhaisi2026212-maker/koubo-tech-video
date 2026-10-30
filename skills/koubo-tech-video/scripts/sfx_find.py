"""Find and download foley sound effects with a clear licence, no account needed.

Searches Openverse (which indexes Freesound, Wikimedia and others) for CC0 and CC BY audio,
prints candidates, and downloads the ones you pick into <project>/assets/sfx/, recording the
source, author and licence in <project>/assets/sfx/SOURCES.md.

Usage:
    python3 sfx_find.py search "paper slap"                 # list candidates (id, licence, seconds, title)
    python3 sfx_find.py get <project-dir> <id> <name>       # download one candidate as assets/sfx/<name>.mp3

Search with the real sound source, not a vague word: "paper slap", "rubber stamp", "marker pen
writing", "card deal", "tape rip". Listen in the film before keeping a sound.
"""
import json
import sys
import time
import urllib.parse
import urllib.request
from pathlib import Path

API = 'https://api.openverse.org/v1/audio/'


def fetch(url, tries=4):
    for i in range(tries):
        try:
            req = urllib.request.Request(url, headers={'User-Agent': 'koubo-tech-video sfx_find'})
            with urllib.request.urlopen(req, timeout=40) as r:
                return r.read()
        except Exception as e:  # Openverse rate-limits bursts; wait and retry
            if i == tries - 1:
                raise SystemExit(f'request failed: {e}')
            time.sleep(3 * (i + 1))


def search(q, n=10):
    url = API + '?' + urllib.parse.urlencode({'q': q, 'license': 'cc0,by', 'page_size': n})
    data = json.loads(fetch(url))
    rows = []
    for r in data.get('results', []):
        dur = (r.get('duration') or 0) / 1000
        rows.append(r)
        print(f"{r['id']}  {r['license']:<4} {dur:5.1f}s  {r['source']:<16} {r['title'][:60]}")
    if not rows:
        print('no results; try another wording')
    return rows


def get(project, rid, name):
    r = json.loads(fetch(API + rid + '/'))
    out = Path(project) / 'assets' / 'sfx'
    out.mkdir(parents=True, exist_ok=True)
    dest = out / f'{name}.mp3'
    dest.write_bytes(fetch(r['url']))
    credit = f"- `{dest.name}`: {r['title']} — {r.get('creator') or 'unknown'} · {r['license'].upper()} {r.get('license_version') or ''} · {r.get('foreign_landing_url') or r['url']}\n"
    src = out / 'SOURCES.md'
    if not src.exists():
        src.write_text('# 音效来源\n\nCC BY 的要在发布说明里署名作者。\n\n', encoding='utf-8')
    with src.open('a', encoding='utf-8') as f:
        f.write(credit)
    print('saved', dest, '|', r['license'], '|', r.get('creator'))


if __name__ == '__main__':
    if len(sys.argv) >= 3 and sys.argv[1] == 'search':
        search(' '.join(sys.argv[2:]))
    elif len(sys.argv) == 5 and sys.argv[1] == 'get':
        get(sys.argv[2], sys.argv[3], sys.argv[4])
    else:
        sys.exit(__doc__)
