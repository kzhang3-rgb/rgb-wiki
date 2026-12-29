# Financial-API：同花顺金融数据服务与多入口工具链

> 同花顺官方在 README 中自述提供和维护的金融数据仓库：把 REST API、6 个 MCP 服务、Node CLI、Python 本地历史库、Agent Skills 与 DeepSeek Harness 插件收在同一套账号/API Key 之下，覆盖 A 股、指数板块、公募基金、期货期权、港股新股与资讯，面向 AI Agent、量化研究者和应用开发者。

**状态：** 已整理，未安装、未运行、未调用任何需要 Key 的取数接口。

**最近核验：** 2026-12-25，以仓库 `main` 分支文档、包元数据与公开元数据接口为准。

**适用场景：** 给 AI Agent / 自研应用接入金融数据；用 CLI 或脚本取数、导出；在本地用 DuckDB/Parquet 做 A 股历史日线、全市场截面与因子研究；评估同花顺数据域与接入方式。

## 核心结论

- **事实：它的形态是“一套数据服务的多入口接入包”，不是单个 API 或单个插件。** 仓库同时维护 REST 契约、MCP 服务配置、npm CLI、Python 包、独立 Agent Skills、DSH 插件、示例与接口文档；README 自述为同花顺官方提供和维护，官方客户端之外还链接了爱基金官方的场外基金交易 Skill `ThsFund-Skill`。
- **事实：公开数据面比一般行情 API 更贴近 A 股实务。** 除行情、财报、估值外，还有涨跌停/炸板/连板、热榜、龙虎榜、集合竞价、公司行动与复权、基金回测与回撤、期货基差/仓单、港股新股日历、公告解读和本地全市场日线库；同时明确不提供分钟 K、tick、Level-2、港股/美股行情、宏观数据、研报原文和交易。
- **判断：对 Agent 友好的完成度高于多数“只给接口文档”的数据仓库。** 它把 `capabilities` / `schema` 自省、批量上限、错误码、游标分页、大结果落盘、凭据安全和“实际使用须署名”的规则写进了 CLI Skill、独立 Skill 与 AGENTS.md，并随 CLI 同步到 Agent。
- **判断：真正的采用门槛是数据授权与版本漂移，不是代码。** 代码可 MIT，但取数要同花顺账号授权、受秒/日限额约束，仓库文档没有价格与免费额度承诺；项目 2026-06-09 才创建，半年多已 25 个 Release、71 个 open issue，接口与 Skill 组织仍在快速调整。生产脚本要锁版本并读 CHANGELOG。
- **判断：最适合已经拿到同花顺数据权限、想低成本把数据接进 Agent 或研究流程的人。** 若目标是零成本自采全市场、或需要分钟级/港美股/宏观，应看 a-stock-data 等多源公开抓取方案或其他数据源；若需要端内资金流向、高频动向或实盘交易，应直接用同花顺 AI 客户端或独立交易 Skill，而不是指望本仓库补出这些能力。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | `Hithink-Tech-Org/Financial-API`，公开仓库，默认分支 `main` |
| 官方自述 | README 称同花顺金融数据由同花顺官方提供和维护，仓库汇集接入文档、客户端工具、Agent Skills 和示例，让 AI 对话、研究脚本和业务应用使用同一数据服务 |
| 官网与入口 | https://fuyao.aicubes.cn/ （HTTP 200，标题“同花顺金融数据｜灵活接入，金融数据能力已内置”）；API Key 管理 https://fuyao.aicubes.cn/admin/ ；文档中心 `docs/`，另有 playground、API 参考与在线看板 |
| 关注度（核验日快照） | ungh.cc：7,636 Star、732 Fork、23 Watchers；GitHub 页面与 shields 同页显示 7.8k Star、754 Fork、25 watching；GitHub 页面 68 commits、71 open issues、1 open PR；shields 贡献者 2。不同源的 Star/Fork 数不一致，按各自口径保留，不混用 |
| 时间线 | 创建 2026-06-09；最近 push 2026-12-23；GitHub 25 个 Release，最新 `v0.2.12`（2026-12-23），插件包最新 `dsh-finance-v0.1.4`（2026-12-14） |
| 版本快照 | CLI `package.json` 0.2.12（与最新 Release 一致）；根 CHANGELOG 已记 0.2.12。DSH 插件 `package.json` 已 0.1.5，根 CHANGELOG 有 2026-12-25 的 0.1.5 条（内置 CLI 0.2.12 和配套 Skill），但 GitHub Release 最新仍是 0.1.4，README 安装示例也写 0.1.4——主分支领先于发布物 |
| 许可证 | 根、CLI、DSH 插件：MIT（根与插件 LICENSE 为 © 2026 HiThink-Tech）；`python/pyproject.toml` 却声明 `license = { text = "Proprietary" }` 且 `python/` 下无独立 LICENSE，见注意事项 |
| 运行环境 | Node.js `^22.13.0` 或 `>=24.0.0`（CLI、DSH 插件，22.x 需 22.13 起）；Python `>=3.11`（Python 子项目，本地库用 DuckDB） |
| 仓库规模 | ungh 文件列表 1,064 项：`hithink-finance-cli/` 389、`docs/` 190、`dsh-plugins/` 149、`skills/` 141、`examples/` 101、`python/` 80；shields 语言占比 HTML 76.4%，扩展名计数 `.md` 532、`.ts` 207、`.py` 71、`.js` 68、`.html` 60——字节占比受示例/看板 HTML 影响，核心实现是 TypeScript/JavaScript/Python |
| 实测状态 | 仅阅读公开文档、文件列表与元数据；未 clone、未安装、未申请 Key、未调用接口 |

