"""Package check: required files, version consistency, links, no local paths or private emails."""
from pathlib import Path
import json
import re
import sys

ROOT = Path(__file__).resolve().parent.parent
SKILL = ROOT / 'skills' / 'koubo-tech-video'
errors = []

for rel in ['README.md', 'LICENSE', 'LICENSE-CODE', 'THIRD-PARTY-NOTICES.md', 'AGENTS.md', 'CLAUDE.md',
            'docs/install-guide.md', 'docs/validation.md', '.claude-plugin/plugin.json', '.claude-plugin/marketplace.json',
            'skills/koubo-tech-video/SKILL.md', 'skills/koubo-tech-video/starter/tools/frame.tpl', 'skills/koubo-tech-video/starter/tools/scenes.txt', 'skills/koubo-tech-video/starter/tools/assemble.py', 'skills/koubo-tech-video/starter/cues.txt',
            'skills/koubo-tech-video/starter/tools/build.py', 'skills/koubo-tech-video/scripts/setup.sh',
            'skills/koubo-tech-video/scripts/prepare_media.sh', 'skills/koubo-tech-video/scripts/qc.sh',
            'skills/koubo-tech-video/scripts/patch_segment.py', 'skills/koubo-tech-video/scripts/censor_helper.py',
            'skills/koubo-tech-video/references/kinetic-mg-and-patch.md']:
    if not (ROOT / rel).is_file():
        errors.append(f'missing file: {rel}')

plugin = json.loads((ROOT / '.claude-plugin/plugin.json').read_text(encoding='utf-8'))
market = json.loads((ROOT / '.claude-plugin/marketplace.json').read_text(encoding='utf-8'))
version = plugin['version']
if market['plugins'][0]['version'] != version or market['plugins'][0]['name'] != plugin['name']:
    errors.append('plugin.json and marketplace.json disagree on name/version')
if f'当前版本 **{version}**' not in (ROOT / 'README.md').read_text(encoding='utf-8'):
    errors.append(f'README version line is not {version}')
if not (ROOT / 'docs/validation.md').read_text(encoding='utf-8').startswith(f'# {version} '):
    errors.append(f'docs/validation.md does not start with {version}')

head = (SKILL / 'SKILL.md').read_text(encoding='utf-8')
if not head.startswith('---\n') or 'name: koubo-tech-video\n' not in head.split('---\n', 2)[1]:
    errors.append('SKILL.md front matter missing name')

for path in ROOT.rglob('*'):
    if '.git' in path.parts or not path.is_file() or path.suffix not in {'.md', '.py', '.sh', '.mjs', '.tpl', '.json', '.yml'}:
        continue
    text = path.read_text(encoding='utf-8')
    rel = path.relative_to(ROOT)
    if rel.as_posix() != 'scripts/check_package.py' and re.search(r'/Users/|C:\\\\Users|@gmail\.com', text):
        errors.append(f'local path or private email in {rel}')
    if path.suffix == '.md':
        for target in re.findall(r'\]\(([^)]+)\)', text):
            if '://' in target or target.startswith('#'):
                continue
            if not (path.parent / target.split('#')[0]).exists():
                errors.append(f'broken link: {rel} -> {target}')
        for target in re.findall(r'src="([^"]+)"', text):
            if '://' not in target and not (path.parent / target).exists():
                errors.append(f'broken image: {rel} -> {target}')

if errors:
    print('\n'.join(errors))
    sys.exit(1)
print(f'package check passed (version {version})')
