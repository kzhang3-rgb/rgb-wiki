# PanWatch（盯盘侠）：自托管 AI 盯盘与多市场持仓助手

> README 自述为自托管的个人 AI 盯盘与持仓助手：把 A 股、港股、美股股票与场内 ETF 的持仓、行情、提醒、推送、模拟盘、定时 Agent 和多模型投研放进一个 FastAPI + React 工作台，并通过 MCP 与 Agent Skill 向外部助手开放受控接口，深度分析走 TradingAgents。

**状态：** 已整理，未 clone、未安装、未运行、未接入数据源或 AI 服务。

**最近核验：** 2026-12-29，以仓库 `main` 分支 README、docs、子包 README、包元数据与 ungh/shields 公开清单为准。

**适用场景：** 评估自托管个人多市场持仓与提醒工作台；了解 TradingAgents 如何嵌入产品化的投研流程；参考 MCP 读写权限分级、审计与多渠通知的边界；对比 LLM 投研的“工作台”“报告流水线”“量化研究”和“研究框架”几种形态。

## 核心结论

- **事实：它的主体是“持仓工作台”，不是又一个孤立的多 Agent 框架。** README 把 PanWatch 定位为自托管 AI 盯盘助手：多券商账户与持仓盈亏、自选、价格提醒、机会发现、模拟盘、消息推送、交易日定时 Agent、AI 深度分析、MCP 和 PWA/移动端测试入口都放在同一个应用里；用户的 AI Key 由自己配置，可接 OpenAI 兼容服务商或本地 Ollama。
- **事实：AI 分析在上层借力 TradingAgents，但产品里不只这一条研究路径。** README 与 `docs/tradingagents-flow.md` 自述当前锁定上游 TradingAgents v0.7.1：技术、情绪、新闻、基本面四类分析师并行，随后研究辩论、风险审查与组合经理，再把评级映射为买入/加仓/持有/减仓/卖出。仓库另有一个独立的 `packages/pan-investment-research`（LangGraph/Pydantic）投研包，文档明确它不导入 PanWatch、不读 DB、不发通知；两者不能混为一谈。
- **事实：数据面覆盖 A 股、港股、美股股票与场内 ETF，但行情依赖第三方公开数据源。** `packages/marketdata` 自述是可插拔供应商 + 主备故障转移 + TTL 缓存；示例链包括腾讯（主）、新浪（备）、东方财富（A 股/港股长历史兜底）、Stooq（美股兜底），YFinance 是可选的 extra。`docs/assistant-capabilities.zh-CN.md` 强调来源时间与获取时间分开，休市报价或旧交易日报价不能证明当前实时价。
- **事实：MCP 与 Agent Skill 是一等接口，权限按 PAT 分级。** 文档称实例提供 Streamable HTTP `/mcp`，默认 PAT 只读；`mcp:read` 与 `mcp:write` 为不同能力，JWT 不能访问 `/mcp`、PAT 不能访问普通 `/api/*`；按文档共列 24 个只读工具、10 个受控写工具、4 个内置 Prompt，并配官方 Agent Skill `skills/panwatch/SKILL.md`。能改账户、持仓、提醒的写工具，使“自托管”同时也是“自担权限与部署安全”。
- **判断：适合想要一个能自己养的多市场持仓/提醒底座的个人用户，而不是把它当自动交易或稳健收益系统。** 它的吸引力是工作台完整度与 Agent 接口，而不是收益证明；第三方抓取、模型评级、提醒配置与交易日历都带现实边界。README 自述、子包文档边界和“未实测”必须分开看。
- **判断：工程组织比功能清单更值得参考，成熟度则要打折。** `src/ARCHITECTURE.md` 把系统描述为“一个 FastAPI + 共享 DB 的模块化单体”，用 `bootstrap`、`platform`、`modules`、`web` 约束依赖方向，并用架构边界测试守卫；但仓库创建不足一年已有至少 30 个 Release、65 个 open Issue、11 位贡献者，文档还存在版本滞后（移动版升级说明仍写 0.24.2，而最新 Release 是 0.26.4）。生产或长期自用应锁定镜像版本并读变更。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | `TNT-Likely/PanWatch`，公开仓库，默认分支 `main` |
| 自述定位 | README.zh-CN.md：“PanWatch — 自托管 AI 盯盘助手”；管理 A/港/美股持仓，监控行情并提醒，经 TradingAgents 做深度分析，PWA/原生移动测试入口 |
| 许可证 | MIT；`LICENSE` 为 © 2026 sunxiao0721（1,068 字节），shields 同报 MIT |
| 关注度（核验日快照） | ungh.cc：2,741 Star、487 Fork、23 Watchers；shields：2.7k Star、487 Fork、65 open issues、11 contributors；主语言 shields `python 66.8%` |
| 时间线 | 创建 2026-01-23；最近更新 2026-12-28；最近 push 2026-12-28；ungh Release 列表返回 30 条（接口可能封顶，仅能确认至少 30 条） |
| 版本 / 发布 | 最新 Release `0.26.4`（2026-12-21）；读取的 Release 正文为空、资产列表为空；`frontend/package.json` 的 `0.1.0` 只是前端包版本，不代表项目版本 |
| 仓库规模 | ungh 文件清单 968 项（仅当下界）：`frontend/` 296、`src/` 260、`tests/` 190、`packages/` 112、`docs/` 42、`.github/` 22；扩展名计数 `.py` 537、`.tsx` 163、`.ts` 106、`.md` 47 |
| 技术栈 | README 与包元数据：FastAPI、SQLAlchemy、APScheduler、OpenAI SDK；React 18、TypeScript、Vite 5、Tailwind CSS、shadcn/ui；Docker 单服务；OpenTelemetry 可选且默认关闭 |
| 数据与市场 | A 股、港股、美股股票和场内 ETF 共用搜索、自选、持仓、提醒、行情、K 线；数据源层文档列 Tencent、Sina、Eastmoney、Stooq，YFinance 可选 |
| 本地开发环境 | README 自述 Python 3.11+、Node 24.14.0、pnpm 9.15.9；后端端口 8000，前端端口 5183 |
| 实测状态 | 仅阅读公开文档、文件列表与元数据；未 clone、未安装、未运行、未接数据源/AI、未跑测试、未审计全部源码 |

