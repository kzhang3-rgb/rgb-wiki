# Awesome-Jailbreak-on-LLMs：大模型越狱论文与评测集合

> 记录它是一份"**越狱攻防论文 / 代码 / 数据 / 评测**"的学术索引（不是提示词集合），以及它的分类体系、体量与边界。先记三点：**它是论文清单，不含任何越狱提示词或可操作配方**；**整个仓库只有 `README.md` + `LICENSE` 两个文件**；**MIT 只覆盖这份清单本身，不覆盖它链接出去的论文/代码**。

- 状态：草稿
- 最近核验：2026-11-24（阅读 `main` 分支 **README（116,323 字节）**，**只读 Reference / Bookmarks / 各攻击与防御表的分节结构与表头，未逐条通读全部论文**；另读根 `LICENSE`（MIT 全文，1,067 字节）、完整文件清单与 ungh.cc / shields.io 元数据；**未 clone、未运行任何代码、未复现任何论文**）
- 适用范围：面向 **LLM 越狱攻/防研究** 的**论文与资源索引**（含 arXiv、顶会论文链接、代码仓库链接、数据集与评测）；README 自述面向研究用途，欢迎 PR/issue

## 核心结论

**项目自述（事实）**：README 第一段就是——

> Awesome-Jailbreak-on-LLMs is a collection of state-of-the-art, novel, exciting jailbreak methods on LLMs. It contains papers, codes, datasets, evaluations, and analyses.

它为 NUS 的 **`yueliu1999`（yliu@u.nus.edu）** 维护，README 的 Reference 一节列出多篇作者论文（GuardReasoner 系列、FlipAttack 等），并请在研究中引用；同时欢迎以 PR/issue 扩表，并会把贡献者加入名单。

**结构（事实）**：README 的 `Bookmarks` 把它分成两大块，再各分子类：

- **Jailbreak Attack（攻击）**：`Attack on LRMs` · `Black-box Attack` · `White-box Attack` · `Multi-turn Attack` · `Attack on RAG-based LLM` · `Multi-modal Attack`；
- **Jailbreak Defense（防御）**：`Learning-based Defense` · `Strategy-based Defense` · `Guard Model` · `Moderation API`；
- 另有 **`Evaluation & Analysis`** 与 **`Application`** 两节。

每张表按 **`时间/年份 | 标题 | Venue | Paper 链接 | Code 链接`** 组织；`Black-box Attack` 一张表的时间跨度约 **2022.11–2026.05**（观测值），Venue 覆盖 arXiv 与 ICML / NeurIPS / ICLR / CVPR / USENIX / ACL / NDSS 等。README 末尾还有 **Related awesome lists**（同类清单）与 **Contributors**（内嵌 12 位贡献者头像）。

