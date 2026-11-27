# the-craft-of-selfteaching：李笑来《自学是门手艺》书稿仓库

> 记录一本**中文开源书稿**的仓库形态：它以 **Jupyter Notebook（.ipynb）** 为主、另存一份 **Markdown 版**，**没有 PDF/EPUB 电子书文件**；版权采用 **CC-BY-NC-ND**（署名—非商业性使用—禁止演绎），**不是**常见代码许可证；并附 **Python 教程型代码练习**、读者投稿与笔记。也要看清它的维护状态：**最近推送约在 2026-05**，其后近乎停更。

- 状态：草稿
- 最近核验：2026-11-24（阅读 `master` 分支 README 全文、`master` 文件清单；尝试 `LICENSE` / `LICENSE.md` / `LICENSE.txt` / `NOTICE` / `COPYING` 均不存在；核验 ungh.cc / shields.io 元数据与 Release 列表；**未 clone、未运行任何 notebook**）
- 适用范围：**中文开源书稿 / 教材**，主读者是**想自学（尤其想通过学编程入门自学）**的中文读者；阅读体验最好需本地安装 **JupyterLab**（作者在 README 中建议先读安装附录）

## 核心结论

**项目自述（事实）**：这是李笑来的中文书稿 **《自学是门手艺》**（英文书名标题即仓库名，副标题 "One has no future if one couldn't teach themself" / "没有自学能力的人没有未来"）。README 给出全书**目录**，并说明两件事：**全书正文以 Jupyter Notebook（`.ipynb`）形式提供**，建议读者先按 `T-appendix.jupyter-installation-and-setup` 在本地装好 **JupyterLab** 再阅读；以及"**2019 年 3 月 23 日新增 Markdown 版本**"，指向 `selfteaching/the-craft-of-selfteaching` 的 `markdown` 目录。

**三条最值得记的点：**

1. **内容形态是"可执行的笔记本"，不是普通电子书。** 仓库根目录就是 **45+ 个 `.ipynb` 章节文件**（`00.cover`…`T-appendix.*`），`markdown/` 另有 **49 个 Markdown 文件**（Markdown 版全书）。**仓库内没有整书 PDF / EPUB / MOBI**——想读"电子书"只能自己从 `.ipynb` / Markdown 导出（README 与文件清单均无电子书成品）。
2. **它是一本"以 Python 为练习载体"的自学教程。** 章节结构分 **Part.1（自学能力与准备）/ Part.2（刻意练习：从函数到测试驱动开发）/ Part.3（进阶：类、正则、BNF 等）**，中间大量篇幅就是 **Python 教程**（值、流程控制、函数、字符串、数据容器、文件、类、正则、装饰器/迭代器/生成器……），是**代码练习型书稿**。仓库里还有 `that.py`、`mycode.py`、`regex-target-text-sample.txt`、`words_alpha.txt` 等练习/示例数据文件。
3. **许可证是 CC-BY-NC-ND，且仓库里没有 `LICENSE` 文件。** README 末尾明确写"本书的版权协议为 **CC-BY-NC-ND license**"（署名—**非商业性使用**—**禁止演绎**，链接到 creativecommons 3.0 中文版），并配 `images/CC-BY-NC-ND.png`。**这不是软件许可证**，意味着**不能商用、不能改作演绎再发布**。shields.io 因仓库根目录无 `LICENSE` 文件而显示 "not specified"——**以 README 声明为准**。

