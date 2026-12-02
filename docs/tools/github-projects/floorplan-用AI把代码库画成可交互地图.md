# Floorplan：用 Claude 或 Codex 把代码库画成一张可交互的"白话地图"

> 一句话：当你有一个"AI 帮忙搭起来的、自己也没完全吃透"的应用，想把它画成一张能缩放、用大白话标注的结构地图，并顺带查一查密钥硬编码、Supabase 表敞开、Stripe webhook 可伪造这类常见坑时，可以看看这篇。

- 状态：草稿
- 最近核验：2026-11-27（阅读了 README 全文、`LICENSE`、`package.json`、`docs/README.md`，以及仓库文件清单与 ungh / shields 元数据；**未 clone、未安装、未装入编辑器、未运行、未在真实项目上生成过任何地图**）
- 适用范围：已用 Claude Code 或 Codex 构建应用、想看清它"实际怎么拼起来"的开发者与团队；需 Node.js 18+，并已使用 Claude Code 或 Codex 之一（地图上的"Ask"问答依赖其中之一）

## 核心结论

**项目自述（事实）**：Floorplan 是一个 Claude Code / Codex 插件，自述为 "See how your app actually fits together. An interactive, plain-English map of your codebase, drawn by Claude or Codex."。它让 Claude 或 Codex 读你的代码库，画出一张可交互地图：每一"部件"、文件与 web 请求都得到一个白话名字，连接关系也一并标出。README 明确：机械部分（找仓库、解析十几种语言的代码、把 web 请求匹配到端点、排版地图）由**纯 Node、零依赖**的脚本完成，而"判断应用的部件到底是什么、并用平实语言说出来"这部分交给 Claude 或 Codex。它强调运行在你机器上、无 API Key、走你自己的 Claude / ChatGPT 套餐额度，生成物是一个不提交进 git 的 `floorplan/` 文件夹。

**我的判断（未经实测）**：它的差异化在于"**白话命名 + Health check + Recent work**"三件事——面向不读代码、靠 AI 搭应用的人，而不是面向想要精确依赖图或类/函数级知识图谱的工程师。定位清楚、门槛低（一句"给这个应用做个 floorplan"即可），但它是把模型"读代码后的解读"渲染成地图，**不等于经过校验的真实调用图**；Health check 自称也只是 "A check, not an audit."（检查，而非审计）。因此我倾向于把它当作"理解与自查的切入点"，而不是架构文档或安全审计的替代品。由于项目很新、强依赖外部模型，是否值得纳入日常工作流，需要实测后再定。

## 项目信息

| 项目 | 内容 |
|---|---|
| 仓库 | haydenschmitty/floorplan（GitHub） |
| 一句话自述 | See how your app actually fits together. An interactive, plain-English map of your codebase, drawn by Claude or Codex. |
| 许可 | MIT（`LICENSE` 为 MIT License，Copyright (c) 2026 Hayden Smith；shields 徽章亦标 MIT） |
| 默认分支 | main |
| 创建 / 最近推送 | 2026-10-27 创建、2026-11-16 推送；元数据 updated 为 2026-11-26（ungh；2026-11-27 核验） |
| Star / Fork / 关注 | 6,945 / 637 / 21（ungh，2026-11-27 核验）；shields 另标 7k Star、640 Fork |
| 开放 Issue / 贡献者 | 48 个开放 Issue / 22 位贡献者（shields，2026-11-27 核验） |
| Release | 摘要文件记录 `releases_count=25`；另有参考口径称"≥30、上限约 30"；最新版本两源一致为 `floorplan--v0.11.0`（2026-11-27 核验，两源不一致处并存记录） |
| 文件数 | 297（2026-11-27 核验） |
| 运行前提 | Node.js 18+，并已使用 Claude Code 或 Codex 之一 |
| 依赖 | `package.json` 无 dependencies，自称 "No dependencies"（零依赖） |

## 功能与形态

README 列举的能力（均为**项目自述**，未实测）：

