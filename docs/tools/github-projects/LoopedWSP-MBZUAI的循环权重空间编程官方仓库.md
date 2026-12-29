# LoopedWSP（MBZUAI-ORYX）：用约 1.99 万权重与循环 pass 写出的算法 transformer

> 这是 MBZUAI-ORYX 的官方 Looped Weight-Space Programming 仓库：主张一个前沿 LLM 在 39 分钟、约 19 美元成本内，手写一个仅 19,936 个权重的单 block 循环 transformer，就解出 100% 的 Maze-Hard、Hanoi、Sudoku-Extreme 与 GraphWalks 等任务。**最值得收藏的是权重、prompt 与循环推理框架，而不是把 README 的 100% 当作独立验证事实**——它很新、只有作者自述，发布权重不等于公开或复现了写权重全过程。

- 状态：草稿
- 最近核验：2026-12-29（读 `main` 分支 `README.md`、`LICENSE`、`CITATION.cff`、`weights/README.md` 与子目录说明、ungh 文件清单（142 项）与 ungh / shields 元数据；**未 clone、未下载 Hugging Face 权重、未安装依赖、未运行任何任务、未复现任何数字**）
- 适用范围：运行已发布权重只需 Python 3 + numpy（`weights/run.py`）；不需要 GPU 训练；不包含从零写权重的 Claude Code 会话脚本

## 核心结论

