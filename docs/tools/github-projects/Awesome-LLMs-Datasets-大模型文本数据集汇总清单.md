# Awesome-LLMs-Datasets：大模型文本数据集汇总清单

> 记录一个"大模型数据集"的索引型仓库（`lmmlzn/Awesome-LLMs-Datasets`）：它把散落各处的代表性强 LLM 文本数据集按维度归类，条目以"数据集名 + 论文链接 + 少量元数据"的形式列在一份大 README 里，并绑定了同一作者的综述论文。三条先记住：**本体只有一份约 247 KB 的 README，没有结构化数据**；**自 2025 起作者声明"只更新关键信息、细节回查论文"**；**配套论文 arXiv:2402.18041 是它的"正文"，仓库是它的"目录"**。未 clone、未运行、未使用其中任何数据集。

- 状态：草稿
- 最近核验：2026-12-01（阅读 `main` 分支 `README.md` 全文结构（4742 行 / 约 247 KB，分段 + 标题扫描）、`LICENSE` 头部、文件清单（4 项）与 ungh / shields 元数据；**未 clone、未运行、未使用其中任何数据集、未逐条核对条目与论文的对应关系**）
- 适用范围：需要"大模型文本数据集"总览或按维度找数据集入口时；面向研究 / 训练 / 评测的数据收集，不涉及代码运行

## 核心结论

**事实：它的本体是一份"清单型 README"，几乎没有别的文件。** 仓库共 4 个文件：`.gitignore`、`Fig_1.jpg`（综述论文的框架图）、`LICENSE`、`README.md`；无代码、无 JSON/CSV、无脚本。全部内容就是这份约 **247 KB / 4742 行**的 README。

**事实：它按维度归类数据集，覆盖七大板块。** README 开头写明先在**五个维度**上归纳代表性 LLM 文本数据集——**Pre-training Corpora、Instruction Fine-tuning Datasets、Preference Datasets、Evaluation Datasets、Traditional NLP Datasets**（称"regular updates"）；后来又新增 **MLLMs Datasets、RAG Datasets** 两个板块（称"gradual updates"）。正文按 `## / ###` 分节（如 Pre-training Corpora → General / Domain-specific；Evaluation Datasets → Subject / NLU / Reasoning / Code / Medical / Financial …），每节下是一条条数据集条目。

**事实：条目只记"关键信息"，并绑定一篇综述论文。** README 顶部声明：**自 2025 年起为提升更新效率，只更新数据集的"关键细节"（如数据集名、论文链接等），更全面的信息请查阅对应研究论文。** 与之配套的是同作者的综述论文 **"Datasets for Large Language Models: A Comprehensive Survey"（arXiv:2402.18041，2024/2）**；论文摘要自述：从五个视角梳理 LLM 数据集，统计了 **444 个数据集、8 个语言类别、32 个领域、20 个维度**，预训练语料总量 **>774.5 TB**、其他数据集 **700M 实例**。

**事实：它定义了统一的"数据集信息模块"。** README 列出条目采用的字段口径（名称、发布方、发布时间、规模、是否公开、许可证、语言、构建方法、类别、来源、领域、指令类别、偏好评估方法、问题类型、评估方法、聚焦、评估类别数、实体/关系类别数等），并对缩写做了说明（如 `EN/ZH/PL`、`HG/MC/CI`、`VO/SO/SC`、`SQ/OQ`、`CE/HE/ME`）。

**事实：更新以 Changlog 记录，最近一条停在 2025/10/11。** README 的 `Changelog` 从 **2024/01/17 创建**起逐条记录新增数据集（如 Dolma、Aya、FineWeb、DCLM、MMLU-Pro、SuperGPQA、HumanEval+、AIME、ZebraLogic 等），最后一条为 **2025/10/11**。