- **每个缩放层级都有一张图**：从整个应用开始，双击进入某个部件、一组文件、单个文件及其端点；每个视图显示"谁用它、它用谁"。
- **到处是白话**：例如 "Takes card payments at checkout" 而非 "Stripe API wrapper"；技术词悬停有解释，一个开关切到开发者视图。
- **真实的连接，可跨仓库**：跟随 import，并把前端发出的每个 web 请求匹配到回答它的后端端点，甚至跨不同仓库。
- **从屏幕出发**：选一个页面，看它背后的一切——部件、发出的请求、服务端代码、数据与外部服务。
- **向地图提问**："退款怎么回到客户的卡上？"返回一个答案、一张只含相关部件的小地图，以及分步走查。
- **Health check**：抓 AI 搭的应用里的经典错误——代码里或发到浏览器的密钥、任何人可读的 Supabase 表、敞开的 Firebase 规则、任何人可伪造的 Stripe webhook、无需登录的端点；每条附一个可直接粘贴的修复。README 自称 "A check, not an audit."。
- **Recent work**：AI 刚改动的卡片标绿，并附"这次改动如何服务你的诉求"的说明。
- **保持最新、保持属于你**：更新只重读变化的部分，打开着的地图会自动重载；一切在本机运行，不提交进 git。
- 另有可点名的引导式 **flows**、一分钟 **Start here** 导览、导出为单个 HTML 文件、面向手机/平板（拖拽与捏合）的布局、搜索、键盘快捷键与每张卡片上的右键操作。
- **blueprints**：也能从 PRD / spec 画"还没构建的应用"的计划图，卡片为虚线表示是计划；这种模式下不提供 Health check，改为对"计划尚未确定之处"的评审。

支持范围（README 列举，未实测）：

- **语言**：TypeScript、JavaScript、Python、Go、Rust、Java、Kotlin、Scala、Swift、C#、PHP，另含 Vue、Svelte、Astro 文件与 Shopify 主题（Liquid），对其它语言有较轻量支持。
- **端点框架**：Express、Fastify、Koa、Hono、NestJS、Next.js、Firebase Cloud Functions、Supabase Edge Functions、Flask、FastAPI、Django、Go 的 net/http、Gin、Echo、chi、Actix、Axum、Spring、ASP.NET Core、Laravel（含 Wayfinder 调用）、Serverless Framework（`serverless.yml`）、`Bun.serve`，以及按 method + path 的 route table（如 `"GET /api/orders": listOrders`）。
- **页面**：Next.js、React Router、Vue、SvelteKit、Remix、Nuxt、Astro、Expo、Angular、TanStack、Shopify 主题、Inertia。

安装与生成物（README 事实）：Claude Code 可在桌面端 Code 标签或 CLI 里 `claude plugin marketplace add haydenschmitty/floorplan` 后 `claude plugin install floorplan@floorplan`；Codex 可在应用内 Plugins 添加 marketplace `haydenschmitty/floorplan`，或用 `codex plugin marketplace add` / `codex plugin add`。生成物是一个 `floorplan/` 文件夹（内含 `floorplan/index.html` 地图）；Claude Code 下若你同意，另会在 `CLAUDE.local.md` 加一小节提醒后续会话——**两者都不提交**（文件夹自忽略，`CLAUDE.local.md` 进本地私有忽略列表），`.gitignore` 等已跟踪文件不会被改。

隐私与安全（README 事实）：扫描、地图与本地小服务器都在你的电脑上运行，服务器只接受本机连接；无依赖、无安装脚本，地图可离线（排版引擎与字体内置）；地图上的提问走你自己的账号（Claude Code CLI 或 Codex），它能读你的代码但不能改；Health check 从不存储或显示密钥的值，只显示位置；无分析或追踪；唯一对外请求是可选的"Floorplan Cloud 候补名单"邮箱注册，不注册就不发送任何内容。

仓库形态（文件清单事实）：这是一个以 `skills/floorplan/` 为核心的 Claude Code / Codex 插件——含 `.claude-plugin/`、`.codex-plugin/` 与 `.agents/plugins/marketplace.json`，核心说明在 `skills/floorplan/SKILL.md`，流程定义在 `skills/floorplan/workflow.json`；脚本为纯 Node 的 `scripts/*.mjs`（`scan` / `describe` / `build` / `plan` / `refresh` 等，内含 `lib/` 下的解析与健康检查模块）；前端地图资源在 `assets/ui/*.js`（另有打包的 elk 布局引擎与 Inter / JetBrains Mono 字体）；`tests/*.test.mjs` 数量可观，覆盖 Express、Fastify、Flask、FastAPI、Django、Laravel、NestJS、Firebase、Serverless 等多种 fixture；另有 `CHECKSUMS.txt` 与 `tools/checksums.mjs`。

## 使用前需要注意

