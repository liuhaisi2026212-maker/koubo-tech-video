#!/usr/bin/env python3
"""Platform compliance helper for koubo-tech-video.

Three surgical subcommands to pass platform review without re-recording:
  1. beep            - Mute exact millisecond spans in voiceover and overlay gentle 950Hz beep.
  2. mosaic          - Apply pixel mosaic to sensitive buttons/text regions on screenshots (preserves RGBA transparency).
  3. strip-captions  - Clean or replace sensitive words in SRT or captions JS files (string-literal safe for JS).
"""
from __future__ import annotations

import argparse
from pathlib import Path
import re
import shutil
import subprocess
import sys

AUDIO_CODEC_MAP: dict[str, list[str]] = {
    ".m4a": ["-c:a", "aac", "-b:a", "192k", "-ar", "48000"],
    ".aac": ["-c:a", "aac", "-b:a", "192k", "-ar", "48000"],
    ".mp4": ["-c:a", "aac", "-b:a", "192k", "-ar", "48000"],
    ".mp3": ["-c:a", "libmp3lame", "-b:a", "192k", "-ar", "48000"],
    ".wav": ["-c:a", "pcm_s16le", "-ar", "48000"],
    ".flac": ["-c:a", "flac", "-ar", "48000"],
    ".ogg": ["-c:a", "libopus", "-b:a", "192k", "-ar", "48000"],
    ".opus": ["-c:a", "libopus", "-b:a", "192k", "-ar", "48000"],
}

# Match double-quoted or single-quoted JS string literals safely (respecting escaped quotes)
JS_STRING_RE = re.compile(r'"(?:\\.|[^"\\])*"|\'(?:\\.|[^\'\\])*\'')


def get_audio_duration(path: Path) -> float:
    res = subprocess.run([
        "ffprobe", "-v", "error", "-show_entries", "format=duration",
        "-of", "default=noprint_wrappers=1:nokey=1", str(path),
    ], stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True)
    if res.returncode != 0 or not res.stdout.strip():
        sys.exit(f"无法读取音频时长：{path}\n{res.stderr.strip()}")
    return float(res.stdout.strip())


def parse_spans(raw: str, max_dur: float) -> list[tuple[float, float]]:
    spans: list[tuple[float, float]] = []
    for item in raw.split(","):
        item = item.strip()
        if not item:
            continue
        if "-" not in item:
            sys.exit(f"时间段格式错误（应为 起始-结束，如 12.1-12.5）：{item}")
        a_s, b_s = item.split("-", 1)
        try:
            a, b = float(a_s), float(b_s)
        except ValueError:
            sys.exit(f"时间段包含非数字内容（应为 起始-结束，如 12.1-12.5）：{item}")
        if a < 0 or b <= a:
            sys.exit(f"时间段无效（需满足 0 <= start < end）：{item}")
        if a >= max_dur or b > max_dur + 0.05:
            sys.exit(f"时间段超出音频总长 {max_dur:.2f}s：{item}")
        spans.append((a, min(b, max_dur)))
    if not spans:
        sys.exit("--spans 至少需要一个时间段")
    return spans


def parse_boxes(raw: str) -> list[tuple[float, float, float, float]]:
    boxes: list[tuple[float, float, float, float]] = []
    for item in raw.split(";"):
        item = item.strip()
        if not item:
            continue
        parts = [p.strip() for p in item.split(",")]
        if len(parts) != 4:
            sys.exit(f"打码框格式错误（应为 x1,y1,x2,y2 归一化比例 0~1）：{item}")
        try:
            x1, y1, x2, y2 = (float(p) for p in parts)
        except ValueError:
            sys.exit(f"打码框包含非数字内容（应为 0~1 小数）：{item}")
        if not (0.0 <= x1 < x2 <= 1.0 and 0.0 <= y1 < y2 <= 1.0):
            sys.exit(f"打码框比例越界（需满足 0 <= x1 < x2 <= 1 且 0 <= y1 < y2 <= 1）：{item}")
        boxes.append((x1, y1, x2, y2))
    if not boxes:
        sys.exit("--boxes 至少需要一个归一化矩形区域")
    return boxes


def backup_once(path: Path) -> None:
    bak = path.with_name(path.stem + "_orig" + path.suffix)
    if not bak.exists():
        shutil.copy2(path, bak)


