# daily_stock_analysis：LLM 驱动的多市场股票智能分析系统

> 一个把"每日跑一次 AI 股票分析、再把结果推到你手机"做成 fork 即用的项目。值得记的是它的交付形态（GitHub Actions 零成本定时 + 多渠道推送 + 多数据源/多模型可换）与工程厚度；**它输出的"评分 / 买卖点位"是 LLM 生成的内容，不是投资建议**。

- 状态：草稿
- 最近核验：2026-11-24（阅读仓库 README、`LICENSE`、`THIRD_PARTY_NOTICES.md`、文件清单与元数据；**未 clone、未安装依赖、未运行、未审计源码**）
- 适用范围：Python 3.10+；支持 GitHub Actions / 本地 / Docker 三种部署；需自备 AI 模型 API Key，以及至少一个通知渠道的 Webhook

## 核心结论

它解决的是一个很具体的问题：**替你把"My 自选股今天怎么样"这件事自动化**——每天定时拉行情与新闻，交给大模型分析，生成一份分段的"决策仪表盘"（核心结论、评分、趋势、买卖点位、风险警报、催化因素、操作检查清单），再推送到企业微信 / 飞书 / Telegram / Discord / Slack / 邮箱。

三点值得单独记：

1. **交付形态是它的主要卖点**：README 的首选方式是"**Fork 本仓库 → 在 Secrets 里填 Key → 启用 Actions**"，跑在工作日 18:00（北京时间），非交易日与节假日自动跳过。这是"零成本 + 无需服务器"的关键，也解释了它异常的 Fork 数（见下）。
2. **数据源与模型都是可替换的多源**：AI 模型支持 Anspire / AIHubMix / Gemini / OpenAI 兼容 / DeepSeek / 通义千问 / Claude / 本地 Ollama；行情支持 TickFlow / AkShare / Tushare / Pytdx / Baostock / YFinance / Longbridge；新闻搜索支持 Anspire Search / SerpAPI / Tavily / 博查 / Brave / MiniMax / 自建 SearXNG；另有可选的社交舆情（Reddit / X / Polymarket，仅美股）。
3. **工程厚度明显高于同类"单脚本荐股"项目**：`docs/` 下 60+ 篇文档（`full-guide.md` 221 KB、`CHANGELOG.md` 286 KB、`LLM_CONFIG_GUIDE.md` 66 KB），`tests/` 下数百个测试文件（个别 200 KB+），8 条 GitHub Actions 工作流。

