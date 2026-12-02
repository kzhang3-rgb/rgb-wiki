# Ghost-Downloader-3：跨 Windows / macOS / Linux / Android 的多协议下载器

> 一个用 Python + PySide6（Qt / Fluent 风格）写的跨四平台下载器，自述"**下载器的集大成者**"；把 HTTP、磁力 / BT、FTP、M3U8、MPEG-DASH、eD2k 收进同一个 App，另接 YouTube 与 Bilibili（分 P / 合集 / 字幕 / 清晰度）、GitHub 与 HuggingFace（镜像加速），并带浏览器扩展、Feature Packs 插件生态与 aria2 兼容 RPC API。

- 状态：草稿
- 最近核验：2026-12-01（阅读 `main` 分支 `README.md`（英文，约 19.8 KB）与 `LICENSE` 头部、文件清单（549 项）、Release 列表（ungh 返回 30 条，为上限）及 ungh / shields 元数据；**未 clone、未安装、未运行、未装浏览器扩展、未连接任何服务、未复现任何性能宣称**）
- 适用范围：想找一款免费 / 开源、覆盖 Windows / macOS / Linux / Android 的多协议下载管理器。许可为 **GPL-3.0**（强 copyleft）；下载内容的版权与各平台条款边界由使用者自担。

## 核心结论

**一句话定位（README 自述）**：`The only downloader you need.`；中文自述"**下载器的集大成者**"。GitHub 描述同为 `The only downloader you need. 下载器的集大成者。`

**事实：**

1. **跨四平台的原生应用**：Windows `10+`（`x86_64` / `arm64`）、macOS `13.0+`（`x86_64` / `arm64`）、Linux（`glibc 2.35+`，`x86_64` / `arm64`）、Android `9.0+`（`arm64-v8a`）。README 强调"一个 App、四套系统、每处原生"——**Android 端可后台录制直播 M3U8 流**。工程主语言 **Python**（shields `languages/top` 为 82.4%），界面基于 **PySide6 / PyQt-Fluent-Widgets**。

2. **协议与站点的广度是主线**：同一处支持 `HTTP`、`Magnet/BT`、`FTP`、`M3U8`、`MPEG-DASH`、`eD2k`；站点侧接 `YouTube` 与 `Bilibili`（可选片段、任意清晰度与字幕、播放列表与多 P），`GitHub` 与 `HuggingFace` 带**镜像加速**。eD2k 由作者自研引擎 **Kelpie** 支撑，BT 走 `libtorrent`，M3U8/DASH 依托 `N_m3u8DL-RE`，视频站点解析依托 `yt-dlp`。

3. **浏览器接管（"See it. Sniff it. Download it."）**：一个**跟随视频的下载按钮**、扩展弹窗**列出页面上的每种媒体**、点击即下；也支持"按平常方式下载，桌面程序无缝接管"。README 称**无需复制链接，认证状态会随行**。扩展在仓库 `browser_extension/` 下，思路参考 **cat-catch**。

4. **⭐ Feature Packs 插件生态**：能力按"功能包"拆分（仓库 `features/` 下可见 `arxiv_pack` · `bili_pack` · `bittorrent_pack` · `ed2k_pack` · `ffmpeg_pack` · `ftp_pack` · `github_pack` · `http_pack` · `huggingface_pack` · `m3u8_pack` · `wrapped_link_pack` · `yt_dlp_pack` · `zip_pack`），并**通过"自动包更新"独立于主程序推送**。README 的 Roadmap 把"**把插件 API 公开**"列为待办（即生态已运转、API 仍在稳定中）。

5. **可控性与接口**：提供 **aria2 兼容的 RPC API** 供第三方工具接入；下载中可**改 URL / headers / 代理**，进度不丢。命令行工具 **`ghd`**（从"设置 → 命令行工具"安装）含 `probe`（预览 URL，不入任务）/ `add`（含 `--select` 选文件）/ `tasks` / `task` / `pause` / `start` / `remove` / `wait`。

6. **反检测与速度口径**：README 称"智能分片、不落合并"、"自动探测带宽"、使用**真实浏览器 TLS 指纹**（依赖 `wreq`），以"对反爬不可见"。**这些均为自述、未复现。**

7. **工程与规模**：549 个文件、大量 `app/`（PySide6 视图 / 服务 / 平台适配层）与 `features/`（功能包）、`tests/`（含各功能包单测）、`docs/adr/`（**40 余条架构决策记录**，编号可见 `0001`–`0038`）、`tools/ghd` 与 `tools/updater`（C）。翻译在 **Crowdin** 上协作（源文本为简体中文，英文由 @i0ntempest 人工校订）；README 明示**不接受直接改翻译文件的 PR**。

