#!/usr/bin/env bash
# Turn the creator's talking-head recording into the three files the template expects:
#   assets/host.mp4      video, 30fps by default, 1080x1920 (vertical source) — played muted inside the frame
#   assets/vo.m4a        the original voice track (the only audio in the film)
#   assets/img/avatar.jpg  a face crop for the follow card
# Usage: bash prepare_media.sh <video> <project-dir> [avatar-second] [fps]
#   fps: 30 for drafts (default); 60 for the final render when the source is 60fps
set -euo pipefail
SRC="${1:?usage: prepare_media.sh <video> <project-dir> [avatar-second] [fps]}"
DEST="${2:?project dir}"
AT="${3:-5}"
FPS="${4:-30}"
case "$FPS" in 24|25|30|50|60) ;; *) echo "fps must be 24, 25, 30, 50 or 60" >&2; exit 1 ;; esac
mkdir -p "$DEST/assets/img"

W=$(ffprobe -v error -select_streams v:0 -show_entries stream=width -of csv=p=0 "$SRC")
H=$(ffprobe -v error -select_streams v:0 -show_entries stream=height -of csv=p=0 "$SRC")
DUR=$(ffprobe -v error -show_entries format=duration -of csv=p=0 "$SRC")
echo "source: ${W}x${H}, ${DUR}s -> host.mp4 at ${FPS}fps"

# vertical sources fill the 9:16 frame directly; horizontal ones are centre-cropped to 9:16
ffmpeg -v error -y -i "$SRC" -vf "fps=$FPS,scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920" \
  -c:v libx264 -crf 17 -preset fast -pix_fmt yuv420p -an "$DEST/assets/host.mp4"
ffmpeg -v error -y -i "$SRC" -vn -c:a aac -b:a 192k "$DEST/assets/vo.m4a"
ffmpeg -v error -y -ss "$AT" -i "$DEST/assets/host.mp4" -frames:v 1 -vf "crop=640:640:220:330,scale=240:240" "$DEST/assets/img/avatar.jpg"

echo "duration for data-duration / host clips: $DUR"
echo "check the avatar crop: $DEST/assets/img/avatar.jpg (adjust crop if the face is off-centre)"
