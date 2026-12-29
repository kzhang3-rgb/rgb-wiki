# MatrixMedia（矩媒）：多平台视频矩阵批量发布与评论管理工具

> Electron + CLI + MCP 的短视频矩阵工具：面向抖音、快手、百家号、B站、头条、视频号、小红书、番茄视频 8 个平台批量发布，支持多账号、无头浏览器、评论拉取/回复与 AI/Agent 编排；GPL-2.0、2.2k★、30 Release。属账号自动化/平台发布敏感类别，且依赖含 stealth 插件；本笔记只记元数据、结构与风险，不写安装、登录或发布步骤。

- 状态：草稿
- 最近核验：2026-12-29（读 `main` 分支 `README.md` 前段（24,108 字符）、`package.json`、ungh 文件清单（694 项）、Release 与元数据；**未下载安装 Electron 安装包、未登录任何平台、未发布/评论或调用本地 HTTP/MCP/CLI**）
- 分类：敏感类别（多平台账号矩阵自动化 / 批量发布 / 评论自动化）；仅记录元数据、结构与风险

## 核心结论

- **它是什么**：`hanliang97/MatrixMedia`（矩媒）是“自媒体·矩阵·批量”多平台视频矩阵发布与批量分发工具，Electron 桌面应用 + CLI，官网/文档/教程视频与 Gitee 镜像齐全；面向多账号矩阵运营者批量上传本地或远程视频。
- **支持范围（README 自述）**：Windows/macOS/CLI；8 个平台完整自动化发布——抖音、快手、百家号、哔哩哔哩、头条、视频号、小红书、番茄视频；CLI 登录称仅抖音与视频号（二维码，抖音另支持无头 Puppeteer）；发布源支持本地路径或 HTTP(S) 远程 URL；账号状态/本机发布记录查询；评论拉取限抖音/快手/视频号、回复默认 dry-run 需显式执行；GUI 启动后本地 HTTP API 可被其他程序触发发布；另有 MCP Server 给 Claude Desktop/Cursor/Cline；抖音/快手商品挂载标注“待账号实机验收”；AI 自动 e2e 开发模式自 v0.14.0。
- **热度与迭代**：ungh **2,136 Star / 345 Fork / 10 关注**；shields **2.2k Star / 347 Fork / 9 open Issue / 21 contributors / GPL-2.0 / 顶层语言 82.2% / last_commit=today / created=march**；创建 2026-03-21，2026-12-25 推送、2026-12-27 元数据更新；**694 项文件**（`.js` 449、`.md` 44、`.vue` 31、`.png` 24、`.csv` 24、`.svg` 20、无扩展名 15、`.json` 15），`src/` 325、`scripts/` 191、`skills/` 30、`mcp/` 29、`website/` 23、根 21、`docs/` 19、`workbuddy/` 12、`e2e/` 10、`.electron-vue/` 7、`lib/` 7、`dsh-plugin/` 6、`.github/` 5、`.agent/` 4；**30 个 Release（ungh 截断）**，最新 `v0.16.4`（2026-12-21 10:57），`v0.16.3`（12-20）、`v0.16.2`（12-19）在前；每版约 11–14 个 63–101 MB 安装包。
- **包信息与版本差**：`package.json` name `matrix-video`、version **0.16.6**、description“自媒体免费开源矩阵工具”、license `GPL-2.0-only`、main `dist/electron/main.js`；依赖含 `electron-updater`、`express`、`puppeteer-core`、`puppeteer-extra`、`puppeteer-extra-plugin-stealth`、`puppeteer-in-electron`、`qrcode-terminal`、`xlsx`、`axios`、`fs-extra`、`jsqr`、`moment`。package 版本 0.16.6 高于最新 Release v0.16.4，且上游可能已更新未发版。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [hanliang97/MatrixMedia](https://github.com/hanliang97/MatrixMedia) |
| GitHub 描述 | 视频矩阵工具 vue electorn puppeteer 批量发布视频到各个视频平台 自媒体 矩阵 抖音 小红书 头条 视频号 快手等 ai 自动化 cli |
| 许可 | **GPL-2.0**（根 `LICENSE`、README 徽章、`package.json` `GPL-2.0-only` 一致；分发/修改需 copyleft） |
| 主语言 | JavaScript（`.js` 449）+ Vue（`.vue` 31）；shields 顶层语言 82.2% |
| 统计（ungh） | **2,136 Star / 345 Fork / 10 关注**；shields：**2.2k Star / 347 Fork / 9 open Issue / 21 contributors** |
| 创建 / 更新 / 推送 | **2026-03-21T02:53:24Z / 2026-12-27T21:53:56Z / 2026-12-25T11:18:53Z** |
| 默认分支 / Release | `main`；**30 个 Release（ungh 截断）**，最新 `v0.16.4`（2026-12-21），`v0.16.3`（12-20）、`v0.16.2`（12-19）在前；多平台大体积安装包 |
| 文件清单 | **694 项（ungh 下界）**：`src/`（325）、`scripts/`（191）、`skills/`（30）、`mcp/`（29）、`website/`（23）、根 21、`docs/`（19）、`workbuddy/`（12）、`e2e/`（10）、`.electron-vue/`（7）、`lib/`（7）、`dsh-plugin/`（6）、`.github/`（5）、`.agent/`（4） |
| 包/文档 | `README.md` 24,108 字符；`package.json` v0.16.6；`LICENSE`；官网 GitHub Pages；Gitee 镜像/发布/文档；Bilibili 教程视频；`docs/http-api.md`；`mcp/`、`dsh-plugin/`、`workbuddy/`、`skills/` |

## 功能与形态

**（一）Electron GUI + CLI + MCP/HTTP。** 桌面应用管理多平台账号、视频素材与发布任务；`scripts/` 191 项提供 CLI 批处理；`mcp/` 29 项提供 MCP Server，`dsh-plugin/` 6 项与 `workbuddy/` 12 项、`skills/` 30 项面向 Agent/DSH/WorkBuddy 生态；GUI 启动后本地 HTTP API（README 写 127.0.0.1:30088）供外部程序触发发布；README 强调 CLI 是“AI 工具/框架无关”的外部命令。

**（二）多平台发布与账号矩阵。** README 列出 8 平台发布自动化、多账号管理、QR 登录（CLI 抖音/视频号；抖音 headless）、账号状态与历史记录、评论拉取/回复（抖音/快手/视频号；回复默认 dry-run）、本地/远程 URL 文件上传后清理临时文件；番茄视频也在列表；商品挂载（抖音/快手）合并在 README 但标“待账号实机验收”。

**（三）浏览器自动化与 stealth 依赖。** 依赖 `puppeteer-core`/`puppeteer-extra`/`puppeteer-in-electron`，并直接依赖 **`puppeteer-extra-plugin-stealth`**；说明其自动化发布/评论依赖浏览器模拟与反检测手段，平台侧风控、账号封禁与合规风险显著。

**（四）营销与外部下载。** README 有官网、赞助商 Token 链接（lovetokenai.xyz）、Gitee 发布/文档、教程视频、SEO 关键词堆叠、AI e2e 自动开发模式（v0.14.0）；`website/` 23 项与 GitHub Pages，这些是营销/文档而非核心能力。

## 使用前需要注意

- **⚠️ 平台规则与账号/内容风险**：多账号批量发布、无头浏览器、stealth 反检测、自动评论/回复，可能违反各平台用户协议、机器人/营销/搬运规则，导致限流、封号、内容下架；批量内容还涉及版权、广告标识、虚假宣传与垃圾营销责任；本笔记只记结构，不提供安装、登录态获取、发布或绕过检测步骤。
- **⚠️ 多账号与评论自动化的合规/伦理**：矩阵操作易演变为刷量、垃圾评论、水军/虚假互动、侵犯消费者权益；评论回复虽默认 dry-run，但一旦执行即真发；README 的“AI/Agent 编排/自动 e2e”会放大自动化规模，需人审与内容合规。
- **⚠️ 大体积安装包与供应链**：Release 每版 11–14 个 63–101 MB 包，Windows/macOS 多平台；未核验代码签名/公证/校验和；`package.json` 0.16.6 与最新 Release 0.16.4 版本不一致；Gitee 镜像/赞助站点与 GitHub 不同源风险；只从官方仓库/官网获取并核对。
- **⚠️ 本机 API/MCP/Agent 集成权限**：GUI 启动的本地 HTTP API 与 MCP Server 可被同机其他程序触发发布/读取账号状态；若端口暴露到网络或被恶意网页/脚本访问，可能导致账号操作；`skills/`、`dsh-plugin/`、`workbuddy/` 会与 Agent 生态集成，需审计工具权限、提示注入与调用日志。
- **⚠️ 评论/数据与隐私**：需读取/保存平台登录态（二维码/Cookie），本地数据库/CSV/XLSX/发布记录可能含账号、内容与用户评论；`xlsx` 解析外部表格需防公式注入/供应链；发布远程 URL 会把内容交给平台并暴露抓取行为。
- **⚠️ 许可证与维护**：GPL-2.0-only；修改分发需开源对应部分，打包 Electron 同时受第三方依赖许可约束；21 贡献者、9 open Issue、30 Release/9 个月，更新极快（12 月 19/20/21 连续发版），功能/文档/版本号可能漂移。
- **⚠️ 未实测**：未下载/安装、未登录、未发布或评论、未验证平台可用性/失败率/账号风控；上述内容基于 README 前段、package.json、文件与 Release 元数据。

## 什么时候会再看

- 研究“Electron GUI + CLI + HTTP API + MCP + Agent Skills + DSH 插件”的多入口分发工程，或设计本地自动化任务编排时（只看架构）。
- 评估多平台内容矩阵工具的风控/平台规则、stealth 依赖、供应链与大包发布风险时。
- 对比“矩阵发布（MatrixMedia）”与“广告跳过（SponsorSkipperNet）/字幕工具（Cicada）”时。

## 相关笔记

- [返回 GitHub 项目收藏索引](README.md)

## 参考来源

- [hanliang97/MatrixMedia（GitHub）](https://github.com/hanliang97/MatrixMedia)
- [项目 README](https://github.com/hanliang97/MatrixMedia/blob/main/README.md)
- [项目官网](https://hanliang97.github.io/MatrixMedia/)
- [ungh.cc 仓库元数据](https://ungh.cc/repos/hanliang97/MatrixMedia)

> 核验说明：以上基于 2026-12-29 的 README 前段、package.json、文件清单、Release 与 ungh / shields 快照；未下载安装或运行任何平台操作，亦未记录安装/登录/发布/评论步骤；平台规则、内容版权与账号风险需自行评估。
