# doop：Paper.design 的开源替代——人机同台的多人在线设计画布

> 记录一个"人机同台"的多人在线设计画布：人类在浏览器里编辑，AI Agent 通过**内置 MCP 服务器**把设计**实时流式画到同一块画布**上；许可为 **AGPL-3.0 强 copyleft**，自带自托管（`docker compose up` 或 `bun run dev`）。先记三件事：① **"人机同台"是真的会同台写画布**——Agent 继承所连接人类的权限，与人类共享同一批 Frame、评论与版本；② **要用内置 Doop Agent 得自备模型**（默认 `RESIDENT_TASK_LIMIT=0`、免费额度关闭），或让服务器出 `ANTHROPIC_API_KEY`；③ **项目很新**（2026-08-22 创建）、**94 个开放 Issue**，迭代很快。本笔记仅阅读文档、文件清单、元数据与许可证原文，**未 clone、未安装、未运行、未接任何 MCP 客户端**。

- 状态：草稿
- 最近核验：2026-11-27（读了仓库元数据（ungh）与 1,716 项文件清单、README 全文（87,911 字节，抓重点）、根 `LICENSE`（AGPL-3.0 全文，34,523 字节），以及 `android/`、`cli/`、`chrome-extension/`、`claude-extension/` 四份子项目 README 与 shields 同期徽章值；**未 clone、未安装、未构建、未运行、未接任何 MCP 客户端，也未实测任何性能或费用数字**）
- 适用范围：想自建 / 自托管一个"多人在线设计画布 + AI Agent 协作"的团队。运行面为浏览器（Web 应用在 `:4300`，API + WebSocket + MCP 在 `:4400`）；本地开发用 bun、服务端跑在 Node 上；数据默认落嵌入式 Postgres（PGlite），可用 `DATABASE_URL` 换成真 Postgres；生产可用 Docker 或 `bun run build && bun run start`。不接模型账号时，AI 设计能力默认关闭。

## 核心结论

**项目自述（事实）**：这是 **Paper.design 的开源替代**，一个"人和 AI Agent 一起实时设计"的多人在线设计画布，**MCP 内置**（README 原句：`The open-source alternative to Paper.design. A multiplayer design canvas where humans and AI agents design together, live. MCP built in.`）。它的核心模型是：每个设计活在一块可分享的 **Canvas**（`/c/<id>`）上，画布里放 **Frame**（画板），每个 Frame 在沙箱 iframe 里渲染**真实 HTML**；人在浏览器里编辑，AI Agent 通过内置 **MCP 服务器**（**共 42 个工具**：40 个内置 + 2 个 Linear 扩展工具）编辑，所有人实时看到光标、在场状态、Frame 改动、Agent 状态和活动流。接法上，**Claude Code、Codex、ChatGPT、Cursor、OpenCode** 或任何 MCP 客户端都能在同一画布上设计；另有**内置 Doop Agent**，可跑在 **GPT、Claude、Gemini、DeepSeek、Kimi、Qwen** 等模型上。许可证是 **AGPL-3.0**，README 表述为"use it, self-host it, modify it — but if you offer a modified version as a service, you must publish your changes under the same license"，并声明 **doop 名称与 logo 是商标、不在代码许可内**。（以上均为 README / 元数据自述。）

**我的判断（未经实测）**：它把"设计画布"和"Agent 协作层"做成了**同一套东西**，而不是"给人用的画布 + 给 Agent 的旁路脚本"——人、Agent、脚本三者的改动走**同一套 REST / MCP / WebSocket 管线**（README 称 REST/MCP 改动由共享 actions 层广播到同一 WebSocket 房间），这既是它最值得记的差异点，也是要留意的地方（见下"使用前需要注意"）。但这是一次**只读评估**：交互手感、Agent 实际产出质量、多人并发下的冲突处理、以及自托管的真实门槛，**本笔记全部未实测**；且项目 2026-08-22 才创建、**94 个开放 Issue**，接口与工具面仍在快速变动，把它当"已稳定可依赖的成品"为时尚早。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | **doop-design/doop**（规范名）。**用户原输入为 kgoedecke/doop，现规范名为 doop-design/doop**（已转移 / 改名到组织 `doop-design`）。地址：https://github.com/doop-design/doop |
| 描述（API 自述） | The open-source alternative to Paper.design. A multiplayer design canvas where humans and AI agents design together, live. MCP built in. |
| 许可证 | **AGPL-3.0**（`LICENSE` 为 GNU Affero GPL v3 全文，34,523 字节）；**"doop"名称与 logo 是商标，不在代码许可内**（README 明确请给衍生服务改名） |
| 主语言 | **未核实**（摘要仅给出 shields `languages/top` 值 **90.5%**，具体语言名未核实）；从 `package.json`、`src/`、`server/` 目录看，主体为 TypeScript（React 前端 + Node 服务端），各端 App 另有 Kotlin / Swift / Rust |
| 关注度 | **2,319 Star / 303 Fork / 10 关注**（ungh，2026-11-27）；**94 个开放 Issue、贡献者 36 人**（shields 同期） |
| 创建 / 最近推送 | 创建 **2026-08-22**；最近推送 **2026-11-26**；元数据更新 2026-11-25 |
| 默认分支 / Release / 文件数 | 默认分支 **main**；Release **≥30（上限约 30）**，最新 **`v0.15.0`**；文件清单 **1,716 项** |
| 顶层形态 | 单仓多子项目：`src/`（React 前端）+ `server/`（Node 的 API / WebSocket / MCP）+ `shared/`；`desktop/`（Tauri 桌面）、`ios/`、`android/`（原生客户端，README 称"in development"）、`chrome-extension/`、`claude-extension/`、`chatgpt-plugin/`、`cursor-plugin/`、`vscode-extension/`、`cli/`、`workers/`、`docs/` |

