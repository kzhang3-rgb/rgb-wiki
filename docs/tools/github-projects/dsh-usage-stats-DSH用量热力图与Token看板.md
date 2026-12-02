# dsh-usage-stats：DSH 用量热力图与 Token 看板

> 一枚 DeepSeek Harness（DSH）社区插件：把持久化会话日志聚合成 GitHub 风格热力图、Token / 缓存命中 / 账户余额看板，并在设置页里管工作区别名。判断"这个插件能看什么、数字从哪来、有没有出网"，看这一篇即可。

- 状态：草稿
- 最近核验：2026-12-02（阅读 `main` 分支 `README.md`、`LICENSE`、文件清单（9 项）、ungh.cc / shields.io 元数据；**未 clone、未安装、未运行**）
- 适用范围：已在使用 DeepSeek Harness（`dsh`）Web profile、想给会话用量加一层可视化看板的读者；想参考"一枚 `dsh.bundle` 插件如何同时写 host 半与 client 半、如何在 `settings.section` 槽位挂页面"的插件作者

## 核心结论

**事实：**
- 这是一枚 **DSH 社区插件**，自述定位为"GitHub 风格用量热力图 + Token / 缓存命中 / 账户余额看板 + 工作区别名管理"。
- 形态是**标准 `dsh.bundle` 插件包**：声明 `dsh.bundle` manifest，含 **host 半（`lib/index.js`）**与 **web client 半（`lib/client.js`）**。
- **数据来源是持久化会话日志**（聚合 `turn/end` + `assistant/message.usage`），插件激活时**自动回填历史**；README 称卸载 / 重启后数据不丢。
- host 半通过 `webServer` 注册三个数据路由：`GET /api/usage-stats`（统计快照）、`GET /api/usage-stats/balance?force=1`（账户余额）、`POST /api/usage-stats/alias`（设置工作区别名）。
- **余额查询走 DeepSeek 官方 `/user/balance` 接口**，复用 `llm-deepseek` 的 API Key 配置——README 明说未配置 API Key 时卡片显示引导文案。
- client 半以 `window.__ModuleLoader__` 工厂格式注册设置面板「用量统计」页（`settings.section` 槽位）。
- README 声明**插件包无第三方依赖**：host 半只用 Cordis 服务，client 半只用 react（由模块表提供）。
- 工作区别名持久化在 `$DSH_HOME/storages` 的 KV 单元 `usage-stats-aliases`。
- 电子统计口径 README 写明：**仅统计能归属到已注册工作区（按会话 cwd 匹配）的会话**。
- 许可 **MIT**（`Copyright (c) 2026 dsh-usage-stats contributors`）；主语言 **JavaScript 100.0%**。