## 功能与形态

### 持仓、提醒与推送

- **持仓与账户**：README 自述支持多券商账户、跨账户汇总、成本/市值/浮盈亏/当日盈亏、交易风格与备注；碎股最多 8 位小数。自选、持仓、提醒共享同一标的搜索与行情入口。
- **价格提醒**：条件包含价格、涨跌幅、成交额、成交量、量比等，可以 AND/OR 组合；可限定交易时段或“交易日全天”，并配置冷却、日上限、重复模式（一次/重复）与到期时间（留空永不过期）。文档提醒：冷却 0 与日上限 0 会被保留，不等于“没有设置”。
- **推送渠道**：README 列 Telegram、企业微信、钉钉、飞书、Bark、Webhook。`docs/assistant-capabilities.zh-CN.md` 提醒“渠道保存不等于送达”，投递队列是至少一次语义，成功渠道不会因另一渠道失败而全部重发。
- **机会发现与模拟盘**：机会列表带候选、入场位、目标价与风险说明；模拟盘提供净值与绩效，可按市场交易时段检查成交。文档称模拟盘区分现金、购买力、已交收与待交收，A 股持仓有 T+1 约束，交收分别为 A 股 T+1、港股 T+2、美股 T+1；不模拟日内清算批次、提现截止、融资、换汇与券商垫资。
- **移动端**：PWA 可添加主屏；README 提到 iOS TestFlight 与 Android 封闭测试招募。移动端具体兼容性和发布节奏未实测，且升级说明明显滞后（见注意事项）。

### AI 投研与 TradingAgents

