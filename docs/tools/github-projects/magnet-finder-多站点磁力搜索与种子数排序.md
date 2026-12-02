# magnet-finder：多站点磁力搜索与种子数排序

> 记录这个"输入关键词、同时问 4 个站点 API、按种子数排序去重"的磁力搜索引擎；也记下三个使用前要点：**MIT 许可证（GitHub 未自动识别到）**、**零依赖（连 `node_modules` 都没有）**、以及**它只是聚合公开搜索 API 的客户端（不托管 / 不分发 / 不索引任何文件内容）**。

- 状态：草稿
- 最近核验：2026-11-24（阅读 `main` 分支 `README.md`、根 `LICENSE`（MIT 全文）、文件清单（26 项）与顶层文件、ungh.cc / shields.io 元数据、Release 列表；**未 clone、未 `npm start`、未运行任何搜索、未连接任何 qBittorrent、未实测任何数据源**）
- 适用范围：**网页版 / CLI**（本地运行）；运行环境仅需 **Node.js 18+**，**无需 `npm install`**；网页版仅监听 `127.0.0.1`，可显式 `--lan` 开放到局域网

## 核心结论

**项目自述（事实）**：描述为空（仓库无 description）。README 一句话——**"多站点磁力搜索：输入关键词，同时问 4 个站点的 API，按种子数排序去重。Multi-site torrent search with seeder counts. Web UI + CLI, zero dependencies."**，核心问题是"**搜出来一堆结果，但大半是 0 种子下不动的**"，工具把各站结果**合并去重、把种子数摆在最显眼的位置**。

**五个最该记住的点：**

1. **"零依赖"是它的卖点**：README 称"这个项目真的没有依赖"（无 `node_modules`），只要 **Node.js 18+**；有**网页版**（本地网页，抓取在服务端做，SSE 推进度）与**命令行版**两种用法。
2. **聚合多个公开搜索 API**：TPB（apibay.org）、therarbg、knaben、EZTV 四个默认数据源；rargb 因需抓 HTML 且慢、默认关闭。结果**按 infohash 跨站去重**，seeders 取各站最大值。
3. **解决了一串实际的站点坑**：整词匹配导致的"裸季号搜不到"（检测到 `s03` 自动展开成 `s03e01..e30` 逐集补搜）、分页天花板、IMDb id 推断、therarbg 的 `%20` 编码等；README 称 **48 个测试全部不联网**，把"真实页面的坑"固化下来。
4. **可选推送到 qBittorrent**：网页版可配置 qBittorrent WebUI 地址，搜到后一键 / 批量推送磁力；推送由本地 Node 服务代发（浏览器直接调会被 CORS / CSRF 挡）。
5. **项目已明确风险与免责**：README 有专门的"**免责声明**"——**本工具只聚合这些站点自己公开的搜索 API、不托管 / 不分发 / 不索引任何文件内容**，并提示"**请自行确认你下载的内容在你所在的司法管辖区是合法的**""BitTorrent 本身是中性技术"。

