# ccsessions：浏览与管理 Claude Code 会话的终端 UI

> 记录一个**纯本地的 Claude Code 会话 TUI**（`miskiewiczm/ccsessions`，自述 `Terminal UI for browsing, previewing, resuming and managing Claude Code sessions`）：直接读 `~/.claude` 下已有的会话数据做**浏览 / 预览 / 一键 `claude --resume` / 归档 / 删除 / 导出**，不发网络请求；第一句先记三件事：**MIT、`main` 分支**；**读的是本机 Claude Code 会话数据（可能含敏感上下文），删除不可逆、归档可逆，操作前请先备份**；**与 Claude Code 的本地存储格式强耦合、格式变动可能失效，且项目很小（12–14 Star / 3 贡献者）**。**未 clone、未安装、未运行、未在真实会话数据上验证。**

- 状态：草稿
- 最近核验：2026-11-27（阅读 `main` 分支 `README.md`（8,542 B）、`LICENSE`（MIT，1,073 B）、文件清单（41 项）与 ungh.cc / shields.io 元数据、Release 列表；**首抓 `FILES` / `RELEASES` 失败（`FILES_FAIL` / `RELEASES_FAIL`），补抓成功**；**未 clone、未安装、未运行 `ccsessions`、未在真实或构造的 Claude Code 会话上验证任何浏览 / 预览 / 恢复 / 归档 / 删除 / 导出**）
- 适用范围：本机装有 **Claude Code**（`~/.claude` 有会话数据）且想**不逐个打开 Claude Code** 就浏览 / 预览 / 恢复 / 整理会话的个人用户；想参考"**只读本地 Agent 会话 + TUI 管理**"设计的工具作者。需 **Python ≥ 3.10**（`claude` 仅在恢复时需要）；README 称 **macOS 或 Linux，Windows 未测试**

## 核心结论

**项目自述（事实）**：README 首句——"A fast terminal UI for browsing, previewing, resuming and managing Claude Code terminal sessions."（一个用于浏览、预览、恢复与管理 Claude Code 终端会话的快速终端 UI）。它**读取 Claude Code 已存于磁盘的数据**：`~/.claude/projects/<encoded-path>/*.jsonl`（会话记录）、`~/.claude/projects/<encoded-path>/sessions-index.json`（会话元数据：摘要、首个提示、消息数）、`~/.claude/sessions/*.json`（活动会话记录，用 signal 0 检测 PID 存活）。**隐私自述**：一切在本地完成，只读 `~/.claude/` 下文件、只在 `~/.cache/ccsessions/` 写缓存，**不发网络请求、不上传任何东西**。许可 **MIT**（`LICENSE` 1,073 B，"Copyright (c) 2026 Marek Miśkiewicz"）。