- **触发入口**：持仓页手动分析、交易日定时 Agent、盘中异动规则都可以触发深度分析；README 称一条完整推理链约 3–5 分钟起，实际取决于模型与配置。
- **TradingAgents 流程（文档自述）**：技术/情绪/新闻/基本面四类分析师并行 → 多空研究辩论 → 风险审查 → 组合经理；辩论与风控轮数可配。评级映射到买入/加仓/持有/减仓/卖出，解析不出评级时标记人工复核。
- **上游资产与记忆**：文档称锁定上游 TradingAgents v0.7.1，并另存上游决策日志；可按决策日后首个收盘计入持有期，在持有期结束且行情可用时，把相对基准表现与反思带入后续对该标的的分析。上游 ChatGPT 订阅登录入口未接入它的 UI，模型仍来自用户配置的服务商。
- **模拟盘联动默认关闭**：README 与流程文档称，开启后符合条件的买入/卖出建议才会写入模拟盘信号；模拟盘只用于演练，不等于真实成交或收益验证。
- **独立的投研子包**：`packages/pan-investment-research` 是另一套独立多 Agent 投研运行图。其 README 末段自述：测试脚本模型/回放资料不能当作真实模型质量或收益验证；`ready` 不表示收益保证或完整市场规则已核验；置信度不是校准后的收益概率；所有结果不代表下单授权；关键争议未解决或预算不足会返回人工复核。

### MCP、Agent Skill 与权限边界

- **MCP 入口**：`docs/mcp.zh-CN.md` 与 `server.json` 自述提供 Streamable HTTP `/mcp`，支持标准 MCP 连接与受保护资源元数据；对外以 Personal Access Token（PAT）鉴权，令牌前缀 `pwmcp_`，权限分 `mcp:read` 与 `mcp:write`，**默认只读**，且只在创建时显示一次（按文档口径）。
- **工具面**：文档列 24 个只读工具，覆盖持仓/账户/自选/行情/市场状态与概览/技术分析/基本面/资金流/新闻/公告/北向资金/机会/建议/分析报告/提醒命中/监控健康/通知渠道；10 个受控写工具覆盖自选增删、提醒 CRUD、账户 CRUD、持仓新增修改删除与批量导入（`import_positions` 默认 `dry_run` 预览）；4 个 Prompt 为 `portfolio_daily_review`、`stock_deep_brief`、`pre_market_checklist`、`alert_setup_and_audit`。
- **隔离与审计（文档声明）**：JWT 与 PAT 的访问面分离；只读 PAT 看不到写工具，试图用写工具会被拒绝并写审计日志；实例级设置、代理、AI Key 与通知密钥不通过 MCP 暴露；每次 MCP 调用记录脱敏审计日志。上述均为文档声明，未连接实例验证。
- **官方 Agent Skill**：仓库含 `skills/panwatch/SKILL.md`，面向外部 Agent 使用 PanWatch；MCP 页面 `/mcp-access` 提供接入入口。它把 PanWatch 从“网页看板”扩展成可被编码助手或对话助手调用的工具后端，但写权限必须显式授予。

### 交易日历与助手能力的边界

- **交易日历**：README 称系统内置 2026 年已公布的休市日与半日市；启动时预热过去 30 天、未来 90 天日历；未公布年份显示“日历待更新”并暂停自动执行。跨年前必须补下一年，否则定时 Agent/提醒可能不按预期运行。
- **行情时效**：`docs/assistant-capabilities.zh-CN.md` 的范围里，行情工具把供应商、来源时间、获取时间、交易日与市场状态分开返回；未知时间、休市报价、旧交易日快照不能证明当前实时价，报价也是供应商快照而非已确认收盘价。
- **助手能力清单不是全功能清单**：同一文档明确排除收盘确认、均线、连续交易日、穿越事件、新闻发布触发、持续研究任务等；技术分析图表或平台其他模块可能另有均线，但不能据此假设提醒/助手工具都支持。
- **自动化节奏**：默认扫描约每 60 秒一次，另加最多约 20 秒抖动；内部读取最多 16 次、工具截止约 120 秒、任务约 180 秒。它更接近“分钟级轮询 + 推送”，不是逐笔行情的低延迟监控。

### 部署与工程结构

