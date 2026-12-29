# nowen-note：开源自托管的笔记与知识库

> 记录这个自托管笔记 / 知识库（富文本 + Markdown 双编辑器、AI RAG、任务、多端 + Docker 部署）；也记下三个使用前要点：**GPL-3.0**、**Docker 默认管理员口令为 `admin` / `admin123`（须立即改）**、以及**macOS / Windows 安装包未签名或未公证**。

- 状态：草稿
- 最近核验：2026-11-24（阅读 `main` 分支 `README.md`、根 `LICENSE`（GPLv3 全文 35,149 字节）、文件清单（4,855 项）与顶层结构（`docker-compose*.yml`、`.env.example`、`docs/`、`.agents/`、`frontend/`、`backend/`、`electron/`、`packages/`）、ungh.cc / shields.io 元数据、Release 列表；**未 clone、未 `docker compose up`、未安装客户端、未连接任何 AI 服务商**）
- 适用范围：**Web / Docker（推荐）/ NAS（绿联 UGOS、飞牛 fnOS）**；桌面 **Electron（Windows / macOS / Linux）**；移动 **Android（正式维护）、iOS / HarmonyOS（工程/有限）**。本地开发需 **Node.js 24.22.1+（24.x LTS）**

## 核心结论

**项目自述（事实）**：描述为 `开源自托管笔记与私有知识库，支持 Markdown/富文本、AI 写作、思维导图、任务管理、全文搜索、多级笔记本和 Docker 一键部署。` README 自述定位为"**由你掌控数据、可长期运行在 NAS / 服务器上，并通过 Web / 桌面 / 移动端随时访问的个人与团队知识基础设施**"。

**五个最该记住的点：**

1. **自托管 + Docker 一键部署**：默认 `docker compose up -d`，打开 `http://<服务器IP>:3001`；持久化根目录是容器内 **`/app/data`**（含 `nowen-note.db`、`attachments/`、`backups/`、`.jwt_secret`），**默认数据库为 SQLite**（PostgreSQL 适配仍在验证中）。
2. **"一棵树管理全部内容"**：文件夹 + 富文本 + Markdown 文档统一在知识树里；编辑器基于 **Tiptap 3 + CodeMirror 6**，支持互转、KaTeX、Mermaid、Callout、批注、版本历史等。
3. **AI 走 RAG，"不是每次全量发笔记"**：提供 **知识库模式 / 当前笔记模式 / 选中文本模式**，本地索引先检索再发片段；可接 **OpenAI 兼容、通义千问、Gemini、DeepSeek、豆包与 Ollama**，用 Ollama 等本地模型可让内容留在自设备 / 服务器。
4. **不只笔记**：任务（树 / 看板 / 甘特图 / 提醒 / 重复规则）、每日记录、协作（Yjs + WebSocket 实时协作、目录级 ACL）、导入导出（Markdown / Word / 网页 / 微信公众号 / 思源 / Obsidian / Logseq 等）、备份（ZIP、邮件、WebDAV）、开放能力（OpenAPI 3.0、TypeScript SDK、CLI、MCP Server、Webhook）。
5. **多端与 NAS**：Web、Electron 桌面、Android、iOS 工程、HarmonyOS 工程；支持绿联 NAS（`.upk`）与飞牛 NAS（`.fpk`），客户端可经局域网 / 公网域名远程连接登录。

