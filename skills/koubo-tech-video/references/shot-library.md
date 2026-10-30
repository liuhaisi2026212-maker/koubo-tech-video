# 镜头库：讲解口播能用的镜头卡

video-shotcraft 有 124 张镜头卡（Apache-2.0），本来是给产品宣传片用的。过了一遍，大约 80 张讲的是“画面怎么动、怎么排、怎么转场”，跟片种无关，讲解类口播也能用；剩下的多是演示软件界面的，口播里基本用不上。

卡片和参考代码在 `remotion/shotcraft/`（`scripts/setup_remotion.sh` 会下载）：卡在 `references/shots/<类>/<卡名>.md`，代码在 `demos/<类>/<卡名>/`，动起来的样子看在线预览 https://vincentwei1021.github.io/video-shotcraft/ 。

## 用法

1. 先按 [逐句手法表](workflow.md) 判断这句是什么类型，再到下面对应的格子里挑卡。
2. **先读卡再用**：卡上写了意图、关键参数和已知坑。
3. 两条路：照卡上的手法和参数在 HyperFrames 里写（多数情况），或者用 Remotion 改它的代码单独渲染（见 [两个工具一起用](tools.md)）。
4. 都要按片子重画：换片子的材质和配色、换文案、按它占的位置排版（人在右框时只有左边一页）。
5. **一种手法全片只当一次主角**；整屏冲击全片最多 3 处。卡多不等于往里堆。

## 按句子类型挑卡

| 句子在做什么 | 可以用的卡 | 说明 |
|---|---|---|
| **钩子、开场** | text-as-mask、fracture、spotlight-hero-card、orbit-ring-title-open、stroke-segment-build、letterspace-materialize、crane-rise-reveal、icon-field-colorize、magician-card-flourish | text-as-mask 可以让人像视频从标题字里透出来；orbit-ring-title-open 适合“七道难题”这种一组东西的开场 |
| **列一组东西**（几大问题、几个工具） | deck-deal-flyin、card-stack、carousel-3d、list-reveal、list-stack-press、research-card-stack-scroll、wall-reveal-moves、radial-wave、cloner-depth-echo | 发牌、叠卡、环绕，代替“一张张淡入” |
| **两样东西对比** | text-column-converge、before-after-slider-scrub、quad-split-parallel-scenes、panel-grid-moves | 对峙合拢适合“A vs B”；拉杆适合“以前 / 现在”“原来 / 新” |
| **数据、增长** | chart-live-moves、gauge-readout-moves、value-stagger-gradient、timeline-travel、scroll-brake-moves、countdown-arc-scatter | timeline-travel 适合“10 月 26 → 12 月初 → 12 月底”这种日期 |
| **关系、来源汇到一起** | bezier-source-converge-merge、integration-hub-map、glow-flyline-moves | 几条线汇到中心 |
| **证据、截图划重点** | scan-bracket-sweep、scanline-annotate-focus、draw-svg-trace、document-typewriter-reveal、fui-hud-moves（准星锁定） | 新闻、财报、官网截图推近后用 |
| **重点词、金句** | marker-underline-title、outline-word-fill、lead-word-zoom-assemble、gradient-word-sweep、paper-title-card、blur-slide、type-assembly-moves、type-entrance-moves、flying-words、brace-expand、title-demote-to-label | 二十多种标题入场，全片轮换着用，不要每段一个样 |
| **改口、反转**（“不是……而是……”“恰恰相反”） | typewriter-moves（打错重打）、glitch-cycle、pill-slot-cycle、vertical-word-roll-blur-cycle | 打错重打天然就是“改口” |
| **情绪、强调** | crash-zoom-punch、slam-entrance-moves、impact-feedback、riso-print-hits、spotlight-sweep-moves、light-play-moves | 用在人像旁边的画面上；全屏冲击全片最多 3 处 |
| **人的情绪句** | rhythm-interrupt-moves（跳切三级推近）、speed-ramp-freeze（定格圈注）、tension-camera-moves（拉远孤立） | 用在人像视频上：动作最大的那一下定格、红笔圈出来 |
| **讲到 3D、空间、结构** | space-camera-moves（爆炸分解）、depth-layer-moves、basic-3d-scene、overhead-camera-moves、steep-tilt-glide | 拆开看一个东西由哪几部分组成 |
| **换段** | page-turn-transitions、print-texture-transitions（墨渗、套印）、tear-streak-transitions、wipe-transitions、circle-match-iris、line-carry-transition、transition-hidden-cut、transition-travel、bottom-push-stack-wipe、shot-transitions、mosaic-reframe、card-flip-reveal | 拼贴片用墨渗、撕裂、翻页；暗色片用光圈、甩镜 |
| **收尾、总结** | neon-triple-marquee（三行关键词回顾）、outro-group-photo-launch（全片元素合影）、grain-dissolve、logo-shrink-wordmark-lockup | 合影适合“现在你能分清 P、NP、ETH” |

## 基本用不上的

- 演示软件界面的：autolayout-gap-dial、theme-switch-moves、collab-cursor-moves、type-and-filter、segmented-thumb-hero、picker-carousel-feature-cycle、canvas-materialize-moves、hashtag-to-pill-materialize、glass-pill-dictation-typing、cursor-flyover、graze-face-tour、terminal-3d、page-waterfall-wall、product-card-progressive-assemble 等。讲的正好是某个软件怎么用时可以看看。
- 跟着背景音乐鼓点剪的：beat-cut-moves、beat-step-list-theme-cycle、type-rhythm-sync。口播片跟着人声走，要改成跟着重读的字走才能用。
- 品牌片专用的：brand-frame-snap、brand-ink-open、ui-to-brand-morph、ui-strip-away-outro。