**判断：**（我的评估，未实测）
- **它解决的是"看得见"，不是"省得下"。** 热力图 / Token / 缓存命中 / 余额都是**把已有日志换个视图**，本身不改变用量；真正的价值在于"把隐性用量摊到台面上"，配合工作区别名才能回答"钱花在哪"。想"省 token"应看上下文审计类插件（见相关笔记）。
- **最值得留意的是那条出网路径。** 余额卡片会调用 **DeepSeek 官方 `/user/balance`** 并复用 `llm-deepseek` 的 API Key——这是本插件唯一的对外请求，其余统计均在本地日志上完成；对"数据不出本机"敏感的用户应把这条单独拎出来评估。
- **依赖宿主内部槽位，版本兼容是头号风险。** 它注册的是 `settings.section` 与 `window.__ModuleLoader__` 工厂这类宿主约定；DSH 处于 developer preview，**槽位或模块表一旦变动，页面可能整块不显示**（README 未给宿主版本区间）。
- **体量极小、迭代停滞的风险偏高。** 全部仅 **9 个文件**（lib ×2 / assets ×2 / `cordis.patch.yml` / `package.json` / `LICENSE` / `README.md` / `.gitignore`），**1 位贡献者、仅 2 个 Release（最新 `v1.0.1`）**、`pushedAt` 停在 **2026-08-14**——功能面窄、维护面薄，适合"拿来即用"，不宜当作长期基础设施。
- **可信度：** README 写清了数据来源、路由与持久化位置，且**唯一出网点被显式标注**，属于"讲得比较老实"的一类；但本文**未安装、未运行**，以上行为描述均来自 README 与元数据。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [Make0209/dsh-usage-stats](https://github.com/Make0209/dsh-usage-stats) |
| 描述 | `DeepSeek Harness 插件：GitHub 风格用量热力图 + Token / 缓存命中 / 账户余额看板 + 工作区别名管理。` |
| 许可证 | MIT（`Copyright (c) 2026 dsh-usage-stats contributors`） |
| 主语言 | JavaScript 100.0% |
| 技术栈 | Cordis 插件（host 半 `lib/index.js`）+ 浏览器 bundle（client 半 `lib/client.js`，React，`window.__ModuleLoader__` 工厂）；无第三方依赖 |
| 关注度 | 33 / 3 / 0（ungh.cc）；shields 报 stars 33、forks 3 |
| 开放 Issue / 贡献者 | shields 报 7 个 open Issue、1 位贡献者 |
| 维护状态 | 2026-08-14T14:10:10Z 创建；`pushedAt` 2026-08-14T15:05:17Z（`updatedAt` 2026-11-14T04:24:52Z） |
| 默认分支 | `main` |
| 发行版 | 2 个 Release（最新 `v1.0.1`，2026-08-14） |
| 体积 | 9 文件（ungh 文件清单，属下界；lib ×2、assets ×2、`cordis.patch.yml`、`package.json`、`LICENSE`、`README.md`、`.gitignore`） |

## 功能与形态

- **热力图**：53 周 GitHub 绿，每完成一个回合点亮；悬停按工作区显示次数明细与当日 Token。
- **统计卡片**：总花费 Token（分项）、缓存命中率、账户余额（DeepSeek 官方接口）、总使用次数、连续使用、各工作区 Token 进度条。
- **工作区别名**：头部「✎ 工作区别名」管理，持久化保存（`$DSH_HOME/storages` 的 KV 单元 `usage-stats-aliases`）。
- **时间范围切换**：近 30 天 / 近 90 天 / 全部；带动画，亮暗主题自适应。
- **两种安装路径**：官方 `dsh plugin ... add dsh-usage-stats`（推荐），或手动把包放进 `$DSH_HOME/profiles/node_modules/` 并在 `cordis.patch.yml` 里 `insert` 一行。
- **数据落点**：host 半扫描持久化会话日志（`turn/end` + `assistant/message.usage`）并监听 `session/event` 实时折叠；不写业务数据、只读日志。

## 使用前需要注意

- **⚠️ 余额卡片会出网**：它调用 **DeepSeek 官方 `/user/balance`** 并复用 `llm-deepseek` 的 API Key；对本机外请求敏感的环境，应明确这是本插件唯一的对外流量。
- **⚠️ 统计口径有前提**：README 明说**仅统计能归属到已注册工作区（按会话 cwd 匹配）的会话**——没注册工作区 / cwd 不匹配的会话**不会进热力图**，数字偏小属预期而非 bug。
- **⚠️ 依赖宿主内部槽位，版本兼容风险高**：注册 `settings.section` 与 `window.__ModuleLoader__` 工厂这类约定，DSH 处于 developer preview 且**本插件未声明宿主版本区间**，宿主一旦变槽位，页面可能整块不显示。
- **⚠️ 体量小、维护面薄**：**9 个文件、1 位贡献者、2 个 Release**、`pushedAt` 停在 **2026-08-14**；适合即用即弃，不建议当长期依赖。
- **⚠️ 安装需匹配 profile**：手动路径要求在 `$DSH_HOME/profiles/web/cordis.patch.yml` 里插入条目（Windows 用 junction），改错 profile 或路径会静默不生效。
- **⚠️ 本文未做任何实测**：**未 clone、未安装、未运行、未审计源码**；上述行为均来自 `README` 与 ungh / shields 元数据，引用前请自行核对当前版本。
- **⚠️ README 中徽章与相对图片链接（如 `assets/screenshot-*.png`）已改写为纯文本或省略**；关注度数据为 **2026-12-02 快照**。

## 什么时候会再看

- 想给本机的 DSH 会话用量（Token / 缓存命中 / 余额 / 按工作区分布）加一层**现成看板**时。
- 想参考"**一枚 `dsh.bundle` 插件如何同时写 host 半与 client 半、如何借 `settings.section` 挂设置页、如何在 host 侧用 `webServer` 暴露数据路由**"的最小样例时（9 个文件，读起来很快）。
- 需要给"**用量可视化**"与"**上下文成本审计**""**跨工具 Token 追踪**"划清边界时（见相关笔记）。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **本插件服务的宿主**：[deepseek-harness：DeepSeek 开源的 Agent 框架](deepseek-harness-DeepSeek开源Agent框架.md)——dsh 的 developer preview 状态与"会有破坏性变更"，正是本插件这类依赖宿主槽位的插件必须逐版适配的直接背景。
- **同属"DSH 插件生态"的一枚外围扩展**：[dsh-client-ui-skin-claude：给 DSH Web 界面换上 Claude 风格皮肤](dsh-client-ui-skin-claude-给DSH-Web界面换上Claude风格皮肤.md)——那枚也走 `dsh.bundle` + `cordis.patch.yml` 挂进 web profile、只改外观；可对照"**给宿主加**数据页"与本插件"**给设置面板加一页用量**"两类 UI 侧扩展。
- **同题不同层的"用量追踪"**：[codeburn：本地追踪 AI 编码 Token 用量与成本](codeburn-本地追踪AI编码Token用量与成本.md)——那枚是**跨工具**的本地 Token 用量 / 成本追踪；本插件是**DSH 内部**的用量看板（读宿主会话日志 + 查账户余额）。可对照"**站外汇总**"与"**站内看板**"两种口径。
- **相关对照**：[dsh-context-doctor：只读量化 DSH 每个请求背着的上下文注入物](dsh-context-doctor-DSH上下文注入审计插件.md)——一枚 DeepSeek Harness（DSH）**只读**审计插件：把 `AGENTS.md` 指令链、技能目录、工具 schema、MCP 工具面四项常驻注入物**逐项估成 token 成本**，检测重复段落与被遮蔽…。

## 参考来源

- 仓库主页与 README（核验日期 2026-12-02）：https://github.com/Make0209/dsh-usage-stats
- 许可证文件：`LICENSE`（MIT，`Copyright (c) 2026 dsh-usage-stats contributors`）
- 元数据：ungh.cc（repos / files / releases）与 shields.io 徽章，2026-12-02

以上信息核验于 2026-12-02：阅读了 `main` 分支 `README.md`、`LICENSE`、文件清单（9 项）及 ungh.cc / shields.io 元数据。**未 clone、未安装、未运行、未审计源码**，文中功能与技术栈除 README 明确表述外均为文件清单推断或元数据，未经实测。
