# freefall：语音与屏幕驱动的跨平台桌面 Agent

> 收录这个把「持续读屏 + 语音对话 + 键鼠执行」做成消费级桌面 Agent 的开源项目：MIT 许可、macOS 原生 App + Python brain + Rust Windows/Linux 客户端，可接 OpenAI / Anthropic / Gemini / OpenRouter / 本地模型，也提供 MCP 与本地 WebSocket 服务。

- 状态：已整理
- 最近核验：2026-12-29（读 `main` 分支 `README.md`、`LICENSE`、`pyproject.toml`、`clients/Cargo.toml`、ungh 仓库 / 文件清单 / Release、shields 徽章与 GitHub 仓库页面；**未 clone、未安装、未运行、未在真机上验证任何功能**）
- 适用范围：想评估「语音 + 读屏」形态桌面 Agent 的读者；想对照 computer-use 路线（无障碍树 CLI / 驱动 + 沙箱 / 宿主插件）的工程师；需要 macOS 14+ 且 Apple 芯片（Windows / Linux 客户端为 preview）的环境

## 核心结论

**事实：** `walidboulanouar/freefall` 的仓库描述是 `The #1 open-source alternative to OpenAI Skydive. Talk, it clicks. Voice + screen agent for macOS that works with any model.` README 称同时支持 macOS、Windows、Linux（后两者标为 preview），模型后端可换：OpenAI、Anthropic、Google Gemini、OpenRouter 或本地模型（Ollama / LM Studio / vLLM 等兼容端点）。项目由三块组成：

1. **macOS 菜单栏 App（Swift / SwiftUI，`app/`）**：用 ScreenCaptureKit 抓屏、Accessibility（AX）读无障碍树、注入键鼠事件。
2. **Python brain（`src/freefall/`）**：`freefall serve` 启动本地 WebSocket 服务（默认 `127.0.0.1:8765`，路径 `/v1/session`），承担 planner、decision 模型、safety gate、任务列表与本地 JSONL 日志。
3. **Rust Windows / Linux 客户端（`clients/`）**：Cargo workspace 含 `protocol`、`core`、`windows`、`linux`、`brain/{pycompat,gate,lines}`，`edition = 2024`、`rust-version = 1.85`，`clients/Cargo.toml` 注释称 Rust brain 在逐步重建。

工作方式是**持续推流屏幕画面 + 语音**，「边说边执行」：把即时、低延迟的小动作（滚动、切标签、缩放、点击、输入文字、打开某应用等）交给 decision 模型或直接走命令，复杂任务交给 planner。README 给出的默认 planner 是 `openrouter:openai/gpt-6.1-terra`，默认 decider 示例有 `openai:gpt-6-luna`、`structured`、`jev`、`nemotron`、本地离线启发式 `local`——**这些模型型号均为 README 自述，未独立验证**。

交互上提供四种模式：**Drive（默认，引导式联网执行）**、**Background（指针不动，可后台操作）**、**Dry-run（只规划不执行）**、**Guide（只显示、不动手）**。语音分两条路：Push-to-talk（默认 `Control+Space`，多键盘布局时用 `Control+Shift+Space`）与可选的 Live 全双工语音（README 举 `gemini-live-duplex-1` 一类实时模型，约 1 fps 屏幕帧）；另有本地 STT 选项（`whisper-local` / `parakeet` / `canary` / `whisper`，ONNX，模型从 Hugging Face 下载并校验 SHA256），`--stt-language` 传 ISO 639-1 语言码（中文为 `zh`）。

集成面上，`freefall mcp` 起 stdio MCP 服务，`freefall mcp --http 127.0.0.1:8766` 起 HTTP 服务且要求 `FREEFALL_MCP_TOKEN` Bearer；暴露 `freefall_observe`、`freefall_run_task`、`task_status`、`tasks`、`act`、`decide`、`point`、`stop`、`set_mode` 等工具，可接 Claude Code、Codex、Cursor 等外部 Agent。

