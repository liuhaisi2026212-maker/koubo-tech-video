#!/usr/bin/env python3
"""
Lite MG Engine (Pure Python + Pillow + FFmpeg) for koubo-tech-video.
Zero video generation models, zero external websites, zero Node.js/Chrome/HyperFrames required.
All visual content stays strictly above y=870 (leaving y=880..1080 clean for subtitles);
circular speaker PiP uses diameter >= 300px with configurable face center (pip_center).

Usage:
  python3 lite_mg_engine.py --video talk.mp4 --storyboard storyboard.json --out final.mp4 [--srt subs.srt] [--qa qa.png]
"""
import argparse
import json
import math
import os
import re
import subprocess
import sys
import tempfile
from pathlib import Path
from PIL import Image, ImageDraw, ImageFont, ImageOps

W, H, FPS = 1920, 1080, 30


def ease(t: float) -> float:
    t = max(0.0, min(1.0, t))
    return t * t * (3.0 - 2.0 * t)


def load_font(size: int, bold: bool = True) -> ImageFont.FreeTypeFont:
    candidates = [
        ("/System/Library/Fonts/Hiragino Sans GB.ttc", 2 if bold else 0),
        ("/System/Library/Fonts/PingFang.ttc", 2 if bold else 0),
        ("/System/Library/Fonts/STHeiti Medium.ttc", 0),
        ("C:/Windows/Fonts/msyhbd.ttc" if bold else "C:/Windows/Fonts/msyh.ttc", 0),
        ("/usr/share/fonts/opentype/noto/NotoSansCJK-Bold.ttc", 0),
        ("/usr/share/fonts/truetype/noto/NotoSansCJK-Bold.ttc", 0),
    ]
    for path, idx in candidates:
        if os.path.exists(path):
            try:
                return ImageFont.truetype(path, size, index=idx)
            except Exception:
                try:
                    return ImageFont.truetype(path, size)
                except Exception:
                    pass
    return ImageFont.load_default()


def fit_font(draw: ImageDraw.ImageDraw, text: str, max_size: int, max_width: int, min_size: int = 18) -> ImageFont.FreeTypeFont:
    size = max_size
    while size > min_size:
        font = load_font(size)
        if draw.textlength(text, font=font) <= max_width:
            return font
        size -= 2
    return load_font(min_size)


def extract_video_frames(src: str, ss: float, n_frames: int, tw: int, th: int) -> list:
    dur = max(0.2, n_frames / FPS + 0.25)
    raw = subprocess.check_output([
        "ffmpeg", "-y", "-ss", f"{ss:.3f}", "-t", f"{dur:.3f}", "-i", src,
        "-vf", f"scale={tw}:{th}:force_original_aspect_ratio=increase,crop={tw}:{th},fps={FPS}",
        "-frames:v", str(n_frames), "-f", "rawvideo", "-pix_fmt", "rgb24", "-"
    ], stderr=subprocess.DEVNULL)
    fb = tw * th * 3
    cnt = len(raw) // fb
    if cnt == 0:
        return [Image.new("RGB", (tw, th), (14, 20, 36))] * n_frames
    frames = [Image.frombytes("RGB", (tw, th), raw[i * fb:(i + 1) * fb]) for i in range(cnt)]
    while len(frames) < n_frames:
        frames.append(frames[-1])
    return frames


def extract_pip_frames(src: str, ss: float, n_frames: int, diameter: int = 300, center_xy=None) -> list:
    """Crop a square centered on speaker's face (default [0.50, 0.35]) and resize to diameter >= 300px."""
    cx_r, cy_r = center_xy if center_xy and len(center_xy) == 2 else (0.50, 0.35)
    dur = max(0.2, n_frames / FPS + 0.25)
    # Clamp crop box safely inside frame bounds
    crop_expr = (
        f"crop=min(iw\\,ih):min(iw\\,ih):"
        f"max(0\\,min(iw-min(iw\\,ih)\\,iw*{cx_r:.3f}-min(iw\\,ih)/2)):"
        f"max(0\\,min(ih-min(iw\\,ih)\\,ih*{cy_r:.3f}-min(iw\\,ih)/2))"
    )
    raw = subprocess.check_output([
        "ffmpeg", "-y", "-ss", f"{ss:.3f}", "-t", f"{dur:.3f}", "-i", src,
        "-vf", f"{crop_expr},scale={diameter}:{diameter},fps={FPS}",
        "-frames:v", str(n_frames), "-f", "rawvideo", "-pix_fmt", "rgb24", "-"
    ], stderr=subprocess.DEVNULL)
    fb = diameter * diameter * 3
    cnt = len(raw) // fb
    if cnt == 0:
        return [Image.new("RGB", (diameter, diameter), (20, 28, 48))] * n_frames
    frames = [Image.frombytes("RGB", (diameter, diameter), raw[i * fb:(i + 1) * fb]) for i in range(cnt)]
    while len(frames) < n_frames:
        frames.append(frames[-1])
    return frames


