# mailflare：面向专业人士与团队的自托管邮件服务

> 把 **Google Workspace 式的自定义域名邮箱、日历、网盘与预约**搬到自己基础设施上的开源方案：可在 **Cloudflare Workers** 或单个 **Docker 容器**里运行，收信依赖 **Cloudflare Email Routing**、发信依赖 **Resend / Amazon SES / Cloudflare 付费 Worker**，许可为 **AGPL-3.0**（强 copyleft，对外提供网络服务需开源改动版），官方另有付费云版 Mailflare Cloud。

- 状态：草稿
- 最近核验：2026-11-27（阅读 `main` 分支 `README.md` 与文件清单（2,178 项）、`LICENSE`（AGPL-3.0 全文）、`package.json`、ungh.cc / shields.io 元数据；**未 clone、未部署、未配置邮件、未运行**）
- 适用范围：需要自有域名并接入 Cloudflare（或改用 Docker 自托管）的个人 / 团队邮箱与协作套件；它是**联网的服务端应用**（Worker 或常驻容器 + 数据库 + 对象存储），不是本地小工具。

## 核心结论

**项目自述（事实）**：README 自述它是 **"A self-hosted alternative to Google Workspace"**（GitHub 描述为 `Email for professionals and teams`），用来自建**自定义域名邮箱、日历、网盘、预约**并内置 **AI Agent**。应用面（Apps）含 **Email**（自定义域名信箱，个人或共享，可控制访问；经 Cloudflare Email、Resend 或 Amazon SES 收发）、**Routing rules**（对来信存储 / 转发 / 拒收 / 分类，含针对订阅与推广的"一条规则"过滤）、**Calendar**（带时区的重复事件，参会人收邮件邀请）、**Booking**（分享公开链接让别人在你日历上预约空闲时段）、**Drive**（存储与分享文件）、**AI agents**（搜索邮件、起草回复、管理事件，并可通过 MCP 接入其它 AI 工具）。技术上：数据库默认 **Cloudflare D1**，也可切 PostgreSQL、MySQL、Turso / libSQL 或本地 SQLite 文件（设 `DATABASE_URL`）；文件存储支持 Cloudflare R2 / Backblaze B2 / AWS S3；托管为 **Cloudflare Workers 或单个 Docker 容器**；另有用户 / API Key / Webhook / 审计日志 / 备份等管理面；支持从 IMAP、Gmail Takeout、`.eml` / `.mbox` 及 Google 日历 / 通讯录 / 网盘导入。README 称支持 **34 种语言**（含简繁中文、日韩、多种印度与阿拉伯语系）。费用上，**收信免费**（Cloudflare Email Routing），发信可用 Resend 免费档（每月 3,000 封）或 Amazon SES，Cloudflare 自身发信需 **$5/月** 的付费 Worker 计划。

**我的判断（未经实测）**：它是近半年内起量很快的新项目（**2026-05-26 创建**，核验日已 **7,752 Star**），把邮箱、日历、网盘、预约与 Agent 打包进**一套代码、两种部署形态**（Workers 或 Docker），定位清楚。但我**未运行验证**，几点需自评：

