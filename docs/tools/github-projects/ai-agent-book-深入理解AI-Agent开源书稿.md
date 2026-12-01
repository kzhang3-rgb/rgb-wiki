# ai-agent-book：《深入理解 AI Agent》全书正文与配套实验的开源主仓库

> 记录它到底"开源了什么、用什么读、能跑什么"：**仓库里放的是全书 Markdown 正文（`book/`，10 章）+ 16 个语言版本目录 + 109 个按章实验代码（`chapter1/`~`chapter10/`）**；**编译好的 PDF / EPUB 不在文件树里，而是走 GitHub Releases（`latest` 滚动构建 + `v3.1` / `v3.0` 固定版）**；以及它必须先看清的两条边界：**配套实验代码作者自述"全部由 coding agent 生成、不逐行阅读"**；**书末带赞助商 Krill AI 的专属优惠引流**。

- 状态：草稿
- 最近核验：2026-11-24（阅读 `main` 分支 README 全文、根目录 `LICENSE`、`book/introduction.md`（前言）全文、完整文件清单（11,572 个文件）、Release 列表（3 个）、ungh.cc / shields.io 元数据；**未 clone、未安装依赖、未编译 PDF、未运行任何一个实验**）
- 适用范围：一本**面向具备基本编程能力读者的中文技术书**（《深入理解 AI Agent：设计原理与工程实践》，李博杰 著）的**开源主仓库**；读者可离线读 PDF/EPUB、在线读网页，或 clone 后跑按章实验；项目统一声明支持 **Python 3.11–3.13**（第 8 章部分内置组件需 Python 3.12+）

## 核心结论

**项目自述（事实）**：README 把全书主线压成一句核心公式——"**Agent = LLM + 上下文 + 工具**"，并声明"**全书正文、配图、109 个配套实验全部开源**"。前言（`book/introduction.md`）给出了书的来历：它**由作者在图灵开设的线上视频课程《Agent 实战营》的讲义与配套实验整理而成**；作者自述"**2025 年 8 月至 2026 年年初**"备课授课，并在**中国科学院大学**讲授 Agent 实践课程。

**三条最值得记的点：**

1. **开源的是"正文 + 实验"两套东西，PDF 走 Releases 不走文件树。** 目录实测：`book/`（277 文件，中文正文，含 `introduction.md`、`chapter1.md`~`chapter10.md`、`afterword.md`、`reference-answers.md`、`images/`）、`chapter1/`~`chapter10/`（配套实验代码，其中 `chapter5` 1454、`chapter8` 1322、`chapter3` 1164 文件最多）、15 个 `book-xx/` 语言目录（`book-en`/`book-es`/`book-id`/`book-ar`/`book-zhtw`/`book-ru`/`book-ta`/`book-vi`/`book-ja`/`book-tr`/`book-ko`/`book-hu`/`book-he`/`book-ptbr`/`book-mn`）。**仓库根目录没有 PDF/EPUB**——电子书由 `build_epub.sh`、`EPUB.md`、`mkdocs.yml` 等构建，**成品直接发布到 GitHub Releases**。所以"PDF 是否在本仓库"的答案是：**源码在仓库、成品在 Releases**。
2. **10 章 + 109 个实验，章末含思考题（附参考答案）。** README 给出章节表：1 AI Agent 入门(4 实验)、2 上下文工程(10)、3 用户记忆和知识库(12)、4 工具(5)、5 Coding Agent 与通用 Agent(16)、6 交互：观察与动作空间的扩展(14)、7 Agent 的评估(14)、8 模型后训练(19)、9 Agent 的持续进化(9)、10 多 Agent 协作(6)，合计 **109**。另有 `book/reference-answers.md`（思考题参考答案）与学习建议 `docs/zh-CN/LEARNING.md`。
3. **作者自述本书是"一次人机协作实践"。** 前言写道："备课时，我先把提纲讲给 Pine 的语音 Agent，让它查资料、拟初稿"（作者称之为 **whisper coding**）；FAQ 里更直白："**本书的配套代码全部由 coding agent 根据书稿生成，作者也不会逐行阅读**"，并建议读者"让 AI 去写代码、跑测试、修 bug，人负责最初的设计和最终的验收"。这是它最需要被记住的一条边界（见"使用前需要注意"①）。

