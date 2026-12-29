# agent-desktop：给 AI Agent 用的桌面操作 CLI

> 一句话值得记住的取舍：它让 AI Agent **不用截图、不做像素匹配**就能操作桌面 App——把操作系统的**无障碍树（accessibility tree）**读成 JSON，给**每个可操作元素一个 ref**，Agent 在这些 ref 上点击 / 输入、再读一次 UI 校验，如此循环。三条最该记住：**循环在你的 Agent 里、agent-desktop 内置没有任何模型**；**跨 macOS / Windows / Linux 三平台**，分别走 AX API、UI Automation、AT-SPI；对外是**一个 CLI + 一个 C 库**，并能以 **MCP 服务器**形式把每条命令暴露给 Agent。

- 状态：草稿
- 最近核验：2026-12-02（阅读 README、LICENSE、文件清单、Release 列表与 ungh.cc / shields.io 元数据；**未 clone、未安装、未运行**）
- 适用范围：想给编码 Agent / computer-use Agent 提供"**读无障碍树 + 按 ref 操作桌面 App**"这条跨平台能力的读者；想参考"**把桌面自动化降维成一条命令 + 结构化 JSON + MCP 工具**"这种接口设计的工程师；前提是 macOS 13+、Windows 10 1809+ 或 Ubuntu 24.04+ 之一。

## 核心结论

**事实：它是什么。** 仓库 `vercel-labs/agent-desktop`，description 为 `Computer use CLI for AI agents`；README 开篇写：**"agent-desktop gives an AI agent computer use without screenshots or pixel matching."**，机制是**读桌面 App 的无障碍树并返回 JSON、每个可操作元素带一个 ref**；Agent 在 ref 上 `click` 或 `type`、**再读一次 UI 校验结果**，循环往复。README 明确：**"The loop lives in your agent; agent-desktop has no model inside. It ships as a CLI and a C library."**

**事实：四个要点。**
- **跨三平台、各走各的无障碍 API**：macOS 13+（Intel / Apple Silicon）→ **AX API**；Windows 10 1809+（x64 / ARM64）→ **UI Automation**；Linux（Ubuntu 24.04+，x86_64 / aarch64，X11 或 Wayland）→ **AT-SPI**。
- **命令面**：README 自称有 **61 个命令名、57 个可运行命令**（`key-down` / `key-up` / `mouse-down` / `mouse-up` 四个在 daemon 能释放持续按键 / 按钮前拒绝运行）；命令按 Observe、Act on a ref、Keyboard and mouse、Apps and windows、Notifications、Clipboard、Wait、Sessions、Sandboxes、System 分组。
- **快照 + ref 的约定**：命令返回**一个 JSON envelope**（示例 `version` 为 `2.7`）；ref 形如 `@s8f3k2p9:e8`，**必须带快照 id**，裸 `@e8` 被拒（`INVALID_ARGS`）；UI 变化后动作会返回 `STALE_REF` / `AMBIGUOUS_TARGET`，需重拍快照；多窗口给 `AMBIGUOUS_TARGET` 并用 `--window-id` 指定。
- **对 Agent 的接口**：`agent-desktop mcp` 把**每条命令暴露成一个 MCP 工具（stdio）**（如 `desktop_snapshot` / `desktop_click` / `desktop_session_start`，返回该命令的 JSON envelope）；二进制自带随版本走的 skills（`agent-desktop skills get desktop` / `platform`）；可经 `npx skills add … --skill agent-desktop` 装进 Agent 宿主；**每个 Release 附 `libagent_desktop_ffi`**（C 库，可 in-process 调用）。

**事实：默认无头。** README 称 ref 动作**默认走无障碍 API、不移动指针也不抢焦点**，全局 `--headed` 才允许物理输入；`type` / `set-value` / `clipboard-set` 接受 `--stdin`，以免把文本留在进程参数里。

**事实：隐私提示（README 原文）。** "Snapshots, clipboard reads, screenshots, command output, and debug artifacts can contain private desktop content. Keep them out of public logs and uploads."

**事实：元数据快照。** 许可 **Apache-2.0**；主语言 **Rust 71.6%**；关注度 ungh **27623 Star / 2068 Fork / 61 关注** vs shields **28k Star / 2.1k Fork**；**87 open Issue、10 贡献者**；**2026-02-19 创建**、`pushedAt` **2026-11-30**（`updatedAt` 2026-12-01）；默认分支 **`main`**；**30 Release**（最新 **`v1.4.0`**，2026-12-01）；**3977 文件**（顶层 `crates` 2784 / `probes` 361 / `tests` 360 / `scripts` 161 / `src` 120 / `apps` 103 / `docs` 19 / `.github` 12 / `skills` 10 / `.agents` 7）。

