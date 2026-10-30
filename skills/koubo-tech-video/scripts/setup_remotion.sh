#!/usr/bin/env bash
# Add a Remotion side project to a video project, for shots that Remotion does better
# (most of the video-shotcraft shot cards are written in Remotion).
# HyperFrames stays the main assembly (presenter, voice, word cues); Remotion renders single shots
# into assets/shots/*.mp4, which the HyperFrames timeline plays at the right words.
# Usage: bash setup_remotion.sh <project-dir>
set -euo pipefail
P="${1:?usage: setup_remotion.sh <project-dir>}"
R="$P/remotion"
mkdir -p "$R/src/shots" "$R/src/_fixtures" "$P/assets/shots"
# the shot cards and their reference code (Apache-2.0), pinned to the commit the shot library was checked against
SHOTCRAFT_COMMIT=1266a3ec4831289c4d893d42dd5102723658039a
if [ ! -d "$R/shotcraft" ]; then
  git clone -q https://github.com/Vincentwei1021/video-shotcraft.git "$R/shotcraft" \
    || git clone -q https://atomgit.com/VincentWei/video-shotcraft.git "$R/shotcraft"
  git -C "$R/shotcraft" checkout -q "$SHOTCRAFT_COMMIT"
fi
cp "$R"/shotcraft/demos/_fixtures/*.tsx "$R/src/_fixtures/"
cat > "$R/package.json" <<'JSON'
{ "name": "shots", "private": true,
  "dependencies": { "@remotion/cli": "4.0.484", "react": "19.2.7", "react-dom": "19.2.7", "remotion": "4.0.484" },
  "devDependencies": { "@types/react": "19.2.17", "typescript": "6.0.3" } }
JSON
cp "$R/shotcraft/template/tsconfig.json" "$R/" 2>/dev/null || true
# exact dependency tree that was tested (npm ci installs exactly this)
cp "$(dirname "$0")/remotion-package-lock.json" "$R/package-lock.json"
printf "import { registerRoot } from 'remotion';\nimport { Root } from './Root';\nregisterRoot(Root);\n" > "$R/src/index.ts"
[ -f "$R/src/Root.tsx" ] || cat > "$R/src/Root.tsx" <<'TSX'
import React from 'react';
import { Composition } from 'remotion';
// Register one Composition per shot. The cards are tuned at 30 fps (their *_DURATION constants count
// 30 fps frames): keep fps={30}; the 60 fps film plays the shot fine. For true 60 fps, double every frame count.
// Size it to the area it fills in the film:
// left page 1180x1020 when the presenter stays on the right, 1920x1080 for a full-screen moment.
// import { TextColumnConverge, TEXT_COLUMN_CONVERGE_DURATION } from './shots/TextColumnConverge';
export const Root: React.FC = () => (
  <>
    {/* <Composition id="PvsNP" component={TextColumnConverge} durationInFrames={TEXT_COLUMN_CONVERGE_DURATION} fps={30} width={1180} height={1020} /> */}
  </>
);
TSX
cat > "$R/render.sh" <<'SH'
#!/usr/bin/env bash
# Render one shot: bash render.sh <CompositionId>  → ../assets/shots/<CompositionId>.mp4
# Uses a headless Chrome already on this computer (HyperFrames or Playwright cache) so Remotion
# does not have to download its own (slow or blocked on some networks).
set -euo pipefail
cd "$(dirname "$0")"
ID="${1:?usage: render.sh <CompositionId>}"
B=$(ls -d "$HOME"/.cache/hyperframes/chrome/chrome-headless-shell/*/chrome-headless-shell-*/chrome-headless-shell \
          "$HOME"/Library/Caches/ms-playwright/chromium_headless_shell-*/chrome-headless-shell-*/chrome-headless-shell 2>/dev/null | tail -1 || true)
if [ -n "$B" ]; then
  npx remotion render src/index.ts "$ID" "../assets/shots/$ID.mp4" --browser-executable="$B"
else
  npx remotion render src/index.ts "$ID" "../assets/shots/$ID.mp4"   # Remotion downloads its own headless Chrome (can be slow)
fi
SH
chmod +x "$R/render.sh"
(cd "$R" && npm ci --no-audit --no-fund >/dev/null)
echo "remotion side project ready: $R"
echo "1) pick a card in remotion/shotcraft/references/shots/, copy its demo .tsx from remotion/shotcraft/demos/ into remotion/src/shots/ (fix ../../_fixtures → ../_fixtures)"
echo "2) restyle it to the film's look and size it to its area; register it in remotion/src/Root.tsx"
echo "3) bash remotion/render.sh <Id>, then play assets/shots/<Id>.mp4 in the HyperFrames timeline at its word cue"
