# infinite-canvas（无限画布）：把画布、Agent、导演台、生图与视频放进同一个界面的开源 AI 创作工作台

> 一句话值得记住的取舍：它是一个**自托管的开源 AI 创作工作台**——把**无限画布（节点编排）**、**画布内 Agent**、**3D 导演台 / 全景图**、**AI 生图 / 图片编辑 / 视频 / 音频生成**、**提示词库与素材沉淀**收在**同一个界面**里，**前后端齐全**（Next.js 前端 + Go 后端 + SQLite / S3 兼容 / WebDAV 存储），**兼容 OpenAI 接口及多种 API 服务**。第一句先记清三件事：**AGPL-3.0**（它是网络服务，对外提供即触发源码义务）；**README 明写"开发阶段、不保证历史数据兼容"**（数据库结构与存储格式都可能直接调整）；**它自述是站在两个更早项目（`basketikun` 纯前端版 + `HuFakai` 生图增强版）之上合并而成**，**Windows 桌面安装包（EXE / MSI）与赞助商 / 微信群都在首页**。

- 状态：草稿
- 最近核验：2026-11-27（阅读 `main` 分支 `README.md`（244 行）、`LICENSE`、文件清单（514 项）、21 条 Release 说明与 ungh / shields 元数据；**未 clone、未构建、未部署、未配置任何模型 API、未运行、未复现 README 中任何步骤**）
- 适用范围：想评估"**自建一套 AI 生图 / 生视频的图形工作台**"（画布 / 节点式编排 + 多模型渠道 + 云存储）的人；以及想看清这类"**AI 创作工作台**"**产品形态与收费 / 推广生态**（赞助商、群、Windows 安装包）的读者。本笔记只记元数据与结构，**不写部署 / 配置 / 使用步骤**。

## 核心结论

**事实：它是什么。** README 首段自述：**"无限画布是一款面向图片，视频，音频，全能创作的开源工作台。它把画布编排、AI 图片、视频、音频生成、参考图编辑、对话助手、提示词库和素材沉淀放在同一个界面里，适合用来探索视觉方案并连续迭代图片结果。"** 一句话定位（ungh 描述）：**"开源 AI 创作工作台，集成无限画布、Agent、导演台、全景图、AI 生图、图片编辑、视频生成、画布编排等，兼容 OpenAI 接口及多种 API 服务。"**

**事实：它的血统是"两个前作合并 + 补后端"。** README 原文：**"本项目基于 [basketikun(纯前端)](https://github.com/basketikun/infinite-canvas) 为底，合并 [HuFakai](https://github.com/HuFakai/infinite-canvas) 生图增强版基础上，针对视频和视频生成逻辑配置更加完善，完善后端云同步机制，不再依赖纯前端。"** 也就是说，它相对早期"纯前端"版本的关键差异，是**补上了后端与云同步**（生成进度不再只在前端，关页 / 切页 / 刷新不丢任务）——这一点在 v0.3.13 的 Release 说明里也被专门列为"后端完整同步功能"。

**事实：README 顶部就摆了"开发阶段"警示，并给出 fork 建议。** 原文 `[!CAUTION]`：**"项目目前处于开发阶段，不保证历史数据兼容。各种数据库结构和存储格式都可能直接调整……如果你需要稳定维护自己的分支，建议自行 fork 后独立开发。二次开发与 PR 请保留原作者信息和前端页面标识。"** 这是**少见的"提前声明数据不保证兼容 + 要求保留署名 / 页面标识"**的做法。

**事实：功能面很宽，核心是"画布 + 节点"为中心的一整套创作链。** 自述核心功能包括：**Agent**（围绕选中节点和上游节点分析、规划并生成图片 / 视频，支持选 **Skill** 指导任务，结果插回画布）；**全景图**（文生、参考图生成、本地 2:1 导入，可作导演台场景背景）；**导演台**（独立 3D 场景布置角色 / 模型 / 全景环境 / 机位，镜头管理、截图，机位画面自动发送为连线图片节点）；**摄像机控制**（图片 / 视频 / 生成配置节点可独立设相机、镜头、焦距、光圈，参数写入提示词并随节点保存复制）；**无限画布**（多画布项目、节点拖拽缩放、连线、小地图、撤销重做、导入导出）；**AI 创作**（OpenAI 兼容的 Images API / Responses API、图生图、参考图编辑、流式接收、Base64 返回；**Seedance 2.0 可通过火山方舟 Agent Plan 接入**）；**生图工作台**（侧边 / 悬浮底部、多任务并发、历史合并、分类、失败详情、"我的素材"复用）；**创作工作流**（公开 / 个人模板、变量表单、AI 创建工作流、单图 / 多图系列）；**提示词库**（**抓取多个 GitHub 开源项目**，按案例整理数百个图片提示词）。

