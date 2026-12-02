# misterdownloadmanager：用 Rust 从零写的"干净房间"多协议下载管理器

> 一个**用纯 Rust 从零写的下载管理器**（自称"**终极开源、clean-room、跨平台**"），定位很直白：**"Downloads faster than IDM. Free, forever."**——桌面 **egui** 界面 + 多协议**下载引擎**（HTTP / 多线程分片 / 续传 / 种子 / 磁力 / 网页视频 / 图库 / debrid）+ 浏览器扩展 + **内置 MCP server**（给 AI 助手管下载）+ CLI + 可无头跑在 NAS（Docker / Unraid）。三件事最值得记：① **⭐ 它明确声明自己是 clean-room 实现**——**没反编译、没解包 IDM**，只是"像用户一样"从公开文档与黑盒使用中学习；② **性能宣称是 loopback 自测**（本地测试服务器上的 1 GB 文件 1 s vs IDM 5.5 s），**不是公网实测**；③ **创建约三周半就冲到 17k Star**（很新、形态已相当完整）。

- 状态：草稿
- 最近核验：2026-11-24（阅读 `main` 分支 `README.md` 全文、`LICENSE`、文件清单（2,556 项，含 crates 工作区结构）与 ungh / shields 元数据、Release 列表；**未 clone、未构建、未安装、未运行、未装浏览器扩展、未启用 MCP、未跑基准或测试、未审计源码**）
- 适用范围：**想找一款免费 / 开源、跨 Windows / Linux（macOS 实验性）、带浏览器接管与多协议的下载管理器**的读者；构建侧需 **Rust stable 1.98+**（Windows 上 MSVC 工具链；引擎的"类浏览器连接"另需 CMake、LLVM libclang、Windows 上 NASM）。许可 **GPL-3.0**

## 核心结论

**1. 一句话定位（README 自述）**：`Downloads faster than IDM. Free, forever.`——把"**IDM 那套熟悉的窗口**"用**自己的实现**重做，**下载更快、且免费**。GitHub 描述为：`The ultimate open-source, clean-room download manager written from scratch in pure Rust for Windows, Mac, and Linux`。

**2. ⭐ 最该记的是它的"clean-room"声明（README 专章《Not a reverse-engineering project》）**——这是它区别于"套壳 / 逆向 IDM"的关键定位。逐条：**不含** IDM 的**任何代码、二进制、美术、图标、声音或文本**，也不含任何其它下载管理器的代码；**没解包**——**从未对任何 IDM 文件做反汇编 / 反编译 / 调试 / 打补丁或界面以下的检视**，**从未触碰或绕过其授权、试用与注册**；做法是"**像用户一样学习**"——从 IDM 的**公开文档 / 帮助页 / 公开截图**与**一份授权副本的黑盒使用**中学习（从**自有测试服务器**下载测试文件、观察网络与屏幕）；**引擎按公开标准**（HTTP：**RFC 9110 / RFC 9112**）设计并与 IDM 无关；**不隶属 Tonec Inc.**，`Internet Download Manager` / `IDM` 为其商标，此处**仅用于描述人们已熟悉的布局与做对比**。

**3. ⚠️ 性能宣称是"回环自测"，要看清口径**：README 的对比**不是公网实测**——原文明确"**measured on the same computer, downloading from a test server on that computer (a loopback test: it times the programs, not an internet connection)**"，即**测的是程序本身、不是你的网速**。基准细节：两台程序从**同一台本机测试服务器**（`crates/labserver`）下**相同文件**、**各自默认设置**、**每个场景七次**；README 称 MDM **七个场景全胜**、差异**统计显著（Mann-Whitney p < 0.001）**、且**每场 CPU 占用更低**；在"**只允许两条连接**的服务器"上 MDM 用 2 条仍先完成、IDM 开了 480 条。**这些数字均为 README 自报、本笔记未复现。**

**4. 形态与规模**：**Cargo 工作区**（edition 2024），按 crate 切分能力（引擎 / 应用 / CLI / MCP / 浏览器宿主 / IPC / 远程控制 / 崩溃报告 / debrid / 解压 / geo / 工具 / 种子 / 测试服务器，见下）。**86 种语言**（含**阿拉伯语 / 希伯来语 / 波斯语 / 乌尔都语 / 维吾尔语的右到左镜像界面**）；**官网 misterdownloadmanager.com**；浏览器扩展在 **Firefox Add-ons 与 Chrome Web Store** 上架。

