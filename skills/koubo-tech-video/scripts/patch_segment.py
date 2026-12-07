#!/usr/bin/env python3
"""Smart-Cut partial renderer for HyperFrames compositions.

Only re-renders the requested [start, end] range (snapped to the nearest
keyframe boundaries of the existing master MP4), then losslessly splices
[master pre] + [fresh patch] + [master post] via exact frame-count MP4
stream copy — preserving CFR frame rate and B-frame GOP integrity.
"""
from __future__ import annotations

import argparse
from fractions import Fraction
import os
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile
import time


def detect_chrome(explicit: str | None = None) -> str | None:
    if explicit:
        p = Path(explicit)
        if not p.is_file():
            sys.exit(f"指定的 Chrome 路径不存在：{explicit}")
        return str(p)
    for env_key in ("PUPPETEER_EXECUTABLE_PATH", "CHROME_PATH"):
        val = os.environ.get(env_key)
        if val and Path(val).is_file():
            return val
    candidates = [
        "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome",
        "/Applications/Chromium.app/Contents/MacOS/Chromium",
        "/usr/bin/google-chrome",
        "/usr/bin/chromium",
        "/usr/bin/chromium-browser",
    ]
    for c in candidates:
        if Path(c).is_file():
            return c
    return None


def require_bins(*names: str) -> None:
    missing = [n for n in names if shutil.which(n) is None]
    if missing:
        sys.exit(f"缺少必要命令行工具：{', '.join(missing)}，请先安装并加入 PATH。")


def run(cmd: list[str], env: dict[str, str] | None = None, capture: bool = False) -> str:
    if capture:
        res = subprocess.run(cmd, env=env, stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True)
        if res.returncode != 0:
            raise RuntimeError(f"命令执行失败 ({res.returncode}): {' '.join(cmd)}\n{res.stderr.strip()}")
        return res.stdout
    res = subprocess.run(cmd, env=env)
    if res.returncode != 0:
        raise RuntimeError(f"命令执行失败 ({res.returncode}): {' '.join(cmd)}")
    return ""


def get_duration(path: Path) -> float:
    out = run([
        "ffprobe", "-v", "error", "-show_entries", "format=duration",
        "-of", "default=noprint_wrappers=1:nokey=1", str(path),
    ], capture=True).strip()
    if not out:
        raise RuntimeError(f"无法读取视频时长：{path}")
    return float(out)


def has_audio_stream(path: Path) -> bool:
    out = run([
        "ffprobe", "-v", "error", "-select_streams", "a:0",
        "-show_entries", "stream=codec_type",
        "-of", "default=noprint_wrappers=1:nokey=1", str(path),
    ], capture=True).strip()
    return bool(out)


def probe_video_stream(path: Path) -> dict[str, str]:
    out = run([
        "ffprobe", "-v", "error", "-select_streams", "v:0",
        "-show_entries", "stream=r_frame_rate,avg_frame_rate,time_base,nb_frames,codec_name",
        "-of", "default=noprint_wrappers=1", str(path),
    ], capture=True)
    info: dict[str, str] = {}
    for line in out.splitlines():
        if "=" in line:
            k, v = line.split("=", 1)
            info[k.strip()] = v.strip()
    return info


def parse_fps_str(raw: str) -> Fraction:
    raw = raw.strip()
    if "/" in raw:
        num_s, den_s = raw.split("/", 1)
        return Fraction(int(num_s), int(den_s))
    return Fraction(raw).limit_denominator(10000)


def format_hf_fps(frac: Fraction) -> str:
    if frac.denominator == 1:
        return str(frac.numerator)
    return f"{frac.numerator}/{frac.denominator}"


def get_keyframe_packets(path: Path) -> tuple[list[tuple[int, float]], int]:
    """Return ([(packet_index, pts_time), ...], total_video_packets) for keyframes."""
    out = run([
        "ffprobe", "-v", "error", "-select_streams", "v:0",
        "-show_entries", "packet=pts_time,flags",
        "-of", "csv=p=0", str(path),
    ], capture=True)
    kfs: list[tuple[int, float]] = []
    idx = 0
    for line in out.splitlines():
        line = line.strip()
        if not line:
            continue
        parts = line.split(",")
        if len(parts) < 2:
            idx += 1
            continue
        pts_s, flags = parts[0].strip(), parts[1].strip()
        if "K" in flags:
            try:
                kfs.append((idx, float(pts_s)))
            except ValueError:
                pass
        idx += 1
    return kfs, idx


def escape_concat_path(p: Path) -> str:
    return str(p).replace("'", "'\\''")


