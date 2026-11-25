# travel-planning：面向 Codex 的旅行研究与行程交付插件

> 记录它把"路线比选 → 多数据源（高德 / 飞猪 / 飞常准 / 小红书）研究 → 生成带来源的 `itinerary.json` 与可独立打开的 `itinerary.html`"做成一个 Codex 插件的做法；也记下三个使用前要点：**PolyForm Noncommercial（禁止商用）**、**只读不代订、价格 / 余票均为查询时点快照**、以及它**几乎全部价值依赖你自备的第三方 API Key / 扫码登录**。

- 状态：草稿
- 最近核验：2026-11-24（阅读 `main` 分支 `README.md`、根 `LICENSE`（PolyForm Noncommercial 1.0.0，4,626 字节）、文件清单（157 项）与顶层文件、`docs/travel-planning-skill/`（`README.md` 与 `architecture/`、`plans/` 下文档名）、ungh.cc / shields.io 元数据；**未 clone、未安装插件、未配置任何 API Key、未运行、未生成任何行程**）
- 适用范围：**Codex CLI**（README 称当前"已验证的安装主路径是 Codex 本地 marketplace"）；需 **Python ≥ 3.10 + Node.js ≥ 22.14.0**；小红书部分 README 称预编译工具仅支持 macOS Apple Silicon 与 Linux x86_64

## 核心结论

**项目自述（事实）**：描述为 `travel planning`，README 定位——"**面向 Codex 的旅行研究与行程交付插件**"。流程为：`旅行需求 → 2～3 个路线方案 → 用户确认路线 → 数据源 preflight → 分来源研究与证据归档 → itinerary-plan.json → itinerary.json 审查 → itinerary.html 渲染`。

**四个最该记住的点：**

1. **它是一个"插件 / Skill + MCP"二合一的编排器**：按任务域暴露 5 个 Skill（`travel-planning` 主编排 + `xiaohongshu` / `flyai` / `amap-maps` / `variflight`）；注册高德、飞常准 Aviation、飞常准 Tripmatch、小红书 4 个 MCP Server；FlyAI 走固定版本 CLI。
2. **数据源各用最合适的官方协议**：中国境内路线走**高德地图官方 MCP**、航班 / 火车 / 酒店走**飞猪 FlyAI CLI**、航线运行走**飞常准 MCP**、近期玩法 / 美食走社区 **`xpzouying/xiaohongshu-mcp`**（本机浏览器扫码）、境外地点与天气用 **OSM / Open-Meteo**（免 Key）。
3. **只读 + 快照边界写得清楚**：README 明示"**不会代订、占座、付款、发送消息或修改订单**"；价格 / 余票 / 开放时间 / 天气均为**查询时点快照**，下单前须回官方或供应商页面确认。
4. **交付物是文件**：每次行程数据存当前项目 `.travel-research/<trip-id>/`（不建跨行程缓存），最终产出 `itinerary.json` / `audit.json` / `itinerary.html`（页面内联样式与脚本，可作为单个 HTML 分享，禁用 JS 时仍能靠纯 CSS 切换主要视图）。