## 功能与形态

- **一句话形态**：一块多人在线设计画布，人在浏览器编辑、AI Agent 通过内置 MCP 编辑，两者改动实时同步到同一批 Frame。
- **画布与编辑**：画布 / 页面（Pages）/ Frame 三层；Frame 在同一套"沙箱 iframe 渲染真实 HTML"的机制下工作（`<iframe sandbox="allow-scripts">`，DOM 原地 morph，避免整页重载闪白）。工具栏含选择 / 手 / 画框 / 矩形 / 圆 / 贝塞尔笔 / 文本 / 评论；支持标尺与参考线、8%–1600% 缩放、图层树、富文本、路径编辑、Light/Dark/System 主题、手机手势。
- **"人机同台"的协作面**：实时光标、在场状态、跟随模式（点协作者头像跟随视口，点 Agent 头像飞到它在做的地方）、按 Frame 的编辑指示、撤销 / 重做、元素级 / 画布级**线程化评论**、活动流，全部走**每条画布一个 WebSocket 房间**。
- **Agent 接入（MCP）**：`/mcp` 端点要求 **MCP OAuth**（动态客户端注册、`/oauth/consent` 同意页）；Claude Code 一行 `claude mcp add --transport http doop ...` 即触发登录，之后 Agent **以你的身份**工作。**共 42 个 MCP 工具**，覆盖画布 / Frame（含 `append_frame_html` 流式写入、`get_frame_screenshot` 让 Agent 截图自查）、原型、协作（评论 / 反馈）、设计记忆（style guide / `save_decision`）、素材（图库 / 图标 / logo / 背景 / 灵感 / 生图）与 Web（`view_website`、`import_webpage`）等；每个工具带 read-only / destructive / idempotent 标注，**服务器不注册 MCP prompt**。
- **内置 Doop Agent**：服务器自带的"设计团队"，排队一张卡片或 `@mention` 一个角色（Doop 主设计 + UX / 文案 / 品牌 / 无障碍等专员）即可自动开工，无需客户端。默认**由用户连接的模型账号付费**；服务器也可用 `ANTHROPIC_API_KEY` 出免费额度，但 `RESIDENT_TASK_LIMIT` 默认 `0`（即免费额度默认关闭）。
- **可连接的模型账号（README 口径）**：ChatGPT 订阅、OpenAI API key、OpenRouter、Gemini、DeepSeek、Kimi、Kimi Code 计划、Gemini cloud 试点、Claude API key，以及桌面端的 Claude Plan（跑本机 `claude -p`）。
- **导入 / 导出 / 集成**：可导入网站（单页或整站挑选）、"Live app"同步片段、以及 GitHub 仓库（走 GitHub App 或细粒度 token，扫描仓库屏幕与组件并排队让 Agent 出草图）；导出 PNG / JPG / 矢量 PDF，每个 Frame 另有公开实时图片 `/i/<frameId>.png`。**注意：Figma、Canva、Photoshop(PSD) 的导入导出，以及 Figma / Canva 集成，目前只在 Doop Cloud、不属于开源部分**（README 明说）。自托管 Integrations 页显示 Linear、Slack、Meta Ads。
- **多端子项目**：`chrome-extension/`（Doop Capture，Chrome 里"整页 / 选区"截图成可编辑 HTML Frame，"加载解压即用、无需 build 或 API key"）、`claude-extension/`（把 Claude Desktop 接到 Doop 的 MCP，构建出 `doop.mcpb`）、`chatgpt-plugin/`、`cursor-plugin/`、`vscode-extension/`、`cli/`（`@doop-design/cli`：`doop login / link / pull / push / screenshot / wait`，把画布上的 Frame / 组件拉成本地文件再推回，需 Node 20+）、`desktop/`（Tauri）、`ios/` 与 `android/`（原生客户端，README 均称仍在开发中）。
- **账号 / 分享 / 计费**：账号用 better-auth（邮箱 / 密码，开放注册），可加 OIDC(SSO) 与 Google / Microsoft / GitHub / Apple 登录；**画布默认私有**，可发链接给"仅查看 / 可评论 / 可编辑"，可列入 Community 画廊或归档进 workspace；Team 计划为 **$20 / 席 / 月或 $192 / 席 / 年**，Personal 免费，Enterprise 面谈。**自托管不设 `STRIPE_SECRET_KEY` 时计费关闭、所有 workspace 可用**。
- **自托管 / 部署**：`bun install` + `bun run dev` 零配置跑起（数据落嵌入式 Postgres PGlite）；Docker 生产：`BETTER_AUTH_SECRET=$(openssl rand -hex 32) docker compose up -d`（应用 + Postgres 在 `:4400`）；或 `bun run build && bun run start` 单服务。README 的 Quickstart 与徽章里仍写着转移前的地址 `git clone https://github.com/kgoedecke/doop`（即旧路径），规范地址应为 `doop-design/doop`。

