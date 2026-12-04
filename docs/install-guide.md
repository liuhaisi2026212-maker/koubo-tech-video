# 安装说明

## 先装这几样（做视频需要）

### 轻量模式（推荐新手 / 只想快速出片和做封面）
- Python 3 + Pillow：`pip3 install pillow`
- FFmpeg（含 ffprobe）

### 完整模式（3D 开场 / 60 帧高定大片）
- Node.js 22 或更高
- Python 3
- FFmpeg（含 ffprobe）
- Google Chrome
- HyperFrames：`npm i -g hyperframes`

## 装上技能

### 方式一：npx 一行（Claude Code、Codex 等）

```bash
npx -y skills add liuhaisi2026212-maker/koubo-tech-video -g --all
```

装过的再运行一次就是更新。

### 方式二：Claude Code 插件

```bash
claude plugin marketplace add liuhaisi2026212-maker/koubo-tech-video
claude plugin install koubo-tech-video@koubo-tech-video
```

### 方式三：手动拷贝

把 `skills/koubo-tech-video/` 整个文件夹拷到你的 agent 技能目录，比如 `~/.claude/skills/` 或 `~/.codex/skills/`。

### 聊天平台（豆包、WorkBuddy 等）

这个技能要在电脑上跑命令、渲染视频，纯聊天的平台做不了。可以把 `skills/koubo-tech-video/references/` 里的文档发给它，让它帮你写分镜、挑场景配方，再拿到能跑命令的 agent 里出片。

## 装好后说什么

> 这是我的口播视频 /路径/口播.mp4 和字幕 /路径/口播.srt，按口播科技片做成横屏成片。

## 常见问题

**抖音链接下不来视频？** 抖音网页版要登录，有的网络还连不上抖音的视频服务器。用抖音 App 把视频保存到电脑，再给本地文件。

**字体显示成默认字体？** 没跑 `scripts/setup.sh`，或者下载字体时网络失败。重跑一次。

**渲染很慢？** 60 帧渲染 2 分钟的片子大约要 2～5 分钟，看电脑配置。调试时用 `qc.sh frames` 截帧，定稿再渲染。

**能做竖屏吗？** 示例是横屏 16:9。做竖屏要改画布尺寸和每个场景的布局，目前没有现成的竖屏模板。
