# 轻量模式（纯 Python + FFmpeg，0 视频模型、0 外部素材也能跑）

如果创作者**没有视频生成模型、没有外部视频素材、或者不想装 Node.js / Chrome / HyperFrames**，直接走轻量模式。只需要 **Python 3（含 Pillow）+ FFmpeg**，完全不依赖任何外部网站或收费 API。

## 三档无素材自适应：手里有什么就按哪档出片

开工前先看创作者手里有什么素材，自动选档，不卡流程：

| 档位 | 创作者手里有什么 | Agent 怎么出片 |
|---|---|---|
| **第 1 档：纯口播（0 素材、0 模型）** | 只有 1 条手机口播视频（可带 SRT） | 全片 100% 用纯代码渲染：`talking_card`（左侧现代 UI 悬浮卡）+ `quote_hero`（全屏金句+圆框人像）+ `compare_split`（痛点/前后左右对比）轮换，配自动字幕与 `3:4`/`4:3` 封面 |
| **第 2 档：口播 + 静态截图** | 口播 + 几张软件/网页/PPT 静态截图 | 在第 1 档基础上，对工具/界面段落启用 `ui_demo`（镜头推拉 + 光标移动点击 + 逐字打字 + 高亮框选 + 自动抹除促销横幅）与 `zoom_callout`（2.5× 局部红框放大） |
| **第 3 档：口播 + 外部素材/模型** | 创作者自己有 B-roll 视频、官方案例或生图/生视频结果 | 叠加 `grid_2x2_pip`（全屏 2×2 四案例 + 右下角圆形人物画中画）与 `broll_clip`（全屏慢放展示），自动避开底部字幕行 |

## 7 种内置镜头（JSON 剧本格式）

写一份 `storyboard.json`（数组或 `{"scenes": [...]}`），每个镜头指定 `type`、`start`、`end`（秒数，按口播逐字时间点对齐，首尾相接）：

```json
{
  "scenes": [
    {
      "type": "talking_card",
      "start": 0.0,
      "end": 4.0,
      "badge": "核心结论",
      "title": "不用 AE 也能做 MG 动效",
      "items": ["一句大白话出卡片", "原生 1080p 清晰不乱码", "静态图自动变丝滑演示"]
    },
    {
      "type": "quote_hero",
      "start": 4.0,
      "end": 7.5,
      "kicker": "自媒体口播进阶玩法",
      "headline": "用纯代码给口播自动加",
      "highlight": "MG 动画",
      "subline": "0 视频模型 · 0 外部素材也能出片",
      "pip": true
    },
    {
      "type": "ui_demo",
      "start": 7.5,
      "end": 12.0,
      "image": "assets/editor.png",
      "clean_rects": [[1635, 8, 1838, 58]],
      "zoom": 1.45,
      "zoom_center": [960, 440],
      "highlight_box": [1445, 70, 1906, 840],
      "cursor_from": [960, 500],
      "cursor_to": [1540, 815],
      "click_time": 1.2,
      "type_text": "把重点文字统一换成亮金色",
      "type_box": [1460, 790, 1890, 855]
    },
    {
      "type": "compare_split",
      "start": 12.0,
      "end": 16.0,
      "title": "批量换色 · 修改前后对比",
      "left_label": "修改前 · 默认白",
      "right_label": "修改后 · 亮金色",
      "left_items": ["动效卡片", "数据图表", "流程花字"],
      "right_items": ["动效卡片", "数据图表", "流程花字"],
      "pip": false
    }
  ]
}
```

其余可用镜头类型：
- `zoom_callout`：`image`、`banner`、`caption`、`crop_box`（相对比例 `[x0, y0, x1, y1]`），左侧全图红框 + 右侧 2.5× 局部放大。
- `grid_2x2_pip`：`title`、`tiles`（4 个 `{src, label, ss}`，支持图片或视频），全屏 1080p 2×2 清晰展示 + 右下角圆形人物画中画。
- `broll_clip`：`src`（图片或视频）、`ss`（起始秒数），全屏展示。
- `talking`：纯真人口播原画面。

## 运行命令

1. **生成成片 + 自动抽帧质检图**：

```bash
python3 skills/koubo-tech-video/scripts/lite_mg_engine.py \
  --video talk.mp4 \
  --storyboard storyboard.json \
  --out output_1080p.mp4 \
  --srt talk.srt \
  --qa qa_contact_sheet.png
```

说明：
- 音频强制从原口播 `talk.mp4` 整轨封装，且脚本会校验相邻场景必须首尾相接（误差不超过 0.05s），杜绝爆音和音画错位。
- 轻量模式固定输出 1920×1080、30fps、默认暗色科技网格底（不开运动模糊）；所有卡片、对比框、2×2 网格与 300px 圆形头像底边均严格收在 `y <= 870` 以上，把 `y=880` 以下整行干净留给字幕；如需微调圆形头像的脸部圆心，可在场景里传入 `"pip_center": [0.50, 0.35]`。
- `--srt` 可选（无音轨视频也兼容）；不传则输出无字幕母版。
- `--qa` 会自动按相对时间把每场中点抽帧拼成一张网格图，**交付前必须亲眼打开看一遍**。

2. **一键生成 `3:4` + `4:3` 高清封面**：

```bash
python3 skills/koubo-tech-video/scripts/make_cover.py \
  --video talk.mp4 \
  --frame-time 0.6 \
  --ui-shot assets/editor.png \
  --out-dir ./covers \
  --prefix final_cover \
  --brand "实测分享" \
  --hook "自媒体口播进阶玩法来了！" \
  --line1 "用 AI 给视频自动添加" \
  --hero "MG 动画" \
  --punchline "不会 AE 也能做出专业级效果！" \
  --chips "一句大白话生成,原生 4K 高清,零件级像改 PPT"
```

macOS 上会自动调用系统 Vision 抠人像并加轮廓光；Windows/Linux 上会自动退回平滑暗角融合，零额外依赖。
