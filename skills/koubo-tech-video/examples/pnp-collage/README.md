# 示例：P 等于 NP 吗 · 拼贴版

同一条口播（1 分 58 秒）的第二个版本。暗色光影版出了正式版之后，创作者说暗色底“不是特别喜欢”，于是先出三张风格静图让他挑，他选了拼贴悬赏令；先做开头 10 秒小样，再铺满全片。

## 文件

| 文件 | 是什么 |
|---|---|
| `style-stills.html` | 三张风格静图的源码：层叠红剪纸、皮影剪影、拼贴悬赏令。同一句开头，人像位置一样，只比风格。用 `hyperframes snapshot --at 0.5,1.5,2.5` 截图 |
| `template.tpl` | 拼贴版整片模板（单文件，1920×1080）。放进工程的 `tools/template.tpl`，用 `tools/build.py` 生成 `index.html` |
| `cues.txt` | 这条口播的词表 |

## 模板里的零件

- `PAGE(id, 时间)`：换段时新的一页纸拍下来，盖住上一页。
- `SLAP(选择器, 时间, {y, x, n, d, e})`：东西一顿一顿拍上来；`n` 是几步，`e` 是最后的大小。
- `RZ(id, 文字, 字号)` 和 `LETTERS(id, 时间)`：勒索信字，逐字拍上。
- `STAMP`、`JOLT`、`conf()`：盖章、画面震一下、撒纸屑。
- `host('F'|'R'|'C'|'O', 时间)`：人用大相框 / 右框 / 角落圆形 / 让开。默认右框，只有整屏大字时才让开。
- `BG(id, 时间)`：人用大相框时背后换彩纸。

## 怎么跑

1. `scripts/setup.sh` 建工程，`scripts/prepare_media.sh` 处理口播视频；字体另外需要 `LXGWMarkerGothic-Regular.ttf`（霞鹜漫黑，OFL）放进 `assets/fonts/`。
2. 改 `cues.txt` 成你的原话，跑 `python3 tools/cues.py work/vo.json cues.txt`。
3. 把 `template.tpl` 放进 `tools/`，跑 `python3 tools/build.py`。
4. 草稿 `hyperframes render -f 30 -q draft`；正式版 `hyperframes render -f 60 -q high`（两分钟 3 分半）。定格动画不用开运动模糊。

`style-stills.html` 里用到的人像静帧、宣纸书法字体（马善政、站酷小薇，都是 OFL）不随仓库分发，自己截一帧、从 Google Fonts 下载。

## 事实说明

同 `examples/pnp-v1/README.md`：画面上没写“100 年”，OpenAI 的说法一律标“OpenAI 称”，营销号标题是示意。
