# ai-goofish-monitor：Playwright 与 AI 驱动的闲鱼多任务商品监控系统

> 闲鱼多任务商品监控：Playwright 抓取 + AI 多模态判定 + 即时通知 + Web 后台 + 多账号/代理轮换，MIT、2.3 万★。它处在“账号自动化 + 平台商品抓取”的敏感类别，本笔记只记元数据、功能结构与风险，不写安装或使用步骤；同时需注意 README 顶部推广同名商业云平台。

- 状态：草稿
- 最近核验：2026-12-29（读 `master` 分支 `README.md` 前段（8,584 字符）、`pyproject.toml` 测试标记、ungh 文件清单（319 项）、Release 与元数据；**未克隆、未安装、未登录闲鱼账号、未运行浏览器任务或 AI 分析**）
- 分类：敏感类别（平台账号自动化 / 商品抓取 / 多账号与代理轮换）；仅记录元数据、结构与风险

## 核心结论

- **它是什么**：`Usagi-org/ai-goofish-monitor` 是“基于 Playwright 和 AI 的闲鱼多任务实时/定时监控系统，配备 Web 管理后台”。核心用途是按关键词/价格/筛选条件持续扫描闲鱼商品，用多模态模型分析图文，把符合条件的商品通过多渠道推送。
- **功能面（README 自述）**：Web 可视化任务/账号/AI 标准/日志/结果管理；自然语言创建任务；多任务并发（各自关键词、价格、筛选、AI Prompt）；高级筛选（包邮、新发布时间、省/市/区三级区域）；即时通知（ntfy.sh、企业微信、Bark、Telegram、Webhook）；Cron 周期调度；多账号管理、任务绑定账号、代理池轮换与失败重试；Docker 容器化部署。
- **工程结构**：ungh **23,014 Star / 3,624 Fork / 84 关注**；shields **23k Star / 3.6k Fork / 63 open Issue / 22 contributors / MIT / 顶层语言 48.3%**；创建 2025-07-16，2026-12-28 更新与推送；**319 项文件**（`.py` 115、`.vue` 79、`.ts` 46、`.json` 16、`.md` 11、`.ps1` 8、无扩展名 7、`.bat` 6），`web-ui/` 143、`src/` 77、`tests/` 43、根 31、`scripts/` 8、`chrome-extension/` 5、`static/` 4、`.github/` 3、`docs/` 3、`prompts/` 2；有 `LICENSE`、`pyproject.toml`、`requirements.txt`。
- **存储与配置形态**：README 称在线主存储为 SQLite（`data/app.sqlite3`，可由 `APP_DATABASE_FILE` 覆盖），启动自动建表并一次性导入旧 `config.json`/`jsonl/`/`price_history/`；`state/`（登录态 Cookie 文件）、`prompts/`、`logs/`、`images/`、`config.json` 等仍为文件系统持久卷。`pyproject.toml` 仅见 pytest 配置，其中标记了需真实凭据与外部服务的 `live`/`live_slow` 测试。
- **版本与商业推广**：**10 个 Release**，最新 `2.5`（2026-10-09），`2.4`（2026-04-27）、`2.3`（2026-03-18）在前，Release 均无资产；README 首屏“重要通知”即推广商业云平台 **MyGoofish**（宣称秒级上新代淘/提醒、大模型+决策模型 AI 研判、开放注册），开源版与云平台功能差异与数据边界未核验。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [Usagi-org/ai-goofish-monitor](https://github.com/Usagi-org/ai-goofish-monitor) |
| GitHub 描述 | 基于 Playwright 和 AI 实现的闲鱼多任务实时/定时监控与智能分析系统，配有完整后台管理 UI；商业版 mygoofish.com |
| 许可 | **MIT**（根 `LICENSE`、README 徽章一致） |
| 主语言 | Python（`.py` 115）+ Vue/TypeScript（`.vue` 79、`.ts` 46）；shields 顶层语言 48.3% |
| 统计（ungh） | **23,014 Star / 3,624 Fork / 84 关注**；shields：**23k Star / 3.6k Fork / 63 open Issue / 22 contributors** |
| 创建 / 更新 / 推送 | **2025-07-16T08:13:41Z / 2026-12-28T15:44:22Z / 2026-12-28T06:50:27Z** |
| 默认分支 / Release | **`master`**；**10 个 Release**，最新 `2.5`（2026-10-09）、`2.4`（2026-04-27）、`2.3`（2026-03-18） |
| 文件清单 | **319 项（ungh 下界）**：`web-ui/`（143）、`src/`（77）、`tests/`（43）、根 31、`scripts/`（8）、`chrome-extension/`（5）、`static/`（4）、`.github/`（3）、`docs/`（3）、`prompts/`（2） |
| 文档/清单 | `README.md` 8,584 字符、`README_EN.md` 12,192 字符；`LICENSE`；`pyproject.toml`（pytest 配置）；`requirements.txt`；配套 Chrome 扩展（登录态导出）；静态截图 `static/img*.png` |

## 功能与形态

**（一）任务与 AI 分析。** Web 后台创建多个监控任务，自然语言即可生成任务/提示词；每个任务可独立设置关键词、价格区间、包邮、发布时间、地区与筛选条件，并选用支持图片的多模态模型分析商品图片/描述，判断是否值得提醒。

**（二）调度与通知。** 任务可实时或按 Cron 周期运行；命中结果推送 ntfy.sh、企业微信、Bark、Telegram、Webhook；支持结果查看与运行日志；并发任务、失败重试、账号轮换与代理池轮换。

**（三）账号与浏览器自动化。** `chrome-extension/` 用于导出登录态，账号登录态以 Cookie 文件保存在 `state/`；Playwright 驱动 Chromium 访问闲鱼，Docker 镜像内置 Chromium；多账号与代理池降低单账号频率风险，但同时对平台规则、账号安全与稳定性提出更高要求。

**（四）后台与部署。** README 提供 Docker Compose（SQLite 主库挂载 `./data`）、Windows 一键脚本（`.bat`/`.ps1`）、本地开发前后端；默认 Web 端口 8000、默认管理员账号密码在 README 明示为 `admin/admin123`；首次升级可导入旧文件存储。

**（五）测试与商业化。** `pyproject.toml` 仅含 pytest 标记（普通测试 + 需真实凭据/外部流量的 live 测试）；README 顶部推广 MyGoofish 商业版（闭源云服务，额外“秒级商品上新代淘/提醒”与“大模型+决策模型 AI 研判”），两者数据、隐私、费用与可靠性需分别评估。

## 使用前需要注意

- **⚠️ 平台规则与账号风险**：用 Playwright/Cookie/代理池模拟真人高频抓取闲鱼商品、使用登录态、多账号轮换，可能违反闲鱼服务条款，导致验证码、限流、封号或法律/合规争议；本笔记仅记结构，不提供任何部署、登录态获取、代理或绕过验证步骤。
- **⚠️ Cookie/凭据与敏感数据**：`state/` 是闲鱼登录态 Cookie 文件，泄露即可被接管账号；README 还列出默认 Web 管理员 `admin/admin123`，若公网暴露可被直接接管后台并窃取 Cookie、配置与通知密钥；必须改强密码、限制来源、加 HTTPS，且勿将 `state/`、`.env`、数据库提交到 Git。
- **⚠️ AI 分析成本与数据外发**：任务要求配置 OpenAI 兼容的 API Key、Base URL 与支持图片的模型；商品图文会发给第三方模型，产生 token 费用；AI 判断可能误报/漏报/被商品文案“提示注入”，不能当作真实价格、真伪或卖家信誉保证。
- **⚠️ 第三方通知渠道泄露**：ntfy、企业微信、Bark、Telegram、Webhook 的令牌/URL 存在配置或数据库中，误发/泄露会让商品监控结果外泄；公开日志/截图前需脱敏。
- **⚠️ 默认配置与项目迭代**：0 Release 资产、10 个 Release 多为版本标记、63 open Issue；Docker 镜像 `ghcr.io/usagi-org/ai-goofish:latest` 与 README 提到的第三方加速镜像来源不同，需校验来源；默认密码/端口/挂载路径不可直接照搬上线。
- **⚠️ 商业版推广与文档营销**：README 首段即引导注册 MyGoofish 商业平台并承诺更强功能，属项目方商业推广；本笔记未评估其收费/服务；开源版与商业版可能功能不同。
- **⚠️ 未实测**：未克隆、未安装、未配置 API Key 或登录态、未启动浏览器、未验证监控准确率/通知/多账号轮换；所有能力依据 README 与文件结构。

## 什么时候会再看

- 研究“Playwright 浏览器自动化 + 多模态 LLM 筛选 + 任务调度 + 多渠道通知 + Web 后台”的垂直监控系统架构时（只看代码/架构，不做违规使用）。
- 评估平台账号自动化、多账号/代理轮换、Cookie 管理与 AI 提示注入风险时。
- 需要对比闲鱼客服机器人/自动回复方案时（另见 XianyuAutoAgent、xianyu-auto-reply-fix）。

## 相关笔记

- [返回 GitHub 项目收藏索引](README.md)
- [XianyuAutoAgent：闲鱼 7×24 AI 客服机器人与多专家议价](XianyuAutoAgent-闲鱼智能客服机器人与多专家议价系统.md)
- [xianyu-auto-reply-fix：多账号闲鱼客服自动回复与自动发货管理系统](xianyu-auto-reply-fix-多账号闲鱼客服自动回复与自动发货管理系统.md)

## 参考来源

- [Usagi-org/ai-goofish-monitor（GitHub）](https://github.com/Usagi-org/ai-goofish-monitor)
- [项目 README](https://github.com/Usagi-org/ai-goofish-monitor/blob/master/README.md)
- [项目 README（English）](https://github.com/Usagi-org/ai-goofish-monitor/blob/master/README_EN.md)
- [ungh.cc 仓库元数据](https://ungh.cc/repos/Usagi-org/ai-goofish-monitor)

> 核验说明：以上基于 2026-12-29 的 README 前段、pyproject.toml 摘录、文件清单、Release 与 ungh / shields 快照；未安装运行，未验证任何监控效果、AI 判定或商业版服务，亦未记录安装/使用步骤。
