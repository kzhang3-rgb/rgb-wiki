# weight-space-programming（IyadhKhalfallah）：无梯度模型编辑、可逆 patch 与未复现的 LLM 实验

> 一位独立研究者用 Python / MLX 做的小规模实验集：把“直接改模型权重”做成可逆 patch（`base + active patches`），在表格、树模型、强化学习小网络和 Qwen3.5-0.8B 上试；最值得记的不是合成数据上的高跨度，而是两个诚实结果——**规则式编辑对合成缺陷有效但证据面窄**，以及**公开的 Qwen 0.8B 编辑只复现出约 1.2 倍概率提升，远低于公开声称的约 29 倍**。

- 状态：草稿
- 最近核验：2026-12-29（读 `main` 分支 `README.md`（125 行 / 8,011 字节）、`LICENSE`、`requirements.txt`、`requirements-llm.txt`、ungh 文件清单（84 项）与 ungh / shields 元数据；**未 clone、未安装 MLX、未下载任何数据集或模型、未复现任何实验**）
- 适用范围：`wsl` 核心用 Python / numpy / torch；树模型用 scikit-learn / XGBoost；LLM 部分仅支持 **Apple Silicon + MLX（mlx>=0.30、mlx-lm>=0.32）**；实验数据含自建合成集与公开数据集

## 核心结论

- **它是什么**：`IyadhKhalfallah/weight-space-programming` 的 README 说自己是受 MIT CSAIL 2026《Sparks of Weight-Space Programming》启发的实验集，主题为 **“editing and writing ML models directly without gradient descent”**：不用梯度，修复已训练模型、在网络中加入显式规则、零标签从零写模型（XGBoost JSON 与小型神经网络）。完整写作与图表在 `article/article.md`。
- **工程上最有用的是 `wsl` 的可逆编辑模型**：base model 不被修改，当前模型 = base + 活跃 patches；支持对切片做回归检查；操作是 JSON，包括 `set_input_like`、`shrink_input_toward`、`scale_input`、`set_weights`、`project_out`、`add_input`、`add_rule`（条件 → AND gate → 输出偏移的小 block）。支持导入/导出 PyTorch（TorchScript、weights-only `state_dict`、pickle 需 `--trust --code`）、scikit-learn（LogReg、MLP、带 StandardScaler 的 pipeline）与 XGBoost JSON；层覆盖 Linear / ReLU / Tanh / Sigmoid / BatchNorm1d（folded）/ Dropout / Identity / Flatten，任务覆盖二分类、多分类、回归。
- **README 的合成与表格结果（作者自述，未复现）**：
  - fraud demo：修 currency bias 改 32 个权重，再加 23 个权重的 gift-card rule；BRL false flags 7.2%→2.0%，scam caught 10%→98%。
  - router 四分类 demo：移除旧 routing habit 并加入 takeover rule；takeover tickets 2.6%→95.8%，其他 logits 变化小于 1e-7。
  - sklearn MLP / LogReg 修 currency bias 分别 5.7%→1.6%、6.8%→2.0%；回归 MAE 5.7→3.2 min；树模型 flags 约 6.5%→1.5%；RL Catch 手写 graft 后 score −0.1→+19.3（原始 +19.4）；CNN 去掉 camera-stamp shortcut 但 accuracy 只从 52% 到 71%。
  - 零标签手写 XGBoost 在乳腺癌数据 AUC 0.972（训练版 0.985）；rain tomorrow 用 10 个欧洲城市、测试 2026-07 至 2026-10，手写 v1/v3 AUC 0.809 / 0.815，对比 2.5 年数据训练版 0.839。公开、知名数据集与合成数据上的结果都不能直接外推。