**事实：技术栈与交付形态。** 前端 **Next.js / React / TypeScript / Tailwind CSS / Ant Design / Zustand / TanStack Query**；后端 **Go / Gin / GORM**；存储 **SQLite + 本地 IndexedDB + S3 兼容对象存储 + Cloudflare R2**；部署 **Docker**。默认端口 **3000**。仓库根目录既有 **`docker-compose.yml`**（部署）也有 **`docker-compose.local.yml`**（本地源码构建），另有 **`render.yaml`**（Render 部署）与 **`main.go`**（Go 入口）。徽章显示 **Next.js 16.2 / Go 1.25 / Docker ready**。

**事实：它同时发"网页服务"与"Windows 桌面客户端"。** 首页顶部写着 **"Windows 本地安装包现已同步更新，无需从源码构建，下载即可本地运行"**；Release 资产里每版都带 **`.exe` 安装器 + 两个 `.msi`（en-US / zh-CN）+ `build-manifest.json`**。v0.5.2 的说明也写着 **"新增本地桌面客户端"**。

**事实：它是一个"带商业生态"的开源项目。** README 有 **5 家赞助商**（模真真、Infistar.cc、TokenDance / 观猹、88API、秘塔 MiniMax H3），**多数链接带联盟推广参数**（如 `?aff=`、`?s=tt`）；另有**微信交流群二维码、赞助支持段、LinuxDO 社区链接、联系方式邮箱**。**判断：这说明项目在积极运营与变现，与"纯研究项目"是两种气质**——看它的功能清单时，也应把它当"有商业目标的产品"来评估。

**事实：第三方安全加固值得单记一笔。** v0.4.5 的 Release 里有一条来自外部贡献者 **@Yat-mo** 的 PR：**"针对代理 SSRF、身份验证默认值、媒体访问和 CI 的 P0 级加固"**。**判断：一个"自带代理 / 反向请求 + 默认账号密码 + 媒体访问"的自托管服务，SSRF 与默认凭据正是最该盯的两类风险**；有人专门提 P0 加固，说明这些面确实是真实攻击面（也说明初始版本在这几处偏弱）。

