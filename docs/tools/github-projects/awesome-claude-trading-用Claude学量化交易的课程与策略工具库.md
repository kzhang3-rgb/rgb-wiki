# awesome-claude-trading：用 Claude 学量化交易的课程与策略工具库

> 面向“从零学量化交易”的课程 + 工具库：7 阶段学习地图、44 个策略、13 个可运行回测、100 条 Claude prompts，覆盖基础/风险/回测/链上/面试，并做成英/简中/日多语言。README 徽章标 MIT + CC BY 4.0、4.9k★；但仓库仅 2 贡献者、23 open Issue、创建 3 周只推过一次，策略/回测/Claude 提示均非投资建议，需警惕过拟合与加密资产风险。

- 状态：草稿
- 最近核验：2026-12-29（读 `main` 分支 `README.md` 前段（11,955 字符）、`README.zh-CN.md` 文件信息、ungh 文件清单（307 项）、元数据；**未 clone、未运行任何回测/策略/Claude prompt、未交易、未验证数据或收益**）
- 适用范围：想用 Claude/Agent 辅助学习量化交易、策略研究与回测的人；README 强调在 GitHub 内学习、Claude 在每页一键可用；涉及 onchain/crypto，风险更高
- 入库备注：用户输入 `https://github.com/RitOnchain/awesome-claude-tradin` 少了一个 `g`（404）；核对同 owner 仓库后确认实际为 **`RitOnchain/awesome-claude-trading`**，本笔记与索引按实际仓库记录并注明修正

## 核心结论

