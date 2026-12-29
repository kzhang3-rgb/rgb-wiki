# Looped Weight-Space Programming：让 LLM 手写单 block 循环 Transformer 执行长算法

> 不让 LLM 在文本里逐步算，而是让 Claude Opus 5.5 把一个确定性算法步骤用解析公式写进**单个 Transformer block**的权重，再按输入大小循环执行。Maze-Hard 上约 1.99 万权重的写出的 Transformer 达到 100%，同架构梯度下降为 0%；但这是每个任务单独手写权重、依赖已知算法与格式限定的构造性结果，极新且尚未独立复现。

- 状态：草稿（预印本；未独立复现）
- 最近核验：2026-12-29（读 arXiv v1 的 Abstract、§1–§10、Limitations、Appendix A 成本表、Appendix C 规模表、Appendix G 任务细节与 OpenAlex；未 clone、未下载官方权重、未运行、未复现）
- 纳入方向：大模型与 Agent

## 元信息

| 项 | 内容 |
| --- | --- |
| arXiv | `2612.41432v1`（核验时尚无 v2；29 pages；主分类 cs.LG，交叉 cs.AI、cs.CL） |
| 首次提交 / 最近更新 | 2026-12-24 18:56:31 UTC / 同日（唯一版本） |
| 作者与机构 | Abdelrahman Elsayed*、Ahmed Heakl*（共同一作）、Abdelrahman Shaker、Fahad Khan、Salman Khan；全部为 **Mohamed bin Zayed University of Artificial Intelligence（MBZUAI）, Abu Dhabi, UAE**；通讯作者 Ahmed Heakl（`ahmed.heakl@mbzuai.ac.ae`） |
| 发表状态 | 预印本；未见同行评审或会议 / 期刊接收信息（截至核验日） |
| 代码与数据 | 官方代码 / 权重入口：https://github.com/mbzuai-oryx/LoopedWSP （已收录为独立项目笔记，见下）；项目页：https://mbzuai-oryx.github.io/LoopedWSP/ 。论文称代码与权重公开；已有项目笔记提到 Hugging Face 权重 `ahmedheakl/LoopedWSP`，但本笔记未访问或下载 |
| 引用量 | **0**（OpenAlex `W7254709112`，`cited_by_count=0`，2026-12-29 核验；条目 2026-12-26 创建、12-27 更新，记录 52 篇参考文献；arXiv 不提供引用数） |
| 许可 | arXiv 页面标注 **CC BY 4.0**；已有项目笔记记录官方仓库为 **MIT**（数据集另计；本笔记未重新核对仓库许可全文） |

## 核心结论

