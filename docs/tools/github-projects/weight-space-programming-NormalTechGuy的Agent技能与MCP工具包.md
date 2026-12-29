# weight-space-programming（NormalTechGuy）：把 WSP 与 Looped WSP 封进 Agent 技能和 MCP 的工具包

> 一份很新的 WSP“工具化”仓库：**不是训练框架，也不是新论文**，而是把 MIT CSAIL 的 weight-space programming 日志方法与 MBZUAI 的 Looped WSP 整理成两个 Agent Skills、一个 MCP 服务、一个 OpenAI 兼容端点 driver 和一个 Python 库；最值得记的是“让 Agent 生成并修改权重”这套接口形态，以及它**会在本机执行模型写出的代码**这一安全边界。

- 状态：草稿
- 最近核验：2026-12-29（读 `main` 分支 `README.md`、`NOTICE`、`LICENSE`、`pyproject.toml`、ungh 文件清单（38 项）与 ungh / shields 元数据；**未 clone、未安装、未运行任何技能、脚本、MCP 或模型**）
- 适用范围：Python ≥ 3.10、`numpy` 为必装依赖；MCP / Hugging Face 评测需可选 extras（`mcp`、`torch`、`transformers`、`safetensors`）；本地小模型只适合 READ / WRITE 小网络或简单 FIX

## 核心结论

- **它是什么**：`NormalTechGuy/weight-space-programming` 是基于 `ulkuderner/weight-space-programming` 的 fork，扩展了 **Looped WSP** 工具与技能。README 自述为 **MIT CSAIL / MBZUAI 研究组的非官方独立实现，未获认可或背书**；`NOTICE` 区分了三层来源：提示词与方法改编自 MIT 作者实验日志（CC BY 4.0），代码为原创 MIT，Looped 支持基于 `mbzuai-oryx/LoopedWSP`（MIT）。
- **它提供什么**：`skills/` 下有两个技能（标准 WSP 与 Looped WSP），可直接供 Claude Code、claude.ai、Codex、Cursor、OpenCode 等 Agent 客户端使用；`wsp_local/` 提供库、`wsp-mcp` MCP 服务、`wsp-driver`（接任意 OpenAI 兼容端点）、`wsp-inspect` 与 `wsp-looped` 命令行脚本。能力面概括为 **READ / FIX / WRITE / READ-LOOPED / WRITE-LOOPED**。
- **它声称能做什么**（均为 README 转述或自述，**本笔记未运行、未复现**）：
  - 在 Qwen3.5-0.8B 两层 64 个 MLP 列上移除一个 looping direction（README 称占权重 0.016%），使 MATH-500 从 7.9% 到 48.1%；
  - 手写一个 150 万权重的 9×9 围棋网络；
  - 用单个循环 block 的 `R(n)` 反复执行做 BFS / 迷宫、Sudoku 回溯、Hanoi、SAT、DP 与规划，`ResidualLayout` + `LoopedNetBuilder` 只对循环 block 计权重的 dense 参数与 FLOPs；
  - 评测器带 fixed-point（R、2R、4R）、float64/float32 parity、tokenizer-free task-free 预算、失败 pass 退款；标准/严格协议拒绝梯度代码、受保护张量与整张量缩放。
