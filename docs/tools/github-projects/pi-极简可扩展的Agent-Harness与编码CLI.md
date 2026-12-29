# pi：极简可扩展的 Agent Harness 与终端编码 CLI

> 一句话：Earendil 的极简可扩展 Agent Harness，主入口是终端编码 CLI `@earendil-works/pi-coding-agent`——用 extensions / skills / prompt templates / themes 定制并打成 Pi packages 分享，默认跳过 sub-agents 与 plan mode；有 TUI、print/JSON、RPC 与 TypeScript SDK 四种接口；**没有内置权限系统**，官方建议用 Gondolin / Docker / OpenShell 容器化。本笔记未安装、未运行。

- 状态：草稿
- 最近核验：2026-12-29（读 `main` 分支 `README.md`、`package.json`、`LICENSE` 全文、`packages/coding-agent/docs/how-pi-works.md`、ungh 文件清单（9,308 项）、ungh / shields 元数据与 Release；**未安装、未运行 pi、未连接任何模型或 API**）
- 适用范围：想用终端编码 Agent、或基于 Agent Harness / SDK 自建工具的人；README 要求 **Node.js 22.19+**

## 核心结论

**事实：**

- **它是什么**：README 自述 “Pi is a minimal, extensible agent harness that you can make your own”，用 extensions、skills、prompt templates、themes 定制，bundled as Pi packages 经 npm 或 git 分享；默认功能强但**跳过 sub-agents 和 plan mode**——要就 “Ask Pi to build what you want, or install a package”。
- **多接口**：交互式 TUI、print / JSON 模式自动化、RPC（stdin/stdout 的 JSONL 命令与事件）、以及 Pi TypeScript SDK；CLI 发布为 npm 包 `@earendil-works/pi-coding-agent`。
- **monorepo 组成**：`packages/` 下 README 列出 `@earendil-works/chord`（跨进程对象运行时）、`pi-telemetry`、`pi-ai`（统一多 provider LLM API：OpenAI、Anthropic、Google 等）、`pi-durable`（持久化会话/任务/文档运行时）、`pi-agent-core`（带工具调用与状态管理的 Agent runtime）、`pi-coding-agent`（交互式编码 CLI）、`pi-tui`（差分渲染终端 UI 库）；另还有 schema、env、evals、mcp、codemode 等包与 `apps/roam` 等应用。Slack/chat 自动化见独立仓库 `earendil-works/pi-chat`。
- **权限模型**：README 的 “Permissions & Containerization” 明确说 **Pi 不含限制文件系统、进程、网络或凭据访问的内置权限系统**；默认以启动它的用户/进程权限运行；需要更强边界就用容器化，给出三种模式：Gondolin 扩展、纯 Docker、OpenShell。
- **会话模型**（`how-pi-works.md`）：会话是 JSONL 文件里的**消息树**（每条 entry 有 ID 并指向 parent）；active branch 提供下一次模型请求的历史；compaction 插入 summary entry 取代旧消息、原始 entries 保留；fork / clone 把选定历史复制到新会话文件。
- **扩展机制**：extensions 是加载进 Pi 进程的 TypeScript 模块（注册 tools、commands、shortcuts、providers、event handlers、renderers、TUI）；skills 按需加载说明与支持文件；prompt templates 展开编辑器输入；themes 管终端配色。
- **安装与运行要求**：README 给 pi.dev 的安装脚本（curl / PowerShell）、`npm install -g --ignore-scripts @earendil-works/pi-coding-agent`、Nix（flake，`nix run github:earendil-works/pi/stable`）；**Node.js 22.19+**（根 `package.json` `engines.node >=22.19.0`）；Release 附多平台独立二进制与源码包、`SHA256SUMS`。
- **许可**：**MIT**（`LICENSE`，Copyright (c) 2026 Earendil Inc.）。
- **元数据**：ungh **130,110 Star / 16,945 Fork / 364 关注**；shields **130k Star / 17k Fork / 269 open Issue / 314 contributors**；**2025-08-09 创建**、最后推送 **2026-12-28**、默认分支 **`main`**；ungh Release 返回 30 条（上限 30），最新 **v1.12.0（2026-12-25）**，列表最早 v0.85.0（2026-09-04）；**9,308 项文件**（`apps/` 5,542、`packages/` 3,622、`scripts/` 77、`.github/` 24、`.pi/` 17、`nix/` 2 与根文件）。