- **它是什么**：`mbzuai-oryx/LoopedWSP` 是 arXiv:2612.41432《Looped Weight-Space Programming》的官方仓库（MBZUAI Oryx），项目页 https://mbzuai-oryx.github.io/LoopedWSP/ ；README 作者列为 Abdelrahman Elsayed*、Ahmed Heakl*、Abdelrahman Shaker、Fahad Khan、Salman Khan，并列出 Claude Opus 5.5（* 为共同一作）。仓库发布 **预训练好（更准确地说是手写完成）的 transformer 权重、运行脚本与提示词**，而不是训练框架。
- **核心主张（README 自述、作者结果）**：对 hard 30×30 maze（Maze-Hard，最短路径 >110 步），文本回答的 Claude 只解出 26%；改让它在一个 Claude Code session 中写出一个小 transformer 的约 **19,936 个权重**（不用训练），约 **39 分钟、约 19 美元** token 成本，之后该权重解出 **100% test mazes**。机制是**单 block 循环**：每个 pass 推进一步最短路搜索，所以更大的 maze 主要增加 passes 而不是增加权重；README 称同一权重解 100% 60×60 / 100×100，但 Claude 只检查到 45×45；权重上限 1,000 时新 session 写出 928 权重仍 100%。
- **其他自述结果（未独立验证）**：Claude 用同一方法为另外 8 个 benchmark 任务各写出 transformer，全部通过交给它的 test；包括 Sudoku-Extreme 解出全部 141,040 题；Tower of Hanoi 单 block 3,686 个权重循环超过 200 万次、走完 20 盘 1,048,575 步；GraphWalks 输入可到 100 万 token，称 100% 对比 Claude Opus 5.5 文本 66.8%；还包括 BIG-Bench Hard 中的 Boolean Expressions、Dyck Languages、Web of Lies、Shuffled Objects 等。对比表中 LDT 99.8% Maze-Hard、EBR 93.5%、同架构梯度训练 0%。**这些全部来自 README，本笔记未运行、未查原始测试集、未复现。**
- **仓库里有什么**：`weights/` 107 个文件，含 10 个任务的 transformer 权重、`run.py` 与 `weights/README.md`；`weights/more_networks/` 还有 chess、CLRS（LCS length、MST Prim 等）等更多网络；`prompts/` 23 个文件，是每个实验给 Claude 的第一条消息原文、Figure 10 prompts 与说明；`assets/` 8；`CITATION.cff`；`LICENSE`；`README.md`。**0 Release、无预打包二进制资产**。
- **成熟度与两种热度口径**：ungh 报 **159 Star / 28 Fork / 1 watcher**；shields 报 **248 Star / 43 Fork、1 open Issue、3 contributors**；两源差异大，索引与笔记并列记录。2026-11-23 创建、2026-12-25 最后推送；142 个文件；只有 3 位贡献者；**未见独立复现**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [mbzuai-oryx/LoopedWSP](https://github.com/mbzuai-oryx/LoopedWSP) |
| GitHub 描述 | “Looped Weight-Space Programming: LLM-Written Transformers for Long Algorithmic Reasoning” |
| 论文 / 项目页 | arXiv:2612.41432；https://mbzuai-oryx.github.io/LoopedWSP/ |
| 作者（README） | Abdelrahman Elsayed*、Ahmed Heakl*、Abdelrahman Shaker、Fahad Khan、Salman Khan、Claude Opus 5.5（* 共同一作） |
| 许可 | **MIT**（README 称仓库与博客中代码、权重、文本、图、动画全部 MIT；`CITATION.cff` 日期 2026-11-09，类型 article + blog） |
| 主语言 | shields 顶层语言 100%（运行脚本为 Python 3 + numpy） |
| 统计（ungh） | **159 Star / 28 Fork / 1 关注**；shields **248 Star / 43 Fork、1 open Issue / 3 contributors** |
| 创建 / 更新 / 推送 | **2026-11-23T06:25:04Z / 2026-12-25T11:11:19Z / 2026-12-25T14:59:27Z** |
| 默认分支 / Release | `main`；**0 Release** |
| 文件清单 | **142 项**（ungh 下界）：`weights/` 107、`prompts/` 23、`assets/` 8、`.gitignore` 1、`CITATION.cff` 1、`LICENSE` 1、`README.md` 1 |
| 模型产物 | README 指向 Hugging Face 权重 `ahmedheakl/LoopedWSP` 与 Hugging Face Space（本笔记未访问、未下载） |

## 机制、任务与可检查的东西

**（一）Looped WSP 是什么。** 普通 WSP 让 LLM 写出目标网络的全部权重；Looped WSP 让它写一个**单 block、权重很少、可重复执行 R(n) 次的 transformer**，用循环次数换深度/计算。README 把 maze、Hanoi、Sudoku 等长算法任务映射到不同循环网络；每个 pass 不是重新采样，而是固定权重下的前向迭代。

**（二）权重的规模与任务覆盖。** `weights/` 的 10 个 maze/Hanoi 等 transformer 加 `weights/more_networks/` 的更多网络（README 提到 chess_v13–v16、clrs_lcs_length、clrs_mst_prim 等）；`weights/README.md` 说明各任务入口。官方仓库让外部者能直接检查/运行作者发布的权重，而不只是看论文图。

**（三）prompts 是原始材料。** `prompts/` 保存 23 份给 Claude 的 brief / 第一条消息与说明（包括 Figure 10 的 prompts）；**本笔记只记存在与数量，不转录任何 prompt 全文**。论文的写作过程依赖 Claude Code 工具与这些提示，仓库没有提供可重放的完整工具/会话记录或通用写权重脚本。

**（四）成本与数字化结果的性质。** 39 分钟、$19、19,936 权重、100% 各任务，是作者在特定 Claude 版本、特定 benchmark 切分、特定运行环境下的**自述**；没有独立复现，也未见对所有任务的外部复核。数据集各自有其许可（ARC/CLRS/GraphWalks/BIG-Bench 等），根 MIT 不覆盖第三方数据集与底层模型的原有许可。

## 使用前需要注意

- **⚠️ 所有核心数字均为作者自述**：100% Maze-Hard、60×60/100×100、Sudoku 141,040、Hanoi 1,048,575 步、GraphWalks 1M token、39 分钟/$19、19,936 权重等，本笔记都未复现；论文与仓库很新（2026-11-23 创建）。
- **⚠️ 官方仓库≠完整复现**：有发布权重与 prompts、无 Release；没有可复现“从零写出这些权重”的单一脚本或会话记录（README 只给提示与结果）；`run.py` 只负责推理已发布权重。
- **⚠️ 两源关注度不一致**：ungh 159★/28 fork vs shields 248★/43 fork、3 contributors；统计仅 2026-12-29 快照，不能当质量证明。
- **⚠️ 循环计算的实际成本**：更大迷宫/更多 loop = 更多 pass；README 的“权重少”不等于推理零成本；“100% 60×60/100×100”等等自述需看具体 passes、token/算力与超时。
- **⚠️ 许可分层**：ML 权重与仓库代码标 MIT，但第三方 benchmark 数据、Claude 模型/工具、Hugging Face 权重页的条款可能另有限制；引用/再分发时应保留 CITATION 与数据集归属。
- **⚠️ 本笔记未运行**：未 clone、未下载 HF 权重、未读 `run.py` 源码、未跑任何任务，不能确认可执行性或报告的复现性。

## 什么时候会再看

- 想读/运行“LLM 手写的循环 transformer”原始权重，检查一个极小网络如何在 maze/Hanoi 上执行算法时。
- 想研究“单 block 循环 + pass 次数换计算”的 WSP 路线，与一次性写完整 Transformer 或稀疏事实表做对照时。
- 想收集该方向原始 prompt/任务设置，或核对某个第三方复现（如迷宫动画 C++ port）对应的是哪项任务时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)
- **WSP 起点/一条不同的分支**：[Weight-Space-Programming：effl-lab 官方代码与文本权重模型](Weight-Space-Programming-effl-lab官方代码与文本权重模型.md)（56 个文本定义 ARC 模型）；[权重空间编程不需要 Transformer](../../papers/权重空间编程不需要Transformer-LLM手写权重时选了稀疏表而非注意力.md)
- **第三方复现（只 maze 推理动画）**：[Looped-Weight-Space-image-vid-repro：迷宫动画复现](Looped-Weight-Space-image-vid-repro-LoopedWSP迷宫动画复现.md)
- **把方法封装成 Agent/本地工具**：[weight-space-programming（NormalTechGuy）：Agent 技能与 MCP 工具包](weight-space-programming-NormalTechGuy的Agent技能与MCP工具包.md)；[weight-space-programming（AuremHQ）：wsp-kit](weight-space-programming-Aurem的wsp-kit小模型权重修复工具.md)；[weight-space-programming（IyadhKhalfallah）：无梯度模型编辑实验集](weight-space-programming-Iyadh的无梯度模型编辑实验集.md)
- **文献总目录**：[Awesome-Weight-Space-Programming：350+ 篇 WSP 文献目录](Awesome-Weight-Space-Programming-350篇WSP文献目录与证据矩阵.md)
- **对应论文的全文笔记（2612.41432）**：[Looped Weight-Space Programming：LLM 手写单 block 循环 Transformer 执行长算法推理](../../papers/Looped权重空间编程-LLM手写单block循环Transformer执行长算法推理.md)——论文对该仓库权重与实验的自述、方法细节与独立复现边界见笔记；本仓库为作者公开的代码 / 权重入口。

## 参考来源

- 仓库主页：https://github.com/mbzuai-oryx/LoopedWSP
- arXiv（README 引用）：https://arxiv.org/abs/2612.41432
- 项目页：https://mbzuai-oryx.github.io/LoopedWSP/
- README、LICENSE、CITATION.cff、`weights/README.md`、`prompts/README.md`、文件清单与 ungh / shields 元数据，2026-12-29

以上信息核验于 2026-12-29：**未 clone、未下载权重、未安装 numpy / 依赖、未运行任何任务**；文中的准确率、耗时、成本、权重数均为 README 自述。