## 使用前需要注意

- **⚠️ AGPL-3.0 是强 copyleft**。仅自用 / 内网自托管通常无碍；但**一旦把修改过的 doop 通过网页对外提供服务（SaaS、团队对外共享等），AGPL 要求把修改版的完整源码一并开放给使用者**。打算嵌入闭源产品或二次分发前，请先读根目录 `LICENSE` 全文（34,523 字节），别按 MIT 的心智模型处理。
- **⚠️ 商标不随代码授权**。README 明确 **doop 名称与 logo 是商标、不在代码许可内**，并请衍生服务**自行改名**。做衍生发布时别沿用其品牌。
- **⚠️ "人机同台"意味着 AI Agent 会真的写入你的画布（权限与并发）**。经 MCP 连接的 Agent **按批准它的那个人身份行动、继承该用户的画布访问权**（README 原话：agents inherit exactly their human's access）；多个人 + 多个 Agent 同时在一块画布上编辑时，冲突要靠 Frame 锁定 / 审批 / 版本历史等机制去兜，**README 没有给出按 Agent 细分的 ACL**。实际多人多 Agent 并行前，建议先约定分工，并想清楚"谁能连 Agent、连上后能改什么"。
- **⚠️ 需要自接模型，且费用自理**。内置 Doop Agent 默认**不免费**：`RESIDENT_TASK_LIMIT` 默认 `0`，意味着首个任务起就要用户连接自己的模型账号，或由部署方设置 `ANTHROPIC_API_KEY` + 调高该 limit。换句话说，**想用 AI 设计能力就得先接一个模型账号并按量付费**。
- **⚠️ 驱动 ChatGPT 订阅有条款风险**。README 自己给出提示：用第三方服务器驱动 ChatGPT 订阅"**并非 OpenAI 条款所认可**"，重度使用可能导致账号被限流或封停，并把 API-key 路径列为完全受支持的替代（`CHATGPT_CONNECT_DISABLED=1` 可关掉订阅路径）。要上生产，优先用 API key 路径。
- **⚠️ 部分能力不在开源里，移动端仍在开发**。**Figma / Canva / Photoshop(PSD) 的导入导出与 Figma / Canva 集成只在 Doop Cloud、不开源**；iOS 与 Android App 的 README 均注明"in development"。别把 README 展示的全部能力都当成自托管即可获得。
- **⚠️ 项目较新、94 个开放 Issue**。仓库 **2026-08-22** 才创建，最近推送 2026-11-26，**94 个开放 Issue、36 名贡献者**，Release 到 `v0.15.0`——处于**高速演进期**，MCP 工具名、环境变量与接口都可能调整。用于长期自动化前宜固定版本并关注变更。
- **⚠️ 自托管有周边配置成本**。生产环境需要 `BETTER_AUTH_SECRET`、可信来源（`TRUSTED_ORIGINS`）、域名与 HTTPS；不配 SMTP 时注册开放、所有邮件（含重置链接）打印到服务器日志；OIDC / 各家 OAuth 登录、计费等都需各自申请凭据。README 称这些可选集成"未设置变量前会优雅降级"，但"能跑"与"能对外服务"之间仍有一段配置工作。
- **⚠️ 本笔记只读未跑**。以上形态、工具数（42）、模型清单、部署命令与计费口径**均来自 README 与元数据自述，未经实测**；本笔记**未 clone、未安装、未运行、未接入任何 MCP 客户端**。Star / Fork / Issue 数与接口会随时间快速变化。

