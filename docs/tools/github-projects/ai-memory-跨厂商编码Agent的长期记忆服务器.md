# ai-memory：跨厂商编码 Agent 的长期记忆服务器

> 记录这个"**把长期记忆做成 git 支撑的 Markdown wiki + 单个自包含二进制**"的编码 Agent 记忆/交接方案；也记下三个使用前要点：**默认零 LLM 调用**、**MIT 授权**、以及**原生 Windows 仍为实验性（推荐 WSL2）**。

- 状态：草稿
- 最近核验：2026-11-24（阅读 `main` 分支 `README.md` 与文件清单（1477 项）、根 `LICENSE`（MIT）、ungh.cc / shields.io 元数据、Release 列表；**未下载二进制、未 `ai-memory setup`、未接入任何 Agent、未运行**）
- 适用范围：**自托管服务**（Linux / macOS / NixOS / WSL2；**原生 Windows 实验性**）+ 为各编码 Agent 注册 MCP / lifecycle hooks；单文件二进制由官方发布

## 核心结论

**项目自述（事实）**：描述为 `Solution for long term memory for agent coding CLIs and to facilitate handoff between different agent vendors`。一句话——**给各种编码 Agent 做"跨厂商、跨机器、跨项目"的长期记忆与任务交接**，让"在一个 Agent 里干到一半、换另一个 Agent 继续"不用重讲背景。

**五个最该记住的点：**

1. **记忆的"真相"是可读的 Markdown**：源真相是**git 支撑的 `.md` wiki**（可 `grep`、可用 Obsidian 打开、可手改、可 `rsync`），数据库只是**可从文件重建的派生索引**；**没有向量库需要维护**。
2. **默认零 LLM 调用**：捕获、搜索、交接**全部无需 API Key**；记忆**按可调曲线的"衰减"老化**（被用到的记忆衰减更慢），冷笔记可**压缩成持久事实**而非删除，近重复合并、矛盾标记**都不调 API**；**不硬删除**（原文留在 git，可 `restore-page`）。
3. **跨 Agent / 跨机器 / 跨团队**：自述支持**二十多种 harness**（Claude Code、Codex、Cursor、Gemini CLI、OpenCode、Grok、Devin、Kimi、Kiro 等）共用一份记忆；**交接是"有类型、只被认领一次"的协议**；个人画像（包管理器、测试布局等）随会话注入到每个新仓库；同一台/lab 服务器上多人可共享项目知识，**多用户鉴权、按人归属、审计日志内置且非付费层**。
4. **可选"做梦"（dream）**：配置 LLM 后，可在空闲时把成簇的冷笔记重写成连贯页面，**用户一回来就取消**；**默认关闭**、**永不删除源**、且需通过召回评测才可能转默认。
5. **工程口径较"诚实"**：单一自包含二进制；写出上限（约 700/s）为实测；每次变更记审计日志；可选**服务端渲染管理控制台**（需编译期 + 运行期双重开启）。

