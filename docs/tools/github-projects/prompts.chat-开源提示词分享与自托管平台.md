# prompts.chat：开源提示词分享与自托管平台

> 记录它"既是内容、也是平台"的双重身份——**前身是 Awesome ChatGPT Prompts 的"世界最大开源提示词库"（`prompts.csv` 实测 3,173 条），同时是一套可私有部署的站点源码**；并必须先分清的两条边界：**它是双许可**（**代码 MIT、提示词内容 CC0**），以及**仓库本身不带任何 Release/预编译产物**，要用得靠 `npx` 脚手架与自托管。

- 状态：草稿
- 最近核验：2026-11-24（阅读 `main` 分支 README 全文（284 行 / 约 12.7 KB）、`LICENSE` 与 `LICENSE-MIT`/`LICENSE-CC0`、下载 `prompts.csv`（约 11.7 MB）用 `Import-Csv` 统计记录数、完整文件清单与 ungh.cc / shields.io 元数据、Release 列表；**未 clone、未安装依赖、未启动站点、未连接数据库、未审计源码**）
- 适用范围：**可自托管的 Web 应用（Next.js）+ 提示词数据集**；配套 **CLI（npm）、Claude Code 插件与 MCP 服务器**；官方同时运营托管站点 <https://prompts.chat>

## 核心结论

**项目自述（事实）**：prompts.chat 的描述是"**f.k.a. Awesome ChatGPT Prompts。分享、发现并收藏社区提示词。免费开源——可为你的组织自托管，享有完全的隐私。**"README 顶部自称"**The world's largest open-source prompt library for AI**"，并标注"**formerly known as Awesome ChatGPT Prompts**"。所以它**同时是两样东西**：

1. **一份提示词内容**：`prompts.csv` / `PROMPTS.md` 是可直接取用的提示词数据；我在 2026-11-24 实测 `prompts.csv`（约 11.7 MB，列 `act,prompt,for_devs,type,contributor`）**共 3,173 条记录**。README 还提供 Hugging Face 数据集（`fka/prompts.chat`）作为另一种分发格式。
2. **一套平台源码**：一个 **Next.js + PostgreSQL** 的可私有部署站点，提供提示词浏览、搜索、收藏、用户提交与审核、Bots / Bot Teams、多语言、认证等能力，可用 `npx prompts.chat new my-prompt-library` 或 `git clone` 起来。

**三条最值得记的点：**

1. **双许可，而且代码与内容各一份。** `LICENSE` 原文：**源码与站点自撰内容**（`src/`、`prisma/`、`scripts/`、所有配置/构建文件，**含交互书 `src/content/book/`**）为 **MIT**（`LICENSE-MIT`，署名 **`Copyright (c) 2022-present Fatih Kadir Akin and contributors`**）；**提示词内容与数据**（`prompts.csv`、`PROMPTS.md`、用户提交的提示词文本）**以 CC0 1.0 献给公共领域**（`LICENSE-CC0`）。因此 **shields 的 license 徽章返回 `not identifiable by github`**（GitHub 识别不出双许可）。
2. **仓库没有预编译产物。** ungh 显示 **Release 数为 0**，即**不提供安装包**；分发走 **npm / `npx prompts.chat`（CLI）**与**自托管**。集成入口包括：**CLI**、**Claude Code 插件**（`/plugin marketplace add f/prompts.chat`）、以及 **MCP 服务器**（远程 `https://prompts.chat/api/mcp`，或本地 `npx -y prompts.chat mcp`），MCP 工具覆盖 prompts、skills、bots 与 bot teams。
3. **它是"网站即产品"的形态。** 官方既运行托管站点 <https://prompts.chat>（含 `/prompts`、`/bots`、`/bots/teams`、`/kids`、`/docs/api`），又把这套站点的**完整源码**开放给你**自托管到自己的组织内、带自定义品牌/主题/认证**；README 还常挂出一本付费电子书（`Art of ChatGPT Prompting`，走 Gumroad）与赞助商/捐赠入口。