- **论文自述（核心想法）**：LLM 能解释一个算法，却常在文本中执行失败；本文提出 **looped weight-space programming**——让 LLM 只写算法的**一个确定性步骤**进一个 Transformer block 的权重，再让循环 Transformer 重复执行同一个权重共享的 block，循环次数 `R` 随输入规模增长。它不训练目标网络，也不在推理时调用 LLM；权重由公式算出，每个隐藏单元的含义在写入前就被定义，因此是可解释的、可随输入加长而重复执行的结构。
- **论文自述（Maze-Hard 主结果）**：写出的 Transformer 用 **19,936 个权重（922 个非零）**解出 100% 的 1,000 个 30×30 Maze-Hard 测试迷宫；作者称最强训练循环模型（LDT）用约 **90 倍**权重才达 99.8%，最好的文本 LLM（GPT-6.2 Sol）为 94%，在其固定架构上用梯度下降从零训练为 **0%**（16 倍宽变体、辅助手段和 1,690 PFLOPs 训练算力也仍是 0%）。在 5 次新增的权重上限实验中，上限 1K / 5K / 10K / 20K / 40K 分别写出 928 / 4,359 / 4,380 / 7,682 / 8,876 个权重，全部达 100% 测试准确率；最小的 928 权重版本比 LDT 少约 **1,900 倍**，且没有位置 embedding，前 945 个 loop 用来逐个 token 计位置。
- **论文自述（泛化与可解释）**：迷宫 builder 只检查到 45×45，但同一 block 权重（扩展位置 embedding 的公式、用 64 位算术、加不改变答案的稀疏 / 增量推理捷径）在作者生成的 100,000×100,000 迷宫（100 亿格，最短路 119,395 步）上找到最短路；作者还给出精确算术下对少于 `10^40` 格的迷宫的正确性证明。训练模型在 30×30 上学习后，60×60 到 512×512 上为 0%。可解释性方面，Claude Opus 5.5、GPT-6.2 Sol、Gemini 4 Carbon 在只给权重和运行方式、不告知任务的情况下，对 11 个设计问题各答对 11/11；把权重旋转（改变每个数值但计算相同）仍 11/11，随机权重为 0/11。消融 86 个 MLP 神经元发现有 62 个影响至少一个答案；Attribution Patching 只找到其中 12.9%，Integrated Gradients 找到全部。手工改 4 个权重可让搜索从起点开始，改 6 个可让路径穿墙（仍按修改后的新规则 100% 正确），改 72 个可反转等长最短路的优先顺序。
- **论文自述（不止迷宫）**：同一 recipe（每个任务用新的 Claude Opus 5.5 会话）扩到另外 8 个 benchmark：Sudoku-Extreme、Tower of Hanoi、GraphWalks、BBH、BBEH、CLRS-Text、SATLIB、PlanBench；Table 1 中各任务列写出的 Transformer 都是 100%，每项写权重花 **$1–$37** token 成本（Maze-Hard 为 $18.71、39 分钟）。例：GraphWalks 在 200 个 256K–1M token 的 BFS 题上 100 F1（论文引用的最好 LLM 为 96.2）；Hanoi 只检查到 6 盘但解到 20 盘（1,048,575 步）；SATLIB 三类各 100%；Sudoku 使用回溯和最多 24 个保存网格 / 40,000 loops，报告在连续 141,040 道测试题上全部解出。
- **我的判断**：这项工作的分量在“**构造解**”：对一个已知算法，权重是可以被写出来的、可读的“已知答案”，因此能用来测试优化与可解释性方法，而不只是又一个基准分数。它**不是**“LLM 从此会执行算法”或“训练无用”的证据：每个任务都要一个定制小网络、一次专门的写权重会话；builder 单一（Claude Opus 5.5）、可能从预训练中知道这些经典算法，部分 brief 甚至包含设计提示；很多任务依赖固定输入格式和精确数值边界。把 100% 当一个“这类权重可实现”的存在性结果，比当作通用求解器更准确。

## 方法与关键设计

**（一）循环 Transformer 与两项稳定化机制。** 输入网格或状态转成 `n` 个 token，每个 token 是字符 embedding 加位置 embedding（序列下标或行列）。核心是一个类似标准 decoder 层的 block（attention 后接 MLP，但**省略 normalization**）；整个 block 的权重不变，重复执行 `R` 次，`R` 随输入大小增长（少数任务固定 loop 数），最后线性 readout 对每个 token 取分数最高的字符。与训练出来的循环模型不同，写出的权重用两种结构防止几百次 loop 中的误差积累：① **精确查表**：attention head 只读一个固定偏移的目标 token，目标得分为 0、其他 token 为 −100 或更低，softmax 后目标权重至少 `1 - n·e^-100`；② **snapping**：用 `τ(z) = ReLU(z) - ReLU(z-1)` 把激活夹到 0 或 1；权重设计成该为 1 时 `z≥1.5`、该为 0 时 `z≤−0.5`，因此 `z` 的误差小于 0.5 都不会改变二进制输出，小误差不会随 loop 放大。大网格需要 64 位算术；attribution patching 在这里也失准，因为极小扰动不会越过 snapping 阈值。

**（二）迷宫案例：一个 block 执行两阶段 BFS。** 每个迷宫格是一个 token，携带 **35 个隐藏数**：7 个格描述（常量 1、行 `r`、列 `c`、`r²+c²`、墙/起点/终点 3 个标记）、8 个搜索状态（到终点距离 mod 3 的 3 位 one-hot、指向更近邻格的 4 位 one-hot 指针、是否在路径上的 1 位标记）、20 个邻域缓冲项。4 个 attention head 分别读上 / 下 / 左 / 右邻格并各复制 5 个搜索标记进缓冲；MLP 更新本格状态。阶段一是从终点向外扩散的波，阶段二在波到达起点后沿指针从起点回溯到终点并标出 `o`。若最短路长 `D`，波用 `D` 个 loop 到起点，回溯在 `2D` 之前到终点，因此跑 `R=2n` 个 loop 即可（n 为网格边长）。完整权重公式、正确性证明与 snap 边界在论文 §2、Appendix B。

