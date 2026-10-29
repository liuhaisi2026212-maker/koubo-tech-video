#!/usr/bin/env bash
# Create a new video project from the starter and download open-source runtime files.
# Usage: bash setup.sh <new-project-dir>
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
DEST="${1:?usage: setup.sh <new-project-dir>}"
if [ -e "$DEST" ]; then echo "already exists: $DEST (choose a new folder)"; exit 1; fi

for tool in node ffmpeg ffprobe python3; do
  command -v "$tool" >/dev/null || { echo "missing: $tool"; exit 1; }
done
command -v hyperframes >/dev/null || echo "note: hyperframes CLI not found — install with: npm i -g hyperframes"

mkdir -p "$DEST"
cp -R "$HERE/../starter/." "$DEST/"
mkdir -p "$DEST/assets/fonts" "$DEST/assets/three" "$DEST/assets/img" "$DEST/work" "$DEST/renders"

get() { curl -sSL --fail -o "$2" "$1" && echo "ok  $(basename "$2")"; }
get https://cdn.jsdelivr.net/npm/gsap@3.14.2/dist/gsap.min.js "$DEST/assets/gsap.min.js"
get https://cdn.jsdelivr.net/npm/three@0.181.2/build/three.module.js "$DEST/assets/three/three.module.js"
get https://cdn.jsdelivr.net/npm/three@0.181.2/build/three.core.js "$DEST/assets/three/three.core.js"
mkdir -p "$DEST/assets/three/addons/postprocessing" "$DEST/assets/three/addons/shaders" "$DEST/assets/three/addons/objects" "$DEST/assets/three/addons/environments"
for f in postprocessing/EffectComposer.js postprocessing/RenderPass.js postprocessing/UnrealBloomPass.js postprocessing/OutputPass.js postprocessing/ShaderPass.js postprocessing/MaskPass.js postprocessing/Pass.js shaders/CopyShader.js shaders/LuminosityHighPassShader.js shaders/OutputShader.js postprocessing/BokehPass.js shaders/BokehShader.js objects/Reflector.js environments/RoomEnvironment.js; do
  get "https://cdn.jsdelivr.net/npm/three@0.181.2/examples/jsm/$f" "$DEST/assets/three/addons/$f"
done
F=https://raw.githubusercontent.com/google/fonts/main/ofl
get "$F/notosanssc/NotoSansSC%5Bwght%5D.ttf" "$DEST/assets/fonts/NotoSansSC.ttf"
get "$F/anton/Anton-Regular.ttf" "$DEST/assets/fonts/Anton-Regular.ttf"
get "$F/geist/Geist%5Bwght%5D.ttf" "$DEST/assets/fonts/Geist.ttf"
get "$F/geistmono/GeistMono%5Bwght%5D.ttf" "$DEST/assets/fonts/GeistMono.ttf"

echo
echo "project ready: $DEST"
echo "next: bash $HERE/prepare_media.sh <talking-head video> $DEST"