**我的判断**：这类工具最需要警惕的不是它"跑不跑得起来"，而是它输出的形态——示例仪表盘直接给出评分与"买卖点位"，读起来很像操作建议。README 末尾有免责声明（仅供学习研究、不构成投资建议），但**输出本身很容易被当成信号**，这一点在使用前必须先想清楚。真正可迁移的部分是它的工程做法：把"每日跑一次 + 从 Secrets 读配置 + 推送到即时通讯"做成一键部署的形态。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [ZhuLinsen/daily_stock_analysis](https://github.com/ZhuLinsen/daily_stock_analysis) |
| 许可证 | **MIT**（根目录 `LICENSE` 1,066 B，© 2026 ZhuLinsen）。**但许可分层**：`THIRD_PARTY_NOTICES.md` 明说 `src/services/screening/**/*.py` 与 `src/services/screening/strategies/*.yaml` 取自同作者的 **AlphaSift（Apache-2.0）**，已修改并整合，许可副本在 `src/services/screening/LICENSE` |
| 技术栈 | Python 3.10+（shields 顶层语言 Python **78.8%**）、FastAPI、Jinja2 模板、Docker；另有桌面端打包脚本 |
| 关注度 | **73,777 Star / 58,102 Fork / 283 订阅**（ungh，2026-11-24；shields 同期显示 74k Star / 58k Fork）、**28 个开放 Issue、贡献者 147** |
| 维护状态 | **2026-01-10 创建**、pushed **2026-11-23**（活跃）；默认分支 `main`；**30 个 Release**（最新 `v3.35.0`，2026-11-16）；ungh 文件清单 **1,335 项** |
| 仓库根目录要点 | `main.py`（91 KB 入口）、`.env.example`（**62 KB**，配置项极多）、`AGENTS.md` / `SKILL.md`（供 AI 客户端接入的约定文件）、`CITATION.cff`、`THIRD_PARTY_NOTICES.md` |
| 工作流 | 8 条：`ci.yml`、`00-daily-analysis.yml`（每日分析）、`release.yml`、`ghcr-dockerhub.yml`、`auto-tag.yml`、`network-smoke.yml`、`pr-review.yml`、`stale.yml` |

> 口径说明：关注度数据取自第三方镜像 ungh.cc 与 shields.io，两者本次一致；仓库实际数字以你打开 GitHub 页面时为准。

## 功能特性（README 自述）

| 能力 | 覆盖内容 |
| --- | --- |
| AI 决策报告 | 核心结论、评分、趋势、买卖点位、风险警报、催化因素、操作检查清单 |
| 多市场数据聚合 | A股、港股、美股、ETF；行情、K 线、技术指标、资金流、筹码、新闻、公告与基本面 |
| Web / 桌面工作台 | 手动分析、任务进度、历史报告、完整 Markdown、回测、持仓、配置管理、浅色/深色主题 |
| Agent 策略问股 | 多轮追问，11 种内置策略（均线金叉、缠论、波浪理论、趋势、热点题材、情绪周期等），覆盖 Web / Bot / API；支持自定义策略文件 |
| 智能导入与补全 | 图片、CSV/Excel、剪贴板导入；股票代码/名称/拼音/别名补全 |
| 自动化与推送 | GitHub Actions、Docker、本地定时、FastAPI 服务，推送到企业微信/飞书/Telegram/Discord/Slack/邮件 |

仓库还带两个同作者的相关项目（README 明确列出，当前独立维护）：`AlphaSift`（多因子选股与全市场扫描）与 `AlphaEvo`（策略回测与自我进化）。

## 使用前需要注意

- **⚠️ 输出不是投资建议**：示例仪表盘含"评分 / 买卖点位 / 操作检查清单"，是 LLM 基于爬到的数据生成的文本；README 有免责声明（仅供学习研究、不构成投资建议），但**形式的确定性容易让人误当信号**。本笔记未运行、未验证任何分析质量。
- **⚠️ 必须自备 Key，且不要把 Key 提交进仓库**：至少配一个 AI 模型 Key 和一个通知渠道 Webhook，且要放进自己 fork 的 Secrets。README 里推荐的模型/搜索服务多为商业 API（部分带返利码）。
- **⚠️ 许可分层**：整体 MIT，但 `src/services/screening/**` 是 **Apache-2.0 衍生**（来自同作者 `ZhuLinsen/alphasift`）。二次开发或再分发前，应按 `THIRD_PARTY_NOTICES.md` 保留来源与许可声明。MIT 只解决代码许可，不解决"AI 输出被当作投资建议"的责任。
- **⚠️ README 含赞助与合作推广**：开头即有赞助商位与带推广码的链接（Anspire / SerpAPI / AIHubMix 等），并把这些列为"推荐"数据源/模型。**对推荐的中立性要打折**，需要时自行比价与比较。
- **⚠️ 关注度需谨慎解读**：**Fork 数（58,102）逼近 Star 数（73,777）**，比例远高于一般项目——这与"官方推荐的用法就是 Fork 后跑 Actions"直接相关，**不代表代码质量或分析有效性**（此为本笔记的判断）。
- **⚠️ 上手成本主要在配置**：`.env.example` 62 KB、`full-guide.md` 221 KB，数据源与渠道组合多；README 引 `docs/data-source-stability.md` 说明数据源稳定性与降级，本笔记未验证任何数据源当前可用性（如 Tushare 需积分/权限）。
- **⚠️ 项目极活跃、变动快**：2026-01-10 创建，9 个多月已发 30 个 Release；引用具体配置项 / 路径时应以你拉到的版本为准。
- 本笔记**未 clone、未安装依赖、未运行、未配置任何 Key、未审计源码**，以上均为 README 与元数据信息。

## 什么时候会再看

- 想搭"**每日自动跑一次分析、再推送到即时通讯**"的个人流水线时：看它怎么把配置拆进 Secrets + GitHub Actions，做到 fork 即用。
- 想参考"**多数据源 + 多模型 + 多通知渠道**"的优先级与降级设计时（`docs/data-source-stability.md`、`docs/llm-providers.md`、`docs/notifications.md`）。
- 想研究"**把 LLM Agent 接到行情 / 新闻工具上做多轮问股**"的工程形态时（`docs/agent-stream-events.md`、`docs/agent-trajectory-eval.md`、`docs/multi-strategy-contract.md`）。
- 想对照"**AI + 交易**"的其它形态（多 Agent、回测引擎、研究 Agent 骨架）时，见下方相关笔记。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同为"LLM 做金融分析"但形态不同**：[ai-hedge-fund](ai-hedge-fund-可回测与模拟盘的AI对冲基金引擎.md)——那是**可回测、带模拟盘**的基金引擎（含多角色 Agent 与回测口径）；本篇是**每日出报告并推送**的分析流水线，一个偏"策略验证"，一个偏"日常提醒"。
- **同为"多 Agent 金融"框架**：[TradingAgents](TradingAgents-把交易公司搬进多Agent的LLM金融交易框架.md)——那篇把交易公司组织成多角色 Agent 协作；本篇的 Agent 主要用于"策略问股"（11 种内置策略）。
- **同为"研究 Agent 的诚实度"参照**：[AgentQuant](AgentQuant-给研究Agent的失败感知实验骨架.md)——那篇追问的是"Agent 在变会挑实验，还是只是跑得更多"，并把未达成项明列为 open；可用来对照"**报告型工具**"与"**可测量研究骨架**"在自我评价上的差别。
- **同取 A 股数据**：[a-stock-data](a-stock-data-A股全栈数据工具包.md)——A 股全栈取数工具包（多数据源封成单文件 Skill）；本篇同样聚合 AkShare / Tushare 等多源，可对照"取数层"的两种封装方式。

- **同为"个人可自持的财务工具"，层次不同**：[sure：面向所有人（也由所有人共建）的开源自托管个人财务应用](sure-面向所有人的开源个人财务应用.md)——那篇是**自托管的个人财务应用**（记账 / 净资产 / 报表，AGPL-3.0，Maybe 的社区 fork），本篇是**每日出股票分析报告并推送的分析流水线**。可对照"**管你自己的钱**"与"**给你市场判断**"。
- **同为 LLM 多市场分析与推送，交付形态不同**：[PanWatch（盯盘侠）：自托管 AI 盯盘与多市场持仓助手](PanWatch-自托管AI盯盘与多市场持仓助手.md)——本篇是低成本 GitHub Actions 日报/推送流水线；PanWatch 是自托管 FastAPI + React 工作台，以持仓、提醒、模拟盘与 MCP/Agent 接口为中心，深度分析走 TradingAgents。

## 参考来源

- 项目仓库与 README（本项目功能、部署方式与示例输出取自这里）：https://github.com/ZhuLinsen/daily_stock_analysis
- 许可与第三方声明：`LICENSE`（MIT）、`THIRD_PARTY_NOTICES.md`（点明 `src/services/screening/**` 为 AlphaSift 的 Apache-2.0 衍生）、`src/services/screening/LICENSE`
- 详细文档入口：`docs/INDEX.md`、`docs/full-guide.md`、`docs/llm-providers.md`、`docs/notifications.md`、`docs/data-source-stability.md`
- 元数据（Star / Fork / 订阅 / 时间 / 文件数 / Release）：ungh.cc 与 shields.io，2026-11-24
- 相关项目（README 列出，本仓库未单独收录）：https://github.com/ZhuLinsen/alphasift 、https://github.com/ZhuLinsen/alphaevo

以上信息核验于 2026-11-24。**未 clone、未运行、未验证任何分析产出**；功能与效果均为 README 自述。
