#!/usr/bin/env python3
"""
3:4 (1200x1600) & 4:3 (1600x1200) Cover Generator for koubo-tech-video.
Uses Apple Vision foreground cutout automatically on macOS (falls back to feathered studio blend on Windows/Linux).
Zero external APIs; auto-fits font size to canvas width so long Chinese headlines never clip or overflow.

Usage:
  python3 make_cover.py --video talk.mp4 --frame-time 0.6 --out-dir ./covers \
    --brand "工具实测" --hook "自媒体口播进阶玩法来了！" \
    --line1 "用 AI 给视频自动添加" --hero "MG 动画" \
    --punchline "不会 AE 也能做出专业级效果！" \
    [--ui-shot editor.png] [--chips "一句大白话生成,原生 4K 高清,零件级像改 PPT"]
"""
import argparse
import os
import platform
import subprocess
import sys
import tempfile
from PIL import Image, ImageDraw, ImageEnhance, ImageFilter, ImageFont


def load_heavy(size: int) -> ImageFont.FreeTypeFont:
    for path, idx in [
        ("/System/Library/Fonts/Hiragino Sans GB.ttc", 2),
        ("/System/Library/Fonts/PingFang.ttc", 2),
        ("/System/Library/Fonts/STHeiti Medium.ttc", 0),
        ("C:/Windows/Fonts/msyhbd.ttc", 0),
        ("/usr/share/fonts/opentype/noto/NotoSansCJK-Bold.ttc", 0),
    ]:
        if os.path.exists(path):
            try:
                return ImageFont.truetype(path, size, index=idx)
            except Exception:
                try:
                    return ImageFont.truetype(path, size)
                except Exception:
                    pass
    return ImageFont.load_default()


def fit_font(draw: ImageDraw.ImageDraw, text: str, max_size: int, max_width: int, min_size: int = 20) -> ImageFont.FreeTypeFont:
    size = max_size
    while size > min_size:
        font = load_heavy(size)
        if draw.textlength(text, font=font) <= max_width:
            return font
        size -= 2
    return load_heavy(min_size)


def try_macos_vision_cutout(in_png: str, out_png: str) -> bool:
    if platform.system() != "Darwin":
        return False
    # Pass paths via CommandLine.arguments (NEVER interpolate filenames into Swift code!)
    swift_code = """
import Foundation
import Vision
import CoreImage
import AppKit
guard CommandLine.arguments.count >= 3 else { exit(1) }
let inPath = CommandLine.arguments[1]
let outPath = CommandLine.arguments[2]
let url = URL(fileURLWithPath: inPath)
guard let ciImg = CIImage(contentsOf: url) else { exit(1) }
let req = VNGenerateForegroundInstanceMaskRequest()
let handler = VNImageRequestHandler(ciImage: ciImg)
try handler.perform([req])
guard let obs = req.results?.first else { exit(2) }
let maskBuf = try obs.generateScaledMaskForImage(forInstances: obs.allInstances, from: handler)
let maskCI = CIImage(cvPixelBuffer: maskBuf)
let filter = CIFilter(name: "CIBlendWithMask")!
filter.setValue(ciImg, forKey: kCIInputImageKey)
filter.setValue(CIImage.empty(), forKey: kCIInputBackgroundImageKey)
filter.setValue(maskCI, forKey: kCIInputMaskImageKey)
let outCI = filter.outputImage!.cropped(to: ciImg.extent)
let ctx = CIContext()
let cg = ctx.createCGImage(outCI, from: ciImg.extent)!
let rep = NSBitmapImageRep(cgImage: cg)
try rep.representation(using: .png, properties: [:])!.write(to: URL(fileURLWithPath: outPath))
"""
    res = subprocess.run(
        ["swift", "-e", swift_code, "--", in_png, out_png],
        stdout=subprocess.DEVNULL,
        stderr=subprocess.DEVNULL,
    )
    return res.returncode == 0 and os.path.exists(out_png)


def make_studio_bg(w: int, h: int) -> Image.Image:
    bg = Image.new("RGB", (w, h), (7, 12, 24))
    d = ImageDraw.Draw(bg)
    for y in range(h):
        t = y / h
        d.line([(0, y), (w, y)], fill=(int(7 + 6 * t), int(12 + 16 * t), int(24 + 14 * t)))
    grid = Image.new("RGBA", (w, h), (0, 0, 0, 0))
    dg = ImageDraw.Draw(grid)
    for gx in range(0, w, 64):
        dg.line([(gx, 0), (gx, h)], fill=(74, 222, 128, 16), width=1)
    for gy in range(0, h, 64):
        dg.line([(0, gy), (w, gy)], fill=(74, 222, 128, 16), width=1)
    glow = Image.new("RGBA", (w, h), (0, 0, 0, 0))
    dl = ImageDraw.Draw(glow)
    dl.ellipse([-int(w * 0.15), -int(h * 0.12), int(w * 0.68), int(h * 0.62)], fill=(37, 99, 235, 85))
    dl.ellipse([int(w * 0.32), int(h * 0.28), int(w * 1.12), int(h * 1.08)], fill=(34, 197, 94, 92))
    dl.ellipse([int(w * 0.02), int(h * 0.32), int(w * 0.58), int(h * 0.78)], fill=(255, 214, 10, 48))
    glow = glow.filter(ImageFilter.GaussianBlur(120))
    return Image.alpha_composite(Image.alpha_composite(bg.convert("RGBA"), grid), glow)