def make_dark_grid_bg(w: int = W, h: int = H) -> Image.Image:
    bg = Image.new("RGB", (w, h), (10, 15, 30))
    d = ImageDraw.Draw(bg)
    for y in range(h):
        t = y / h
        d.line([(0, y), (w, y)], fill=(int(10 + 7 * t), int(15 + 11 * t), int(30 + 20 * t)))
    ov = Image.new("RGBA", (w, h), (0, 0, 0, 0))
    dg = ImageDraw.Draw(ov)
    for gx in range(0, w, 56):
        dg.line([(gx, 0), (gx, h)], fill=(56, 189, 248, 16), width=1)
    for gy in range(0, h, 56):
        dg.line([(0, gy), (w, gy)], fill=(56, 189, 248, 16), width=1)
    return Image.alpha_composite(bg.convert("RGBA"), ov).convert("RGB")


def cam_crop(frame: Image.Image, zoom: float, cx: float, cy: float) -> Image.Image:
    if zoom <= 1.001:
        return frame
    cw = W / zoom
    ch = H / zoom
    x0 = max(0.0, min(W - cw, cx - cw / 2.0))
    y0 = max(0.0, min(H - ch, cy - ch / 2.0))
    return frame.crop((int(x0), int(y0), int(x0 + cw), int(y0 + ch))).resize((W, H), Image.Resampling.BILINEAR)


def paste_circular_pip(frame: Image.Image, pip_im: Image.Image, px: int = 1560, py: int = 550) -> Image.Image:
    """Paste circular PiP (diameter >= 300px) keeping bottom edge <= y=865 (safely above y=880 subtitle line!)."""
    d_sz = pip_im.size[0]
    py = min(py, 865 - d_sz)
    mask = Image.new("L", (d_sz, d_sz), 0)
    ImageDraw.Draw(mask).ellipse([0, 0, d_sz - 1, d_sz - 1], fill=255)
    out = frame.copy()
    out.paste(pip_im, (px, py), mask)
    ov = Image.new("RGBA", (W, H), (0, 0, 0, 0))
    dr = ImageDraw.Draw(ov)
    dr.ellipse([px - 5, py - 5, px + d_sz + 5, py + d_sz + 5], outline=(56, 189, 248, 255), width=6)
    dr.ellipse([px - 9, py - 9, px + d_sz + 9, py + d_sz + 9], outline=(56, 189, 248, 85), width=4)
    return Image.alpha_composite(out.convert("RGBA"), ov).convert("RGB")


def draw_cursor(frame: Image.Image, x: int, y: int, ripple_age: float = -1.0) -> Image.Image:
    ov = Image.new("RGBA", (W, H), (0, 0, 0, 0))
    d = ImageDraw.Draw(ov)
    if 0.0 <= ripple_age <= 0.45:
        r = int(12 + 46 * (ripple_age / 0.45))
        a = int(220 * (1.0 - ripple_age / 0.45))
        d.ellipse([x - r, y - r, x + r, y + r], outline=(255, 214, 10, a), width=4)
    pts = [(x, y), (x, y + 32), (x + 8, y + 24), (x + 15, y + 36), (x + 20, y + 33), (x + 13, y + 21), (x + 24, y + 21)]
    d.polygon(pts, fill=(255, 255, 255, 255), outline=(12, 16, 28, 255))
    return Image.alpha_composite(frame.convert("RGBA"), ov).convert("RGB")


def encode_segment(out_mp4: str, frame_iter, n_frames: int):
    proc = subprocess.Popen([
        "ffmpeg", "-y", "-f", "rawvideo", "-pix_fmt", "rgb24",
        "-s", f"{W}x{H}", "-r", str(FPS), "-i", "-",
        "-frames:v", str(n_frames), "-an",
        "-c:v", "libx264", "-preset", "medium", "-crf", "16", "-pix_fmt", "yuv420p",
        "-video_track_timescale", "30000", out_mp4
    ], stdin=subprocess.PIPE, stdout=subprocess.DEVNULL, stderr=subprocess.PIPE)
    for im in frame_iter:
        proc.stdin.write(im.tobytes())
    proc.stdin.close()
    err = proc.stderr.read().decode(errors="ignore")
    proc.wait()
    if proc.returncode != 0:
        raise RuntimeError(f"FFmpeg encode failed for {out_mp4}: {err[-400:]}")


