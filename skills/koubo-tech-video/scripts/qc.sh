#!/usr/bin/env bash
# Quality gate. Run from the project root.
#   bash qc.sh frames "1,8.5,25,40"   -> lint + snapshot contact sheet at those seconds (fast, look at it!)
#   bash qc.sh render [name]           -> lint + 60fps render + duration/size/fps + black-frame check
set -euo pipefail
MODE="${1:?frames|render}"
if [ -f cues.txt ] && [ -f work/vo.json ]; then
  python3 tools/cues.py work/vo.json cues.txt | tail -1 || { echo "fix cues.txt first"; exit 1; }
  python3 tools/timing.py | tail -4 || { echo "fix the timing problems above (python3 tools/timing.py shows the full table)"; exit 1; }
fi
python3 tools/build.py >/dev/null
hyperframes lint 2>&1 | grep -E "✗|◇" -A1 || true
if hyperframes lint 2>&1 | grep -q "✗"; then echo "fix lint errors first"; exit 1; fi

if [ "$MODE" = "frames" ]; then
  AT="${2:?comma-separated seconds}"
  OUT="work/snaps-$(date +%H%M%S)"
  hyperframes snapshot --at "$AT" --no-end -o "$OUT" --timeout 30000 | tail -2
  echo "contact sheets in $OUT — open and inspect every frame before rendering"
  exit 0
fi

NAME="${2:-final}"
F="renders/$NAME.mp4"
hyperframes render -f 60 -q high -o "$F" | tail -2
ffprobe -v error -select_streams v:0 -show_entries stream=width,height,r_frame_rate:format=duration -of compact "$F"
BLACK=$(ffmpeg -hide_banner -i "$F" -vf blackdetect=d=0.1:pix_th=0.05 -an -f null - 2>&1 | grep -c black_start || true)
echo "black segments: $BLACK"
ffmpeg -hide_banner -i "$F" -af volumedetect -vn -f null - 2>&1 | grep -E "mean_volume|max_volume" || true
mkdir -p work/final-frames
DUR=$(ffprobe -v error -show_entries format=duration -of csv=p=0 "$F")
for i in 0 1 2 3 4 5 6 7 8 9 10 11; do
  T=$(python3 -c "print(round($DUR*($i+0.5)/12,2))")
  ffmpeg -v error -y -ss "$T" -i "$F" -frames:v 1 -vf scale=480:270 "work/final-frames/f$(printf %02d $i).png"
done
ffmpeg -v error -y -pattern_type glob -i 'work/final-frames/f*.png' -vf tile=4x3 -frames:v 1 work/final-frames/sheet.jpg
echo "final contact sheet: work/final-frames/sheet.jpg"
