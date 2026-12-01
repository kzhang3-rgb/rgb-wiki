# edgeever：可在 Cloudflare 免费托管或 Docker 自托管的 AI 原生笔记应用

> 一句话值得记住的取舍：**EdgeEver 想同时满足"印象笔记式的无感多端同步"与"Obsidian 式的数据自持"**——保留经典**三栏工作区**（目录树 · 笔记列表 · 编辑区），但整栈开源、**整套服务可零成本自托管**（Cloudflare 免费配额内的 Serverless，或同一套代码用 Docker 跑在 VPS / NAS）；笔记形态很"重"，除普通文本外还内置**多维表格、思维导图、Mermaid 图表、画布海报**，并带**网页剪藏（20+ 平台适配）与原生 MCP / ACP** 供 AI Agent 读写知识库。**AGPL-3.0（强 copyleft，注意传染性）**。

- 状态：草稿
- 最近核验：2026-11-30（阅读 `main` 分支 `README.zh-CN.md`（约 220+ 行）、`LICENSE`、文件清单（3,463 项）、Release 列表与 ungh / shields 元数据；**未 clone、未部署、未注册实例、未使用任何客户端**）
- 适用范围：想找"**数据自持 + 多端同步**"的笔记 / 个人知识库的人；想评估"**一套代码同时支持 Cloudflare Serverless 与 Docker 自托管**"这种架构的人；想给知识库接 **MCP / AI Agent** 的人。

## 核心结论

**事实：它是什么、对标谁。** (`tianma-if/edgeever`) README 自述"**AI 原生笔记应用与印象笔记 / Obsidian 替代方案**"，卖点是"**支持全平台瞬时同步、多形态富笔记（多维表格、思维导图、图表、海报）、网页剪藏与原生 MCP，Cloudflare 100% 免费托管或 Docker 自托管**"。README 明确列出它对**印象笔记 / Obsidian / Joplin / Memos·Flomo / 思源笔记**的取舍分析（如 Obsidian "核心闭源、官方同步订阅收费、第三方同步繁琐、移动端后台受限、缺少完整 Web 端"），并把自己定位为"**整栈开源 + 真正无感低延迟多端同步 + 全部服务可免费自托管 + 保留经典三栏布局**"的填空者。

**事实：技术上是"多端多包 monorepo"，且含一个 Rust 桌面 sidecar。** 文件清单顶层：**`apps/` 2,130**（`apps/web` 1,018、`apps/api` 220、`apps/extension` 197、`apps/site` 189、`apps/mobile` 188、`apps/desktop` 175、`apps/ios` 143）、`packages/` 460、`docs/` 372、`tests/` 177、`scripts/` 136、`migrations/` 107（**D1 / SQLite 迁移**）、`.github/` 30、`crates/` 10。`crates/desktop-sidecar/` 是一个 **Rust 侧车进程**（含 `catalog.rs` / `database.rs` / `memo.rs` / `note_summary.rs` / `rpc.rs` / `sync.rs`），配合 `.cargo/config.toml`。README 的开发者快速开始用 **`bun install`**。

**事实：部署与同步底座是"双形态同源"。** README 给出三条部署路径：**① 交给 AI Agent 在线部署 Cloudflare（推荐）**——Fork → 建 **D1 `edgeever` + R2 `edgeever-resources`** → 占位 Worker → 设置 Secret `EDGE_EVER_AUTH_PASSWORD`（建议 ≥32 字符，管理员用户名默认 `admin`）→ 连接 Fork 的 `main` → 配置构建 API Token（需 D1 读写权限）→ 跑 Actions 工作流；**② 网页端 7 步手动部署 Cloudflare**；**③ VPS / NAS 用 Docker**（README 称 **Docker 与 Cloudflare 共用同一套前端、API 路由、业务服务、鉴权、MCP 实现与 migration**，容器用 **SQLite**，支持本地文件或 S3 兼容存储，提供 `amd64` / `arm64` 镜像，一键脚本 `curl -fsSL https://edgeever.org/install.sh | bash`）。

