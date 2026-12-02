# OpenBiliClaw：本地私有的跨平台内容发现 Agent

> 一个纯本地、私有、开源的自进化"内容发现 Agent"：先在本地用五层心理画像理解你，再带着这份理解主动去 B 站、小红书、抖音、YouTube、X、知乎、Reddit、微博等 **14 个内置平台 + 任意网站 / RSS** 里找内容；配套浏览器插件、桌面 / 移动 Web、独立仓库的 Flutter 原生 App 与 DeepSeek Harness 客户端插件，数据默认落在本机 SQLite。

- 状态：草稿
- 最近核验：2026-12-01（阅读 `main` 分支 `README.md`（约 38.6 KB）、`LICENSE`、文件清单（2756 项）、Release 列表（ungh 返回 30 条，为上限）及 ungh / shields 元数据；**未 clone、未安装、未运行、未装浏览器插件、未部署后端、未连接任何平台账号、未复现任何功能**）
- 适用范围：想了解"用本地 Agent 替代平台推荐流"这类做法，或想参考"插件采集 + 本地画像 + 多端入口 + Agent 联动"的架构。许可 **MIT**；但涉及浏览器插件读取你在各平台的页面与登录态，平台条款与账号安全边界需自行判断。

## 核心结论

**一句话定位（README 自述）**：`A general-purpose personalized content discovery Agent — runs on your machine, understands only you`；中文自述"**通用个性化内容推荐 Agent——本地运行、跨平台理解你、只为你一个人构建**"。

**事实：**

1. **先懂你，再找内容**：核心是**五层灵魂画像**（事件 → 偏好 → 觉察 → 洞察 → 灵魂），推断人格素描、MBTI、认知风格与深层需求；配**兴趣探针 / 避雷探针**（主动猜测你可能喜欢 / 需要避开的领域，四态确认后才写入长期偏好）。画像、历史与候选池默认存在本机 **SQLite**。

2. **14 个内置平台 + 自定义源**：B 站、小红书、抖音、YouTube、TikTok、X、知乎、Reddit、Linux.do、Bangumi、V2EX、微博、GitHub、Instagram，外加"聊天一句话订阅"的任意网站 / RSS。README 声称这是"打破推荐孤岛"的关键。**开箱默认只启用 B 站**，其余来源按需在设置页勾选开启。

3. **采集方式以"复用你的浏览器登录态"为主**：多数平台靠**已登录的浏览器插件只读读取页面 / 会话**（如小红书、抖音、知乎、微博个人初始化），B 站走 WBI 签名 API 直连，另有一批平台走**匿名公开 API / Feed**（Bangumi、V2EX、GitHub 等）。README 明确"**不保存平台密码、不绕过登录**"，并称账号周期回拉**默认关闭**（需手动点「开始初始化」或显式开启时才拉取）。

4. **多端入口**：一套本地后端（FastAPI，默认 `127.0.0.1:8420`）+ 五个入口——**浏览器插件**（Manifest V3，覆盖 Chrome / Edge / Brave / Arc / Vivaldi / Opera，另提供 Firefox 140+ 与 Safari 构建）、**桌面 Web `/web`**、**移动 Web `/m`**（PWA）、独立仓库的 **Flutter 原生 App**、独立仓库的 **DSH 客户端插件**（把推荐流与 22 个 Agent Bridge 工具带进 DeepSeek Harness）。

5. **模型与向量零门槛**：预置（README 称由**硅基流动 SiliconFlow 提供免费额度**的）Qwen 系模型与云端 BGE-M3，无 Key 也能跑通；也可切换自备 OpenAI / Anthropic / Gemini / DeepSeek / OpenRouter / Ollama 等多实例**有序故障切换链**。

6. **工程规模**：Python 3.11+ 后端（FastAPI + APScheduler + SQLite），TypeScript 插件，目录含 `soul/` · `memory/` · `discovery/` · `recommendation/` · `sources/` · `llm/` · `runtime/` 等模块，README 称有 **10,000+ 自动化单元测试**；**2756 个文件**、30 位贡献者。