def draw_bold(d, xy, text, font, fill, stroke_w=0, shadow_off=(0, 8)):
    d.text((xy[0] + shadow_off[0], xy[1] + shadow_off[1]), text, font=font,
           fill=(0, 0, 0, 215), stroke_width=stroke_w, stroke_fill=(0, 0, 0, 180))
    d.text(xy, text, font=font, fill=fill, stroke_width=stroke_w, stroke_fill=(8, 12, 24, 255))


def load_portrait(src_png: str, cutout_ok: bool) -> Image.Image:
    im = Image.open(src_png).convert("RGBA")
    if cutout_ok and im.getbbox():
        im = im.crop(im.getbbox())
    rgb = ImageEnhance.Color(
        ImageEnhance.Brightness(ImageEnhance.Contrast(im.convert("RGB")).enhance(1.08)).enhance(1.03)
    ).enhance(1.06)
    out = rgb.convert("RGBA")
    out.putalpha(im.split()[3])
    return out


def render_3x4(por_raw, cutout_ok, ui_raw, args, out_path):
    w, h = 1200, 1600
    cv = make_studio_bg(w, h)
    if ui_raw is not None:
        ed1 = ui_raw.resize((860, 484), Image.Resampling.LANCZOS)
        card = Image.new("RGBA", (884, 508), (0, 0, 0, 0))
        ImageDraw.Draw(card).rounded_rectangle([0, 0, 883, 507], radius=24, fill=(14, 22, 42, 230), outline=(74, 222, 128, 180), width=4)
        card.paste(ed1, (12, 12))
        card = card.rotate(-5, resample=Image.Resampling.BICUBIC, expand=True)
        card.putalpha(card.split()[3].point(lambda a: int(a * 0.58)))
        cv.alpha_composite(card, (160, 680))

    p_h = 920
    p_w = int(por_raw.width * (p_h / por_raw.height))
    por1 = por_raw.resize((p_w, p_h), Image.Resampling.LANCZOS)
    px1, py1 = (w - p_w) // 2, h - p_h
    if cutout_ok:
        rim = Image.new("RGBA", por1.size, (74, 222, 128, 155))
        rim.putalpha(por1.split()[3])
        cv.alpha_composite(rim.filter(ImageFilter.GaussianBlur(34)), (px1, py1 - 6))
    else:
        mask = Image.new("L", por1.size, 255)
        dm = ImageDraw.Draw(mask)
        for y in range(220):
            dm.line([(0, y), (p_w, y)], fill=int(255 * ((y / 220.0) ** 1.5)))
        por1.putalpha(mask)
    cv.alpha_composite(por1, (px1, py1))

    d = ImageDraw.Draw(cv)
    safe_w = w - 96

    if args.brand:
        f_br = fit_font(d, args.brand, 34, safe_w - 60)
        bw = int(d.textlength(args.brand, font=f_br)) + 48
        bx0 = (w - bw) // 2
        d.rounded_rectangle([bx0, 44, bx0 + bw, 102], radius=16, fill=(74, 222, 128, 255))
        d.text((bx0 + 24, 54), args.brand, font=f_br, fill=(8, 16, 24, 255))

    if args.hook:
        f_hk = fit_font(d, args.hook, 82, safe_w)
        w_hk = d.textlength(args.hook, font=f_hk)
        draw_bold(d, (int((w - w_hk) / 2), 130), args.hook, f_hk, (74, 222, 128, 255), stroke_w=2)

    if args.line1:
        f_h1 = fit_font(d, args.line1, 82, safe_w)
        w_h1 = d.textlength(args.line1, font=f_h1)
        draw_bold(d, (int((w - w_h1) / 2), 240), args.line1, f_h1, (255, 255, 255, 255), stroke_w=2)

    if args.hero:
        f_he = fit_font(d, args.hero, 152, safe_w)
        w_he = d.textlength(args.hero, font=f_he)
        draw_bold(d, (int((w - w_he) / 2), 344), args.hero, f_he, (255, 214, 10, 255), stroke_w=4, shadow_off=(0, 12))

    if args.punchline:
        f_sub = fit_font(d, args.punchline, 52, safe_w - 80)
        w_sub = int(d.textlength(args.punchline, font=f_sub))
        sw = w_sub + 76
        sx0 = (w - sw) // 2
        d.rounded_rectangle([sx0, 538, sx0 + sw, 632], radius=24, fill=(255, 214, 10, 255))
        d.text((sx0 + 38, 557), args.punchline, font=f_sub, fill=(10, 14, 24, 255))

    # Render up to 3 feature chips cleanly in a centered bottom row (auto-scaled so none overflow!)
    chips = [c.strip() for c in args.chips.split(",") if c.strip()][:3]
    if chips:
        chip_size = 30
        gap = 18
        while chip_size > 18:
            f_ch = load_heavy(chip_size)
            total_w = sum(int(d.textlength(c, font=f_ch)) + 36 for c in chips) + gap * (len(chips) - 1)
            if total_w <= safe_w:
                break
            chip_size -= 2
        f_ch = load_heavy(chip_size)
        widths = [int(d.textlength(c, font=f_ch)) + 36 for c in chips]
        cx = (w - (sum(widths) + gap * (len(chips) - 1))) // 2
        colors = [(56, 189, 248, 255), (74, 222, 128, 255), (255, 214, 10, 255)]
        for idx, (txt, cw) in enumerate(zip(chips, widths)):
            d.rounded_rectangle([cx, 1492, cx + cw, 1554], radius=16, fill=(12, 20, 40, 236), outline=colors[idx % 3], width=3)
            d.text((cx + 18, 1506), txt, font=f_ch, fill=(245, 250, 255, 255))
            cx += cw + gap

    cv.convert("RGB").save(out_path, quality=96)


