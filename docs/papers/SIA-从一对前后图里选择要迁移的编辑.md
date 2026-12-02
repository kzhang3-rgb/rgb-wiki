# SIA：从一对前后图里选择要迁移的编辑

> 记录一篇 SIGGRAPH Asia 2026 的生成式图像编辑论文：它把"图像类比"从"整对前后图的全部变化一起迁移"改成"同一对演示图里由用户选哪些编辑要迁移"。做法是先学完整的类比迁移，再用同一个 token 掩码在两个位置压制未选中的编辑：去噪时只对被压制短语生效的 token-gated LoRA，以及去噪前削弱对应文本嵌入的 Concept Suppression Vector。值得再读的场景是"想用一对前后图精确指定编辑形态，又只想迁移其中一部分"。

- 状态：草稿
- 最近核验：2026-12-02（阅读 arXiv `abs` 页、`html` 全文的 Introduction / Method / Experiments / Limitations 与附录目录、OpenAlex 记录、官方代码仓库 README；**未下载权重或数据集、未复现训练 / 推理、未核对 PDF 排版、未独立验证任何指标**）
- 纳入方向：大模型与 Agent（扩散 / 流匹配生成模型的可控编辑）

## 元信息

| 项 | 内容 |
| --- | --- |
| arXiv | `2611.33894v1`（核验时仅 v1） |
| 首次提交 / 最近更新 | **2026-11-25 07:14:14 UTC**（v1；无后续版本） |
| 作者与机构 | **Amirhossein Alimohammadi**（Simon Fraser University）、**Kian Izadpanah**（University of Cyprus）、**Bardiya Kariminia**（Shahid Beheshti University）、**Yiorgos Chrysanthou**（University of Cyprus / CYENS Centre of Excellence）、**Ali Mahdavi-Amiri**（Simon Fraser University）；官方代码 README 把前两位标为**共同一作**（`*` equal contribution），arXiv `abs` 页未标通讯作者 |
| 发表状态 | **SIGGRAPH Asia 2026 Conference Papers**（arXiv comments 自述；OpenAlex 记为 `conference-paper`）；arXiv 无 journal ref |
| 代码与数据 | 官方代码 [alimohammadiamirhossein/selective-image-analogy](https://github.com/alimohammadiamirhossein/selective-image-analogy)（FLUX.2-Klein 与 Qwen-Image-2.1 两套 backbone）；数据集 [SIA-Multi-Edit-Analogy](https://huggingface.co/datasets/selective-image-analogy/SIA-Multi-Edit-Analogy)；权重 [SIA-weights](https://huggingface.co/selective-image-analogy/SIA-weights)；项目页 [selective-image-analogy.github.io](https://selective-image-analogy.github.io/)；README 另给 HF Space demo 与 YouTube 演示 |
| 引用量 | **0**（OpenAlex，2026-12-02；arXiv 本身不提供引用数） |
| 篇幅 | arXiv comments：**28 页（含补充材料）** |
| 学科分类 | `cs.CV`（主）；`cs.GR` |

## 核心结论

- **论文自述**：提出 **Selective Image Analogy（SIA）** 这一新设定——一对演示图 `(A, A')` 可以同时包含多个编辑，用户在推理时用文本指定**要保留哪些编辑**，模型只把这些编辑迁移到新图 `B`，其余即使仍存在于 `A'` 中也要压制。为此构建了带"全编辑 / 部分编辑"目标的多编辑类比数据集，并训练模型先学会完整迁移，再通过**同一个掩码对齐的两处抑制**获得选择能力：去噪中的 **ExLoRA**（token-gated LoRA，只对未选中编辑短语的 token 生效）与去噪前的 **Concept Suppression Vector（CSV）**（沿编辑方向削弱对应文本嵌入）。作者强调**不需要为每种编辑组合新建演示对、也不需要按查询做优化**。
- **论文自述的关键数字**（Tab. 1）：在 Qwen3-VL-32B-Instruct 判官下，SIA 的保留编辑准确率 **8.01**、保留编辑召回 **0.892**、CLIP-Dir Image **0.543**；Gemma 4 判官下为 **9.31 / 0.965**、CLIP-Dir Image **0.543**。对比 VisualCloze（7.24 / 0.856 / 0.464）、RelationAdapter（6.74 / 0.782 / 0.386）、LoRWeB（6.59 / 0.736 / 0.402）、Edit Transfer（2.31 / 0.176 / 0.102）。Gemma 4 下 SIA 的 Preservation **9.89** 也是类比基线中最高。消融（Tab. 2）里，ExLoRA 与 CSV 都不用时 Suppression **1.93**、Avg **6.67**；两者都用时 Suppression **7.85**、Avg **8.54**，但 Retained Accuracy 从 9.07 略降到 8.01。
- **我的判断**：**问题定义本身比单个模块更值钱。** "同一对前后图支持不同编辑子集"是实际使用时很自然的诉求（例如只迁移笑容与墨镜、保留姿势与背景），而既有类比方法把整对变化当成不可分的整体。技术上的新意是把"抑制"拆成**文本嵌入阶段（CSV）**与**去噪阶段（ExLoRA）**两处、并让它们共用同一个 token 掩码——这是一个干净的工程分解，也解释了消融里"单用任一项都不够、合起来才明显"的结果。
- **我的判断（谨慎处）**：评测主要依赖 **VLM 判官 + CLIP 方向性指标**，且只覆盖 **2–4 个同时编辑**、作者自建的 238 个编辑设定与 239 个测试用例；这类指标能说明"编辑是否被保留 / 压制"，但**不能直接等价于人类对图像质量的偏好**。论文另有用户研究，但本笔记没有核对其规模与统计。**v1、零引用、无第三方复现**，所有数字都应按"作者自述"对待。

## 方法与关键设计

- **全迁移模型（AnaLoRA）**：以 **FLUX.2-Klein** 为底座，采用 in-context editing 的四图元组 `(A, A', B, B')`；把 `A`、`A'`、`B` 的 latent 按 token 维拼接为 `z_cond = [z_A; z_A'; z_B]` 作为视觉条件，配一段结构化类比提示词：说明图 1 是原图、图 2 是图 1 的编辑版、列出编辑 `e_1 … e_N`、要求把同样编辑应用到图 3。训练一个轻量 LoRA（AnaLoRA）先把"完整演示 → 完整迁移"学会。
- **抑制掩码**：对用户保留集合 `R ⊆ E`，压制集合为 `S = E \ R`；把每个编辑短语对应的 token 位置集合 `τ(e_i)` 标成 1，得到二值掩码 `M(S)`。后续两处抑制都用这同一个掩码。
- **ExLoRA（去噪阶段）**：标准 LoRA 会给每个 token 加同样的残差；ExLoRA 把残差乘以 `M_j(S)`，**只对被标记的编辑短语 token 应用低秩更新**。未被标记的 token 走原始文本流。这样模型仍看到完整演示，但对被压制短语的处理方式被改变。
- **Concept Suppression Vector（CSV，去噪前）**：用"有该编辑 / 无该编辑"的对比提示词对（每个编辑 **64 对**）估计文本编码器空间里的编辑方向 `d_i`，并缓存。推理时对被压制编辑的 token 做两步：先减去在 `d_i` 上的投影（移除编辑概念），再沿反方向推 `λ_i`（抑制强度，取值 `{0, 75, 150, 225, 300}`）。保留编辑与类比指令的 token 不动。
- **训练与推理**：AnaLoRA 与 ExLoRA 都用 flow-matching 损失训练；rank **16**、学习率 **5e-5**、最多 **50K** 步、batch 分别为 **16 / 24**；推理 **28** 步去噪、ExLoRA scale **1.0**。CSV 只在推理时应用，方向只算一次并缓存。
- **数据集构造**：按"编辑配方"组织，每个配方含 `N ∈ {2,3,4}` 个编辑；每个主体存原图 `I∅`、全编辑图 `Iℰ`、以及所有保留子集的部分编辑图 `Iℛ`。训练元组从同一配方里取两个主体 `a`、`b`：`A = I_a∅`、`A' = I_aℰ`、`B = I_b∅`，用 `I_bℰ` 监督全迁移、`I_bℛ` 监督选择性迁移。双编辑组由 RelationAdapter 子集加 Flux.2-Klein 合成的第二编辑构成；三 / 四编辑组按顺序叠加编辑生成；所有样本用 VLM 过滤，确认目标编辑存在、被排除编辑不存在。总计 **1,606 个训练样本、238 个编辑设定、239 个测试用例**，覆盖生物与非生物主体。
- **对照与消融**：视觉类比基线为 VisualCloze、RelationAdapter、LoRWeB、Edit Transfer；评测同时用 CLIP 方向性指标与 VLM 判官（Qwen3-VL-32B-Instruct、Gemma 4，补充材料另加 Gemma 3）；消融分别去掉 ExLoRA / CSV，并额外报告 Suppression 分数。

## 是否仍然成立

- **版本层面**：核验时只有 **v1**，不存在 v1 / v2 结论差异；论文自述已被 **SIGGRAPH Asia 2026** 接收（Conference Papers）。
- **复现层面**：**未查到独立复现或后续引用**（OpenAlex 引用数 0，2026-12-02；这不是完整文献综述）。代码、权重与数据集均已公开，且代码仓库同时支持 FLUX.2-Klein 与 Qwen-Image-2.1，具备复现入口；但**本笔记没有运行任何训练或推理**。
- **结论敏感性**：方法依赖底座（FLUX.2-Klein / Qwen-Image-2.1）与 LoRA 训练细节；换底座或换编辑类型后，抑制强度 `λ`、ExLoRA 效果是否同样成立，论文没有给出跨底座的大规模验证。

## 使用前需要注意

- **⚠️ v1、零引用、无第三方复现。** 论文 2026-11-25 才提交，核验时 OpenAlex 引用数为 0；所有指标均为作者自述，本笔记未复现训练、推理或用户研究。
- **⚠️ 评测口径是 VLM 判官 + CLIP 方向性指标。** 主表用 Qwen3-VL-32B-Instruct 与 Gemma 4 当判官，补充材料再加 Gemma 3；这类分数反映"编辑是否被保留 / 压制"，**不等于人类对图像质量、身份保持或艺术效果的偏好**。论文另有用户研究，但规模与显著性本笔记未核对。
- **⚠️ 数据与场景覆盖有限。** 作者在 Limitations 里明确：当前只支持"少量"同时编辑，数据集覆盖的编辑类型与场景有限，**未包含 artifact removal、复杂布局等细粒度操作**；当 `A` 与 `A'` 差异很大时可能失效。
- **⚠️ 训练与部署有底座耦合。** 官方代码 README 说明两个 backbone 需要**不同的 `diffusers` / `transformers` 版本**，要各建一个虚拟环境（测试环境为 Python 3.12、torch 2.14）；权重与数据集都在 Hugging Face，体积与显存需求本笔记未核验。**"代码开源"不等于"拿起来就能跑"。**
- **⚠️ CSV 依赖人工设定的编辑方向与强度。** 每个编辑方向由 **64 对对比提示词**估计并缓存，抑制强度 `λ_i` 从固定集合里选；**编辑短语的 token 对齐、方向估计质量与 `λ` 选择都会影响结果**，论文未给出自动选择策略的完整讨论。
- **⚠️ "不需要按查询优化"是作者主张。** 方法确实不训练 per-query adapter，但推理仍需给定编辑短语、构建掩码、查 CSV 方向；**这仍是一套需要正确使用提示词与掩码的流程**，不是"一句话自动选编辑"。
- **⚠️ 与商业模型的比较在补充材料。** 论文提到与 Nano Banana 等商业工具做定性比较，但本笔记只读了正文与附录目录，**未核对补充材料里的具体设置与结论**。
- **⚠️ 本笔记只基于 arXiv HTML 与代码 README。** 未下载 PDF、未核对排版与公式编号、未验证代码与论文描述完全一致；引用具体数字时请以 PDF / 官方版本为准。

## 相关笔记

- 索引位置：[论文收藏](README.md)。
- **扩散 / 流匹配的数学底子**：[生成式AI基础小书：从 PCA 到扩散模型的推导路线](生成式AI基础小书-从PCA到扩散模型的推导路线.md)——那篇按数学依赖串起 VAE、扩散、流模型等生成式模型；本篇用 flow-matching 训练 LoRA、在扩散去噪过程中做 token 级抑制。可对照"生成式模型的统一推导"与"具体编辑系统的工程取舍"。

## 参考来源

- arXiv 摘要页：<https://arxiv.org/abs/2611.33894>（核验时为 v1）
- arXiv HTML 全文：<https://arxiv.org/html/2611.33894>
- 项目页：<https://selective-image-analogy.github.io/>
- 官方代码：<https://github.com/alimohammadiamirhossein/selective-image-analogy>
- 数据集：<https://huggingface.co/datasets/selective-image-analogy/SIA-Multi-Edit-Analogy>
- 权重：<https://huggingface.co/selective-image-analogy/SIA-weights>
- 引用量来源：OpenAlex `https://api.openalex.org/works/https://doi.org/10.48550/arxiv.2611.33894`（2026-12-02，`cited_by_count = 0`）
- 作者：Amirhossein Alimohammadi、Kian Izadpanah、Bardiya Kariminia、Yiorgos Chrysanthou、Ali Mahdavi-Amiri；标题 *SIA: Selective Image Analogy*；arXiv `2611.33894v1`
- 核验时间：2026-12-02

以上信息核验于 2026-12-02；未下载 PDF / 权重 / 数据集、未复现训练或推理，结论与数字均来自 arXiv 页面、OpenAlex 与官方代码 README。
