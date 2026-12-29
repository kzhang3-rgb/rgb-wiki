# weight-space-programming（AuremHQ）：wsp-kit 用数值估计器、可回滚编辑与 Eval Gate 修小模型

> 同叫 weight-space programming，这个仓库是另一种路线：**不用 LLM 读权重，而用数值估计器找可疑层/方向，做极小改动，再用一道 Eval Gate 决定发不发**。它最值得收藏的不是漂亮分数，而是 README 把失败、拒发与自测漏洞写得很直白：7 次真实模型 run 只有 2 次过闸，且两次都在同一种 narrow failure 上，**没有 held-out 检验**。

- 状态：草稿
- 最近核验：2026-12-29（读 `main` 分支 `README.md`、`LICENSE`、`pyproject.toml`、ungh 文件清单（111 项）与 ungh / shields 元数据；**未 clone、未安装、未运行、未复现任何 run**）
- 适用范围：Python ≥ 3.9（demo 仅需 `numpy`）；真实模型需 `torch` / `transformers` / `accelerate`；目标限定 ≤3B 的小型开源模型；README 面向 Linux/CPU 环境演示

## 核心结论

- **它是什么**：`AuremHQ/weight-space-programming` 发布 **wsp-kit**，README 自述为灵感来自 MIT CSAIL 博客的独立工程工具，**与 MIT 无隶属关系**。它不调用前沿 LLM 去改写权重，而是用**数值估计器**在已训练小模型中找出与反复失败相关的方向/列，然后做减法或 dampening；目标是修复一个具体、可重复的失败，不是让模型变聪明或增加全新能力。
- **流程与硬闸门**：`Detect（找权重与基线）→ Diagnose（定位层/单元/方向）→ Fix（减法或抑制；不得超过总权重 1%，模型 ≤3B）→ Eval Gate（同批 prompts、同 temperature/greedy 重跑）`。README 的门槛是**主指标至少 +5 分、guard/neighbour 回归不超过 2 分**才发布；否则拒绝并让 out-dir **不落任何修改权重**。
- **README 公布的 run（作者自测，本笔记未复跑）**：
  - 8 行表中 1 行是 kit 权重 smoke test（失败指标 64.14→75.43，+11.29，通过），其余为 **7 次真实模型 run**（Qwen3-0.6B、GPT2-124M、SmolLM2-1.7B-Instruct；CPU，无 LLM editor）。
  - **只有 2 次 gate 通过**：Qwen3-0.6B narrow animals 改 131,072 个权重（0.022%），失败指标 37.78→67.22（+29.44）；SmolLM2-1.7B-Instruct 改 129,897 个权重（0.0076%），76.11→85.56（+9.44）。
  - **5 次被拒且 0 权重上线**：Qwen run1 causal −3.33；run2 指标 +32.22 但被 restore bug 污染，clean re-run 三次均恶化（−11.11 / −11.11 / −12.22）；GPT-2 causal −1.11；Qwen narrow Try1 三次减法破坏 greedy 输出。
  - README 自己强调：**两次通过都在同一种 narrow 失败（60-item list looping）上，不能证明通用修复**；Qwen run 约 32–58 分钟、GPT-2 约 35 分钟（CPU bfloat16）。