**（三）构建协议：人 / LLM 只负责设计，最终执行全靠权重。** 每个任务由一个运行 **Claude Opus 5.5 的 Claude Code 会话**（builder）完成：收到任务 brief、架构和规则、开发集 DEV（通常是官方 train split）；只能写用**公式**设置每个权重的代码，**不能使用梯度**；可在 DEV 上做最多 20 轮（PlanBench 三项最多 60 轮）修订，并需在 `R`、`2R`、`4R` 个 loop 上给出相同答案，避免依赖碰巧合适的停止时刻。builder 反复自测 DEV、自行造题；最终由固定 runner 在隐藏测试集上只跑一次。Sudoku-Extreme、GraphWalks、CLRS-Text、SATLIB、PlanBench、权重上限和 loop 上限等较晚的构建在隔离目录中进行，只有 brief、DEV、固定 runner 和 grader，无网络，brief 不给设计提示，另有独立 Claude 会话审计 transcript。

**（四）谁写了什么：必须记下的设计提示边界。** 作者在 Appendix A 说明：较早的 brief 由另一个 Claude Opus 5.5 会话撰写，**graph search、Tower of Hanoi、BIG-Bench Hard 的 brief 包含该会话给出的设计想法**；该会话还直接写了 parity 与 reasoning chains 的 Transformer。Later isolated builds 则没有设计建议。作者在 Limitations 也承认所有构建都用同一个 LLM，它可能从训练数据知道这些任务；因此“LLM 自己发现算法并写入权重”的强解读并不成立，更像是“Claude Opus 5.5 在明确任务规范和部分人工设计提示下，编写解析权重公式”。

**（五）构建成本。** Appendix A Table 4 按 Claude Opus 5.5 的 API 标价（输入 $4 / 百万 token、输出 $20 / 百万、cache read $0.20 / 百万、cache write $5 / 百万）折算，而实际运行在 Claude 订阅上，故是**标价等价**而非实际支出。代表值：Maze-Hard 196,771 个输出 token、**$18.71**、39 分钟、3 轮修订；Sudoku-Extreme $3.16、2 小时 22 分；Tower of Hanoi $4.98、27 分钟；GraphWalks $4.35、1 小时 57 分；BBEH 两项一起 $37.06、3 小时 14 分；BBH 两项 $6.38、50 分钟；Graph search $2.55、16 分钟；CLRS 的 SCC / LCS 各 $1.97 / $1.19；PlanBench $7.94、4 小时 47 分；SATLIB $11.08、4 小时 12 分；权重上限构建设 $1.61–$17.56、1 小时 39 分–7 小时 32 分。成本仅覆盖写权重会话，不含推理阶段和写权重之外的试错 / 研究算力。

**（六）各基准的任务形态与边界。** Sudoku-Extreme 的写出模型有 17,014 个非零权重（总计 2,973,688 个条目）、每个谜题约 `2.17e13` 次操作（H200 单卡约 0.8 秒），先并行填唯一候选，再对最少候选格猜测并回溯；最多保存 24 个网格、允许 40,000 loops。论文实际报告的是测试集前 141,040 道连续题全对（不是全部 422,786 道），测试中最难例用了 16 个保存网格、14,904 loops，99% 在 3,213 loops 内结束。BBH 的 Boolean / Dyck 各用一个专门 Transformer（分别 6,756 / 8,491 非零权重）达 100%；BBEH 的 Web of Lies / Shuffled Objects（44,550 / 40,316 非零）在 180 道测试题和各自 40 道新生成题上 100%，但**改措辞或排版会退化**：Web of Lies 在一行一句或同义改写时只有 12.5%，Shuffled Objects 在重排起始列表时只有 15%；这两项需要 64 位数值与减去最大值的稳定 softmax，attention score 可达约 `10^13`。GraphWalks 用两层、400 loops 的 7,777 非零权重；CLRS-Text 的 SCC / LCS 分别在 22 节点、15 字符以内验证 100%；PlanBench 三个域与 SATLIB 三组均 100%，最难 SAT 公式用了 1,224 loops 中的 808 个。