**5. 诚实度写得不含糊**：README《Status and helping out》自陈"**MDM 还年轻**"——引擎 / 主窗口 / 浏览器集成在 Windows 与 Linux **扎实**，但**部分角落"暂时够用"**；**翻译是机器生成的**（`i18n/` 里标 `#, machine` 的行等母语者校对，目前仅**马来语**经过母语者审校）；**尚未代码签名**；**macOS 构建未在 Mac 上试过**（标 `-experimental`）；Linux 上 **Orca 屏幕阅读器**与 **Flatpak 浏览器**尚不支持。

**个人判断（未验证）**：它把"**让人熟悉的界面 + 自研引擎 + 多协议 + 浏览器接管 + MCP / CLI / 无头**"一次性铺开，且发布节奏与生态（扩展上架、Winget、Docker / Unraid、官网）都做起来了——**创建约三周半达 17k Star** 的增速说明它踩中了"免费 IDM 替代"这个需求。但两处需自己把握：**性能口径是回环自测**（"比 IDM 快 5×"不宜直接外推到你的真实网络），**代码签名与 macOS 支持仍缺**（Windows 首次运行可能提示"Windows 已保护你的电脑"、杀软可能误报）。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [anefzaoui/misterdownloadmanager](https://github.com/anefzaoui/misterdownloadmanager) |
| 描述（GitHub） | `misterdownloadmanager: The ultimate open-source, clean-room download manager written from scratch in pure Rust for Windows, Mac, and Linux` |
| 归属 | 个人账号 `anefzaoui`；版权署名 **Ahmed Nefzaoui** |
| 官网 | [misterdownloadmanager.com](https://misterdownloadmanager.com)（下载 / 帮助 / 新闻） |
| 许可证 | **GNU General Public License v3.0（GPL-3.0）**（`LICENSE` 35,149 B；shields license=`GPL-3.0`；README：`or (at your option) any later version`） |
| 主语言 | shields 顶层 **Rust 66.5%** |
| 技术栈 / 形态 | **Cargo 工作区（edition 2024）**：`mdm-engine`（引擎：分片 / 连接 / 续传 / 限速）· `mdm-app`（桌面 **egui**，`--headless` 用于服务器）· `mdm-cli` · `mdm-mcp`（**MCP server**）· `mdm-nmhost`（浏览器 native messaging 宿主）· `mdm-ipc` · `mdm-remote`（HTTPS 远程控制页，配对手机）· `mdm-crash` · `mdm-debrid` · `mdm-extract`（zip / tar / gz / xz；7z 与 RAR 经 7-Zip）· `mdm-geo`（按本机 IP 表显示服务器国别）· `mdm-tools`（yt-dlp / ffmpeg / gallery-dl）· `mdm-torrent`（**librqbit**）· `mdm-labserver`（带故障注入的测试服务器） |
| 关注度 | **16,514 Star / 1,411 Fork / 73 关注**（ungh.cc，2026-11-24；shields 同期 **17k Star / 1.5k Fork**）、**104 开放 Issue、贡献者 55 人** |
| 维护状态 | **2026-10-29 创建**（很新）；`pushedAt` **2026-11-22**、页面 `updatedAt` **2026-11-22**（活跃） |
| 默认分支 / Release | `main`；**8 Release**（最新 **v0.5.2**，2026-11-09 发布，含 24 个资产；ARM64 与 32 位文件自 0.5.2 起随每个版本提供） |
| 体积 / 结构 | `main` 文件树 **2,556 项**：`crates/` 1,503 · `docs/` 236 · `tools/` 232 · `i18n/` 197 · `website/` 112 · `fuzz/` 70 · `extension/` 66 · `.claude/` 64 · `art/` 29 · `.github/` 17 |
| 分发布局 | **Windows**（x64 / ARM64 / 32 位；`setup.exe` / `portable.zip` / `x64.zip`，扩展另有 `extension-chromium.zip`）· **Linux**（`.deb` / `.rpm` / `.AppImage` / `.tar.gz`，x86-64 与 ARM64）· **macOS**（arm64 / Intel 的 `.dmg`，均标 `-experimental`）；亦有 **WinGet**（`AhmedNefzaoui.MisterDownloadManager`）、**Docker / Unraid** 无头 |

## 功能面（README 自述）

- **下载引擎**：**多线程并发取分片 + 持续再平衡至最后一字节**；**崩溃 / 重启 / 断线后续传**不从头来。
- **浏览器接管**：**Firefox / Chrome / Edge / Brave / Opera / Vivaldi / Helium**（扩展在两大商店；MDM 未运行时下载交回浏览器）。
- **多协议 / 多媒介**：**网页视频**（页面浮出下载按钮，含播放列表 / 字幕 / 仅音频）· **图库**（gallery-dl）· **种子与磁力**（顺序下载、RSS、做种限制）· **多链接**（Link grabber 分类打包，下载完自动解压 zip / 7z / rar；支持 link 站点的 **Click'n'Load**）· **Debrid 账号**（Real-Debrid / AllDebrid / Premiumize / TorBox / Mega-Debrid，实验性）。
- **调度与网络**：**队列 + 可唤醒电脑的调度器**（可下完自动关机）· **仅走指定 VPN 适配器 + kill switch + 加密 DNS**（每次下载显示服务器国别）· **仅在你用电脑时限速**。
- **远程与自动化**：**从手机（局域网）控制**、或**无窗口跑在 NAS**（Docker / Unraid）· **IDM 命令行开关兼容 + 自命令行工具 + 本地 API** · **MCP server**（让 Claude / Cursor / VS Code 列出 / 添加 / 暂停 / 移除下载）。
- **界面**：日夜模式与多主题（Classic / Native / High contrast / Metro / Adwaita / Breeze / Luna / Aero / Aqua，或自定义）· 界面放大至 200% · **86 种语言** · 便携版（U 盘）· **键盘操作与屏幕阅读器（Narrator / NVDA）**（**Linux 上 Orca 尚不支持**）。

## 使用前需要注意

- **⚠️ 性能口径是"回环自测"（事实）**：README 明说对比是在**同一台电脑、从本机测试服务器**下载（`a loopback test: it times the programs, not an internet connection`），比的是**程序本身而非你的网速**。"比 IDM 快 5× / 小文件 100×+ / 弱网 3×"均为 README 自报的单机七轮结果，**不能直接外推到你的真实网络**。
- **⚠️ "clean-room / 不逆向 IDM"是项目自述（事实 + 边界）**：README 用一整节声明**未反编译、未解包、未绕过授权**，只从公开文档与黑盒使用中学习；这**是它的声明**，**本笔记未独立验证**。同样的边界也意味着：**它是"仿其形、自研其里"，而不是 IDM 的移植**。
- **⚠️ 尚未代码签名（事实）**：README 自陈**未做代码签名**（免费签名由 SignPath.io 提供）；Windows **首次运行可能提示"Windows 已保护你的电脑"**（需 More info → Run anyway），**杀软可能误报**（README 给了"如何确认你这份是我们的"与上报误报的路径）。
- **⚠️ macOS 是"实验性"、Linux 有缺口（事实）**：**macOS 构建作者自己都没在 Mac 上试过**（标 `-experimental`）；**Linux** 上 **Orca 屏幕阅读器不可用**、**Flatpak 浏览器连不上**；32 位 Windows 需**自备 ffmpeg**（Helpers）才有最佳视频质量。
- **⚠️ 翻译多为机器生成（事实）**：README 自陈翻译**多为机器生成**，`i18n/` 中标 `#, machine` 的行**等母语者校对**（目前仅**马来语**经母语者审校）。
- **⚠️ 下载器通用版权风险（事实）**：它支持**种子 / 磁力、网页视频、图库、debrid**——**下载什么、是否合规取决于使用者**；README 把"免费、无广告、无试用、无账号"作为定位，但**内容来源与平台条款的边界不在项目责任范围内**。
- **⚠️ 很新、迭代极快（事实）**：**2026-10-29 创建**、核验时约三周半、`pushedAt` 接近核验日、**104 个开放 Issue**——功能与行为可能快速变化，文档与实现有出入属正常。
- **⚠️ 本笔记未做任何验证**：**未 clone、未构建、未安装、未运行、未装浏览器扩展、未启用 MCP、未跑基准或测试、未审计源码**。功能、端点、默认值与性能口径均**来自 README 与仓库文件本身**。

## 什么时候会再看

- 需要一款**免费 / 开源、跨平台、带浏览器接管 + 多协议（HTTP / BT / 磁力 / 网页视频 / debrid）的下载管理器**时。
- 想参考"**clean-room 重做一个熟悉的工具**"该怎么**把边界声明写清楚**（不含他人代码 / 未反编译 / 只从公开信息与黑盒学习 / 不隶属）时。
- 想参考"**一个 Rust 引擎 + 多宿主（桌面 / CLI / MCP / 浏览器宿主 / 无头 / 远程）**"这种**能力面组织方式**时。
- 想对照"**下载工具**"的不同定位（多协议管理器 vs 媒体专用下载器 vs 局域网传输，见相关笔记）时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同为"Rust 写的多协议下载管理器"，许可与形态不同**：[FluxDown：Rust 驱动的多协议下载管理器（内置 MCP，可自托管）](FluxDown-Rust写的多协议下载管理器.md)——那是 **AGPL-3.0**、**桌面 GPUI + 安卓 / iOS + React Web + CLI** 共用一引擎、且**自陈"不是零遥测应用"**；本篇是 **GPL-3.0**、**egui 桌面 + 浏览器扩展 + CLI / MCP / 无头**、且**自陈 clean-room 重做 IDM 形态**。两者都"一个引擎多宿主 + 内置 MCP"，可对照**许可（AGPL vs GPL）、客户端面**与**遥测口径**的差异。
- **同为"下载工具"，媒介与授权不同**：[galaxy-downloader：多平台媒体下载器](galaxy-downloader-多平台媒体下载器.md)——那是**视频 / 图文为主的网页应用**（解析靠作者自建后端、**自定义非开源许可**）；本篇是**跨平台多协议管理器**（GPL-3.0、可自托管、含 API / CLI / MCP）；一个面向"取回某平台内容"，一个面向"管理各类下载"。
- **同为"取回内容"，一个跨互联网一个只在局域网**：[LocalSend：局域网内跨设备传文件的开源 AirDrop 替代](localsend-局域网内跨设备传文件的开源AirDrop替代.md)——那是**同局域网内设备之间点对点**传文件 / 文本（不经服务器、默认端口 53317）；本篇是**从互联网多协议下载**（含种子 / 磁力 / debrid）。可对照"**取回远端内容**"与"**在近端设备间搬运**"两类路径。
- **同属"用 AI 客户端管本地任务"的接口层**：[agentplay：把编码 Agent 的会话回放成"地图 + 时间线"的本地查看器](agentplay-把编码Agent会话回放成地图与时间线的本地查看器.md)——那是**只读的会话回放**，本篇的 **MCP server 是"可写"的**（能列出 / 添加 / 暂停 / 移除下载）；可对照"**给 Agent 的本地能力**"里"**只读观测**"与"**可写操作**"两种接口。

- **同为"把远端内容取回本地"，数据来源不同**：[icloud_photos_downloader：从 iCloud 下载全部照片的命令行工具](icloud_photos_downloader-从iCloud下载全部照片的命令行工具.md)——那是**从 iCloud 照片库同步到本地**的跨平台 CLI（MIT、命令名 `icloudpd`、含 2SA/2FA 与会话管理）；本篇是**多协议下载管理器**。可对照"**私有云端账号数据**"与"**开放协议内容**"两类来源。
- **同为"免费的 IDM 替代"取向，实现与覆盖平台不同**：[Ghost-Downloader-3：跨 Windows / macOS / Linux / Android 的多协议下载器](Ghost-Downloader-3-跨四平台的多协议下载器.md)——那是 **Python + PySide6** 的跨四平台 App（**GPL-3.0**、多协议 + 浏览器接管 + **Feature Packs** 插件生态、站点侧含 YouTube / Bilibili / GitHub / HuggingFace 加速，但**未提 MCP**）；本篇是**纯 Rust clean-room** 实现（**GPL-3.0**、**内置 MCP**、可无头跑 NAS）。可对照"**聚合现成引擎（libtorrent / yt-dlp / N_m3u8DL-RE / Kelpie）**"与"**从零 clean-room**"两种做法，以及两者在平台覆盖（含 Android vs 以 Windows / Linux 为主）与性能口径写法上的差异。

## 参考来源

- 仓库主页与 `README.md`（核验日期 2026-11-24）：https://github.com/anefzaoui/misterdownloadmanager
- 官网与文档：https://misterdownloadmanager.com ；仓库内 `docs/ARCHITECTURE.md` · `docs/getting-started.md` · `docs/server.md` · `docs/command-line.md` · `docs/ai-assistants.md` · `docs/bench/run5/REPORT.md`（基准报告）· `ATTRIBUTION.md`
- 基准（README 自报）：回环测试（本机测试服务器 `crates/labserver`）、七场景各七轮、Mann-Whitney p < 0.001
- 元数据（Star / Fork / 关注 / Issue / 贡献者 / 创建与推送时间 / 默认分支 / Release 数 / 文件数 / 主语言）：ungh.cc 镜像与 shields.io 徽章，2026-11-24

以上信息核验于 2026-11-24：仓库内容与 Star 数可能变化。**未 clone、未构建、未安装、未运行、未装浏览器扩展、未启用 MCP、未跑基准或测试、未审计源码**；功能、端点、默认值与性能口径均来自 README 与仓库文件本身。**⚠️ 性能宣称（比 IDM 快 5× 等）为 README 的回环自测、本笔记未复现，不能直接外推到真实网络；⚠️ "clean-room、未逆向 IDM"为项目自述，本笔记未独立验证。**