## 功能与形态

### 入口矩阵

| 入口 | 形态与安装 | 关键点 |
| --- | --- | --- |
| REST API | HTTPS GET，基址 `https://fuyao.aicubes.cn/api`，`X-api-key` 请求头 | 统一信封 `{code, message, request_id, data}`；原始 `code=0` 为成功，429 + `code=4001` 为账户限额；只读、无状态，是所有其他入口的能力底座 |
| MCP | 6 个 Streamable HTTP 服务：`/mcp/a-share`、`/mcp/a-share-index`、`/mcp/meta`、`/mcp/fund`、`/mcp/futures`、`/mcp/options`；先 `initialize`，再 `tools/list`，再 `tools/call` | 覆盖 A 股、指数板块、标的元数据、基金、期货、期权；工具名以连接后的注册表为准；**港股新股与资讯没有 MCP 工具**，走 REST/CLI/Python；认证用 `X-api-key` |
| CLI | `npm install -g @hithink-tech/hithink-finance-cli`，命令 `hithink-finance` | 终端/Agent 取数首选；同花顺账号 OAuth（默认、推荐）或 API Key；`capabilities` / `schema` 自省；批量、游标分页、落盘导出、本地 DuckDB、内置 Skills |
| Python | `python -m pip install -e ./python` 或 `python python/bootstrap.py`；包名 `marketdb` 0.1.0 | `marketdb`：本地 A 股历史行情库（DuckDB、`v_daily`/`v_daily_qfq`/`v_daily_hfq` 视图、`get_panel`、`query_sql`、CLI）；`toolkit/fuyao` 走 REST 取实时/财报等。README 只给仓库内安装方式，未称已发布 PyPI |
| Agent Skills | `skills/hithink-finance`（REST 选型与参数）与 `skills/hithink-finance-mcp`（已连 MCP 时用）；CLI 另内置 `hithink-finance-cli` Skill | 独立 Skill 要整目录导入并保留 `references/`；CLI Skill 可用 `hithink-finance skills status/sync/repair` 管理，默认只自动链接 `~/.agents/skills` 与 `~/.workbuddy/skills`，其他客户端需 `--agent`/`--directory` 显式绑定；旧 `--agent auto`、`--copy` 已移除 |
| DeepSeek Harness 插件 | `@hithink-tech/dsh-finance`，适配 DSH 0.2 系列与 `0.3.0-rc.2`；npm、GitHub Release tgz、`dsh plugin add`；dsh-market / DSH「发现」的社区目录收录后可搜到 | 左侧自然语言对话，右侧工作台（K 线/折线/排名/财务表、案例游廊、接口文档、设置）与可保存、可让 Agent 修改、可回访的交互看板；OAuth 或 API Key；**与 CLI 共享同系统用户凭据**；内置 CLI 0.2.12；不能用于其他 Agent 宿主 |
| 同花顺 AI 客户端 / ThsFund-Skill | 客户端免配置；场外基金持仓与申赎交易用独立仓库 `Hithink-Tech-Org/ThsFund-Skill` | 端内专用能力（资金流向、高频动向、部分期货期权专业数据等）和交易不在本仓库公开 API；AI 客户端与开源仓库是两条通道 |

