# Spec Kit：让 AI 编码代理按规格驱动开发的工具包

> GitHub 官方开源的 Spec Kit 是一套 **CLI + 流程模板 + 扩展体系**，把"先写清规格，再让编码代理落地"变成可复用流程；它本身不含模型，负责给各类编码代理提供结构化的流程与命令。

- 状态：草稿
- 最近核验：2026-11-27（阅读 `main` 分支 `README.md`（约 14,294 字符）、文件清单（1,072 项，ungh 下界）、`AGENTS.md` / `CONTRIBUTING.md` / `spec-driven.md` 等文件名，以及 ungh.cc / shields.io 元数据；许可标识取自 shields.io，未逐字核读 `LICENSE` 正文）。**未安装、未运行 `specify`、未复现任何流程。**
- 适用范围：使用 Claude Code / Copilot / Cursor / Codex / Gemini 等编码代理、希望把"需求 → 计划 → 任务 → 实现"做成可追踪流程的团队与个人。

## 核心结论

**项目自述（事实）**：

- **以三段式流程为核心**：README 把入口分为 Spec-Driven Development（SDD，核心内置）、Bug fixing、Idea assessment（后两者为按需安装的扩展），并明确它们是"独立入口，而不是强制阶段"。
- **用"集成（Integration）"对接不同编码代理**：先 `uv tool install specify-cli`，再 `specify init my-project --integration copilot` 创建项目；换/加代理走 integration 机制。
- **命令以斜杠技能形式在代理对话里运行**：如 `/speckit-constitution`、`/speckit-specify`、`/speckit-plan`、`/speckit-tasks`、`/speckit-implement`、`/speckit-converge`；README 要求"在代理聊天里跑、一次一条、逐步复核"。
- **能力层可组合**：README 的能力表列出 Integration / Extension / Extension hook / Preset / Workflow / Workflow overlay / Workflow step / Bundle / Catalog / 私有目录与鉴权 / 离线与自托管等机制。
- **依赖 Python 3.11+ 与 uv**：安装即 `uv tool install specify-cli`，支持 Linux / macOS / Windows。

**我的判断（未经实测）**：

