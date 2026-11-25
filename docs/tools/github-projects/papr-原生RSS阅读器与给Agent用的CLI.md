# papr：原生 RSS 阅读器与给 Agent 用的 CLI

> 记录它"**一套本地数据库、两个前端**"的做法——桌面 RSS 阅读器 + 面向 Agent 的命令行 `papr`，也记下三个使用前要点：**AI 功能需自备 API Key**、**Windows / Linux 安装包签名情况未核验**、以及**最近一次 push 距今约两个月**。

- 状态：草稿
- 最近核验：2026-11-24（阅读 `main` 分支 `README.md`、根 `LICENSE`（MIT 全文 1,064 字节）、文件清单（188 项）与顶层文件、Release 列表、ungh.cc / shields.io 元数据；**未 clone、未安装、未运行、未订阅任何 feed、未接入任何模型**）
- 适用范围：**桌面端**（macOS / Windows / Linux，Tauri 应用）与**命令行** `papr`（给 Agent 在 shell 里驱动）；AI 摘要等功能需**自备模型 API Key**

## 核心结论

**项目自述（事实）**：描述为 `A fast, native RSS reader — plus an agent-facing CLI so your AI agent can read, search and triage your feeds from the shell.` 一句话——**一个本地优先的原生 RSS 阅读器，外加一个专给 Agent 用的命令行前端**。

**四个最该记住的点：**

1. **"两个前端、一个数据库"**：桌面阅读器与 CLI 都通过共享的 **`papr-core` crate** 读**同一个本地数据库**，README 强调两者"**永不漂移**"（app 与 CLI 不会各读一份）。
2. **CLI 是给 Agent 设计的**：`papr` 支持 `feeds` / `list` / `read` / `search`、`mark`（已读 / 星标 / 稍后读）、`extract`、`refresh`，以及订阅 / 文件夹 / 标签 / 规则 / 高亮 / OPML 管理与 **FreshRSS / Miniflux 同步**；**裸跑 `papr` 会打印未读看板 + 下一步可用命令**，输出用 **TOON 格式**（自述比 JSON 省约 40% token）并带结构化退出码。
3. **桌面端功能实用**：Feeds / 文件夹、**智能视图**（全部 / 未读 / 星标 / 稍后读，带实时计数）、**彩色标签 + 自动打标签规则**、feed 只给摘要时的**全文抓取清洗**、**AI 摘要 / 问文章 / 摘要集（BYOK）**、跟随文章的**内置音频播放器**、**FreshRSS 阅读状态同步**。
4. **本地优先、多语言**：一切留在本机（**无账号、无云**），界面支持 **英文 / 日文 / 简体中文**；macOS 构建**已 Developer ID 签名并公证**。