**判断（未经实测）：**
- **它的价值在"感知方式"而不是"能点按钮"。** 用无障碍树代替截图 + 像素匹配，意味着**结构化、可定位（ref）、可校验**，而且**默认不抢前台**——对"让 Agent 在后台驱动桌面 App"这件事，它给了一条比"视觉模型看截图"更省、更可控的路线；**代价是能力上限被无障碍树覆盖度限制**（README 也把各平台"哪些无头可用、哪些需 `--headed`、哪些直接拒绝"分平台列出）。
- **"loop 在你手里、它没有内置模型"是刻意取舍。** 它只做**感知 + 动作 + 结构化回执**，决策交给调用它的 Agent；这让它更像"**给 Agent 的桌面驱动原语**"，而非"一个能自己完成任务的 Agent 产品"。
- **很新但迭代极快。** 2026-02 创建、约十个月 2.7 万+ Star、**30 个 Release**、`pushedAt` 停在 2026-11-30——命令面与 JSON envelope 版本（示例中已是 `2.7`）都可能继续变；**依赖前建议锁版本 / 锁 commit**。
- **可信度：** README 写得具体（错误码、ref 约定、分平台支持表、C 库示例），但本文**未 clone、未安装、未运行**，所有行为均来自 README 与元数据。

## 项目信息

| 项目 | 内容 |
|------|------|
| 仓库链接 | <https://github.com/vercel-labs/agent-desktop> |
| 描述 | `Computer use CLI for AI agents` |
| 许可证 | **Apache-2.0** |
| 主语言 | **Rust 71.6%** |
| 技术栈 | Rust（`agent-desktop-core` + `PlatformAdapter` trait + 每平台各一个 crate）；CLI + C 库（`libagent_desktop_ffi`）；macOS **AX API** / Windows **UI Automation** / Linux **AT-SPI**；MCP（stdio） |
| 关注度 | ungh **27623 Star / 2068 Fork / 61 关注** · shields **28k Star / 2.1k Fork** |
| 开放 Issue / 贡献者 | **87 open Issue**（shields） · **10 贡献者**（shields） |
| 维护状态 | 活跃；`pushedAt` **2026-11-30**、`updatedAt` **2026-12-01** |
| 默认分支 | **`main`** |
| 发行版 | **30 Release**（最新 **`v1.4.0`**，2026-12-01） |
| 体积 | **3977 文件**（`crates` 2784、`probes` 361、`tests` 360、`scripts` 161、`src` 120、`apps` 103 等） |

## 功能与形态

- **核心机制**：读无障碍树 → 输出 JSON（`snapshot_id`、每个元素 `ref_id`、`available_actions`）→ 在 ref 上动作 → 重读校验；**无截图、无像素匹配、loop 在调用方 Agent**。
- **命令分组**：Observe（`snapshot` / `find` / `get` / `is` / `screenshot` / `list-surfaces`）· Act on a ref · Keyboard and mouse · Apps and windows · Notifications · Clipboard · Wait · Sessions（`session` / `trace` / `cursor-overlay`）· Sandboxes · System（`status` / `permissions` / `version` / `batch` / `skills`）。
- **默认无头**：ref 动作走无障碍 API、不移动指针、不抢焦点；`--headed` 开启物理输入。
- **对 Agent 的入口**：`agent-desktop mcp`（stdio，命令即工具）· 随版本走的 skills · skills.sh 安装 · `AGENTS.md` 片段 · 每个 Release 附 **C 库 FFI**。
- **安装形态**：`npm install -g agent-desktop`（Bun / Yarn / pnpm 同包）；macOS / Linux 可 `brew install agent-desktop`；或从 GitHub Releases 下**原生归档**（含 x64 / ARM64 的平台辅助二进制）；**仓库已不再维护自定义 Homebrew tap 或 Scoop bucket**。

## 使用前需要注意

- **⚠️ 未 clone、未安装、未运行**：以上行为、命令、错误码与产物形态全部来自 README 与元数据，**未经本人任何实测**。
- **⚠️ 无障碍树是"能力上限"**：它只能操作无障碍树暴露出来的元素——**Canvas / 自绘 UI / 无无障碍标注的界面可能看不到**；README 把"哪些无头可用、哪些需 `--headed`、哪些拒绝运行"按平台分页列出，使用前应逐平台核对。
- **⚠️ ref 绑定快照、会失效**：裸 ref（如 `@e8`）被拒；UI 一变就返回 `STALE_REF` / `AMBIGUOUS_TARGET`，必须**重拍快照再用新 ref**；多窗口要先 `--window-id`。
- **⚠️ 快照 / 剪贴板 / 截图 / 调试产物可能含隐私桌面内容**：README 明确要求**别把它们放进公开日志或上传**——用它读剪贴板、截屏时尤其要注意。
- **⚠️ 平台与版本前提具体**：macOS 13+、Windows 10 1809+、Ubuntu 24.04+；macOS 首次需授权**辅助功能（Accessibility）**权限（`agent-desktop permissions --guide`）；**每个平台二进制只在该平台构建**（源码构建需把 cargo 限定到宿主平台包）。
- **⚠️ 迭代快、版本号需留意**：README 示例 envelope 已是 `version: 2.7`，而 Release 最新是 `v1.4.0`——**命令面与 JSON 契约可能仍在变**，依赖前建议锁版本。
- **⚠️ README 内的徽章与相对链接已改写**：原文的 shields 徽章、`assets/architecture-*.png`，以及 `CONTRIBUTING.md` / `CONCEPTS.md` / `SECURITY.md` / `SUPPORT.md` 等相对链接，在本笔记中改写为纯文本或 https 绝对链接；关注度数据为 **2026-12-02 快照**。

