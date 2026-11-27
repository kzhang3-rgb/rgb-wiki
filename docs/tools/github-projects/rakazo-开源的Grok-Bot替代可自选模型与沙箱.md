# rakazo：开源 Grok Bot 替代——可自选模型与沙箱

> 记录这个**开源、可自托管的 Grok Bot 替代品**——给每个机器人配一台"电脑"（浏览器 / 终端 / 文件 / 完整桌面），并**自选模型（自带 API Key）**、**自选沙箱**（本机 Docker 或云厂商）；也记下使用前要点：**需自备模型 Key 与多项自托管密钥**、**机器人会执行代码并操作电脑，隔离强度取决于所选沙箱**、**仍是 v0.x、206 个开放 Issue**、**与 Grok Bot 等仅为"替代品"定位、无官方关联**。

- 状态：草稿
- 最近核验：2026-11-27（阅读 `main` 分支 `README.md`（19,767 B）与文件清单（6,504 项）、`LICENSE`（Apache-2.0 全文，9,717 B）、`package.json`（3,423 B）、ungh.cc / shields.io 元数据与 Release 列表；**未 clone、未部署、未运行、未审计源码**）
- 适用范围：自托管为主，**跨平台**——一键安装（需 Docker Engine + Compose 插件 + curl + OpenSSL；Linux 上以 root 运行会代装 Docker）或服务器部署（README 建议 VPS 2 vCPU / 4 GB）；源码开发需 Node.js 24.15+（24.x 内）或 26+（不支持 25.x）、pnpm 12、Docker；客户端覆盖 Web、桌面（Electron）、iPhone / iPad / Android（Expo）

## 核心结论

**项目自述（事实）**：README 自述 `Rakazo is an open source, self-hosted alternative to Grok Bot.`，定位为"**你真正拥有的持续在线 AI 队友**"——每个机器人有自己的记忆（memory）、例行任务（routines）、应用与一台电脑，在你自己的机器上、用你自己的模型运行（"Run it on your own machine, with your own model."）。README 同时把自己列为 Meta Muse、OpenAI Dots、Instinct、OpenClaw、Hermes Agent、Claude Duet 的替代品。功能清单包括 routines、memory、computer and browser use、私有或共享的团队电脑、Docker / 云 / 本机沙箱、群聊、委派与子代理、可分享链接的看板与文档、语音聊天与通话、"任意模型 + 自带 Key"，以及数千应用集成加 MCP。部署有两条路：面向已发布镜像的一键安装（无需 clone 或装 Node），或从源码检出本地开发。许可证为 Apache-2.0。

