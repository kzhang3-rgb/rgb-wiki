# Concat：本地优先的开源跨平台视频剪辑器

> 记录它主张的两件事——**"视频剪辑该像本地软件一样：不传云端、不订阅、不加水印"**，把 AI 字幕/配音/抠像都做成"设置里下载一次、之后离线跑"的本地模型；以及**它同时把剪辑器暴露成给脚本与 AI Agent 的服务（内置 MCP + JSON-RPC，源码编译再加 gRPC 与 CLI）**。必须先看清的三条边界：**许可证是 AGPL-3.0（copyleft，另有商业授权选项）**、**当前是 Beta**、**Windows/macOS 构建尚未签名**。

- 状态：草稿
- 最近核验：2026-11-24（阅读 `main` 分支 README 全文（157 行 / 约 11.9 KB）、根目录 `LICENSE`（AGPL-3.0 全文）、完整文件清单与 ungh.cc / shields.io 元数据、Release 列表；**未 clone、未下载安装包、未安装、未运行、未审计源码**）
- 适用范围：**桌面 + 移动的本地视频剪辑应用**，官方称支持 **macOS（Intel / Apple silicon）、Windows（x64）、Linux（x64 / ARM）、Android、iOS/iPadOS（侧载）**；Windows ARM 构建**暂停**（#326）；仓库侧重 **Rust 源码**，可脚本化接口为 **MCP + JSON-RPC**（源码编译额外提供 gRPC 与 CLI）

## 核心结论

**项目自述（事实）**：Concat 官方一句话是"**真正的免费、开源、本地优先、跨平台视频编辑器。可通过 JSON-RPC API 与 MCP 脚本化。**"README 把它概括为："**一个面向 macOS、Windows、Linux、Android 与 iOS 的免费开源视频编辑器**"，覆盖自动字幕、人声分离、文本转语音与声音克隆、抠像、动画与关键帧、特效与字幕条、多轨剪辑、4K 导出，并强调"**没有水印、没有账号、没有订阅、不上传**"——"**一切都跑在你的机器上**"；字幕/语音/抠像用的 AI 模型**在设置里下载一次后离线可用**，"**你的素材永不离开磁盘**"。作者把它定位给短视频（TikTok / Reels / Shorts）、YouTube、教程录屏、播客切片与梗图，并注明"**也给机器用**"：**内置 MCP 服务器（`concat --mcp`）与 JSON-RPC API**，让脚本和 AI Agent 也能剪片。

**三条最值得记的点：**

1. **"truly free" 指无付费墙，不是无许可约束。** README 反复强调"无水位、无账号、无付费墙、永不"，且全部本地；但**许可证是 AGPL-3.0-or-later**（`LICENSE` 为 GNU Affero GPL v3 全文，徽章 `AGPL-3.0`），README 明确"**闭源用需商业授权，见 `LICENSING.md`**"。也就是说"免费"针对**开源/GPL 兼容**用途，**要闭源集成须买商业许可**。
2. **它自带双重可编程入口。** 官方随 app 发布 **MCP 服务器（`concat --mcp`，配置见 `docs/MCP.md`）** 与 **JSON-RPC API**；**从源码构建还会额外得到 gRPC 与命令行工具**。开发者文档在 `concat.standalones.org/docs`，覆盖 Concat API 及其 **JSON-RPC 与 gRPC** 两种传输。
3. **已有可下载的预编译产物，且分流"程序"与"模型"。** GitHub Releases **共 13 个发行版，最新 `v0.2.12`（2026-11-19）**，各版本带十多个约 **80–150 MB 的安装包/分发包**（ungh 未返回资产名，仅见体积）与一个校验和文件；另有独立发行 **`models-v1`（2026-11-15）** 打包数十到数百 MB 的**可选模型**（与"设置里下载 AI 模型"对应）。下载既可从官网 `concat.standalones.org/#download`，也可从 Releases 自选（含安装器、包与校验和）。