def cmd_beep(args: argparse.Namespace) -> None:
    if shutil.which("ffmpeg") is None or shutil.which("ffprobe") is None:
        sys.exit("缺少 ffmpeg 或 ffprobe，请先安装并加入 PATH。")
    src = Path(args.src).resolve()
    if not src.is_file():
        sys.exit(f"找不到音频文件：{src}")
    dst = Path(args.dst).resolve() if args.dst else src

    ext = dst.suffix.lower()
    codec_args = AUDIO_CODEC_MAP.get(ext)
    if codec_args is None:
        supported = ", ".join(sorted(AUDIO_CODEC_MAP.keys()))
        sys.exit(f"不支持的输出音频格式 '{ext}'（支持：{supported}）。")

    dur = get_audio_duration(src)
    spans = parse_spans(args.spans, dur)

    if args.freq <= 100 or args.freq >= 8000:
        sys.exit("哔声频率 --freq 建议在 100~8000 Hz 之间")
    if args.gain <= 0 or args.gain > 0.8:
        sys.exit("哔声音量 --gain 应在 (0, 0.8] 之间（默认 0.14 不刺耳）")

    vol_expr = "+".join(f"between(t,{a:.4f},{b:.4f})" for a, b in spans)
    fade = max(0.005, min(0.04, args.fade))
    env_expr = "+".join(
        f"(between(t,{a:.4f},{b:.4f})*min(1,(t-{a:.4f})/{fade:.4f})*min(1,({b:.4f}-t)/{fade:.4f}))"
        for a, b in spans
    )

    fc = (
        f"[0:a]volume='if({vol_expr},0,1)':eval=frame[vo_muted];"
        f"aevalsrc='{args.gain:.4f}*sin(2*PI*{args.freq}*t)*({env_expr})':s=48000:c=stereo:d={dur + 0.2:.3f}[beeps];"
        f"[vo_muted][beeps]amix=inputs=2:duration=first:normalize=0[aout]"
    )

    in_place = dst == src
    tmp_out = dst.with_name(dst.stem + ".beep_tmp" + dst.suffix)
    dst.parent.mkdir(parents=True, exist_ok=True)
    res = subprocess.run([
        "ffmpeg", "-y", "-v", "error",
        "-i", str(src),
        "-filter_complex", fc,
        "-map", "[aout]",
        *codec_args,
        str(tmp_out),
    ], stderr=subprocess.PIPE, text=True)
    if res.returncode != 0:
        if tmp_out.exists():
            tmp_out.unlink()
        sys.exit(f"FFmpeg 哔声消音失败：{res.stderr.strip()}")

    if in_place and not args.no_backup:
        backup_once(src)
    shutil.move(str(tmp_out), str(dst))
    print(f"✅ 已完成 {len(spans)} 处精准哔声消音（{ext}）：{dst}")