**判断（未经实测）：**

- **“极简内核 + 扩展一切”**：不内置 sub-agents 与 plan mode，把高级能力留给 packages；是否合拍取决于愿不愿意装/写扩展。
- **热度与活跃度**：130k★、314 contributors、30+ Release、9,308 文件——是活跃的真实大型 monorepo，而非小工具；同时版本迭代快。
- **最需留意的取舍是权限**：Agent 与扩展同进程、按启动用户权限运行；官方把容器化作为推荐路径而非可选装饰。
- 未安装、未运行、未连接任何模型，不验证 README 宣称的兼容性或任何扩展/技能的行为。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [earendil-works/pi](https://github.com/earendil-works/pi) |
| 描述（API） | `AI agent toolkit: unified LLM API, agent loop, TUI, coding agent CLI` |
| 许可 | **MIT**（`LICENSE`，Copyright (c) 2026 Earendil Inc.） |
| 主语言 | 以 **TypeScript** 为主：monorepo、`type: module`、devDependencies 含 `typescript 7.1.1-rc`；shields 的 `languages/top` 端点本次未取到，未核实语言百分比 |
| 关注度 | ungh：**130,110 Star / 16,945 Fork / 364 关注**；shields：**130k Star / 17k Fork / 269 open Issue / 314 contributors**（2026-12-29） |
| 创建 / 更新 / 推送 | **2025-08-09T14:03:50Z / 2026-12-28T09:01:45Z / 2026-12-28T02:37:20Z** |
| 默认分支 / Release | `main`；**≥30 个 Release**（ungh 返回上限 30 条）：最新 **v1.12.0（2026-12-25）**，列表最早 v0.85.0（2026-09-04） |
| 文件清单 | **9,308 项**（ungh 下界）：`apps/` 5,542、`packages/` 3,622、`scripts/` 77、`.github/` 24、`.pi/` 17、`nix/` 2，以及根目录 `README.md`、`package.json`、`LICENSE`、`AGENTS.md`、`CONTRIBUTING.md` 等 |
| 包分布（packages/） | chord 1,117、coding-agent 909、ai 522、durable 336、schema 260、tui 134、env 112、evals 86、mcp 66、codemode 39、agent 21、telemetry 20 |
| 应用分布（apps/） | roam 5,018、roam-mac 280、roam-windows 244 |
| 文档/入口 | `README.md`；`packages/coding-agent/docs/`（cli、extensions、skills、packages、prompt-templates、themes、rpc、sdk、containerization、models、providers、sessions、settings、security 等）；pi.dev；npm `@earendil-works/pi-coding-agent` |

## 功能与形态

**（一）终端编码 CLI 与四种接口。** 在项目目录执行 `pi` 启动；交互式 TUI 渲染 session 与 agent 事件；print 模式跑一个提示词并输出最终回答；JSON 模式把 agent 事件写成 JSONL；RPC 模式从 stdin 收 JSONL 命令、向 stdout 写响应与事件；TypeScript SDK 在进程内创建并控制 agent session。

**（二）可扩展与可分发的资源。** extensions（TypeScript 模块，注册工具、命令、快捷键、provider、事件处理器、渲染器与 TUI）、skills（按需加载的说明与支持文件）、prompt templates（可复用消息文本）、themes（终端配色）；把它们打成 Pi packages，经 npm 或 git 分享。

**（三）Agent loop 与会话树。** 提交的消息进入 active branch；Pi 用 system prompt、active branch、可用工具与模型设置组装请求并流式接收回答；模型可返回文本与工具调用，Pi 记录并执行、记录结果，需要时开下一轮。steering 消息在当前 assistant 轮之后进入，follow-up 消息在 agent 完成待办后进入。session 为 JSONL 树，compaction 插入摘要而保留原条目，fork / clone 复制历史。

**（四）monorepo 分层。** pi-ai（统一多 provider LLM API）→ pi-agent-core（工具调用与状态管理）→ pi-coding-agent（CLI 与文档）；pi-tui 负责差分渲染；chord 是跨进程对象运行时；pi-durable 持久化会话/任务/文档；pi-telemetry 提供厂商中立的遥测契约与适配器；另有 mcp、codemode、evals、schema、env 包与 roam 应用。

**（五）安全与供应链姿态。** 官方立场是“不做内置权限系统，用容器划边界”：Gondolin 扩展（宿主保留 pi 与 provider auth，内置工具与 `!` 命令进本地 Linux micro-VM）、纯 Docker、OpenShell（策略控制沙箱）。供应链方面固定直接依赖版本、`.npmrc` 设 `save-exact=true` 与 `min-release-age=2`、lockfile 为依赖 ground truth、安装用 `--ignore-scripts`、CI 跑 `npm audit`。

## 使用前需要注意

- **⚠️ 没有内置权限系统**：README 明说 Pi 不限制文件系统、进程、网络或凭据访问，默认以启动它的用户/进程权限运行，extensions 也在 Pi 进程内执行；想限制边界只能自己容器化（Gondolin / Docker / OpenShell）。
- **⚠️ 项目信任与扩展代码**：`how-pi-works.md` 说 Pi 在加载项目设置与资源前先做 project trust 决策；把未知仓库的配置、`.pi/` 或第三方 npm/git 扩展装进进程前要清楚风险。
- **⚠️ 默认没有 sub-agents 与 plan mode**：需要就得自己写或安装 packages；装第三方包等于把外部代码引入运行进程。
- **⚠️ 发布频率高**：ungh 可见的 30 条 Release 已从 v0.85.0 覆盖到 v1.12.0（最新 2026-12-25）；使用前固定版本、读 release notes；文档与行为可能随版本变化。
- **⚠️ Google AI Ultra plan OAuth 客户端仅限 pi**：README 明说该 OAuth client 只批给 pi；fork 或基于其包的 app 必须注册自己的 client，`@earendil-works/pi-ai` 不自带 client。
- **⚠️ 贡献门槛**：README 首行提示新贡献者的 issue/PR 默认自动关闭、维护者每日人工复审；参与前先读 `CONTRIBUTING.md`。
- **⚠️ 未实测**：未安装、未运行 CLI、未调用任何模型或 RPC，未验证扩展/技能示例，未复现源码构建或测试。

## 什么时候会再看

- 想要一个极简、可扩展、能自己写扩展的终端编码 Agent 时。
- 想参考“Agent monorepo 如何拆包”（ai / agent-core / coding-agent / tui / durable / telemetry / chord）时。
- 想研究“没有内置权限系统的 Agent 如何靠容器化兜底”或“JSONL 会话树 + compaction”时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [opencode：开源终端编码 Agent](opencode-开源终端编码Agent.md)——同为终端编码 Agent；opencode 走“多 provider + server/SDK 生态”，pi 强调“极简内核 + 扩展优先”（默认无 sub-agent/plan mode）。
- [deepseek-harness：DeepSeek 开源 Agent 框架](deepseek-harness-DeepSeek开源Agent框架.md)——同为可扩展 Agent 框架/harness：DSH 是宿主框架 + 插件系统，pi 是编码 CLI + SDK + TUI/包的 monorepo。
- [obsidian-skills：Obsidian 官方 Agent 技能集](obsidian-skills-Obsidian官方Agent技能集.md)——都涉及 Agent Skills 概念：那篇是 Obsidian 官方技能集，pi 则把 skills 与 packages 作为自己的扩展资源层。

## 参考来源

- 仓库：<https://github.com/earendil-works/pi>
- README：<https://github.com/earendil-works/pi/blob/main/README.md>
- package.json：<https://github.com/earendil-works/pi/blob/main/package.json>
- LICENSE：<https://github.com/earendil-works/pi/blob/main/LICENSE>
- how-pi-works：<https://github.com/earendil-works/pi/blob/main/packages/coding-agent/docs/how-pi-works.md>
- Releases：<https://github.com/earendil-works/pi/releases>
- ungh 元数据：<https://ungh.cc/repos/earendil-works/pi>

> 核验说明：以上基于 2026-12-29 的 README、package.json、LICENSE、how-pi-works.md、文件清单、ungh / shields 与 Release 快照；未安装、未运行、未连接任何模型。shields 的 license / languages/top / last-commit / created-at 端点本次未取到，对应字段以 LICENSE、package.json 与 ungh 为准。
