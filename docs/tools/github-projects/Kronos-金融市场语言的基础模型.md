# Kronos：把 K 线当成一种语言来预训练的金融基础模型

> 一句话概括：它是**面向金融 K 线（OHLCV）的首个开源基础模型**——先用专用 tokenizer 把连续多维行情量化成**分层离散 token**，再用 decoder-only 自回归 Transformer 预训练，把"预测走势"变成"预测 token"；最该记住的取舍是**它只是论文配套的研究模型而非交易系统**、**高 Star 但 `pushedAt` 已停在 2026-04**，以及**`Kronos-large` 并未开源**。本笔记未 clone、未运行、未复现。

- 状态：草稿
- 最近核验：2026-12-02（阅读 `master` 分支 `README.md`（336 行 / 16,657 B）、`LICENSE` 全文、文件清单（92 项，ungh 下界）、ungh.cc / shields.io 元数据；**未 clone、未安装、未运行、未复现任何预测或回测**）
- 适用范围：做金融时序 / 量化研究、想复现或微调 K 线基础模型的人；想参考"离散 token 化 + 自回归 Transformer"如何迁移到高噪声时序的人；需要 Qlib 微调模板的研究者。运行时为 **Python 3.10+**，预测走 PyTorch，微调示例依赖 Qlib 与多 GPU（`torchrun`）。

## 核心结论

**事实：**