- **安全边界**：`wsp_python` 与 `wsp-driver` 的设计就是**在当前 Python 进程执行模型生成的代码**；README 建议把不可信模型放进容器或用 bubblewrap 隔离，并警告只应在可丢弃环境里做“内存级”实验。这使它和只做数值估计的工具不同，不能把“让 Agent 写权重”当成纯文本生成。
- **成熟度**：ungh 报 **0 Star / 0 Fork / 0 关注**，shields 报 **0 Star、0 Fork、0 open Issue、2 contributors**，创建于 2026-11-25、最后推送同日；**0 Release**，但 README 仍写着从 latest release 下载 zip，两者不一致。**文档中的 50 passes、10–25 passes 不够、Gemma 3 270M 未改善、无法只从权重读出 sycophancy** 等，都是 README 对论文/实验的说明，无法从本仓库独立确认。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [NormalTechGuy/weight-space-programming](https://github.com/NormalTechGuy/weight-space-programming) |
| GitHub 描述 | 无 |
| 许可 | **MIT**（代码）；`NOTICE` 注明提示词/方法改编自 MIT CSAIL 实验日志（CC BY 4.0）；Looped 部分基于 MBZUAI `LoopedWSP`（MIT） |
| 包信息 | `pyproject.toml`：`weight-space-programming` 0.1.0，requires-python ≥3.10，作者 Caglar Ulkuderner；必装依赖仅 `numpy>=1.24`；extras 含 `mcp`、`hf`、`all`、`test` |
| 入口 | `wsp-mcp`、`wsp-driver`、`wsp-inspect`、`wsp-looped` |
| 统计（ungh） | **0 Star / 0 Fork / 0 关注**；shields **0 Star / 0 Fork / 0 open Issue / 2 contributors**；shields 顶层语言 100%（Python 代码库） |
| 创建 / 更新 / 推送 | **2026-11-25T04:51:03Z / 2026-11-25T05:51:11Z / 2026-11-25T04:51:06Z** |
| 默认分支 / Release | `main`；**0 Release** |
| 文件清单 | **38 项**（ungh 下界）；`.claude-plugin/` 3、`skills/` 10、`wsp_local/` 8、`examples/`（toy_fix、toy_looped）、`tests/` 3、`README.md` / `README.tr.md` / `LICENSE` / `NOTICE` / `pyproject.toml` |

## 形态与关键设计

**（一）两个技能。** `skills/weight-space-programming/` 与 `skills/looped-weight-space-programming/` 各有 `SKILL.md`、脚本与参考资料；面向 Agent 提供“读权重、写权重、修权重、循环版读/写”的操作协议，并在客户端之间复用。仓库的 `.claude-plugin/` 是插件描述，README 也给出 `npx skills` / Claude Code plugin 类安装说明——本笔记不复制安装命令。

**（二）MCP 与模型无关的 driver。** `wsp-mcp` 暴露 MCP 工具；`wsp-driver` 走任意 OpenAI 兼容 endpoint，`wsp-inspect` 检查权重/配置，`wsp-looped` 是循环实验 CLI。配置 `wsp.json` 可指定权重、工作目录、预算、协议、禁用项与 evaluator：evaluator 可为：

- `command`：编辑后的张量写成 `{edits_dir}/*.npy`，由外部命令读取并评测；
- `hf`：直接在 Hugging Face 模型上评测（需 `torch`/`transformers`）；
- `looped`：循环网络评测；
- 省略：只读模式。

**（三）工作流。** Agent 读取模型结构/权重 → 诊断失败 → 写出改动 → 在本地执行写入/重跑评测 → 报告是否通过。README 说 `wsp-mcp` 的 `tools/call` 走真实 `WspSession` / `WspWriter`，默认保留最近若干轮；`WspWriter` 默认对未知/被保护张量拒绝，并限制预算与 passes。**这些是 README 对实现的描述，未审计源码。**

**（四）现状与注意。** README 引用的成果与预算（GPT-6 Astra、50 passes 才稳定修复 looping、10–25 passes 基本无效）来自论文实验，不是这个 fork 的本地成绩。`wsp_local/kernel.py` 等实现、示例 `toy_fix` / `toy_looped` 与测试存在，但仓库极新、无 Release、无第三方使用记录；把它当“Agent 接口原型 + 实验包”比当生产工具更合适。

## 使用前需要注意

- **⚠️ 会执行模型生成的代码**：`wsp_python`、`wsp-driver` 在 Python 进程里执行模型给出的程序；README 明说不可信模型应隔离在容器/bubblewrap 中。若只想要只读分析，应避免写模式与本地执行。
- **⚠️ 论文数字不是本仓库数字**：MATH-500 7.9→48.1、0.016% 权重、150 万权重的 Go 网络、50 passes 等均为 README 引述，**未 clone、未运行、未复测**。
- **⚠️ 冷启动与文档漂移**：0 Star / 0 Fork、创建后当天推送、0 Release；README 的 release 下载说明在仓库里落不了地；`NOTICE` 虽分清 MIT 代码与 CC BY 4.0 日志，但提示词/实验设计仍沿用上游，引用时需保留来源链。
- **⚠️ 任务上限**：README 自己说本地中小模型一般只适合小网络 READ/WRITE；Gemma 3 270M 未见改善；不要把“能改权重”理解成“任意模型都能可靠变强”。

## 什么时候会再看

- 想把 weight-space programming 接进 Claude Code / MCP / OpenAI 兼容端点的 Agent 工作流，看接口与工具边界时。
- 想比较“Agent 技能 + MCP + driver”的产品化形态与论文原生 harness（`effl-lab`）或纯数值估计器（AuremHQ）时。
- 想在 Looped WSP 的 C++ 复现之外，找能直接对 Hugging Face 权重跑 looped / 非 looped 实验的 GUI/CLI 工具时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)
- **本仓库的理论来源与官方代码**：[权重空间编程不需要 Transformer](../../papers/权重空间编程不需要Transformer-LLM手写权重时选了稀疏表而非注意力.md)（arXiv 2611.22055）；[Weight-Space-Programming：effl-lab 官方代码与文本权重模型](Weight-Space-Programming-effl-lab官方代码与文本权重模型.md)——官方仓库提供 56 个文本定义的 ARC 模型与隔离 harness，本篇则是面向 Agent 的技能/MCP 封装。
- **Looped 路线的上游**：[LoopedWSP：MBZUAI-ORYX 的循环权重空间编程官方仓库](LoopedWSP-MBZUAI的循环权重空间编程官方仓库.md)；[Looped-Weight-Space-image-vid-repro：迷宫动画复现](Looped-Weight-Space-image-vid-repro-LoopedWSP迷宫动画复现.md)——前者是论文官方权重/提示，后者只复现推理动画；本篇把 looped 能力做成可调用工具。
- **同属“不训练写权重”的工程分支**：[weight-space-programming（AuremHQ）：wsp-kit](weight-space-programming-Aurem的wsp-kit小模型权重修复工具.md)——用无 LLM 的数值估计器 + Eval Gate；[weight-space-programming（IyadhKhalfallah）：无梯度模型编辑实验集](weight-space-programming-Iyadh的无梯度模型编辑实验集.md)——可逆 patch 与失败/负面结果。三篇可对照“Agent 技能封装 / 数值修复工具 / 独立研究实验”。
- **同属“不训练直接写权重”的更大图景**：[qwenputer：把一台 32 位 RISC-V 计算机编译进语言模型权重](qwenputer-把一台32位RISC-V计算机编译进语言模型权重.md)——那边是编译器写权重，这边是 LLM/Agent 写权重。

## 参考来源

- 仓库主页：https://github.com/NormalTechGuy/weight-space-programming
- `README.md`、`README.tr.md`、`LICENSE`、`NOTICE`、`pyproject.toml`、`skills/` 与 `wsp_local/` 目录结构：`main` 分支，2026-12-29 读取
- 上游实验/说明（README 引用）：MIT CSAIL《Sparks of Weight-Space Programming》日志；[MBZUAI-ORYX/LoopedWSP](https://github.com/mbzuai-oryx/LoopedWSP)；[Weight-Space-Programming](https://github.com/effl-lab/Weight-Space-Programming)
- ungh.cc 与 shields.io 元数据，2026-12-29 快照

以上信息核验于 2026-12-29，Star/状态可能继续变化。**未 clone、未安装、未运行、未审计源码、未复现 README 中的任何实验或数字。**