**作者与归属（自述事实）**：README 与前言标明作者为**李博杰**（`LICENSE` 版权署名 `Copyright 2025 Bojie Li`；GitHub `@bojieli`）。前言自述其身份：**在 Pine AI 担任首席科学家**，与团队研发"替消费者办事的个人 Agent"（2025 年 1 月已在美国上线，可致电商家协商账单）；亦在**中国科学院大学**讲授 Agent 实践课程；另译有《图解大模型：生成式 AI 原理与实战》（前言提及）。仓库描述与本篇标题采用其"**《深入理解 AI Agent：设计原理与工程实践》（李博杰 著）**"。

**我的判断（未经实测）**：这是一本**结构完整、工程导向、且把"实验源代码"当作内容主体开源出来的中文技术书**——它的取法不是"讲模型原理"，而是"围绕 `Agent = LLM + 上下文 + 工具` 讲一套可解释、可验证、可复用的工程方法"。**它的最大特点也正是它最需要提醒的地方**：正文由人写、**配套代码大量由 coding agent 生成且作者不逐行审阅**，因此**代码能"跑通"到什么程度、结论能否复现，需要读者自己验尸式核对**。**我没有 clone、没有跑任何实验、没有编译或通读 PDF**，**对"实验是否真能复现""结论是否成立""译文是否准确"一律不下结论**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [bojieli/ai-agent-book](https://github.com/bojieli/ai-agent-book) |
| 描述 | "《深入理解 AI Agent：设计原理与工程实践》（李博杰 著）开源主仓库：全书正文、编译版 PDF 与按章配套代码" |
| 归属 | 个人仓库 `bojieli`（作者 **李博杰**）；README 自述其身份为 **Pine AI 首席科学家**、中国科学院大学授课、译者；仓库带**赞助商 Krill AI**（见"使用前需要注意"③） |
| 许可证 | **Apache-2.0**（根目录 `LICENSE`，篇幅约 11 KB，版权署名 **`Copyright 2025 Bojie Li`**）；README 补一句"**部分子项目可能包含各自的许可证信息，请以子项目中的说明为准**"（即**逐个子目录的许可可能不同**，需就项目论项目） |
| 主语言 | **Python 86.8%**（shields.io `languages/top`，2026-11-24；正文为 Markdown + SVG 配图 + 站点构建脚本） |
| 技术栈 / 内容形态 | 中文技术书稿（`book/*.md` + `book/images/*.svg`）+ 按章实验代码（`chapter1/`~`chapter10/`，Python；用 **uv / `uv.lock`** 与 `pyproject.toml` 管理，兼容 pip）+ 免费附录克隆脚本（第 6/7/8/10 章映射 **22 个外部仓库**，另有 1 个 cookbook）+ 电子书构建（pandoc / xelatex / ElegantBook，`build_epub.sh`、`EPUB.md`）+ 在线站（`web-astro/`、GitHub Pages） |
| 关注度 | **59,486 Star / 6,982 Fork / 219 Watcher**（ungh.cc，2026-11-23）；开放 Issue **6**、贡献者 **120**（shields.io，2026-11-24；README 底部列出大量贡献者并注明"含翻译者"） |
| 维护状态 | **2025-09-09 创建**；ungh 报 `pushedAt` 2026-11-23、`updatedAt` 2026-11-23，`last-commit` 徽章 "today"（**高度活跃**） |
| 默认分支 | `main` |
| 发行版 | **3 个 Release**（ungh.cc，2026-11-24；ungh 上限约 30，此数即全集）：`v3.1`（最新，2026-11-22 建，"中文阅读器封面兼容性更新"，34 个资产）· `v3.0`（2026-11-22，"深入理解 AI Agent：中文教学修订版"，33 个资产）· `latest`（**预发布滚动构建**，"Latest build (rolling)"，43 个资产）。资产为多语言 **PDF / EPUB**（如 `AI-Agents-in-Depth-zh-CN.pdf` 约 **10.2 MB**、`-zh-CN.epub` 约 4.9 MB、`-zh-CN-kindle.epub` 约 12.0 MB，另含 en/es/id/ar/zh-TW/ru/ta/vi/ja/tr/ko/hu/he/ptbr/mn 等） |
| 体积 / 目录 | `main` 分支 **11,572 个文件**；顶层以 `chapter5`（1454）、`chapter8`（1322）、`chapter3`（1164）、`chapter2`（900）、`chapter4`（889）、`chapter10`（873）、`chapter9`（629）、`chapter6`（494）、`chapter7`（324）、`book`（277）、`cursor-chats`（269）、`chapter1`（188）、15 个 `book-xx`（每个 141–157）、`web-astro`（141）、`tests`（99）、`slides`（97）、`docs`（43）为主；根目录含 `README.md`（及 `README.en/es/he/ja/ko/ptbr/ta/tr/vi/zhtw.md`）、`LICENSE`、`EPUB.md`、`pyproject.toml`、`uv.lock`、`mkdocs.yml`、`build_epub.sh`、`index.md` 等 |
| 官网 / 文档 | 在线阅读（Astro 站点）：<https://bojieli.github.io/ai-agent-book/astro/>（README 称支持多语言切换、章节折叠、高亮与笔记，每次推送自动重建）；姊妹篇《深入理解 AI Infra》开源仓库：`bojieli/ai-infra-book` |

## 它包含什么

- **正文（中文正本 `book/`）**：`introduction.md`（前言）、`chapter1.md`~`chapter10.md`、`afterword.md`（后记）、`reference-answers.md`（思考题参考答案）、`images/`（SVG 配图）。README 特别说明：**2.0 / 3.0 版相较 1.4 版做过章节重组**（原第四章"异步交互"与原第九章"多模态 Agent"合并为新的第六章"交互：观察与动作空间的扩展"，其后章节顺延）。
- **多语言版本**：`book-en`/`book-es`/`book-id`/`book-ar`/`book-zhtw`/`book-ru`/`book-ta`/`book-vi`/`book-ja`/`book-tr`/`book-ko`/`book-hu`/`book-he`/`book-ptbr`/`book-mn`，**均为社区贡献**（README 逐一点名译者），README 声明**可能滞后于中文原版**。首页徽章称"翻译 16 种语言"，正文一处表格写"15 种"，实抓语言导航含中文在内共 **16 个语言入口**。
- **按章实验（`chapterX/`）**：README 明确"**实验 X-Y**"编号约定（X=章号，Y=章内序），项目类型分 ✅ 可运行 / 📖 复现 / 🚧 设计；每章 `chapterX/README.md` 是实验索引。
- **外部复现轨道**：第 6/7/8/10 章的实验映射 **22 个外部仓库**（如 `browser-use`、`OSWorld`、`SWE-bench`、`tau2-bench`、`terminal-bench`、`MiniMind`、`verl`、`generative_agents` 等），README 给出一键克隆脚本（共 23 个 checkout，全部 `detached checkout` 到固定 SHA 并用 `rev-parse` 校验）；README 明确这些**"不作为本书源码内置依赖（出于体积与版权）"**，需自行克隆。
- **工程与站点**：`agentbook/`（providers 等 Python 模块）、`scripts/`、`tests/`、`slides/`、`web-astro/`、`.github/workflows/`（含构建 PDF、i18n 检查、star-history 等）。

## 怎么用（README 自述）

- **只要读**：从 [Releases](https://github.com/bojieli/ai-agent-book/releases) 下 PDF/EPUB（**推荐离线**，排版最佳），或访问 [在线阅读站](https://bojieli.github.io/ai-agent-book/astro/)。
- **要跑实验**：

```bash
git clone https://github.com/bojieli/ai-agent-book.git
cd ai-agent-book

# 推荐：使用提交到仓库的 uv.lock，获得可复现的章节环境
uv sync --locked --extra ch1        # 将 ch1 换成 ch2 ~ ch10

# 未安装 uv 时：使用 pip 从 pyproject.toml 重新解析
python -m pip install -e ".[ch1]"

# 安装后运行（示例）
uv run python chapter1/context/main.py
```

- **跑调用模型的实验前**需配置凭据：复制 `.env.example` 为 `.env` 并填入至少一个提供商 Key（README 列出 Kimi / 智谱 GLM / SiliconFlow / DeepSeek / API Route / OpenRouter 等一批平台；**默认未明确列 `ollama` 的实验不要起本地 Ollama**，只有在实验 README 或 CLI 明确列出时才加 `--provider ollama`）。
- **注意**：`all` extra 是"不含本地训练栈的 CPU 友好组合"、并不代表每个实验；浏览器 / CUDA / FFmpeg / Ollama / Playwright 等系统依赖须按各实验 README 另配。**我没有执行上述任何命令。**

## 使用前需要注意

**⚠️ ① 配套代码大量由 coding agent 生成，作者自述"不逐行阅读"。** README FAQ 原话："**本书的配套代码全部由 coding agent 根据书稿生成，作者也不会逐行阅读**"，并建议"让 AI 去写代码、跑测试、修 bug，人负责最初的设计和最终的验收"。**这不等于代码不可信，但意味着"能 clone / 能安装"≠"实验已复现、结论已成立"**——仓库自己也强调"**克隆或安装源码不代表实验完成**"，并另设 `docs/EXPERIMENT_STATUS.md` 单独记录实验执行状态与未完成门禁。**要拿它当可靠依据前，请自己逐项复现。**

**⚠️ ② 多语言译本为社区贡献，可能滞后中文原版。** README 明确中文 `book/` 是正本，其余语言"由中文同步"，**可能在内容与时效上落后**；且**中文版一处表格写"15 种"语言、徽章写"16 种"，口径不完全一致**。做严肃研读时**以中文原版 + 最新 Release 为准**。

**⚠️ ③ 有赞助商与推广语境。** README 设"**💎 赞助商**"段，感谢 **Krill AI** 赞助，并给出"用此链接注册、填优惠码「ai-agent-book」可享 77 折"的**专属优惠引流**；README 的 API 平台清单里也含带邀请参数的链接。**这不影响书稿本身价值**，但阅读选型建议时留意其立场。

**⚠️ ④ 有明确的阅读门槛，且各实验环境要求不一。** 前言"前置知识"要求：能读懂并修改中等复杂度 **Python**、用过 ChatGPT/Claude 等 LLM 产品、熟悉命令行/Git/JSON/REST API；**第八章（后训练）另需机器学习与数学基础**。项目声明统一支持 **Python 3.11–3.13**，但**第 8 章部分内置第三方组件需 Python 3.12+**，且浏览器/CUDA/FFmpeg 等系统依赖需按实验逐项配置。**照着跑之前先确认自己的环境。**

**⚠️ ⑤ Apache-2.0 覆盖主仓库，但"部分子项目许可可能不同"。** 根 `LICENSE` 为 Apache-2.0（`Copyright 2025 Bojie Li`），README 明写"**部分子项目可能包含各自的许可证信息，请以子项目中的说明为准**"。**要再利用某段代码/配图前，回到对应子目录核对许可**。

**⚠️ ⑥ 未 clone、未运行、未编译、未通读。** 以上"包含什么 / 怎么用 / 章节与实验数"均来自 README、前言与文件/Release 元数据；**我没有 clone、没有安装依赖、没有运行任何实验、没有编译或通读 PDF**，不保证任何实验在你环境可复现、也不为书中技术结论背书。

## 什么时候会再看

- 想系统学**"从原理到工程"构建 AI Agent**（`Agent = LLM + 上下文 + 工具`）时，先读它的**第二章（上下文工程）与第七章（评估）**——README 自述前者"是全书最关键的一章"。
- 想比较"**中文 Agent 教程**"的几条不同路线：**配套成书 + 109 实验的工程书**（本篇）· **从零构建智能体的教程**（[Hello-Agents](Hello-Agents-从零开始构建智能体的中文开源教程.md)）· **从零手写 Agent 的可运行教程**（[NamiAgent](NamiAgent-从零手写Agent的中文可运行教程.md)）。
- 想找"**大模型 / Agent 该配什么前置教材**"时：本篇（下部工程视角）可与我库里的 [Foundations-of-LLMs](Foundations-of-LLMs-大模型基础教材.md)、[LLMs-from-scratch](LLMs-from-scratch-从零手写并训练一个GPT式LLM的官方配套代码仓库.md)（上部原理与训练视角）合看。
- 想研究"**把技术书正文 + 配套代码一起开源、并做多语言与滚动电子书发布（Releases `latest`）**"这套工程化开源书稿的做法时。
- 想把整本书**转成 AI 编码技能**时，可接 [book-to-skill](book-to-skill-把技术书转成ClaudeCode技能.md)。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同为"中文、面向从零构建 Agent 的开源教程"**：[Hello-Agents：从零开始构建智能体的中文开源教程](Hello-Agents-从零开始构建智能体的中文开源教程.md) 与 [NamiAgent：从零手写 Agent 的中文可运行教程](NamiAgent-从零手写Agent的中文可运行教程.md)——本篇是**成书 + 109 实验 + 多语言电子书的工程书**，可对照"**配套成书**"与"**课程式教程**"两种组织方式。
- **同为"大模型基础教材"，但层次不同**：[Foundations-of-LLMs：大模型基础教材](Foundations-of-LLMs-大模型基础教材.md)——偏**模型原理基础**；本篇偏**Agent 工程实践**。可上下位合看。
- **同为"从零手写并训练模型"的配套代码仓库**：[LLMs-from-scratch：从零手写并训练一个 GPT 式 LLM 的官方配套代码仓库](LLMs-from-scratch-从零手写并训练一个GPT式LLM的官方配套代码仓库.md) 与 [minimind：2 小时从零训练一个 64M 小 LLM 的中文项目](minimind-从零训练64M小LLM的中文项目.md)——本篇第八章（模型后训练）正是把这类训练栈作为实验的外部复现轨道纳入。
- **"把一本书变成 AI 技能"的衔接**：[book-to-skill：把一本技术书编译成 Claude Code 技能](book-to-skill-把技术书转成ClaudeCode技能.md)——可对照"**读书稿源码**"与"**把书稿喂给编码 Agent 当技能**"两种用法。
- **同为"中文 Agent 体系化内容"，定位不同**：[ai-agent-handbook：阿里云的企业级 Agent 全生命周期实践手册](ai-agent-handbook-阿里云企业级Agent全生命周期实践手册.md)——那是**阿里云主导的"企业落地实践手册"**（架构 / 构建 / 运行 / 治理 / 调优 / 实践，偏生产化与组织，含大量企业案例）；本篇是**个人著作的"原理 + 实验"**（`Agent = LLM + 上下文 + 工具`，偏从零理解与动手）。可对照"**生产手册**"与"**原理书**"两种组织方式。

## 参考来源

- 仓库主页与 README 全文（约 45.8 KB，核验日期 2026-11-24）：https://github.com/bojieli/ai-agent-book
- 前言（`book/introduction.md`，约 6.7 KB，核验日期 2026-11-24）：https://raw.githubusercontent.com/bojieli/ai-agent-book/main/book/introduction.md
- 许可证：https://raw.githubusercontent.com/bojieli/ai-agent-book/main/LICENSE（Apache-2.0，`Copyright 2025 Bojie Li`）
- Release 列表与资产（`v3.1` / `v3.0` / `latest`）：ungh.cc `releases` 接口，2026-11-24
- 元数据（Star / Fork / Watcher / 创建与推送时间 / 默认分支 / 完整文件清单）：ungh.cc `repos`、`files` 接口，2026-11-24
- 徽章值（license / stars / forks / issues / contributors / languages·top / last-commit / created-at）：shields.io，2026-11-24
- 在线阅读站（README 指向）：https://bojieli.github.io/ai-agent-book/astro/
