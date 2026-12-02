# 麦田（mdldm-maitian）：自媒体多平台发布中控与数据看板

> **仅作"自媒体多平台发布中控 + 账号自动化"的元数据与结构样本；本库只记元数据与结构、不写安装 / 使用步骤。** 一句话定位（README 自述）："麦田是 Agent 驱动的自媒体发布工作台"——把一期视频的文案、封面、定时铺到 B 站 / 抖音 / 小红书 / 视频号 / YouTube / X / Instagram，再把各平台播放、互动、粉丝与转化每天采回本地大屏和飞书卡片。它的技术核心不是官方 API，而是**专用 Chrome + 应用商店插件 + CDP 自动化已登录的创作者后台**。

- 状态：草稿
- 最近核验：2026-12-02（阅读 `main` 分支 `README.md` 全文、`LICENSE`、`package.json`、`config.example.json`、文件清单（135 项）与 ungh.cc / shields.io 元数据、Release 列表；**未 clone、未安装、未运行、未登录任何平台、未发布任何内容、未采集任何数据、未审计浏览器自动化代码**）
- 适用范围：想在**自己常开的 macOS / Windows 电脑**上，用已登录的专用 Chrome 统一编排多平台发布与数据回收的个人创作者；非官方 API 路线，涉及账号自动化与平台风控边界

## 核心结论

**事实：它由三层组成（README 与文件清单）**：

1. **发布 skill**（`skills/maitian-publish/SKILL.md`）：交给 Claude Code / Codex 等 Agent，读片、写各平台文案、生成并校验发布工程。
2. **麦田发布助手**（Chrome 扩展，上架 Chrome 应用商店）：各平台适配器，打开上传页、传视频与封面、填文案、设定时；仓库里 `src/plugin.mjs` 直接加载专用 Chrome 中的这份插件引擎，`src/chrome-shim.mjs` 在 Node 里模拟 `chrome.tabs` / `chrome.debugger`。
3. **麦田本体**（本仓库）：`src/hub.mjs` 守护进程负责分发计划、批次调度、防重、取链接、采数据；SQLite（`data/hub.db`）落库；`src/web.mjs` 提供本机网页大屏；`src/feishu.mjs` 推飞书卡片；可选 Cloudflare 隧道做远程访问。

**它实际自动化的对象是"已登录的账号后台"**：X、YouTube、Instagram、Threads 与自有站点在校验文案 / 定时一致后**自动提交**；B 站、抖音、小红书、视频号（以及启用后的快手）**只填写、停在待发布**，由用户自己点最后一下。README 明确把"国内四家由你自己点最终发布"解释为降低风控风险。

