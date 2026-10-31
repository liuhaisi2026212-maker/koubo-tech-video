"""Swap a low-res draft clip for its HD download: same seconds, same privacy crop.

Usage:
    uv run --with numpy python hd_align.py clean/X.mp4 rawhd/X.mp4 cleanhd/X.mp4 [--crop CROP] [--size 1920x1080]

(needs numpy; without uv: pip install numpy, then python3 hd_align.py ...)

clean/X.mp4  the cropped low-res clip the draft used (its first frame is "second 0")
rawhd/X.mp4  the HD download, a few seconds longer on both sides
cleanhd/X.mp4  output: HD, cut to start at the matching frame, same length, same crop

It compares small grey frames of the two at 30 fps to find the time offset, prints the offset
and the match error (0-255 scale; 1-2 means the same picture), then cuts and crops.
--crop must be the same crop the low-res clip got (default: crops off the Bilibili platform watermark;
the author name burned in next to it goes too, so credit the author in the video description).
"""
import argparse
import subprocess

import numpy as np

CROP = "crop=iw*0.88:ih*0.88:iw*0.06:ih*0.10"  # platform watermark sits in the top 10%


def grey(path, vf):
    chain = (vf + "," if vf else "") + "scale=640:360:force_original_aspect_ratio=increase,crop=640:360,fps=30,scale=64:36,format=gray"
    raw = subprocess.run(["ffmpeg", "-v", "error", "-i", path, "-vf", chain, "-f", "rawvideo", "-"],
                         capture_output=True, check=True).stdout
    return np.frombuffer(raw, np.uint8).reshape(-1, 36, 64).astype(float)


def duration(path):
    out = subprocess.run(["ffprobe", "-v", "error", "-show_entries", "format=duration", "-of", "csv=p=0", path],
                         capture_output=True, text=True, check=True).stdout
    return float(out.strip())


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("low"); ap.add_argument("hd"); ap.add_argument("out")
    ap.add_argument("--crop", default=CROP)
    ap.add_argument("--size", default="1920x1080")
    a = ap.parse_args()
    low, hd = grey(a.low, ""), grey(a.hd, a.crop)
    probe = [i for i in (30, 90, 150, 210, 270) if i < len(low)] or [0]
    span = max(probe)
    if len(hd) <= span:
        raise SystemExit("the HD clip is shorter than the draft clip; download a wider window")
    errs = [(sum(np.abs(hd[o + i] - low[i]).mean() for i in probe) / len(probe), o) for o in range(len(hd) - span)]
    err, off = min(errs)
    print(f"offset {off / 30:.3f}s  match error {err:.1f}")
    if err > 6:
        print("warning: the pictures do not match well; check the download window and the crop")
    w, h = a.size.split("x")
    subprocess.run(["ffmpeg", "-v", "error", "-y", "-ss", f"{off / 30:.3f}", "-i", a.hd, "-t", f"{duration(a.low):.3f}", "-an",
                    "-vf", f"{a.crop},scale={w}:{h}:force_original_aspect_ratio=increase,crop={w}:{h}",
                    "-c:v", "libx264", "-crf", "18", "-preset", "medium", "-pix_fmt", "yuv420p", a.out], check=True)
    print("wrote", a.out)


if __name__ == "__main__":
    main()