### 数据覆盖

- **A 股行情与公司数据**：最新行情/快照，历史日/周/月 K（批量 `interval` 支持 `1d`/`1w`/`1mo`），集合竞价实时与终态快照，涨跌停池、炸板池、连板天梯、热榜、龙虎榜等特色数据，新股日历；公司行动、分红送转、股本变动与复权（前复权/后复权/不复权）。
- **A 股财务与估值**：利润表、资产负债表、现金流量表（默认最近 4 期、最多 20 期，支持批量），财务指标，估值快照 PE/PB/PS/PCF。
- **指数与板块**：指数与板块目录、成分股、快照与历史行情；指数历史 K 线按上海日期滚动近五年，批量历史固定日线；先查目录或搜索，再查成分与价格。
- **公募基金**：基金档案、基金公司、经理、持仓、财务、资讯；最新净值与净值波动 RSI（`fund nav-volatility`，1–20 只）、区间收益、回撤、回测、指标；QDII 额度；ETF/LOF 场内行情。基金最新净值/区间收益/回撤单次最多 20 只，ETF 实时快照最多 100 只。
- **期货与期权**：期货品种、合约、持仓、仓单、基差、交易日程、行情；期权品种、合约、行情及带 `open_interest` 的期权 K 线。部分期货期权专业数据只在同花顺 AI 客户端提供。
- **港股新股（仅 IPO）**：递表、认购、上市日历、发行价区间、每手股数。**没有港股、美股二级行情**。
- **资讯与公告**：资讯详情、快讯列表与刷新、公告列表与解读、热门专题、日期范围异动、个股分时新闻；公告详情只返回基本信息与结构化解读，阅读全文需打开列表给出的 `pc_url`，原文 PDF/附件与研报原文不在公开接入范围。
- **本地历史库**：CLI `data init/sync` 与 Python `marketdb` 通过 Market Dumps 全量包 + DuckDB 在本地保存全市场日线，支持增量同步、Parquet 导出、SQL 截面/因子；`marketdb auto-sync` 落后不超过 7 个交易日走 10 日增量合并，超过 7 日或遇复权事件转全量。
- **明确不在公开范围**：分钟 K、tick、Level-2、港股/美股行情、宏观数据、基金申赎交易、公告/研报原文与附件；资金流向、高频动向、部分期货期权专业数据仅端内。

### 接入与数据契约