**事实：功能面很宽。** README 的"核心功能与场景矩阵"覆盖：**写作 / 整理 / 检索**（富文本与 Markdown 双模、笔记模板、公式、版本历史、多层级目录、毫秒级全文检索、多窗口与最大 1 GiB 附件分片上传）、**多形态富笔记**（AI 多维表格 + 公开表单、思维导图 / Mermaid、智能信息图、画布海报）、**采集与迁移**（浏览器剪藏适配 X / 小红书 / 知乎 / Reddit / GitHub / Bilibili / YouTube 等 20+ 平台、微信聊天归档、原生迁入印象笔记 / Obsidian / Notion / 思源 / flomo / Joplin / Markdown）、**发布分发**（整本笔记本发布为静态站点、单篇外链分享、带排版复制、长图 / MD / HTML / PDF 导出）、**AI 与 Agent**（伴随式 AI + BYOK，原生 **Remote MCP + ACP**，可唤起 Codex / Claude Code / Antigravity / CodeBuddy / WorkBuddy；音视频转写）、**插件与主题生态**（`@edgeever/plugin-api`）、**多端同步与自托管底座**（Web / macOS / Windows / Linux / iOS / Android，无设备数限制）。

**判断：它的差异化真正落在"部署形态"与"数据归属"，而不是"又一个 Markdown 编辑器"。** 同类开源笔记不少，但**同一套代码既能当 Cloudflare Serverless（零服务器成本）又能 Docker 自托管**、且**把 MCP / ACP 做进核心**的并不多。代价是**架构复杂度高、迁移与多端一致性维护成本大**（`migrations/` 107 个文件、7 个 apps 子包 + Rust sidecar）。**判断：适合"能接受自己运维（或 Cloudflare 平台绑定）"的人；纯小白想要开箱即用，Cloudflare 路线需先过 D1 / R2 / Worker / Actions 一串配置。**

