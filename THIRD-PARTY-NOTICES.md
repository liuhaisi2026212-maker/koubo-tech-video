# 第三方声明

## 运行时依赖（不随仓库分发，由 `scripts/setup.sh` 从官方地址下载）

| 名称 | 用在哪 | 许可 |
|---|---|---|
| [HyperFrames](https://github.com/heygen-com/hyperframes) | 把 HTML 合成渲染成 MP4 | Apache-2.0 |
| [GSAP](https://gsap.com) 3.14.2 | 时间线动画 | GSAP 标准许可（免费使用） |
| [Three.js](https://github.com/mrdoob/three.js) 0.181.2 | 3D 柱状图、粒子 | MIT |
| [Noto Sans SC](https://fonts.google.com/noto/specimen/Noto+Sans+SC) | 中文标题 | SIL Open Font License 1.1 |
| [Anton](https://fonts.google.com/specimen/Anton) | 大数字 | SIL Open Font License 1.1 |
| [Geist / Geist Mono](https://github.com/vercel/geist-font) | 英文和标签 | SIL Open Font License 1.1 |
| [video-shotcraft](https://github.com/Vincentwei1021/video-shotcraft)（Vincent Wei） | 镜头库引用它的镜头卡名称和分类；`setup_remotion.sh` 在用户工程里下载它的卡片和参考代码；审美准则借鉴了几条。本仓库不内嵌它的代码 | Apache License 2.0 |
| [Remotion](https://www.remotion.dev/) | 单个镜头的渲染（用户工程里安装） | Remotion License：个人和 3 人以下公司免费，更大的公司需购买授权 |
| [Openverse](https://openverse.org/) | `sfx_find.py` 搜 CC0 / CC BY 音效；每个音效的作者和许可记进工程的 `assets/sfx/SOURCES.md` | 按每个音效自己的许可 |
| [Pillow](https://python-pillow.org/) | `lite_mg_engine.py`、`make_cover.py` 的图像与中文排版渲染，以及 `censor_helper.py` 的截图马赛克打码（用户本机 `pip install pillow` 安装，不随仓库分发） | MIT-CMU / HPND |
| [霞鹜漫黑 LXGW Marker Gothic](https://github.com/lxgw/LxgwMarkerGothic) | 拼贴版的勒索信字和手写字（示例引用，不随仓库分发） | SIL Open Font License 1.1 |
| [马善政 Ma Shan Zheng](https://fonts.google.com/specimen/Ma+Shan+Zheng)、[站酷小薇 ZCOOL XiaoWei](https://fonts.google.com/specimen/ZCOOL+XiaoWei) | 风格静图里的剪纸、皮影标题（示例引用，不随仓库分发） | SIL Open Font License 1.1 |

## 嵌入示例模板的代码

`skills/koubo-tech-video/examples/microsoft-v14/template.tpl` 里嵌了 [HyperFrames](https://github.com/heygen-com/hyperframes) 官方组件库的两段脚本：`motion-blur`（运动模糊）和 `extended-keyframe`（缓动曲线），许可为 Apache-2.0，原注释保留在模板里。

`skills/koubo-tech-video/starter/assets/motion-blur.js`（以及 `examples/opus55-focus/index.html` 里内嵌的同一段）是从 `examples/pnp-v1/template.tpl` 里随 HyperFrames 运动模糊一起带进来的快门模糊脚本（feOffset 版，`attachMotionBlurFilter`）原样拷出来的，原文件是 HyperFrames 仓库的 `registry/components/extended-keyframe/extended-keyframe.html`（第 223 行起那段），按 HyperFrames 的 Apache-2.0 许可使用。`starter/assets/motion-blur.js` 只改了文件头的一行用法注释（去掉了里面字面的 script 标签，否则整段内嵌进网页时会把脚本提前截断），代码没改。

## 思路参考（只学思路，没有复制代码和画面）

- [FredTalk](https://github.com/njrhts2kvv-star/FredTalk)（MIT）：逐句先想“观众要看懂什么变化”、真实素材当证据、段与段用同一个对象交接。只学了方法，没有使用其代码和画面。
- MotionAIVideo 收录的 Opus 动效视频：变形接力、超大字等审美规律，经对比测试后采纳。

- 阿杜Next（MotionGit）公开的口播模板演示：人物放在带标签的镜头框里、每屏一句话加一张图解、章节号和进度条的“节目感”。模板代码为 MIT 许可，本项目没有使用其代码。
- [video-talkcraft](https://github.com/Vincentwei1021/video-talkcraft) 的动效画廊：新闻卡划重点、点阵比例、数字滚动等动效类别的命名思路。该项目为非商用许可，本项目没有使用其代码。

## 示例里的素材

`skills/koubo-tech-video/examples/microsoft-buyout/SOURCES.md` 列出了示例成片用到的素材和数据来源。新闻截图和口播原片**不随仓库分发**；Wikimedia Commons 图片按各自的 CC 许可使用，发布时需要署名。

## 本项目的许可

- 文档、方法、示例说明：[CC BY-NC 4.0](LICENSE)
- 脚本和模板代码：[MIT](LICENSE-CODE)