- **它是什么**：`RitOnchain/awesome-claude-trading` 定位为 “learn quant trading from zero, with Claude as your tutor, coder and risk manager”，是“free, open-source course + toolkit”，从“什么是 Sharpe ratio”一路到设计、测试与安全运行系统化交易策略；强调全部在 GitHub 内完成，每页都可一键唤起 Claude。
- **内容面（README 自述/徽章）**：7 阶段 learning map + 30 天计划与 checkpoint；**44 个策略**（来自公开研究，用通俗英文重写）；**13 个可运行回测**；**100 条 Claude prompts**；分区含 Learn/Foundations、Strategies、Backtesting、Code、Claude、Onchain、Risk、Tools、Interview prep 等；多语言英/简中/日（README、zh-CN、ja 目录）；`ja/` 92、`zh-CN/` 92、`strategies/` 52、`code/` 16、根 9、`claude/` 7、`foundations/` 6、`.claude/` 5、`backtesting/` 4、`learn/` 4、`onchain/` 4、`risk/` 4、`tools/` 4、`.github/` 3。
- **热度与异常增长**：ungh **4,855 Star / 717 Fork / 13 关注**；shields **4.9k Star / 716 Fork / 23 open Issue / 2 contributors / `license not identifiable by github` / 顶层语言 100.0% / last_commit=december / created=december**；创建 **2026-12-08**，2026-12-09 最后推送、2026-12-28 元数据更新；**307 项文件**（`.md` 287、`.py` 14、无扩展名 2、`.png` 2、`.yml` 1、`.txt` 1）；**0 Release**；有 `LICENSE`；无根 manifest；3 周 4.9k★ 且仅 2 贡献者、1 次推送，增长异常快。
- **许可与声明**：README 徽章写 **MIT + CC BY 4.0**（代码 MIT、内容 CC BY 4.0，具体见 `LICENSE`/`LICENSE-CONTENT` 等文件，本笔记未读原文）；shields 无法识别组合许可；README 末尾有 “License & disclaimer” 章节；文中多为教育/研究内容与外部链接（hft.md、quants.md、X @RitOnchain）。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [RitOnchain/awesome-claude-trading](https://github.com/RitOnchain/awesome-claude-trading)（输入拼写 `awesome-claude-tradin` 已修正） |
| GitHub 描述 | Curated list of awesome Claude trading resources. |
| 许可 | README 徽章标 **MIT + CC BY 4.0**；根 `LICENSE`；shields 报 `not identifiable by github`；代码/内容/第三方研究资料分别核对 |
| 主语言 | Markdown（`.md` 287）为主，Python（`.py` 14，用于回测/代码）；shields 顶层语言 100.0% |
| 统计（ungh） | **4,855 Star / 717 Fork / 13 关注**；shields：**4.9k Star / 716 Fork / 23 open Issue / 2 contributors** |
| 创建 / 更新 / 推送 | **2026-12-08T10:52:45Z / 2026-12-28T21:36:23Z / 2026-12-09T10:21:23Z** |
| 默认分支 / Release | `main`；**0 Release** |
| 文件清单 | **307 项（ungh 下界）**：`ja/`（92）、`zh-CN/`（92）、`strategies/`（52）、`code/`（16）、根 9、`claude/`（7）、`foundations/`（6）、`.claude/`（5）、`backtesting/`（4）、`learn/`（4）、`onchain/`（4）、`risk/`（4）、`tools/`（4）、`.github/`（3） |
| 文档/入口 | `README.md` 11,955 字符、`README.zh-CN.md` 10,604 字符、`README.ja.md`；`LICENSE`；徽章：44 strategies、13 runnable backtests、100 Claude prompts、MIT + CC BY 4.0；X @RitOnchain；外部站点 hft.md、quants.md；learning-map/、strategies/README.md、code/README.md、claude/prompts.md 等 |

## 功能与形态

**（一）课程化学习地图。** README 给 7 阶段学习地图、30 天计划与 checkpoint，从基础数学/市场概念到策略、回测、风险与上线；`foundations/`、`learn/`、`backtesting/`、`risk/`、`onchain/`、`interview-prep/` 等目录是文档课程。

**（二）策略库与回测代码。** `strategies/` 52 项（README 称 44 策略）用通俗语言改写公开研究；`code/` 16 项、`.py` 14 个承载“13 个可运行 backtest”；`backtesting/` 4 项讲防自欺/评估；`onchain/` 4 项涉及链上与加密资产策略；README 称可设计、测试与安全运行系统化策略，但未提供实盘交易执行/券商接口证据。

**（三）Claude 作为导师/编码/风控。** `claude/` 7 项含 `prompts.md`（徽章 100 条 prompt），`.claude/` 5 项提供项目级 Claude 配置/命令，让 Claude 在仓库中解释概念、写策略代码、做风险审查；README 提供 companion site 与 follow 按钮，鼓励关注 X 获取每日新资源。

**（四）多语言与检索。** 英/简中/日三套 README 与 `ja/`、`zh-CN/` 各 92 项本地化文档；策略/代码/回测/风险/链上/面试分目录，适合按主题查阅；仓库无 Release，只有 main 源码/文档。

## 使用前需要注意

- **⚠️ 不是投资建议、不保证收益**：README 有 License & disclaimer，但交易策略/回测/Claude 输出可能被误读为买卖建议；Claude 不是持牌顾问/fiduciary，可能生成错误公式、代码或用未来数据；任何实盘前需独立验证、模拟盘、小资金与风控，损失风险自负。
- **⚠️ 回测偏差与过拟合**：13 个可运行回测与 44 个策略未经本笔记运行核验；常见前视偏差、生存者偏差、忽略手续费/滑点/借贷/资金费率/流动性/市场冲击、参数过拟合、样本外失效；README 声称“Don't fool yourself”章节不等于所有代码已通过审查；加密/链上策略波动、MEV/合约漏洞、交易所/托管风险更高。
- **⚠️ 内容生成与质量/热度异常**：3 周 4.9k★ 却仅 2 contributors、23 open Issue、2026-12-09 后未再推送；`.md` 287 个、大量多语言镜像，可能是 AI 批量生成/营销增长；README 有 follow @RitOnchain、每日免费资源、companion sites 引流；策略/论文引用准确性、代码可运行性与数据来源未核验，不能因 star 多就信任。
- **⚠️ 许可/第三方内容**：MIT + CC BY 4.0 的适用范围需读 `LICENSE`（shields 无法识别）；策略改写自公开研究/论文，原文图表、数据集、外部站点与第三方代码有各自版权；CC BY 需署名；若复制课程/策略内容需保留许可与归属；不是 OSI 单一许可的简单 MIT。
- **⚠️ 代码执行与数据安全**：`code/*.py` 可能拉取行情/链上数据、使用 API Key/交易所凭据（本笔记未读代码确认）；运行陌生人回测代码/安装依赖前审计，勿把交易所密钥/钱包私钥放进仓库或 Claude 上下文；`.claude/` 配置可能影响 Agent 行为。
- **⚠️ 输入拼写修正**：原 URL `awesome-claude-tradin` 404，实际仓库末尾为 `trading`；如引用请以 `RitOnchain/awesome-claude-trading` 为准；同名/仿冒仓库可能借热度出现，核对 owner。
- **⚠️ 未实测**：未 clone、未运行回测/策略/prompt、未验证任何策略收益/Sharpe/回撤或代码正确性；仅记录结构、声明与风险。

## 什么时候会再看

- 想用 Claude 辅助系统学习量化交易基础、策略分类、回测与风险清单，并需要多语言课程结构时（只作学习框架）。
- 研究“课程 + 策略库 + 回测代码 + Claude prompts + 多语言”的 awesome/教育类仓库如何组织与增长时。
- 评估 AI 生成金融教育内容、回测偏差与加密策略风险时。

## 相关笔记

- [返回 GitHub 项目收藏索引](README.md)
- [TradingAgents：把交易公司搬进多 Agent 的 LLM 金融交易框架](TradingAgents-把交易公司搬进多Agent的LLM金融交易框架.md)
- [Vibe-Research：A 股美股港股投研工作台](Vibe-Research-A股美股港股投研工作台.md)

## 参考来源

- [RitOnchain/awesome-claude-trading（GitHub）](https://github.com/RitOnchain/awesome-claude-trading)
- [项目 README](https://github.com/RitOnchain/awesome-claude-trading/blob/main/README.md)
- [项目 README（简体中文）](https://github.com/RitOnchain/awesome-claude-trading/blob/main/README.zh-CN.md)
- [ungh.cc 仓库元数据](https://ungh.cc/repos/RitOnchain/awesome-claude-trading)

> 核验说明：以上基于 2026-12-29 的 README 前段、文件清单与 ungh / shields 快照；未安装运行、未验证任何策略/回测/prompt 或收益，不构成投资建议；用户输入仓库拼写已修正并注明。