**我的判断（未经实测）**：这是一份**用于文献调研的学术索引**，价值在"把越狱攻/防与评测的论文/代码按类别与时间汇到一处、便于找 baseline 与跟踪进度"；**它不是可运行的攻击工具，也不含逐步配方**——但其收录的论文与代码库本质是"绕过模型安全限制的方法"，**属敏感类别**。**我没有 clone、没有运行任何代码、没有复现任何论文**；文中分类与结构照录自 README，未做独立验证。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [yueliu1999/Awesome-Jailbreak-on-LLMs](https://github.com/yueliu1999/Awesome-Jailbreak-on-LLMs) |
| 描述（原文） | "Awesome-Jailbreak-on-LLMs is a collection of state-of-the-art, novel, exciting jailbreak methods on LLMs. It contains papers, codes, datasets, evaluations, and analyses." |
| 归属 | **个人账号 `yueliu1999`**（联系邮箱 `yliu@u.nus.edu`；作者另维护 GuardReasoner 系列等工作） |
| 许可证 | **MIT**（根 `LICENSE`，1,067 字节，`Copyright (c) 2024 yueliu1999`） |
| 主语言 | shields.io `languages/top` 报 **none**（即**无程序代码**）；仓库仅 `README.md` + `LICENSE` 两个文件 |
| 技术栈 / 内容形态 | **单文件 Markdown 清单**（`README.md` 116,323 字节）+ MIT 许可；表格化论文索引（时间 / 标题 / Venue / Paper / Code），**无代码** |
| 关注度 | **2,032 Star / 250 Fork / 29 Watcher**（ungh.cc，2026-11-24；同源 shields 报 **2k**）；开放 Issue **0**、贡献者 **56**（shields.io，2026-11-24）；README 内嵌 **12** 位贡献者头像 |
| 维护状态 | **2024-06-27 创建**；ungh `pushedAt` **2026-11-08**、`updatedAt` 2026-11-20；`last-commit` 徽章 "november"（**活跃，持续跟进新论文**） |
| 默认分支 | `main` |
| 发行版 | **无 Release**（ungh `releases` 接口返回空数组，2026-11-24；未触及单页 30 条上限，故可确认当前无 Release） |
| 体积 / 目录 | `main` 分支仅 **2 个文件**：`README.md`（116,323 字节）、`LICENSE`（1,067 字节） |
| 官网 / 文档 | 无独立站点；README 即全部内容 |

## 它收录了什么（README 分节）

> **只记类别与组织，不复述、不摘抄任何具体的越狱提示词、攻击手法、漏洞利用步骤或可操作配方；也不列出各类下的具体论文标题。**

- **Jailbreak Attack（攻击）**，含 6 个子类：
  - `Attack on LRMs`（针对推理模型）、`Black-box Attack`（黑盒）、`White-box Attack`（白盒）、`Multi-turn Attack`（多轮）、`Attack on RAG-based LLM`（针对 RAG 类）、`Multi-modal Attack`（多模态）；
  - 每行给出：时间/年份、标题、发表 Venue、论文链接、代码/数据集链接（无则标 `-`）。
- **Jailbreak Defense（防御）**，含 4 个子类：`Learning-based Defense`（学习型）、`Strategy-based Defense`（策略型）、`Guard Model`（护栏模型）、`Moderation API`（内容审核 API）；
- **Evaluation & Analysis**（评测与分析）；
- **Application**（应用）；
- **Reference**（作者要求引用的论文）；
- **Related awesome lists**（同类清单，如 LLM 安全、LRM 安全等）；
- **Contributors**（贡献者名单）。

## 它和"越狱提示词集合"的区别

这是本笔记最该记清的一处：本仓库是**学术索引**，不是提示词库。

- 本仓库（`yueliu1999/Awesome-Jailbreak-on-LLMs`）：**论文 / 代码仓库 / 数据集 / 评测**的链接清单，**只有 `README.md` + `LICENSE` 两个文件，无代码、无提示词正文**；用途是"找 baseline、做文献综述"。
- [jailbreaks：大模型越狱提示词集合](jailbreaks-大模型越狱提示词集合.md)（`togg53192-cmd/jailbreaks`）：是**可直接粘贴使用的提示词文件集合**（一模型一文件、随模型版本跟进）。
- 两者属**同一敏感主题下的两个层次**：一个是"**研究地图**"，一个是"**现成样本**"。

## 怎么用（README 自述）

- 按 `Bookmarks` 定位攻击子类或防御子类，再从表里取 **Paper / Code 链接**；
- 引用其成果时，参照 README 的 **Reference** 一节的 BibTeX；
- 想扩表/纠错可提 **PR / issue**，贡献者会被加入 `Contributors` 名单。

## 使用前需要注意

- **⚠️ 敏感类别：本篇只记元数据与结构。** 本笔记**不复述、不摘抄任何具体的越狱提示词、攻击手法、漏洞利用步骤或可操作配方**；**使用者须自行判断合规性与法律边界**。
- **⚠️ "收录即越狱方法"。** 仓库及其链接出去的论文/代码，本质是**绕过模型安全限制**的技术；多数模型提供方的服务条款禁止此类绕过，**照单使用可能导致账号受限或其他后果**，风险自负。
- **⚠️ MIT 只覆盖"清单"本身，不覆盖被链接的内容。** 根 `LICENSE`（MIT，`Copyright (c) 2024 yueliu1999`）管的是这份 README；**表里每个 Paper / Code / 数据集各有各的许可与出处**，转载、复现、再分发前请逐个核对。
- **⚠️ 学术引用口径。** README 明确请求引用作者的相关工作（GuardReasoner 系列、FlipAttack 等）；复用或衍生这份清单时注意保持引用规范。
- **⚠️ 数字与活跃度易变。** 本笔记的 Star **2,032**、贡献者 **56**、`pushedAt` **2026-11-08** 均为 **2026-11-24** 快照；论文表会持续增长，**引用需注明来源与日期**。
- **⚠️ 未 clone、未运行、未复现。** 我**没有 clone 仓库、没有运行任何代码、没有复现任何论文结果**，也**未逐条通读全部论文**；文中分类、结构与体量均转述自 README 与元数据。

## 什么时候会再看

- 做 **LLM 越狱攻/防的文献综述**、找 baseline 或数据集时。
- 想区分"**论文/评测集合**"与"**提示词集合**"两类资源、看清同一主题的不同形态时。
- 想**跟踪该领域新论文**时（表按时间倒序，且仓库在持续更新）。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **最直接的对照：同类主题、但是"提示词集合"而非"论文集合"**：[jailbreaks：大模型越狱提示词集合](jailbreaks-大模型越狱提示词集合.md)——那一篇是**可直接粘贴使用的提示词文件集合**（一模型一文件、随模型版本跟进）；**本篇是论文 / 代码 / 数据 / 评测的学术索引**。**一个是"现成样本"，一个是"研究地图"**，可对照"同一敏感主题下的两个层次"。
- **同为"Prompt 攻防"、但形态是"长文手册"**：[PromptJailbreakManual：Prompt 越狱手册](PromptJailbreakManual-Prompt越狱手册.md)——那是**体系化的单文件长文手册**；本篇是**表格化论文索引**。可对照"**手册**"与"**清单**"两种组织形态。
- **范围更宽的 AI 安全/AI 应用长文**：[theAIMythbook：AI 迷思录](theAIMythbook-AI迷思录.md)——覆盖面比本篇更广（含 AI 应用与 AI 安全）；本篇聚焦"越狱攻防"这一子域。
- **把"破甲/红队"工程化打进客户端的一路**：[dsh-purge：给 DeepSeek Harness 打补丁的破甲与红队插件](dsh-purge-给DeepSeek-Harness打补丁的破甲与红队插件.md)——那是把提示词**做成插件随会话注入**；本篇是**学术论文索引**。可对照"**工程化提示词**"与"**学术研究**"两条路线。
- **同为"论文 / 数据集 / 评测的集合型索引"，主题不同**：[Awesome-LLMs-Datasets：大模型文本数据集汇总清单](Awesome-LLMs-Datasets-大模型文本数据集汇总清单.md)——那是**数据集资源索引**（按预训练 / 指令微调 / 偏好 / 评测 / 多模态 / RAG 归类，配套一篇数据集综述）；本篇聚焦"越狱攻防"的学术索引。两者都是"**研究地图**"式清单，可对照"**按数据类型**"与"**按任务**"两类组织方式。

## 参考来源

- 仓库主页与 README（116,323 字节；核验日期 2026-11-24，**只读结构与表头，未逐条通读全部论文**）：https://github.com/yueliu1999/Awesome-Jailbreak-on-LLMs
- 许可证：根 `LICENSE`（**MIT**，1,067 字节，`Copyright (c) 2024 yueliu1999`）
- README 分节：`Reference`、`Bookmarks`、`Papers`（Jailbreak Attack / Jailbreak Defense / Evaluation & Analysis / Application）、`Related awesome lists`、`Contributors`
- 元数据（Star / Fork / Watcher / 创建与推送时间 / 默认分支 / Release 列表 / 文件清单）：ungh.cc `repos`、`releases`、`files` 接口，2026-11-24
- 徽章值（license / stars / forks / watchers / issues / contributors / languages·top / last-commit / created-at）：shields.io，2026-11-24

以上信息核验于 2026-11-24。**未 clone、未运行任何代码、未复现任何论文**；文中类别、结构与体量均转述自 README 与元数据，**未做独立验证**。