**我的判断（未经实测）**：这是把"旅行规划"拆成"**路线确认 → 多官方源查询 → 结构化交付**"的 Agent 工作流，**边界声明（只读 / 快照 / 不代订）**在同类里写得相当克制、可信。要注意的是：它本身不产数据，**几乎全部价值依赖你自备凭证**（高德 / 飞猪 / 飞常准 Key、小红书扫码），且许可为 **PolyForm Noncommercial（禁止商业使用）**；仓库仅 **0 Release、0 贡献者**，是较新的单人项目。小红书上游 `xpzouying/xiaohongshu-mcp` 为社区爬虫型方案，其使用边界与风控需自行评估。所有功能与描述**均照录 README，我未安装、未配置凭证、未运行**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [mater1996/travel-planning](https://github.com/mater1996/travel-planning) |
| 描述 | `travel planning` |
| 许可证 | **PolyForm Noncommercial License 1.0.0**（根 `LICENSE`，4,626 字节；允许个人学习 / 研究 / 实验等非商业用途，**禁止未经授权的商业使用**） |
| 主语言 | **Python 98.0%**（shields.io `languages/top`，2026-11-24）；文件构成 157 项中 `.md` 80、`.json` 34、`.py` 28、`.js` 4、`.vue` 1 |
| 技术栈 | **Codex 插件**（`plugin.json` / marketplace / `.mcp.json`）· Skill + MCP · Vue + Vite 页面前端 · Python 脚本；数据源：高德 MCP、飞猪 FlyAI CLI、飞常准 MCP、`xpzouying/xiaohongshu-mcp`、OSM / Open-Meteo |
| 关注度 | **345 Star / 33 Fork / 0 关注**（ungh.cc，2026-11-24）；shields 报 345 Star / 33 Fork |
| 开放 Issue / 贡献者 | **0 开放 Issue**、**0 贡献者**（shields.io，2026-11-24） |
| 维护状态 | **2026-09-21 创建**；`pushedAt` 2026-10-08、`updatedAt` 2026-11-24（ungh）；`last-commit` 徽章 "october" |
| 默认分支 | `main` |
| 发行版 | **0 Release**（ungh 未返回任何 release） |
| 体积 | **157 文件**（ungh 文件清单，属下界）。顶层含 `README.md` / `LICENSE` / `Makefile`；另有 `docs/travel-planning-skill/`（含 `architecture/`、`plans/`） |

## 使用前需要注意

- **⚠️ 许可为 PolyForm Noncommercial**：**禁止商业使用**；若你有任何商用意图，这套许可不适用（与 MIT / Apache 完全不同）。
- **⚠️ 自身不产数据、强依赖外部凭证**：高德需 `AMAP_API_KEY`、飞猪需 `FLYAI_API_KEY`、飞常准需 `VARIFLIGHT_API_KEY`；小红书需你本人扫码登录。README 明示"未配置的可选来源会显示不可用或降级"。
- **⚠️ 动态信息只是查询时点快照**：价格、余票、开放时间、天气等均为生成时快照，"不能作为当前出行确认依据"，下单前须回官方 / 供应商页面确认。
- **⚠️ 小红书方案为社区爬虫型 MCP**：`xpzouying/xiaohongshu-mcp` + 本机独立浏览器扫码，属**非官方抓取路径**，账号风控与合规边界需自行评估；且预编译工具仅在 macOS Apple Silicon / Linux x86_64 上验证。
- **⚠️ 仅 Codex 主路径已验证**：README 明确"当前已验证的安装主路径是 Codex 本地 marketplace"，虽保留 Claude Code 与通用宿主的清单，但**不表述为已验收的一键安装流程**。
- **⚠️ 极新、0 Release、0 贡献者**：无版本化发布，接口与目录可能变动，**长期可用性无承诺**。

## 什么时候会再看

- 想给 Codex / Claude Code 加一个"旅行研究 + 行程交付"的 Skill 时
- 想参考"**只读 + 快照 + 不代订**"这类边界声明怎么写，以及"多个官方源各用最合适协议接入、而非强行统一"的做法时
- 想对照其他"旅行 / 行程"类项目时（见"相关笔记"）

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [director-desk](director-desk-面向AI视频的三维预演工具.md)：同为"**面向 Codex / Claude Code 的 Skill + MCP 插件**"形态（一个编排旅行研究，一个通过 MCP / Skill 驱动三维预演工程），可对照两者如何组织 Skill、MCP 与本地交付物。
- [travel-roamradar](travel-roamradar-自托管的个人旅行中心.md)：同为**旅行场景**的工具，但那是**自托管 Web 应用**（地图打点 + 行程 / 回忆归档），本篇是 **Agent 插件**——可对照"自托管应用"与"Agent 技能"两条落地路径。

## 参考来源

- GitHub 仓库：<https://github.com/mater1996/travel-planning>
- 在线 Demo（README 提供，兰州一日游示例）：<https://starlit-tartufo-3b4ce4.netlify.app/>
- 元数据来源：ungh.cc（`repos` / `releases` / `files`）与 shields.io 徽章，均于 2026-11-24 核验