- **Docker 形态**：README 给出镜像 `sunxiao0721/panwatch:latest`，映射 8000 端口，持久化 `/app/data`，默认 `TZ=Asia/Shanghai`；镜像含 Playwright，首次启动会把 Chromium 下载到数据目录，可用 `PLAYWRIGHT_SKIP_BROWSER_INSTALL=1` 跳过。其他环境变量包括 `AUTH_USERNAME`、`AUTH_PASSWORD`、`JWT_SECRET`、`DATA_DIR`、代理变量与可选 OpenTelemetry；首次访问按 README 引导初始化账户。
- **模块化单体**：`src/ARCHITECTURE.md` 自述一个 FastAPI + 共享数据库；`src/bootstrap/` 负责装配依赖，`src/platform/` 放持久化、AI、行情、事件、调度、通知、可观测性与运行时，`src/modules/` 放 assistant、automation、market、portfolio、research、strategy、paper_trading、reporting、administration 等业务能力，`src/web/` 是跨模块 HTTP 中间件。依赖方向为 web → modules → platform；platform 不导入 modules，模块间不直接摸对方 ORM/repository/router。
- **边界守卫与子包**：文档称 `tests/test_architecture_boundaries.py` 守卫模块边界；`packages/` 下至少拆出行情数据层 `marketdata` 与独立投研包 `pan-investment-research`，后者的运行图不依赖 PanWatch 的 DB/凭证/通知。
- **数据备用链**：`packages/marketdata` 自述同步内核 + 可插拔供应商 + 主备故障转移 + TTL 缓存，供应商按 priority 组链；这意味着某个源失效时可能降级或换源，结果一致性与字段覆盖需要按具体源核对，文档未给出可用性 SLA。
- **测试体量不等于质量证明**：文件清单中 `tests/` 下有 190 项文件，但本笔记没有 clone、没有运行 pytest，不能据此声称测试通过或覆盖充分。

## 使用前需要注意

- **⚠️ AI 评级不是投资建议或下单授权。** README 与流程文档把建议映射为买卖评级、带置信度与风险审查，但 `packages/pan-investment-research/README.zh-CN.md` 明确写：置信度不是校准后的收益概率，`ready` 不代表收益保证，所有结果不代表下单授权。**本笔记检索可见的 `README.zh-CN.md` 未见专门的投资风险免责声明**；这两点并不矛盾——不要把 README 的营销式功能描述当成收益或合规结论。
- **⚠️ 行情是第三方公开抓取，不是交易所授权实时流。** 文档列 Tencent/Sina/Eastmoney/Stooq 与可选 YFinance；来源时间、获取时间、市场状态和延迟口径必须分别看，休市或旧交易日快照不能拿来证明盘中实时价；数据源改版、限流或字段缺失会直接影响分析结果与提醒触发。
- **⚠️ “实时提醒”存在轮询、冷却、日上限和投递语义。** 默认约 60 秒扫描加抖动，投递队列为至少一次；冷却为 0、日上限为 0 都有明确含义，日上限 0 表示不限次而不是禁用。若想限制通知频率或成本，应显式配置而不是清空。
- **⚠️ 自托管会把敏感数据集中到你自己机器上。** 账户密码/JWT、AI 服务 Key、通知密钥、MCP PAT 都在实例里；MCP 写工具可以改自选、账户、持仓与价格提醒。文档声明 JWT/PAT 隔离、默认只读、写 PAT 最小授权与脱敏审计，但部署到公网前需要反向代理与 HTTPS、限制访问来源、妥善保存 token 与备份数据；本次未做安全审计或渗透验证。
- **⚠️ 交易日历与自动任务有明确的时间边界。** 内置日历按 2026 年已公布日期；下一年日历未更新时自动执行会暂停。跨年、长假、半日市或临时休市前后的提醒/定时 Agent 是否按预期触发，需结合文档与日志核对，不能默认“装上就全年自动运行”。
- **⚠️ 快速迭代与文档漂移。** 2026-01-23 创建、2026-12-28 仍在 push，ungh 返回至少 30 个 Release，shields 显示 65 open issues、11 contributors；README 移动版升级章节仍写建议升级到 0.24.2，而最新 Release 已是 0.26.4。Release 资产列表为空，部署路径与文档字段可能先于镜像/版本更新，长期使用应固定版本并读变更再升级。
- **⚠️ 产品范围有明确缺口，别把“覆盖三地”当成“完整券商终端”。** ETF 深度分析走基金上下文，基金成分、净值、费用、跟踪误差的完整结构化数据尚未提供；模拟盘不建模 ETF 特有 T+0 例外与费率，也不处理日内清算批次、提现截止、融资、换汇与券商垫资；港美股公告、全部市场规则与所有助手能力也在文档中列为未覆盖或有限支持。
- **⚠️ README 含增长与商业化信号。** 它有 TestFlight/Android 封闭测试招募、赞助商 Modelflare/88API/老倔驴/A6（附返利码）、捐赠二维码/TRX 地址，且部分表述明显偏宣传。把这些当作背景信息而非独立质量评价；本笔记的元数据与功能均来自仓库自述，未做实际运行验证。