## 结果与论证细节

- **为什么梯度下降找不到这些权重**：保持作者写出的架构不变，训练单个 block 去复制写好的单 loop 隐藏状态转移（`ht → ht+1` 的 MSE）。全部随机初始化时测试迷宫 **0%**；给出写好的 Q/K（只学 V/O 与 MLP）为 **45.4%**；给出全部 attention 权重只学 MLP 为 **97.7%**，但后者必须在每个 loop 后手工取整，否则同样 **0%**。第 1 级单 loop 的局部格子更新已有 88–99% 正确，完整多步解仍是 0%，说明局部分数不是充分信号。直接按答案训练完整模型也失败：加 normalization、16 倍宽、RoPE、每 loop 的距离 / 指针监督，最大训练量 1,690 PFLOPs（高于 EBR 的 1,160 与 LDT 的 1,300）仍 0%。在 graph search 上更苛刻：给全部 attention 也只到 0%，必须给三个 MLP 中的两个才在三个种子都到 100%。
- **写出的解是窄峰，不只是训练难**：把写出权重与同形状随机权重混合 `(1-λ)W_written + λW_random`，`λ≤1e-5` 时仍 100%，`λ≥1e-4` 时 0%；而 HRM / TRM 的已发布 checkpoint 用相同混合能容忍到 `λ=1e-2`，到 0.3 才全错。即使从写出权重出发继续训练也会离开窄峰；把 readout 权重先乘 20 让训练损失接近零，AdamW 依然移动并破坏算法。这支撑作者“写出权重可作为已知解，用来诊断优化器为何找不到解”的论点，但只说明**这个特定架构 + 训练配方**很难，不是训练在 Maze-Hard 上普遍无能（LDT 等训练模型能到 99.8%）。
- **长输入的泛化来自“循环次数随规模”**：训练模型固定 loop 数，在更大的迷宫 / Hanoi / graph / reasoning chains 上会 OOD 崩塌（0% 或接近 0%）；写出权重在每步确定性转移、精确查表与 snapping 下重复到完成为止，因此输入更大只需更多 loop。Hanoi 写出模型在 20 盘时产生 1,048,575 步、需要 64 位算术；GraphWalks 在 1M token 输入上 400 loops 内完成；Parity 用 4,096 位置表，推理链用 4,763 个总数 / 698 个非零权重。对文本可读的 BBEH 任务，措辞 / 排版鲁棒性明显有限，作者亦在 Limitations 点明“read text 的 Transformer 依赖 benchmark 的措辞”。
- **与文本执行的对照**：在 50 个 Maze-Hard 测试题上，Claude Opus 5.5 在 high reasoning 下最好只到 **50%**（原始提示 26%、告知搜索步骤 48%、要求只输出路径 50%）；它知道 BFS，却很难在文本中无错执行数百步。按论文的成本估算，文本答一个迷宫用 Claude Opus 5.5 约 $0.29（GPT-6.2 Sol $0.09），写一次迷宫权重约 $19，相当于约 65 次 / 200 次文本问答；此后每个新迷宫只需小网络前向，不再调用 LLM。Hanoi 到 13–14 盘时 GPT-6.2 Sol 直接拒绝输出或省略步骤，写出的网络仍能运行到 20 盘。
- **可解释性的价值与限定**：因为每个隐藏数先有定义，作者能用写出权重检验解释工具：62 / 86 个 MLP 神经元被逐一切除时会影响至少一个答案，Attribution Patching 因 snapping 只识别 12.9%，而 Integrated Gradients 识别全部；手工改少量权重能改变“搜索起点 / 是否允许穿墙 / 等长路径顺序”等算法规则。这说明“known solution”可以当可解释性基准，但只针对这些手工可读、规模很小的网络；不意味着对一般训练模型的机制解释已被解决。

## 是否仍然成立