- 官方描述（API 原文）：`Kronos: A Foundation Model for the Language of Financial Markets`。README 首段自述它是"**首个面向金融 K 线（candlesticks）的开源基础模型**，训练数据来自 **45 个以上全球交易所**"。
- **架构（README 原文，两阶段）**：① 专用 tokenizer 先把连续、多维的 K 线数据（OHLCV）量化成**分层离散 token**；② 在这些 token 上预训练一个大型自回归 Transformer，作为多种量化任务的**统一模型**。属 **decoder-only** 家族，明确针对金融数据"高噪声"的特性设计，而非通用时序基础模型（TSFM）。
- **模型库（Model Zoo）**均托管在 Hugging Face 的 `NeoQuasar` 组织下：`Kronos-mini`（tokenizer `Kronos-Tokenizer-2k`，上下文 2048，4.1M 参数，开源）；`Kronos-small`（`Kronos-Tokenizer-base`，上下文 512，24.7M，开源）；`Kronos-base`（`Kronos-Tokenizer-base`，上下文 512，102.3M，开源）；`Kronos-large`（上下文 512，499.2M，**未开源**）。
- **预测接口**：`KronosPredictor.predict(df, x_timestamp, y_timestamp, pred_len, T, top_p, sample_count)`。`df` 必须含 `['open','high','low','close']`，`volume` / `amount` 可选；返回按 `y_timestamp` 索引、含六个字段的 pandas DataFrame。另有 `predict_batch(...)` 用 GPU 并行处理多条序列，要求所有序列历史长度与预测长度一致。
- **上下文限制**：README 明确 `Kronos-small` / `Kronos-base` 的 `max_context` 为 **512**，超过会被 `KronosPredictor` 自动截断；`Kronos-mini` 为 2048。
- **微调管线（以中国 A 股为例）**：基于 [Qlib](https://github.com/microsoft/qlib) 的四步——配置（`finetune/config.py`）→ 数据准备（`finetune/qlib_data_preprocess.py`）→ 先微调 tokenizer 再微调 predictor（`torchrun` 多 GPU）→ 回测（`finetune/qlib_test.py`）。README 以 **Disclaimer** 明确声明：该管线"**只是演示，不是生产级量化交易系统**"，稳健策略还需组合优化、风险因子中性化等。
- **代码注释提示**：README 明说 `finetune/` 目录内"**大量代码注释由 AI 助手（Gemini 2.5 Pro）生成**，可能含不准确之处，应以代码本身为逻辑准绳"。
- **论文与进展**：论文 arXiv `2508.02739`（2025-08-02）；微调脚本 2025-08-17 发布；**2025-11-10 被 AAAI 2026 接收**；提供 BTC/USDT 未来 24 小时的在线演示页。
- **元数据**：许可 **MIT**（`Copyright (c) 2025 ShiYu`）；主语言 **Python 81.9%**（shields `languages/top`）；**48,326 Star / 8,006 Fork / 425 关注**（ungh），**223 个开放 Issue、18 位贡献者**（shields）；**2025-07-01 创建**、`pushedAt` **2026-04-13**；默认分支 `master`；**0 Release**；**92 文件**（`webui` 35、`examples` 20、`finetune_csv` 13、`finetune` 8、`tests` 5、`model` 3）。

**判断（未经实测）：**

- **它是论文的参考实现，不是产品**：Star 近 5 万，但仓库没有把"预测"包装成可部署服务；README 反复把微调管线限定为演示，工程上缺少交易成本、滑点、市场冲击、组合约束等环节。
- **热度与维护活跃度存在落差**：`pushedAt` 停在 **2026-04-13**（距核验日约 8 个月），同时挂着 **223 个开放 Issue**、**0 Release**；高 Star 不能直接等同于"持续维护、可依赖"。
- **预测是概率采样而非确定性回归**：`T`（温度）、`top_p`（核采样）、`sample_count`（多路径平均）决定输出；把它当成"给定输入就得到唯一价格"会误用。
- **资产开源不完整**：可复现的只有 mini / small / base 三档，`Kronos-large`（499.2M）没有放出；论文级效果未必能在开源档位上完整复现。
- **许可是分层的**：MIT 覆盖仓库代码；HF 上的模型权重是否另有条款、来自 45+ 交易所的训练数据能否再分发，README 未展开，需自行核对。
- 本文**未 clone、未安装、未运行**，不背书任何预测精度或回测收益。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [shiyu-coder/Kronos](https://github.com/shiyu-coder/Kronos) |
| 描述（API） | `Kronos: A Foundation Model for the Language of Financial Markets` |
| 许可证 | **MIT**（`Copyright (c) 2025 ShiYu`） |
| 主语言 | **Python 81.9%**（shields.io `languages/top`，2026-12-02） |
| 技术栈 | 据 README / 文件清单：Python 3.10+、PyTorch、Hugging Face Hub（`NeoQuasar` 模型库）、Qlib（微调示例）、`torchrun` 多 GPU、Comet.ml（可选） |
| 关注度 | **48,326 Star / 8,006 Fork / 425 关注**（ungh.cc，2026-12-02）；shields 报约 `48k` Star / `8k` Fork |
| 开放 Issue / 贡献者 | **223 开放 Issue**、**18 贡献者**（shields.io，2026-12-02） |
| 维护状态 | **2025-07-01 创建**；`pushedAt` **2026-04-13**（ungh）；last-commit 徽章为动态 SVG，未解析出具体时间 |
| 默认分支 | `master` |
| 发行版 | **0 Release**（仓库未发布任何 Release） |
| 体积 | **92 文件**（ungh 文件清单，属下界）；顶层 `webui:35`、`examples:20`、`finetune_csv:13`、`finetune:8`、`tests:5`、`model:3` |

## 功能与形态

- **基础模型本体**：面向 K 线的 decoder-only 模型，两阶段（tokenizer 量化 + 自回归预训练）；不是现成的交易策略或信号服务。
- **四档模型**：mini 4.1M / small 24.7M / base 102.3M 可下载，large 499.2M 未开源；small、base 上下文上限 512。
- **单序列预测**：`KronosPredictor.predict(...)` 负责预处理、归一化、采样预测与反归一化，直接返回 DataFrame。
- **批量预测**：`predict_batch(...)` 在多条序列上走 GPU 并行，要求 lookback 与 `pred_len` 对齐，缺失 `volume` / `amount` 自动补零。
- **微调模板**：`finetune/` 提供 Qlib 数据管线、tokenizer 与 predictor 两段训练、top-K 回测脚本；`finetune_csv/`（13 项）提供 CSV 路径的另一套脚本。
- **示例与可视化**：`examples/prediction_example.py`（含真值对比图）、`examples/prediction_wo_vol_example.py`（无成交量/额）；`webui/`（35 项）与在线演示页（BTC/USDT 24 小时）。
- **测试**：`tests/`（5 项），规模较小，未验证覆盖度。

## 使用前需要注意

- **⚠️ 维护活跃度需先确认**：`pushedAt` 停在 2026-04-13，距核验日约 8 个月无推送，且仓库有 **223 个开放 Issue**、**0 Release**；若要作为长期依赖，先评估 Issue 响应与是否仍在演进。
- **⚠️ 它是研究模型，不构成投资建议**：README 明示微调管线是"演示、非生产级量化系统"，模型原始输出也不等于可直接交易的"纯 alpha"；任何实盘决策与亏损风险由使用者自负。
- **⚠️ 预测是采样式的**：`T` / `top_p` / `sample_count` 控制随机路径生成，结果非确定性；`sample_count` 只是多路径平均，不代表置信区间。
- **⚠️ 上下文与档位限制**：small / base 的 `max_context` 只有 512，超长输入被自动截断；`Kronos-large`（499.2M）未开源，别按论文配置预期可完整复现。
- **⚠️ 许可是分层的**：MIT 只覆盖本仓库代码；Hugging Face 权重与"45+ 交易所"训练数据的再分发许可 README 未说明，用于商业产品或再发布前需逐项核对。
- **⚠️ 代码注释可信度**：`finetune/` 内大量注释由 AI（Gemini 2.5 Pro）生成，README 自述"可能不准确"，排错时以代码逻辑与实际运行为准。

## 什么时候会再看

- 需要把"离散 token 化 + 自回归 Transformer"迁移到其他高噪声时序任务时，作为架构参照。
- 想用 Qlib 在自己的 A 股数据上走一遍"tokenizer → predictor → 回测"流程时。
- 要比较金融时序基础模型（Kronos vs 通用 TSFM）的建模取舍时。
- 仓库恢复推送、发布首个 Release，或 `Kronos-large` 开源时，需要重新核验。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [TradingAgents-把交易公司搬进多Agent的LLM金融交易框架.md](TradingAgents-把交易公司搬进多Agent的LLM金融交易框架.md)：那篇是多 Agent + LLM 的**决策框架**（分析师、研究员辩论、风控），本篇是**单一 K 线序列模型**；差异在"谁来做判断"——前者用语言模型分工，后者直接预测 OHLCV token。
- [ai-hedge-fund-可回测与模拟盘的AI对冲基金引擎.md](ai-hedge-fund-可回测与模拟盘的AI对冲基金引擎.md)：那篇强调"基金 / 策略 / 分析师"三层可插拔与回测-模拟盘同路径；本篇只提供预测器与微调示例，没有组合与账本层，可视为那类系统的"信号源"候选。
- [QuantDinger-开源AI交易操作系统.md](QuantDinger-开源AI交易操作系统.md)：那篇是能下真实订单的交易 OS（部署、调度、风控），本篇明确不是交易系统；对照点是"研究模型"与"生产执行系统"的边界。

## 参考来源

- GitHub 仓库：<https://github.com/shiyu-coder/Kronos>
- README / 许可：<https://github.com/shiyu-coder/Kronos/blob/master/README.md>、<https://github.com/shiyu-coder/Kronos/blob/master/LICENSE>
- 论文：<https://arxiv.org/abs/2508.02739>；在线演示：<https://shiyu-coder.github.io/Kronos-demo/>
- 元数据来源：ungh.cc（`repos` / `releases` / `files`）与 shields.io 徽章，均于 2026-12-02 核验

以上信息核验于 2026-12-02：均按 `master` 分支 `README.md`、92 项文件清单与 `LICENSE`、ungh.cc / shields.io 元数据整理。**未 clone、未安装、未运行**；功能描述除 README 明确表述外为文件清单推断，未独立验证。