# ==============================================================================
# 7 BUILT-IN LITE MG SCENE RENDERERS (ALL VISUALS STRICTLY ABOVE y=870!)
# ==============================================================================
def render_scene(scene: dict, talk_video: str, out_mp4: str, bg_grid: Image.Image):
    stype = scene["type"]
    start = float(scene["start"])
    end = float(scene["end"])
    dur = max(0.1, end - start)
    n_frames = max(1, int(round(dur * FPS)))
    pip_center = scene.get("pip_center")

    f_badge = load_font(24)
    f_head = load_font(44)
    f_sub = load_font(32)
    f_small = load_font(26)

    if stype == "talking_card":
        talk = extract_video_frames(talk_video, start, n_frames, W, H)
        badge = scene.get("badge", "")
        title = scene.get("title", "")
        items = scene.get("items", [])[:5]

        def gen():
            for f in range(n_frames):
                t = f / FPS
                frame = talk[f].copy()
                ov = Image.new("RGBA", (W, H), (0, 0, 0, 0))
                d = ImageDraw.Draw(ov)
                slide = ease(min(1.0, t / 0.35))
                card_w = 560
                ox = int(-card_w + (card_w + 48) * slide)
                card_h = min(760, 168 + len(items) * 86)
                d.rounded_rectangle([ox, 80, ox + card_w, 80 + card_h], radius=22,
                                    fill=(16, 22, 42, 232), outline=(129, 140, 248, 210), width=3)
                if badge:
                    fb = fit_font(d, badge, 24, card_w - 86)
                    bw = int(d.textlength(badge, font=fb)) + 34
                    d.rounded_rectangle([ox + 26, 102, ox + 26 + bw, 146], radius=12, fill=(34, 197, 94, 245))
                    d.text((ox + 43, 109), badge, font=fb, fill=(10, 16, 26, 255))
                if title:
                    ft = fit_font(d, title, 44, card_w - 52)
                    d.text((ox + 26, 162), title, font=ft, fill=(255, 255, 255, 255))
                active_idx = int((t / dur) * max(1, len(items)))
                for idx, item in enumerate(items):
                    iy = 236 + idx * 82
                    if iy + 68 > 855:
                        break
                    is_on = idx == min(active_idx, len(items) - 1)
                    fill_c = (44, 36, 14, 242) if is_on else (24, 32, 58, 220)
                    out_c = (255, 214, 10, 255) if is_on else (76, 90, 124, 180)
                    txt_c = (255, 214, 10, 255) if is_on else (225, 232, 248, 255)
                    d.rounded_rectangle([ox + 26, iy, ox + card_w - 26, iy + 68], radius=14, fill=fill_c, outline=out_c, width=3 if is_on else 2)
                    fi = fit_font(d, item, 32, card_w - 96)
                    d.text((ox + 48, iy + 16), item, font=fi, fill=txt_c)
                yield Image.alpha_composite(frame.convert("RGBA"), ov).convert("RGB")

        encode_segment(out_mp4, gen(), n_frames)

    elif stype == "quote_hero":
        use_pip = scene.get("pip", True)
        pip_frames = extract_pip_frames(talk_video, start, n_frames, 300, pip_center) if use_pip else None
        kicker = scene.get("kicker", "")
        headline = scene.get("headline", "")
        highlight = scene.get("highlight", "")
        subline = scene.get("subline", "")

        def gen():
            for f in range(n_frames):
                t = f / FPS
                p = ease(min(1.0, t / 0.4))
                frame = bg_grid.copy()
                ov = Image.new("RGBA", (W, H), (0, 0, 0, 0))
                d = ImageDraw.Draw(ov)
                dy = int(28 * (1.0 - p))
                max_w = 1360 if use_pip else 1640
                if kicker:
                    fk = fit_font(d, kicker, 32, max_w - 60)
                    kw = int(d.textlength(kicker, font=fk)) + 52
                    d.rounded_rectangle([140, 130 + dy, 140 + kw, 190 + dy], radius=16, fill=(22, 46, 78, 238), outline=(56, 189, 248, 240), width=3)
                    d.text((166, 142 + dy), kicker, font=fk, fill=(186, 230, 253, 255))
                if headline:
                    fh = fit_font(d, headline, 78, max_w)
                    d.text((140, 240 + dy), headline, font=fh, fill=(255, 255, 255, 255))
                if highlight:
                    fhe = fit_font(d, highlight, 120, max_w - 60)
                    d.rounded_rectangle([140, 376 + dy, 162, 516 + dy], radius=10, fill=(255, 214, 10, 255))
                    d.text((186, 372 + dy), highlight, font=fhe, fill=(255, 214, 10, 255))
                if subline:
                    fs = fit_font(d, subline, 44, max_w - 72)
                    sw = int(d.textlength(subline, font=fs)) + 72
                    d.rounded_rectangle([140, 588 + dy, 140 + sw, 674 + dy], radius=20, fill=(255, 214, 10, 248))
                    d.text((176, 606 + dy), subline, font=fs, fill=(12, 16, 26, 255))
                frame = Image.alpha_composite(frame.convert("RGBA"), ov).convert("RGB")
                if use_pip and pip_frames:
                    frame = paste_circular_pip(frame, pip_frames[f], px=1560, py=550)
                yield cam_crop(frame, 1.0 + 0.03 * (t / dur), W / 2, H / 2)

        encode_segment(out_mp4, gen(), n_frames)

    elif stype == "compare_split":
        use_pip = scene.get("pip", False)
        pip_frames = extract_pip_frames(talk_video, start, n_frames, 300, pip_center) if use_pip else None
        title = scene.get("title", "修改前后对比")
        left_label = scene.get("left_label", "修改前")
        right_label = scene.get("right_label", "修改后")
        left_items = scene.get("left_items", [])
        right_items = scene.get("right_items", [])

        def gen():
            for f in range(n_frames):
                t = f / FPS
                frame = bg_grid.copy()
                ov = Image.new("RGBA", (W, H), (0, 0, 0, 0))
                d = ImageDraw.Draw(ov)
                ft = fit_font(d, title, 44, 1500)
                tw = d.textlength(title, font=ft)
                d.text((int((W - tw) / 2), 62), title, font=ft, fill=(255, 255, 255, 255))

                # Left card (bottom y=830 <= 870!)
                d.rounded_rectangle([130, 154, 880, 830], radius=24, fill=(20, 26, 48, 240), outline=(110, 124, 160, 220), width=3)
                fl = fit_font(d, left_label, 32, 620)
                lw = int(d.textlength(left_label, font=fl)) + 64
                d.rounded_rectangle([505 - lw // 2, 188, 505 + lw // 2, 248], radius=14, fill=(46, 56, 90, 245))
                d.text((505 - lw // 2 + 32, 200), left_label, font=fl, fill=(235, 240, 255, 255))
                for i, txt in enumerate(left_items[:4]):
                    y0 = 294 + i * 116
                    d.rounded_rectangle([185, y0, 825, y0 + 88], radius=16, fill=(26, 34, 64, 240), outline=(129, 140, 248, 210), width=3)
                    fi = fit_font(d, txt, 32, 580)
                    d.text((220, y0 + 24), txt, font=fi, fill=(255, 255, 255, 255))

                # Center gold arrow
                d.polygon([(936, 462), (986, 495), (936, 528)], fill=(255, 214, 10, 255))

                # Right card (bottom y=830 <= 870!)
                d.rounded_rectangle([1040, 154, 1790, 830], radius=24, fill=(38, 30, 12, 246), outline=(255, 214, 10, 255), width=5)
                fr = fit_font(d, right_label, 32, 620)
                rw = int(d.textlength(right_label, font=fr)) + 64
                d.rounded_rectangle([1415 - rw // 2, 188, 1415 + rw // 2, 248], radius=14, fill=(255, 214, 10, 255))
                d.text((1415 - rw // 2 + 32, 200), right_label, font=fr, fill=(14, 18, 28, 255))
                for i, txt in enumerate(right_items[:4]):
                    y0 = 294 + i * 116
                    d.rounded_rectangle([1095, y0, 1735, y0 + 88], radius=16, fill=(52, 40, 14, 246), outline=(255, 214, 10, 255), width=3)
                    fi = fit_font(d, txt, 32, 580)
                    d.text((1130, y0 + 24), txt, font=fi, fill=(255, 214, 10, 255))

                frame = Image.alpha_composite(frame.convert("RGBA"), ov).convert("RGB")
                if use_pip and pip_frames:
                    frame = paste_circular_pip(frame, pip_frames[f], px=1560, py=550)
                yield cam_crop(frame, 1.0 + 0.04 * ease(min(1.0, t / 0.8)), W / 2, 495)

        encode_segment(out_mp4, gen(), n_frames)

    elif stype == "ui_demo":
        shot = Image.open(scene["image"]).convert("RGB").resize((W, H), Image.Resampling.LANCZOS)
        ds = ImageDraw.Draw(shot)
        for rx0, ry0, rx1, ry1 in scene.get("clean_rects", []):
            sample_x = max(0, rx0 - 12)
            sample_y = min(H - 1, (ry0 + ry1) // 2)
            ds.rectangle([rx0, ry0, rx1, ry1], fill=shot.getpixel((sample_x, sample_y)))

        zoom_to = float(scene.get("zoom", 1.35))
        zx, zy = scene.get("zoom_center", [960, 500])
        hl_box = scene.get("highlight_box")
        cur_from = scene.get("cursor_from", [960, 500])
        cur_to = scene.get("cursor_to")
        click_t = float(scene.get("click_time", dur * 0.35))
        type_text = scene.get("type_text", "")
        type_box = scene.get("type_box")

        def gen():
            for f in range(n_frames):
                t = f / FPS
                frame = shot.copy()
                ov = Image.new("RGBA", (W, H), (0, 0, 0, 0))
                d = ImageDraw.Draw(ov)

                if hl_box and t >= 0.35:
                    d.rounded_rectangle(hl_box, radius=12, outline=(255, 214, 10, 255), width=6)

                if type_text and type_box and t >= click_t:
                    tx0, ty0, tx1, ty1 = type_box
                    d.rounded_rectangle(type_box, radius=10, fill=(18, 24, 42, 245), outline=(56, 189, 248, 255), width=3)
                    n_ch = int(min(len(type_text), max(0, (t - click_t) / max(0.5, dur * 0.45) * len(type_text))))
                    shown = type_text[:n_ch] + ("|" if int(t * 3) % 2 == 0 and n_ch < len(type_text) else "")
                    ft = fit_font(d, shown, 26, max(80, tx1 - tx0 - 32))
                    d.text((tx0 + 18, ty0 + 14), shown, font=ft, fill=(248, 250, 255, 255))

                frame = Image.alpha_composite(frame.convert("RGBA"), ov).convert("RGB")
                if cur_to:
                    cp = ease(min(1.0, t / max(0.2, click_t)))
                    cx = int(cur_from[0] + (cur_to[0] - cur_from[0]) * cp)
                    cy = int(cur_from[1] + (cur_to[1] - cur_from[1]) * cp)
                    frame = draw_cursor(frame, cx, cy, t - click_t)

                zp = ease(min(1.0, t / 0.85))
                z = 1.0 + (zoom_to - 1.0) * zp
                fx = W / 2 + (zx - W / 2) * zp
                fy = H / 2 + (zy - H / 2) * zp
                yield cam_crop(frame, z, fx, fy)

        encode_segment(out_mp4, gen(), n_frames)

    elif stype == "zoom_callout":
        img = Image.open(scene["image"]).convert("RGB")
        banner = scene.get("banner", "关键细节局部放大")
        caption = scene.get("caption", "2.5× 局部放大细节")
        crop_rel = scene.get("crop_box", [0.1, 0.2, 0.55, 0.65])
        iw, ih = img.size
        pl_h = 660
        pl_w = min(640, int(iw * (pl_h / ih)))
        poster = img.resize((pl_w, pl_h), Image.Resampling.LANCZOS)
        # Preserve aspect ratio inside 660x500 box (no stretching distortion!)
        raw_crop = img.crop((int(iw * crop_rel[0]), int(ih * crop_rel[1]), int(iw * crop_rel[2]), int(ih * crop_rel[3])))
        fitted_crop = ImageOps.contain(raw_crop, (660, 500), method=Image.Resampling.LANCZOS)
        crop_box_canvas = Image.new("RGB", (660, 500), (14, 18, 32))
        crop_box_canvas.paste(fitted_crop, ((660 - fitted_crop.width) // 2, (500 - fitted_crop.height) // 2))

        def gen():
            for f in range(n_frames):
                t = f / FPS
                bg = bg_grid.copy()
                d = ImageDraw.Draw(bg)
                d.rounded_rectangle([140, 44, 1780, 122], radius=16, fill=(38, 22, 34), outline=(248, 113, 113), width=3)
                fb = fit_font(d, banner, 44, 1560)
                d.text((186, 58), banner, font=fb, fill=(255, 255, 255))
                lx, ly = 190, 156
                bg.paste(poster, (lx, ly))
                rx0, ry0 = lx + int(pl_w * crop_rel[0]), ly + int(pl_h * crop_rel[1])
                rx1, ry1 = lx + int(pl_w * crop_rel[2]), ly + int(pl_h * crop_rel[3])
                pulse = 4 + int(2 * abs(math.sin(t * 6.0)))
                d.rounded_rectangle([rx0, ry0, rx1, ry1], radius=8, outline=(239, 68, 68), width=pulse)
                d.line([rx1 + 10, (ry0 + ry1) // 2, 955, 435], fill=(239, 68, 68), width=5)
                zx, zy = 980, 180
                bg.paste(crop_box_canvas, (zx, zy))
                d.rounded_rectangle([zx - 4, zy - 4, zx + 664, zy + 504], radius=16, outline=(239, 68, 68), width=5)
                d.rounded_rectangle([zx, zy + 522, zx + 660, zy + 602], radius=14, fill=(185, 28, 28))
                fc = fit_font(d, caption, 32, 600)
                d.text((zx + 36, zy + 544), caption, font=fc, fill=(255, 255, 255))
                yield cam_crop(bg, 1.0 + 0.04 * (t / dur), 960, 480)

        encode_segment(out_mp4, gen(), n_frames)

    elif stype == "grid_2x2_pip":
        # Strictly above y=870! Row 1: y=108..466 (358px), Row 2: y=496..854 (358px) -> bottom y=854 <= 870!
        tw, th = 740, 358
        tiles_cfg = scene["tiles"][:4]
        tile_frames = []
        for tc in tiles_cfg:
            src = tc["src"]
            if src.lower().endswith((".png", ".jpg", ".jpeg", ".webp")):
                im = Image.open(src).convert("RGB").resize((tw, th), Image.Resampling.LANCZOS)
                tile_frames.append([im] * n_frames)
            else:
                tile_frames.append(extract_video_frames(src, float(tc.get("ss", 0.0)), n_frames, tw, th))
        pip_frames = extract_pip_frames(talk_video, start, n_frames, 300, pip_center)
        title = scene.get("title", "高频适用场景")
        pos = [(64, 108), (826, 108), (64, 496), (826, 496)]

        def gen():
            for f in range(n_frames):
                t = f / FPS
                frame = bg_grid.copy()
                ov = Image.new("RGBA", (W, H), (0, 0, 0, 0))
                d = ImageDraw.Draw(ov)
                ft = fit_font(d, title, 44, 1500)
                d.text((64, 34), title, font=ft, fill=(255, 255, 255, 255))
                active_i = min(len(tiles_cfg) - 1, int((t / dur) * len(tiles_cfg)))
                for i, tc in enumerate(tiles_cfg):
                    x0, y0 = pos[i]
                    is_on = (i == active_i)
                    frame.paste(tile_frames[i][f], (x0, y0))
                    if not is_on:
                        d.rectangle([x0, y0, x0 + tw, y0 + th], fill=(8, 12, 24, 55))
                    d.rounded_rectangle([x0 - 4, y0 - 4, x0 + tw + 4, y0 + th + 4], radius=14,
                                        outline=(255, 214, 10, 255) if is_on else (78, 92, 128, 200), width=6 if is_on else 2)
                    lbl = tc.get("label", "")
                    if lbl:
                        fl = fit_font(d, lbl, 30, tw - 48)
                        pw = int(d.textlength(lbl, font=fl)) + 36
                        d.rounded_rectangle([x0 + 14, y0 + 14, x0 + 14 + pw, y0 + 60], radius=12,
                                            fill=(255, 214, 10, 242) if is_on else (16, 22, 42, 224))
                        d.text((x0 + 32, y0 + 19), lbl, font=fl, fill=(14, 18, 30, 255) if is_on else (235, 240, 255, 255))
                frame = Image.alpha_composite(frame.convert("RGBA"), ov).convert("RGB")
                # Circular PiP cleanly on the right column (x=1590, y=550, diameter=300 -> bottom y=850 <= 870!)
                yield paste_circular_pip(frame, pip_frames[f], px=1590, py=550)

        encode_segment(out_mp4, gen(), n_frames)

    elif stype == "broll_clip":
        src = scene["src"]
        ss = float(scene.get("ss", 0.0))
        if src.lower().endswith((".png", ".jpg", ".jpeg", ".webp")):
            im = Image.open(src).convert("RGB").resize((W, H), Image.Resampling.LANCZOS)
            encode_segment(out_mp4, (cam_crop(im, 1.0 + 0.05 * (f / max(1, n_frames)), W / 2, H / 2) for f in range(n_frames)), n_frames)
        else:
            frames = extract_video_frames(src, ss, n_frames, W, H)
            encode_segment(out_mp4, iter(frames), n_frames)

    else:
        talk = extract_video_frames(talk_video, start, n_frames, W, H)
        encode_segment(out_mp4, iter(talk), n_frames)


def burn_srt(in_mp4: str, srt_path: str, out_mp4: str, time_offset: float = 0.0):
    """Burn centered captions cleanly inside y=880..1080 subtitle zone; handles silent videos via -map 1:a:0?."""
    pat = re.compile(r"(\d{2}):(\d{2}):(\d{2}),(\d{3}) --> (\d{2}):(\d{2}):(\d{2}),(\d{3})")
    entries = []
    for blk in Path(srt_path).read_text(encoding="utf-8").strip().split("\n\n"):
        lines = [l.strip() for l in blk.splitlines() if l.strip()]
        if len(lines) >= 3:
            m = pat.search(lines[1])
            if m:
                g = [int(x) for x in m.groups()]
                t0 = g[0] * 3600 + g[1] * 60 + g[2] + g[3] / 1000.0 - time_offset
                t1 = g[4] * 3600 + g[5] * 60 + g[6] + g[7] / 1000.0 - time_offset
                entries.append((t0, t1, " ".join(lines[2:])))

    total_f = int(subprocess.check_output([
        "ffprobe", "-v", "error", "-count_frames", "-select_streams", "v:0",
        "-show_entries", "stream=nb_read_frames", "-of", "default=nw=1:nk=1", in_mp4
    ]).decode().strip())

    dec = subprocess.Popen([
        "ffmpeg", "-i", in_mp4, "-f", "rawvideo", "-pix_fmt", "rgb24", "-"
    ], stdout=subprocess.PIPE, stderr=subprocess.DEVNULL)
    enc = subprocess.Popen([
        "ffmpeg", "-y", "-f", "rawvideo", "-pix_fmt", "rgb24", "-s", f"{W}x{H}", "-r", str(FPS), "-i", "-",
        "-i", in_mp4, "-map", "0:v:0", "-map", "1:a:0?",
        "-c:v", "libx264", "-preset", "medium", "-crf", "16", "-pix_fmt", "yuv420p",
        "-c:a", "copy", "-movflags", "+faststart", out_mp4
    ], stdin=subprocess.PIPE, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)

    fb = W * H * 3
    for f in range(total_f):
        raw = dec.stdout.read(fb)
        if len(raw) < fb:
            break
        t = f / FPS
        txt = ""
        for t0, t1, s in entries:
            if t0 <= t < t1:
                txt = s
                break
        if txt:
            im = Image.frombytes("RGB", (W, H), raw)
            ov = Image.new("RGBA", (W, H), (0, 0, 0, 0))
            d = ImageDraw.Draw(ov)
            font = fit_font(d, txt, 44, W - 160)
            tw = int(d.textlength(txt, font=font))
            px0 = (W - tw) // 2 - 26
            # Cleanly inside y=880..1080 subtitle zone!
            d.rounded_rectangle([px0, 932, px0 + tw + 52, 1004], radius=14, fill=(10, 14, 24, 196))
            d.text(((W - tw) // 2, 942), txt, font=font, fill=(255, 255, 255, 255))
            im = Image.alpha_composite(im.convert("RGBA"), ov).convert("RGB")
            enc.stdin.write(im.tobytes())
        else:
            enc.stdin.write(raw)

    dec.stdout.close()
    enc.stdin.close()
    dec.wait()
    enc.wait()
    if enc.returncode != 0:
        raise RuntimeError(f"burn_srt failed (rc={enc.returncode})")


def build_qa_sheet(video_mp4: str, scenes: list, qa_png: str):
    """Sample midpoint of each scene using RELATIVE timestamp (handles non-zero start storyboards!)."""
    base_start = float(scenes[0]["start"])
    thumbs = []
    with tempfile.TemporaryDirectory() as td:
        for i, sc in enumerate(scenes[:9]):
            mid = ((float(sc["start"]) + float(sc["end"])) / 2.0) - base_start
            mid = max(0.0, mid)
            p = os.path.join(td, f"q{i}.png")
            subprocess.run(["ffmpeg", "-y", "-ss", f"{mid:.2f}", "-i", video_mp4, "-frames:v", "1", "-vf", "scale=480:270", p],
                           check=True, stdout=subprocess.DEVNULL, stderr=subprocess.PIPE)
            if os.path.exists(p):
                thumbs.append(Image.open(p).convert("RGB"))
    if not thumbs:
        return
    cols = min(3, len(thumbs))
    rows = math.ceil(len(thumbs) / cols)
    sheet = Image.new("RGB", (cols * 480, rows * 270), (10, 14, 24))
    for i, im in enumerate(thumbs):
        sheet.paste(im, ((i % cols) * 480, (i // cols) * 270))
    sheet.save(qa_png)


def validate_scenes(scenes: list):
    if not scenes:
        raise ValueError("Storyboard has no scenes")
    for i, sc in enumerate(scenes):
        s, e = float(sc["start"]), float(sc["end"])
        if e <= s:
            raise ValueError(f"Scene {i} has invalid time range: {s} -> {e}")
        if i > 0:
            prev_e = float(scenes[i - 1]["end"])
            if abs(s - prev_e) > 0.05:
                raise ValueError(
                    f"Timeline gap/overlap between scene {i-1} (end={prev_e}) and scene {i} (start={s}). "
                    "Scenes must be contiguous to preserve master audio sync."
                )
        if sc["type"] in {"ui_demo", "compare_split", "zoom_callout", "grid_2x2_pip"} and (e - s) < 2.0:
            print(f"[QA WARNING] Scene {i} ({sc['type']}) is only {e - s:.2f}s (< 2.0s) — risk of flashing too fast!")


def main():
    ap = argparse.ArgumentParser(description="Lite MG Engine (Pure Python + FFmpeg, zero external APIs)")
    ap.add_argument("--video", required=True, help="Source talking-head MP4")
    ap.add_argument("--storyboard", required=True, help="JSON storyboard file")
    ap.add_argument("--out", required=True, help="Output 1080p MP4")
    ap.add_argument("--srt", default="", help="Optional SRT subtitle file to burn in")
    ap.add_argument("--qa", default="", help="Optional QA contact sheet PNG path")
    args = ap.parse_args()

    scenes = json.loads(Path(args.storyboard).read_text(encoding="utf-8"))
    if isinstance(scenes, dict):
        scenes = scenes.get("scenes", [])
    validate_scenes(scenes)

    base_start = float(scenes[0]["start"])
    bg_grid = make_dark_grid_bg()
    with tempfile.TemporaryDirectory() as td:
        seg_files = []
        for i, sc in enumerate(scenes):
            seg_out = os.path.join(td, f"seg_{i:03d}.mp4")
            render_scene(sc, args.video, seg_out, bg_grid)
            seg_files.append(seg_out)
            print(f"Rendered scene {i+1}/{len(scenes)}: {sc['type']} ({sc['start']}s -> {sc['end']}s)")

        concat_txt = os.path.join(td, "concat.txt")
        Path(concat_txt).write_text("\n".join(f"file '{p}'" for p in seg_files) + "\n", encoding="utf-8")

        clean_out = os.path.join(td, "clean.mp4") if args.srt else args.out
        total_dur = float(scenes[-1]["end"]) - base_start
        subprocess.run([
            "ffmpeg", "-y", "-f", "concat", "-safe", "0", "-i", concat_txt,
            "-ss", f"{base_start:.3f}", "-t", f"{total_dur:.3f}", "-i", args.video,
            "-map", "0:v:0", "-map", "1:a:0?",
            "-c:v", "copy", "-c:a", "aac", "-b:a", "192k", "-shortest", "-movflags", "+faststart", clean_out
        ], check=True, stdout=subprocess.DEVNULL, stderr=subprocess.PIPE)

        if args.srt:
            burn_srt(clean_out, args.srt, args.out, time_offset=base_start)

    if args.qa:
        build_qa_sheet(args.out, scenes, args.qa)
        print("QA sheet saved:", args.qa)
    print("LITE_MG_DONE:", args.out)


if __name__ == "__main__":
    main()
