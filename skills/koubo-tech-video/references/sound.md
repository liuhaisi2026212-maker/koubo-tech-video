# 音效和配乐：要加，有逻辑地加

（2026-10-30 创作者改定。以前被打回是因为“噼里啪啦太吵、乱加”，不是不要音效。音效用得对，能在关键处抓住注意力。）

## 规矩

1. **拟音优先**：画面上是什么动作，就配这个动作真实的声音。纸拍下来配纸声，盖章配闷响，马克笔画线配划写声，发牌配纸牌落桌，翻页配翻页声。
2. **只给关键动作配**：章、重点出现、换段、画面震一下的那一下。不是每动一下都响。粗略的上限：平均 3～4 秒一个，连着的小动作算一组。
3. **钉在动作那一帧**：音效的起点对准动作落地的那一帧（盖章是章落下的那一刻，不是章开始动的时候）。
4. **压在人声下面**：口播永远听得清。音效音量一般 0.3～0.7（相对原声 1），说话正密的地方再降。
5. **同类连发不要机关枪**：两三种样本轮换，音量一个比一个小一点。
6. **不用游戏音色**：“叮”“嘟”“提示音”这类合成音不用；片子刻意表现系统提示时例外，并写明理由。
7. **画面定了再配**：时间线一改，音效表跟着重对一遍。
8. **全屏冲击音**（低音 impact、整屏大字砸下）全片最多 3 处。

## 去哪找

- `python3 scripts/sfx_find.py search "rubber stamp"`：在 Openverse 里搜 CC0 和 CC BY 的音效（它收录了 Freesound、Wikimedia 等），不用账号。用具体的声源去搜：`paper slap`、`rubber stamp`、`marker pen writing`、`card deal`、`tape rip`、`page turn`。
- `python3 scripts/sfx_find.py get <工程> <id> <名字>`：下载到 `assets/sfx/<名字>.mp3`，来源、作者、许可自动记进 `assets/sfx/SOURCES.md`。CC BY 的要在发布说明里署名。
- Openverse 有时会超时，脚本会重试；还不行就换个说法再搜，或者隔一会儿再试。
- **下载后一定要听**：标题不等于内容。比如搜 rubber stamp 曾经排第一的是有人念 “rubber stamp” 这个词的录音（这类已在脚本里过滤），也可能是太长、底噪大或者声源不对。文件格式按实际内容保存（mp3、wav、ogg、flac），HyperFrames 都能放。
- 想用 Freesound 的完整搜索，需要创作者自己注册账号、申请密钥，AI 不代为注册。
- HyperFrames 自带的小音效库（`media-use` 里的 whoosh、impact、click 等）可以补转场声，但没有纸、章这类拟音。

## 怎么放

在 HyperFrames 里每个音效一个 `<audio>`（必须有 `id`），`data-start` 写成词锚 `@{词+0.1}`，`data-duration` 截到动作长度，`data-volume` 按上面的音量。逐渐把音效表写成工程里的一张表（时间、动作、文件、音量），方便整体检查。

## 配乐：没人声的段落要有音乐（2026-10-31）

口播结束后的样片快闪、片尾、纯画面的展示段，只有画面没有声音会很干。创作者原话：“要有音乐，要不然单纯只有视频，没有音乐，看着太干。”

- **什么时候配**：人声停了、画面还在走的段落。人在说话时一般不垫音乐（要垫的话压得很低，创作者点头了再加）。
- **配什么**：节拍和切镜头对得上的轻快音乐。`scripts/make_bgm.py` 用代码从零合成一段 120 bpm 的电子乐（底鼓、踩镲、拍手、和弦、贝斯、琶音），原创，不用担心版权；第 0 秒是一个重音，放在快闪开场那一刀上，最后 1.4 秒淡出。
- **多响**：比口播低一点。合成完先 `loudnorm` 到 -15 LUFS 左右，渲染后再量：口播段和音乐段差 3dB 左右合适。
- **换别的音乐**：用现成曲子要查清许可并记进 `SOURCES.md`；需要署名的写进发布说明。

```bash
uv run --with numpy --with soundfile python <skill>/scripts/make_bgm.py assets/music/reel.wav --len 13.2
ffmpeg -i assets/music/reel.wav -af loudnorm=I=-15:TP=-2 -ar 48000 assets/music/reel_n.wav
```

HyperFrames 里写成一个 `<audio>`，`data-start` 对准快闪开场那一刀。

## 交付前听一遍

- 口播每个字都听得清；
- 每个音效都能指出它对应画面上的哪个动作；
- 没有连续三个以上一样的声音；
- 没人声的段落有音乐，音乐不盖过口播；
- 整片峰值不爆（`ffmpeg -af volumedetect` 看 max_volume 低于 -1dB）。HyperFrames 渲染时会自己处理响度，在 `<audio>` 上调音量或预先压限都压不住峰值；渲染完再过一遍限幅，画面不重编码。`limit=0.85` 重新编成 AAC 以后峰值还会冒到 -1.1dB 左右，用 0.78 才稳定在 -1.7dB；压完再量一次：

```bash
ffmpeg -i raw.mp4 -c:v copy -af "alimiter=limit=0.78:level=disabled" -c:a aac -b:a 192k 成片.mp4
```
