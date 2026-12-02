# modsearch：给 DSH 补联网搜索的免费插件

> 记住三点：**默认免费**（Firecrawl keyless，1000 额度/月）、**免注册免 API key**、**多引擎自动故障转移**；它给不能联网的模型（如 DeepSeek、GLM）补上网页搜索 / X 搜索 / 单页抓取，并把结果以**结构化 JSON 证据**（含 `uncertainty` 字段）返回给会话。

- 状态：草稿
- 最近核验：2026-12-01（阅读 `main` 分支 `README.md`、`LICENSE`、文件清单（144 项）、ungh.cc / shields.io 元数据；**未 clone、未安装、未运行**）
- 适用范围：**DeepSeek Harness（dsh）** 生态（作为原生插件接入 dsh 自带 `web_search` / `read_page`）；也可作为 Skill 装进 Claude Code / Codex / OpenCode / Pi；需要 Node.js 运行环境（npm 包 `@liustack/modsearch`）

## 核心结论

**事实：**
- 仓库 `liustack/modsearch`，README 标题 **`ModSearch`**；description 为 `🥇 The strongest free web search plugin for DeepSeek Harness, and the search bridge for every model without native web access. Free, no signup, no API key. …｜🥇 全网最强的 DeepSeek Harness 免费联网搜索插件，免费免注册免 API key。为不能联网的模型补上搜索，问网页或 X，拿回结构化 JSON 证据（搜索、抓取、引用）。`
- README 自述定位：**"In the chat app your model can search the web. On the API it cannot. ModSearch puts the web back: web search, X search, page fetch."**——面向**自身没有联网能力的模型**，提供**网页搜索、X（Twitter）搜索、单页抓取**。
- **默认引擎是 Firecrawl 的 keyless 层**（自述 **1,000 free credits/month**，无需账号、API key 或信用卡），**装好即用**；README 给出的引擎清单：**Firecrawl（默认）· Keenable · You.com**（三者 keyless，零配置）· **Antigravity CLI** · **Tavily** · **Exa** · **Grok（X）** · **local**（内置页面抓取），**多引擎自动故障转移**。
- **每个引擎可配多把 key 并轮换**：Tavily / Exa / Firecrawl / Keenable 支持逗号分隔的多 key，鉴权 / 限流 / 额度失败时先换 key 再走引擎回退。key 可写进 `~/.modsearch/config.json`（权限 0600，展示时打码），或走环境变量（`TAVILY_API_KEY`、`EXA_API_KEY`、`FIRECRAWL_API_KEY`、`KEENABLE_API_KEY`）。
- **它既是 Skill，也是 dsh 原生插件**：拿到 INSTALL.md 后，若识别到 dsh 会改用原生插件形态，让 dsh 自带的 `web_search` 直接跑在 modsearch 的引擎链上；否则走 Skill（`npx skills add liustack/modsearch`），可装在 Claude Code、Codex、Pi、OpenCode。
- README 明确附带 **`uncertainty` 字段**：开放式提问返回若干带来源的条目时，会附一句"哪些细节来自聚合、值得二次核对"的说明。
- README「Contributing」写明：**本仓库不接受 PR**，由作者一人维护、逐行人工审查；贡献方式是提 Issue 或 Fork（MIT 下可自行修改发布）。
- README「Security」一节提到 **SSRF 防护、DNS-rebinding 防护、不可信输入处理**；并说明 Clash / mihomo 等 fake-IP 模式（`198.18.0.0/15`）开箱可用。
- 许可 **MIT**（`Copyright (c) 2026 Leon Liu (liustack)`）；主语言 **TypeScript 80.1%**。