**判断：它的定位是"通用创作工作台"，不是"单一模型工具"。** 与 ComfyUI 这类"节点图引擎 / 推理后端"、或某个"单模型桌面小工具"不同，它把**画布编排、Agent 对话、3D 预演、生图 / 生视频渠道、素材与提示词资产**横向拼成一个**面向创作者的界面**，并以**多渠道（OpenAI 兼容 + 多家官方 / 中转 API）**为粘性。**代价是面越宽、要维护的渠道适配与迁移就越多**——从 Release 节奏看（每版大量"修复 X 渠道参数 / 协议"），这正是它主要的维护负担。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [tigerowo/infinite-canvas](https://github.com/tigerowo/infinite-canvas)（标题"无限画布 (infinite-canvas)"） |
| 描述（ungh） | 开源 AI 创作工作台，集成无限画布、Agent、导演台、全景图、AI 生图、图片编辑、视频生成、画布编排等，兼容 OpenAI 接口及多种 API 服务 |
| 许可证 | **AGPL-3.0**（根目录 `LICENSE`，GNU Affero GPL v3；shields `license` 同为 AGPL-3.0） |
| 主语言 | **TypeScript 73.2%**（shields `languages/top`，`label` 即语言名；后端为 Go） |
| 关注度 | **1,781 Star / 367 Fork / 4 关注**（ungh，2026-11-27）；shields 同期 **1.8k Star / 370 Fork / 4 open Issue / 3 贡献者**（两源 Star / Fork 取整一致，数值略有出入） |
| 创建 / 最近推送 | **2026-06-30 创建**；`pushedAt` **2026-11-20**、`updatedAt` 2026-11-25；shields `created-at` "june"、`last-commit` "november" |
| 默认分支 | **`main`** |
| Release | **21 个**（ungh 返回，未触上限）；最新 **v0.8.4**（2026-11-03）；最早列出 **v0.3.13**（2026-07-12）；每版资产含 `.exe` + `en-US.msi` + `zh-CN.msi` + `build-manifest.json` |
| 文件数 | **514**（ungh 清单，仅为下界） |
| 顶层结构 | 根目录 `main.go` / `go.mod` / `go.sum` / `Dockerfile` / `docker-compose.yml` / `docker-compose.local.yml` / `render.yaml` / `VERSION` / `.env.example` / `AGENTS.md` / `CHANGELOG.md` / `skills-lock.json`；目录 `web/`(244) / `.agents/`(79) / `service/`(58) / `handler/`(38) / `docs/`(17) / `model/`(17) / `repository/`(17) / `canvas-agent/`(15) / `config/` / `middleware/` / `router/` / `assets/` |
| 文档 | `docs/overview/features.md`、`docs/overview/docker.md`、`docs/canvas/canvas-node-manual.md`、`docs/canvas/canvas-shortcuts.md`、`docs/progress/todo.md`、`docs/backend/backend-database.md`、`docs/backend/system-settings.md`、`docs/backend/api-response.md` |
| 赞助商 / 生态 | 模真真、Infistar.cc、TokenDance / 观猹、88API、秘塔 MiniMax H3（多带联盟推广参数）；微信交流群、LinuxDO 社区、赞助合作 |

## 功能与形态

- **画布（核心）**：多画布项目、节点拖拽缩放、连线、小地图、撤销重做、导入导出；节点含图片 / 视频 / 音频 / 文本 / 配置 / 组节点（`Ctrl/Cmd + G`）等。
- **画布内 Agent**：围绕选中节点与上游节点分析、规划并生成图片 / 视频，可挂 **Skill**，结果插回画布；支持内联素材缩略图与 **`@` 节点引用**；后续版本支持**画布内 Codex 对话**与**外部 MCP / 插件操控**。
- **3D 导演台**：独立 3D 场景布置角色、模型、全景环境与机位，镜头管理、截图，机位画面自动发送为连线图片节点（README 记为"新增接入 **jiguang132 3D 导演台**"）。
- **全景图**：文字生成、参考图生成、本地 2:1 全景图导入；配 360° 查看器。
- **多渠道 AI 生成**：OpenAI 兼容 **Images API / Responses API**、图生图、参考图编辑、流式、Base64；多家官方 / 中转渠道（持续新增协议适配）；**ComfyUI / RunningHub 工作流渠道**与 **ComfyUI Bridge**（设备注册、工作流发现、任务恢复、本机预览）；**AutoDL ComfyUI** 工作流。
- **后端与存储**：Go 服务负责同步与任务（关页 / 切页 / 刷新不丢任务）；存储支持 **SQLite、本地 IndexedDB、S3 兼容对象存储、Cloudflare R2、WebDAV**（后加入腾讯云 COS、阿里云 OSS 及 Bucket 路径 / 子域名切换）。
- **部署**：`docker compose up -d --build`（部署）或 `docker-compose.local.yml`（本地源码构建）；亦可 `go run .` + `cd web && bun run dev` 的非 Docker 开发模式；默认端口 `3000`。
- **仓库本身"AI 友好"**：根目录有 **`AGENTS.md`**、**`.agents/`（79 项）**、**`skills-lock.json`**——与同库另一些项目一样，把"给编码 Agent 的说明"当成一等文件。

## 使用前需要注意

- **⚠️ AGPL-3.0（强传染）且它本身就是网络服务。** 一旦**修改后对外提供网络访问**，按 AGPL 第 13 条须**向使用者提供对应源码**。商用 / 二次分发前务必确认许可义务。
- **⚠️ README 明写"开发阶段、不保证历史数据兼容"。** 数据库结构与存储格式**可能直接调整**；作者建议**需要稳定就自行 fork 独立开发**，并**要求二次开发与 PR 保留原作者信息和前端页面标识**。
- **⚠️ 存在"默认账号密码"这一面。** `.env.example` 自带默认账号密码（README 的快速开始也提醒"修改默认账号密码等信息"）；加上 v0.4.5 有过一次**外部贡献者的 P0 级加固**（**代理 SSRF、身份验证默认值、媒体访问、CI**）。**自建并按默认值上线，等于把 SSRF 与弱凭据暴露到公网**——这两处务必先改。**本笔记未审计源码，以上为文档层面转述。**
- **⚠️ "New API 自动配置"要经一个第三方托管服务。** README 给的做法是让 New API 跳转 `https://infinite-canvas-cpco.onrender.com?apiKey={key}&baseUrl={address}` 来预填配置——**这会把 API Key 经 URL 交给一个第三方（可换成自建地址）**。用前请自建或审慎评估。
- **⚠️ 依赖多家第三方模型 / 中转 API 与云存储凭据。** 它能接入"任何 API 站"（渠道自定传参转译），也支持个人 S3 / R2 / WebDAV（需后台允许）；**Key 与存储凭据都在这台自托管服务上**，泄露面随之扩大。
- **⚠️ 首页赞助商链接多为联盟推广，功能清单与"免费 / 优惠"表述需自行辨别。** 项目在积极运营与变现，**看它的推荐内容时留意其推广性质**。
- **⚠️ 提示词库"抓取多个 GitHub 开源项目"**：数据来源与各自许可需自行核对，**批量转述提示词可能有署名 / 许可问题**。
- **⚠️ 元数据与口径**：ungh **1,781 Star / 367 Fork** vs shields **1.8k / 370**（取整一致、数值略有出入）；**4 个开放 Issue、3 贡献者**（shields）与 README 中出现的多位外部 PR 作者数量不完全一致（**存疑，未独立核实**）；**21 条 Release 未触 ungh 上限，可视为相对完整**。
- **⚠️ 本笔记仅阅读 README、`LICENSE`、文件清单、Release 说明与元数据**；**未 clone、未构建、未部署、未配置任何模型 API、未复现任何步骤**。

## 什么时候会再看

- 想评估「**自建一套图形化的 AI 生图 / 生视频工作台**」（画布 + 节点编排 + 多模型渠道 + 云存储 + 桌面端）时，拿它做功能面与形态参照。
- 想让「**画布节点 + 对话 Agent**」协作（Agent 围绕选中 / 上游节点规划并回插结果）时，参考它的交互设计。
- 想了解「**一个开源 AI 创作工作台如何项目化运营**」（赞助商 / 联盟链接、微信群、Windows 安装包、多渠道适配节奏、AGPL 义务）时。
- 想收集「**自托管 AI 服务的默认凭据 + SSRF 加固**」案例时——它的 v0.4.5 P0 加固是一条可引用的真实记录。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同为"自托管、多模型接入的开源 AI 创作平台"，落点不同**：[aid-studio：开源 AI 漫剧 / 短剧 / 电影 / 漫画创作平台](aid-studio-开源AI漫剧与短剧创作平台.md)——那篇以**短剧 / 漫剧产线**（剧本 → 分镜 → 成片）为中心，走"可运营平台"路线；本篇是以**"无限画布 + 节点编排"**为中心、把画布 / Agent / 导演台 / 全景图 / 生图 / 图片编辑 / 视频横向拼在一起的**通用创作工作台**。可对照"**剧集流水线**"与"**画布式通用工作台**"两种平台形态，以及两者都在做的"多渠道接入 + 自托管 + 计费 / 账号"。
- **它把节点图引擎当成画布上的一个渠道**：[ComfyUI：节点式扩散模型 GUI 与推理后端](ComfyUI-节点式扩散模型GUI与推理后端.md)——本篇 README 自述**新增 RunningHub 与 ComfyUI 工作流渠道、并做了 ComfyUI Bridge（设备注册 / 工作流发现 / 任务恢复 / 本机预览）**；那篇是**底层的节点图引擎 / 推理后端**。可对照"**面向画布的工作台**"与"**被它调用的节点图引擎**"的上下游关系（两者都以"节点 + 连线"为组织方式，但一个是创作界面、一个是推理内核）。

## 参考来源

- 项目仓库与 README：<https://github.com/tigerowo/infinite-canvas>
- 文档（仓库内）：`docs/overview/features.md`、`docs/overview/docker.md`、`docs/canvas/canvas-node-manual.md`、`docs/canvas/canvas-shortcuts.md`、`docs/progress/todo.md`、`docs/backend/backend-database.md`、`docs/backend/system-settings.md`、`docs/backend/api-response.md`
- 前置 / 同源项目：<https://github.com/basketikun/infinite-canvas>（纯前端底版）、<https://github.com/HuFakai/infinite-canvas>（生图增强版）、<https://github.com/basketikun/chatgpt2api>（配套免费生图项目）
- 元数据与徽章：ungh（<https://ungh.cc/repos/tigerowo/infinite-canvas>）与 shields.io，核验于 2026-11-27

以上信息核验于 2026-11-27（仅阅读仓库 `main` 分支 `README.md`（244 行）、`LICENSE`、文件清单（514 项）、21 条 Release 说明与 ungh / shields 元数据；未 clone、未构建、未部署、未配置任何模型 API、未运行、未复现任何步骤）。本笔记仅记元数据与结构，不写部署 / 配置 / 使用步骤。