- 从文件清单看，仓库主体是 **Python 包 `src/specify_cli/`（内含 integrations / extensions / presets / workflows / bundles / catalog 等子模块）+ 大量模板与文档**，属"工具 + 方法论 + 生态目录"三位一体；**未验证**这些子系统的实际成熟度。
- 文件清单里 `src/specify_cli/integrations/` 下确有 claude、copilot、cursor_agent、codex、gemini、trae、kimi、qwen 等数十个目录，与 README 的"支持很多代理"一致——**说明它以集成矩阵取胜**；但各集成质量是否一致，**未复现、无法确认**。
- README 自述目录清单"不是审计或背书，安装前请自行审查社区源码"，提示其 **catalog / 社区组件存在信任边界**——此为**项目自述**，我未核查具体组件。
- 语言占比 97.7% + 极短周期内的大量版本（2025-08 建仓，2026-11 已到 v1.4.5），**倾向**这是一个由 GitHub 主导、节奏很快的项目；但"迭代快"是否等于"稳定"，**未验证**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [github/spec-kit](https://github.com/github/spec-kit)（规范名与输入一致） |
| 描述（API） | 💫 Toolkit to help you get started with SDD or any other process! |
| 许可证 | MIT |
| 关注度 | **151,462 Star / 13,619 Fork / 743 关注**（ungh，2026-11-27） |
| 开放 Issue / 贡献者 | 112 / 347 |
| 创建 / 最近推送 | 2025-08-21 / 2026-11-25 |
| 默认分支 / Release / 文件数 | main / 30 条（达 ungh 上限，视为"至少 30"），最新 `v1.4.5`（2026-11-25） / 1,072（下界） |
| 语言占比 | 97.7%（shields 仅给百分比，未核实语言名） |
| 形态 / 分发 | Python CLI（`specify-cli`，经 uv / pypi / pipx 安装）+ 流程模板与扩展；文档站为 github.github.io/spec-kit |

## 功能与形态

README 把 Spec Kit 描述成"给 AI 编码代理的一套结构化流程、可复用模板与有记录的产出（documented outcomes）"，并给出三条并列入口：**SDD（核心内置）**、**Bug fixing（扩展 `extensions/bug`）**、**Idea assessment（扩展 `extensions/assess`）**。前者的最小流程是"每个项目建一次 constitution，每个特性重复 specify → plan → tasks → implement → converge"；后者分别产出"定位原因 + 修复 + 验证报告"与"证据支撑的 go / needs-clarification / kill 决策"。

命令的载体是 Markdown 技能/命令模板：文件清单里 `templates/commands/` 有 analyze、checklist、clarify、constitution、converge、implement、plan、specify、tasks 等，`extensions/{bug,assess,git,github,agent-context,selftest,template}/commands/` 下是各扩展的 `speckit.*.md`。这也解释了 README 反复强调的"在代理聊天里运行"——命令本质是喂给代理的提示词，而非 Shell 命令。

"可组合"的部分落在 `presets/`、`workflows/`、`bundles/` 与各类 `catalog*.json` 上：README 中 capability 表把这些机制（Preset 改模板/术语、Workflow 编排命令与门禁、Bundle 打包成套装配、Catalog 发现与私有托管）一一对应到仓库目录。集成矩阵则在 `src/specify_cli/integrations/<agent>/` 与 `docs/integrations/*.md` 里体现，README 另给了 `specify extension search`、`specify preset search`、`specify workflow search`、`specify bundle search` 这类检索命令。

仓库同时是一个"用它自己"的项目：根部有 `AGENTS.md`、`spec-driven.md`、`.specify/memory/constitution.md`、`newsletters/`、`CITATION.cff`、`.zenodo.json`，README 还专门链到"Spec Kit 如何使用 Spec Kit"。文档正文放在 `docs/`（docfx 站点），本笔记只据 README 与文件清单描述，未展开阅读文档站。

## 使用前需要注意

- **⚠️ 它是"流程 + CLI"，不是模型或 IDE 插件**：Star 数很高，但价值取决于你所用的编码代理是否按其方式读取命令；**未复现**任何一条 `/speckit-*` 流程。
- **⚠️ 扩展是按需安装的**：README 明确 bug fixing 与 idea assessment 要 `specify extension add bug` / `add assess` 装好才可用，SDD 才是核心内置。
- **⚠️ 社区目录（catalog）不等于官方背书**：README 原话大意是"目录列表不是审计或背书，安装或运行社区源码前请先审查"，选组件时需自行尽调。
- **⚠️ 版本迭代很快**：2025-08 建仓、2026-11 已到 `v1.4.5`，且 ungh 的 release 列表已"达上限 30 条（视为至少 30）"，命令/目录/术语可能随版本调整，依赖前建议锁定版本。
- **⚠️ 最近推送（2026-11-25）与最新 release（2026-11-25）同日**，说明主分支与发布节奏紧密；但这**不代表**你选用的集成一定与之同步。
- **⚠️ 许可为 MIT（shields 标识）**：扩展/社区组件可能各自带不同条款，**未逐字核读**各子目录的许可文件。
- **⚠️ 我只读了 README 与文件清单，未访问文档站、未读 `spec-driven.md` 正文、未安装 CLI、未在真实项目里跑过任何流程。**

## 什么时候会再看

- 需要**给编码代理加一层可追踪的开发流程**（先把"规格/计划/任务"固化成文件再动手）时，可照 README 的 SDD 五步走一遍。
- 要把 **Bug 修复或想法评估**做成有记录、有结论的固定动作时：装对应扩展，对照它给出的最终结论词（`verified` / `partial` / `failed`，或 `go` / `needs-clarification` / `kill`）。
- 需要**确认某个具体代理（Copilot / Cursor / Claude / Codex …）怎么接入**时：去 `docs/integrations/` 对应页面，而不是只看 README。
- 想参考"**一个流程型项目如何组织目录**"时：`templates/` + `extensions/` + `presets/` + `workflows/` + `bundles/` 的分层值得对照。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同为"方法论 + 技能包"，侧重不同**：[superpowers：给编码 Agent 的技能框架与开发方法论](superpowers-给编码Agent的技能框架与开发方法论.md)——superpowers 偏通用编码技能与方法论，Spec Kit 偏"规格驱动"的流程与 CLI。
- **一个补能力、一个补流程**：[CLI-Anything：让所有软件都能被 Agent 驱动的 CLI 生成器](CLI-Anything-让所有软件都能被Agent驱动的CLI生成器.md)——CLI-Anything 把任意软件包成 CLI 供 Agent 调用（补工具能力），Spec Kit 把人的开发流程规范成 Agent 可执行的命令（补流程）。
- **指令载体对照**：[agents.md：给编码助手用的 AGENTS.md 文件格式](agents.md-给编码助手用的AGENTS文件格式.md)——Spec Kit 仓库根部同样放了 `AGENTS.md`；两者都属"给编码助手交代规范"，但 agents.md 是一份通用格式约定，Spec Kit 是带 CLI 与流程的成品。
- **技能从哪来**：[book-to-skill：把技术书转成 Claude Code 技能](book-to-skill-把技术书转成ClaudeCode技能.md)——把静态知识做成 Agent 可调用的技能；可对照"技能/命令的两种来源：知识与流程"。

## 参考来源

- GitHub 仓库：<https://github.com/github/spec-kit>
- 原文：`README.md`（约 14,294 字符）、文件清单 1,072 项（ungh 下界）、`AGENTS.md` / `CONTRIBUTING.md` 等文件名，2026-11-27 核验
- 元数据来源：ungh.cc 与 shields.io，2026-11-27 核验

以上信息核验于 2026-11-27：Star / 版本可能变化。未安装 `specify-cli`、未运行任何流程命令、未复现 README 示例；各集成与社区组件的实际可用性未验证。
