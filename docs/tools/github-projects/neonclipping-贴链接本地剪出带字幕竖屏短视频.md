# NeonClipping：贴一个链接，本地剪出带字幕的 9:16 短视频

> 一句话记住它的取舍：把"**长视频 → 带字幕竖屏切片**"做成一条**全在本机跑**的流水线——只下音频找高光、只下选中片段渲染、字幕优先白嫖 YouTube 自有词级字幕、标题与钩子交给本地小模型；代价是它**只成立在"YouTube 有字幕 + 本机有算力"这两个前提上**，且仓库极新、AGPL-3.0 对网络服务有源码义务。

- 状态：草稿
- 最近核验：2026-12-02（阅读 `main` 分支 `README.md` 全文、`CHANGELOG.md` 前段、`LICENSE`、`NOTICE`、`requirements.txt`、文件清单（200 项）与 ungh.cc / shields.io 元数据、Release 列表；**未 clone、未安装、未运行、未贴链接出片、未开直播切片、未接 MCP / 云模型 / 发布账号**）
- 适用范围：想在自己电脑上把 YouTube / Twitch / Kick 长视频或本地 MP4 剪成竖屏切片的人；**Windows 有一键 `.bat`**，macOS / Linux 走 `install.sh`（作者自述未在真实 Mac 上测过）；运行需 **Python 3.10–3.13 + FFmpeg**，可选 **Ollama** 与 **NVIDIA GPU**

## 核心结论

**事实：项目解决什么**：README 自述"Paste a link, get captioned 9:16 clips in about two minutes. Free, local, open-source."——贴一个 YouTube / Twitch / Kick 链接（或上传 MP4），自动挑出高能片段，给每段写标题与钩子，渲染成 **1080×1920 烧字幕**切片。本地 FastAPI 服务默认只监听 `127.0.0.1:8770`，无账号、无订阅、素材不上传。

**两条主路径（README）**：

- **Fast（默认，10 分钟以上视频）**：只下**音频**（85 分钟约 79 MB）→ 优先取 **YouTube 自带词级字幕**（无字幕才回退本地 Whisper）→ 按"响度突跳 / 2–4 kHz 提高音量 / 由静到响"打分 → 取候选片段交**本地 LLM（Ollama）**评分并写标题 / 钩子 → **只下载选中片段**并按声音对齐精确裁剪 → 渲染竖屏烧字幕。
- **Deep**：下整段视频，叠加**光流运动（OpenCV Farneback）+ 剪辑密度**，候选扩到 4 倍，并给 LLM 前后各 15 秒上下文。

**实测口径（作者自述，单机 RTX 2060 / 16 线程，Fast 模式每条出 3 片）**：85 分钟 YouTube 直播 **97 秒**、3 小时 Twitch VOD **136 秒**、90 秒预告 **21 秒**、90 秒本地 MP4 **14 秒**。README 同时明说"你的数字取决于网络与 CPU"。