def cmd_mosaic(args: argparse.Namespace) -> None:
    try:
        from PIL import Image, ImageFilter
    except ImportError:
        sys.exit("缺少 Pillow 库，请先安装：pip install pillow")

    src = Path(args.src).resolve()
    if not src.is_file():
        sys.exit(f"找不到图片文件：{src}")
    dst = Path(args.dst).resolve() if args.dst else src
    boxes = parse_boxes(args.boxes)
    if args.block < 2 or args.block > 128:
        sys.exit("--block 马赛克块大小应在 2~128 像素之间")

    in_place = dst == src
    if in_place and not args.no_backup:
        backup_once(src)

    raw_im = Image.open(src)
    has_alpha = raw_im.mode in ("RGBA", "LA") or (raw_im.mode == "P" and "transparency" in raw_im.info)
    out_ext = dst.suffix.lower()
    keep_alpha = has_alpha and out_ext not in (".jpg", ".jpeg")
    im = raw_im.convert("RGBA" if keep_alpha else "RGB")

    w, h = im.size
    for x1r, y1r, x2r, y2r in boxes:
        x1, y1, x2, y2 = int(w * x1r), int(h * y1r), int(w * x2r), int(h * y2r)
        if x2 <= x1 or y2 <= y1:
            continue
        crop = im.crop((x1, y1, x2, y2))
        cw = max(1, (x2 - x1) // args.block)
        ch = max(1, (y2 - y1) // args.block)
        pix = crop.resize((cw, ch), Image.Resampling.BILINEAR).resize(
            (x2 - x1, y2 - y1), Image.Resampling.NEAREST
        )
        if args.blur > 0:
            pix = pix.filter(ImageFilter.GaussianBlur(args.blur))
        im.paste(pix, (x1, y1))

    dst.parent.mkdir(parents=True, exist_ok=True)
    im.save(dst)
    print(f"✅ 已对 {len(boxes)} 处区域打码（{w}x{h}, {im.mode}）：{dst}")


def cmd_strip_captions(args: argparse.Namespace) -> None:
    src = Path(args.src).resolve()
    if not src.is_file():
        sys.exit(f"找不到字幕文件：{src}")
    dst = Path(args.dst).resolve() if args.dst else src
    text = src.read_text(encoding="utf-8")

    replacements: list[tuple[str, str]] = []
    if args.words:
        for w in args.words.split(","):
            w = w.strip()
            if w:
                replacements.append((w, args.mask))
    if args.replace:
        for pair in args.replace.split(","):
            pair = pair.strip()
            if not pair:
                continue
            if "=" not in pair:
                sys.exit(f"--replace 格式错误（应为 原词=新词）：{pair}")
            old, new = pair.split("=", 1)
            if not old:
                sys.exit(f"--replace 原词不能为空：{pair}")
            replacements.append((old, new))
    if not replacements:
        sys.exit("请至少提供 --words 或 --replace 参数。")

    in_place = dst == src
    if in_place and not args.no_backup:
        backup_once(src)

    counts: dict[tuple[str, str], int] = {pair: 0 for pair in replacements}
    is_js_like = src.suffix.lower() in (".js", ".mjs", ".cjs", ".json")

    if is_js_like:
        # Only rewrite inside quoted string literals so JS identifiers/keywords stay intact
        def _replace_literal(match: re.Match[str]) -> str:
            lit = match.group(0)
            quote = lit[0]
            inner = lit[1:-1]
            for old, new in replacements:
                c = inner.count(old)
                if c:
                    # Escape quote character if replacement contains the enclosing quote
                    safe_new = new.replace(quote, "\\" + quote)
                    inner = inner.replace(old, safe_new)
                    counts[(old, new)] += c
            return quote + inner + quote

        text = JS_STRING_RE.sub(_replace_literal, text)
    else:
        for old, new in replacements:
            c = text.count(old)
            if c:
                text = text.replace(old, new)
                counts[(old, new)] += c

    total = sum(counts.values())
    for (old, new), c in counts.items():
        if c:
            print(f"  替换 '{old}' -> '{new}'：{c} 处")

    dst.parent.mkdir(parents=True, exist_ok=True)
    dst.write_text(text, encoding="utf-8")
    print(f"✅ 字幕脱敏完成（共处理 {total} 处）：{dst}")


def main() -> None:
    p = argparse.ArgumentParser(description="审核排雷助手：人声精准哔掉 + 截图打马赛克 + 字幕去敏词")
    sub = p.add_subparsers(dest="cmd", required=True)

    pb = sub.add_parser("beep", help="将指定毫秒区间人声静音并叠加柔和哔声")
    pb.add_argument("--in", dest="src", required=True, help="输入音频路径")
    pb.add_argument("--out", dest="dst", default=None, help="输出音频路径（不填则原地修改并备份 _orig）")
    pb.add_argument("--spans", required=True, help="时间段列表，逗号分隔，如 '120.43-120.97,140.40-141.05'")
    pb.add_argument("--freq", type=int, default=950, help="哔声频率 Hz（默认 950）")
    pb.add_argument("--gain", type=float, default=0.14, help="哔声音量幅度（默认 0.14，柔和不刺耳）")
    pb.add_argument("--fade", type=float, default=0.015, help="边缘淡入淡出秒数（默认 0.015）")
    pb.add_argument("--no-backup", action="store_true", help="原地修改时不保留 _orig 备份")
    pb.set_defaults(func=cmd_beep)

    pm = sub.add_parser("mosaic", help="对截图指定区域打像素马赛克（自动保留透明背景）")
    pm.add_argument("--in", dest="src", required=True, help="输入图片路径")
    pm.add_argument("--out", dest="dst", default=None, help="输出图片路径（不填则原地修改并备份 _orig）")
    pm.add_argument("--boxes", required=True, help="归一化坐标框，分号分隔，如 '0.86,0.01,0.93,0.06;0.52,0.58,0.61,0.68'")
    pm.add_argument("--block", type=int, default=14, help="马赛克像素块大小（默认 14）")
    pm.add_argument("--blur", type=float, default=1.2, help="马赛克柔化半径（默认 1.2）")
    pm.add_argument("--no-backup", action="store_true", help="原地修改时不保留 _orig 备份")
    pm.set_defaults(func=cmd_mosaic)

    ps = sub.add_parser("strip-captions", help="清理或替换 SRT / captions.js 中的敏感词（自动保护 JS 语法并备份 _orig）")
    ps.add_argument("--in", dest="src", required=True, help="输入字幕文件路径")
    ps.add_argument("--out", dest="dst", default=None, help="输出字幕文件路径（不填则原地修改并备份 _orig）")
    ps.add_argument("--words", default="", help="要删掉或打码的词，逗号分隔，如 '下载,外链'")
    ps.add_argument("--mask", default=" ", help="匹配 --words 时的替换字符（默认空格直接抹除）")
    ps.add_argument("--replace", default="", help="精确映射替换，逗号分隔，如 '封号=feng号'")
    ps.add_argument("--no-backup", action="store_true", help="原地修改时不保留 _orig 备份")
    ps.set_defaults(func=cmd_strip_captions)

    args = p.parse_args()
    args.func(args)


if __name__ == "__main__":
    main()
