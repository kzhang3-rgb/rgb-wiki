# atuin：把终端历史存进 SQLite 并可端到端加密同步的 shell 工具

> 记录这个给 shell 和 Agent 记录「终端里发生的一切」的工具：用 SQLite 记录每条命令的退出码、工作目录、主机名与耗时，`Ctrl+R` 检索，并可跨机同步。第一句先记三件事：**它现在不只管 shell 历史——还新增了「Agent threads」（捕获 Claude Code / Codex / OpenCode 等会话，可跨机 / 跨 harness `atuin resume`）与内置 MCP 服务器**；**同步是端到端加密的（官方 Atuin Hub 或自托管），也可完全离线**；**代码许可为 MIT，默认分支是 `main`，AI 功能是可选的编译 feature（可编译出不带 AI 的二进制）**。

- 状态：草稿
- 最近核验：2026-11-27（阅读 `main` 分支 `README.md`、`LICENSE`、根目录文件清单（1,158 项）与 ungh.cc / shields.io 元数据、Release 列表；**未 clone、未安装、未运行、未启用同步、未接入任何 Agent 或 MCP**）
- 适用范围：**多平台 shell 集成**（Zsh / Bash / fish / Nushell / Xonsh / PowerShell）；提供安装脚本与 **crates.io / Nix / Docker** 等分发方式；同步服务可用官方 **Atuin Hub** 或自托管

## 核心结论

**项目自述（事实）**：描述为 `✨ Making your shell magical`。README 首段写明：「Atuin gives you, and your agents, a history of everything that happened in your terminal.」要点拆成两块：

- **Shell history**：**用一个 SQLite 数据库替换你的 shell 历史**，记录**退出码、工作目录、主机名、命令耗时**等；按 `Ctrl+R` 检索「任何机器上跑过的任何命令」；`Enter` 执行、`Tab` 编辑；另有 CLI（示例：查昨天 3 点之后所有成功的 `make` 命令）。
- **Agent threads**：**捕获 Claude Code、Codex、OpenCode 等 Agent 会话**；在一台机器（如笔记本的 Claude Code）开启 thread，可 `atuin resume` 到另一台机器（如远程 ssh 的 Codex）继续；Agent 可选地通过**内置 MCP 服务器**检索「历史上发生的一切」。

**同步（README 自述）**：可跨所有机器同步历史与 threads（含临时机器），走官方 **Atuin Hub** 或**自托管同步服务**，**同步内容端到端加密**，也可**完全离线**使用。