def parse_args() -> argparse.Namespace:
    p = argparse.ArgumentParser(
        description="局部热替换：只重渲指定秒数区间，其余画面 0 重渲无损拼回整片。"
    )
    p.add_argument("start", type=float, help="需要修改的起始秒数，例如 122.0")
    p.add_argument("end", type=float, help="需要修改的结束秒数，例如 167.0")
    p.add_argument("--project-dir", required=True, help="HyperFrames 工程目录（含 index.html）")
    p.add_argument("--in", dest="master", help="现有母片 MP4 路径（非 preview-only 模式必填）")
    p.add_argument("--out", dest="output", default=None, help="输出新整片 MP4 路径（不填则原地更新母片并保留首次 .bak 备份）")
    p.add_argument("--preview-only", action="store_true", help="仅渲染指定秒数局部小样片，不拼回整片")
    p.add_argument("--replace-audio", action="store_true", help="同步替换该段声音（默认只换画面、100% 保留母片原声）")
    p.add_argument("--fps", default=None, help="帧率（默认自动探测母片帧率；预览模式默认 30；支持 30/60/30000/1001）")
    p.add_argument("--quality", default="standard", help="HyperFrames 渲染质量档位（默认 standard）")
    p.add_argument("--keyframe-interval", type=float, default=None, help="可选：传给 HyperFrames 的关键帧间隔秒数（如 2）")
    p.add_argument("--chrome", default=None, help="可选：本机 Chrome/Chromium 可执行文件路径")
    p.add_argument("--no-backup", action="store_true", help="原地更新时不生成 .bak 备份")
    return p.parse_args()