- **认证与凭据共享**：REST、MCP、Python 使用 API Key（`X-api-key` 或用户级环境变量 `HITHINK_FINANCE_API_KEY`），在管理页获取；CLI 与 DSH 插件支持同花顺账号 OAuth（同花顺 App 扫码，推荐）或 API Key，二者**共用同一系统用户的本地凭据**，切换账号或退出登录会同时影响其他 CLI/插件会话。`--api-key` 隐藏参数已弃用。Key 不要进对话、命令参数、代码、项目文件、日志或 Issue。
- **代码与值语义**：先按名称搜索确认 `thscode`，A 股如 `600519.SH`、`300033.SZ`，北交所 `.BJ`，不猜后缀。日期按 `Asia/Shanghai`，时间戳为毫秒。成功要同时看业务码与传输：REST `code==0`；CLI 退出码 0 且信封 `ok=true`；`data validate` 外层 `ok` 只表示命令执行完，质量通过须 `data.ok=true`。`null`、0、负数、空数组含义不同，不能混为“没有数据”。
- **错误与限额**：未授权 401/403、不存在 404、限流 429；429 分秒限额与日限额，秒限额退避重试，日限额 `retryable=false` 要停止自动重试、提示次日再试。REST 返回 `code=4001`；CLI 规范化为 `error.code=FUYAO_4001`，并保留服务端提示、业务码与请求标识。业务错误不要无脑重试。
- **批量与上限**：历史行情、三大财报等六个批量命令单次最多 10 个**原始代码**（`--thscodes`、`--codes-file` 或 `--codes-stdin`），超限先规范化去重、缩范围或拆批；整批共享时间窗口与报表条件。批量结果 `data.item` 按代码分组，有效但无数据的代码是空组，无效代码省略，命令仍可退出 0；不自动翻页，也不自动重试传输/业务错误。分页用游标原样传递，如下一页 `data.next_ctime` 即使像科学计数法也按字符串传 `--ctime`。
- **自省优先**：`hithink-finance capabilities --format json` 看当前版本支持的命令与能力，`hithink-finance schema <command> --format json` 看精确参数/字段，再调用；不要照 README 片段猜。`--format table|json|ndjson|csv`；`--max-rows` 只影响表格预览，`--output` 默认写完整信封，`--file-format ndjson|csv` 只导出数据行（远端命令不自动翻页；`db export`、`market panel` 另有 parquet 文件格式）。
- **大结果落盘**：全市场、分页全集、多标的、长窗口一律写文件（ndjson/csv/parquet），终端与 Agent 只报路径、行数、时间窗口和摘要，不把原始数据灌进上下文。`market panel` 与 `db export` 支持 parquet。
- **本地/远端路由**：行情类命令可用 `--source auto|local|remote`。`auto` 仅当本地日历与覆盖满足时才用本地，否则整段走远端；批量可保留已确认的本地数据并补缺口，此时 `meta.source` 可能是 `mixed`，补查失败则整体报错。本地查询只读，仅支持不复权；前/后复权与周/月线由远端计算；覆盖不足返回 `DATA_INITIALIZATION_REQUIRED`，不会悄悄拼不完整数据。
- **本地库操作纪律**：`data init/sync/status` 凭当前凭据或显式 Key 工作，纯只读 SQL 通常无需认证。`data status` 可能创建库/应用迁移，`data validate`/`db describe` 也会应用普通迁移，不要拿它们探测未知库；先固定 `--db`，查 `data status` 与 `data migrate` 默认计划。DuckDB 默认最多 4 线程、内存上限为系统内存 50% 且限制在 256 MiB–4 GiB，可用 `HITHINK_FINANCE_DUCKDB_THREADS`、`HITHINK_FINANCE_DUCKDB_MEMORY_LIMIT` 覆盖；同步使用流式 SHA-256 校验。
- **worker 与配置**：远端命令默认复用按需启动的本地查询 worker（复用模块与 HTTP 连接，空闲约 120 秒退出），每次请求重读配置与凭据；握手失败且任务未发出时回退普通路径。发送后断线报 `WORKER_RESULT_UNKNOWN`，先检查输出文件再决定重试；`HITHINK_FINANCE_NO_WORKER=1` 可禁用 worker。配置优先级：CLI 参数 > 环境变量 > 项目 `hithink-finance.config.json` > 用户配置 > 默认；显式 `--config` 不存在会报 `CONFIG_NOT_FOUND`。

### 值得借鉴的工程点

- **契约同源、文档随包**：CLI README 称能力、字段、错误码、MCP 工具与 Skill 文档从同一套定义确定性生成；改命令/选项/输出/错误后要跑 `npm run generate:contracts`，再用 `npm run verify` 做 format/lint/typecheck/test/build。Skill 随 CLI 分发并支持同步到多种 Agent，避免“文档写的和装上的不是一个版本”。
- **把取数做成“本地优先”的数据层**：Market Dumps 全量包、DuckDB、前/后复权视图、10 日增量合并、Parquet 导出串成一条链；Python SDK 适合 `get_daily`/`get_panel`/`query_sql`，CLI 适合导出与 Agent 自动化。这比让 Agent 逐标的、逐页打 REST 更稳也更省额度。
- **为 Agent 写了可执行的约束，而不只是介绍**：独立 Skill 写清业务路由、先消歧代码、null 语义、批量上限、署名要求、凭据查找顺序与端内能力边界；AGENTS.md 还写了“大结果只回摘要”“文档治理”“开发迭代与验证”等仓库协作规则。
- **凭据分层与安全默认**：CLI/DSH 走 OAuth 或共享凭据，REST/Python 走用户级环境变量；文档提醒凭据文件权限 0600、不提交 `.env`/凭据/调试日志，`--debug` 的 diagnostics 也对 Authorization 头脱敏（但仍不应公开分享调试输出）。

## 使用前需要注意