- **尚未被独立检验**：论文 2026-12-24 才提交 v1，核验时 OpenAlex **引用数 0**、无 v2；没有查到独立复现或同行评审。官方仓库、运行脚本和权重入口已公开（已有项目笔记记录 `mbzuai-oryx/LoopedWSP` 含 10 个任务权重、`run.py`、23 个 prompt 等），但本笔记未下载权重、未运行，也未验证它们能重现论文全部设置。
- **已有的“复现”只覆盖推理动画**：库内另一篇笔记记录第三方 `Legendarylibr/Looped-Weight-Space-image-vid-repro` 只复现 Figure 2 的迷宫动画——用 C++17 重写推理、运行已写好的 19,936 个权重（922 个非零），在其 seed-3 30×30 迷宫上 208 loops 解出；它不复现 39 分钟写权重的会话，也不覆盖其他任务 / 基线，根目录无 LICENSE。这不是独立学术复现。
- **“100%”有明确边界**：是每个基准的指定测试集、给定输入格式、精确实现与特定算术精度下的 100%；Sudoku 只测到连续 141,040 / 422,786 道题，BBH/BBEH 的文本任务改措辞或排版会明显掉分，GraphWalks / 多个文本任务只读为其构造的格式。核心数字（100%、0%、$1–37、1,900×）均为作者自述，本笔记未复现。
- **benchmark 数量口径要小心**：摘要 / §7 说 Maze-Hard 之外还有 **8 个 benchmark**（共 9 个，按 BBH、BBEH、CLRS 等分组计）；但 Table 1 实际列出 10 个常规任务列（BBH/BBEH/CLRS 各拆两项）加 4 个 `Longer than checked` 列（Hanoi、Graph、Parity、Chains），共 14 个任务列。引用“9 个 benchmark / 10 个任务”时应说明按哪种口径计数，避免把 Table 1 的 100% 列误解为只有 9 个任务。

## 使用前需要注意

- **⚠️ 极新预印本、零引用、无独立复现**：2026-12-24 提交，距今仅 5 天；所有 100% / 0% / 成本 / 权重数字均来自论文和作者仓库自述。不要把“LLM 写出的权重解决了 Maze-Hard”写成已独立验证的事实。
- **⚠️ 这不是通用于任意任务的“自动编程”**：每个任务需要已知算法、可形式化的输入输出和一个专门的小 Transformer 架构；不能处理开放式语言建模（作者在 Limitations 明确说明）。构建用单一 Claude Opus 5.5，可能从预训练中知道这些经典算法；早期 graph search / Hanoi / BBH 的 brief 含另一个 Claude 会话给出的设计想法，parity / reasoning chains 更是由该会话直接写出，只有较晚的隔离构建是“无设计提示”。写权重与“算法发现”要分开。
- **⚠️ 训练失败结论只限于相同架构 / 训练预算**：同架构梯度下降在 Maze-Hard 为 0%，但训练出的其他循环模型（LDT 99.8%、EBR 93.5%、TRM 91.6% 等）并非都很差；0% 不能外推为“梯度下降不能学会这些任务”。95.7% 那类需要每 loop 取整的结果也说明窄峰与数值条件有关。
- **⚠️ “100%”不是普遍鲁棒性**：BBEH 文本任务的改写实验显示 Web of Lies 在一行一句或同义改写降到 12.5%、Shuffled Objects 在列表重排时降到 15%；Sudoku 仅在测试前 141,040 题验证，超过 40,000 loops 或超过 24 个保存网格时作者说会给出看似合理但错误的答案；Hanoi 限于 20 盘、GraphWalks 限于它构造的格式和 400 loops、Parity 依赖 4,096 位置表，maze 的正确性证明依赖精确算术 / 明确边界。
- **⚠️ 成本数字不是总拥有成本**：$1–$37 是按 Claude Opus 5.5 API 标价折算的**写权重会话** token 成本，实际在订阅上运行、并非实付；它不含研究试错、LLM 订阅、CPU/GPU 推理（Sudoku 约 0.8 秒/题，Maze 每例最高 2.2e11 次操作）与大规模评估。文本 LLM 的单次问答成本与“写一次后无限次小网络推理”也不能简单直接比较，因为写出的网络只适用于该任务且需自己运行。
- **⚠️ 来源与许可**：论文页面是 CC BY 4.0；已有笔记记录官方仓库 MIT，引用/再分发官方权重、prompt、数据前需分别核对仓库与数据集许可；本笔记不镜像 PDF 或权重，也未运行代码。

