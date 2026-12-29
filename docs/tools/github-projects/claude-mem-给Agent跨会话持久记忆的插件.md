# claude-mem：给编码 Agent 跨会话持久记忆的插件

> 一句话概括：**它在你的编码 Agent 旁边再跑一个"观察者"Agent，把会话里发生的工具调用压成简短"观察"，下一次会话开头注入一份相关上下文的精简索引、细节按需拉取**。它默认要登录、默认开匿名用量分析、截图默认保留。**本笔记未安装、未登录、未复现。**

- 状态：草稿
- 最近核验：2026-11-27（阅读 `main` 分支 `README.md`（25,615 字符）、文件清单（4,106 项，ungh 下界）、许可信息（README 声明 Apache-2.0）、ungh.cc / shields.io 元数据；**未安装、未登录、未接入任何 Agent、未运行 worker、未复现**）
- 适用范围：日常用 Claude Code / Codex / Cursor / OpenCode 等编码 Agent、**希望跨会话保留上下文**的开发者；需 **Node 20.19+ 或 22.12+**，另需 Bun、uv、SQLite3（缺失会自动装）

## 核心结论

**项目自述（事实）**：

- 官方描述（API 原文）：**"Persistent Context Across Sessions for Every Agent – Captures everything your agent does during sessions, compresses it with AI, and injects relevant context back into future sessions."**
- README 标题语：**"Your coding agent forgets everything between sessions. Claude-Mem remembers for it."**
- 工作方式：① 你的 Agent 工作时，**hooks 把每次工具调用交给一个本地 worker**；② **第二个 Agent（observer）把活动压成简短"观察"**、会话结束写总结；③ **下一次会话带上这些观察的精简索引**，按需取详情（记忆注入从某项目的**第二次会话**开始）。
- 检索走三个 MCP 工具：**`search`（索引）→ `timeline`（时间线）→ `get_observations`（详情）**，分三步以省 token。
- 安装：**`npx claude-mem install`**（或在 Claude Code 内 `/plugin marketplace add` + `/plugin install`）；记忆存本地 `~/.claude-mem`（SQLite + Chroma 语义检索）。
- 支持 Claude Code、Codex、Cursor、OpenCode "及另外 11 个"；**Copilot CLI、Goose、Roo Code、Warp、Zed 只能搜索记忆、其会话不被记录**。
- 许可为 **Apache-2.0**。

**我的判断（未经实测）**：

