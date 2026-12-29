# Weight-Space-Programming（effl-lab）：官方代码、56 个文本定义的 ARC 模型与复现边界

> 它是论文《权重空间编程不需要 Transformer》（arXiv 2611.22055，Ok & Lee）的**官方代码仓库**。最值得收藏的不是又一套“训练脚本”，而是仓库里 **56 个由 LLM 逐字写出的文本定义 ARC 模型**和 Linux/bubblewrap 下的写出—隔离—评分 harness；同时要记住 README 自己划的线：**measurement / analysis / plotting 代码不在仓库，100M–2.6B 的编辑后检查点也不在**，因此它不是一键复现整篇论文的包。

- 状态：草稿
- 最近核验：2026-12-29（读 `main` 分支 `README.md`、`LICENSE`、`pyproject.toml` / `requirements*.txt`、文件清单（2,372 项）与 ungh / shields 元数据；**未 clone、未安装 `bwrap`、未运行任何脚本或模型、未复现论文数字**）
- 适用范围：Linux 单机（README 要求 bubblewrap 0.6.3）；主环境 Python 3.11 + PyTorch 2.6；writer 需 Claude Code CLI 2.1.319 与已登录 profile；评分部分编辑后的 LM 与部分 baseline 需 CUDA GPU，2B–2.6B 起点准备用约 64 GB 内存

## 核心结论

- **官方仓库，但只覆盖论文的一部分**：`effl-lab/Weight-Space-Programming` 是 Hyunjong Ok 与 Jaeho Lee（POSTECH）论文的代码发布点；README 明确说明 **measurement / analysis / plotting 代码未随仓库提供**（例外是 `bm25/bm25.py`），且被编辑的 100M–2.6B released checkpoints（`lm-*`）未包含。它足以检查 **56 个文本定义的 ARC 模型**、BM25 对比与 harness 骨架，但不是一键复现全部图表/成绩的包。
- **仓库里最实在的资产**：
  - `models/<opus|sol|astra>/<run>/` 下共 **56 个由 LLM 写出的文本定义 ARC 模型**（Opus 20、Sol 18、Astra 18），合计约 **68 MB 文本**；含 LLM 写的模型说明/代码（如 `build.py`、`arch.py`、`NOTES.md`、缩减的 `result.json`）；
  - `wsp/` 任务加载、模型构建/运行、lineage 与 released-architecture 起点准备；
  - `harness/` bubblewrap 沙箱、网络代理、dispatch、lineage 控制与 scorer；
  - `prompts/` 原始任务提示；`baselines/` 梯度下降/微调脚本；`tests/` 离线 CPU 单测；`bm25/` 42 篇文本、检索 solver 与结果。