**我的判断（未经实测）**：它的差异点不在"又一个 RSS 阅读器"，而在"**同一份本地数据同时服务人（GUI）和 Agent（CLI）**"——把"给 Agent 喂订阅内容"做成了一等能力，方向挺聪明。使用前需注意：**AI 摘要 / 问答要自备 API Key**（届时文章内容会发给所选模型服务）；**最近一次 push 为 2026-09-23，距核验日约两个月**（`updatedAt` 2026-11-19 略新），**开发节奏可能已放缓**；**Windows / Linux 安装包的签名情况我未核验**（README 只明确 macOS 已签名公证）。所有功能描述**均照录 README，我未 clone、未安装、未运行**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [l0ng-ai/papr](https://github.com/l0ng-ai/papr) |
| 描述 | `A fast, native RSS reader — plus an agent-facing CLI so your AI agent can read, search and triage your feeds from the shell.` |
| 许可证 | **MIT**（根 `LICENSE`，全文 1,064 字节） |
| 主语言 | **Rust 52.4%**（shields.io `languages/top`，2026-11-24）；文件构成 188 项中 `.png` 52、`.ts` 34、`.rs` 30、`.tsx` 20 |
| 技术栈 | **Rust（`papr-core` / `papr-cli` 两个 crate）+ Tauri**· 前端 **TypeScript + `tsx` / Vite**· 浏览器扩展目录（`extension/`，Manifest V3）· 集成 **FreshRSS / Miniflux**、**TOON** 输出、**BYO 模型 API** |
| 关注度 | **595 Star / 67 Fork / 0 关注**（ungh.cc，2026-11-24）；shields 报 600 Star、69 Fork |
| 开放 Issue / 贡献者 | **18 开放 Issue**、**7 贡献者**（shields.io，2026-11-24） |
| 维护状态 | **2026-05-17 创建**；`pushedAt` 2026-09-23、`updatedAt` 2026-11-19（ungh）；`last-commit` 徽章 "september" |
| 默认分支 | `main` |
| 发行版 | **26 Release**（未达上限）；最新 `v0.16.1`（2026-09-23），此前 `v0.16.0`（2026-09-23）、`v0.15.0`（2026-07-11） |
| 体积 | **188 文件**（ungh 文件清单，属下界）；顶层含 `README.md` / `LICENSE` / `Cargo.toml` / `Cargo.lock` / `package.json` / `docs/cli.md` / `skills/papr-rss/SKILL.md` |

## 使用前需要注意

- **⚠️ AI 功能要自备 API Key，文章会外发**：摘要 / 问文章 / 摘要集是 **BYOK**——届时**你的订阅内容会发送给所选模型服务**；对隐私 / 合规要求高的订阅源要自行评估。
- **⚠️ 安装包签名只明确覆盖 macOS**：README 称 **macOS 构建已 Developer ID 签名并公证**；**Windows `.msi` 与 Linux `.AppImage` / `.deb` 的签名情况我未核验**，请自行确认来源与完整性。
- **⚠️ 开发节奏可能已放缓**：`pushedAt` 停在 **2026-09-23**，距核验日约两个月，**近期无新提交**；虽迭代到 `v0.16.x`，但**后续维护无承诺**。
- **⚠️ 会抓取并清洗外部内容**：启用**全文抓取**时它会把 feed 文章页抓回本地清洗，**请求目标由你订阅的源决定**，注意不要把它指向不可信内网地址；`extension/` 为其配套浏览器扩展，**上架 / 签名情况未核验**。
- **⚠️ FreshRSS / Miniflux 同步会外联服务器**：启用同步后，阅读状态会在你的自建 / 第三方 RSS 服务与本机之间往返，**凭据与网络暴露面需自行管理**。
- **⚠️ README 里的相对链接不要照抄**：如 `skills/papr-rss/SKILL.md`、`docs/cli.md` 等在 GitHub 页面外可能变断链，需要时改用仓库的 https 绝对链接。

## 什么时候会再看

- 想给"**给 Agent 喂订阅内容**"找现成工具，或想把 RSS 阅读做成"**人机共用一份数据**"时
- 想参考"**Rust 核心 crate + Tauri GUI + CLI 共享同一数据层**"的架构时
- 想对照其它"新闻 / 订阅聚合"工具时（见"相关笔记"）

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [Horizon](Horizon-把自己关注的源收成一份每日新闻简报.md)：同样处理"**把你关注的源收敛成可读内容**"，可对照"**本地优先 RSS 阅读器 + Agent CLI**"与"**每日简报生成**"两种形态。
- [newsnow](newsnow-实时热点新闻聚合阅读器.md)：同为"**订阅 / 聚合 + 阅读**"的阅读器，可对照两者在"数据来源与本地化"上的取舍。
- [llm_wiki](llm_wiki-会自己长大的个人知识库桌面应用.md)：同在桌面端把"**本地优先数据 + Agent 能力**"结合起来，可对照"订阅阅读"与"个人知识库"两种场景。

## 参考来源

- GitHub 仓库：<https://github.com/l0ng-ai/papr>
- README：<https://github.com/l0ng-ai/papr/blob/main/README.md>
- CLI 文档：<https://github.com/l0ng-ai/papr/blob/main/docs/cli.md>
- Releases：<https://github.com/l0ng-ai/papr/releases>
- 元数据来源：ungh.cc（`repos` / `releases` / `files`）与 shields.io 徽章，均于 2026-11-24 核验
