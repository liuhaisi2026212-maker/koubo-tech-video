# 两个工具一起用：HyperFrames 总装，Remotion 做单个镜头

（2026-10-30 定，实测通过）

## 谁做什么

| 工具 | 擅长 | 在这个 skill 里管 |
|---|---|---|
| **HyperFrames**（HTML + GSAP + Three.js） | 按口播的字卡点（`cues.txt`）、人像框、原声、整片时间线；简单直接，改起来快 | **总装**：人像、原声、音效、每段画面在哪个字出现；大多数画面也在这里写 |
| **Remotion**（React） | 组件化、零件多（3D、转场、运动模糊）；video-shotcraft 的 124 张镜头卡代码都是它写的 | **单个镜头**：某一句用某张镜头卡最合适时，单独渲染成一小段视频，交给总装 |

判断一段该谁做：
- 这一句要的效果，镜头卡里有现成的、而且明显比我们自己写的好 → Remotion 做这一段；
- 要跟着字一个个变、跟人像联动、或者是全片统一的底子（纸页、暗色空间）→ HyperFrames 做；
- 拿不准就两边各做一版，左右并排给创作者看。

## 怎么接

1. `bash scripts/setup_remotion.sh <工程>`：在工程里建 `remotion/` 副工程，下载 video-shotcraft（镜头卡和参考代码，Apache-2.0），装好 Remotion。
2. 从 `remotion/shotcraft/references/shots/` 挑卡，先读卡（意图、参数、已知坑），再把 `remotion/shotcraft/demos/` 里对应的 `.tsx` 拷进 `remotion/src/shots/`，路径 `../../_fixtures/` 改成 `../_fixtures/`。
3. **帧率**：镜头卡是按 30 帧调的（`*_DURATION` 常量数的是 30 帧的帧数），Remotion 镜头保持 30 帧渲染，放进 60 帧的成片里照样能放；真要 60 帧，把所有帧数乘 2。
4. **按这部片子重画**：换成片子的配色和材质（拼贴片就用纸、暗色片就用光），换文案，去掉 video-shotcraft 的品牌件；尺寸按它在片子里占的位置定——人在右框时是左边一页 **1180×1020**，整屏时刻是 1920×1080。
5. 在 `remotion/src/Root.tsx` 注册，`bash remotion/render.sh <Id>` 渲染到 `assets/shots/<Id>.mp4`。`render.sh` 会用本机已有的无头 Chrome（HyperFrames 或 Playwright 带的），不用等 Remotion 自己下载。
6. 在 HyperFrames 里加一个静音的视频片段（`class="clip"`），文件指向 `assets/shots/<Id>.mp4`，`data-start` 写这句话的词锚 `@{词}`，位置就是它那一页。音效统一放在 HyperFrames 里（见 [音效](sound.md)）。

## 实测记录（2026-10-30）

- 一张镜头卡（双词对峙）用 Remotion 渲染 6 秒，8 秒渲完；放进 HyperFrames 时间线，人像、原声、两个音效一起出片正常。
- **坑 1**：Remotion 首次渲染要下载自己的无头 Chrome，国内网络 10 分钟只下了三分之一 → `render.sh` 改用本机已有的。
- **坑 2**：镜头卡代码的坐标按 1920×1080 写死。直接缩进左边一页会上下留白；改成 1180×1020 渲染，排版会乱（两个词跑到错的位置）。**换尺寸要照卡重排坐标**，不能只改 Composition 的宽高。
- **坑 3**：镜头卡的 demo 大多是深色或灰白产品风，直接放进拼贴片会很突兀，必须换材质和配色。

## 版本固定

`setup_remotion.sh` 把 video-shotcraft 固定在核对镜头库时的那次提交（1266a3e，2026-10-30），依赖用实测过的锁文件 `scripts/remotion-package-lock.json` 原样安装（`npm ci`）。要升级时：拉新提交、重新核对 [镜头库](shot-library.md) 的卡名，再改脚本里的提交号。

## 许可

- Remotion：个人和 3 人以下的公司免费；公司更大要买授权（remotion.dev/license）。**把工程交给别人（比如企业客户）自己跑时，交付说明里要提醒这一条**；只交成片 MP4 不涉及。
- video-shotcraft：Apache-2.0，借用代码要保留它的许可声明；它自带的音效不在这个许可里，有几个连作者都查不到来源，不要用。
