# 示例：微软“主动离职”v14

同一条口播（1 分 56 秒）在第 14 版的做法：先逐句设计，再按内容一段一段换手法，最后出 1080P 60 帧。创作者看过后说“是这种感觉”。之后又加了三项对比测试，创作者全部保留。

## 文件

| 文件 | 是什么 |
|---|---|
| `逐句手法表.md` | 每句口播用什么手法、什么画面、人在哪 |
| `template.tpl` | 整片模板（单文件，1920×1080）。放进工程的 `tools/template.tpl`，用 `tools/build.py` 生成 `index.html` |
| `heroes.js` | 4 个 3D 大场面（视频墙、机房飞穿、Logo 星团、翻牌墙）的代码，已经合并在 `template.tpl` 里，单独放一份方便阅读 |
| `build_atlas.py` | 把照片、Logo 和口播视频截图拼成 3D 墙用的贴图集 |
| `cues.txt` | 这条口播的词表 |

## 怎么跑

1. 用 `scripts/setup.sh` 建工程（会一起下载景深、地面反射、环境光这几个 Three.js 附加文件）。
2. 准备素材，放进 `assets/img/`：
   - `news-crop.png`：新闻截图；
   - `ms-fy26-hi.png`：财报原文截图；
   - `taishang.png`：作品截图；
   - `me-still.jpg`：本人截图；
   - `office.jpg`、`avatar.jpg`。
3. 照片和 Logo 分别放进两个文件夹，运行 `python3 tools/build_atlas.py <照片目录> <Logo目录>`，生成 `atlas-wall.jpg` 和 `atlas-logo.png`。
4. `python3 tools/cues.py work/vo.json cues.txt`，再运行 `python3 tools/build.py`。
5. 草稿：把模板里的 `window.__draft=false` 改成 `true`（关掉运动模糊），运行 `hyperframes render -f 30 -q draft`，一两分钟出片。正式版：改回 `false`，运行 `hyperframes render -f 60 -q high`。

新闻截图、财报截图、口播原片和贴图集都**不随仓库分发**。

## 换成自己的口播

模板是为这一条口播写的，不是填空模板。要做新片子：

- 先照 `逐句手法表.md` 的格式写自己的表；
- 再从模板里拷需要的段落（每段开头有注释），改文字、素材和词锚。

大场面的写法见 [场景配方](../../references/scene-recipes.md) 的“v14 新增配方”。

## 用到的第三方代码

模板里嵌了 HyperFrames 官方组件库的 `motion-blur`（运动模糊）和 `extended-keyframe`（专业缓动）两段脚本，许可是 Apache-2.0，见仓库根目录的 `THIRD-PARTY-NOTICES.md`。