**我的判断（未经实测）**：这是给 Claude Code 会话数据套的一层**轻量、本地、只读为主的管理外壳**，价值在于**免开 Claude Code 即可预览尾部对话 + 一键原地 `claude --resume` + 导出 Markdown/JSONL**，并把"归档"设计成可逆操作。但它**与 Claude Code 的本地存储格式强耦合**（`*.jsonl` / `sessions-index.json` / `sessions/*.json`），Claude Code 一次存储格式变动就可能失效；项目体量也小（12–14 Star、3 贡献者、8 Release、41 文件）。所有功能与描述**均照录 README**，我**未 clone、未安装、未运行**，未在任何真实会话数据上验证其解析 / 预览 / 恢复 / 导出行为。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [miskiewiczm/ccsessions](https://github.com/miskiewiczm/ccsessions) |
| 描述 | `Terminal UI for browsing, previewing, resuming and managing Claude Code sessions` |
| 许可证 | **MIT**（`LICENSE` 1,073 B，"Copyright (c) 2026 Marek Miśkiewicz"）；shields `license` 报 `MIT` |
| 主语言 | **98.4%**（shields.io `languages/top`，2026-11-27；**语言名未核实**，从文件清单看主体为 **Python** 包：`ccsessions/`、`pyproject.toml`、`tests/`） |
| 技术栈 | **Python ≥ 3.10**（库结构 `ccsessions/core`、`ccsessions/ui`，入口 `ccsessions/__main__.py`）；测试 `tests/`；打包 `pyproject.toml`；CI 与发布 `.github/workflows/ci.yml`、`publish.yml`；主题与附加 `extras/`（`nord-dark.scss`、`nord-light.scss`、`make-nord-light-theme.py`） |
| 关注度 | **12 Star / 2 Fork / 0 关注**（ungh.cc，2026-11-27）；shields.io 同期报 **14 Star / 2 Fork**（**两源不一致，并存**） |
| 开放 Issue / 贡献者 | **0 开放 Issue**、**3 贡献者**（shields.io，2026-11-27） |
| 维护状态 | **2026-07-27 创建**；`pushedAt` **2026-11-13**、`updatedAt` **2026-11-18**（ungh.cc）；shields 另报创建 `july`、最近提交 `november` |
| 默认分支 | `main` |
| 发行版 | **8 Release**，最新 **v0.6.0**（ungh.cc releases，2026-11-27；首抓曾 `RELEASES_FAIL`，补抓成功） |
| 体积 | **41 文件**（ungh.cc 文件清单，属下界；首抓曾 `FILES_FAIL`，补抓成功）；含 `README.md` / `LICENSE` / `assets/` / `ccsessions/` / `extras/` / `tests/` / `pyproject.toml` / `.github/workflows/` |

## 功能与形态

README 自述的形态是一个**终端 TUI**，主要能力：

- **项目与会话浏览器**：列出机器上每个 Claude Code 项目，新会话在前，带活动会话标记（`●`）、消息数与 token 用量（输入 / 输出 / 缓存读 / 缓存写）。
- **对话预览**：渲染任意会话尾部，区分角色、Markdown（Claude 回复）、工具调用（`⚙`）与斜杠命令（`⌘`），**无需打开 Claude Code**。
- **一键恢复**：`r` 用 `claude --resume <id>` 在原会话工作目录内替换当前 TUI；`c` 把 `cd <dir> && claude --resume <id>` 复制到剪贴板（OSC 52）。
- **归档与删除**：把会话移出 `claude --resume` 的可见范围（**可逆**）或永久删除，可按会话或按项目操作，带确认对话框；记录存在于另一台同步机器上的会话会被检测并标记（`✕`）。
- **自适应布局**：宽终端给左右并排、全高对话栏；窄（半屏）终端给上下堆叠、全宽对话栏。
- **导出**：整段会话写成 Markdown（带 YAML front matter 的会话元数据，适合 Quarto/Pandoc），或原样复制原始 JSONL；**已存在的文件绝不覆盖**。
- **实时文档**：`l` 让项目目录下的 `_session_<id>.md` 跟随运行中的会话更新，便于外部渲染器（`quarto preview`、VS Code、Marked、Obsidian）**带 LaTeX 渲染**查看；只读追加的字节，跟随 300 MB 记录也不费力。
- **快**：token 统计按记录缓存（mtime + size 失效），扫描跑在 UI 线程外，预览只读大文件尾部。

**交互键（README 表）**：`j`/`k`/方向键 移动；`Tab`/`Shift+Tab` 切面板；`r` 恢复；`c` 复制恢复命令；`a` 归档↔恢复；`d` 删除；`n` 重命名项目（设显示别名）；`e` 导出；`l`（或 `w`）实时跟随；`/` 过滤；`Ctrl+R` 立即重扫 `~/.claude`；`q` 退出。`a`/`d` 在"会话面板"作用于**会话**、在"项目面板"作用于**整个项目**。

**实现与配置（README）**：归档会话把记录移到项目目录下的 `archived/` 子目录（对 `claude --resume` 不可见，可完整还原）；归档项目把整个目录移到 `~/.claude/projects-archive/`（归档项目仍列出，置灰 `▪`，可 `a` 还原）；删除则移除记录与索引项；token 缓存存于 `~/.cache/ccsessions/`。环境变量 / 配置项：`CCSESSIONS_THEME`、`CCSESSIONS_CODE_THEME`、`CCSESSIONS_LIVE_DIR`、`CCSESSIONS_REFRESH_SECONDS`（默认 10，0 关闭）、`CCSESSIONS_NERD_FONT` / `CCSESSIONS_EYE` / `CCSESSIONS_EYE_OFF`；项目别名存 `~/.config/ccsessions/aliases.json`（不碰 `~/.claude`），主题选择记于 `~/.config/ccsessions/settings.json`。安装：`pipx install ccsessions-tui`（或 `uv tool install ccsessions-tui`），两者都提供 `ccsessions` 命令。

## 使用前需要注意

- **⚠️ 读取的是本机 Claude Code 本地会话数据，可能含敏感上下文**：ccsessions 直接读 `~/.claude/` 下的会话记录（含你的提示词、Claude 的回复、工具调用等），这些内容可能夹带密钥、私有代码或其它敏感信息——**预览、导出、分享前请注意内容脱敏**。
- **⚠️ 删除 / 恢复会话前先备份**：`d` 删除会移除会话记录及其索引项（**不可逆**），`a` 归档为**可逆**（移动到 `archived/`，可还原）。**整理 / 删除 / 归档前建议先备份 `~/.claude`**。
- **⚠️ 与 Claude Code 的存储格式强耦合**：它依赖 `~/.claude/projects/<encoded-path>/*.jsonl`、`sessions-index.json` 与 `~/.claude/sessions/*.json` 的具体结构，**Claude Code 更新存储格式后可能失效**（本项目无法保证跟随）。
- **⚠️ Claude Code 会主动清理旧会话**：README 提醒，Claude Code 默认删除超过 `cleanupPeriodDays`（默认 **30 天**）的记录；若依赖会话历史，需在 `~/.claude/settings.json` 调高该值。
- **⚠️ 平台限制**：README 称支持 **macOS 或 Linux**，**Windows 未测试**——Windows 上能否正常使用**未核实**。
- **⚠️ 项目小、维护有限**：**12–14 Star / 2 Fork / 3 贡献者 / 8 Release（最新 v0.6.0）/ 41 文件**，2026-07 创建；功能与生命周期都依赖作者持续跟进 Claude Code 的格式变动。
- **⚠️ 本笔记只记元数据与结构**：**未 clone、未安装、未运行、未在任何真实会话数据上验证**；不含任何安装 / 配置 / 备份的操作步骤。

## 什么时候会再看

- 需要在本机**快速浏览 / 预览 / 一键恢复 Claude Code 会话**、而不想逐个开 Claude Code 时
- 想把 Claude Code 会话**导出为 Markdown（配合 Quarto/Pandoc）或原始 JSONL**、或跟随运行中的会话生成实时文档时
- 想对照其他"**编码 Agent 会话查看 / 续接 / 历史**"工具时（见"相关笔记"）

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [agentplay](agentplay-把编码Agent会话回放成地图与时间线的本地查看器.md)：同样读 `~/.claude` 下的会话数据，但取向不同——agentplay 做成"**地图 + 时间线**"的**脱敏回放**且支持多 Agent，本篇是**单个 Claude Code 会话的本地 TUI 管理**（预览 / 恢复 / 导出）。
- [atuin](atuin-给终端与Agent记录可同步历史的shell工具.md)：都把**终端 / Agent 会话当一等数据**——atuin 是 SQLite 历史 + 跨机端到端加密同步（含 Claude Code 会话），本篇是**纯本地、不同步**的 Claude Code 会话管理。
- [codex-mobile-bridge](codex-mobile-bridge-在手机上续接电脑的编码会话.md)：都涉及"**续接编码会话**"——那篇把 Claude Code/Codex 等会话**延伸到手机**，本篇在**终端内原地 `claude --resume`**，可对照两种"接着干"的路径。

## 参考来源

- GitHub 仓库：<https://github.com/miskiewiczm/ccsessions>
- Release 列表：<https://github.com/miskiewiczm/ccsessions/releases>
- 原文：`README.md`（8,542 B）、`LICENSE`（1,073 B，MIT）
- 元数据来源：ungh.cc（`repos` / `releases` / `files`）与 shields.io 徽章（`stars` / `forks` / `issues` / `contributors` / `license` / `languages/top` / `last-commit` / `created-at`），均于 2026-11-27 核验

以上信息核验于 2026-11-27。