**我的判断（未经实测）**：① 这是一个"**通用 Agent / Bot 平台**"而不是编码专用工具——卖点是把"持续在线、有记忆、有电脑、能协作的一群机器人"做成可自托管的一整套服务；② "可自选模型 + 可自选沙箱"是它的核心主张，等于把**模型提供方与执行环境都做成可替换项**；③ 关注度与项目年龄很不相称——仓库 2026-08-13 才创建，核验时约 3.5 个月，已有 9,907 Star、1,781 Fork、253 贡献者、28 个 Release，属于"高热度、仍在快速迭代"的项目；④ 仍是 v0.x（最新 `v0.16.0`），接口与结构可能变动。以上均为文档信息，我未部署、未运行。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [elie222/rakazo](https://github.com/elie222/rakazo) |
| 描述 | `Open-source Grok Bot alternative. Choose your own model and sandbox.` |
| 许可证 | **Apache-2.0**（`LICENSE`，9,717 B） |
| 主语言 | **TypeScript 95.8%**（shields.io `languages/top`，2026-11-27） |
| 技术栈 | 据 README"Stack"与 `package.json` 归纳：**TypeScript**；React 19 + Vite + Tailwind CSS；Electron 与 Expo；Hono 与 oRPC；PostgreSQL 与 Prisma；Better Auth；Graphile Worker；Pi；Docker / E2B / Daytona / CreateOS / Boat；Composio / Pipedream Connect / MCP / OpenAPI。monorepo 分层：`apps/`（web / api / worker / desktop / mobile / 官网）、`packages/`（domain / contracts / persistence / adapters / UI / 测试工具）、`infra/`（本地服务与电脑镜像）、`docs/` |
| 关注度 | **9,907 Star / 1,781 Fork / 40 关注**（ungh.cc，2026-11-27）/ **9.9k Star / 1.8k Fork**（shields.io） |
| 开放 Issue / 贡献者 | **206 开放 Issue**、**253 贡献者**（shields.io，2026-11-27） |
| 维护状态 | **2026-08-13 创建**；`pushedAt` 2026-11-27（ungh） |
| 默认分支 | `main` |
| 发行版 | **28 Release**（最新 `v0.16.0`） |
| 体积 | **6,504 文件**（ungh 文件清单，属下界） |

## 功能与形态

- **通用 Agent / Bot 平台**：每个机器人有自己的记忆、例行任务、应用与一台"电脑"（浏览器、终端、文件与完整桌面）；README 的 Team Computer 描述称可旁观它工作、接管登录后再交还。
- **多机器人协作与委派**：把机器人放进群并 @ 提及，它们会分工、互相检查、回报；另支持委派（delegation）与子代理（subagents）。
- **可自选模型（自带 Key）**：README 称"Any model, with your own keys"；本地开发也可设 `OPENROUTER_API_KEY`，或在引导时连接受支持的模型提供方。
- **可自选沙箱**：本机 Docker（默认开启）或云厂商 `e2b` / `novita` / `daytona` / `createos` / `boat` / `boxd` / `instabox` / `railway`（各需匹配的 API Key）；并提供"私有或共享的团队电脑"。
- **例行任务与触发**：routines 可按计划、来自邮件或来自 webhook 运行，并能查看每一次运行历史。
- **产物与分享**：机器人可构建看板与文档，支持全屏打开、分享链接并对其追问。
- **集成**：Gmail、Slack、GitHub、Notion、Linear 等数千应用，外加你自己的 MCP 服务器与 OpenAPI 工具（Composio / Pipedream Connect 为可选托管目录；本地 stdio MCP 默认关闭）。
- **多端同一服务端**：Web、桌面（Electron）、iPhone / iPad / Android（Expo）都连同一台 Rakazo 服务端；Web / 桌面 UI 支持 16 种语言（含简繁中文）。
- **部署形态**：一键安装已发布镜像（脚本下载 Compose 文件、用随机密钥创建 `.env` 并启动，默认端口 `127.0.0.1:5173`），或源码检出本地开发；另支持 Railway / Render 模板与自有服务器部署。

## 使用前需要注意

- **⚠️ 需自备模型 Key 与多项自托管密钥**：README 明示"用你自己的模型"——模型提供方不随项目附带，需要自己的 API Key（如 `OPENROUTER_API_KEY` 或在引导时连接受支持的提供方）。自托管还需自行生成并设置 `POSTGRES_PASSWORD`、`POSTGRES_APP_PASSWORD`、`BETTER_AUTH_SECRET`、`ENCRYPTION_KEY`、`SCREEN_PROXY_SECRET`，以及 Docker 沙箱专用的 `SANDBOX_SUPERVISOR_TOKEN`；一键安装脚本会代建带随机密钥的 `.env`（重跑会保留已有 `.env`）。可选付费数据服务（Treg）会按提供商成本 + 20% 计费到组织额度。
- **⚠️ 机器人会执行代码并操作电脑，隔离强度取决于所选沙箱**：核心卖点就是每个机器人有浏览器、终端、文件与完整桌面。本机 Docker 属容器级隔离；选云厂商（`e2b` / `railway` 等）则把执行放到第三方，Railway 文档还提到实时屏幕需要 `PRIVATE` 网络、并建议为沙箱单独开项目 / 环境。在把机器人接上真实账号与数据前，先按自己的信任模型确定隔离强度与最小授权。
- **⚠️ 仍是 v0.x、迭代快、Issue 池深**：最新为 `v0.16.0`，仓库 2026-08-13 才创建；206 个开放 Issue、253 贡献者、28 个 Release，属于"跑得快、问题池也深"的项目，接口与配置项可能变动，升级前看 Release Notes。
- **⚠️ 与 Grok Bot 等只是"替代品"定位**：README 自述是 Grok Bot 的开源 / 自托管替代，并同时列为 Meta Muse、OpenAI Dots、Instinct、OpenClaw、Hermes Agent、Claude Duet 的替代品——**与这些产品无官方关联**，比较结论以官方对比页为准。
- **⚠️ 可选组件与平台限制不少**：托管应用目录（Composio / Pipedream Connect）与付费数据服务均为可选；本地 stdio MCP 默认关闭，需 `MCP_STDIO_ENABLED=true` 并用 `MCP_STDIO_ALLOWED_COMMANDS` 列白名单。桌面端"在本机运行"的无 Docker 路径仅限 Apple 芯片 + macOS 26+ 且构建含 server bundle，其余平台仍走 Docker；Linux 桌面为 AppImage、需 FUSE 2；桌面端 Docker 路径只识别 `docker` CLI、不检测 Podman。
- **⚠️ 自托管不等于"完全本地"（推断，未实测）**：数据和状态跑在你自己的机器 / 服务器上，但推理会发给你自选的模型提供方，云端沙箱与托管集成 / 付费数据服务会把相应数据交给第三方。README 只强调"跑在你自己的机器上、用你自己的模型"，未给逐项数据流说明——隐私边界取决于你启用了哪些提供方。
- **⚠️ 未部署、未运行、未审计源码**：以上均为文档信息，功能、性能与安全边界均未验证。

## 什么时候会再看

- 想研究"把持续在线、有记忆、有电脑、能协作的一群 Agent 做成可自托管整套服务"的形态与模块划分时。
- 想参考"模型提供方与沙箱执行环境都做成可替换项（可自选模型 + 可自选沙箱）"的抽象与配置方式时。
- 想参考通用 Agent 平台的多端（Web / Electron / Expo）+ 与用户自带 Key 结合的工程组织时。
- 需要区分"自托管通用 Agent 平台"与"编码专用 Agent / 桌面客户端"的定位差异时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。

## 参考来源

- 仓库主页与 README（核验日期 2026-11-27）：https://github.com/elie222/rakazo
- 许可证文件：`LICENSE`（Apache-2.0 全文）
- 仓库元数据（Star / Fork / 关注 / 贡献者 / 开放 Issue / 创建与推送时间 / 默认分支 / Release 数 / 文件数）：https://ungh.cc/repos/elie222/rakazo 与 shields.io，2026-11-27

以上信息核验于 2026-11-27：阅读 `main` 分支 `README.md`（19,767 B）、`LICENSE`（Apache-2.0 全文，9,717 B）、`package.json`（3,423 B）、文件清单（6,504 项）与 ungh.cc / shields.io 元数据、Release 列表。**未 clone、未部署、未运行、未审计源码**；功能、性能、安全边界与"自托管 + 可自选模型与沙箱"的实际效果均未验证，README 的徽章 / 图片 / 相对链接已改写为纯文本或 https 绝对地址。
