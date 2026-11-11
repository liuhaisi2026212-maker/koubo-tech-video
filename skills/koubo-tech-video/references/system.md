# 画面系统

起步工程是一个 HyperFrames 合成：一条暂停的 GSAP 时间线、一个 Three.js 模块。源文件是 `tools/frame.tpl`（公共部分）加 `tools/scenes/` 里的场景文件，按 `tools/scenes.txt` 的顺序拼起来；`tools/build.py` 拼好、填上词锚的秒数，写成 `index.html`。

## 画布和图层（z-index 从下到上）

| 层 | 元素 | 说明 |
|---|---|---|
| 1 | `#bgD` 暗场舞台、`#bgL` 亮场纸面、`#grain` 点状纹理 | 全片共用，用透明度切换明暗 |
| 2 | 各场景里 `class="abs back"` 的元素、Three.js 画布 | 背景图、粒子、3D |
| 3 | `#hostwrap` 人物 | 一个元素贯穿全片，只改位置、大小和形状 |
| 4 | 各场景里 `class="front"` / `.hd` / `.glass` 等 | 标题、卡片、数字 |
| 6 | 圆形头像状态的 `#hostwrap` | 圆形时提到第 6 层，不会被分屏色块挡住 |
| 7 | `#chap` 章节号、`#tc` 时间码、`#prog` 进度条 | 节目感小部件 |
| 8 | `#sweep` 光扫 | 换场时扫过一道光 |

场景是 `<section class="clip scene" data-start data-duration>`，HyperFrames 按时间自动显示和隐藏，不要用 GSAP 去改 section 本身的可见性。

## 人物：一个元素，五种位置

人物视频 `#host`（1080×1920，静音）装在 `#frame` 里，`#frame` 装在 `#hostwrap` 里。`#hostwrap` 原始大小就是 1080×1920，用 `scale` 缩放、`x`、`y` 定位：

```js
const H = {
  stage: {x:96,  y:80,  scale:0.48},   // 左侧大框：讲观点
  big:   {x:96,  y:62,  scale:0.52},   // 左侧更大：要突出本人的那几句
  right: {x:1370,y:110, scale:0.45},   // 右侧框：讲证据
  left:  {x:64,  y:110, scale:0.45},   // 左侧框：右边放大数字
  pip:   {x:1517,y:-76, scale:0.40},   // 圆形头像：右上角，直径约 320px
};
host('stage', 时间, 时长);
```

`host()` 会自动处理形状：
- 进入 `pip` 时，`#frame` 的 `clip-path` 从大圆收到套住脸的小圆，同时显示白边光晕 `#ring`，层级提到 6。
- 离开 `pip` 时，圆放大回去，再把 `clip-path` 清掉（不清掉会把方框的阴影也裁掉）。

圆的位置是按“脸在原视频 47% 宽、36% 高”算的：`circle(400px at 508px 690px)`。**每条口播都要重新量**：人离镜头远近、坐姿高低都会让脸的位置变。截一帧，看鼻子在原视频的哪个位置，改这两个数和 `#ring` 的 left/top。P=NP 那条脸在 50% 宽、49% 高，圆心是 `540px 950px`；沿用旧数时圆里只剩额头和帽子。

**人物从不旋转。** `rotationY` 一律是 0。

## 明暗切换

`#bgL`（亮场）默认透明。在亮场场景开始前 0.15 秒淡入，结束前 0.15 秒淡出：

```js
tl.to('#bgL',{opacity:1,duration:0.3}, 开始-0.15);
tl.to('#bgL',{opacity:0,duration:0.3}, 结束-0.15);
```

相邻两场都是亮场时，合并成一段。

## 暗场舞台

`#bg3d` 是一块全屏 Three.js 画布：反光地面、发光光圈、光柱，加 UnrealBloom 泛光后期，镜头缓慢漂移。颜色和泛光强度在 `frame.tpl` 里 `neon stage` 那一段改（`UnrealBloomPass(…, 强度, 半径, 阈值)`）。泛光需要 `assets/three/addons/`，由 `setup.sh` 下载。下面是旧的 CSS 舞台说明，现在默认隐藏：

`#stage` 里有：透视网格地面 `#floor`（整片缓慢前移）、蓝光 `#glowA`、红光 `#glowB`。不用改，换颜色改 CSS 就行。

## 节目感小部件

- `chapT`：章节列表 `[[开始秒, '01 · 钩子'], ...]`，左上角跟着时间变。
- `#tc`：右上角时间码，自动走。
- `#prog`：底部蓝色进度条，自动走。
- 光扫：`[6.43, 10.2, ...].forEach(...)`，填每场的开始时间。

## 辅助函数

```js
IN(selector, 时间, {y, s, d, e})   // 淡入 + 上移（或缩放）进场
OUT(selector, 时间, 时长)          // 淡出
COUNT(元素id, 目标值, 时间, 时长, 小数位)  // 数字从 0 滚到目标值，自动加千分位
```

## Three.js 层

模板末尾有一个 `<script type="module">`，里面每个用 3D 的场景一个函数：`s3At(t)`（粒子聚合）、`s5At(t)`（粒子爆发）、`s7At(t)`（3D 柱状图）。总入口：

```js
function renderAt(t){ if(t>=10.0&&t<=19.8) s3At(t); ... }
window.addEventListener('hf-seek', e => renderAt(e.detail.time));
```

规矩：
- 只用传进来的时间 `t` 算画面，不用 `requestAnimationFrame`，不用没种子的随机数（模板里有 `W(seed)` 可复现随机数）。
- 每个画布放在自己场景的 section 里，场景结束画布自动隐藏。
- 画布上要跟着 3D 物体走的 HTML 标签，用 `lab()` 每帧投影到屏幕坐标。
- 3D 东西要和 HTML 排版对齐时（比如格子图左边铺 3D、右边放 HTML 卡片），让 z=0 平面上 1 个单位等于 1 像素：透视相机 `fov=30`，相机放在 `z = 540 / tan(15°)`，屏幕像素 (px, py) 对应 `x = px − 960`、`y = 540 − py`。这样 3D 图的边可以直接写成像素数，和卡片、字幕线对齐。
- 成千上万个相同的小东西（人形、格子、点）用 `InstancedMesh`，每个实例的位置和颜色每帧按 `t` 算；会翻转的平面材质一定写 `side: THREE.DoubleSide`。