**我的判断（未经实测）**：这是一个**由个人主导、增长极快（创建约 3 个月即 ~1.97 万 Star）的重型 Rust 桌面项目**，卖点押在"**本地优先 + 一键脚本化/Agent 化**"上——把专业剪辑能力（多轨、关键帧、曲线、4K 导出）与本地 AI（字幕/配音/抠像）捆在一起，再用 **MCP + JSON-RPC** 把它变成"能被 Agent 剪的编辑器"。**仓库体量很大（1,870 文件，含 vendored `whisper.cpp`）**，构建门槛不低（Rust 1.93+、FFmpeg 7+、cmake、C++ 编译器）。所有功能、性能与平台口径**均照录 README / 元数据，我未下载、未安装、未运行、未审计源码**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [jub0t/Concat](https://github.com/jub0t/Concat) |
| 描述 | "Beta: The truly free, open-source, local-first, cross-platform video editor. Scriptable through a JSON-RPC API & MCP." |
| 归属 | 个人开发者 `jub0t`（赞助/商业联系 `jub0trd@gmail.com`），附 Discord（`discord.gg/DVuPfpXfqP`）、Trendshift 徽章，**非公司化组织** |
| 许可证 | **AGPL-3.0-or-later**（shields 徽章 `AGPL-3.0`；`LICENSE` 为 GNU Affero GPL v3 全文；README 末尾"Licence"段写明 AGPL-3.0-or-later，并称**闭源使用需商业授权，见 `LICENSING.md`**）。⚠️ 与宽松许可不同，属 **copyleft**，见"使用前需要注意"① |
| 主语言 | **Rust 73.9%**（shields.io `languages/top`，2026-11-24）；另有 CMake/C++（`android-native/`、vendored whisper.cpp）等 |
| 技术栈 | Rust 桌面应用（`cargo run -p concat`；构建要求 **Rust 1.93+**）· **FFmpeg 7+** 与 cmake/C++ 编译器 · **vendored `whisper.cpp`**（`src/patches/whisper-rs-sys/whisper.cpp`，用于本地字幕）· 跨平台目标（`android-native/`、`scripts/android-libs.sh`、`scripts/ios-app.sh`、`scripts/ffmpeg-*.sh`）· **MCP + JSON-RPC**（源码编译加 gRPC / CLI） |
| 关注度 | **19,713 Star / 2,409 Fork / 103 Watcher**（ungh.cc，2026-11-24）；开放 Issue **279**、贡献者 **56**（shields.io，2026-11-24） |
| 维护状态 | **2026-08-25 创建**；ungh 报 `pushedAt` 2026-11-23、`updatedAt` 2026-11-23，`last-commit` 徽章 "today"（**非常活跃**，创建仅约 3 个月） |
| 默认分支 | `main` |
| 发行版 | **13 个 Release**（ungh.cc，2026-11-24；**未达 ungh 的 30 条上限，故视为完整**）：最新 **`v0.2.12`（2026-11-19 建）**，此前为 `models-v1`、`v0.2.11`…`v0.2.2`。`v0.2.12` 带 **16 个资产**（约 80–150 MB/个的安装包或分发包，另有一个约 0.02 MB 的校验和文件）；**`models-v1`（2026-11-15）** 单独打包 22 个**可选模型**（2 MB–465 MB）。**ungh 未返回资产文件名**，具体命名未核实 |
| 体积 / 目录 | `main` 分支 **1,870 个文件**；顶层 `src`（1,652）、`assets`（58）、`android-native`（53）、`scripts`（48）、`docs`（30）、`.github`（12），根目录另含 `README.md`、`LICENSE`、`LICENSING.md`、`CONTRIBUTING.md`、`CODE_SIGNING.md`、`TRANSLATING.md`、`TRADEMARK.md`、`THIRD_PARTY_NOTICES.md`、`CODE_OF_CONDUCT.md`、`CLA.md`、`SECURITY.md`、`flake.nix` 与 `models/`；`src/` 内含 vendored `whisper.cpp` |
| 官网 / 文档 | 官网与下载 <https://concat.standalones.org/>（`#download`）；开发者文档 `/docs`（API：JSON-RPC 与 gRPC）；系统要求 `/guides/system-requirements`；`docs/MCP.md`（Agent 接入）；代码签名策略 `CODE_SIGNING.md` |

## 它能做什么（README 自述）

**核心定位**：跨平台、本地、免费的完整剪辑器——**无水印、无账号、无订阅、不上传**，**AI 也与素材一样留本机、可离线**。

**主要能力（README 摘录）：**

- **自动字幕**：按你所说的语言在本机生成，可加样式、上时间线；
- **人声分离**：从音乐或噪声里抽人声、或去掉人声，各部分独立音量；
- **文本转语音 + 声音克隆**（桌面）：内置本地嗓音，或用几秒录音克隆任意嗓音；
- **抠像 / 绿幕 / 遮罩**：人物物体自动抠出，绿幕自动键控，每片段可叠多组遮罩（各带模式与关键帧）；
- **特效与转场**：**100+ 特效/滤镜/转场、25 个音效**，实时预览，"转场本身也是一个可裁剪的片段"；
- **关键帧与曲线**：位置、缩放、大小、旋转、不透明度、音量、特效参数，内置曲线编辑器；
- **变速与速度曲线**、冻结帧、倒放；**增强与稳定**（老素材修复至最高 2K）；
- **精确剪辑**：切分、裁剪、涟漪、合并、磁性时间线，预览与导出**同帧对齐**；
- **多轨 / 多时间线**、混合模式、裁剪、翻转；
- **字幕条与形状**：字体、描边、阴影、底板、彩色 emoji，并含阿拉伯文/中文/印地文/泰文等**十余种语言的预设**；
- **配音与一键清音**：在剪辑上录音，降噪/增强人声/响度对齐，另含多种变声；
- **导出**：**H.264 / HEVC / AV1**，使用本机编码器，最高 **4K 60、10-bit**；**内置代理（proxy）**保证 4K 顺滑；
- **可脚本化**：内置 **MCP 服务器**（`concat --mcp`，"一行配置"接 Claude 等 Agent）与 **JSON-RPC API**；源码构建**加 gRPC 与命令行工具**。

**平台状态（README）：** ✅ Windows x64（ARM 暂停：#326，提供 setup 与 `.msi`，未签名时需 SmartScreen "仍要运行"）· ✅ macOS（Intel/Apple silicon，未签名需 `xattr -dr com.apple.quarantine /Applications/Concat.app`）· ✅ Linux x64/ARM（`.deb`/`.rpm`/`.AppImage`/Arch 包，另有社区 Flatpak 源）· ✅ Android（手机与平板）· ✅ iOS/iPadOS（侧载）。**27 种界面语言**。

**从源码构建**：装 **Rust 1.93+**、**FFmpeg 7+** 开发库、cmake、C++ 编译器后，在 `src/` 内 `cargo run -p concat`（编辑器窗口）/ `cargo build --profile app -p concat`（发布二进制）；CI 校验 `cargo fmt --check` 与 `cargo clippy --all-targets -- -D warnings`。

## 使用前需要注意

**① 许可证是 AGPL-3.0，不是宽松许可——"truly free" ≠ "随便用"。** README 用"免费、开源"表达的是**无付费墙/水印/账号**；但 `LICENSE` 是 **GNU Affero GPL v3 全文**，属**强 copyleft**：基于它修改再分发须按 AGPL 开源，**且 AGPL 比 GPL 多一条"网络服务"条款**（把改动版作为网络服务提供给他人也须提供源码）。README 同时写明**要闭源集成须买商业许可（`LICENSING.md`）**。**引用前先分清"它是免费的"与"它是 AGPL 的"两件事。**

**② 处于 Beta，且 Windows / macOS 构建尚未签名。** README 直说"Concat is in **beta**：它能用，但仍有毛刺"。下载的 Windows 构建会被 SmartScreen 拦（需"更多信息 › 仍要运行"），macOS 需手动去隔离属性（`xattr -dr com.apple.quarantine`）；署名现状与它"通过网络发什么"的说明在 `CODE_SIGNING.md`。**装未签名二进制前请自评风险。**

**③ 平台并非完全齐平。** **Windows ARM 构建暂停（#326）**；**iOS 需侧载**（非 App Store）；部分能力标注"进行中/待测"。README 要求以官网的文字版为准。

**④ AI 依赖首次下载模型，体积可能不小。** 字幕/语音/抠像的模型"在设置里下载一次"，对应独立发行 **`models-v1`** 里数十至数百 MB 的模型资产。**首次使用有下载成本**，模型来源与第三方许可见 `THIRD_PARTY_NOTICES.md`，仓库也有独立 DMCA 段。

**⑤ 这是一个体量与门槛都不小的源码工程。** `main` 分支 **1,870 文件**，`src/` 1,652（含 vendored `whisper.cpp`），构建需要 **Rust 1.93+ / FFmpeg 7+ / cmake / C++**。**从源码跑起来并非开箱即用。**

**⑥ 未下载、未安装、未运行、未审计。** 以上功能、平台与性能口径全部来自 README、文件清单与元数据；我**没有下载安装包、没有安装、没有运行、没有审计源码**，不保证在特定环境可用或行为一致。

## 什么时候会再看

- 想找**本地优先、开源、可脚本化（API / MCP）的跨平台剪辑器**时，先来查它的 MCP + JSON-RPC 形态与平台矩阵。
- 想对比"**把剪辑能力暴露给 AI Agent**"的几条路线：**编码 Agent 驱动的视频工作室**（[OpenMontage](OpenMontage-把AI编码助手变成视频制作工作室.md)）、**CLI 侧读写剪辑工程**（[capcut-cli](capcut-cli-直接读写剪映草稿的命令行剪辑工具.md)）、**桌面端一键成片**（[autoclip](autoclip-把一个链接剪成多平台短视频的桌面工具.md)）与本篇"**编辑器内嵌 MCP/JSON-RPC**"。
- 想复盘"**AGPL 版免费软件 + 商业授权双轨**"这类许可边界该怎么记（"免费"、"开源"、"AGPL"、"闭源需商业授权"四句话并存）时。
- 想评估"**AI 能力全部本地、离线可跑的桌面剪辑器**"是否值得作为工作流底座时（可对照同样主打本地 AI 的语音工作室笔记）。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同为"把视频制作交给 AI / Agent"**：[OpenMontage：把 AI 编码助手变成视频制作工作室](OpenMontage-把AI编码助手变成视频制作工作室.md)——那是**用编码 Agent 编排整条视频生产**；本篇是**把本地剪辑器本身做成 Agent 可调用的服务（MCP/JSON-RPC）**。可对照"**Agent 当导演**"与"**编辑器当工具**"两种分工。
- **同为"可编程地操作剪辑工程"**：[capcut-cli：直接读写剪映草稿的命令行剪辑工具](capcut-cli-直接读写剪映草稿的命令行剪辑工具.md)——那是**命令行直接读写剪映草稿文件**；本篇是**带 GUI 的完整编辑器 + API**。两者的脚本化路径不同（**改工程文件** vs **调进程接口**）。
- **同为"桌面端一键产出短视频"**：[autoclip：把一个链接剪成多平台短视频的桌面工具](autoclip-把一个链接剪成多平台短视频的桌面工具.md)——那是**面向成片的自动化**；本篇是**面向精修的专业剪辑器**。可对照"**自动化流水线**"与"**人工精修**"的取舍。
- **同为"AI 能力本地化、拒绝上传"**：[voicebox：本地优先的开源 AI 语音工作室](voicebox-本地优先的开源AI语音工作室.md) 与 [VoiceStudio：全本地运行的 AI 语音工作室与 ElevenLabs 替代](VoiceStudio-全本地运行的AI语音工作室与ElevenLabs替代.md)——两者把**语音/配音**做成本地工具；本篇把**字幕/配音/抠像**一并纳入本地剪辑器。**三者的"本地优先 + 无云端"主张可合看。**

- **同为"本地优先的剪辑器"，引擎与许可不同**：[Timeline-Studio](Timeline-Studio-浏览器里的本地优先AI视频剪辑器.md)——那是**跑在浏览器里的本地优先 AI 剪辑器**（WebGPU / ONNX 本地 AI、WebCodecs 导出，MIT，含去水印 / 数字人等 deep synthesis 能力）；本篇是**桌面原生（Rust）、可经 JSON-RPC / MCP 驱动**的剪辑器（AGPL-3.0）。可对照"**浏览器内 AI**"与"**原生桌面 + 进程接口**"两条路线。
- **同为 AGPL-3.0 + 本地优先视频工具**：[neonclipping](neonclipping-贴链接本地剪出带字幕竖屏短视频.md)——那是**长视频自动切片的本机服务**（音频优先、白嫖 YouTube 字幕、竖屏烧字幕）；本篇是**可人工精修的完整剪辑器**。可对照两者如何处理"本地免费"与"对外提供服务即触发源码义务"的同一条边界。

## 参考来源

- 仓库主页与 README 全文（约 11.9 KB / 157 行，核验日期 2026-11-24）：https://github.com/jub0t/Concat
- 许可证：https://raw.githubusercontent.com/jub0t/Concat/main/LICENSE（GNU Affero GPL v3 全文）；README "Licence" 段（AGPL-3.0-or-later，闭源需商业授权）；`LICENSING.md`、`CODE_SIGNING.md`、THIRD_PARTY_NOTICES.md（未逐字核验）
- 元数据（Star / Fork / Watcher / 创建与推送时间 / 默认分支 / Release 列表 / 文件清单）：ungh.cc `repos`、`releases`、`files` 接口，2026-11-24
- 徽章值（license / stars / forks / issues / contributors / languages·top / last-commit / created-at）：shields.io，2026-11-24
- 官网与开发者文档（README 指向）：https://concat.standalones.org/ 、`/docs`、`/guides/system-requirements`、`docs/MCP.md`