1. **平台耦合深**：在 Cloudflare 路线上，收信、发信、数据库、队列与 Email Routing 都绑定 Cloudflare 账号；README 明确要求一个带较宽权限的 `CF_TOKEN`（账户级 DNS、Email Routing、Email Sending 编辑；Zone 级 DNS、Email Routing Rules、Zone Settings 编辑），**权限面偏大**，需自行权衡。
2. **投递能力外包给第三方**：其"高送达率"主要由 Resend / SES / Cloudflare 提供，**邮件投递率、反垃圾、DMARC / MTA-STS 等仍是要长期运维的重活**（仓库 `docs/` 下有 `deliverability.md`、`spam-protection.md`、`dmarc-reports.md`、`mta-sts.md` 等文件，说明这些都在项目责任范围内）。
3. **AGPL-3.0 决定了商用边界**：二次改造后**作为网络服务对外提供需向使用者提供源码**，商业化前须评估。
4. 热度高但**尚无 release 数据可核**（ungh `/releases` 请求失败），实际生产成熟度、升级与迁移策略**均未核实**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [hieunc229/mailflare](https://github.com/hieunc229/mailflare) |
| 描述 | `Email for professionals and teams` |
| 许可证 | **AGPL-3.0**（`LICENSE`，34,488 B）；`package.json` 的 `license` 字段写作 `SEE LICENSE IN LICENSE` |
| 主语言 | **TypeScript 69.2%**（shields.io `languages/top`，2026-11-27） |
| 技术栈 | 据 README / `package.json` 归纳：**Cloudflare Workers**（`wrangler`、`@cloudflare/vite-plugin`）或 **Docker 单容器**；前端/SSR 为 **Next.js 16 + React 19**（自研 `vinext` 运行时）；ORM 为 **Drizzle**（`drizzle-orm` + `drizzle-kit`，含 `drizzle.config.ts` / `.pg.ts` / `.mysql.ts` 与多方言迁移）；数据库驱动覆盖 `better-sqlite3`、`pg` / `postgres`、`mysql2`、`@libsql/client`；邮件相关 `mailauth`、`nodemailer`、`smtp-server`、`postal-mime`、`mimetext`；AI 侧 `ai` + `@ai-sdk/*` + `@modelcontextprotocol/server`；登录用 `@simplewebauthn/*`（passkey）；另有 `@cloudflare/vite-plugin`、`@electric-SQL/pglite` 等 |
| 关注度 | **7,752 Star / 1,386 Fork / 12 关注**（ungh.cc，2026-11-27）/ **7.8k Star / 1.4k Fork**（shields.io） |
| 开放 Issue / 贡献者 | **21 开放 Issue**、**56 贡献者**（shields.io，2026-11-27） |
| 维护状态 | **2026-05-26 创建**；`pushedAt` 2026-11-26（ungh） |
| 默认分支 | `main` |
| 发行版 | **未核实**（ungh `/releases` 请求失败） |
| 体积 | **2,178 文件**（ungh 文件清单，属下界） |

## 功能与形态

- **一键应用（Apps，README 自述）**：**Email**（自定义域名信箱，个人或共享，经 Cloudflare Email / Resend / Amazon SES 收发）、**Routing rules**（来信存储 / 转发 / 拒收 / 分类，含订阅与推广的单条过滤规则）、**Calendar**（带时区的重复事件，参会人收邮件邀请）、**Booking**（公开链接预约空闲时段）、**Drive**（文件存储与分享）、**AI agents**（搜邮件、起草回复、管事件，可经 MCP 对接其它 AI 工具）。
- **可换的基础设施**：数据库默认 **Cloudflare D1**，可切 **PostgreSQL / MySQL / Turso(libSQL) / 本地 SQLite**（设 `DATABASE_URL`），README 点名兼容 Supabase / Neon / PlanetScale / TiDB；文件存储支持 **Cloudflare R2 / Backblaze B2 / AWS S3**；托管为 **Cloudflare Workers 或单 Docker 容器**。
- **管理面**：用户、API Key、Webhook、审计日志与备份。
- **导入迁移**：从 IMAP、Gmail Takeout、`.eml` / `.mbox` 文件，以及 Google 日历事件、通讯录、网盘文件（Takeout）导入。
- **多语言**：README 称支持 **34 种语言**（含简繁中文、日韩、越南、泰、印尼 / 马来、多种印度语系，及阿拉伯语 / 乌尔都语 / 波斯语等 RTL 语言）。
- **部署形态（README 自述）**：
  - **Cloudflare 一键**：点 "Deploy to Cloudflare" 按钮，**应用名必须保持 `mailflare`**，否则会出问题；随后访问 `/setup` 建管理员账号、连域名。
  - **Docker 自托管**：`cp .env.docker.example .env.docker` 后 `docker compose up -d --build`（运行在任意服务器上，用 SQLite 与本地文件）；也可跳过构建直接跑预构建镜像（`docker-compose.image.yml`）。
  - **给 AI Agent 装**：README 提供一段提示词，让具备终端权限的 Agent（Claude Code、Codex、Cursor 等）按 `README.md`、`docs/deployment.md`、`wrangler.jsonc` 完成部署。
- **成本（README 自述）**：收信免费（Cloudflare Email Routing）；发信用 Resend 免费档（每月 3,000 封）或 Amazon SES；Cloudflare 自身发信需 $5/月付费 Worker 计划。新 SES 账号处于 sandbox，需申请生产权限。官方另有付费云版 **Mailflare Cloud**（README 称起价 $4）。

## 使用前需要注意

- **⚠️ AGPL-3.0 强 copyleft**：改造后对外提供网络服务需开源修改版。二次开发 / 商用前务必读 `LICENSE`（AGPL-3.0 全文），本笔记不构成法律意见。
- **⚠️ 需要自有域名与 DNS 控制权，且权限面偏大**：收信走 Cloudflare Email Routing，须把域名接入 Cloudflare 账号；README 要求配置 `CF_TOKEN`，权限含**账户级 Email Sending / DNS Settings / Email Routing Addresses 编辑**与 **Zone 级 DNS / Email Routing Rules / Zone Settings 编辑**——**授予前请自行确认最小权限与实际需要**。
- **⚠️ 收发的可达性依赖第三方**：收信依赖 Cloudflare（免费）；发信依赖 Resend / SES / Cloudflare 付费 Worker，**免费额度有限、SES 默认在 sandbox**，投递率与配额受第三方条款影响（价格与政策以各家官方为准）。
- **⚠️ 邮件是长期运维重活**：投递率、反垃圾、DMARC / MTA-STS、备份与升级都归部署者（仓库 `docs/` 下有 `deliverability.md`、`spam-protection.md`、`dmarc-reports.md`、`mta-sts.md`、`security.md`、`self-hosting.md` 等）。
- **⚠️ Cloudflare 路线平台耦合**：选 Workers 部署时，数据库 / 存储 / 队列 / Email Routing 都绑定 Cloudflare；改用 Docker 则退化为 SQLite + 本地文件，两套形态的能力与运维成本不同。
- **⚠️ 发行版与成熟度未核实**：ungh `/releases` 请求失败，**无 release 数据可核**；文件数（2,178）为下界，版本号（`package.json` 为 `0.5.5`）与 `private: true` 说明其并非以 npm 包发布。
- **⚠️ 我未做任何运行验证**：**未 clone、未部署、未配置任何域名 / 邮件、未运行、未审计源码**；上述功能、部署命令、权限与费用均**来自 README、`LICENSE`、`package.json` 与文件清单自述**。

## 什么时候会再看

- 需要**自托管的自定义域名邮箱 / Google Workspace 替代**，且愿意把域名托管在 Cloudflare 或改用 Docker 时。
- 想参考**"同一套代码同时支持 Cloudflare Workers 与 Docker 单容器"**的自托管架构（数据库 / 存储 / 队列抽象）。
- 想对照它把**邮箱 + 日历 + 网盘 + 预约 + MCP Agent** 打包成一体的产品形态。
- 评估**许可证边界（AGPL-3.0）与第三方依赖（Resend / SES / Cloudflare）对商用与投递率的影响**时。
- 想对比不同**自托管服务**在许可策略、部署形态与运维成本上的取舍时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同为 mailflare 生态，一个是服务、一个是客户端**：[mailflare-macos：自托管邮件服务 mailflare 的 macOS 客户端](mailflare-macos-自托管邮件服务mailflare的macOS客户端.md)——那是 mailflare 的 **macOS 原生客户端**（邮件存本地、可离线，需连服务端或第三方邮箱）；本篇是 mailflare **服务端本体**（面向团队的自托管邮件服务，跑在 Cloudflare 上）。可对照"服务"与"客户端"两层，用客户端前必须先有服务端或邮箱账号。

## 参考来源

- 仓库主页与 README（核验日期 2026-11-27）：https://github.com/hieunc229/mailflare
- 许可证文件：`LICENSE`（AGPL-3.0 全文）
- 仓库元数据（Star / Fork / 关注 / 贡献者 / 开放 Issue / 创建与推送时间 / 默认分支 / 文件数）：https://ungh.cc/repos/hieunc229/mailflare 与 shields.io，2026-11-27

以上信息核验于 2026-11-27：Star 数与仓库内容可能变化。**未 clone、未部署、未配置任何域名 / 邮件、未运行、未审计源码**；功能、部署命令、权限与费用均来自 README、`LICENSE`、`package.json` 与文件清单自述；**发行版数量未核实**，`docs/` 下各文档的实际内容亦未逐一阅读。