**判断：AGPL-3.0 是选型时的硬约束。** 项目用 **AGPL-3.0**——若你基于它做**对外提供网络服务**的二次开发 / 托管，**需按 AGPL 向使用者提供对应源码**。这决定了它更适合**个人自用 / 愿意开源回馈**的场景，而非闭源商业托管。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [tianma-if/edgeever](https://github.com/tianma-if/edgeever) |
| 描述（ungh） | AI-native note-taking app & Evernote/Obsidian alternative. Instant all-platform sync, rich notes (tables, mind maps, diagrams, posters), web clipper & MCP. 100% free on Cloudflare or Docker. |
| 许可证 | **AGPL-3.0**（`LICENSE` 为 GNU AGPL v3 全文；**强 copyleft，网络服务场景注意传染性**） |
| 主语言 | shields `languages/top` 显示 **TypeScript**（`name` 即语言名）；另含 **Rust**（`crates/desktop-sidecar`） |
| 关注度 | ungh **3,799 Star / 1,937 Fork / 7 关注**（2026-11-30；**Fork 数接近 Star 一半，口径值得留意**）；shields 同期 **3.8k Star / 1.9k Fork**、**25 贡献者、77 open Issue** |
| 创建 / 最近推送 | **2026-06-26 创建**；`pushedAt` **2026-11-29**、`updatedAt` 2026-11-29；shields `last-commit` "yesterday"、`created-at` "june" |
| 默认分支 | **`main`** |
| Release | **≥30 个**（ungh `releases` **返回上限约 30 条，实际更多**，此处为下界）；最新 `v2.35.0`（2026-11-29），此前 11-28 `v2.34.1`、11-27 `v2.34.0`——**发布节奏很密（近乎日更）** |
| 文件数 | **3,463**（ungh 清单；`apps/` 2,130、`packages/` 460、`docs/` 372、`migrations/` 107） |
| 客户端形态 | Web · macOS · Windows · Linux（AppImage 预览版）· iOS · Android（Google Play）· 浏览器剪藏插件（Chrome / Edge / Firefox） |
| 部署形态 | Cloudflare（D1 + R2 + Workers）零服务器；或 Docker（SQLite + 本地 / S3 存储，`amd64` / `arm64`） |
| 在线入口 | 官网 <https://edgeever.org/> · Demo <https://demo.edgeever.org> |

## 功能与形态

- **三栏工作区 + 双模编辑器**：目录树 · 笔记列表 · 编辑区；富文本与 Markdown 瞬时切换，含模板库、公式、代码高亮、大纲折叠、版本历史、多层级目录、标签、拖拽排序、毫秒级全文搜索。
- **多形态富笔记**：**AI 多维表格**（多视图 / 筛选 / 排序，可发布免登录收集表单）、**思维导图与 Mermaid 图表**（流程图 / 时序图 / 架构图）、**智能信息图**、**原生画布海报**。
- **采集与迁移**：浏览器剪藏（正文提取 / 划选 / 框选，适配 20+ 平台）、移动端分享转存、微信聊天记录一键归档、**原生迁入印象笔记 / Obsidian / Notion / 思源 / flomo / Joplin / Markdown 目录**。
- **发布与分发**：整本笔记本发布为独立静态站点（可密码保护）、单篇外链分享（短链 / 密码 / 有效期 / 阅读统计）、带排版复制到公众号 / 知乎等、长图与 MD / HTML / PDF 导出。
- **AI 与 Agent 协同**：伴随式 AI（BYOK，兼容 OpenAI / Anthropic / Gemini 协议）；**原生 Remote MCP**（可按笔记本精细化授权读写）与 **桌面端 ACP**（唤起 Codex / Claude Code / Antigravity / CodeBuddy / WorkBuddy）。
- **插件与主题**：`@edgeever/plugin-api` 开放笔记 / 模板 / 附件 / 编辑器 / 内嵌块 / 面板 / 命令 / AI 调用等能力；声明式 JSON 主题包。
- **同步与底座**：多端瞬时同步（离线优先，基于 SQLite + 无损 ZIP 导入导出）；Cloudflare 免费配额（README 称约 15 万条短笔记 + 5 万张图片）或 Docker 自托管；支持 S3 兼容 OSS、PicGo / PicList、CloudFlare ImgBed 图床；桌面端定时备份 + WebDAV 异地副本 + 可选加密归档。

## 使用前需要注意

- **⚠️ 许可为 AGPL-3.0，网络服务场景有强传染性。** 基于它**对外提供网络服务**的二次开发 / 托管**须按 AGPL 向使用者提供对应源码**；商用 / 闭源托管前须逐条读 `LICENSE`。
- **⚠️ Cloudflare 路线有一串前置配置与平台绑定。** 需建 **D1 + R2**（R2 需开通订阅并绑付款方式，Cloudflare 支持银联 / Visa / Mastercard / PayPal 等）、占位 Worker、设置 `EDGE_EVER_AUTH_PASSWORD`（**建议 ≥32 字符**，默认管理员名 `admin`）、配置构建 API Token 与 Actions 工作流；**实例部署后默认 `*.workers.dev` 域名，README 建议绑自定义域名以保国内直连稳定性**。
- **⚠️ 默认凭据面要立即处理。** 管理员密码通过 Secret 注入；README 强调密码建议至少 32 字符——**若沿用弱密码 / 暴露默认管理员入口，等于把整个知识库暴露在公网**。另有 TOTP 2FA、登录限流、单实例多账号隔离等机制，但**是否启用取决于部署者**。
- **⚠️ 数据会进第三方（Cloudflare 或你的 Docker / NAS）。** Serverless 路线意味着**笔记与附件（D1 / R2）托管在 Cloudflare**；对隐私敏感的场景应走 Docker 自托管并自行配置备份。插件 / 第三方图床会把**图片**送到你指定的服务。
- **⚠️ 发布节奏极密、版本号已到 2.x，仍可能变动。** **2026-06-26 创建**，核验时约 5 个月即发布到 `v2.35.0`（近乎日更）。**高频迭代通常意味着功能活跃，但也可能带来行为与数据结构变动**；升级前留意 release note 与迁移。
- **⚠️ 关注度口径需留意。** ungh 显示 **1,937 Fork**（接近 1.8k Star 的一半）、**watchers 仅 7**，shields 为 **25 贡献者 / 77 open Issue**——**高 Fork 可能部分来自"Fork 后自部署"的用法**，与"社区贡献热"不是同一回事。
- **⚠️ 本笔记仅阅读 README / LICENSE / 文件清单 / Release 与元数据；未 clone、未部署 D1 / R2 / Worker、未跑 Docker、未注册实例、未使用任何客户端。**

## 什么时候会再看

- 想找"**数据自持 + 多端同步**"的笔记 / 个人知识库、并在**印象笔记 / Obsidian / Joplin / 思源**之间权衡时。
- 想研究「**同一套代码同时支持 Cloudflare Serverless 与 Docker 自托管**」这种"零服务器成本 vs 自持"的架构取舍时。
- 想给个人知识库接 **MCP / ACP**，让 Claude Code / Codex 等 Agent 在授权范围内读写笔记时。
- 想对照"**桌面本地应用**"与"**自托管服务**"两条知识库路线时（见下"相关笔记"）。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同为"数据自持的个人知识库"，形态相反**：[nowen-note：开源自托管的笔记与知识库](nowen-note-开源自托管的笔记与知识库.md)——那是**开源自托管的笔记与知识库服务**；本篇同样是自托管服务，但**多了一层"Cloudflare Serverless 可零服务器运行"**，并内置更重的富笔记与 MCP。可对照"**纯自托管服务**"与"**Serverless / Docker 双形态**"。
- **同为"个人知识库"取向，部署与数据归属不同**：[llm_wiki：会自己长大的个人知识库桌面应用](llm_wiki-会自己长大的个人知识库桌面应用.md)——那是**桌面本地应用**（数据在本机、可带 AI）；本篇是**服务端自托管**（数据在你的 Cloudflare / VPS / NAS）。可对照"**桌面本地**"与"**自托管服务**"两条数据自持路径。
- **同属"笔记 / 知识库"生态，但形态不同**：[fileclass：给 Obsidian 笔记加类型化属性的插件](fileclass-给Obsidian笔记加类型化属性的插件.md)——那是**寄生在 Obsidian 上的 frontmatter 属性插件**；本篇是**独立自托管知识库**（自带多维表格 / 画布等富笔记形态）。可对照"**给现有 Obsidian 加能力**"与"**整体替换为独立应用**"两种做法。

## 参考来源

- 项目仓库与 README：<https://github.com/tianma-if/edgeever>（中文版 `README.zh-CN.md`）
- 许可证：`LICENSE`（GNU AGPL v3 全文）
- 部署文档：`docs/deploy-cloudflare-button.zh-CN.md`、`docs/agent-deploy-cloudflare.zh-CN.md`、`docs/deploy-docker.zh-CN.md`、`docs/self-hosting-architecture.zh-CN.md`
- 其它文档：`docs/note-migration-guide.md`、`docs/mcp-guide.zh-CN.md`、`docs/plugin-development.zh-CN.md`
- 在线入口：官网 <https://edgeever.org/> · Demo <https://demo.edgeever.org>
- 元数据与徽章：ungh（<https://ungh.cc/repos/tianma-if/edgeever>）与 shields.io，核验于 2026-11-30

以上信息核验于 2026-11-30（仅阅读 `main` 分支 `README.zh-CN.md`、`LICENSE`、文件清单（3,463 项）、Release 列表与 ungh / shields 元数据；**未 clone、未部署 D1 / R2 / Worker、未跑 Docker、未注册实例、未使用任何客户端、未复现任何功能**）。