## 什么时候会再看

- 想要一个**自托管的"多人在线设计画布 + AI Agent 协作"**平台，且接受 AGPL-3.0 时。
- 想参考"**让人和 Agent 通过同一套 REST / MCP / WebSocket 管线编辑同一批对象**"的工程做法（而不是给 Agent 单开一条旁路）时。
- 评估"**把设计画布 / 前端 UI 产出直接交给编码 Agent 流式生成**"这类工作流，或想比较它与 Paper.design 的差异时。
- 需要"**内置 MCP 服务器 + 多客户端接入（Claude Code / Codex / Cursor…）+ 自托管模型账号**"的完整样本时。
- 评估 **AGPL-3.0 + 商标保留** 的项目能否被集成进自己的（闭源 / 品牌）产品时，作为一个条款样本。
- 关注其 **94 个开放 Issue 的收敛进度**，判断它是否已从"快速演进"走向可依赖时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同为"人和 Agent 用同一套东西"**：[astryx：Meta 内部长出的可定制开源设计系统](astryx-面向Agent的可定制开源设计系统.md)——Astryx 主张"人和 Agent 用同一套工具建界面"，落点是**设计系统 / 组件库**（React + StyleX，MIT，含 `astryx mcp`）；doop 则是**设计画布 / 协作工具**（AGPL-3.0）。可对照**"把规范做成组件库"与"把画布做成协作场地"两条让 Agent 参与设计的路径**，以及许可（MIT vs AGPL-3.0）的差别。
- **同为"人和 Agent 共用的自托管协作工具 + AGPL-3.0"**：[kanzo：给人和 Agent 共用的自托管轻量看板](kanzo-为人和Agent做的自托管看板.md)——Kanzo 把"浏览器看板 + MCP 服务器"合进一个 4.7 MB 单文件二进制（Rust，AGPL-3.0），共用的是**任务看板**；doop 是**设计画布**（TS 全栈 + 多端，AGPL-3.0）。两者都把"人 / Agent / 脚本"三种入口接到同一批对象上，可对照**"单二进制小程序"与"多端设计平台"在部署、许可与运维成本上的取舍**。
- **同为"围绕 Agent 的任务 / 协作编排"**：[agent-orchestrator：编排编码 Agent 编队的桌面与移动工作台](agent-orchestrator-编排编码Agent编队的桌面与移动工作台.md)——那里是公司出品的重型编码 Agent 编排工作台（Apache-2.0、默认开遥测、每份任务起 worker）；doop 的 Doop Agent 也支持"卡片 / @mention 角色路由"，但**协作对象是设计画布而非代码仓库**。可对照**"编排 Agent 写代码"与"与 Agent 同台做设计"两种协作形态**。

## 参考来源

- 项目仓库与 README：https://github.com/doop-design/doop （规范名；用户原输入为 `kgoedecke/doop`，现为组织 `doop-design` 下同名仓库。本篇读的是默认分支 `main` 的 `README.md`，87,911 字节）
- 许可证原文：仓库根 `LICENSE`（GNU Affero GPL v3，34,523 字节）
- 子项目说明：`android/README.md`（6,755 字节）、`cli/README.md`（1,558 字节）、`chrome-extension/README.md`（1,546 字节）、`claude-extension/README.md`（4,183 字节）
- 功能 / 部署 / 模型 / 账号 / 计费说明：README 的 Works with any agent / Quickstart / The canvas editor / The Doop Agent / Accounts / MCP tools / License 各节
- 元数据（Star / Fork / 关注 / 创建与推送时间 / 默认分支 / 文件数 / Release）：ungh 镜像，2026-11-27
- 徽章值（Star 2.3k / Fork 305 / 开放 Issue 94 / 贡献者 36 / license AGPL-3.0 / last-commit today / created-at august）：shields.io，2026-11-27 同期

以上信息核验于 2026-11-27（仅阅读 README、四份子项目 README、文件清单、元数据与 AGPL-3.0 许可证原文；**未 clone、未安装、未运行、未接任何 MCP 客户端**）。Star 数、Release 与接口可能快速变化。