**判断：它更像"个人创作者的自建发布中控台"，不是通用发布 SDK**——价值在把"文案工程 → 批次填写 → 定时 / 防重 → 取链接 → 每日采数 → 复盘 / 日报 / 飞书卡片"串成一条本机流水线；代价是**把多个平台登录态集中到一个专用 Chrome profile，并用浏览器自动化去操作平台后台**，这同时踩在"账号自动化 / 平台条款 / 风控"三条边界上。想研究"多账号内容运营的本地中控怎么搭"时值得读结构；想直接照搬成生产系统，则要先自行评估合规与稳定性。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [CzzzzzzJ/mdldm-maitian](https://github.com/CzzzzzzJ/mdldm-maitian) |
| 描述（原文） | "麦田：自媒体多平台发布中控与数据监控（B站/抖音/小红书/视频号/YouTube/X），飞书卡片通知 + 数据大屏" |
| 作者 | **麦当 mdldm**（自述"0 基础 AI Agent 教学博主"，运营 mdldm.club 知识站与付费课程 / 交流群） |
| 许可证 | **MIT**（`LICENSE` 署名 `Copyright (c) 2026 麦当 mdldm`） |
| 主语言 | **JavaScript 78.0%**（shields `languages/top`） |
| 关注度 | ungh **2,476 Star / 618 Fork / 7 Watch**；shields **2.6k / 631**、**5 open Issue、8 贡献者**（2026-12-02） |
| 维护状态 | **2026-11-14 创建**；`pushedAt` **2026-11-28**、`updatedAt` **2026-11-30**；默认分支 **`main`**；`package.json` 版本 **0.4.0** |
| Release | **1 个**：tag `media`（名称"演示素材"，2026-11-14）；**无版本化 Release**，版本信息以 `package.json` 为准 |
| 文件数 | **135 项**（ungh 文件清单，**仅当下界**） |
| 运行前提（README） | **Node.js ≥ 22.5**（用到内置 `node:sqlite`）、**Google Chrome**、macOS 或 Windows 10/11；可选 NAS、飞书群机器人、cloudflared |
| 关键依赖 | Chrome 应用商店的"麦田发布助手"扩展（自动更新）；可选自有站点只读接口；可选小鹅通销售后台 |

## 功能与形态

- **发布编排**：从 Markdown 发布素材生成 `publish.json` 发布工程，校验字数、禁词、封面比例、成片 **faststart**；按 `batches` 分批填写，`auto` / `manual` 区分自动提交与"等你点发布"；库内已到位的平台不再跑，同一期只允许一个上传进程，X / YouTube / Instagram / Threads / 站点后台按同名查重；查重失败时停在"待你点发布"而不是继续上传。
- **数据回收**：每天上午采各期各平台播放 / 互动与各平台粉丝，新一期头三天每 6 小时一次；支持"账号作品"单独采集 B 站 / 抖音 / 小红书现有作品；B 站可配副号采集（独立调试端口与登录目录，副号不参与发布）。
- **复盘与报表**：发布后第 1 / 3 / 7 天自动出复盘卡片（平台占比、互动率、同龄对比、涨粉、带来的注册），每周一出周报；网页含单期复盘表与"播放 → 注册 → 会员 → 收入"转化漏斗。
- **档案**：每期封面、文案快照、各平台链接、过程日志；本地档案可改系列 / 期数 / 审核备注，不改写发布工程与平台作品。
- **通知**：开跑、平台到位、异常、待点发布、定时被平台改掉、日报、复盘、周报都推飞书彩色卡片；webhook 与"飞书验证码登录"可在网页里编辑、测试。
- **转化（可选）**：接自有站点的两个只读接口（用专用 Chrome 的管理员登录态调用）；另可接**小鹅通**销售看板，同步当日 / 近 7 天 / 近 30 天支付、退款、订单与最近 10 笔订单，订单只存编号、商品、金额、状态与下单时间。
- **访问形态**：本机网页默认 `127.0.0.1`，所有页面与接口需口令；可选 Cloudflare 固定隧道 + Cloudflare Access 邮箱验证码，或零配置的**飞书 6 位验证码登录**（5 分钟有效、一次性、错 5 次作废）；另有只读 `widgetToken` 给 iPhone Scriptable 桌面 / 锁屏小组件。
- **模块结构**：`src/` 下按职责拆为 `hub`（守护）、`driver` / `plugin` / `chrome-shim`（Chrome 与插件桥）、`bridge`、`account-*`（平台账号采集）、`metrics` / `followers` / `board` / `sales` / `xiaoe*`（数据与销售）、`schedules` / `schedule-runtime`（调度）、`review` / `feishu` / `web` / `site` / `tunnel` 等；`scripts/` 含 macOS launchd、Windows 计划任务与自启脚本；`examples/wechat/` 给微信侧适配器与 Apache-2.0 声明样本；`tests/` 覆盖账号采集、调度、销售、看板与 Windows 自启。

## 使用前需要注意

- **⚠️ 敏感类别：账号自动化 / 多平台发布自动化**。它用**专用 Chrome + 应用商店插件 + CDP** 操作已登录的创作者后台，并对 X / YouTube / Instagram / Threads 自动提交；本库只记元数据与结构、不写安装与使用步骤。是否使用、如何使用由读者自行判断并承担平台条款与账号风险。
- **⚠️ 平台风控是真实变量**：README 自己写明"自动化只负责填写和核对，最后一下人点，降低风控风险"，也记录了小红书只走最保守路径、同一条视频每平台只传一次、视频号定时可能被平台改掉等坑。**"能跑通"不等于"长期稳定"**，平台改版或加强检测都可能让链路失效。
- **⚠️ 登录态集中在一个专用 Chrome profile**：`chrome-profile/` 保存各平台登录态（README 称不存平台密码），但**把多个社媒账号交给同一台机器上的自动化工具，本身就是一个信任决定**；profile 泄露等于多个账号同时暴露。
- **⚠️ 插件是外部自动更新组件**：平台适配逻辑主要在 Chrome 应用商店的"麦田发布助手"里，插件更新一次全员生效；**仓库代码与线上插件版本可能不同步**，审计时不能只看本仓库。
- **⚠️ 一键安装与开机自启会改本机环境**：README 提供 `curl | bash` 与 PowerShell `irm | iex` 安装脚本（安装时可能用 winget 补装 Git / Node），并安装 launchd / Windows 计划任务实现登录自启与异常重启；守护进程日志写在仓库内 `data/daemon.log`。介意供应链与持久化项的人应先读脚本再决定。
- **⚠️ 远程访问是额外入口**：默认只监听本机，改成 `0.0.0.0` 才对局域网开放；远程走 Cloudflare 隧道或快速隧道，未开 Access / 飞书验证码时仍靠 `?key=` 口令。隧道地址会写进 `data/tunnel.json` 与飞书，但 README 称不带口令。
- **⚠️ 会读取并留存经营数据**：平台播放 / 互动 / 粉丝、账号作品、订单金额 / 状态 / 下单时间、退款与收入都可能落进本地 SQLite；接小鹅通时需要专用 Chrome 的商家后台登录态，并可能需要在 `site.refundQuery` 填退款趋势图的 JSON 请求体。**这类数据的保存、备份与访问控制要自己负责。**
- **⚠️ 作者有明确商业漏斗**：README 多处链接到 mdldm.club 知识站、付费课程与微信交流群，带 utm 参数；`learnLinks` 默认开启（可关）。项目称**本身不上报任何数据**，但"读教程 / 加群"与"用工具"要分开看。
- **⚠️ 仓库很新、增长很快**：2026-11-14 创建，约两周到 2.6k Star；`package.json` 仍 0.4.0，**无版本化 Release**；8 贡献者、5 open Issue。README 也自述是"照着自己的发布流程一点点搭起来的，一边发视频一边在改"。
- **⚠️ 测试与功能均为作者自述**：仓库有较多 `tests/`，但**未复现**；本笔记未安装、未运行、未登录任何平台、未发布、未采集，所有能力与边界均来自 README / 配置样例 / 文件清单。
- **⚠️ 可选项多、默认口径要逐项确认**：批次数、`auto` / `manual`、`keepAlive`（视频号保活）、`disabled`、副号采集、隧道与登录方式都在 `config.json`，**默认值不等于安全值**，启用前应逐项读配置说明。

## 什么时候会再看

- 想研究"**个人创作者的多平台发布中控**"如何把"文案工程 → 批次填写 → 防重 → 取链接 → 每日采数 → 复盘 / 通知"拆成模块时（只看结构，不照搬操作）。
- 想参考"**Node 守护进程 + 专用 Chrome + 应用商店插件 + chrome-shim**"这种把浏览器扩展当发布引擎的架构时。
- 想对比"**浏览器自动化账号操作**"与"**平台官方 API / 第三方授权中转**"两条多平台发布路线时。
- 想评估"多平台登录态集中管理 + 本地大屏 + 飞书通知"的隐私与合规边界时。
- 想复盘"开源工具作者如何用 README 做课程 / 社群转化"这一现象时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **最接近的同类：都以本地登录态驱动多平台发布**：[social-auto-upload：多平台视频自动发布 CLI 与 Agent 技能](social-auto-upload-多平台视频自动发布CLI与Agent技能.md)——那篇是**统一 CLI + 18 个 Agent Skill、覆盖 17 个平台**的通用发布层；本篇是**面向个人创作者的一体化中控**（发布 + 数据 + 复盘 + 飞书 + 大屏），且国内四家刻意只填写不发布。可对照"**通用发布工具**"与"**带运营闭环的个人工作台**"。
- **同属"多平台分发"，授权路线不同**：[AiToEarn：AI 内容变现与多平台发布](AiToEarn-AI内容变现与多平台发布.md)——那篇把账号授权交给官方 Relay 中转，并带内容交易与自动互动；本篇把登录态留在本地专用 Chrome，不做互动自动化、只读自己的后台数据。可对照"**第三方授权中转**"与"**本地会话自动化**"。
- **同属"社媒内容全流程"，范围不同**：[Easel：开源 AI 社媒内容工作台](Easel-开源AI社媒内容工作台.md)——那篇从发现热点、策划、创作到发布与归因，底座是 OpenClaw；本篇聚焦"发布中控 + 数据回收 + 转化"，并把风控处理写进产品约束（国内四家人工点发布）。可对照"**全流程创作**"与"**发布运营中控**"。
- **同为"用一份工程描述驱动多平台交付"**：[inputpub：极简 Markdown 编辑器，写一次发布到多处](inputpub-极简Markdown编辑器写一次发布到多处.md)——那篇是**纯前端 Markdown 发布器**（无后端、无账号自动化）；本篇是**带浏览器自动化与账号后台操作的本机中控**。可对照"**轻量文本分发**"与"**重账号运营自动化**"。

## 参考来源

- 仓库与 README：https://github.com/CzzzzzzJ/mdldm-maitian
- 官网：https://maitian.mdldm.club/
- 许可证：https://github.com/CzzzzzzJ/mdldm-maitian/blob/main/LICENSE（MIT，`Copyright (c) 2026 麦当 mdldm`）
- 安装 / Agent 指引（**本库不摘录步骤**）：`agent-install.md`、`scripts/install.sh`、`scripts/install-windows.ps1`
- 配置样例：`config.example.json`；补充文档：`docs/faq.md`、`docs/dashboard-insights.md`、`docs/platform-published-at.md`、`docs/windows-compat.md`
- 发布技能：`skills/maitian-publish/SKILL.md`；微信适配器样本：`examples/wechat/`（含 Apache-2.0 文本）
- 元数据：ungh.cc（`/repos/CzzzzzzJ/mdldm-maitian`、`/files/main`、`/releases`）与 shields.io（stars / forks / issues / contributors / license / languages，2026-12-02）

以上信息核验于 2026-12-02。**本笔记按"敏感类别：账号自动化"处理，只记元数据与结构，不写安装 / 使用步骤。** 未 clone、未安装、未运行、未登录任何平台、未发布任何内容、未采集任何数据、未审计其浏览器自动化与插件代码；功能、风险与配置说明均来自 README、`LICENSE`、`package.json`、`config.example.json` 与文件清单的自述，**未逐一验证**；Star / Fork / Issue 数随时间变化。