**我的判断（未经实测）**：工程上它把"**聚合多个不稳定的第三方搜索源**"这件琐碎的事做得比较扎实（逐集展开、跨站去重、离线回归测试），也把 **CORS / CSRF 防护**（Origin 校验、写接口强制 JSON）认真对待。但使用者必须清楚两件事：**其一，它的数据来自第三方站点，接口随时可能变化或失效**（README 也承认"站点结构变化很快"）；**其二，它只是搜索前端，下载内容是否合法完全取决于使用者**——这正是它反复强调免责的原因。**仓库已 2 个月无代码提交（`pushedAt` 2026-09-11、0 Release、1 贡献者）**，属于"个人小工具、维护预期有限"的类型。所有功能与描述**均照录 README，我未 clone、未运行、未实测任何数据源**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [blueslmj/magnet-finder](https://github.com/blueslmj/magnet-finder) |
| 描述 | **无**（仓库 description 为空）；README 定位为 `多站点磁力搜索：输入关键词，同时问 4 个站点的 API，按种子数排序去重。` |
| 许可证 | **MIT**（根 `LICENSE`，MIT 全文 1,398 字节，Copyright © 2026 blueslmj）；**注意 shields.io 报 "not identifiable by github"**，但仓库确实含 MIT `LICENSE` 文件 |
| 主语言 | **JavaScript 77.1%**（shields.io `languages/top`，2026-11-24）；文件构成 26 项中 `.js` 17、`.bat` 2、`.md` 2、`.json` 1、`.html` 1 |
| 技术栈 | **Node.js 18+（零依赖）**：`cli/search.js`（命令行）、`cli/serve.js`（网页版 HTTP + SSE）、`cli/engine.js`（搜索流程）、`cli/sources.js`（站点适配）、`cli/match.js`（匹配 / 去重）、`cli/parse.js`（HTML 解析层）；可选对接 **qBittorrent Web API** |
| 关注度 | **102 Star / 7 Fork / 1 关注**（ungh.cc，2026-11-24）；shields 同为 102 Star / 7 Fork |
| 开放 Issue / 贡献者 | **0 开放 Issue**、**1 贡献者**（shields.io，2026-11-24） |
| 维护状态 | **2026-09-10 创建**；`pushedAt` **2026-09-11**、`updatedAt` 2026-11-24（ungh）；`last-commit` 徽章 "september" |
| 默认分支 | `main` |
| 发行版 | **0 Release**（ungh 返回空列表） |
| 体积 | **26 文件**（ungh 文件清单，属下界）。顶层含 `README.md` / `LICENSE` / `package.json` / `verification.md` / `启动搜索.bat` / `启动搜索-局域网.bat` |

## 使用前需要注意

- **⚠️ 它只是"搜索聚合前端"，不托管 / 不分发任何文件**：README 明确声明本项目**只聚合第三方站点自己公开的搜索 API**、不索引文件内容、也不参与数据传输；**下载内容是否合法完全由使用者自担**，请自行确认在所在司法管辖区是否合规。**本篇只记元数据与结构**。
- **⚠️ 数据来自第三方站点、随时可能失效**：TPB / therarbg / knaben / EZTV 等接口可能变化或挂掉；README 也承认"站点结构变化很快"，**搜不出结果属常见情况**，可靠性与可用性无承诺。
- **⚠️ 打开到局域网会带来跨站风险**：默认只监听 `127.0.0.1`；一旦 `--lan` 开放，**局域网内任何设备都能用它搜索、并（在配置后）往你的 qBittorrent 加任务**。README 已做 Origin / CSRF 防护，但明确"**不防同网络里的人直接访问**"，**只在可信网络下开**。
- **⚠️ 对接 qBittorrent 需开 WebUI**：需要在 qBittorrent 中开启"Web 用户界面（远程控制）"并配置地址 / 账号；**配置含账号信息，请勿提交到仓库**（README 称 `qbit.config.json` 已 gitignore，也可用环境变量）。
- **⚠️ 维护预期有限**：**102★、1 贡献者、0 Release、`pushedAt` 停在 2026-09-11**（距今约 2 个月无代码提交），属个人小工具，长期维护无承诺。
- **⚠️ 许可证识别口径**：shields.io 报"GitHub 无法识别许可证"，但仓库根目录**确有 MIT `LICENSE`（1,398 字节）**——以文件为准。

## 什么时候会再看

- 需要**快速在多个来源里挑"活着（种子多）"的资源**、并希望直接推送到 qBittorrent 时
- 想参考"**零依赖 Node.js 脚本 + SSE 进度 + 多源去重合并**"的工程做法，或"**本地服务的 CORS / CSRF 防护**"思路时
- 想对照其他"下载 / 资源获取"类项目时（见"相关笔记"）

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [piko](piko-高性能跨平台的PikPak第三方客户端.md)：两者都围绕"**资源获取与下载**"——piko 的 PikPak 支持**磁力 / 种子预解析**（云盘式下载），magnet-finder 做**多站点磁力搜索**（本地 BT 下载），可对照两条路径。
- [FluxDown](FluxDown-Rust写的多协议下载管理器.md)：同为"**下载方向**"的工具（那边是客户端下载管理器），可对照"**先搜索再下载**"与"**下载管理**"的分工。
- [Ghost-Downloader-3](Ghost-Downloader-3-跨四平台的多协议下载器.md)：同为"**BT / 磁力下载方向**"的工具（那边是跨四平台的多协议下载器本体，**`Magnet/BT`** 是其支持的协议之一），可对照"**搜索磁力**"与"**下载磁力**"的上下游分工。

## 参考来源

- GitHub 仓库：<https://github.com/blueslmj/magnet-finder>
- 元数据来源：ungh.cc（`repos` / `releases` / `files`）与 shields.io 徽章，均于 2026-11-24 核验
- 注：仓库无 description、无 Release；许可证以根 `LICENSE`（MIT）为准