## 相关笔记

- 索引位置：[论文收藏](README.md)。
- **官方代码 / 权重与第三方复现**：[LoopedWSP：MBZUAI-ORYX 的循环权重空间编程官方仓库](../tools/github-projects/LoopedWSP-MBZUAI的循环权重空间编程官方仓库.md)——已收录 `mbzuai-oryx/LoopedWSP` 的元数据、README、文件清单与边界；[Looped-Weight-Space-image-vid-repro：迷宫动画复现](../tools/github-projects/Looped-Weight-Space-image-vid-repro-LoopedWSP迷宫动画复现.md)——第三方只复现迷宫推理 / 动画，不是写权重会话。
- **同一 WSP 方向的前作（结构选择）**：[权重空间编程不需要 Transformer：让 LLM 手写权重时，它选了稀疏表而非注意力](权重空间编程不需要Transformer-LLM手写权重时选了稀疏表而非注意力.md)（`2611.22055v1`）——让前沿 LLM 从零设计小模型时，它们选择稀疏事实表 + 固定查表；本篇则让 LLM 按任务写循环 Transformer 的权重。对照“**写他者 / 目标网络权重并选架构**”与“**写单步算法再靠循环放大**”。
- **同一 WSP 方向的自改写对照**：[语言模型能改写自己的权重：无需梯度与训练，靠自身推理自我改进与自我修复](语言模型能改写自己的权重-无需梯度与训练靠自身推理自我改进与修复.md)（`2611.21885v2`）——那篇是一个 27B 模型读改写自己的权重；本篇是前沿 editor 写一个小 looped Transformer。
- **把示例的作用写进已有语言模型**：[权重空间编程写入上下文学习：用 16 个示例更新权重，让弱模型追平微调](权重空间编程写入上下文学习-用16个示例更新权重追平微调.md)（`2611.26841v1`）——同样不训练改权重，但那篇把 16-shot ICL 残差写进 Qwen2.5 等已有模型，本篇则从任务描述写一个专门执行算法的循环 block。
- **代码 / 工具 / 文献目录**：[Weight-Space-Programming（effl-lab 官方代码与文本权重模型）](../tools/github-projects/Weight-Space-Programming-effl-lab官方代码与文本权重模型.md)；[Awesome-Weight-Space-Programming：350+ 篇 WSP 文献目录与证据矩阵](../tools/github-projects/Awesome-Weight-Space-Programming-350篇WSP文献目录与证据矩阵.md)；[weight-space-programming（NormalTechGuy）：Agent 技能与 MCP 工具包](../tools/github-projects/weight-space-programming-NormalTechGuy的Agent技能与MCP工具包.md)；[qwenputer：把一台 32 位 RISC-V 计算机编译进语言模型权重](../tools/github-projects/qwenputer-把一台32位RISC-V计算机编译进语言模型权重.md)（编译器写入权重而非 LLM 手写）。

## 参考来源

- arXiv 记录页（标题、作者、提交历史、摘要与许可）：https://arxiv.org/abs/2612.41432
- arXiv v1 HTML（本笔记的 §1–§10、Limitations、Appendix A / C / G 与表 1–5 取自这里）：https://arxiv.org/html/2612.41432v1
- DOI：https://doi.org/10.48550/arXiv.2612.41432 （arXiv 页面显示 pending registration）
- 官方代码与权重入口：https://github.com/mbzuai-oryx/LoopedWSP
- 项目页：https://mbzuai-oryx.github.io/LoopedWSP/
- 第三方迷宫动画复现（只推理）：https://github.com/Legendarylibr/Looped-Weight-Space-image-vid-repro
- OpenAlex 记录：https://api.openalex.org/works/https://doi.org/10.48550/arxiv.2612.41432 （`W7254709112`，`cited_by_count=0`，核验于 2026-12-29）

以上信息核验于 2026-12-29。本笔记只读 arXiv v1 摘要 / HTML 选节、OpenAlex 与已有官方仓库笔记，**未 clone、未下载权重、未安装依赖、未运行、未复现**；文中全部准确率、成本、速度、权重数与“100%”均为论文或仓库自述。