安全机制方面，README 列出：**Esc 连按两次（1 秒内）立即停止并释放按键**；用户一碰鼠标 / 键盘就暂停（Background 模式除外）；发送、删除、购买 / 支付、凭据、退出、关闭窗口等动作先询问，**v0.3.1 起登录 / 签名 / 支付始终询问**；密码与安全字段不读不发送；常见密码管理器窗口（1Password、Bitwarden、KeePassXC、Dashlane、LastPass、Proton Pass、Keychain Access）在帧里被涂黑（Wayland 与浏览器扩展弹窗不覆盖）；输入文本不写日志、只记长度；无遥测；MCP 默认只绑回环且需 token。

分发与工程化：macOS 14+、**仅 Apple 芯片**（Intel 不支持）；一键脚本 `curl -fsSL https://walidboulanouar.github.io/freefall/install.sh | sh`（校验 SHA256、无 sudo），或 DMG，或源码 `make app`（Xcode CLT + Python 3.11+ / uv）。Windows 提供 MSI、Linux 提供 AppImage（X11 + Wayland），均标 preview 且**未签名**；macOS 构建为 ad-hoc 签名、未 notarize，README 提示需 Open Anyway。每个 Release 附 `SHA256SUMS`、SPDX SBOM 与 GitHub 构建 provenance attestation；**Homebrew 尚未发布**。README 还点名警告仿冒站 `freefall.site`、`freefall.sh`、`freefallcheck.com` 与仿冒仓库 `haw erjamon/freefall` 等，只认官方仓库与 `freefall.run`。依赖在 `pyproject.toml` / `clients/Cargo.toml` 中**精确 pin**（如 `mcp==1.30.0`、`pywin32==312`、`serde 1.0.230`），注释说明理由是「工具会注入输入到电脑，依赖需审计并固定」。

测试与基准：仓库带离线 100 例 scripted 套件，README 称 100/100；真实模型套件 README 写明 **"not measured yet"**；延迟表（M1 Pro 离线实测）给出 instant scroll p50 23 ms、type p50 46 ms（模型 1232 ms）、click p50 45 ms（模型 1678 ms）。README 还声明「We never buy stars and never use bots to star」。

**判断：** 这个项目的卖点不是又一个「截图 + 坐标点击」库，而是把 computer-use 做成**面向终端用户的完整产品**：语音与读屏是主输入，模型可换，四种介入模式把「人留不留手」量化成开关，本地 brain + MCP 又留了给外部 Agent 接的口子。把 macOS 客户端用 Swift、Windows/Linux 用 Rust、诊断与调度用 Python 分层，也说明它不靠单一运行时通吃。但它的核心体验高度依赖所选模型服务的质量与隐私政策——安全提示（询问、涂黑、暂停）都是**模型与 App 层面的软约束**，不是进程 / 权限级沙箱；把它当成能替你操作真实电脑的高权限软件更合适。