**我的判断（未经实测）**：这是一个**成熟、体量很大、且正在往「Agent 基础设施」延伸**的终端工具：**3.2 万+ Star、340 贡献者、2020 年创建、pushed 与核验同日（2026-11-26）**，最新版本已到 **v18.25.1**。最值得记的转变是：**它从「更好的 shell 历史」升级为「终端 + Agent 的统一历史层」**——把 shell history 与 Agent threads 都收进 SQLite，给出 `atuin resume`、「跨 harness 迁移上下文」与 **MCP** 检索能力。设计上它把**隐私与可控性**摆在显眼处：同步端到端加密、可完全离线、**AI 功能是可选的编译 feature（`atuin setup` 询问是否启用 threads，或编译时去掉 `ai` 得到零 AI 二进制）**。所有功能与描述**均照录 README / 元数据，我未 clone、未安装、未运行**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [atuinsh/atuin](https://github.com/atuinsh/atuin) |
| 描述 | `✨ Making your shell magical` |
| 官网 / 文档 | <https://atuin.sh>（官网 / Atuin Hub）；文档 <https://docs.atuin.sh/>（MCP 见文档 `latest/ai/mcp/`） |
| 许可证 | **MIT**（根 `LICENSE`，1,071 字节，「Copyright (c) 2026 Atuin, Inc.」） |
| 主语言 | **Rust 97.1%**（shields.io `languages/top`，2026-11-27） |
| 技术栈 | **Rust**（Cargo workspace；`Cross.toml`、`dist-workspace.toml` 发布工具）；**SQLite** 存历史；同步服务端 + **MCP 服务器**；shell 集成脚本（`atuin.plugin.zsh`）；Nix（`flake.nix` / `default.nix` / `devenv.nix` / `atuin.nix`） |
| 关注度 | **32,648 Star / 1,059 Fork / 75 关注**（ungh.cc，2026-11-27）；shields 报约 **33k Star / 1.1k Fork** |
| 开放 Issue / 贡献者 | **282 开放 Issue**、**340 贡献者**（shields.io，2026-11-27） |
| 维护状态 | **2020-10-04 创建**；`pushedAt` 2026-11-26、`updatedAt` 2026-11-26（ungh）；**非常活跃** |
| 默认分支 | **`main`** |
| 发行版 | **≥30 Release**（达 ungh 30 条上限，按下界看待；最新 `v18.25.1` 2026-11-20，另有 `-beta` 通道） |
| 体积 | **1,158 文件**（ungh 文件清单，属下界） |
| 仓库根目录要点 | `README.md`、`LICENSE`、`Cargo.toml`、`Cargo.lock`、`install.sh`、`atuin.plugin.zsh`、`CHANGELOG.md`、`CONTRIBUTING.md`、`CODE_OF_CONDUCT.md`、`SECURITY.md`、**`AGENTS.md`**、`Dockerfile`、`deny.toml`、`Cross.toml`、`dist-workspace.toml`、`rust-toolchain.toml`、`cliff.toml`、`clippy.toml`、`VOUCHED.td`、`flake.nix` / `default.nix` / `devenv.nix` / `atuin.nix`、`CONTRIBUTORS` |

## 功能与形态

**Shell 历史（README 自述）**：把 shell 历史存进 **SQLite**，记录**退出码、工作目录、主机名、命令耗时**等；`Ctrl+R` 打开交互式检索面板（`Enter` 执行、`Tab` 编辑）；提供 CLI 检索（示例：查昨天 3 点之后所有成功的 `make` 命令）。支持的 shell：**Zsh、Bash、fish、Nushell、Xonsh、PowerShell**。

**Agent threads 与 MCP（README 自述）**：捕获 **Claude Code、Codex、OpenCode、Copilot、Grok、Hermes** 等 Agent 会话，可**跨机器 / 跨 harness 迁移上下文**（`atuin resume`）；内置 **Atuin MCP** 让 Agent 获得「你做过的一切」的上下文；也可用 `atuin threads search '<关键字>'` 检索 thread。**AI 功能完全 opt-in**：`atuin setup` 会询问是否启用 threads；若要「零 AI 功能的二进制」，可按 README 给出的编译命令在编译时去掉默认 `ai` feature（README 原文为 `cargo install atuin --locked --no-default-features` 加一组仅保留 client / sync / check-update / daemon / pty-proxy 的 features）。

**同步（README 自述）**：跨机器同步历史与 threads，可用官方 **Atuin Hub** 或**自托管同步服务**；**端到端加密**；也可**完全离线**。

**根目录要点补充**：含 `AGENTS.md`（面向编码 Agent 的工程约定）、`SECURITY.md`、`deny.toml`、`VOUCHED.td` 与多份 Nix / 发布配置文件，工程化程度较高。

## 使用前需要注意

- **⚠️ 它会记录终端与 Agent 会话——数据敏感度高。** 历史里含**命令、退出码、工作目录、主机名、命令耗时**，Agent threads 里还含**会话内容**；**这些数据本身高度敏感**。README 强调同步**端到端加密**、可**完全离线**——但**未 clone、未审计源码，加密实现未核验**；请自行评估「把全量命令历史与 Agent 会话集中存储 / 同步」的风险。
- **⚠️ 官方同步（Atuin Hub）与自托管需二选一并自行权衡。** README 给出「官方 Hub 或自托管」两条路；**自托管意味着你还要维护一个同步服务端**；无论哪条，**同步的都是端到端加密后的数据（按项目自述）**。
- **⚠️ 「Agent threads / MCP」是新能力，会扩大数据暴露面。** 启用后 Agent 可通过 **MCP** 检索你的历史 / threads；README 明确说这是 **opt-in**，并给出「编译出不带 AI 的二进制」的方法——**不想要 AI 功能就按 README 关掉**。
- **⚠️ 代码授权是 MIT（宽松）。** 可自由使用 / 修改 / 商用；仓库版权方为 **Atuin, Inc.**，**请留意品牌与名称的商标 / 商用边界**（README 未展开，仅记于此）。
- **⚠️ 它是活跃的大项目，升级需跟节奏。** 340 贡献者、282 开放 Issue、发版频繁（v18.25.x）；**升级前先读对应 Release Notes。**
- **⚠️ 本笔记只读 `README.md` / `LICENSE` / 文件清单与元数据、Release 列表，未 clone、未安装、未运行、未启用同步、未接入任何 Agent 或 MCP**；Star / Fork / Issue / 贡献者等数字为 2026-11-27 快照，会随时间变化。

## 什么时候会再看

- 想**给多台机器统一 shell 历史检索**（`Ctrl+R` 跨机搜索）时；
- 想研究**把 shell 历史与 Agent 会话统一成「终端历史层」+ 端到端加密同步 + MCP** 这一形态时；
- 想参考**如何把「AI 功能做成可选编译 feature、并给出零 AI 构建方式」**的取舍写法时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [opencode](opencode-开源终端编码Agent.md)：**atuin 明确把 opencode 列为可捕获的 harness 之一**（与 Claude Code / Codex 并列）；opencode 是**终端里的编码 Agent**，atuin 是**给这些 Agent 记录与迁移上下文的底层工具**——一个在「Agent 层」、一个在「历史 / 上下文层」。
- [codex-mobile-bridge](codex-mobile-bridge-在手机上续接电脑的编码会话.md)：那份让你**从手机 / 平板继续电脑上的编码会话**（任务仍在原机执行）；atuin 的 **threads + `atuin resume`** 则让你**把会话上下文搬到另一台机器 / 另一个 harness**——两者都在解「编码会话的迁移与续接」，路径不同。
- [ai-memory](ai-memory-跨厂商编码Agent的长期记忆服务器.md)：那份是**给编码 Agent 做长期记忆 / 交接的 MCP 服务器**（git + Markdown wiki）；atuin 用 **SQLite + 内置 MCP** 让 Agent 检索历史——可对照「记忆 / 历史如何喂给 Agent」的两种实现。
- [areweosc7501yet](areweosc7501yet-追踪OSC-7501程序状态协议支持度的网站.md)：另一个围绕**终端与程序**的对照——areweosc7501yet 是追踪终端 / 程序对 **OSC 7501（Program Status Protocol）** 支持度的静态站点；atuin 是**记录并跨机同步终端历史**的工具。一个在「协议采纳度追踪」、一个在「历史记录与同步」。

## 参考来源

- 项目仓库与 README：https://github.com/atuinsh/atuin ；README 原始文件：https://raw.githubusercontent.com/atuinsh/atuin/main/README.md
- 官网 / Atuin Hub：https://atuin.sh ；文档：https://docs.atuin.sh/
- 许可证（MIT）：https://raw.githubusercontent.com/atuinsh/atuin/main/LICENSE
- 元数据 / Release / 文件清单（ungh.cc 镜像）：https://ungh.cc/repos/atuinsh/atuin 、https://ungh.cc/repos/atuinsh/atuin/releases 、https://ungh.cc/repos/atuinsh/atuin/files/main
- 徽章（许可 / Star / Fork / Issue / 贡献者 / 主语言）：https://img.shields.io/github/license/atuinsh/atuin.json 等

以上信息核验于 2026-11-27。未 clone / 未编译 / 未安装 / 未运行。