- **⚠️ 强依赖 Claude / Codex 这类模型**：它不是一个能独立跑的分析器。打地图、命名、Health check 的"解读"部分都要由 Claude 或 Codex 完成，没有可用账号时基本用不起来；"Ask"问答也要求其中之一（Codex 桌面应用自带所需，Claude 无 CLI 时只能退回 Claude 应用里用地图本身）。
- **⚠️ 会把代码库内容送去模型**：README 自述这是"Claude Code 和 Codex 本来就有的方式"——AI 会读取它描述应用所需的文件，走你自己的账号。也就是说，代码会离开本机、进入模型侧；若代码含商业机密或受合规约束，需先评估。另若选择在 Claude 应用里打开地图，Claude 会把地图（名称、描述、结构，而非源码）上传到你的私人 claude.ai 账号（上传前会先问你）。
- **⚠️ 地图是"AI 生成的解读"，不等于真实结构**：地图上的部件划分、名字、连接与"Recent work"说明，都是模型读代码后的产物，属于**解读**而非经校验的调用图。命名或结构不对时，README 建议直接改（重命名，或手改 `floorplan/architecture.json` 与 `floorplan/descriptions/`，且更新时会保留你的修改）——这也反过来说明默认结果需要人工复核。
- **⚠️ Health check 是"检查"不是"审计"**：README 自称 "A check, not an audit."。它能抓常见错误，但不能当作安全审计结论，报出的"修复"也应自行复核后再落地。
- **⚠️ 成本与耗时随规模上升**：首次地图对小程序也要几分钟、大项目更久，因为每个文件与端点都要被描述；它消耗你的 Claude / ChatGPT 套餐额度（大项目会拆成并行任务）。更新只重读变化部分，因此更快更省。具体额度消耗**未核实**。
- **⚠️ 项目很新、版本还早**：仓库 2026-10-27 才创建、2026-11-16 最近推送，最新版本为 `floorplan--v0.11.0`（v0 阶段），且有 48 个开放 Issue。接口、产物格式与行为都可能快速变动，不宜在关键流程中形成硬依赖。

## 什么时候会再看

- 需要一张**跨前端 / 后端、甚至跨多个仓库**的结构地图，且希望非开发者也能读懂时。
- 想快速自查一个"AI 搭出来的应用"有没有密钥硬编码、敞开的数据表、可伪造的 webhook 这类坑时。
- 把它当团队新人的"几分钟看个大概"的入口，或想让 AI 每次改完代码后"点亮它碰过的地方"时。
- 等它走出 v0 阶段、对"地图与真实结构的对应关系"给出更明确说明后，再评估是否纳入日常工作流。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [craft-anything-看清软件如何工作再用AI重建自己的版本.md](craft-anything-看清软件如何工作再用AI重建自己的版本.md)：同样是"先看清软件再让 AI 动手"，但 craft-anything 是逆向**重建**一个副本（含 Clean room），floorplan 只**画图理解**你自己已有的代码、不改代码。
- [improve-用最强模型审计代码库并为廉价模型写计划.md](improve-用最强模型审计代码库并为廉价模型写计划.md)：两者都让强模型读懂代码库；improve 输出的是"给廉价模型执行的自包含计划文件"，floorplan 输出的是"可交互的白话地图 + Health check"，一份偏规格、一份偏可视化。
- [agentplay-把编码Agent会话回放成地图与时间线的本地查看器.md](agentplay-把编码Agent会话回放成地图与时间线的本地查看器.md)：都以"地图"可视化不可见之物；agentplay 回放的是**编码会话**（做了什么、脱敏契约），floorplan 画的是**代码库自身结构**，一个看过程、一个看结果。
- **都"先看清结构再交付"，产物与侧重不同**：[archify：把任何想法、计划或代码库变成可交互图表的 Agent 技能](archify-把任何想法变成可交互图表的Agent技能.md)——本篇把**已有代码库画成白话可交互地图 + Health check**（面向非开发者、只画图理解、不改代码）；那篇的 **Architecture Diagnosis** 把**依赖画成星图 / 3D 模型并报依赖环、耦合与分层破坏**（面向工程、附修复任务与源码链接）。可对照"**白话地图**"与"**结构诊断**"。

## 参考来源

- 仓库主页：https://github.com/haydenschmitty/floorplan
- README：https://raw.githubusercontent.com/haydenschmitty/floorplan/main/README.md
- LICENSE：https://raw.githubusercontent.com/haydenschmitty/floorplan/main/LICENSE
- package.json：https://raw.githubusercontent.com/haydenschmitty/floorplan/main/package.json
- docs/README.md：https://raw.githubusercontent.com/haydenschmitty/floorplan/main/docs/README.md

以上信息核验于 2026-11-27。