**判断（个人看法，未验证）**：把"**多协议 + 多站点 + 浏览器接管 + 插件生态 + 兼容 aria2 的接口**"这五件事同时做进一个跨四平台 App，是它与"单一用途下载器"拉开差距的地方；`docs/adr/` 这种把决策留痕的做法也少见。但要留意三点：① **README 顶部带商业赞助位**（Swiftproxy / IPStar 代理 IP 广告），"项目自述"与"广告文案"需分开看；② 作者声明**因学业更新放缓**；③ Feature Packs 走自动更新，意味着程序会联网拉取插件。

## 项目信息

| 项 | 值 |
| --- | --- |
| 仓库 | [XiaoYouChR/Ghost-Downloader-3](https://github.com/XiaoYouChR/Ghost-Downloader-3) |
| 描述 | The only downloader you need. 下载器的集大成者。 |
| 许可 | **GPL-3.0**（`LICENSE` 为 GNU GPL v3 全文；README《License》亦写 "GPL v3.0"） |
| 主语言 | **Python**（shields `languages/top` = `python` 82.4%） |
| 关注度 | ungh **21901 Star / 62 关注 / 1514 Fork**；shields **22k / 1.5k**、**104 open Issue、18 贡献者**（2026-12-01 快照） |
| 时间 | **2023-08-16 创建**；`pushedAt` **2026-11-30**；`updatedAt` **2026-11-30** |
| 默认分支 | `main` |
| Release | **≥30**（ungh 返回 30 条上限），最新 **`v4.6.2`（2026-11-29）** |
| 文件数 | **549** |
| 支持平台 | Windows `10+` · macOS `13.0+` · Linux `glibc 2.35+` · Android `9.0+` |
| 官网 / 文档 | <https://gd.xychr.com/> |

## 功能与形态

- **协议**：HTTP(S)、Magnet / BT、FTP、M3U8、MPEG-DASH、eD2k。
- **站点**：YouTube、Bilibili（清晰度 / 字幕 / 分 P / 合集）、GitHub、HuggingFace（镜像加速）。
- **浏览器扩展**：跟随视频的下载按钮、弹窗列出页面媒体、认证态随行、桌面程序无缝接管下载。
- **Android**：可**后台录制直播 M3U8 流**并持续下载（README 附示意图）。
- **Feature Packs**：以功能包拆分协议 / 站点能力，经"自动包更新"推送；Roadmap 待办是公开插件 API。
- **接口与自动化**：`aria2` 兼容 RPC API；命令行 `ghd`（`probe` / `add --select` / `tasks` / `task` / `pause` / `start` / `remove` / `wait`）。
- **下载可控性**：下载中改 URL / headers / 代理，进度不丢。
- **发行**：多平台安装包由 **SignPath.io**（证书由 SignPath Foundation 提供）免费签名；Arch Linux AUR 有社区包 `ghost-downloader-bin` / `ghost-downloader-git`。
- **主要依赖**（README《References》）：`Kelpie`（自研 eD2k）、`libtorrent`、`N_m3u8DL-RE`、`yt-dlp`、`wreq`（TLS 指纹）、`FFmpeg`、`PySide6` / `PyQt-Fluent-Widgets`、`uvloop` / `winloop`、`aioftp`、`QuickJS-NG`、`Nuitka`（编译）。

## 使用前需要注意

- **⚠️ GPL-3.0（强 copyleft）**：修改 / 再分发需遵守 GPL v3 相应义务；商用前逐条读 `LICENSE`。
- **⚠️ README 顶部带商业赞助位**：`Swiftproxy` / `IPStar` 均为**代理 IP 服务广告**（仓库 `.github/assets/ad/`），属推广内容、非项目技术自述，阅读时注意区分。
- **⚠️ 更新节奏放缓**：README 与最新 Release 均声明"**由于本人学业原因，更新节奏有所放缓**"。
- **⚠️ 联网行为不止于下载**：Feature Packs 经**自动包更新**推送；官网 / 翻译（Crowdin）/ 更新检查等都会发起网络请求。
- **⚠️ 平台与硬件门槛**：Linux 需 `glibc 2.35+`；README 警告 **Qt `6.6+` 不再支持不含 `AVX` 指令集的 CPU**——较老的 CPU 可能无法运行。
- **⚠️ aria2 兼容 RPC API 的暴露面**：开启后会在本机 / 局域网监听端口供第三方工具调用，**绑定地址与鉴权需自行确认**（服务侧的 `app/services/aria2_rpc.py` / `browser_service.py` 等负责）。
- **⚠️ 浏览器接管与解析的合规边界**：下载 YouTube / Bilibili 等平台内容可能触及平台条款与版权；eD2k / BT 内容的合法性由使用者自担。
- **⚠️ 性能与"反爬不可见"为自述**："智能分片不分块合并""自动探测带宽""真实浏览器 TLS 指纹对反爬不可见"等均为 README 自述，**未复现**。
- **⚠️ 关注度口径**：ungh 21901 Star / 1514 Fork / 62 关注 vs shields 22k / 1.5k，两源略有差异；104 open Issue 数量偏多。

## 什么时候会再看

- 需要一款**同时覆盖 HTTP / BT 磁力 / FTP / M3U8 / DASH / eD2k**、且跨桌面与 Android 的免费开源下载器时。
- 想参考"**把多协议下载能力做成可自动更新的 Feature Packs 插件生态**"的组织方式时。
- 想对照"**aria2 兼容 API / 兼容 RPC**"在不同下载器里的落法时。
- 想借鉴"**用 `docs/adr/` 逐条留痕架构决策**"的工程习惯时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同为"多协议 + 跨平台 + 浏览器接管"的免费 / 开源下载器，最直接的同位对照**：[FluxDown：Rust 驱动的多协议下载管理器（内置 MCP，可自托管）](FluxDown-Rust写的多协议下载管理器.md)——两者都覆盖 `HTTP / FTP / BitTorrent 磁力 / eD2K / HLS / DASH`、都有浏览器扩展、都暴露 **`aria2` 兼容 JSON-RPC**；差异在：FluxDown 是 **Rust 引擎 + 多宿主**、内建 **MCP**、自带 **Web 管理界面**，本篇是 **Python / Qt** 单栈 App、覆盖口径更偏"YouTube / Bilibili / GitHub / HuggingFace 站点加速"、以 **Feature Packs** 组织能力。可对照"**一个引擎多客户端 + MCP**"与"**一个 App 多协议 + 插件包**"两条路线，以及两者对代理 / 赞助位的处理。
- **同为"免费的 IDM 替代"取向，实现与口径不同**：[misterdownloadmanager：用 Rust 从零写的"干净房间"多协议下载管理器](misterdownloadmanager-用Rust从零写的干净房间多协议下载管理器.md)——那是**纯 Rust clean-room** 实现、主打"比 IDM 快且免费"、内建 **MCP**、可无头跑在 NAS；本篇是 Python / Qt 的跨四平台 App。可对照"**clean-room 重写**"与"**聚合多个现成引擎（libtorrent / yt-dlp / N_m3u8DL-RE / Kelpie）**"两种做法，以及两者对"性能宣称口径"的写法（那篇明确是**回环自测**）。
- **同为"多平台媒体下载器"，形态与许可不同**：[galaxy-downloader：多平台媒体下载器](galaxy-downloader-多平台媒体下载器.md)——那是**网页 / 自托管**形态、覆盖 **23 个平台**的媒体下载（B 站 / 抖音 / 小红书 / TikTok 等），且用**自定义"源码可用"许可证（非 OSI 开源）**、解析依赖后端 API；本篇是**桌面端 App**、许可为 **GPL-3.0**、站点侧聚焦 YouTube / Bilibili / GitHub / HuggingFace。可对照"**Web 应用 + 后端解析**"与"**桌面 App + 本地引擎**"两条路线，以及两者许可边界与平台覆盖的差异。
- **BT / 磁力的上游近邻**：[magnet-finder：多站点磁力搜索与种子数排序](magnet-finder-多站点磁力搜索与种子数排序.md)——那是一个**只聚合公开搜索 API 的磁力搜索客户端**（不托管 / 不分发 / 不索引文件内容，可一键推送 qBittorrent）；本篇是**下载器本体**（`Magnet/BT` 是它支持的协议之一）。两者是"**找资源**"与"**下资源**"的上下游，可对照"搜索客户端"与"下载器"在免责与合规声明上的不同写法。

## 参考来源

- 项目仓库与 README（英文，约 19.8 KB）：https://github.com/XiaoYouChR/Ghost-Downloader-3
- 中文 README：https://github.com/XiaoYouChR/Ghost-Downloader-3/blob/main/README_zh.md
- 官方文档：https://gd.xychr.com/
- 许可（GPL-3.0）：https://github.com/XiaoYouChR/Ghost-Downloader-3/blob/main/LICENSE
- 最新 Release `v4.6.2`：https://github.com/XiaoYouChR/Ghost-Downloader-3/releases/tag/v4.6.2
- 元数据（Star / Fork / Watcher / 创建与推送时间 / 默认分支 / Release 列表 / 文件清单）：ungh.cc `repos`、`releases`、`files` 接口，2026-12-01

以上信息核验于 2026-12-01，仅阅读仓库文档与元数据，未安装运行，未复现任何性能或反检测宣称。