- 它把"**记忆层**"做成一整套本地服务（hooks + worker + observer + MCP + viewer + 数据库），**工程完整度看起来高**，但也意味着**接入面广、需要改动宿主 Agent 的 hooks**（未验证）。
- "**渐进披露（progressive disclosure）**"是它反复强调的设计哲学：先给索引、再按需取详情——**方向上省 token，但 README 自己也声明索引/详情的 token 比例"不是实测的省 token 收益"**（自述 / 未复现）。
- **最需要事先知情的不是功能，而是默认值**：安装引导登录、官方 observer 进入 30 天试用后回落 Anthropic 套餐、**匿名用量分析默认开启**、**截图默认保留**——这些都在 README 写明，但需要认真读才看得到。
- 项目**不算老但迭代很快**（2025-08-31 创建，核验日 Release 已达 30 条上限），且 README 徽章版本与 ungh 最新 release **口径不一致**（见"使用前需要注意"）。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [thedotmack/claude-mem](https://github.com/thedotmack/claude-mem)（规范名与输入一致） |
| 描述（API） | Persistent Context Across Sessions for Every Agent – Captures everything your agent does during sessions, compresses it with AI, and injects relevant context back into future sessions. Works with Claude Code, OpenClaw, Codex, Gemini, Hermes, Copilot, OpenCode + More |
| 许可证 | **Apache-2.0**（README "License" 段声明） |
| 关注度 | **119,902 Star / 10,425 Fork / 366 关注**（ungh，2026-11-27） |
| 开放 Issue / 贡献者 | 61 开放 Issue / 396 贡献者（shields.io，2026-11-27） |
| 创建 / 最近推送 | 2025-08-31 创建 / 2026-11-26 推送 |
| 默认分支 / Release / 文件数 | `main` / 30 Release（**达 ungh 30 条上限，视为"至少 30"**），最新 v16.2.1（2026-11-26）/ 文件清单 4,106 项（ungh 下界） |
| 形态 / 分发方式 | 编码 Agent 的**插件 + 本地 worker 服务 + MCP 服务器 + 本地数据库**；经 `npx claude-mem install` 或 Claude Code 插件市场分发；记忆存本地 `~/.claude-mem` |
| 安装要求 | **Node 20.19+ 或 22.12+**；另需 **Bun、uv、SQLite3**（缺失自动装） |
| 语言 | 顶层语言占比 65.7%（shields.io，**未核实语言名**） |

## 功能与形态

**定位（README/描述自述）**：Claude-Mem 针对"**每个新会话你的 Agent 都从零开始**"这一痛点——它**在编码 Agent 旁边跑一个 observer Agent**，把会话活动转成简短"观察"，用 AI 压缩后在**下一次会话开头注入相关上下文的精简索引**，细节按需拉取。

**工作流与检索（README 自述）**：① Agent 工作时，**hooks 把每次工具调用交给本地 worker**（Claude Code 的 Setup/SessionStart/UserPromptSubmit/PreToolUse/PostToolUse/Stop/SessionEnd 等生命周期钩子）；② **observer 把活动写成"观察"、会话结束写总结**；③ 下一次会话带上这些观察的**分层索引**，Agent 按需拉全详情。检索通过三个 MCP 工具 **`search` / `timeline` / `get_observations`** 分三步（索引 → 时间线 → 详情）；README 称索引行约为完整记录十分之一大小（~50–100 vs ~500–1,000 token），但**明确声明该比例不是实测的省 token 收益**（引用 issue #4138）。worker 还提供代码导航（`smart_search` / `smart_outline` / `smart_unfold`）与主动存记忆（`save_memory`）等工具。**记忆注入从你在某项目的第二次会话开始**；想把整个仓库先灌进去可跑 `/learn-codebase`（约 5 分钟，可选）。

**安装与配置**：`npx claude-mem install` 会探测本机 Agent、问你装哪些；Windows 下把启动器放到 `%LOCALAPPDATA%\claude-mem\bin\claude-mem.exe` 并加进用户 Path。设置文件 `~/.claude-mem/settings.json`。支持多语言工作模式 `CLAUDE_MEM_MODE`（如 `code--zh` 让"观察"与总结用中文写）。**用 `npm install -g claude-mem` 只装 SDK / library，不注册 hooks**（README 强调必须用 `npx claude-mem install` 或 `/plugin`）。

**隐私与账号（README 自述）**：记忆本体在本地 `~/.claude-mem`；`<private>` 标签内内容不存；**云同步 opt-in**；**匿名用量分析默认开启**（`npx claude-mem telemetry disable` 关闭）；**工具截图默认保留**到 `~/.claude-mem/media-v1/`（可在设置里关）；observer 可选用官方 observer（30 天试用后回落你的 Anthropic 套餐）、自备 OpenRouter / Gemini key，或你的 Anthropic 套餐。

**仓库结构**：文件清单顶层含 `tests/`（1,922 项）、`src/`（1,157 项）、`plugin/`（235 项）、`docs/`（194 项）、`integrations/`（145 项），另有 `openclaw/`、`claude-mem-cursor/`、`claude-mem-grok-bot/`、`hermes/`、`pi/`、`docker/` 等**按宿主 Agent 分目录的集成**——印证"一套核心 + 多宿主适配"的组织方式。

## 使用前需要注意

- **⚠️ 安装引导登录、observer 默认进入付费流程**：安装会引导你在浏览器登录（邮箱 magic link）；选择**官方 observer 会进入 30 天免费试用**（结算页需付款方式），试用结束**自动回落到你的 Anthropic 套餐**。想纯本地可传 `--provider`、设 `CLAUDE_MEM_ONLINE_OPTIN=false`，或在 CI / 非交互环境安装以跳过账号。
- **⚠️ 匿名用量分析默认开启**：README 说默认开，用 `npx claude-mem telemetry disable` 关；**云同步是 opt-in**，但默认值需注意。
- **⚠️ 记忆抽取要发往一个模型提供方**：observer 需要一个 AI 模型把活动压成观察——官方 observer（走 cmem.ai）、自备 OpenRouter / Gemini key，或你的 Anthropic 套餐；**选谁决定内容发往哪里**。
- **⚠️ 工具截图默认保留**：截图会转存到 `~/.claude-mem/media-v1/`；上传 cmem.ai 仅在云同步开启时、发往 observer 模型仅在单独开启图像推理时——**默认是保留**，可在设置里关。
- **⚠️ `npm install -g claude-mem` 不是完整安装**：只装 SDK / library，**不注册插件 hooks、不起 worker**；必须用 `npx claude-mem install` 或 `/plugin` 命令。
- **⚠️ 支持度分层**：**Copilot CLI、Goose、Roo Code、Warp、Zed 只能搜索记忆，其会话不被记录**——"支持 N 个 Agent"不等于"每个都能被记录"。
- **⚠️ 版本口径不一致**：README 徽章标 **17.0.2**，而 ungh releases 最新为 **v16.2.1**（2026-11-26，列表最早 v15.15.0，**达 30 条上限**）——**两者口径不同，本笔记未核实哪个是真值**。
- **⚠️ 附带 CMEM 代币说明，且本笔记未做运行验证**：README 单列一节声明 **CMEM 是"第三方发行、被作者认可"的代币**，**与工具功能无关，勿混淆**；本笔记**未安装、未登录、未接入任何 Agent、未运行 worker、未复现**。

## 什么时候会再看

- 想让常驻编码 Agent（尤其 Claude Code / Codex）**跨会话记得它做过什么、你们决定过什么**时。
- 想参考"**hooks 采集 → observer 压缩 → 下次会话渐进披露注入**"这套"Agent 侧记忆管道"的架构（含 MCP 三步检索）时。
- 想评估"**本地优先的 Agent 记忆工具到底默认会外发什么**"时——它把登录、遥测、截图、云同步各条边界都列了出来，是个可对照的样本。
- 想比较"**记忆作为插件 + worker**"（本篇）与"**记忆作为独立 MCP 服务器**"（见"相关笔记"）两种承载方式时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同为"给 Agent 补长期记忆"，承载方式不同**：[mnemos-mcp：让 AI 拥有自己长期记忆的 MCP 服务器](mnemos-mcp-让AI拥有自己长期记忆的MCP服务器.md)——那边是**独立 MCP 服务器**、记忆用 Agent **自己的话**写；本篇是**装在编码 Agent 上的插件 + 本地 worker + observer**，自动记录"Agent 做了什么"，可对照"记忆作为外部服务"与"记忆作为宿主插件"。
- **同为"给 AI 补记忆"，出发点不同**：[memory-brain：AstrBot 的记忆与生活层](memory-brain-AstrBot记忆与生活层.md)——那边记的是**"用户与对话"**（事件/事实/反思等 + 遗忘治理），本篇记的是**"Agent 自己的会话活动"**；可对照"记用户"与"记自己"。
- **都围绕"会话 / 上下文"**：[ccsessions：浏览与管理 Claude Code 会话的终端 UI](ccsessions-浏览与管理Claude-Code会话的终端UI.md)——那边是**查看/管理** Claude Code 会话的终端界面（看得见），本篇把会话活动**压缩成可注入的记忆**（用得上）；可对照"读会话"与"复用会话"。
- **相关对照**：[graph-memory：给 Agent 的知识图谱记忆插件，用"摘要 + SPO 导航"接管上下文](graph-memory-给Agent的知识图谱记忆插件.md)——记录一个同时面向 DeepSeek Harness（DSH）与 OpenClaw 的**知识图谱记忆插件**：它不删 DSH 事件日志，而是接管"模型可见的历史面"——保留最近 N 轮、把旧历史归档，并自动召回带原文出处…。

- **同为「给 Agent 跨会话记忆」，但一个被动查、一个自动记**：[gbrain：给 AI Agent 的共享 Markdown 记忆脑](gbrain-给AI-Agent的共享Markdown记忆脑.md)——那篇是 Garry Tan 的 agent brain：纯 Markdown 为真相、类型化图谱 + PGLite 索引，Agent 经 MCP/CLI 主动检索带引用段落；本篇是 hooks + observer 的自动会话压缩与索引注入；可对照「主动召回」与「自动记录」。

## 参考来源

- GitHub 仓库：<https://github.com/thedotmack/claude-mem>
- 官网与文档：<https://docs.claude-mem.ai/>
- 原文：`README.md`（25,615 字符）
- 元数据来源：ungh.cc 与 shields.io，2026-11-27 核验

以上信息核验于 2026-11-27：Star / 版本可能变化。**未安装、未登录、未接入任何 Agent、未运行 worker、未复现**；所有功能、命令、隐私与默认值均来自 README 与元数据；**README 徽章版本（17.0.2）与 ungh 最新 release（v16.2.1）口径不一致，未核实**。