**判断（个人看法，未验证）**：它把"**平台推荐逻辑反转**"讲得很清楚——不是平台权衡商业指标后把"猜你喜欢"塞给你，而是本地先建画像、再去全网找。真正的差异化不在"聚合"，而在"**用本机插件复用你已登录的会话 + 把画像与历史留在本地**"这套组合；这也正是它的风险点：能力边界完全取决于"浏览器插件能读到你多少页面"。README 的数据边界声明（不存密码、不绕过登录、周期回拉默认关）写得比同类项目细，但仍需自己判断平台条款。

## 项目信息

| 项 | 值 |
| --- | --- |
| 仓库 | [whiteguo233/OpenBiliClaw](https://github.com/whiteguo233/OpenBiliClaw) |
| 描述 | 本地私有、开源的自进化跨平台 AI 内容发现 Agent（支持 deepseek harness 插件） |
| 许可 | **MIT**（`LICENSE`，Copyright 2026 OpenBiliClaw Contributors） |
| 主语言 | **Python**（shields `languages/top` 79.2%）；插件为 TypeScript |
| 关注度 | ungh **3838 Star / 2 关注 / 211 Fork**；shields **3.9k / 214**、**18 open Issue、30 贡献者**（2026-12-01 快照） |
| 时间 | **2026-03-07 创建**；`pushedAt` **2026-11-26**；`updatedAt` **2026-11-28** |
| 默认分支 | `main` |
| Release | **≥30**（ungh 返回 30 条上限，最新 tag `extension-v0.3.240`）；README 标注最新版本 **`v0.3.241`（2026-11-25）** |
| 文件数 | **2756** |
| 项目主页 | <https://whiteguo233.github.io/OpenBiliClaw/> |
| 关联仓库 | [OpenBiliClaw-mobile](https://github.com/whiteguo233/OpenBiliClaw-mobile)（Flutter 原生端）· [dsh-openbiliclaw](https://github.com/whiteguo233/dsh-openbiliclaw)（DSH 客户端插件） |

## 功能与形态

- **理解与推荐**：五层灵魂画像；兴趣 / 避雷探针；"朋友口吻"推荐理由；惊喜队列；主题配额 + 跨平台混排 + 小源保护的多样性策略。
- **内容源**：14 个内置平台 + 自定义网站 / RSS；自定义动态网站会用托管的 **Ego Lite**（macOS / Windows Beta）采集，需登录时可人工接管。
- **多端入口**：浏览器插件（侧边栏推荐 · 行为采集 · 同源只读任务）· 桌面 Web `/web` · 移动 Web `/m` · Flutter 原生 App · DSH 客户端插件。
- **Agent 联动**：内置 workspace skill 与 `agent-bridge/v2`，可被 OpenClaw / Hermes / DSH 等宿主接管（主动惊喜推送 · 主动追问兴趣 · 按需点播）。
- **模型与向量**：预置免费模型（Qwen）+ 云端 / 本地 BGE-M3；多实例模型路由与故障切换；LLM 成本目录与每日 CNY 上限（README 注明）。
- **收藏 / 历史**：本机优先的收藏与稍后看（自动同步默认关闭）；近 30 天历史三端统一可查。
- **迁移**：桌面端 `.obcbackup` 一键导出 / 导入（含校验与回滚保护）。
- **部署方式（README 列出）**：桌面安装包（macOS `.dmg` / Windows `Setup.exe`）· Docker Compose · Shell / PowerShell 脚本 · 源码 + `uv`；另有"让 AI 编程助手照着文档部署"的方式。

## 使用前需要注意

- **⚠️ 平台账号与登录态边界**：核心能力依赖**已登录的浏览器插件**读取各平台页面与会话；README 声明"不保存密码、不绕过登录、账号周期回拉默认关闭"，但"能读到多少"取决于插件与你授权的边界，涉及各平台 ToS 与账号安全，需自行判断。
- **⚠️ 免费模型来自第三方赞助**：README 注明模型算力由**硅基流动（SiliconFlow）**提供免费额度；第三方服务的可用性、额度与条款不由本项目控制。
- **⚠️ 用云端模型时数据会出本机**：若配置或启用云端 LLM / embedding，任务所需的文本与画像上下文会发送给所选模型服务商（README《隐私速览》）。
- **⚠️ 迁移包含明文敏感信息**：README 称 `.obcbackup` 迁移包**不含**源机 API 密码与设备密钥，但其中的**模型 API Key、Cookie 与画像为明文**，只在可信设备间传递。
- **⚠️ 默认只启用 B 站**：其余 13 个来源需手动逐一开启；开启即意味着插件会在对应站点采集。
- **⚠️ README 含社区与推广信息**：QQ 群、Discord、LINUX DO 讨论帖、Gitee / AtomGit / 123 云盘镜像等；阅读时注意区分"项目说明"与"社群 / 分发渠道"。
- **⚠️ 采集方式随平台改版易失效**：README 逐平台标注了接入与认证边界（不同平台走插件 / 后端 API / 匿名 Feed），平台一侧改动可能导致某个源失效。
- **⚠️ 关注度与功能均为文档核验**：ungh 3838 Star vs shields 3.9k，两源略有差异；**未安装、未运行、未复现**任何推荐效果或测试数量。

## 什么时候会再看

- 想参考"**本地画像 + 插件采集 + 多端入口 + Agent 联动**"这套内容发现架构时。
- 想对照"**平台推荐 vs 本地 Agent 主动找内容**"两种信息获取范式时。
- 需要给 dsh / OpenClaw / Hermes 这类宿主接入"内容发现"能力的现成案例时。
- 研究"**浏览器插件复用登录态做只读采集**"的边界声明写法时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同属"把多平台内容聚到一起"，机制不同**：[newsnow：实时热点新闻聚合阅读器](newsnow-实时热点新闻聚合阅读器.md)——那是**公共热点聚合**（无画像、无登录态、面向所有人）；本篇是**个性化发现**（本地画像 + 复用你的登录态，只为你一个人）。可对照"**聚合公共服务端热点**"与"**本地画像驱动的个性化取回**"两种路线。
- **同为"把你关注的源收成一份简报"，采集方式不同**：[Horizon：把自己关注的源收成一份每日新闻简报](Horizon-把自己关注的源收成一份每日新闻简报.md)——那主要走 **RSS / 订阅源**并生成简报；本篇主要走**平台 + 浏览器登录态**采集并做画像推荐。可对照"**拉公开 Feed**"与"**读登录态页面**"两种取数方式，以及两者对"数据留在哪里"的写法。
- **同样依赖"真实浏览器登录态"给 Agent 用**：[bb-browser：把真实浏览器登录态给 Agent 当 API 的 CLI 与 MCP](bb-browser-把真实浏览器登录态给Agent当API的CLI与MCP.md)——那是把登录态封装成 CLI / MCP 给 Agent 调用的**通用底座**；本篇是把登录态用于"内容发现"的**具体应用**。两者是"取数能力"与"上层玩法"的关系。
- **同样用共享浏览器做采集**：[ego-lite：给 AI Agent 用的共享浏览器](ego-lite-给AI-Agent用的共享浏览器.md)——本篇 README 明确提到自定义网站采集会**托管 Ego Lite**；可对照"**给 Agent 用的浏览器底座**"如何被具体应用嵌进来。
- **同处 DSH 插件生态**：[deepseek-harness：DeepSeek 开源 Agent 框架](deepseek-harness-DeepSeek开源Agent框架.md)——本篇有独立的 **DSH 客户端插件**（`dsh-openbiliclaw`，注册 22 个 Agent Bridge 工具）。可对照"**宿主框架**"与"**把某一垂直能力做成宿主插件**"的分工。

## 参考来源

- 项目仓库与 README（中文，约 38.6 KB）：https://github.com/whiteguo233/OpenBiliClaw
- 英文 README：https://github.com/whiteguo233/OpenBiliClaw/blob/main/README_EN.md
- 项目主页：https://whiteguo233.github.io/OpenBiliClaw/
- 隐私说明：https://github.com/whiteguo233/OpenBiliClaw/blob/main/docs/privacy.md
- 许可（MIT）：https://github.com/whiteguo233/OpenBiliClaw/blob/main/LICENSE
- 关联仓库：https://github.com/whiteguo233/OpenBiliClaw-mobile · https://github.com/whiteguo233/dsh-openbiliclaw
- 元数据（Star / Fork / Watcher / 创建与推送时间 / 默认分支 / Release 列表 / 文件清单）：ungh.cc `repos`、`releases`、`files` 接口，2026-12-01

以上信息核验于 2026-12-01，仅阅读仓库文档与元数据，未安装运行，未复现任何功能或测试数量。