- **论文主张摘要（README 自述，本库另有论文笔记详录）**：只给模型 10 个带标注 ARC 示例，三个 writer（Claude Opus 5.5、GPT-6.1 Sol、GPT-6 Astra）自由设计架构时，都从 Transformer 转向**稀疏事实表 + 固定查表**；最佳测试准确率 **54.4%**，参数少约 **1,800 倍**，关联记忆模型 GPU 上最高快 **17 倍**。这些是论文数字，**项目笔记不把它们当已验证事实**。
- **为什么仍值得收藏**：这 56 个文本模型与 prompts 让“LLM 手写权重”从口号变成可检查的文本产物（架构、构建脚本、模型自述）；`harness/` 也示范了如何把不可信代码放进 bwrap、限制网络、记录 lineage、拒收梯度相关调用并评分。它适合研究方法与做对照实验，而不是当训练/生产工具。
- **状态与活跃度**：ungh **65 Star / 5 Fork / 1 关注**，shields **65 Star / 5 Fork / 1 open Issue / 1 contributor**；2026-11-17 创建，最后推送 2026-11-21（`updatedAt` 为 2026-12-20）；`main`；**0 Release**；文件清单 2,372 项。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [effl-lab/Weight-Space-Programming](https://github.com/effl-lab/Weight-Space-Programming) |
| 论文 / 项目页 | arXiv **2611.22055**；项目页 https://wsp-no-transformer.github.io/ |
| 作者 | Hyunjong Ok、Jaeho Lee（POSTECH） |
| 许可 | 代码与发布的文本模型 **MIT**；ARC 数据集通过 Hugging Face `allenai/ai2_arc`（CC BY-SA 4.0） |
| 主语言 | Python（shields 顶层语言 100%） |
| 统计（ungh） | **65 Star / 5 Fork / 1 关注**；shields **65 Star / 5 Fork / 1 open Issue / 1 contributor**，MIT |
| 创建 / 更新 / 推送 | **2026-11-17T00:02:08Z / 2026-12-20T21:12:39Z / 2026-11-21T07:14:38Z** |
| 默认分支 / Release | `main`；**0 Release** |
| 文件清单 | **2,372 项**（ungh 下界）：`models` 2,207、`wsp` 58、`bm25` 45、`harness` 23、`tests` 13、`baselines` 9、`prompts` 7、`assets` 5、`logs` 1 |
| 环境 | Linux + bubblewrap 0.6.3；主环境 Python 3.11.13（numpy 2.2.6、torch 2.6.0、pandas 2.3.3、pyarrow 22.0.0、transformers 5.1.0 等）；第二环境 `WSP_SLM_VENV` 用于 released-LM 微调与 Qwen/RWKV/UltraBERT 评分；`WSP_DATA_ROOT`、`HF_HOME`、`WSP_VENV`、`WSP_SLM_VENV`、`WSP_CLAUDE_BIN`、`WSP_CLAUDE_PROFILES`、`WSP_THREADS` 等环境变量 |

## 仓库结构与能拿到什么

**（一）文本定义的模型（`models/`）。** 目录按 writer（`opus`、`sol`、`astra`）与运行分组；模型不是二进制 checkpoint，而是可读的构建文件与文本知识/程序。README 给出 “released architectures” 的目录约定与评测入口；这是本仓库最容易直接检验的部分。

**（二）训练/写权重 harness（`wsp/`、`harness/`、`prompts/`）。** `wsp/` 负责加载任务、编译模型、运行；`harness/` 提供 bubblewrap 沙箱（只读/隐藏宿主路径）、网络代理、多 worker dispatch、lineage 记录和 scorer；`prompts/` 保存给 writer 的原始各版本提示。README 说 writer 经 Claude Code CLI 调用，受预算与沙箱约束；`tests/` 是可离线跑的 CPU 单测。

**（三）梯度基线（`baselines/`）。** 仓库带 GD / 微调脚本，用于与“梯度训练同任务/同数据”对照；这类基线需要 GPU 与额外环境，不在本笔记核验范围。

**（四）BM25 对照（`bm25/`）。** 42 篇文本用于关键词检索 baseline；这是论文中“同事实写进 Transformer/文本表”的对照物之一。README 说明唯一随仓库提供的分析代码是 `bm25/bm25.py`。

## 复现边界与使用前注意

- **⚠️ 不是端到端复现包**：无 measurement / analysis / plotting 全套代码（仅 BM25 例外）；无 100M–2.6B 编辑后 LM checkpoints；writer 依赖商业 Claude Code/Claude 登录环境。仓库能让外部研究者看权重文本、跑部分 harness 和 BM25，但不足以独立重建论文全部图表。
- **⚠️ 非确定性**：同一 CPU 上结果可复现，但跨 CPU 浮点求和顺序会差零点几个点（README 称 AMD EPYC 7302 可精确复现 `result.json`，Intel Xeon Silver 4314 的 given-transformer 分数最多差 0.4）；writer 调商用 LLM 本身非确定。
- **⚠️ 许可分层**：代码与发布的文本模型为 MIT；ARC 数据为 CC BY-SA 4.0，需要单独遵守归属/共享条款；不要因为根 `LICENSE` 是 MIT 就把 ARC 数据或第三方依赖一并视为 MIT。
- **⚠️ 极度活跃度有限**：1 位贡献者、0 Release、最后代码推送停在 2026-11-21；论文本身是 v1 预印本（截至库内论文笔记核验时零引用），项目仓库不能替代独立复现。
- **⚠️ 本文未做任何实测**：未 clone、未安装 bubblewrap / PyTorch / Claude Code、未跑 `wsp` 或 `bm25`、未验证“54.4%”“17×”等任何数字。

## 什么时候会再看

- 想读 LLM 实际写出的 ARC 模型文本、比较三个 writer 的架构差异，或研究“可读权重”如何组织时。
- 想参考隔离执行不可信模型代码（bubblewrap、网络隔离、lineage、评分器）的工程实现时。
- 想区分“论文自述结果”与“仓库实际携带的资产”时——它是很典型的官方代码仓库边界案例。
- 要对照后续的循环路线（Looped WSP）或轻量本地/Agent 封装时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)
- **本篇论文的完整阅读笔记**：[权重空间编程不需要 Transformer：让 LLM 手写权重时，它选了稀疏表而非注意力](../../papers/权重空间编程不需要Transformer-LLM手写权重时选了稀疏表而非注意力.md)
- **同一研究线的不同分支（论文）**：[语言模型能改写自己的权重：无需梯度与训练靠自身推理自我改进与自我修复](../../papers/语言模型能改写自己的权重-无需梯度与训练靠自身推理自我改进与修复.md)——那是模型改自己的权重，不是手写目标网络；两者不可混为同一篇前作。
- **同为不训练、直接写权重的工程/产品化**：[qwenputer：把一台 32 位 RISC-V 计算机编译进语言模型权重](qwenputer-把一台32位RISC-V计算机编译进语言模型权重.md)（编译器写权重）；[weight-space-programming（NormalTechGuy）：Agent 技能与 MCP 工具包](weight-space-programming-NormalTechGuy的Agent技能与MCP工具包.md)（把 WSP 封成 Agent 工具）；[weight-space-programming（AuremHQ）：wsp-kit](weight-space-programming-Aurem的wsp-kit小模型权重修复工具.md)（无 LLM 数值估计器）；[weight-space-programming（IyadhKhalfallah）：无梯度模型编辑实验集](weight-space-programming-Iyadh的无梯度模型编辑实验集.md)
- **后续循环路线**：[LoopedWSP：MBZUAI-ORYX 的循环权重空间编程官方仓库](LoopedWSP-MBZUAI的循环权重空间编程官方仓库.md)；[Looped-Weight-Space-image-vid-repro：迷宫动画复现](Looped-Weight-Space-image-vid-repro-LoopedWSP迷宫动画复现.md)
- **文献总目录**：[Awesome-Weight-Space-Programming：350+ 篇 WSP 文献目录](Awesome-Weight-Space-Programming-350篇WSP文献目录与证据矩阵.md)
- **更晚的 WSP 论文（2026-11 / 12）**：[权重空间编程写入上下文学习：用 16 个示例更新权重，让弱模型追平微调](../../papers/权重空间编程写入上下文学习-用16个示例更新权重追平微调.md)；[Looped Weight-Space Programming：LLM 手写单 block 循环 Transformer 执行长算法推理](../../papers/Looped权重空间编程-LLM手写单block循环Transformer执行长算法推理.md)

## 参考来源

- 仓库主页：https://github.com/effl-lab/Weight-Space-Programming
- 论文记录页：https://arxiv.org/abs/2611.22055 ；项目页：https://wsp-no-transformer.github.io/
- 读取内容：`README.md`、`LICENSE`、`requirements.txt` / `requirements-slm.txt`、`pyproject.toml`、ungh 文件清单，2026-12-29
- 元数据：ungh.cc 与 shields.io 徽章，2026-12-29 快照

以上信息核验于 2026-12-29：**未 clone、未运行、未复现论文或仓库中的任何实验、未验证 released models 的实际推理结果**；README 与元数据都可能继续变化。