**我的判断（未经实测）**：这是一个**"老牌内容仓库 演进为 SaaS 级开源应用"**的典型——**内容（CC0 的 3,173 条提示词）**是其长期影响力来源（Forbes/Harvard/Columbia 引用、Hugging Face 数据集），**平台（MIT 的 Next.js 站点）**则是近年新增的自托管诉求。**我不建议把它当"开箱即用的软件下载"**：它没有 Release、没有安装包，**要么用官方托管服务/CLI/MCP，要么自己部署数据库与 OAuth**。提示词**内容质量与合规参差**（社区提交、且含"越狱/角色扮演"类），**CC0 只解决版权授权、不保证准确或安全**。所有功能、数字与协议口径**均照录 README、元数据与我实测的 `prompts.csv`，我未 clone、未部署、未审计源码**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [f/prompts.chat](https://github.com/f/prompts.chat) |
| 描述 | "f.k.a. Awesome ChatGPT Prompts. Share, discover, and collect prompts from the community. Free and open source — self-host for your organization with complete privacy." |
| 归属 | 组织 `f`（作者 **Fatih Kadir Akin**，`LICENSE-MIT` 署名 `Copyright (c) 2022-present Fatih Kadir Akin and contributors`）；站点 `prompts.chat`；含 Hugging Face 数据集、Gumroad 书、Sponsors 与 Discord 等运营元素 |
| 许可证 | **双许可**：**MIT**（`src/`、`prisma/`、`scripts/`、配置/构建文件，**含交互书 `src/content/book/`**；见 `LICENSE-MIT`）+ **CC0 1.0 Universal**（`prompts.csv`、`PROMPTS.md`、用户提交提示词；见 `LICENSE-CC0`）。`LICENSE` 为总说明；**shields 徽章返回 `not identifiable by github`**（GitHub 无法识别双许可）。见"使用前需要注意"① |
| 主语言 | **MDX 45.5%**（shields.io `languages/top`，2026-11-24）；另有 TypeScript（Next.js 应用）等 |
| 技术栈 | **Next.js + TypeScript + PostgreSQL（Prisma，`prisma/` 62 文件）** · 国际化 `next-intl`（`messages/` 17 文件）· 认证 GitHub / Google / Azure AD · 对象存储（S3 / DigitalOcean Spaces）· AI 插件（OpenAI 兼容 embeddings、fal、wiro 媒体生成）· Sentry · Vitest · MDX 内容 · **CLI / Claude Code 插件 / MCP 服务器** |
| 关注度 | **178,298 Star / 22,731 Fork / 1,681 Watcher**（ungh.cc，2026-11-24）；开放 Issue **29**、贡献者 **303**（shields.io，2026-11-24） |
| 维护状态 | **2022-12-05 创建**；ungh 报 `pushedAt` 2026-11-23、`updatedAt` 2026-11-23，`last-commit` 徽章 "today"（**持续活跃**，近 4 年仍在迭代） |
| 默认分支 | `main` |
| 发行版 | **0 个 Release**（ungh.cc，2026-11-24；**未达 ungh 的 30 条上限，故视为完整**）→ **无预编译产物**；分发走 **npm / `npx prompts.chat`** 与**自托管** |
| 体积 / 目录 | `main` 分支 **1,888 个文件**；顶层 `src`（1,581）、`public`（100）、`prisma`（62）、`packages`（55）、`messages`（17）、`scripts`（13）、`plugins`（9）、`.github`（7）、`docker`（2）；根目录含 `README.md`、`LICENSE` / `LICENSE-MIT` / `LICENSE-CC0`、`SELF-HOSTING.md`、`DOCKER.md`（见 README）、`GOVERNANCE.md`、`CLAUDE-PLUGIN.md`、`CLAUDE.md`、`prompts.csv`（约 **11.7 MB**）、`PROMPTS.md` |
| 官网 / 文档 | 站点 <https://prompts.chat>（`/prompts`、`/bots`、`/bots/teams`、`/kids`、`/docs/api`）；自托管 `SELF-HOSTING.md` / `DOCKER.md`；Hugging Face 数据集 `fka/prompts.chat` |

## 它是内容还是平台？（README 自述）

**两者都是**，README 把能力拆成几块：

- **提示词库**：浏览 <https://prompts.chat/prompts>；数据格式有 `prompts.csv`、`PROMPTS.md`、Hugging Face 数据集；贡献者在站上提交后会**自动同步**回仓库。
- **Bots 与 Bot Teams**：托管"常驻 AI Agent"及其协作团队（如 OpenClaw / Hermes Agent / Grok Bot），每页有各平台安装说明、所需算力（**cloud / 用户本机 / 两者**）、配对关系、点赞、评论与变更请求；团队以交互图呈现，可一次性安装全队；也提供 JSON：`GET /api/teams?sort=newest`（或 `oldest`/`upvotes`，分页 `page`、`perPage`）。
- **交互式《提示词之书》**：31+ 章、17 种语言的免费交互指南（含 chain-of-thought、few-shot、AI Agent，及"从 prompt 到 team"、常驻 bots、计算机使用、软件工程等新章），源码在 `src/content/book/`。
- **Prompting for Kids**：面向 8–14 岁的游戏化提示词入门（<https://prompts.chat/kids>）。
- **自托管**：`npx prompts.chat new my-prompt-library`（脚手架）或 `git clone … && npm install && npm run setup`（向导配品牌/主题/认证/功能）；**推荐数据库 PostgreSQL**（托管库推荐 Neon）；集成手册 `SELF-HOSTING.md`、`DOCKER.md`。
- **集成**：CLI `npx prompts.chat`；Claude Code 插件；MCP 服务器（远程 `https://prompts.chat/api/mcp` / 本地 `npx -y prompts.chat mcp`），工具覆盖 prompts、skills、bots 与 bot teams。

## 使用前需要注意

**① 双许可，别把两句许可混成一句。** 代码与站点自撰内容是 **MIT**（宽松，可闭源衍生）；但**提示词内容/数据是 CC0**（公共领域，几乎无约束）。**两者不是同一个许可**，且 shields 徽章显示"GitHub 无法识别"——**看到"not identifiable"不要误判为"无许可"**。若你要复用提示词，按 **CC0**；要复用站点代码，按 **MIT**。

**② 没有 Release、没有安装包，不能"下载即用"。** 要得到站点，只能**自托管**：需要 **Node 环境 + PostgreSQL + 认证配置（OAuth）+ 可能的对象存储/AI provider Key**，属于**有一定运维成本**的部署，而非解压即用。想轻量用，走**托管站点 / CLI / MCP**。

**③ 内容质量与合规参差，CC0 不等于"可信/安全"。** `prompts.csv` 是 3,173 条**社区提交**的提示词，质量不一，且包含**越狱 / 角色扮演**类内容；**CC0 只处理版权授权，不担保准确性、安全性或适用性**。投入正式流程前请自行筛选。

**④ 托管站点是第三方服务；自托管才谈"完全隐私"。** 官方一句话强调"self-host for your organization with complete privacy"——**隐私承诺指向"你自己的部署"**；若直接用 `prompts.chat` 托管站点或远程 MCP，数据落在官方服务器上。**选哪种，取决于你的隐私要求。**

**⑤ 商业/云语境。** 仓库由作者运营，含**赞助商**、**付费电子书（Gumroad）**、GitHub Sponsors 与社区渠道；未见独立"企业版"标签，但**托管服务 + 自托管 + 周边商业**并存，长期走向未在仓库中承诺。

**⑥ 未 clone、未部署、未审计。** 以上功能、集成与数字来自 README、文件清单、元数据，以及我**对 `prompts.csv` 的实测（3,173 条）**；我**没有安装依赖、没有启动站点、没有连接数据库、没有审计源码**，不保证在特定环境可用或行为一致。

## 什么时候会再看

- 想给**团队/组织找一套可自托管、可私有化的提示词库平台**时，先来查它的自托管方式与许可（MIT 代码 + CC0 内容）。
- 想**批量取用提示词数据**时：`prompts.csv`（实测 3,173 条）/ Hugging Face 数据集 / MCP 服务器三条入口。
- 想对比"**提示词库**"与"**提示词优化器**""**越狱手册**"等不同定位时（见下方相关笔记）。
- 想复盘"**双许可（代码 MIT + 内容 CC0）**"这类许可边界该怎么记（含 shields "not identifiable" 的正确读法）时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同为"提示词工程工具"，但定位不同**：[prompt-optimizer：提示词优化器](prompt-optimizer-提示词优化器.md)——那是**帮你改写/优化单条提示词**；本篇是**沉淀与分享提示词的库/平台**。可对照"**生成优化**"与"**收集分发**"。
- **同为"提示词集合"，但用途与授权不同**：[jailbreaks：大模型越狱提示词集合](jailbreaks-大模型越狱提示词集合.md) 与 [PromptJailbreakManual：Prompt 越狱手册](PromptJailbreakManual-Prompt越狱手册.md)——那两者聚焦**越狱/绕过**；本篇是**面向通用用途的社区提示词库**（且内容按 CC0 授权）。**三者的内容授权与合规面可合看。**
- **同为"以库/资产形态分发、并可被多种工具安装"**：[agency-agents：326 个 AI 专家角色的 Agent 定义库与多工具安装器](agency-agents-326个AI专家角色的Agent定义库与多工具安装器.md)——那是**Agent 角色定义库 + 多工具安装器**；本篇也把"提示词/技能/bots"做成 **CLI + 插件 + MCP** 多入口分发。可对照"**库如何进入你的工具链**"。
- **同为"开源自托管、供组织私有部署的平台"**：[docuseal：开源自托管电子签名与 PDF 表单平台](docuseal-开源自托管电子签名与PDF表单平台.md)——那是**文档签署**；本篇是**提示词库**。两者都在回答"**开源项目如何让你把服务搬回自己机房**"。
- **同为"提示词 / 玩法仓库"**：[muse-skills：300 条中文 Muse 技能合集](muse-skills-300条中文Muse技能合集.md)——本篇是可自托管的**提示词分享平台**（社区、可检索）；那篇是**单作者整理的一份静态清单**。可对照"**平台化沉淀**"与"**单仓库清单**"。

## 参考来源

- 仓库主页与 README 全文（约 12.7 KB / 284 行，核验日期 2026-11-24）：https://github.com/f/prompts.chat
- 许可证：`LICENSE`（双许可说明）、`LICENSE-MIT`（MIT，`Copyright (c) 2022-present Fatih Kadir Akin and contributors`）、`LICENSE-CC0`（CC0 1.0 全文），核验日期 2026-11-24
- 提示词数据实测：`https://raw.githubusercontent.com/f/prompts.chat/main/prompts.csv`（约 11.7 MB；`Import-Csv` 计得 **3,173 条**，列 `act,prompt,for_devs,type,contributor`），2026-11-24
- 元数据（Star / Fork / Watcher / 创建与推送时间 / 默认分支 / Release 列表 / 文件清单）：ungh.cc `repos`、`releases`、`files` 接口，2026-11-24
- 徽章值（license / stars / forks / issues / contributors / languages·top / last-commit / created-at）：shields.io，2026-11-24
- 站点与文档（README 指向）：https://prompts.chat 、`/prompts`、`/bots`、`/kids`、`/docs/api`；`SELF-HOSTING.md`、`DOCKER.md`、`CLAUDE-PLUGIN.md`；Hugging Face 数据集 `fka/prompts.chat`