def render_4x3(por_raw, cutout_ok, ui_raw, args, out_path):
    w, h = 1600, 1200
    cv = make_studio_bg(w, h)
    if ui_raw is not None:
        ed2 = ui_raw.resize((700, 394), Image.Resampling.LANCZOS)
        card = Image.new("RGBA", (720, 414), (0, 0, 0, 0))
        ImageDraw.Draw(card).rounded_rectangle([0, 0, 719, 413], radius=22, fill=(14, 22, 42, 225), outline=(74, 222, 128, 180), width=4)
        card.paste(ed2, (10, 10))
        card = card.rotate(5, resample=Image.Resampling.BICUBIC, expand=True)
        card.putalpha(card.split()[3].point(lambda a: int(a * 0.54)))
        cv.alpha_composite(card, (820, 110))

    p_h = 980
    p_w = int(por_raw.width * (p_h / por_raw.height))
    por2 = por_raw.resize((p_w, p_h), Image.Resampling.LANCZOS)
    px2, py2 = w - p_w + 150, h - p_h
    if cutout_ok:
        rim = Image.new("RGBA", por2.size, (74, 222, 128, 165))
        rim.putalpha(por2.split()[3])
        cv.alpha_composite(rim.filter(ImageFilter.GaussianBlur(34)), (px2 - 6, py2 - 6))
    else:
        mask = Image.new("L", por2.size, 255)
        dm = ImageDraw.Draw(mask)
        for x in range(280):
            dm.line([(x, 0), (x, p_h)], fill=int(255 * ((x / 280.0) ** 1.5)))
        por2.putalpha(mask)
    cv.alpha_composite(por2, (px2, py2))

    scrim = Image.new("RGBA", (w, h), (0, 0, 0, 0))
    ds = ImageDraw.Draw(scrim)
    for x in range(1060):
        ds.line([(x, 0), (x, h)], fill=(7, 11, 22, int(185 * (1.0 - (x / 1060.0) ** 1.5))))
    cv = Image.alpha_composite(cv, scrim)

    d = ImageDraw.Draw(cv)
    left_max = 860

    if args.brand:
        f_br = fit_font(d, args.brand, 32, left_max - 50)
        bw = int(d.textlength(args.brand, font=f_br)) + 44
        d.rounded_rectangle([72, 74, 72 + bw, 130], radius=15, fill=(74, 222, 128, 255))
        d.text((94, 83), args.brand, font=f_br, fill=(8, 16, 24, 255))

    if args.hook:
        f_hk = fit_font(d, args.hook, 70, left_max)
        draw_bold(d, (72, 166), args.hook, f_hk, (74, 222, 128, 255), stroke_w=2)

    if args.line1:
        f_h1 = fit_font(d, args.line1, 78, left_max)
        draw_bold(d, (72, 276), args.line1, f_h1, (255, 255, 255, 255), stroke_w=2)

    if args.hero:
        f_he = fit_font(d, args.hero, 152, left_max - 50)
        d.rounded_rectangle([72, 418, 92, 592], radius=10, fill=(255, 214, 10, 255))
        draw_bold(d, (118, 410), args.hero, f_he, (255, 214, 10, 255), stroke_w=4, shadow_off=(0, 12))

    if args.punchline:
        f_sub = fit_font(d, args.punchline, 48, left_max - 76)
        w_sub = int(d.textlength(args.punchline, font=f_sub))
        d.rounded_rectangle([72, 668, 72 + w_sub + 72, 766], radius=24, fill=(255, 214, 10, 255))
        d.text((108, 690), args.punchline, font=f_sub, fill=(10, 14, 24, 255))

    chips = [c.strip() for c in args.chips.split(",") if c.strip()][:3]
    if chips:
        chip_size = 30
        gap = 18
        while chip_size > 18:
            f_ch = load_heavy(chip_size)
            total_w = sum(int(d.textlength(c, font=f_ch)) + 36 for c in chips) + gap * (len(chips) - 1)
            if total_w <= left_max:
                break
            chip_size -= 2
        f_ch = load_heavy(chip_size)
        cx = 72
        for ch in chips:
            cw = int(d.textlength(ch, font=f_ch)) + 36
            d.rounded_rectangle([cx, 838, cx + cw, 900], radius=16, fill=(16, 26, 52, 236), outline=(129, 140, 248, 230), width=2)
            d.text((cx + 18, 853), ch, font=f_ch, fill=(235, 242, 255, 255))
            cx += cw + gap

    cv.convert("RGB").save(out_path, quality=96)