- **⚠️ “官方”目前是项目自述，不是独立核验结论**：仓库属于 `Hithink-Tech-Org`，README 与官网页标题相互印证，但本笔记未核验运营主体、数据授权范围或数据准确性。对外引用应写“项目自述为同花顺官方提供和维护”，不要写成第三方认证或投资依据。
- **⚠️ 代码开源不等于数据免费或可商用**：取数要 Key/OAuth，受账号权限、频率、日限额与接口覆盖约束；仓库文档没有价格、免费额度、SLA 或商业使用条款，这些要以管理页、账号合同和官方说明为准。
- **⚠️ 许可证口径冲突，Python 包尤其要确认**：根目录与插件 LICENSE 是 MIT，CLI/DSH 包也声明 MIT；但 `python/pyproject.toml` 把 `marketdb` 标成 `Proprietary` 且 `python/` 下没有独立 LICENSE。若要把 Python 包或其代码纳入再分发/商用项目，先向官方确认授权，不能直接套用根 MIT。DSH 插件还打包了 TradingView Lightweight Charts、ECharts 等第三方前端库，各有自己的许可声明。
- **⚠️ 能力边界是硬边界**：不提供分钟 K、tick、Level-2、港股/美股行情、宏观、公告/研报原文与附件；资金流向、高频动向、部分期货期权专业数据只在同花顺 AI 客户端；场外基金持仓与申赎交易在单独的 `ThsFund-Skill`。MCP 缺港股新股与资讯工具。缺少的数据不要用成交量、热度、机构净买入等近似指标冒充，也不要写成“API 可查”。
- **⚠️ 项目年轻、迭代快，版本与文档会漂移**：6 个多月 25 个 Release、68 commits、71 个 open issue、shields 显示 2 位贡献者，仓库文档未承诺 SLA。0.2.9 刚把配套 Skills 收敛为单一入口并移除 `--copy`、旧 `--agent auto`；0.2.10 起陆续补期权持仓量、基金净值波动与字段调整，0.2.11 调整 429 处理，0.2.12 要求基金基本资料改读 `main_index_thscode`/`main_index_name`。生产使用应锁版本、升级前读 `CHANGELOG.md` 与 `docs/monorepo-migration.md`。当前 DSH 插件主分支 0.1.5、README/Release 仍是 0.1.4，npm 实际 latest 未核验——安装前分别确认 npm、GitHub Release 与仓库主分支，不要把 main 当已发布。
- **⚠️ 环境与安装不是“任意新版本都行”**：CLI/DSH 插件要求 Node.js `^22.13.0` 或 `>=24.0.0`，低于 22.13 或使用 23.x 不在声明范围；Python 要求 `>=3.11`；DSH 插件只声明适配 DSH 0.2 系列与 `0.3.0-rc.2` 兼容预发布，DSH 继续升级后需重新核验。全局 npm 安装默认只自动链接 `~/.agents/skills` 与 `~/.workbuddy/skills`，其他客户端（含需要显式绑定的 DSH）要手动 `skills sync`。Python 安装按 README 是在仓库内 editable 安装/跑 bootstrap，不要假设 `pip install marketdb` 可用。
- **⚠️ 本地数据不是实时全量的替代品**：CLI 本地行情仅覆盖 A 股历史日线且只支持不复权，复权与周/月线要远端；DSH 插件的离线市场数据面板也仅限最多 6 只 A 股、30 个自然日的不复权日线。`--source auto` 可能悄悄退回远端，复现实验时要固定 source、记录 `meta.source`、数据时间与库版本/文件校验。`data init/sync` 会下载全量/增量包并占用磁盘，DuckDB 也有线程与内存上限；只读研究别误触发迁移。`marketdb` 本地库面向历史研究，实时盘口、tick、基本面、海外与宏观仍走其他入口或不在范围。
- **⚠️ 凭据是会跨会话共享的本地状态**：CLI 与 DSH 插件共用同系统用户的账号凭据；一边切换账号或退出会让另一边失效。不要把 API Key 写进命令行（进程列表可见）、项目文件、日志或截图；调试输出即使已脱敏也尽量只留 Request ID 与错误码。
- **⚠️ 交付与署名有明确规定**：使用这些数据产出内容时，要按实际来源署名“同花顺金融数据 API”或实际榜单/接口名，并注明数据日期与口径（如复权方式）；区分事实与推断，时间相近不等于因果，缺失数据不编造。数据与工具不构成投资建议。

## 什么时候会再看