**我的判断（未经实测）**：这是"**自托管知识基础设施**"里功能覆盖相当广的一个实现，把"**数据自持 + 多端 + AI RAG + 任务协作**"都收进一套系统，方向上补齐了纯 SaaS 笔记的短板。需注意三点：**默认口令 `admin` / `admin123` 是首要安全项**（公网部署尤其危险）；**README 明示 macOS 包未做 Apple 公证、Windows 直接下载的 EXE 未签名**；**授权是 GPL-3.0（强 copyleft）**，自建自用无碍，二次分发 / 商用需看条款。另外项目**迭代很快**（≥30 个 Release、最新 `v1.6.1`），**功能和安装包变动频繁**，且**Docker 镜像回滚不会还原数据库**。所有功能与描述**均照录 README，我未 clone、未运行、未部署**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [cropflre/nowen-note](https://github.com/cropflre/nowen-note) |
| 描述 | `开源自托管笔记与私有知识库，支持 Markdown/富文本、AI 写作、思维导图、任务管理、全文搜索、多级笔记本和 Docker 一键部署。` |
| 官网 / 在线体验 | <https://nowen.cn/>（官网）；<http://note.nowen.cn/>（演示账号 `demo` / `demo123456`，数据可能定期重置） |
| 许可证 | **GPL-3.0**（根 `LICENSE`，GPLv3 全文 35,149 字节） |
| 主语言 | **TypeScript 92.0%**（shields.io `languages/top`，2026-11-24）；文件构成 4,855 项中 `.ts` 2,467、`.tsx` 599、`.md` 440、`.json` 230、`.yml` 143、`.png` 150 |
| 技术栈 | 前端 **React 19 + Vite 5 + Tailwind + Tiptap 3 + CodeMirror 6 + Yjs + IndexedDB** · 后端 **Node.js 24 LTS + Hono 4 + WebSocket + better-sqlite3（FTS5 / sqlite-vec）+ sharp** · 桌面 **Electron 43 + electron-builder + electron-updater** · 移动 **Capacitor 8（Android / iOS）/ ArkTS + ArkWeb（HarmonyOS）** · 附件 **本地 / S3 / Cloudflare R2 / MinIO** |
| 关注度 | **625 Star / 98 Fork / 1 关注**（ungh.cc，2026-11-24）；shields 报 **633 Star / 100 Fork**（两源差异，分别照录） |
| 开放 Issue / 贡献者 | **35 开放 Issue**、**7 贡献者**（shields.io，2026-11-24） |
| 维护状态 | **2026-02-12 创建**；`pushedAt` 2026-11-19、`updatedAt` 2026-11-18（ungh）；`last-commit` 徽章 "today" |
| 默认分支 | `main` |
| 发行版 | **≥30 Release**（达 ungh 30 条上限，属实为下界；最新 **`v1.6.1`**，2026-11-23；`v1.6.0` 2026-11-21、`v1.5.5` 2026-11-09、`v1.5.4` 2026-11-02 …） |
| 体积 | **4,855 文件**（ungh 文件清单，属下界）。顶层含 `README.md` / `README.en.md` / `CHANGELOG.md`、`AGENTS.md`、`.agents/`（Agent Skills）、`.claude/`、`docker-compose*.yml`、`Dockerfile`、`.env.example`、`frontend/`、`backend/`、`electron/`、`packages/`、`nowen-harmony/`、`docs/`、`scripts/` |

## 使用前需要注意

- **⚠️ 默认管理员口令是 `admin` / `admin123`**：README 明确"**首次登录后请立即修改默认密码**"；公网部署若沿用默认口令风险极高，务必先改口令并配置 HTTPS、备份、公开访问地址与 CORS。
- **⚠️ 安装包未签名 / 未公证**：README 明示 "**GitHub 发布的 macOS 安装包未做 Apple Developer ID 签名或公证，Windows 直接下载的 EXE 未签名**"；macOS 首次打开可能需 `xattr` 解除隔离。**下载前请确认来源与完整性**。
- **⚠️ 授权为 GPL-3.0（强 copyleft）**：可自由自建自用，但**分发衍生作品须同样以 GPLv3 开源**；闭源商用需另做评估。
- **⚠️ 在线 AI 会把文本发给服务商**：README 说明用在线 Embedding 或在线大模型时，**建索引或问答所需的相关文本会发送给你自行配置的服务商**；敏感信息（身份证、密码、API Key、助记词）README 本身也建议不要明文存放。
- **⚠️ 升级 / 回滚风险**：README 多次强调"**升级前先完成完整备份**"，且"**回滚程序或 Docker 镜像不会回滚持久化数据库**"；数据库与附件必须持久化并独立备份。
- **⚠️ 快速迭代 + 部分能力仍在验证**：项目迭代很快（≥30 Release）；README "当前边界"自述 **PostgreSQL 尚未开放正式切换**、**格式互转复杂内容可能需人工检查**、**Docker 在线升级仅支持官方 Compose 受管部署**；另有 `.agents/` / `.claude/` 的 Agent Skills，反映其**使用 AI 编码工具辅助开发**。

## 什么时候会再看

- 想给个人 / 团队搭一套"**数据自持的自托管知识库（笔记 + 任务 + AI 问答）**"，部署到 NAS 或服务器时
- 想参考"**Hono + SQLite(FTS5/sqlite-vec) + Yjs 实时协作 + Electron/Capacitor 多端**"的全栈工程组织时
- 想对照其他"笔记 / 知识库"工具时（见"相关笔记"）

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [ai-image-manager](ai-image-manager-本地优先的AI照片管理器.md)：都在讲"**数据留在自己手里**"——本篇是"服务端自托管"，那篇是"桌面端本地优先"，可对照两条数据自持路径与各自的 AI 边界。
- [RetroArch](RetroArch-跨平台模拟器前端.md)：同为 **GPL-3.0 项目**——可对照 GPLv3 强 copyleft 在"可执行大项目"与"自托管服务"上的应用差异。
- [llm_wiki](llm_wiki-会自己长大的个人知识库桌面应用.md)：同为"**个人知识库**"取向，可对照"桌面本地应用"与"自托管服务"在数据归属与部署上的取舍。

- **同属“笔记 / 知识库”生态，但形态不同**：[fileclass](fileclass-给Obsidian笔记加类型化属性的插件.md)——那是给 Obsidian frontmatter 加类型化 schema 与引导输入校验的插件；本篇是开源自托管的笔记与知识库服务。可对照“寄生在 Obsidian 上的属性插件”与“独立自托管知识库”两种做法。
- **同为“开源自托管的笔记 / 知识库服务”，覆盖面不同**：[edgeever](edgeever-AI原生笔记与Obsidian替代方案.md)——那篇同样**整栈开源、可自托管**，但覆盖面更广（**同一套代码支持 Cloudflare Serverless 与 Docker**、多端同步、浏览器剪藏、原生 MCP / ACP，AGPL-3.0）；本篇更聚焦笔记与知识库本身。可对照两者在“**自托管形态**”与“**许可证（AGPL 强 copyleft）**”上的取舍。
- **同为笔记管理，形态相反**：[minidoc：终端里的本地信息管理 TUI](minidoc-终端里的本地信息管理TUI.md)——那是单用户、纯终端、数据只存 `~/.minidoc` 的 2020 年 Go TUI 小工具；本篇是 Web / Docker 自托管、多端的知识库服务。可对照“单机终端工具”与“自托管服务”。

## 参考来源

- GitHub 仓库：<https://github.com/cropflre/nowen-note>
- README：<https://github.com/cropflre/nowen-note/blob/main/README.md>
- 最新 Release：<https://github.com/cropflre/nowen-note/releases/tag/v1.6.1>
- 官网 / 下载中心：<https://nowen.cn/>（`#/note/download`）
- 元数据来源：ungh.cc（`repos` / `releases` / `files`）与 shields.io 徽章，均于 2026-11-24 核验