- **LLM 部分是最重要的负面结果**：Qwen3.5-0.8B 用 MLX 在 Apple Silicon 上跑（内存上限 6 GB）；`llm/discover.py` 找候选方向、`search.py` 搜层/方向、`causal.py` 比较 base、published edit、own edit 的 teacher-forced 概率。README 自述**公开编辑使 P 提高约 29 倍，而作者自己的编辑只提高约 1.2 倍，未能复现公开效果**。这使它不只是“又一个权重编辑 demo”，也是一份值得保留的失败记录。
- **成熟度**：0 Star / 0 Fork、0 issues、0 contributors、0 Release；创建后约 23 分钟就停止更新（2026-11-06）；84 个文件、1 位作者、无第三方复现。适合当研究线索与工程参考，不适合作为生产工具。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [IyadhKhalfallah/weight-space-programming](https://github.com/IyadhKhalfallah/weight-space-programming) |
| GitHub 描述 | 无 |
| 许可 | **MIT** |
| 主语言 | Python（shields 顶层语言 99.5%） |
| 统计（ungh） | **0 Star / 0 Fork / 0 关注**；shields **0 Star / 0 Fork / 0 open Issue / 0 contributors** |
| 创建 / 更新 / 推送 | **2026-11-06T13:32:37Z / 2026-11-06T13:55:14Z / 2026-11-06T13:55:09Z** |
| 默认分支 / Release | `main`；**0 Release** |
| 文件清单 | **84 项**（ungh 下界）：根 `README.md`、`LICENSE`、`py.sh`、`wsl.sh`、`requirements.txt`、`requirements-llm.txt`；`llm/` 24、`experiments/` 20、`demo/` 10、`article/` 9、`wsl/` 9、`proofs/` 5 |
| 依赖 | 核心 `requirements.txt`：numpy≥2.0、torch≥2.5、scikit-learn≥1.5、xgboost≥2.1、joblib、matplotlib；LLM `requirements-llm.txt`：mlx≥0.30、mlx-lm≥0.32、datasets（Apple Silicon） |
| 数据 | Weather Open-Meteo（CC BY 4.0）、scikit-learn 乳腺癌数据集、OpenAI GSM8K，以及仓库内自建的合成 fraud / router / delivery 数据；数据各自按原许可 |

## 结构、实验与可信边界

**（一）`wsl/` 库。** 把神经网络表示成可检查的层序列，导入后保持不变，所有编辑作为 patch 叠加；支持逐 slice 回归检查与导出。`add_rule` 能在网络中加一个小 gate block（多条件 AND → 输出偏移），这解释了合成 fraud/router demo 为什么能用几十个权重改变行为。它不是通用“训练替代品”：对不在编辑范围内的行为、分布外输入、复杂非线性能力，合成 demo 不能证明。

**（二）`experiments/` 与 `demo/`。** 表格/树、RL Catch、CNN shortcut、合成欺诈/路由/配送、零标签 XGBoost 与 rain tomorrow 等；README 给出的跨度很大（如 2.6%→95.8%、10%→98%），都基于**作者自建、内置已知缺陷的合成数据**或简单公开数据集，且没有独立复现。

**（三）`llm/`。** 用公开的 Qwen3.5-0.8B 在 MLX 上寻找方向并尝试编辑，README 同时给出正面（发现相关方向）与负面（自己的 edit 远弱于公开编辑）结果；该结果提醒：**权重编辑的公开效果可能依赖具体编辑脚本、模型版本、tokenizer/评分口径，不能把论文/博客的倍数当作可迁移能力**。

**（四）`article/` 与 `proofs/`。** 含完整文章 `article/article.md`、六张图与生成脚本；`proofs/` 是证明/推导材料。本笔记未读全文，只读 README 与文件结构。

## 使用前需要注意

- **⚠️ 合成数据不能外推到生产**：fraud/router/delivery 都是自建合成集并内置已知缺陷；“加规则改 90 个百分点”不能当作真实风控/路由数据上的效果。
- **⚠️ LLM 实验未复现**：只有 Apple Silicon / MLX 路径；README 自己说自己的 edit 只到约 1.2×，未达到公开的约 29×。要复现公开效果需核对原论文/原实现，而不是直接引用本仓库。
- **⚠️ 单人、创建即停**：0 Star / 0 Fork / 0 contributors、2026-11-06 创建与最后推送同日、0 Release；84 文件里包含 article 图片和实验笔记，成熟度低。
- **⚠️ 导入安全**：PyTorch pickled module 需要 `--trust --code`，会执行代码；XGBoost JSON 与 sklearn pipeline 的编辑路径不同，导出不保证保留所有自定义 gate。
- **⚠️ 未运行**：未 clone、未安装 torch / MLX / xgboost、未跑 `wsl`、未复现任何百分比或 AUC。

## 什么时候会再看

- 想研究“把模型编辑做成可逆 patch + 逐 slice 回归”时，`wsl` 的结构是有用的实现参考。
- 想找“LLM 权重编辑负面/部分复现结果”的案例，提醒自己不要把博客数字直接外推时。
- 对比 AuremHQ 的数值估计器 + gate、NormalTechGuy 的 Agent 技能封装、effl-lab 的官方 LLM 写出 harness 时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)
- **理论/方法背景**：[权重空间编程不需要 Transformer](../../papers/权重空间编程不需要Transformer-LLM手写权重时选了稀疏表而非注意力.md)；[语言模型能改写自己的权重](../../papers/语言模型能改写自己的权重-无需梯度与训练靠自身推理自我改进与修复.md)
- **官方实现与同类工程**：[Weight-Space-Programming：effl-lab 官方代码与文本权重模型](Weight-Space-Programming-effl-lab官方代码与文本权重模型.md)；[weight-space-programming（NormalTechGuy）：Agent 技能与 MCP 工具包](weight-space-programming-NormalTechGuy的Agent技能与MCP工具包.md)；[weight-space-programming（AuremHQ）：wsp-kit](weight-space-programming-Aurem的wsp-kit小模型权重修复工具.md)
- **循环路线与目录**：[LoopedWSP：MBZUAI-ORYX 的循环权重空间编程官方仓库](LoopedWSP-MBZUAI的循环权重空间编程官方仓库.md)；[Awesome-Weight-Space-Programming：350+ 篇 WSP 文献目录](Awesome-Weight-Space-Programming-350篇WSP文献目录与证据矩阵.md)

## 参考来源

- 仓库主页：https://github.com/IyadhKhalfallah/weight-space-programming
- 读取内容：`README.md`、`LICENSE`、`requirements.txt`、`requirements-llm.txt`、目录结构、ungh 文件清单，2026-12-29
- 元数据：ungh.cc 与 shields.io 徽章，2026-12-29 快照
- README 引用的数据/上游：Open-Meteo（CC BY 4.0）、scikit-learn breast cancer、OpenAI GSM8K、MIT CSAIL《Sparks of Weight-Space Programming》

以上信息核验于 2026-12-29：**未 clone、未下载数据/权重、未运行、未复现任何实验**；所有数字均为 README 作者自述。