**我的判断（未经实测）**：它更像"**一份长期存在的个人开源书稿**"而非活跃软件项目——**无 Release、无构建工件**，`master` 上主要是一次成书后的内容与读者投稿累积。Star/Fork 极高（**约 1.9 万 Star / 1.8 万 Fork**）主要反映**书的传播度**而非代码协作强度。**最近推送停在约 2026-05**，可视为**低维护/近乎停更**（是内容已定稿还是作者转向他处，**未核实**）。**我没有 clone、没有打开任何 notebook、没有按目录逐章核验内容完整性**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [xiaolai/the-craft-of-selfteaching](https://github.com/xiaolai/the-craft-of-selfteaching) |
| 描述 | "One has no future if one couldn't teach themself."（仓库 description）；中文书名 **《自学是门手艺》**，**作者：李笑来** |
| 归属 | 个人账号 `xiaolai`（李笑来）；README 致谢霍炬（[@virushuo](https://github.com/virushuo)）、洪强宁（[@hongqn](https://github.com/hongqn)） |
| 许可证 | **CC-BY-NC-ND license**（README 声明，链接至 creativecommons 3.0 中文版；**非软件许可证**）。**仓库根目录无 `LICENSE` 文件**（`LICENSE` / `LICENSE.md` / `LICENSE.txt` / `NOTICE` / `COPYING` 均不存在），shields.io 因之显示 **"not specified"** |
| 主语言 | **Jupyter Notebook 99.8%**（shields.io `languages/top`，2026-11-24） |
| 技术栈 / 内容形态 | **中文开源书稿**：正文为 **`.ipynb`（Jupyter Notebook，45+ 个）** + **`markdown/`（49 个 Markdown，全书 Markdown 版）** · `images/`（97 个插图/示意图）· `from-readers/`（17 个读者投稿）· `my-notes/`（4 个读者笔记）· 若干 `.py` 与练习数据（`words_alpha.txt` 约 4.2 MB、`results.txt`、`symbols.numbers` 等） |
| 关注度 | **19,482 Star / 18,096 Fork / 717 Watcher**（ungh.cc，2026-11-24）；开放 Issue **17**、贡献者 **120**（shields.io，2026-11-24） |
| 维护状态 | **2019-03-14 创建**；ungh 报 `pushedAt` **2026-05-20**、`updatedAt` 2026-11-24，`last-commit` 徽章 **"may"**、`created-at` "march 2019"。**距最近推送约半年**，可视为**低维护 / 近乎停更**（未核实是否有意定稿） |
| 默认分支 | `master` |
| 发行版 | **0 个 Release**（ungh.cc，2026-11-24）——**无版本化发行、无电子书成品** |
| 体积 / 目录 | `master` 分支 **228 个文件**；顶层：`images`(97) · `markdown`(49) · `from-readers`(17) · `my-notes`(4) · `.vs`(3)，加根目录 45+ 个 `.ipynb` 与 `README.md`、多个 `.txt` / `.py` |
| 官网 / 文档 | 无独立官网；**Markdown 版**由社区放在 **`github.com/selfteaching/the-craft-of-selfteaching`**（`markdown/` 目录），README 指向该地址 |

## 内容形态与章节结构

**形态对照：**

| 形态 | 位置 | 说明 |
| --- | --- | --- |
| 主形态（可执行笔记本） | 仓库根目录 `*.ipynb`（45+ 个） | 需 JupyterLab 打开；代码单元可直接运行 |
| 纯文本书（Markdown 版） | `markdown/`（49 个 `.md`） | README 称 2019-03-23 新增；另有社区副本仓库 |
| 插图与素材 | `images/`（97 个） | 含示意图、GIF、少量 PDF（如 `python-containers.pdf`，属插图非全书） |
| 读者内容 | `from-readers/`（17）、`my-notes/`（4） | 读者投稿故事与自学笔记 |
| **电子书成品（PDF/EPUB/MOBI）** | **无** | **仓库内未发现整书电子书文件** |

**章节结构（README 目录，主标题原文）：**

- `00.cover`（封面）、`01.preface`（前言）、`02.proof-of-work`（如何证明你真的读过这本书）
- **Part.1**：A 为什么一定要掌握自学能力 · B 为什么把编程当作自学的入口 · C 只靠阅读习得新技能 · D 开始阅读前的一些准备 · E.1–E.7 入口/值及其运算/流程控制/函数/字符串/数据容器/文件 · F 如何应对"过早引用" · G 官方教程 The Python Tutorial
- **Part.2**：A 笨拙与耐心 · B 刻意练习 · C 为什么从函数开始 · D.1–D.8 关于参数/化名与匿名/递归/函数文档/模块/测试驱动开发/可执行文件 · E 刻意思考
- **Part.3**：A 战胜难点 · B.1–B.5 类（面向对象）/类（Python 实现）/函数工具/正则表达式/BNF 与 EBNF · C 拆解 · D 刚需幻觉 · E 全面 · F 自学者的社交 · G 这是自学者的黄金时代 · H 避免注意力漂移
- 结尾与附录：`Q.good-communication`（如何成为优秀沟通者）、`R.finale`（自学者的终点）、`S.whats-next`（下一步）、`T-appendix.*`（VS Code 安装配置 / Git 简介 / Jupyterlab 安装配置 / 符号说明）

README 还给出全书"自教的伪代码"作引子：`def teach_yourself(anything): while not create(): learn(); practice(); return teach_yourself(another)`。

## 是否含代码练习

**是。** 本书以 **Python 为自学入口**，Part.1.E 起即进入 Python 语法教学，Part.2、Part.3 深入到函数、模块、测试驱动开发（TDD）、类、正则、装饰器/迭代器/生成器等，正文即为**可运行的代码单元**。仓库另含练习/示例数据：`that.py`、`mycode.py`、`regex-target-text-sample.txt`（正则样例文本）、`words_alpha.txt`（约 4.2 MB 词表）、`results.txt`、`symbols.numbers`（约 165 KB）。安装与运行环境见目录中的 `T-appendix.jupyter-installation-and-setup`（Jupyterlab）与 `T-appendix.editor.vscode`。

## 使用前需要注意

**① 版权是 CC-BY-NC-ND，别当代码许可证用。** README 声明全书为 **CC-BY-NC-ND**（署名—**非商业性使用**—**禁止演绎**）。这意味着：可以**署名**分享**原样未改**的内容，但**不得商用、不得改编/演绎后发布**。**仓库内没有 `LICENSE` 文件**，shields 徽章会显示 "not specified"——**以 README 声明为准，不要因徽章空白就当作无版权/可任意使用**。

**② 想读"电子书"要自己动手导出。** 仓库**没有 PDF/EPUB**；正文是 `.ipynb` 与 `markdown/`。想获得单文件电子书需自行用 JupyterLab / Pandoc 等从源文件导出，导出效果**我未核实**。作者建议先按 `T-appendix.jupyter-installation-and-setup` 装好 **JupyterLab** 再阅读，README 也提供 Markdown 版以降低门槛。

**③ README 的链接与本地文件名可能对不上。** README 目录里写的是 `T-appendix.jupyter-installation-and-setup.ipynb`、`Q.good-communication.ipynb` 等，而 `markdown/` 目录下的文件命名与之略有出入（例如 `Q.good-communiation.md` 的拼写）——**以仓库实际文件为准**，个别链接可能存在出入（我未逐条点击验证）。

**④ 维护状态接近停更，内容时效性未知。** 最近推送约 **2026-05**，其后无新 Release（**0 个 Release**）。书中引用的工具/环境（如早期 Python 版本、Jupyterlab 版本、编辑器版本）**是否仍适用、内容是否已随时代更新，未核实**；学习时请自行对照当前版本。

**⑤ Star/Fork 极高，但"Fork 多"不代表协作活跃。** **18,096 Fork / 19,482 Star / 120 贡献者**，Star 与 Fork 数几乎并列，更多反映**传播与收藏**（大量 Fork 用于个人留存/Markdown 副本）；本项目**无构建、无发行**，应作为"**读物/教材**"而非"**软件**"来评估。

**⑥ 未 clone、未运行。** 以上内容形态、目录与章节均来自 README 与 `master` 文件清单；我**没有 clone、没有打开任何 notebook、没有运行代码练习、没有导出电子书**，不保证在特定环境可按 README 顺利阅读或运行。

## 什么时候会再看

- 想系统自学编程、又想要一份**中文、以 Python 为载体、把"自学方法论"和"动手练习"揉在一起**的教材时——可作为免费读物，注意 **CC-BY-NC-ND** 的使用限制。
- 想研究"**用 Jupyter Notebook 写整本书**"这种形态（可执行内容 + Markdown 双版本 + 社区 Markdown 副本）时。
- 想对照**同作者 / 同类中文开源书稿**的仓库形态与许可差异时（见"相关笔记"）。
- 想找"**读者投稿 / 学习笔记**"如何组织进书稿仓库（`from-readers/`、`my-notes/`）的例子时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同作者：李笑来的另一部开源书稿仓库**：[everyone-can-use-english：人人都能用英语](everyone-can-use-english-人人都能用英语.md)——同为 `xiaolai` 的学习类中文书稿，可对照"**同一作者的两本书**"在**形态（笔记/书稿）与许可声明**上的做法。
- **同属"中文开源书稿 / 教材"、且同为高 Star**：[xquant-beginner：人人都是量化交易员开源书](xquant-beginner-人人都是量化交易员开源书.md)——都是"**用开源仓库发布一本中文书**"的形态，可对照**章节组织、是否附代码练习、是否出电子书**。
- **同属"人生 / 成长指南"类内容库**：[up：人生进阶指南](up-人生进阶指南.md) 与 [HowToLiveBetter：高性价比人生指南](HowToLiveBetter-高性价比人生指南.md)——本篇讲"**学**"（自学方法论）；这两篇偏"**过**"（人生策略）。三篇可合看"**如何学习、如何进阶**"这条主题。
- **同属"以免费教材形式存在的知识库"**：[Foundations-of-LLMs：大模型基础教材](Foundations-of-LLMs-大模型基础教材.md)——可对照"**免费教材型仓库**"在**内容组织与再利用许可**上的不同处理。

- **"怎么自学"的对岸是"学什么、按什么顺序学"**：[computer-science：开源自学的计算机科学完整课程路线](computer-science-开源自学的计算机科学完整课程路线.md)——本篇讲**自学的方法论**（李笑来的中文书稿），那篇给**计算机科学的完整课程路标**（OSSU，Intro → Core → Advanced → Final Project）；一"方法"一"路径"，可合看作一套自学方案。

## 参考来源

- 仓库主页与 README 全文（`master` 分支，约 5.9 KB，核验日期 2026-11-24）：https://github.com/xiaolai/the-craft-of-selfteaching
- 版权声明：README 末段"本书的版权协议为 CC-BY-NC-ND license"（链接 https://creativecommons.org/licenses/by-nc-nd/3.0/deed.zh）；仓库根目录无 `LICENSE` 文件
- 元数据（Star / Fork / Watcher / 创建与推送时间 / 默认分支 / Release 列表 / 文件清单）：ungh.cc `repos`、`releases`、`files` 接口，2026-11-24
- 徽章值（license / stars / forks / issues / contributors / languages·top / last-commit / created-at）：shields.io，2026-11-24
- Markdown 版地址（README 指向）：https://github.com/selfteaching/the-craft-of-selfteaching/tree/master/markdown