## 什么时候会再看

- 想给编码 / computer-use Agent 加一层"**读无障碍树 + 按 ref 操作桌面 App**"能力、且希望**默认不抢前台**时。
- 想参考"**把桌面自动化做成一条命令一个 JSON + MCP 工具**"的接口设计时。
- 想对比"**无障碍树路线**"与"**截图 + 视觉模型路线**"两种 computer-use 感知方式时。
- 需要给"**桌面控制**"与"**浏览器控制**"划清边界时（见下"相关笔记"）。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同一出品方（Vercel Labs）、一个管浏览器一个管桌面**：[agent-browser：Vercel 出的、给 AI Agent 用的原生 Rust 浏览器自动化 CLI](agent-browser-给AI-Agent用的浏览器自动化CLI.md)——那篇驱动的是**浏览器**（CDP、页面文本 + `@e1` 快照）；本篇驱动的是**桌面 App**（AX / UIA / AT-SPI、无障碍树 + ref）。可对照"**浏览器自动化**"与"**桌面自动化**"两种形态，以及两家共用的"**一条命令 + 结构化快照回读**"设计。
- **同属 computer-use 赛道，路线与体量不同**：[cua：面向计算机操作 Agent 的驱动与沙箱](cua-面向计算机操作Agent的驱动与沙箱.md)——那边是**驱动 + 沙箱 + VM + SDK + 小模型 + 基准**的大 monorepo（另有分层许可）；本篇是**只管感知与动作的轻 CLI + C 库**，许可是单一 Apache-2.0。可对照"**基础设施套件**"与"**单一驱动原语**"。
- **同为"后台、不抢前台"的桌面控制**：[dsh-computer-use：文本优先的后台电脑控制插件](dsh-computer-use-文本优先的后台电脑控制插件.md)——那篇是**面向 DSH、仅 macOS、含私有 API 的插件**；本篇是**跨三平台、以无障碍树为主**的通用 CLI。可对照"**插件形态**"与"**独立 CLI + MCP**"。
- **相关对照**：[Hyprland：不依赖 wlroots、把平铺与外观一起自研的 Wayland 合成器](Hyprland-独立可定制的动态平铺Wayland合成器.md)——一句话记住它的取舍：Hyprland 是一个 **100% 独立**的动态平铺 Wayland 合成器，README 明确它**不用 wlroots、libweston、kwin、mutter**，而是自己实现合成、动画…。
- **同为"让 Agent 操作真实设备"，对象从桌面换成手机**：[pinky](pinky-让任意MCP-Agent操作iPhone与安卓手机.md)——本篇用无障碍树 + ref 驱动桌面 App；那篇用 MCP 网关驱动 iPhone / Android 的截图、点按、输入、文件与 App 安装，并把付款 / 发送 / 删除扣在网关里等人批准。可对照"桌面自动化"与"手机自动化"在感知方式与安全边界上的差异。
- **同为 computer-use，页内 vs 桌面**：[page-agent：活在网页里的 JavaScript GUI Agent](page-agent-活在网页里的JavaScript-GUI-Agent.md)——本篇用桌面无障碍树驱动 App，那篇注入网页内用 JavaScript 操作 Web UI；可对照「页外桌面驱动」与「页内脚本 Agent」的权限与注入面。

- **同属 computer-use，驱动原语 vs 成品 Agent**：[freefall：语音与屏幕驱动的跨平台桌面 Agent](freefall-语音与屏幕驱动的跨平台桌面Agent.md)——那篇把**语音 + 持续读屏 + 键鼠执行**做成完整桌面产品（自带 planner / decision 模型 / safety gate、三端客户端与 MCP 服务）；本篇只是**无障碍树感知 + ref 动作的轻 CLI / C 库 / MCP**，内置无模型。可对照「**给 Agent 提供感知与动作原语**」与「**自己就是那个 Agent**」。

## 参考来源

- 仓库主页：<https://github.com/vercel-labs/agent-desktop>
- README（`main` 分支）：<https://raw.githubusercontent.com/vercel-labs/agent-desktop/main/README.md>
- LICENSE（Apache-2.0）：<https://raw.githubusercontent.com/vercel-labs/agent-desktop/main/LICENSE>
- 文档站：<https://agent-browser.dev/desktop>
- 元数据来源：ungh.cc（`repos` / `releases` / `files`）与 shields.io 徽章，均于 2026-12-02 核验

以上信息核验于 2026-12-02：阅读了 `main` 分支 `README.md`、根 `LICENSE`、文件清单（3977 项）、Release 列表（30 条）与 ungh.cc / shields.io 元数据；**未 clone、未安装、未运行任何命令、未驱动任何桌面 App**。