def main() -> None:
    args = parse_args()
    t0 = time.time()

    require_bins("ffmpeg", "ffprobe", "npx")

    project_dir = Path(args.project_dir).resolve()
    if not (project_dir / "index.html").is_file():
        sys.exit(f"工程目录下找不到 index.html：{project_dir}")

    if args.start < 0 or args.end <= args.start:
        sys.exit(f"时间区间无效：start={args.start}, end={args.end}（需满足 0 <= start < end）")

    env = os.environ.copy()
    chrome = detect_chrome(args.chrome)
    if chrome:
        env["PUPPETEER_EXECUTABLE_PATH"] = chrome
        env["CHROME_PATH"] = chrome

    extra_hf: list[str] = []
    if args.keyframe_interval is not None:
        if args.keyframe_interval <= 0:
            sys.exit("--keyframe-interval 必须大于 0")
        extra_hf += ["--keyframe-interval", str(args.keyframe_interval)]

    if args.preview_only:
        try:
            fps_frac = parse_fps_str(args.fps) if args.fps else Fraction(30, 1)
        except ValueError:
            sys.exit(f"帧率参数无效：{args.fps}")
        if fps_frac <= 0 or fps_frac > 240:
            sys.exit(f"帧率参数超出范围：{args.fps}")
        out_path = Path(args.output).resolve() if args.output else (project_dir.parent / f"preview_{args.start:.1f}s-{args.end:.1f}s.mp4")
        out_path.parent.mkdir(parents=True, exist_ok=True)
        print(f"▶ 仅渲染局部预览 [{args.start:.2f}s → {args.end:.2f}s]（{format_hf_fps(fps_frac)} fps）...")
        run([
            "npx", "hyperframes", "render", str(project_dir),
            "--start", f"{args.start:.3f}", "--end", f"{args.end:.3f}",
            "--fps", format_hf_fps(fps_frac), "--quality", args.quality,
            *extra_hf,
            "-o", str(out_path),
        ], env=env)
        print(f"✅ 局部预览完成（耗时 {time.time() - t0:.1f}s）：{out_path}")
        return

    if not args.master:
        sys.exit("非 --preview-only 模式必须通过 --in 指定现有母片 MP4 路径。")
    master = Path(args.master).resolve()
    if not master.is_file():
        sys.exit(f"找不到母片文件：{master}")

    dur = get_duration(master)
    if args.start >= dur:
        sys.exit(f"起始时间 {args.start:.2f}s 超出母片总长 {dur:.2f}s")
    req_end = min(args.end, dur)

    vinfo = probe_video_stream(master)
    master_fps_raw = vinfo.get("r_frame_rate") or vinfo.get("avg_frame_rate") or "30/1"
    master_fps = parse_fps_str(master_fps_raw)
    if args.fps is not None:
        try:
            req_fps = parse_fps_str(args.fps)
        except ValueError:
            sys.exit(f"帧率参数无效：{args.fps}")
        if req_fps <= 0 or req_fps > 240:
            sys.exit(f"帧率参数超出范围：{args.fps}")
        if abs(float(req_fps) - float(master_fps)) > 0.01:
            sys.exit(
                f"帧率不匹配：母片为 {format_hf_fps(master_fps)} fps，但传入 --fps {args.fps}。"
                "为避免混拼产生变帧率或掉帧，请省略 --fps（自动匹配母片）或传入与母片一致的帧率。"
            )
    target_fps = master_fps

    # Extract master MP4 video timescale (e.g., 1/15360 -> 15360) for seamless MP4 concat
    tb_raw = vinfo.get("time_base", "1/15360")
    try:
        master_timescale = int(tb_raw.split("/")[1]) if "/" in tb_raw else 15360
    except (IndexError, ValueError):
        master_timescale = 15360

    kfs, total_packets = get_keyframe_packets(master)
    if not kfs:
        sys.exit(f"无法读取母片关键帧信息：{master}")

    # Snap start <= args.start and end >= req_end on exact keyframe packet boundaries
    pre_candidates = [kf for kf in kfs if kf[1] <= args.start + 0.001]
    kf_start_idx, kf_start = pre_candidates[-1] if pre_candidates else (0, 0.0)
    post_candidates = [kf for kf in kfs if kf[1] >= req_end - 0.001]
    if post_candidates:
        kf_end_idx, kf_end = post_candidates[0]
    else:
        kf_end_idx, kf_end = total_packets, dur

    mid_expected_frames = max(1, kf_end_idx - kf_start_idx)

    print(f"▶ 母片总长：{dur:.2f}s | 帧率：{format_hf_fps(target_fps)} fps（自动匹配）| 总帧数：{total_packets}")
    print(f"▶ 自动对齐关键帧区间：[{kf_start:.3f}s → {kf_end:.3f}s]（仅重渲 {kf_end - kf_start:.2f}s / {mid_expected_frames} 帧，其余 {max(0.0, dur - (kf_end - kf_start)):.1f}s 零重渲）")

    tmp_dir = Path(tempfile.mkdtemp(prefix="hf_smartcut_"))
    try:
        patch_mp4 = tmp_dir / "patch.mp4"
        t_render = time.time()
        run([
            "npx", "hyperframes", "render", str(project_dir),
            "--start", f"{kf_start:.6f}", "--end", f"{kf_end:.6f}",
            "--fps", format_hf_fps(target_fps), "--quality", args.quality,
            *extra_hf,
            "-o", str(patch_mp4),
        ], env=env)
        render_sec = time.time() - t_render
        print(f"✓ 局部片段渲染完成：{render_sec:.1f}s")

        # Verify patch codec & frame rate match master
        pinfo = probe_video_stream(patch_mp4)
        patch_fps = parse_fps_str(pinfo.get("r_frame_rate") or pinfo.get("avg_frame_rate") or format_hf_fps(target_fps))
        if abs(float(patch_fps) - float(target_fps)) > 0.05:
            sys.exit(f"局部渲染片段帧率 ({format_hf_fps(patch_fps)}) 与母片 ({format_hf_fps(target_fps)}) 不一致，已中止合流以防损坏。")

        # Exact frame-count MP4 stream copy slices (preserves B-frame GOPs without dropping frames)
        t_mux = time.time()
        mp4_parts: list[Path] = []

        if kf_start_idx > 0:
            pre_mp4 = tmp_dir / "01_pre.mp4"
            run([
                "ffmpeg", "-y", "-v", "error",
                "-i", str(master),
                "-map", "0:v:0", "-c:v", "copy",
                "-frames:v", str(kf_start_idx),
                "-video_track_timescale", str(master_timescale),
                str(pre_mp4),
            ])
            mp4_parts.append(pre_mp4)

        mid_mp4 = tmp_dir / "02_mid.mp4"
        run([
            "ffmpeg", "-y", "-v", "error",
            "-i", str(patch_mp4),
            "-map", "0:v:0", "-c:v", "copy",
            "-frames:v", str(mid_expected_frames),
            "-video_track_timescale", str(master_timescale),
            str(mid_mp4),
        ])
        mp4_parts.append(mid_mp4)

        if kf_end_idx < total_packets:
            post_mp4 = tmp_dir / "03_post.mp4"
            run([
                "ffmpeg", "-y", "-v", "error",
                "-ss", f"{kf_end:.6f}", "-i", str(master),
                "-map", "0:v:0", "-c:v", "copy",
                "-video_track_timescale", str(master_timescale),
                str(post_mp4),
            ])
            mp4_parts.append(post_mp4)

        concat_list = tmp_dir / "video_parts.txt"
        concat_list.write_text(
            "\n".join(f"file '{escape_concat_path(p)}'" for p in mp4_parts) + "\n",
            encoding="utf-8",
        )

        in_place = args.output is None
        final_tmp = tmp_dir / "merged_out.mp4" if in_place else Path(args.output).resolve()
        final_tmp.parent.mkdir(parents=True, exist_ok=True)

        master_has_audio = has_audio_stream(master)
        patch_has_audio = has_audio_stream(patch_mp4)

        if not args.replace_audio:
            if master_has_audio:
                # 100% keep original master audio track (zero splice clicks)
                run([
                    "ffmpeg", "-y", "-v", "error",
                    "-f", "concat", "-safe", "0", "-i", str(concat_list),
                    "-i", str(master),
                    "-map", "0:v:0", "-map", "1:a:0",
                    "-c:v", "copy", "-c:a", "copy",
                    "-movflags", "+faststart",
                    str(final_tmp),
                ])
            else:
                # Master has no audio and --replace-audio was not requested -> video-only splice (never truncate!)
                run([
                    "ffmpeg", "-y", "-v", "error",
                    "-f", "concat", "-safe", "0", "-i", str(concat_list),
                    "-map", "0:v:0", "-c:v", "copy",
                    "-movflags", "+faststart",
                    str(final_tmp),
                ])
        else:
            if not patch_has_audio:
                sys.exit("指定了 --replace-audio，但局部渲染片段中未检测到音轨。")
            if not master_has_audio:
                sys.exit("母片本身不含音轨，无法执行局部音轨替换；若需纯视频热替换请去掉 --replace-audio。")
            # Splice pre/mid/post audio cleanly; input 0 is video concat list, audio inputs start at 1
            a_inputs: list[str] = []
            f_parts: list[str] = []
            a_labels: list[str] = []
            inp_idx = 1
            if kf_start > 0.02:
                a_inputs += ["-i", str(master)]
                f_parts.append(f"[{inp_idx}:a]atrim=0:{kf_start:.6f},asetpts=PTS-STARTPTS[a{inp_idx}]")
                a_labels.append(f"[a{inp_idx}]")
                inp_idx += 1
            a_inputs += ["-i", str(patch_mp4)]
            f_parts.append(f"[{inp_idx}:a]atrim=0:{kf_end - kf_start:.6f},asetpts=PTS-STARTPTS[a{inp_idx}]")
            a_labels.append(f"[a{inp_idx}]")
            inp_idx += 1
            if kf_end < dur - 0.05:
                a_inputs += ["-i", str(master)]
                f_parts.append(f"[{inp_idx}:a]atrim=start={kf_end:.6f},asetpts=PTS-STARTPTS[a{inp_idx}]")
                a_labels.append(f"[a{inp_idx}]")
                inp_idx += 1
            fc = ";".join(f_parts + [f"{''.join(a_labels)}concat=n={len(a_labels)}:v=0:a=1[aout]"])
            run([
                "ffmpeg", "-y", "-v", "error",
                "-f", "concat", "-safe", "0", "-i", str(concat_list),
                *a_inputs,
                "-filter_complex", fc,
                "-map", "0:v:0", "-map", "[aout]",
                "-c:v", "copy", "-c:a", "aac", "-b:a", "192k", "-ar", "48000",
                "-movflags", "+faststart",
                "-shortest",
                str(final_tmp),
            ])

        mux_sec = time.time() - t_mux
        if in_place:
            if not args.no_backup:
                bak_path = master.with_suffix(master.suffix + ".bak")
                if not bak_path.exists():
                    shutil.copy2(master, bak_path)
            shutil.move(str(final_tmp), str(master))
            final_out = master
        else:
            final_out = final_tmp

        new_dur = get_duration(final_out)
        new_info = probe_video_stream(final_out)
        new_frames = new_info.get("nb_frames", "?")
        print(f"✅ 局部热替换完成！局部渲染 {render_sec:.1f}s + 无损合流 {mux_sec:.1f}s = 总耗时 {time.time() - t0:.1f}s")
        print(f"   输出文件：{final_out}（时长 {dur:.2f}s → {new_dur:.2f}s | 帧数 {total_packets} → {new_frames} | 帧率 {new_info.get('avg_frame_rate', '?')}）")
        if abs(new_dur - dur) > 0.25:
            print(f"⚠️  注意：合流后时长与原母片偏差 {abs(new_dur - dur):.2f}s，请抽帧复核衔接点。", file=sys.stderr)
    finally:
        shutil.rmtree(tmp_dir, ignore_errors=True)


if __name__ == "__main__":
    main()