**判断：它的差异化不在"AI 更聪明"，而在工程上的"少下、少算"**——音频优先、白嫖平台字幕、只下选中片段，是它敢宣称"85 分钟 97 秒、零 API 成本"的主要原因；高光判断本身仍是"启发式信号 + 小模型读文本"，README 的 Honest limits 也承认这一点。想研究"**本地优先的短视频切片最小可行链路**"时值得看；把它当"稳定量产工具"则要先接受它很新、更新很猛。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [iamajmeena/neonclipping](https://github.com/iamajmeena/neonclipping) |
| 描述（原文） | "Paste a link, get captioned 9:16 clips in ~2 min. Free, local, open-source clipping engine (audio-first, YouTube captions, local LLM)." |
| 作者 | **Ajay K Meena**（Jaipur；自述导演 / 摄影 / 调色 / DaVinci Resolve 教学），Instagram `@iamajmeena` |
| 许可证 | **AGPL-3.0**（2026-11-24 起；`LICENSE` 为 AGPL-3.0 全文，`NOTICE` 署名 `Copyright (c) 2026 Ajay K Meena`）；**2026-11-24 之前发布的版本仍为 MIT** |
| 主语言 | **Python 72.7%**（shields `languages/top`） |
| 关注度 | ungh **3,160 Star / 218 Fork / 26 Watch**；shields **3.2k / 223**；shields 报 **58 open Issue**、**2 贡献者**（2026-12-02） |
| 维护状态 | **2026-11-19 创建**；`pushedAt` **2026-11-24**、`updatedAt` **2026-12-01**；默认分支 **`main`**；核验当日 `CHANGELOG.md` 已有 2026-11-24 条目，**晚于最新 Release** |
| Release | **2 个**：`v1.0.0`（2026-11-19）、`v1.1.0`（2026-11-21）；**tag 总数未核实**（`tags` 端点常 404） |
| 文件数 | **200 项**（ungh 文件清单，**仅当下界**） |
| 技术栈 | 自述：**FFmpeg、yt-dlp、FastAPI、faster-whisper、OpenCV（YuNet 人脸检测，MIT）、Ollama**；`requirements.txt` 另见 `streamlink`、`pytchat`、`av<19`、`static-ffmpeg` |

## 功能与形态

- **一键出片**：贴链接 → Fast / Deep → 逐条出预览与 MP4；可设 **最短 / 最长切片时长**（如 30–80 秒），切片在句子边界收尾。
- **11 种原生竖屏布局**：摄像头在上 / 下、模糊填充、全屏裁切、仅游戏画面、四角悬浮、圆形摄像头、左右分屏；人脸 / 游戏区域可独立选，带人脸大小滑杆。
- **自动找摄像头**：抽 14 帧，找边框位置稳定的矩形并用 **YuNet** 验脸，排除小地图 / HUD；自述在 30 条真实直播上"有摄像头的都找到了"，但承认有时只框住脸。
- **字幕**：词级时间、可编辑单词、导出 SRT（另有 WebVTT）；5 种样式（GTA Neon / Impact / Clean / Hormozi / MrBeast），**但 `CHANGELOG` 2026-11-24 又写"8 种新样式，Karaoke 为新默认"——两处口径不一致，以实际版本为准**。声称 **52 种字幕语言**，Hindi 默认转 **Hinglish**（罗马字），仅"हिंदी"选项保留天城文。
- **片头标题**：默认 8 秒（可 2–60 秒），四种外观（Impact / Neon glow / Banner bar / 圆角框）；可让本地模型基于选中转写写"好奇问题"。
- **片段组合**：Balanced / Action / Dialogue 三种取向，最终选择会压掉重叠与重复；README 称 Balanced / Dialogue 优先用已装的 **Gemma 4 本地 judge**，其他本地模型兜底。
- **改已生成切片**：`My clips → Edit clip` 可改 11 种布局、字幕词、样式，**不重下源、不重跑高光与识别**，但要重新编码最终 MP4；可"应用到本视频的全部切片"。
- **直播切片**：Twitch 频道 / YouTube Live 链接 → Streamlink 录制 + 匿名读聊天，按 **10 秒桶**统计，聊天速度 **>2.5σ 且 >5 分钟基线 2.5 倍**即切；切片**从尖峰前约 24 秒**开始（聊天是事后反应）；另有"切最近 30 秒"、热度条、10/20/30 秒预设。
- **自动跟播**：Creators 面板按 Twitch / YouTube 频道每分钟检查，开播即录并切聊天尖峰；一次只跑一个源，无人值守 3 小时上限、剩余磁盘 <8 GB 停止（可用环境变量改）。
- **可选云模型**：Groq / OpenRouter / Gemini / OpenAI / LM Studio，只发候选文本；Key 存本机 `data/llm.json`。
- **可选视觉复核**：已装的 Gemma4 图像模型描述 3 帧真实画面，默认关闭，会增加 CPU 推理时间。
- **本地 MCP**：`neon_mcp.py`（stdio）连本机 8770，提供 `create_clips` / `batch_status` / `resume_batch` / `list_clips` / `export_clip` / `download_clip`。
- **手机遥控**：以 `NEONCLIPPING_LAN=1` 或专用快捷方式启动后，手机同 Wi-Fi 开 `/m` + 6 位 PIN，可贴链接、看热度、切最近片段。
- **直接发布**：My clips → Publish a clip，接自己的 YouTube / Instagram / TikTok 开发者应用凭据，令牌存 OS 凭据库；Instagram 要求给 Meta 一个**公网可访问 HTTPS** 的导出 Reel 地址。
- **测试**：README 称 `tests/` 跑过 **187 项检查全通过**，另有单元测试；报告在 `tests/REPORT.md`（**作者自述，未复现**）。

## 使用前需要注意

- **⚠️ AGPL-3.0 网络服务有源码义务**：README / `NOTICE` 明写——改了再分发、或**把它当网站 / 服务给别人用**，都要以 AGPL-3.0 公开完整源码。**2026-11-24 之前的版本是 MIT**，混用版本时先确认对应许可证。
- **⚠️ 仓库只创建两周左右，更新极快**：2026-11-19 创建、最新 Release 停在 2026-11-21，但 `CHANGELOG` 与 `main` 已推进到 2026-11-24；**2 贡献者 + 58 open Issue**，README 也承认多处"未验证 / 未测过"。想用稳定版应优先看 Release，而不是直接跟 `main`。
- **⚠️ 性能数字全部是作者单机自述**：97 秒 / 136 秒来自 RTX 2060 + 16 线程 + Fast 模式；**未在其它硬件与网络复现**。无 GPU、无 YouTube 字幕时会明显更慢。
- **⚠️ Deep 模式只验证过短视频**：多小时的视频会先下整片、慢是设计使然；Fast 模式对 2 小时以上视频也会强制音频优先。
- **⚠️ YouTube 反爬与账号风险**：遇到 "Sign in to confirm you're not a bot" 时，README 给出的解法包括**读浏览器 Cookie**（`NEONCLIPPING_COOKIES_BROWSER`）或 `cookies.txt`，并建议"不想主账号被关联就**用一次性 Google 账号**"——这说明自动化下载与账号条款之间本身有张力。
- **⚠️ 自动更新与自动安装**：应用每天自动升级 `yt-dlp[default]`（可用 `NEONCLIPPING_NO_AUTOUPDATE=1` 关），应用自身也有绿色横幅自动更新；Windows 一键脚本会**自动装 Python / FFmpeg** 到 `%LOCALAPPDATA%\NeonClipping`。这些都会改动本机环境，介意供应链的应先读脚本。
- **⚠️ 切片第三方内容的版权 / 平台条款风险**：仓库只提供工具，源视频授权、二次分发、平台对搬运 / 切片的规则都由使用者自担；README 的"可直接发布"只是接你自己的平台账号。
- **⚠️ 云模型 / 视觉复核 / 发布都会外发数据**：云模型发送候选转写文本，视觉复核把画面描述交给本地或已装模型，发布会把成片交给 YouTube / Instagram / TikTok；敏感素材应先确认每条链路的边界。
- **⚠️ 手机遥控 = 局域网入口**：默认关闭，开启后仅局域网 + 6 位 PIN（错 5 次锁地址 10 分钟），且手机只能访问 live / library / make / clips / feedback / creators 路由；仍建议只在可信 Wi-Fi 使用，Windows 防火墙只放行专用网络。
- **⚠️ 高光判断是启发式 + 文本小模型**：README 明确"它找的是响亮、有能量、可引用的时刻，不保证'爆款'"；动作线索只是低分辨率启发式，**不认识"警匪追逐"**；LLM 只看文本、看不到画面，发前必须人工复核。
- **⚠️ 人脸预设只是起点，不是检测**：选错角就会框错区域；自动找摄像头也可能只框住半张脸。自动检测失败时改用全幅模糊布局。
- **⚠️ 字幕语言与字体有边界**：52 种语言是自述；字幕用**本机已装字体**，缺字体显示空框；阿拉伯 / 波斯 / 希伯来 / 乌尔都等 RTL 仅基础支持；YouTube 自动字幕本身也不准（尤其 Hinglish）。
- **⚠️ 自学习只调排序权重**：五星反馈需至少 8 个不同片段，之后只适配一个小的偏好排序器，**不是训练基础模型**；评分留在本机 `data/feedback.jsonl`。
- **⚠️ macOS / Linux 安装脚本未在真实 Mac 验证**：作者自述"还没在自己 Mac 上试过 `install.sh`"，出问题需自行排查。
- **⚠️ README 与 `CHANGELOG` 口径有冲突**：字幕样式一处写 5 种、另一处写 8 种新样式；以实际安装版本的界面为准。

## 什么时候会再看

- 想搭一条**完全本机、零 API 费用**的"长视频 → 竖屏带字幕切片"链路，又不想把素材整段上传时。
- 想研究"**音频优先 + 平台字幕 + 只下选中片段**"这套省带宽 / 省算力的工程取舍，以及它如何把 85 分钟压到 97 秒时。
- 想参考"**直播聊天尖峰触发切片 + 自动跟播**"这类实时场景的实现边界时。
- 想对比"**桌面端开箱即用切片**"与"**Agent / 可编辑时间轴 / 技能化**"几条不同路线时。
- 想评估 **AGPL-3.0 对切片 SaaS 化**的实际约束时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **最接近的同类：都是"一个链接 → 多平台短视频"的桌面工具**：[autoclip：把一个链接剪成多平台短视频的桌面工具](autoclip-把一个链接剪成多平台短视频的桌面工具.md)——那篇是 **Tauri 桌面 + Docker/Web + CLI/MCP 三形态**，可接云端或本地模型，输出封面 / 文案 / 发布包；本篇更窄，专攻 **YouTube/Twitch/Kick 长视频 → 竖屏切片**，把"音频优先 + 白嫖平台字幕 + 只下选中片段"做到极致。可对照"**多平台成品流水线**"与"**单一场景的省算力切片**"。
- **同属"本地优先 + 可继续编辑"**：[Timeline-Studio：浏览器里的本地优先 AI 视频剪辑器](Timeline-Studio-浏览器里的本地优先AI视频剪辑器.md)——那是**浏览器内多轨时间轴 + WebGPU 本地 AI**（偏"人工精修工作台"）；本篇是**本地服务 + 自动切片**（偏"一条龙出片"）。可对照"可反复改的工程"与"跑完即交付的切片"。
- **同属"给一个视频链接，拿回带字幕成片"**：[jzsub：一条视频链接交付最高画质与双语字幕 MP4 的 Codex 技能](jzsub-一条视频链接交付最高画质与双语字幕MP4的Codex技能.md)——那是**给 Codex 的技能**，重点是最高画质 + 双语字幕 + 烧录 MP4；本篇是**独立本地应用**，重点是自动挑高光与竖屏重构图。一个解决"取回与翻译"，一个解决"挑段与出竖屏"。
- **同属"用 Agent / 技能做视频"，形态不同**：[hypit：给 AI 编程智能体的克隆爆款视频工作流](hypit-给AI编程智能体的克隆爆款视频工作流.md) 与 [baocut：带可编辑时间轴的 AI 视频 Agent](baocut-带可编辑时间轴的AI视频Agent.md)——那两篇把"剪辑"交给 Agent 与可编辑时间轴；本篇把"剪辑"封进**固定启发式 + 本地小模型**的桌面服务，人只做发前复核。可对照"**Agent 可编程**"与"**开箱即用的自动化**"。
- **许可证与网络服务边界可对照**：[Concat：本地优先的开源跨平台视频剪辑器](Concat-本地优先的开源跨平台视频剪辑器.md)——同为 **AGPL-3.0 + 本地优先视频工具**，可对照两者如何处理"本地免费"与"对外提供服务即触发源码义务"的边界。

## 参考来源

- 仓库与 README：https://github.com/iamajmeena/neonclipping
- 官网（含 Windows 一键安装）：https://iamajmeena.github.io/neonclipping/
- 许可证：https://github.com/iamajmeena/neonclipping/blob/main/LICENSE（AGPL-3.0）· `NOTICE`（说明 2026-11-24 前为 MIT）
- Release：https://github.com/iamajmeena/neonclipping/releases （`v1.0.0` / `v1.1.0`）
- 变更记录：`CHANGELOG.md`（2026-11-24 条目已晚于最新 Release）
- 测试报告：`tests/REPORT.md`（作者自述 187 项检查全通过）
- 元数据：ungh.cc（`/repos/iamajmeena/neonclipping`、`/files/main`、`/releases`）与 shields.io（stars / forks / issues / license / languages / contributors，2026-12-02）

以上信息核验于 2026-12-02。**未 clone、未安装、未运行、未实际出片、未测试直播切片 / MCP / 云模型 / 发布 / 手机遥控**；功能、性能与测试结果均来自 README、`CHANGELOG` 与 `NOTICE` 的自述，**未逐一验证**；Star / Fork / Issue 数随时间变化。
