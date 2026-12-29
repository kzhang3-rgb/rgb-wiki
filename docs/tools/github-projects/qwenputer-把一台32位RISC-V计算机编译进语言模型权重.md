# qwenputer：把一台 32 位 RISC-V 计算机编译进语言模型权重

> 记录一个非常规实验模型：**往 Qwen3.5-4B 的权重里塞进一台 32 位 RISC-V CPU**——不是插件、不是工具、不是沙箱，而是**用编译器算出来的 11 层 transformer**，再拿模型自己的 Gated DeltaNet 状态当 RAM。它值得记的不是"跑分多高"，而是"**如何把一段确定性的计算过程，做成一段不训练的权重**"。

- 状态：草稿
- 最近核验：2026-11-24（阅读 `main` 分支 `README.md` 全文（18,305 B / 330 行）、`LICENSE`、`CITATION.cff`、`games/ATTRIBUTION.md`、`docs/q35.md`，并对照 ungh 文件清单（682 项）逐路径核验 README 引用的文件；元数据取自 ungh.cc 镜像与 shields.io 徽章。**未 clone、未下载任何模型权重、未安装依赖、未运行任何脚本或 demo、未复现任何基准数字、未审计源码**）
- 适用范围：Python + uv（README 快速开始用 `uv sync --extra hf`）；**需要从 Hugging Face 下载权重**（基础 Qwen 权重约 8.4 GB + 计算机 chip 文件约 125 MB）。README 给出的吞吐数字来自 **NVIDIA L4**，实际运行需 GPU

## 核心结论

**1. 一句话定位（README 自述）**：Qwenputer 是"**a computer, compiled into the weights of a language model**"——把一个 **32 位 RISC-V CPU 编译并插入 Qwen3.5-4B 的权重**里。CPU 就是插在 Qwen 自身层之前的 **11 层 transformer**，而这 11 层的权重**没有一个是训练出来的：全部由一个编译器算出来**。

**2. 它凭两条机制做到"零训练塞进一台计算机"**（详见下节）：
- **用模型自己的 Gated DeltaNet 状态当 RAM**——Qwen3.5 的 DeltaNet 层维护一个可被 delta 规则**逐行精确覆写**的状态矩阵，所以"一行 = 一个内存单元"，CPU 的代码 / 数据 / 寄存器 / 程序计数器都住在这些层里。
- **把执行过程挤进 token 流**——写操作以 `ADDR` / `VAL` / `STEP` 这类特殊 "trace token" 进入；模型**没有加载任何新层类型**，用的是 Qwen3.5 本来就有的那条 Gated DeltaNet 递推。

**3. 三个最值得记的取舍**：
- **"没有工具调用"是它最反直觉的地方**：Qwen 照常写出 `<tool_call>`（就像它被训练来调用任何工具那样），但**模型外没有任何运行时 / 沙箱 / 执行器去接它**——是"计算机层"读走了这个调用，跑完 CPU，再由模型自己**逐位写出** `<tool_response>`。README 说它可以**在纯 `model.generate()` 下运行，不注册任何工具、不设停止条件、不挂回调**，"计算机的工作在 token 流里可见（一串特殊 trace token）"。
- **它不追求全面变强，而是把一件事做到精确**：主 README 的对比表里，Qwenputer 在合成整数运算上 **97.5**、`mul_div_multiple_longer` 上 **100.0**，逼近"宿主真实 Python 解释器"这一上限；但 CHIP-8 版自己也说明 **GSM8K / GSM-Hard 只是打平**（应用题受制于推理而非算术），**长表达式链上 base Qwen 仍然更前**。
- **许可分层**：**代码 MIT，模型权重 Apache-2.0**（README "License" 段：权重是 `Qwen/Qwen3.5-4B` 的修改版——config 被加宽、加入了计算机层，**但 Qwen 自己的权重未变**）。另注意 `games/roms/` 里的 CHIP-8 ROM **不在上述两许可覆盖内**，各自带自己的来源与许可（见 `games/ATTRIBUTION.md`）。