**判断：**（我的评估，未实测）
- **它的卖点是把"联网"这条链路做成"一个免费、即插即用的聚合入口"**：单看某个 keyless 引擎都不新鲜（Firecrawl / You.com 等本就提供免密钥额度），但 modsearch 把**多引擎 + 自动回退 + key 轮换 + 统一结构化输出**打包成"一次安装、模型即可搜索"，对**本身没有联网能力的模型**（README 直接点名 DeepSeek、GLM）是低门槛补位。
- **"免费"取决于上游的 keyless 配额与 IP 共享**：README 里 Keenable（1,000 请求/小时/IP）、You.com（100 搜索/天/IP）都注明**同 IP 共享**；这些额度**不在本仓库控制内**，会随上游策略变动——所谓"免费即用"更像"**当前上游给够了免密钥额度**"。
- **单人维护 + 不接受 PR** 是一体两面：好处是"逐行人工审查、行为一致"；代价是**扩展与修复全靠作者**，社区只能提 Issue。
- **可信度：** README 写得克制（明确标注上游条款自负、作者无背书），且有 `evals/`、`docs/`、`skills/` 等目录信号；但本文**未 clone、未安装、未运行、未实测任何引擎**，所有行为描述均来自 README 与元数据。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [liustack/modsearch](https://github.com/liustack/modsearch) |
| 描述 | `🥇 The strongest free web search plugin for DeepSeek Harness, and the search bridge for every model without native web access. Free, no signup, no API key. …｜🥇 全网最强的 DeepSeek Harness 免费联网搜索插件，免费免注册免 API key。为不能联网的模型补上搜索，问网页或 X，拿回结构化 JSON 证据（搜索、抓取、引用）。` |
| 许可证 | **MIT**（`Copyright (c) 2026 Leon Liu (liustack)`） |
| 主语言 | **TypeScript 80.1%** |
| 技术栈 | TypeScript / Node.js；npm 包 `@liustack/modsearch`；对 dsh 走**原生插件**形态，对其他宿主走 **Skill** 形态；CLI 驱动（`modsearch config ...`）；配置 `~/.modsearch/config.json` |
| 关注度 | **1060 / 44 / 1**（ungh.cc，Star / Fork / Watcher）；shields 报 **Star 1.1k、Fork 45、license MIT、last-commit last wednesday、created-at february** |
| 开放 Issue / 贡献者 | shields 报 **0 开放 Issue、1 贡献者** |
| 维护状态 | **2026-02-22 创建**；`pushedAt` **2026-11-25**（`updatedAt` 2026-11-30） |
| 默认分支 | `main` |
| 发行版 | **30**（ungh 快照，最新 **`v5.10.17`**，2026-11-25） |
| 体积 | **144** 文件（ungh 文件清单，属下界；目录分布：`src` 64、`assets` 12、`evals` 11、`docs` 11、`skills` 11、`dsh` 6、`scripts` 6、`.github` 6） |

## 功能与形态

- **三类能力**：网页搜索 · X（Twitter）搜索（需装 Grok Build 并登录）· 单页抓取（`read_page`）。
- **引擎与免密钥层**：Firecrawl（默认，keyless 1,000 credits/月）· Keenable（keyless 1,000 请求/小时/IP）· You.com（keyless 100 搜索/天/IP）零配置；Antigravity CLI（浏览器登录）· Tavily · Exa · Grok（X）· `local`（内置抓取）按需开启。
- **故障转移与 key 轮换**：多引擎配置即自动回退（best first）；单引擎多 key 逗号分隔，鉴权 / 限流 / 额度失败先换 key 再回退。
- **接入形态**：dsh 上为**原生插件**（`dsh plugin --profile web add @liustack/modsearch@5.10.17`，dsh 自带 `web_search` 跑在引擎链上）；其他宿主为 **Skill**（`npx skills add liustack/modsearch`）。
- **可自托管 / 兼容端点**：README 说明 Tavily / Exa / Firecrawl / Keenable 兼容的第三方或自托管端点可用 `modsearch config set <engine>.baseURL <url>` 指向。
- **输出契约**：结构化 JSON 证据（搜索、抓取、引用），含 `uncertainty` 字段；具体 schema 见仓库 `skills/modsearch/references/output-schema.md`。
- **反网络滥用防护**：README 提到 SSRF 守卫与 DNS-rebinding 防护；`allowPrivateNetwork` 关闭时保留地址段默认拦截。

## 使用前需要注意

- **⚠️ "免费"是"上游给了免密钥额度"，不是本仓库兜底**：Firecrawl / Keenable / You.com 的额度都写在 README 里且**按 IP 共享**（You.com、Keenable 明确标注同 IP 共享），额度用完即触发回退或失败——**这些额度随上游策略变动，非项目可控**。
- **⚠️ 各上游引擎各有条款与配额，合规自负**：README「Disclaimer」明确，所驱动的 Antigravity CLI、Tavily、Exa、Firecrawl、Keenable、You.com、Grok Build **各带自己的条款与配额，遵守是你自己的责任**。
- **⚠️ 不接受 PR、单人维护**：README 明写仓库**不接收 pull request**，由作者一人维护——**修复与新引擎扩展的节奏取决于作者一人**，社区只能提 Issue 或自行 Fork。
- **⚠️ key 与自托管端点要注意存放**：key 落在 `~/.modsearch/config.json`（README 称 0600、展示打码），也可经环境变量注入；**自托管 / 第三方兼容端点意味着搜索内容会发给该端点**，需自行确认其可信度。
- **⚠️ dsh 桌面版与网页版安装路径不同**：README 说明桌面 App 只接受在自己窗口里添加插件（Plugins → Add plugin，填 `@liustack/modsearch`，不是 GitHub URL）；较早的 dsh 版本配置卡片位置也不同（Settings → Plugins → Plugin config）。
- **⚠️ 本文未做任何实测**：**未 clone、未安装、未运行、未调用任何引擎、未复现任何演示截图中的耗时**；引擎清单、额度、故障转移与输出结构均来自 README 与元数据。
- **⚠️ README 中的徽章、横幅、演示图与 Star History 均改写成纯文本或 https 绝对链接**，关注度数据为 **2026-12-01 快照**。

## 什么时候会再看

- 要给**自身不能联网的模型 / Agent**（尤其 dsh 生态）补一层**免密钥、多引擎、自动回退**的搜索与抓取时。
- 想参考"**多引擎聚合 + 自动故障转移 + 多 key 轮换 + 统一结构化输出**"这条链路的组织方式时。
- 想对照 dsh 生态里"**同一能力的不同接入通道 / 不同实现**"（原生插件 vs Skill vs 纯 CLI）时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **它就是给这个宿主写的插件，宿主见本篇**：[deepseek-harness：DeepSeek 开源的 Agent 框架](deepseek-harness-DeepSeek开源Agent框架.md)——那是官方自己做的插件化 Agent 框架（底层 Cordis）；本篇是跑在它之上、给模型补"联网"能力的一枚插件。
- **同属"给 Agent 的搜索能力"，定位与实现不同**：[argo：给 Agent 用的搜索与深度研究工具](argo-给Agent用的搜索与深度研究工具.md)——argo 是**自述 200+ 源、本地优先、带证据评分的检索 / 研究后端**（Python）；本篇是**面向 dsh 的免费多引擎搜索 / 抓取插件**（TypeScript），核心是"免密钥 + 自动回退"。可对照"**多源证据管线的深度研究**"与"**低门槛即插即用的联网补位**"。
- **收录它这类插件的目录**：[dsh-plugins-store：DSH 插件市场](dsh-plugins-store-DSH插件市场.md)——那是"有哪些 DSH 插件"的目录（含"已验证"流程说明）；可对照"**有哪些插件**"与"**这一枚怎么做**"。
- **同在"把网页变成 LLM 可用数据"，一个托管、一个聚合**：[firecrawl：把网站转成 LLM 可用数据的抓取 API](firecrawl-把网站转成LLM可用数据的抓取API.md)——Firecrawl 正是本篇的**默认 keyless 引擎**；可对照"**抓取 API 本体**"与"**把多个此类引擎聚合成一个插件**"。

## 参考来源

- 仓库主页与 README（核验日期 2026-12-01）：https://github.com/liustack/modsearch
- 许可证文件：`LICENSE`（MIT，`Copyright (c) 2026 Leon Liu (liustack)`）
- 元数据：ungh.cc（repos / files / releases）与 shields.io 徽章，2026-12-01

以上信息核验于 2026-12-01：上述功能、引擎清单与额度均来自 README 自述，Star / Fork / 时间可能变化。**未 clone、未安装、未运行、未审计源码**，文中功能与技术栈除 README 明确表述外均为文件清单推断或元数据，未经实测。