- **最重要的诚实限制**：**“No held-out check yet”**——gate 重跑的是同一批 prompts / 设置；多次候选尝试后被选中的编辑没有在 fresh prompts 上测过；论文第一作者在 Discussion #1 指出这一点，README 承认将作为下一步。`wsp loop` 与 `wsp serve-model` 虽可用但 README 明说**尚无已发表 run，不能证明改进模型**。
- **定位判断**：适合作为“权重编辑 + 自动闸门 + 拒发协议”的工程参考与失败样本，不是通用模型增强工具。好处是把不会修的情况如实拦下；风险是缺少留出集检验时，+29 分也可能只是对同批问题过拟合。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [AuremHQ/weight-space-programming](https://github.com/AuremHQ/weight-space-programming) |
| GitHub 描述 | “wsp-kit by Aurem — an engineering tool for small models. Try to fix small open-weight models by editing weights directly, no retraining. An eval gate decides.” |
| 许可 | **MIT** |
| 主语言 | Python（shields 顶层语言 97.4%） |
| 统计（ungh） | **29 Star / 4 Fork / 0 关注**；shields **29 Star / 4 Fork / 0 open Issue / 2 contributors** |
| 创建 / 更新 / 推送 | **2026-11-04T02:27:22Z / 2026-12-20T05:48:06Z / 2026-12-15T17:32:46Z** |
| 默认分支 / Release | `main`；**0 Release** |
| 文件清单 | **111 项**（ungh 下界）：`kit/`（65）、`docs/`、`scripts/`、`runs/`、`results/`；根目录有 `README.md`、`LICENSE`、`RESEARCH.md`、`REAL-RUNS.md`、`DECISIONS.md`、`SKILL.md`、`AGENTS.md`、`DEMO-PLAN.md`、`WORKFLOWS.md`、`MEMORY.md`、`references/`、`install.sh` |
| 包/运行 | `kit/pyproject.toml`；README 的 demo 只需 Python 3.9+ 与 numpy；真实模型模式需 torch / transformers / accelerate；支持 `wsp demo`、`wsp run`、`wsp auto`、`wsp loop`、`wsp serve-model`、`python -m wsp.mcp_server` |

## 它怎么做、能信到哪

**（一）诊断与编辑。** 与“LLM 读权重写代码”不同，kit 用数值统计找与失败相关的层/单元/方向；Fix 操作包括减去（subtract）或 dampening 可疑方向，受总权重 1% 与模型 3B 的硬上限约束。它不引入新层/新能力，目标是抑制错误模式而非训练新技能。

**（二）自动闸门。** 编辑后在**同一批评测 prompts / 相同设置**下跑 primary 与 guard/neighbour 指标：primary 至少要 +5 分且 guard 回归不超过 2 分才发布；不通过就丢弃并输出**0 修改权重**。这让“拒绝发布”成为第一等公民，README 中 7 个真实 run 有 5 个被拒。

**（三）可用入口。** README 提到 `wsp demo`（合成/小演示）、`wsp run --model ... --eval ... --out-dir ...`、`wsp auto`、`wsp loop`、`wsp serve-model`，以及 `wsp.mcp_server`。本笔记只记入口名称，不复制安装/运行命令；`install.sh` 是远程脚本安装（`curl ... | bash`）并把技能/kit 写入用户目录，执行前应自行审计。

**（四）未验证的部分。** 所有 run 数字来自 README 与 `REAL-RUNS.md`，没有第三方复现；README 首页称文档更新于 2026-12-11，但 run 数字截至 2026-11-06，且早期版本（19 Star / 3 Fork）到当前（29 / 4）只有热度变化。`wsp loop` 和 `wsp serve-model` 未 benchmark；`serve-model` 在原运行模型上原地应用编辑并暴露回滚端点的能力只是 README 描述。

## 使用前需要注意

- **⚠️ 没有 held-out 检验**：gate 只是重跑同一批 prompts，不能证明泛化；多次尝试后选最佳更像对测试集过拟合。README 自己承认并把它列为下一步。
- **⚠️ 2/7 不是高成功率**：两次 pass 都是同一种 narrow list-looping 失败；5 次 refuse 才是常见结果。不要把“2 次通过”当作修复小模型的成熟方案。
- **⚠️ 仓库卫生与安装风险**：`kit/__pycache__` / `kit/wsp/__pycache__` 等 `.pyc` 被提交进仓库；根目录 `install.sh` 是远程脚本安装并会写入用户目录；未审计其具体内容。
- **⚠️ 快照数字与文档不一致的可能**：README 自述最后更新 2026-12-11，run 表截至 2026-11-06；ungh 29★/4 fork 与 shields 一致但仓库仅 2 贡献者、0 Release，极新。
- **⚠️ 未运行任何东西**：未 clone、未运行 `wsp`、未加载任何模型、未验证 +29.44 等数字、未确认门控在真实调用中是否如文档执行。

## 什么时候会再看

- 想给“权重编辑/去能力/修复”加一道自动回归闸门，参考“同批评测+guard 指标+拒绝落盘”的实现时。
- 想找“有意识地报告失败 run”的工程样本：5 个 refused、restore bug 污染后重跑、明确承认无 held-out check。
- 对比“数值估计器 + 小改动”与 LLM 直接写权重（effl-lab / NormalTechGuy）或独立实验集（Iyadh）时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)
- **本仓库的理论/方法来源**：[权重空间编程不需要 Transformer](../../papers/权重空间编程不需要Transformer-LLM手写权重时选了稀疏表而非注意力.md)；[Weight-Space-Programming：effl-lab 官方代码与文本权重模型](Weight-Space-Programming-effl-lab官方代码与文本权重模型.md)——官方路线用前沿 LLM 阅读/写出目标权重，本篇用数值估计器并加发布闸门。
- **其他实现**：[weight-space-programming（NormalTechGuy）：Agent 技能与 MCP 工具包](weight-space-programming-NormalTechGuy的Agent技能与MCP工具包.md)；[weight-space-programming（IyadhKhalfallah）：无梯度模型编辑实验集](weight-space-programming-Iyadh的无梯度模型编辑实验集.md)
- **循环路线与总目录**：[LoopedWSP：MBZUAI-ORYX 的循环权重空间编程官方仓库](LoopedWSP-MBZUAI的循环权重空间编程官方仓库.md)；[Awesome-Weight-Space-Programming：350+ 篇 WSP 文献目录](Awesome-Weight-Space-Programming-350篇WSP文献目录与证据矩阵.md)
- **同属“直接改/写权重而非只改提示词”**：[qwenputer：把一台 32 位 RISC-V 计算机编译进语言模型权重](qwenputer-把一台32位RISC-V计算机编译进语言模型权重.md)

## 参考来源

- 仓库主页：https://github.com/AuremHQ/weight-space-programming
- 读取内容：`README.md`、`LICENSE`、`kit/pyproject.toml`、`kit/` / `docs/` / `scripts/` 文件目录、ungh 文件清单，2026-12-29
- 元数据：ungh.cc 与 shields.io 徽章，2026-12-29 快照

以上信息核验于 2026-12-29：**未 clone、未下载模型、未运行、未复现任何实验或门控结果**；README 的 run 数与门控行为均属作者自述。