**个人判断（未验证）**：这个仓库的价值与其说在"模型"，不如说在**它展示了一种新的"权重用法"**——**把权重当成可编译的程序载体，而不是只有训练才能写的东西**。它对读者最有用的部分，是"**怎样用不训练的方式，让一组权重确定性地执行一段逻辑**"这套思路，而不是它的跑分。同时要注意：**它极新、作者单人、0 Release、基准全部来自作者自述**，属于"值得看方法、不宜当成熟工具"的项目。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [divagr18/qwenputer](https://github.com/divagr18/qwenputer) |
| 描述（GitHub） | `A computer, compiled into the weights of a language model. An exact CPU inside Qwen3.5-4B, with Gated DeltaNet state as RAM.` |
| 许可 | **代码 MIT**（`LICENSE` 1,191 B，`Copyright (c) 2026 Divyansh Agrawal`）；**模型权重 Apache-2.0**（见 README "License" 段，权重为 `Qwen/Qwen3.5-4B` 的修改版）。**⚠️ `games/roms/` 的 CHIP-8 ROM 另有来源与许可**（`games/ATTRIBUTION.md`：CHIP-8 Archive 的游戏为 CC0，经典游戏来自 Revival Studios 的 CHIP-8 合集、称"可自由分发原件"、**每个游戏归其作者**） |
| 主语言 | **Python（shields 顶层 98.0%）** |
| 关注度 | **826 Star / 110 Fork / 9 关注**（ungh.cc 镜像，2026-11-24；**shields.io 同期报 848 Star / 117 Fork**，两源有差异）；**2 开放 Issue、贡献者 1 人**（shields） |
| 创建 / 最近推送 | **2026-10-19 创建**；ungh `pushedAt` **2026-11-09**、`updatedAt` **2026-11-17**（活跃，但核验时**只有 1 位贡献者**） |
| 默认分支 / Release | `main`；**0 Release** |
| 体积 | `main` 文件清单 **682 项**（ungh.cc；**⚠️ 该清单可能不完整，见下文**） |
| 顶层结构 | 文件：`README.md` / `LICENSE` / `pyproject.toml` / `uv.lock` / `CITATION.cff` / `.gitattributes` / `.gitignore`；目录：`chipformer`（56）· `docs`（13）· `experimental`（243）· `games`（121）· `research`（225）· `tests`（17） |
| 作者与引用 | 作者 **Divyansh Agrawal**，ORCID [0009-0003-0739-2473](https://orcid.org/0009-0003-0739-2473)；软件引用走 `CITATION.cff`；**HF 模型产物 DOI** [10.57967/hf/11140](https://doi.org/10.57967/hf/11140)（README 特别注明**此 DOI 标识的是模型产物，不是 GitHub 源码 release**） |
| 模型产物（HF / ModelScope） | 主模型 `divagr1925/Qwen3.5-4B-Qwenputer`、文件系统 `…-Filesystem`、NPU `divagr1925/Qwenputer-npu`、CHIP-8 版 `…-CHIP8`；另有姊妹仓库 QwenFX（模型内置编码 Agent）与 QwenPU（向量单元） |

## 它凭什么"零训练"塞进一台计算机

**（一）Gated DeltaNet 状态当 RAM。** Qwen3.5 把全注意力与若干 DeltaNet 层混合使用，每个 DeltaNet head 持有一个状态矩阵、并在每个 token 上用 **gated delta 规则**更新它。Qwenputer 把这次更新**改造成内存写**：

- 在"计算机的 head"里把门打开（**α = 1**，状态不衰减）、写入强度 **β = 1**；
- 每个 key 是 **one-hot 向量**，只选中一行 → 一次更新**精确覆写该行**，其余不动（这就是 RAM write）；
- **读**就是同一个 head 的 query：**one-hot query 精确取回那一行**；
- 地址的低位选 head、剩余位选行，**每行存一个字节的位**；机器内存摊在几十个 head 上，**寄存器、程序计数器、调用栈各占自己的 head**；每个 key head 驱动两个 value head（容量翻倍）；
- 门还有别的用：**α = 0** 用一个 token 清空整个 head（CHIP-8 的**清屏**就是这么做的），**α = ½** 让 head 每步减半、被电路当**计数器**用。

**（二）执行日志就是 token 流。** 写操作经由 token 流到达：`ADDR` token 指名行、紧随的 `VAL` token 带值、`STEP` 结束一条指令——**trace 就是这台机器的执行日志**。README 强调"这里没有任何新层类型，计算机的内存就是 Qwen3.5 本来用于语言的那条 Gated DeltaNet 递推"。

**（三）驱动与宿主。** 模型以**原版 `Qwen3_5ForCausalLM`** 加载；`RvChat` 驱动器在 prompt 之后把固件载入 DeltaNet 状态来"开机"，**解码时把 CPU 的 trace token 挡在 Qwen 的层之外**。CPU 在 **Triton 执行器**上运行，README 报 **L4 上约 3,200 trace tokens/秒**。CPU 本体是 **RV32IM + Zba + 一个大数协处理器**，代码在 `experimental/riscv/`，设计与全部测量在 `experimental/riscv/docs/rv32.md`。

**（四）作者给出的自检与可信度边界**：
- 把约 **23 万个**输出位重放进"机器的参考模型"，**零不一致**；
- 在**不含工具调用标记**的 prompt 上，Qwen 的文本行为与 base 接近：**KL 6e-4**，对照噪声底 **5e-4**；
- **⚠️ 作者明确警告一处评分陷阱**：**在每个 `</tool_call>` 之后，模型会如设计般预测"计算机的运行 token"**，因此**不应拿含已完成工具调用的 transcript 去给这个模型打分**。

## 主 README 的基准（自述，未复现）

greedy 解码，每组 40 题；base 无工具、只给一句"逐步精确计算"的系统提示；"Python 工具"列是 base Qwen 调用**宿主机上真实的** Python 解释器。

| 基准 | Base Qwen3.5-4B | **Qwenputer** | Python 工具（宿主） |
| --- | --- | --- | --- |
| 合成整数运算 | 75.0 | **97.5** | 97.5 |
| DeepMind `mul_big` | 55.0 | **97.5** | 100 |
| DeepMind `div_big` | 72.5 | **97.5** | 95.0 |
| DeepMind `mul_div_multiple_longer` | 90.0 | **100.0** | 97.5 |
| DeepMind `add_or_sub_big` | 87.5 | **97.5** | 97.5 |

## 几个实验分支

主 README 之下挂着几条"往权重里继续加东西"的实验线，**多为进行中**：

- **QwenFX —— 跑在权重里的编码 Agent**：把 Vercel 的编码 Agent **`fx` 的原样编译二进制**（非重写）跑进那台 CPU，并让 Qwen3.5-4B 当 fx 的模型；作者称在一组小型仓库任务上**15 题全过**，还**自己在 `fxputer-sandbox` 上开了 PR（一 issue 一 PR）**；新执行器在 **L4 上约 24,000 trace tokens/秒**，一个任务几分钟；**计算机以 125 MB chip 文件加载**、旁边是 base Qwen 自己的 8.4 GB 权重，**实测一个任务峰值 14 GB 显存**。
- **权重内 NPU（in-weights NPU）**：同一 RISC-V 模型加三条指令（`VDOT` / `WB` / `SMAQA`，对齐 RISC-V P 扩展做法）与一块权重内存，**在 DeltaNet head 里放 261,120 个 int4 权重**；用它把 Karpathy 的 **stories260K（260K 参数的 Llama）当 C 程序在 CPU 上跑**并写出故事（权重是 CPU 内存里的数据、**没有编进 checkpoint**，所以"任何塞得进的模型都能这样跑"）。作者给的对比：**纯 C + int8 权重 = 每 story token 2,430,000 个 trace token**；**VDOT + SMAQA + int4 = 225,000**；融合执行器 **L4 上约 5,500 trace tokens/秒 → 每 story token 约 41 秒**。
- **QwenPU（向量单元）**：给 CPU 一个自己的向量单元、自己的一套 DeltaNet 内存；同一个 stories260K 故事从 225,000 降到 **53,000 trace token/故事 token**（L4 上约 **16 秒/个**）；**明确标注为"进行中"**，checkpoint 在裁剪 hidden size 前有 **26.7 GB**。
- **权重内文件系统（in-weight filesystem）**：同一 RISC-V 模型旁边加五个工具 `put` / `append` / `get` / `list` / `delete`；调用时**编译层把文件名哈希到 DeltaNet 状态里的一个目录槽**（查找只要 2–3 个 trace token，不用扫描），文件正文放在别的 head 里（**一行 8 个 token**），最多 **512 个文件 / 约 53,000 token 文本**；**会话结束时保存这些 head、下个会话加载回来，文件仍在**。作者给的对比（base / Qwenputer Filesystem / Python 工具）：**多会话回忆 90 题 7.8 → 83.3 → 78.9**；**"后一会话里被改过的事实"30 题 3.3 → 90.0 → 83.3**。
- **Version 1（CHIP-8）—— 第一台 Qwenputer**：把一台 **CHIP-8 机器**（一个 CPU、一个大数数学库与它的内存）编成 transformer 层、追加到原版模型上，代码在本仓库顶层 `chipformer/q35/`。它的算术同样"是跑出来的、不是猜出来的"（例如 `48213 × 9917 =` 会由权重里的计算机算出 **478128321**、逐位写出）。CHIP-8 自述基准：**NUPA 整数加减乘 3–20 位（576 题）48.6 → 100.0 → 100.0**、**DeepMind 算术 6 组池化（600 题）80.8 → 92.3 → 94.2**、`div_big`（100）77 → 97 → 85、`mul_big`（100）66 → 93 → 91、clean big add/mul（200）69.5 → 99.0 → 98.5；**MMLU 71.9 对 base 71.7**；**约 390 万个输出位重放零不一致**。作者同时坦白它的**边界**：GSM8K / GSM-Hard 打平、长表达式链仍输 base、且 Qwen 会反复重算已给出的精确结果直到耗尽 token 预算；并说明该表是"**开发期各 checkpoint 的每项最佳模式**"。工程上：**合并后模型 14.65 GB 对 base 的 9.3 GB**，但多出来的几乎全是零，**下载体积基本不变**。

## 使用前需要注意

- **⚠️ 极新、单人、0 Release**：2026-10-19 创建，核验时仅 1 位贡献者、2 个开放 Issue、**没有正式发布产物**，README 快速开始依赖 `uv` + 从 HF 自行下载权重。**尚无任何第三方验证**。
- **⚠️ 所有基准都是作者自述、本笔记未复现**：上表数字、KL 值、trace token 速率、"零不一致"重放、"15/15 通过"均为 README / 模型卡自述；其中 CHIP-8 表**还是跨开发期 checkpoint 的"每项最好"**，作者承诺发布版会用自己的完整 sweep 替换它。**引用时务必带来源与"自述"二字**。
- **⚠️ 严谨性提醒（作者自己写的）**：不要在**含已完成工具调用**的 transcript 上给这个模型打分——`</tool_call>` 之后它会按设计预测"运行 token"。任何想复现其基准的人都要先处理这一点。
- **⚠️ 许可分层，别把三层混为一谈**：**代码 MIT** / **模型权重 Apache-2.0**（且是 Qwen3.5-4B 的修改版，**原权重未变**）/ **`games/roms/` 的 CHIP-8 ROM 各按自身来源授权**（CC0 或"可自由分发原件"）。要再分发或商用，需分别确认。
- **⚠️ 不算"小"**：base 权重约 8.4 GB、chip 文件约 125 MB；QwenFX 实测峰值 **14 GB 显存**；NPU / QwenPU 分支的 checkpoint 可到 **26.7 GB**。**不是消费级笔记本随手能跑的东西**。
- **⚠️ ungh 文件清单可能不完整**：本笔记按 682 项清单核验路径时，发现 README 引用的个别路径在清单中"缺失"（如 `tests/data/rv/calc-bridge.elf`、`chipformer/rv/chat.py`），**但用更宽匹配查证后确认它们确实存在**——只是位于 `experimental/riscv/` 之下（`experimental/riscv/tests/data/rv/…`、`experimental/riscv/chipformer/rv/chat.py`）。**说明第三方镜像的文件树只能当下界用。**
- **本笔记未做任何实测**：未 clone、未下载权重、未装依赖、未跑 demo 或测试、未审计源码；不作可用性、真实性或"是否算真正的计算"之类判断。

## 什么时候会再看

- 想研究"**把权重当程序载体**"这条路：**不训练**、用编译器把一段确定性逻辑写成 transformer 层，并**借用现成模型的既有结构（Gated DeltaNet 状态）当存储**。
- 想理解 **Gated DeltaNet 的状态为什么能被"精确覆写一行"**、以及 α / β 门在"内存语义"下能扮演什么角色（清屏、计数器）。
- 想参考"**如何在模型内部表示一个虚拟机的状态与执行日志**"（trace token 作为执行日志、寄存器 / PC / 调用栈各占 head）。
- 想找"**把外部程序（一个真实编码 Agent 的原样二进制）搬进权重里跑**"的极端例子（QwenFX），或"**在权重里放文件系统**"的尝试。
- 想参考"**一个大胆实验如何诚实地写限制**"：明确点出评分陷阱、坦白哪些题只是打平、把"开发期最佳模式"标出来。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同属"动手拆开 / 构造 transformer 内部"**：[LLMs-from-scratch：从零手写并训练一个 GPT 式 LLM 的官方配套代码仓库](LLMs-from-scratch-从零手写并训练一个GPT式LLM的官方配套代码仓库.md)——那本教材用 PyTorch 从分词、注意力一路手写到 GPT，并在 bonus 里专门讲 **Gated DeltaNet / MoE / KV 缓存**等注意力替代方案；本篇正是**拿 Qwen3.5 现成的 Gated DeltaNet 层**当内存来用。一个教"怎么从零写出来"（含训练），一个展示"**不训练，只编译**就能往权重里塞进一台计算机"，可对照"训练得到权重"与"编译得到权重"两种路径。
- **同属"在权重层面动手术、而非只调提示词"**：[heretic：全自动去审查工具](heretic-全自动去审查工具.md)——那篇是**方向性消融**，把模型的安全对齐**从权重里减掉**；本篇是**往权重里加上**一个编译得到的计算电路。方向相反（一个做减法 / 去能力，一个做加法 / 增能力）、都不依赖提示词技巧，可对照"**改写权重**"的两种目标与风险写法。
- **同属"把模型权重/推理当工程对象"**：[colibri：把巨型 MoE 模型分层放进 GPU／内存／NVMe 的 C 语言推理引擎](colibri-在普通硬件上跑分层MoE推理的C引擎.md)——那篇关心的是**权重放置**（热专家上卡、冷专家流式读盘），本篇关心的是**权重内容**（把 CPU 编译进层里）；一个在"怎么把既有模型跑起来"，一个在"怎么往模型里加一台机器"，可对照两者对"权重到底是什么"的不同用法。
- **同属"不训练、直接写权重"这条路线（论文）**：[权重空间编程不需要 Transformer：让 LLM 手写权重时，它选了稀疏表而非注意力](../../papers/权重空间编程不需要Transformer-LLM手写权重时选了稀疏表而非注意力.md)——那篇让**LLM 逐行手写权重**并问"该建什么结构"（结论是稀疏事实表，而非 Transformer），本篇是**用编译器算出一段确定性计算**并塞进现成模型的既有结构；两者都在"**权重可以不训练、直接写**"这一前提下工作，可对照"**LLM 手写**"与"**编译器生成**"两种写法。
- **同属"把 LLM 与底层系统结合"的奇思，动的对象相反**：[llm.asm：纯 x86-64 汇编实现的 LLM 推理、裸机启动 OS 与从零 GPT 训练](llm.asm-纯x86-64汇编的LLM推理与裸机系统合集.md)——本篇是**把一台计算机编译进模型权重**（不训练、只编译，往权重里"加"东西）；那篇是**把 LLM 推理跑进裸机 / Ring `-1` / eBPF**（训练得到权重、把引擎推到底层）。一个动"**权重的内容**"，一个动"**推理的运行环境**"，都在试探"AI 能待在多低层"。
- **同属"不训练、直接写权重"，但改写者不同（论文）**：[语言模型能改写自己的权重：无需梯度与训练，靠自身推理自我改进与自我修复](../../papers/语言模型能改写自己的权重-无需梯度与训练靠自身推理自我改进与修复.md)——本篇是**用编译器**把一段确定性计算**编译进**现成模型；那篇是**模型自己用推理改写自己的权重**（诊断失败 → 小改动 → 成对测试 → 提交）。可对照"**编译器生成权重**"与"**模型自生成权重**"两种"非训练得到权重"的做法。
- **同为不训练直接写权重，但由 LLM / 循环 WSP 写目标网络**：[Weight-Space-Programming：effl-lab 官方代码与文本权重模型](Weight-Space-Programming-effl-lab官方代码与文本权重模型.md)；[LoopedWSP：MBZUAI-ORYX 的循环权重空间编程官方仓库](LoopedWSP-MBZUAI的循环权重空间编程官方仓库.md)——本篇（qwenputer）是编译器算出确定性 CPU 权重；那两篇是 LLM 手写 Transformer / 单 block 循环网络（ARC 小模型与长算法循环）；可对照“**编译器生成**”与“**LLM 手写**”两种不训练写权路线。
- **更新的 WSP 论文（2026-11 / 12）**：[权重空间编程写入上下文学习：用 16 个示例更新权重，让弱模型追平微调](../../papers/权重空间编程写入上下文学习-用16个示例更新权重追平微调.md)；[Looped Weight-Space Programming：LLM 手写单 block 循环 Transformer 执行长算法推理](../../papers/Looped权重空间编程-LLM手写单block循环Transformer执行长算法推理.md)——分别是向已有模型写入 ICL 残差、手写单 block 循环网络；与“编译器写确定性 CPU 权重”对照。

## 参考来源

- 仓库主页与 `README.md`（18,305 B / 330 行；核验日期 2026-11-24）：https://github.com/divagr18/qwenputer
- 模型产物：`divagr1925/Qwen3.5-4B-Qwenputer`（HF，模型产物 DOI https://doi.org/10.57967/hf/11140）、`…-Filesystem`、`divagr1925/Qwenputer-npu`、`…-CHIP8`；姊妹仓库 QwenFX、QwenPU
- 许可与引用：根 `LICENSE`（MIT）· `CITATION.cff` · README "License" 段（权重 Apache-2.0）· `games/ATTRIBUTION.md`（CHIP-8 ROM 的来源与许可）
- 设计与测量（README 引用）：`experimental/riscv/docs/rv32.md`、`docs/q35.md`、`docs/q35-skills.md`、`docs/q35-store.md`、`docs/q35-size.md`、`docs/running.md`
- 逐路径核验（2026-11-24）：确认 `experimental/riscv/chipformer/rv/chat.py`、`experimental/riscv/tests/data/rv/calc-bridge.elf`、`chipformer/q35/lib/bcd.py`、`chipformer/q35/demo.py`、`chipformer/trace.py`、`chipformer/ref/emu.py` 等存在
- 元数据（Star / Fork / 关注 / Issue / 贡献者 / 创建与推送时间 / 默认分支 / 语言占比）：ungh.cc 镜像与 shields.io 徽章，2026-11-24（**两源 Star / Fork 存在差异，已并列记录**）

以上信息核验于 2026-11-24：仓库内容与 Star 数可能变化。**未 clone、未下载任何模型权重、未安装依赖、未运行任何脚本 / demo / 测试、未复现任何基准数字、未审计源码**；文中所有基准、KL 值、吞吐速率、"零不一致"重放与"15/15 通过"均为 README / 模型卡自述，本笔记未独立验证。