## 什么时候会再看

- 想搭一个**自己可控的多市场持仓 + 提醒 + 模拟盘工作台**，并愿意自己管 Docker、AI Key 与通知渠道时。
- 想看 **TradingAgents 如何被 embedding 进真实产品流程**（分析师 → 辩论 → 风控 → 组合经理 → 评级 → 模拟盘信号 → 复盘反思），而不是只跑一个研究脚本时。
- 想参考 **MCP 读写权限分级、PAT 审计、实例密钥隔离**在个人应用里的实现边界时。
- 想评估把 PanWatch 当日常盯盘主力前，先验证**行情源稳定性、数据时效、AI 建议质量、提醒去重/频率、交易日历跨年行为**时。

## 相关笔记

- [GitHub 项目收藏索引](README.md)：本笔记在本库里的索引入口。
- [TradingAgents：把交易公司搬进多 Agent 的 LLM 金融交易框架](TradingAgents-把交易公司搬进多Agent的LLM金融交易框架.md)——上游研究框架对照：多 Agent、辩论、风控、组合经理；PanWatch 文档称锁定其 v0.7.1 并接进持仓/提醒/模拟盘流程。对照“框架本体”与“上层工作台”。
- [daily_stock_analysis：LLM 驱动的多市场股票智能分析系统](daily_stock_analysis-LLM驱动的多市场股票智能分析系统.md)——同样是 LLM 多市场分析与推送：那是 GitHub Actions 日报流水线，强调零成本每日报告；本篇是自托管 FastAPI + React 工作台，强调持仓、提醒、模拟盘、MCP 与定时 Agent。
- [tick-stock-panel：自托管 A 股量化工作台](tick-stock-panel-自托管A股量化工作台.md)——同为自托管工作台：那是 Polars/DuckDB/Parquet + FastAPI + React 的 A 股选股/回测/因子研究；本篇偏多市场持仓与个人盯盘。注意 tick-stock-panel 有 README“严禁商用”与 MIT 的授权口径冲突，而 PanWatch 根 LICENSE 是 MIT。
- [Vibe-Research：A 股/美股/港股投研工作台](Vibe-Research-A股美股港股投研工作台.md)——同为三地市场投研界面：那是强调数字出处机器校验、缺口不伪造、研究过程可追溯；本篇强调自托管持仓/提醒/模拟盘和 Agent 工具后端。

## 参考来源

- 仓库主页与 `README.zh-CN.md`（410 行）：https://github.com/TNT-Likely/PanWatch
- `docs/mcp.zh-CN.md`、`docs/tradingagents-flow.md`、`docs/assistant-capabilities.zh-CN.md`、`docs/market-plugins.zh-CN.md`
- `src/ARCHITECTURE.md`（173 行）、`packages/marketdata/README.md`（197 行）、`packages/pan-investment-research/README.zh-CN.md`（344 行）
- `LICENSE`（MIT，1,068 字节，© 2026 sunxiao0721）、`pyproject.toml`、`requirements.txt`、`frontend/package.json`、`skills/panwatch/SKILL.md`、`server.json`
- 文件清单、Release 列表与仓库元数据：ungh.cc（`main`，2026-12-29 快照；清单 968 项仅当下界，Release 列表 30 条可能受接口上限影响）；Star/Fork/Issue/Contributors/主语言/活跃徽章：shields.io（同日快照）

以上信息核验于 2026-12-29：仅阅读 GitHub 公开 README、文档、配置与包元数据、ungh 文件/发布清单及 shields 徽章；未 clone、未安装、未运行、未接数据源或 AI、未跑测试、未审计源码。功能、权限、边界与工程说明均为文档或仓库元数据自述，本笔记不构成投资建议，也不对任何 AI 输出或投资收益作判断。
