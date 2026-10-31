"""Find the most dynamic seconds of each clip, so the full-screen shot shows the clip at its best.

Usage:
    python3 motion_pick.py clean/*.mp4 [--win 2.6] [--top 3]

For every clip it scores how much the picture changes frame to frame (ffmpeg scene score on a
160x90 copy) and prints the windows of --win seconds with the highest average change.
The score is a hint: look at a few frames of the winner before using it.
"""
import argparse
import re
import subprocess
import sys


def scores(path):
    cmd = ["ffmpeg", "-nostats", "-i", path, "-vf", "scale=160:90,select='gte(scene,0)',metadata=print:file=-",
           "-an", "-f", "null", "-"]
    out = subprocess.run(cmd, capture_output=True, text=True).stdout
    times = [float(x) for x in re.findall(r"pts_time:([\d.]+)", out)]
    vals = [float(x) for x in re.findall(r"scene_score=([\d.]+)", out)]
    n = min(len(times), len(vals))
    return times[:n], vals[:n]


def best_windows(times, vals, win, top):
    if not times:
        return []
    end = times[-1]
    found = []
    for i, t0 in enumerate(times):
        if t0 > end - win:
            break
        w = [vals[j] for j in range(i, len(times)) if times[j] - t0 < win]
        found.append((sum(w) / len(w), t0))
    found.sort(reverse=True)
    picked = []
    for score, t0 in found:  # keep windows that don't overlap
        if all(abs(t0 - p) >= win for _, p in picked):
            picked.append((score, t0))
        if len(picked) == top:
            break
    return picked


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("clips", nargs="+")
    ap.add_argument("--win", type=float, default=2.6, help="window length in seconds")
    ap.add_argument("--top", type=int, default=3)
    a = ap.parse_args()
    failed = 0
    for path in a.clips:
        times, vals = scores(path)
        if not times:
            print(f"{path}: no frames read", file=sys.stderr)
            failed += 1
            continue
        avg = sum(vals) / len(vals)
        wins = "  ".join(f"@{t:.1f}s={s:.3f}" for s, t in best_windows(times, vals, a.win, a.top))
        print(f"{path}  whole={avg:.3f}  best: {wins}")
    sys.exit(1 if failed else 0)


if __name__ == "__main__":
    main()