另外必须记下**成熟度风险**：仓库 2026-12-15 创建，两周多冲到 4.6 万 Star，README 自述从未买星，但如此增速 + 724 开放 Issue + 约 1.9k PR + 12 位贡献者，属于典型「极早期爆红、迭代极快」状态；外部 PR 自 2026-12-15 起不原样合并，由维护者移植进自家树并署 Co-author。MIT 许可宽松，但内容与安全机制随时可能变动，使用前应按自己当日的核对为准。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [walidboulanouar/freefall](https://github.com/walidboulanouar/freefall) |
| 网站 | [freefall.run](https://freefall.run) |
| 许可 | MIT（`LICENSE`，Copyright (c) 2026 Freefall contributors） |
| 主语言 | Python 62.1%（shields `languages/top`；Swift 客户端与 Rust 客户端并存） |
| 关注度 | ungh **45,786 Star / 7,519 Fork / 168 关注**（GitHub 页面 46.5k / 7.6k / 171 watching） |
| 贡献者 / 开放 Issue | 12 贡献者 / 724 开放 Issue / PR 约 1.9k / 104 Commits |
| 创建 / 最近推送 | 2026-12-15 创建；2026-12-28 推送（ungh） |
| 默认分支 | `main` |
| Release | 5 个（最新 `v0.4.0`；GitHub releases 页面；ungh releases 端点滞后只返回 4 条） |
| 文件数 | ungh 清单 1,398 项（下界；`.py` 574 / `.json` 297 / `.swift` 253 / `.rs` 95 / `.md` 15 / `.toml` 11） |
| 话题标签 | `ai-agent` · `claude` · `computer-use` · `desktop-agent` · `gemini` · `linux` · `llm` · `macos` · `mcp` · `open-source` · `openai` · `screen-agent` · `skydive-alternative` · `swift` · `swiftui` · `voice-assistant` · `voice-control` · `windows` |
| 最近核验数据 | 2026-12-29 读取 ungh / shields / GitHub 页面；关注度与 Issue 数为当日快照 |

## 功能与形态

- **macOS App（`app/`）**：Swift / SwiftUI 菜单栏应用，权限走系统授权（屏幕录制、辅助功能、麦克风、输入监控等，README 列出）。
- **Python brain（`src/freefall/`）**：`freefall serve` 本地 WebSocket 服务；`src` 下含 `act`、`audio`、`brain`、`capture` 等模块；日志本地 JSONL 存 `runs/`；另有 `freefall replay` 与 `freefall bench` 子命令（README 提及六类时钟）。
- **Rust 客户端（`clients/`）**：Windows / Linux 预览版客户端；workspace 成员 `protocol`、`core`、`windows`、`linux`、`brain/{pycompat,gate,lines}`。
- **模型后端**：`--provider` 支持 `openai` / `anthropic` / `gemini` / `gemini-live` / `gemini-computer-use` / `openrouter` / `deepseek` / `ollama` / `lmstudio` / `vllm` / `openai-compatible` / `chatgpt`（后者经 Codex CLI 登录 ChatGPT 套餐）。
- **四种模式**：Drive（默认）、Background、Dry-run、Guide。
- **语音**：Push-to-talk 默认 `Control+Space`；可选 Live 全双工；本地 STT 四选项（ONNX，模型校验 SHA256）；即时命令（scroll / next tab / zoom / click / type / open 等）跳过模型、毫秒级。
- **MCP**：stdio 与 HTTP 两种；HTTP 需 `FREEFALL_MCP_TOKEN`；工具 `freefall_observe` / `freefall_run_task` / `task_status` / `tasks` / `act` / `decide` / `point` / `stop` / `set_mode`。
- **安全阀门**：Esc 双击 1 秒内急停；键鼠一动即暂停；敏感动作先询问；密码字段不读不送；密码管理器窗口涂黑；输入文本不进日志；无遥测。
- **分发**：macOS 一键脚本（SHA256 校验）、DMG、源码 `make app`；Windows MSI、Linux AppImage（preview、未签名）；每 Release 附 SHA256SUMS / SBOM / provenance attestation。

## 使用前需要注意

- **⚠️ 默认把整屏 + 语音 + 无障碍文本发给所选模型商**：README 写明默认会把整屏画面、语音与无障碍文本送往所选模型提供商（Private 模式可限单 App，但默认仍是整屏）；首次发帧前需用户同意。处理敏感屏幕内容前先确认数据去向。
- **⚠️ 能注入键鼠 = 高权限，软约束不是沙箱**：询问、涂黑、暂停全部依赖 App 实现与模型遵守；没有进程 / 权限隔离。别在装有生产凭据或可执行付款的主机上不加限制地跑。
- **⚠️ 平台与硬件限制**：macOS 需 14+ 且仅 Apple 芯片（Intel 不支持）；Windows / Linux 客户端标 preview、未签名；Wayland 与浏览器扩展弹窗不在「密码窗口涂黑」覆盖范围内。
- **⚠️ 外链安装脚本与签名状态**：一键安装是 `curl | sh` 远程脚本；macOS 为 ad-hoc 签名、未 notarize，需要手动 Open Anyway；README 自列多个仿冒站与仿冒仓库，只认官方仓库与 `freefall.run`。
- **⚠️ 极早期爆红、迭代极快**：创建两周多即 4.6 万 Star、724 开放 Issue、~1.9k PR、12 贡献者；版本从 v0.2.0 到 v0.4.0 仅十余天；依赖精确 pin 但更新频繁，供应链与行为变动需自行复核。
- **⚠️ 真实模型效果未公开测量**：离线 100/100 是 scripted 套件；README 明写真实模型套件 "not measured yet"；延迟表为 M1 Pro 离线数字，不代表联网模型体验。
- **⚠️ 本库未实测**：仅读文档、配置、许可与元数据；未 clone、未安装、未运行、未在真机上验证任何安全机制或功能。

## 什么时候会再看

- 想搭「语音 + 连续读屏」的桌面操作 Agent，或比较它与无障碍树 CLI / 驱动沙箱路线的取舍时。
- 需要让外部编码 Agent 经 MCP 或本地 WebSocket 调用一个「有眼睛有手」的桌面执行层时。
- 等项目进入稳定期（Issue 回落、版本节奏放缓、安全机制有独立评测）后，再评估能否日常使用。
- 想参考「Swift 菜单栏 App + Python brain + Rust 多端客户端 + MCP」这种把 computer-use 拆成多语言多进程的工程组织时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同属 computer-use，形态不同**：[agent-desktop：给 AI Agent 用的桌面操作 CLI](agent-desktop-给AI-Agent用的桌面操作CLI.md)——那边是**只管无障碍树感知与动作的 CLI + C 库 + MCP**、内置没有任何模型；本篇是**语音 + 读屏的完整桌面 Agent 产品**，自带 planner / decision / safety gate 与三端客户端。可对照「**驱动原语**」与「**成品 Agent**」。
- **基础设施 vs 终端产品**：[cua：面向计算机操作 Agent 的驱动与沙箱](cua-面向计算机操作Agent的驱动与沙箱.md)——那边是**驱动 + 跨 OS 沙箱 + VM + SDK + 小模型 + 基准**的大 monorepo；本篇是面向终端用户的桌面操作应用。可对照「**给开发者造底座**」与「**给用户直接用的 Agent**」。
- **宿主插件 vs 独立产品**：[dsh-computer-use：文本优先的后台电脑控制插件](dsh-computer-use-文本优先的后台电脑控制插件.md)——那是**绑定 DSH、仅 macOS、文本优先后台控制**的插件；本篇是**跨三平台、语音与屏幕优先、可独立运行**的产品。可对照「**文本快照**」与「**持续读屏 + 语音**」两种感知输入。
- **同为语音驱动，落点不同**：[Talvio：本地优先的语音助手与听写桌面应用](Talvio-本地优先的语音助手与听写桌面应用.md)——那是把语音转成听写、回答与会议纪要；本篇把语音与屏幕一起变成「操作电脑」的输入。可对照「**语音 → 文字 / 指令**」与「**语音 + 视觉 → 桌面执行**」。
- **页内 Agent 对照**：[page-agent：活在网页里的 JavaScript GUI Agent](page-agent-活在网页里的JavaScript-GUI-Agent.md) 与 [browser-use：给 AI 用的浏览器自动化 Python 库](browser-use-给AI用的浏览器自动化Python库.md)——那两篇只活在浏览器 / 网页内，本篇操作整个桌面。
- **手机自动化对照**：[pinky：让任意 MCP Agent 操作 iPhone 与 Android 手机](pinky-让任意MCP-Agent操作iPhone与安卓手机.md)——对象从桌面换成手机；可对照两端在感知方式与审批边界上的设计。

## 参考来源

- 仓库主页与 README（核验日期 2026-12-29）：https://github.com/walidboulanouar/freefall
- Release 列表（页面显示 5 个 Release，最新 v0.4.0）：https://github.com/walidboulanouar/freefall/releases
- 许可（MIT）：https://raw.githubusercontent.com/walidboulanouar/freefall/main/LICENSE
- `pyproject.toml`（version 0.4.0、requires-python >=3.11、依赖精确 pin）：https://raw.githubusercontent.com/walidboulanouar/freefall/main/pyproject.toml
- `clients/Cargo.toml`（Rust workspace、edition 2024、rust-version 1.85）：https://raw.githubusercontent.com/walidboulanouar/freefall/main/clients/Cargo.toml
- 元数据镜像：https://ungh.cc/repos/walidboulanouar/freefall 、https://ungh.cc/repos/walidboulanouar/freefall/files/main 、https://img.shields.io/github/languages/top/walidboulanouar/freefall.json

以上信息核验于 2026-12-29；本库未 clone、未安装、未运行该项目，文中功能与安全机制均为文档自述，未经独立验证。