def main():
    ap = argparse.ArgumentParser(description="Generate 3:4 & 4:3 covers from talking-head video or portrait")
    ap.add_argument("--video", default="", help="Talking-head video to extract portrait frame from")
    ap.add_argument("--frame-time", type=float, default=0.6, help="Timestamp (seconds) to extract portrait")
    ap.add_argument("--portrait", default="", help="Direct portrait PNG/JPG (overrides --video)")
    ap.add_argument("--ui-shot", default="", help="Optional software/UI screenshot to float behind speaker")
    ap.add_argument("--out-dir", required=True, help="Output directory")
    ap.add_argument("--prefix", default="cover", help="Output filename prefix")
    ap.add_argument("--brand", default="", help="Small top brand pill text")
    ap.add_argument("--hook", default="", help="Top large hook headline")
    ap.add_argument("--line1", default="", help="Main white headline")
    ap.add_argument("--hero", default="", help="Giant gold hero keyword")
    ap.add_argument("--punchline", default="", help="Bottom gold punchline bar")
    ap.add_argument("--chips", default="", help="Comma-separated feature chips (max 3)")
    args = ap.parse_args()

    os.makedirs(args.out_dir, exist_ok=True)
    ui_raw = None
    if args.ui_shot:
        if not os.path.exists(args.ui_shot):
            print(f"[ERROR] --ui-shot not found: {args.ui_shot}", file=sys.stderr)
            sys.exit(1)
        ui_raw = Image.open(args.ui_shot).convert("RGBA")

    raw_chips = [c.strip() for c in args.chips.split(",") if c.strip()]
    if len(raw_chips) > 3:
        print(f"[WARN] Only the first 3 chips are rendered (got {len(raw_chips)}).", file=sys.stderr)

    with tempfile.TemporaryDirectory() as td:
        raw_por = args.portrait
        if raw_por:
            if not os.path.exists(raw_por):
                print(f"[ERROR] --portrait not found: {raw_por}", file=sys.stderr)
                sys.exit(1)
        else:
            if not args.video or not os.path.exists(args.video):
                print("[ERROR] Provide an existing --video or --portrait", file=sys.stderr)
                sys.exit(1)
            raw_por = os.path.join(td, "frame.png")
            subprocess.run(["ffmpeg", "-y", "-ss", str(args.frame_time), "-i", args.video, "-frames:v", "1", raw_por],
                           check=True, stdout=subprocess.DEVNULL, stderr=subprocess.PIPE)

        cut_png = os.path.join(td, "cutout.png")
        cutout_ok = try_macos_vision_cutout(raw_por, cut_png)
        por_raw = load_portrait(cut_png if cutout_ok else raw_por, cutout_ok)

        p34 = os.path.join(args.out_dir, f"{args.prefix}_3x4.png")
        p43 = os.path.join(args.out_dir, f"{args.prefix}_4x3.png")
        render_3x4(por_raw, cutout_ok, ui_raw, args, p34)
        render_4x3(por_raw, cutout_ok, ui_raw, args, p43)
        print(f"COVER_OK (cutout={cutout_ok}): {p34} | {p43}")


if __name__ == "__main__":
    main()