**判断：它的价值是"分类索引 + 论文入口"，不是数据本身。** 仓库不镜像任何数据集，只做"在哪一类、叫什么、对应哪篇论文"的导航；真正的内容与口径在配套论文里。因此**清单的可信度取决于论文的时效性与条目的准确性**，而这两点本笔记均未验证。它适合当作"找数据集入口的地图"，不适合当"数据集现状的事实来源"。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [lmmlzn/Awesome-LLMs-Datasets](https://github.com/lmmlzn/Awesome-LLMs-Datasets) |
| 描述（API） | "Summarize existing representative LLMs text datasets." |
| 形态 | 清单型仓库：仅 4 个文件（`.gitignore`、`Fig_1.jpg`、`LICENSE`、`README.md`），无代码 / 无结构化数据 |
| 许可证 | **Apache-2.0**（`LICENSE`，约 11 KB；shields 显示 `Apache-2.0`） |
| 主语言 | 未标注（内容为 Markdown 文本 + 一张图） |
| 主体大小 | `README.md` 约 **247 KB / 4742 行**（单文件承载全部条目） |
| 关注度 | ungh **1484 Star / 148 Fork / 8 关注** vs shields **1.5k / 149**；**4 open Issue、3 贡献者**（2026-12-01） |
| 创建 / 最近推送 | **2024-01-17 创建**；`pushedAt` **2026-03-11**、`updatedAt` 2026-11-11 |
| 默认分支 / Release | **`main`**；**0 个 Release** |
| 配套论文 | **arXiv:2402.18041**，"Datasets for Large Language Models: A Comprehensive Survey"（Liu, Cao, Liu, Ding, Jin；2024/2） |
| 联络人 | Lianwen Jin、Yang Liu（README `## Contact`） |

> 关注度口径提示：ungh 与 shields 数值略有差异（1484/148 与 1.5k/149），本笔记两源都记，均按 2026-12-01 快照。

## 功能与形态

- **形态**：单文件索引仓库——一份大 `README.md`（约 247 KB）+ 一张综述框架图，无脚本、无构建、无数据文件。
- **分类结构**：七大板块——Pre-training Corpora、Instruction Fine-tuning Datasets、Preference Datasets、Evaluation Datasets、Traditional NLP Datasets、MLLMs Datasets、RAG Datasets；各板块下再按类别 / 领域细分小节。
- **条目形式**：每条为"数据集名 + 年份 + 论文链接（部分含 Github / Dataset 链接）+ 发布方"，并遵循其自设的"数据集信息模块"字段口径。
- **导航**：README 内带 `## Table of Contents`，部分小节带锚点（`<a id="...">`）。
- **更新机制**：`Changelog` 逐条记录新增；作者声明 2025 起只更新关键信息。
- **提交入口**：README `## Contact` 邀请读者提交遗漏的数据集论文与链接，评估后并入仓库与论文。

## 使用前需要注意

- **⚠️ 本体只是"清单"，细节在论文里。** 自 2025 年起条目只记数据集名与论文链接等关键信息；要判断某个数据集的实际规模 / 许可 / 适用性，必须回到对应论文或数据集来源，**不能只看本仓库**。
- **⚠️ 不是结构化数据，机器消费成本高。** 全部条目挤在一份约 247 KB 的 Markdown 里（表格 / 列表混杂），无 JSON/CSV，程序化引用需自行解析，且解析易受排版变动影响。
- **⚠️ "最近推送"与"Changelog 末条"不一致。** `pushedAt` 为 2026-03-11，但 Changelog 最后一条停在 2025/10/11——近期提交可能是格式或微调，**本笔记未逐条核对 2025/10/11 之后是否有实质新增**；`updatedAt` 2026-11-11 也可能只是 star 刷新。
- **⚠️ 论文的数字是"论文自述"，未验证。** "444 个数据集、8 个语言类别、32 个领域、>774.5 TB 预训练语料、700M 实例"等均来自论文摘要，**本笔记未复算、未核对**；且论文（2024/2）与仓库（持续更新）存在时间差，两者的统计口径未必同步。
- **⚠️ 关注度两源不一致。** ungh **1484 / 148** vs shields **1.5k / 149**、4 open Issue、3 贡献者，均按 2026-12-01 快照记录。
- **⚠️ 各数据集许可各异，须逐个回源确认。** 本仓库自身的 Apache-2.0 只覆盖这份清单；它收录的每个数据集另有各自的许可与可用性限制，**清单里的"Public / License"字段仅作线索，不可直接当授权依据**。
- **⚠️ 未 clone、未运行、未使用其中任何数据集、未逐条核对条目。** "已整理"不等于"已验证"。

## 什么时候会再看

- 需要**按维度找"大模型文本数据集"的入口**（预训练语料 / 指令微调 / 偏好 / 评测 / 传统 NLP / 多模态 / RAG）时；
- 想找**某类数据集对应的论文**，把它当作检索起点时；
- 想参考"**索引型 Awesome 仓库的字段口径与分类法**"——它自设的"数据集信息模块"（语言、构建方法、偏好评估方法、问题类型、评估方法的缩写体系）是一份可借鉴的分类设计示例；
- 想对照"**清单 + 配套综述论文**"这种"仓库与论文互补"的组织方式时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同属"Awesome 清单 / 资源索引"，组织形态不同**：[Awesome-AI-Pedia：AI 资源百科导航库](Awesome-AI-Pedia-AI资源百科导航库.md)——那是**自写正文构成的知识站**（覆盖编码助手生态等）；本篇是**单一主题的分类清单**（大模型文本数据集）。可对照"**内容式知识库**"与"**清单式索引**"两种聚合形态。
- **同为"官方 / 社区维护的 Awesome 清单"，可信度参照不同**：[awesome-deepseek-integration：DeepSeek 官方的"实用集成"清单](awesome-deepseek-integration-DeepSeek官方实用集成清单.md)——那是**厂商官方**维护、**CC0-1.0**、已停更的集成清单；本篇是**个人 / 学术团队**维护、**Apache-2.0**、仍在更新的数据集清单。可对照"**官方清单**"与"**团队清单**"在主体、许可与维护节奏上的差别。
- **同为"论文 / 数据集 / 评测的集合型索引"，主题与落点不同**：[Awesome-Jailbreak-on-LLMs：大模型越狱论文与评测集合](Awesome-Jailbreak-on-LLMs-大模型越狱论文与评测集合.md)——那是聚焦"越狱攻防"的学术索引；本篇是**数据集资源索引**（配套一篇数据集综述）。两者都是"**研究地图**"式的清单，可对照"**按任务**"与"**按数据类型**"两类索引的组织方式。
- **同属"中文大模型领域资料"，形态与产出不同**：[Foundations-of-LLMs：大模型基础教材](Foundations-of-LLMs-大模型基础教材.md)——那是**系统讲解原理的教材**（PDF 分发）；本篇是**数据集入口清单**（Markdown 索引 + 论文）。想补"数据集从哪来、怎么分类"看本篇，想补"模型怎么训、架构怎么分叉"看那篇。
- **相关对照**：[Chinese-Names-Corpus：把中文人名、姓氏与称呼拆成可直接使用的语料文件](Chinese-Names-Corpus-中文人名语料库与生成器.md)——一句话概括：它是一个**纯语料仓库而非软件**，把中文常见人名（120 万）、古代人名（25 万）、姓氏（1 千）、称呼（18 万）、翻译人名（48 万）、日文人名（18 万）与成语（5 万）以文件形式提供，并附带一个人…。
- **相关对照**：[ChineseNlpCorpus：一份 2019 年后停更、且没有许可文件的中文 NLP 语料合集](ChineseNlpCorpus-中文自然语言处理语料合集.md)——一句话概括：它把中文**情感/观点分类、命名实体识别、推荐系统、FAQ 问答**等公开语料按任务归类，每个数据集配一个 `intro.ipynb` 导读，卖点是"一个仓库找到多类中文基线数据"。

## 参考来源

- 项目仓库与 README：https://github.com/lmmlzn/Awesome-LLMs-Datasets
- 许可证：https://github.com/lmmlzn/Awesome-LLMs-Datasets/blob/main/LICENSE
- 配套论文：https://arxiv.org/abs/2402.18041
- 元数据（Star / Fork / Issue / 贡献者 / 时间 / 文件数 / 许可）：ungh.cc 与 img.shields.io，2026-12-01

以上信息核验于 2026-12-01，Star 数、条目与论文口径都可能变化。**未 clone、未运行、未使用其中任何数据集、未逐条核对条目与论文的对应关系**；记录范围限于公开元数据与结构，论文数字均为论文自述、未复现，不构成数据集可用性评价或使用建议。