- 想给 Claude、Cursor、DSH 或其他支持 Skills/MCP 的 Agent 接 A 股、基金、期货数据：先看本文“入口矩阵”，再按客户端选 REST Skill、MCP Skill、CLI 或 DSH 插件。
- 要做 A 股历史日线、全市场截面、因子或回测的数据准备：优先评估 CLI `data` / `market panel` 或 Python `MarketDB`，用本地 DuckDB + Market Dumps，而不是逐股、逐页打远端。
- 要核对某个接口的字段、错误码、批量上限、分页或复权方式：回到 `docs/api`、`docs/mcp`、CLI 的 `capabilities`/`schema` 与 `skills/hithink-finance/references/`。
- 需要涨跌停/连板、热榜、龙虎榜、集合竞价、基金回测/波动指标、期货基差/仓单这些特色数据时，先确认它们在公开契约内；端内专用的资金流向、高频动向与部分期货期权数据只能另走同花顺 AI 客户端。
- 想参考“同一数据服务如何同时服务 REST、MCP、CLI、Python SDK、Agent Skill 与 UI 插件”的工程组织，或想评估 DSH 插件的“对话 + 可回访看板 + 本地数据”形态时。
- 需要分钟 K、tick、Level-2、港股/美股行情、宏观、公告/研报原文或实盘交易时：此仓库不解决，转其他数据源、`ThsFund-Skill` 或同花顺 AI 客户端，并核对其授权。
- 做金融数据源横向对比时，与 a-stock-data、daily_stock_analysis、tick-stock-panel、zframes 等对照“官方授权 API + 多入口”与“公开源自采封装 + 单 Skill”两条路线。

## 相关笔记

- [github-projects 索引](README.md) — 本条目所在的金融/数据类项目索引
- [a-stock-data：A 股全栈数据工具包](a-stock-data-A股全栈数据工具包.md) — 把多源公开接口封成单文件 Skill、侧重零成本自采；与本篇的官方授权 API + CLI/MCP/本地 DuckDB 路线互补，稳定性、限流与授权风险不同
- [tick-stock-panel：自托管 A 股量化工作台](tick-stock-panel-自托管A股量化工作台.md) — 其数据源包括 fuyao（同花顺 REST）；本篇正是该上游数据服务的仓库资料，可对照“数据服务”与“消费数据的量化工作台”的分层
- [zframes：让 Agent 用对话生成行情看板](zframes-让Agent用对话生成行情看板.md) — 同样让 Agent 生成行情看板：zframes 是独立、服务多数据源的看板生成框架；本篇的 DSH 插件是绑定单一数据源与 DSH 工作台的专用实现

## 参考来源

- 仓库主页与根 README：https://github.com/Hithink-Tech-Org/Financial-API ；https://github.com/Hithink-Tech-Org/Financial-API/blob/main/README.md
- CLI 使用指南与 CHANGELOG：https://github.com/Hithink-Tech-Org/Financial-API/blob/main/hithink-finance-cli/README.md ；https://github.com/Hithink-Tech-Org/Financial-API/blob/main/hithink-finance-cli/CHANGELOG.md
- Python 子项目：https://github.com/Hithink-Tech-Org/Financial-API/blob/main/python/README.md ；https://github.com/Hithink-Tech-Org/Financial-API/blob/main/python/toolkit/marketdb/README.md
- DSH 插件 README：https://github.com/Hithink-Tech-Org/Financial-API/blob/main/dsh-plugins/hithink-finance/README.md
- REST API 契约：https://github.com/Hithink-Tech-Org/Financial-API/blob/main/docs/api/README.md
- MCP 接入契约：https://github.com/Hithink-Tech-Org/Financial-API/blob/main/docs/mcp.md
- 根 CHANGELOG：https://github.com/Hithink-Tech-Org/Financial-API/blob/main/CHANGELOG.md
- 能力边界与 Skill：https://github.com/Hithink-Tech-Org/Financial-API/blob/main/skills/hithink-finance/SKILL.md
- 许可证与 Python 元数据：https://github.com/Hithink-Tech-Org/Financial-API/blob/main/LICENSE ；https://github.com/Hithink-Tech-Org/Financial-API/blob/main/python/pyproject.toml
- 同花顺金融数据官网与 Key 管理：https://fuyao.aicubes.cn/ ；https://fuyao.aicubes.cn/admin/
- 元数据：https://ungh.cc/repos/Hithink-Tech-Org/Financial-API （含 releases 接口）、GitHub 仓库页面及 shields.io 徽标，2026-12-25 读取

以上信息核验于 2026-12-25：依据 `main` 分支 README、CLI/Python/DSH 插件文档、REST/MCP 契约、CHANGELOG、包元数据、LICENSE 与公开元数据页面。未 clone、未安装、未运行、未申请 Key、未调用任何取数接口；版本、Star 数与接口权限均可能变化。本笔记不构成投资建议。