**我的判断（未经实测）**：这是"**文件优先 + 零 LLM 默认**"的编码 Agent 记忆方案，和"每轮抽取原子事实 / 托管记忆 API"的路线明显不同——**它把记忆当作你拥有的 Markdown 资产**，方向对，也避免了供应商锁定。但要留意：**原生 Windows 是实验性**（官方支持 Linux / macOS / WSL2），**它会通过 lifecycle hooks 捕获提示词与工具调用**（虽称在类型化的隐私边界前先清洗；`ai-memory run` 时远端只收到 harness 与会话身份、不含本地记录路径与正文），隐私敏感场景需自行评估；此外功能面很广、`pushedAt` 很新（2026-11-22），**迭代节奏快**。所有功能与描述**均照录 README，我未下载、未安装、未运行**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [akitaonrails/ai-memory](https://github.com/akitaonrails/ai-memory) |
| 描述 | `Solution for long term memory for agent coding CLIs and to facilitate handoff between different agent vendors` |
| 官网 | <https://aimemory.sh>（README 自述） |
| 许可证 | **MIT**（根 `LICENSE`，1,068 字节） |
| 主语言 | **Rust 91.8%**（shields.io `languages/top`，2026-11-24）；文件构成 1477 项中 `.rs` 621、`.md` 219、`.sh` 121、`.sql` 113、`.ps1` 103 |
| 技术栈 | **Rust**（单自包含二进制，自述 rust 1.95+）；源真相为 **git 支撑的 Markdown wiki** + 派生索引（FTS / 实体 / 图 / 可选向量）；集成方式为 **MCP + lifecycle hooks + Agent Skills** |
| 关注度 | **16,277 Star / 1,233 Fork / 76 关注**（ungh.cc，2026-11-24）；shields 报 16k Star / 1.2k Fork |
| 开放 Issue / 贡献者 | **19 开放 Issue**、**209 贡献者**（shields.io，2026-11-24） |
| 维护状态 | **2026-05-21 创建**；`pushedAt` 2026-11-22、`updatedAt` 2026-11-23（ungh）；`last-commit` 徽章 "yesterday" |
| 默认分支 | `main` |
| 发行版 | **≥30 Release**（ungh 上限，属下界；最新 **`v3.5.1`**，2026-11-19；`v3.5.0` 2026-11-18、`v3.4.7` 2026-11-15 …） |
| 体积 | **1,477 文件**（ungh 文件清单，属下界）。顶层含 `README.md` / `LICENSE` / `Cargo.toml` / `AGENTS.md` / `CLAUDE.md` / `SECURITY.md` / `DATA_HANDLING.md` / `install.sh` / `install.ps1` 等 |

## 使用前需要注意

- **⚠️ 原生 Windows 为实验性**：官方支持列为 Linux / macOS / WSL2 / NixOS，**Native Windows 标注 "Experimental"**；Windows 用户建议走 WSL2，避免踩实验路径。
- **⚠️ 它会捕获你的提示词与工具调用**：通过 lifecycle hooks 记录提示、工具调用与会话边界（自述在**类型化隐私边界**前先清洗再存储）；`ai-memory run` 的远端只接收 harness 与会话身份、**不含本地记录路径与正文**。若对内容外发敏感，请先读 `DATA_HANDLING.md` / `SECURITY.md`。
- **⚠️ 可选 LLM 功能会改写内容**：**"dream"重写**、LLM 整合、向量检索、belief-strength 等**均为 opt-in，默认关闭**；会"改写或丢弃内容"的部分（压缩、去重、分层曲线）也**默认关闭**。启用前明确其影响。
- **⚠️ 多用户/共享部署要配置鉴权**：自述内置多用户鉴权、按人归属与审计日志（非付费层），但**多人共用一个服务器时**仍需自行正确配置 bearer token 与管理控制台（控制台需**编译期 + 运行期双重开启**）。
- **⚠️ 安装脚本为远程管道执行**：官方 `install.sh` 通过 `curl … | sh` 安装，**会校验发布产物 SHA-256**（不匹配则拒绝安装）；仍建议先阅读脚本或手动下载校验（README 自身也提示"如何验证脚本后再运行"）。
- **⚠️ 迭代快、功能面广**：`pushedAt` 2026-11-22、近期密集发布 `v3.5.x`，**版本与行为可能快速变化**；上手前对齐当前版的 `docs/`。

## 什么时候会再看

- 想让**多个编码 Agent（Claude Code / Codex / Cursor …）共用一份可检索的长期记忆与交接**时
- 想参考"**git 支撑的 Markdown 作为记忆真相 + 零 LLM 默认老化**"这类做法的设计（`docs/ARCHITECTURE.md`）时
- 想对照其他"Agent 记忆"项目在"**文件优先 vs 事实抽取 vs 托管 API**"上的取舍时（见"相关笔记"）

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [free-claude-code](free-claude-code-把编码Agent路由到免费模型的工具.md)：同样面向"**跨厂商、多 harness 的编码 Agent 基建**"，那是**模型/服务商路由**，本篇是**记忆与交接**——可对照两者都在"打破单一 Agent 锁定"上的取舍。
- [scientific-agent-skills](scientific-agent-skills-面向科研的177个Agent技能库.md)：那是**给 Agent 装"科研技能"**，本篇是**给 Agent 装"长期记忆"**——两者都通过 MCP / 技能约定接入多种宿主，可对照接口做法。
- [memorax-code](memorax-code-给AI编程助手加跨会话记忆的插件.md)：同为"**给 AI 编程助手加跨会话记忆**"，可对照"**本地单二进制 + Markdown 真相**"与"**插件式**"两条路线的差异。

- [kanzo：为人和 Agent 做的自托管看板](kanzo-为人和Agent做的自托管看板.md)：同为"**单文件二进制 + MCP + 面向编码 Agent 的自托管基础设施**"，一个管**记忆与交接**（本篇），一个管**任务与协作**（看板）；可对照两者在"人机共用同一份状态"上的设计。
- **相关对照**：[graph-memory：给 Agent 的知识图谱记忆插件，用"摘要 + SPO 导航"接管上下文](graph-memory-给Agent的知识图谱记忆插件.md)——记录一个同时面向 DeepSeek Harness（DSH）与 OpenClaw 的**知识图谱记忆插件**：它不删 DSH 事件日志，而是接管"模型可见的历史面"——保留最近 N 轮、把旧历史归档，并自动召回带原文出处…。

- **同为「Markdown 为底、跨厂商共享」的记忆路线，机制不同**：[gbrain：给 AI Agent 的共享 Markdown 记忆脑](gbrain-给AI-Agent的共享Markdown记忆脑.md)——那篇是 Garry Tan 的 Agent 记忆层：磁盘纯 Markdown + `[[wikilinks]]` / frontmatter 组成类型化图谱、默认 PGLite（可换 Postgres+pgvector）、MCP/CLI 带引用取回，并自报基准（已发布版 69.4% vs 未发布 harness 94.4%）；本篇是 git-backed `.md` wiki + 单二进制、默认零 LLM 调用、强调 handoff 与衰减；可对照「Agent 之间共享知识」与「Agent 之间交接状态」。

## 参考来源

- GitHub 仓库：<https://github.com/akitaonrails/ai-memory>
- 官网：<https://aimemory.sh>
- 元数据来源：ungh.cc（`repos` / `releases` / `files`）与 shields.io 徽章，均于 2026-11-24 核验
