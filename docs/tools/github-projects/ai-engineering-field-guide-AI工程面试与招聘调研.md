# ai-engineering-field-guide：用 9,760 份真实 JD 做的 AI 工程岗位与面试调研

> 记录它到底"调研了什么、拿什么数据说话"：**这是一个数据驱动的 AI 工程求职田野指南**——正文基于 **9,760 份真实岗位描述**（抓自 builtin.com，覆盖 LA / NY / London / Amsterdam / Berlin / 印度）展开，配 **100+ 来源的面试题汇总、51 家公司逐家面试流程、5 条转行学习路径与作品集方法**；同时它必须先看清的三条边界：**没有许可证**；**数据是 2026 年的单一来源快照、且由单人及其 LLM wiki 驱动**；**全篇带 newsletter / 课程 / 社群引流**。

- 状态：草稿
- 最近核验：2026-11-24（阅读 `main` 分支 README 全文、仓库根 `awesome.md` 开头、`role/01-my-vision.md` 与 `wiki/entities/alexey-grigorev.md` 全文、完整文件清单（27,300 个文件）、Release 列表、ungh.cc / shields.io 元数据；**未 clone、未运行、未抓取或核对任何 JD / 面试原始数据**）
- 适用范围：**面向"想做 AI 工程师 / 准备 AI 岗面试"的人**的调研型资料库（英文）；覆盖岗位画像、面试流程与题库、转行学习路径、作品集、招聘市场数据；**不是教程，也不是工具代码**，主体是分析正文 + 原始数据集

## 核心结论

**项目自述（事实）**：README 开篇即定调——"**Data-driven field guide to AI engineering roles, skills, and interviews**"，并强调"**Everything here is based on real data: 9,760 actual job descriptions, real interview experiences, and real stories from practitioners**"，且特意声明"**This is not AI-generated filler dumped into a repo**"（即：不是把 AI 生成的填充内容倒进仓库）。README 与 `wiki/entities/alexey-grigorev.md` 共同确认：**作者是 Alexey Grigorev**（自述为该指南与其全部文档的作者与维护者，即仓库中"我"的视角），也是 **AI Shipping Labs 创始人**、Maven 上 **"AI Engineering Buildcamp: From RAG to Agents"**（9 周）课程讲师、**AI Shipping Blog** 通讯主笔，并与 **DataTalks.Club（LLM Zoomcamp）** 有关联。

**三条最值得记的点：**

1. **它的可信度锚点是"数据集"，不是"意见"。** 仓库实测 **27,300 个文件，其中 `job-market/` 占 27,125 个**：`job-market/data_structured/`（**9,760** 个结构化 YAML）、`job-market/data_raw/`（**9,760** 个原始抽取文件）、`job-market/_internal/`（7,596 个抓取/处理中间件），另有 `analysis.ipynb` 与 `README.md`。README 说明这 9,760 份 JD **抓自 builtin.com**，覆盖 **LA、NY、London、Amsterdam、Berlin 与印度**，且 `role/07-trends.md` 是**跨 10 次抓取的月环比分析**。**换句话说：它的正文结论可以顺着 `job-market/` 里的原始 YAML 往下查**——这是它区别于"经验贴合集"的关键。
2. **内容分五块，覆盖面相当具体。** ① `role/`（岗位定义与技能/职责/用例分析：如"**69,498 条岗位职责**""**43,822 个真实用例**""**277 份 FDE 岗位**"）；② `interview/`（面试流程、**100+ 来源**的题库：理论 / 编码 / 项目深挖 / AI 系统设计 / 行为面 / **take-home 作业**，另有 **51 家公司**的逐家流程 `interview/data/`）；③ `learning-paths/`（从 Data Engineer / Data Scientist / ML Engineer / Backend / Frontend 五条转行路径）；④ `portfolio/`（作品集方法）；⑤ `awesome.md`（**34 KB** 的配套资源清单：从业者面经、AI 系统设计指南、公司工程博客、书与课程、案例集）。
3. **仓库本身带一个"LLM wiki"层，并公开了研究方法。** `wiki/`（23 文件）里既有 `concepts/`（如 `llm-wiki-pattern.md`）、`entities/alexey-grigorev.md`、`summaries/`、`raw/2026-04-karpathy-llm-wiki.md`，也在 **`wiki/entities/alexey-grigorev.md` 里明确标注某种观点是"his stated positions, not consensus claims"**（他的个人立场，不等于共识），并特别声明"**这些是作者陈述的立场，不是共识主张**"。**这是一份关于"观点从哪来、边界在哪"的自证**，值得作为阅读时的定位依据。

**我的判断（未经实测）**：这是一份**用"可下查的数据集 + 明确标注作者立场"来立信**的调研资料，**这一点在同类"求职指南"里并不常见**。但要记住它同时是**作者的个人品牌资产**：README 的每一段分析都指向 newsletter（AI Shipping Blog）、社群（AI Shipping Labs）、课程（Buildcamp on Maven）与 5 场网络研讨会——**内容与引流是绑在一起的**。**我没有 clone、没有运行分析、没有逐条核对 JD 或面试原始数据**，因此**对"9,760 这个数""51 家公司""跨 10 次抓取"等口径，只能照录自述，不能替它担保**；**对其中任何一条"求职建议是否成立"，我未实测、不背书**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [alexeygrigorev/ai-engineering-field-guide](https://github.com/alexeygrigorev/ai-engineering-field-guide) |
| 描述 | "Research into AI engineering interview assignments, take-home challenges, and hiring practices from 2026" |
| 归属 | 个人仓库 `alexeygrigorev`（作者 **Alexey Grigorev**：AI Shipping Labs 创始人、Maven "AI Engineering Buildcamp" 讲师、AI Shipping Blog 通讯主笔，关联 DataTalks.Club / LLM Zoomcamp；`wiki/entities/alexey-grigorev.md` 自述其为全仓库内容的作者与维护者） |
| 许可证 | **未指定（not specified）**——shields.io `license` 返回 "not specified"，且 `main` 分支**不存在任何 `LICENSE` / `LICENSE.md` / `LICENSE.txt` / `NOTICE` 文件（实测均 404）**。**即默认保留全部权利，复用/再分发前须谨慎**（见"使用前需要注意"①） |
| 主语言 | **HTML 99.9%**（shields.io `languages/top`，2026-11-24；主要来自 `wiki/` 与 `webinars/slides/*.html` 等站点片段；实质主体是 Markdown 正文 + YAML/JSON 数据集 + Python 脚本） |
| 技术栈 / 内容形态 | 调研报告型 Markdown 正文（`role/`、`interview/`、`portfolio/`、`learning-paths/`、`webinars/`）+ **数据集**（`job-market/data_structured/*.yaml`、`data_raw/`，共 9,760×2）+ Python 抓取/处理脚本（`job-market/`、`interview/_internal/`、`portfolio/_internal/`）+ Jupyter（`job-market/analysis.ipynb`）+ **LLM 生成的 `wiki/`** + 本地预览脚本（`serve_wiki.py`）+ `AGENTS.md`/`STYLING.md`（面向编码 Agent 的写作规范） |
| 关注度 | **6,103 Star / 611 Fork / 70 Watcher**（ungh.cc，2026-11-23）；开放 Issue **0**、贡献者 **2**（shields.io，2026-11-24；与作者"单人主导"的定位一致） |
| 维护状态 | **2026-02-04 创建**；ungh 报 `pushedAt` 2026-11-13、`updatedAt` 2026-11-23，`last-commit` 徽章 "november"（**活跃**） |
| 默认分支 | `main` |
| 发行版 | **0 个 Release**（ungh.cc，2026-11-24；README 无版本化发布）。ungh 的 Release 上限约 30，**本仓库为 0，无需下界说明** |
| 体积 / 目录 | `main` 分支 **27,300 个文件**，其中 **`job-market` 占 27,125**（`data_structured` 9,760 + `data_raw` 9,760 + `_internal` 7,596 + `analysis.ipynb`/`README.md`/`pyproject.toml` 等）；其余为 `interview`（82，含 `interview/data/` 51 家公司 + `job-descriptions/`）、`portfolio`（28）、`wiki`（23）、`webinars`（19，含 5 场记录与 `slides/`）、`role`（9）、`learning-paths`（6）；根目录含 `README.md`、`awesome.md`、`AGENTS.md`、`STYLING.md`、`serve_wiki.py`、`.gitignore`、`images/`、`.claude/` |
| 官网 / 文档 | 无独立文档站；仓库内有 `serve_wiki.py` 可在本地预览 `wiki/`；主要分发渠道为 **README + GitHub 网页阅读**；作者另有 newsletter / 社群 / 课程站点（`aishippingblog.com`、`aishippinglabs.com`、Maven 课程页） |

## 它包含什么

- **`role/`（岗位分析）**：README 列出 7 篇——`01-my-vision.md`（作者视角的角色定义，含与 DS/ML/DE 对比、**"从简单案例到 RAG 约 5 倍难、到 Agent 约 10 倍难"**的复杂度阶梯）、`02-skills.md`、`03-responsibilities.md`（**69,498 条职责**提炼）、`04-use-cases.md`（**43,822 个用例**）、`05-reality-vs-postings.md`、`06-fde.md`（**277 份 FDE 岗位**）、`07-trends.md`（**跨 10 次抓取的月环比趋势**）。
- **`interview/`（面试）**：`01-interview-process.md`、`02-questions.md`（**100+ 来源**，下分理论 / 编码 / 项目深挖 / AI 系统设计 / 行为 / take-home 六小类）、`03-get-hired.md`、`04-after-the-interview.md`（offer / 拒信 / 谈薪）、`05-trends.md`（**AI 作弊、AI 监考轮次**等现实评估），以及 `data/`（**51 家公司**逐家的面试流程，链接到来源 JD；实抓 `interview/data/` 含 63 个文件，其中 `job-descriptions/` 为一组 YAML）。
- **`learning-paths/`（转行路径）**：从 **Data Engineer / Data Scientist / ML Engineer / Backend Engineer / Frontend Engineer** 五条路径，README 给出周期（如"从 DE 3–4 个月""从 ML，最易""从 Backend 2–3 个月"）。
- **`portfolio/`（作品集）**：从选项目、起步、打磨到呈现与常见错误（7 篇 + `_internal/` 里的 Reddit/播客等原始素材）。
- **`awesome.md`（配套资源清单，约 34 KB）**：从业者面试经历、AI 系统设计指南与框架、架构经验、题库、公司工程博客、书与课程、案例集。
- **`wiki/`（LLM wiki 层）**：`concepts/`（含 `llm-wiki-pattern.md`）、`entities/`、`summaries/`、`raw/`、`log.md`、`index.md` 等；`raw/2026-04-karpathy-llm-wiki.md` 提示其方法受 Karpathy"LLM wiki"模式启发。
- **`webinars/`**：5 场网络研讨会记录（2026 年 2–6 月，经 Maven 与 AI Shipping Labs 举办），配 `slides/*.html` 与 `*.pdf`。

## 怎么用

README 未给"安装式"指南——**它的用法就是"读"**：在 GitHub 网页顺着 README 的目录链接进入 `role/`、`interview/`、`learning-paths/`、`portfolio/` 各篇；需要原始数据时进 `job-market/data_structured/`（YAML）或 `data_raw/`；想本地预览 `wiki/` 可用仓库根的 `serve_wiki.py`（脚本存在，**我未运行**）。若要自己跑数据分析，须按其自有 `pyproject.toml` / `analysis.ipynb` 配置环境（**我未执行**）。

## 使用前需要注意

**⚠️ ① 没有许可证，默认"保留全部权利"。** shields.io 显示 "not specified"，且 `main` 分支无任何 `LICENSE`/`NOTICE` 文件（实测均 404）。**这意味着默认情况下没有授予你复制、修改、再分发的许可**——尤其它是一个**含 9,760×2 份第三方 JD 数据**的仓库，**JD 文本本身还牵涉原始来源（builtin.com）与发布方的权利**。**要引用、转载或二次使用其正文/数据前，请先自行向作者确认授权。**

**⚠️ ② 数据是"2026 年的单一来源快照"，有样本偏差。** 全部岗位数据**抓自 builtin.com 一个来源**，地区仅 **LA / NY / London / Amsterdam / Berlin 与印度**，README 自述基于**某时点的 10 次抓取**。**结论对"其他来源 / 其他地区 / 之后的时间"未必成立**；且我**未抓取或核对任何一条原始 JD**，**所有数量口径（9,760 / 69,498 / 43,822 / 277 / 10 次抓取）均照录自述、未独立验证**。

**⚠️ ③ 正文含明确的个人主张，别当共识。** `wiki/entities/alexey-grigorev.md` 亲自标注：其观点是"**his stated positions, not consensus claims**"（如"评估是最重要的技能""传统 NLP 多为遗留""coding agent 是热情但毛糙的实习生"等）。**读这些判断时要意识到它们是"一位从业者在特定数据上的解读"，而非行业定论。** 且该 wiki 层由 LLM 参与生成，**我未核对其与正文的一致性**。

**⚠️ ④ 内容与作者商业渠道深度绑定。** README 大段指向 **AI Shipping Blog**（newsletter）、**AI Shipping Labs**（社群）、**Maven 上的 9 周课程 "AI Engineering Buildcamp: From RAG to Agents"** 与 5 场 **webinars**。**内容有价值，但它同时是作者个人品牌的获客漏斗**——阅读"该学什么/该买什么课"类建议时，请把这条利益关系算进去。

**⚠️ ⑤ 单人主导、贡献者仅 2 人。** 关注度约 6,100 Star，但**贡献者徽章为 2、开放 Issue 为 0**。**热点话题 + 个人信息源**意味着**更新节奏与视角都高度依赖作者本人**，覆盖难免有盲区。

**⚠️ ⑥ 未 clone、未运行、未核验数据。** 以上内容全部来自 README、`awesome.md` 开头、`role/01-my-vision.md`、`wiki/entities/alexey-grigorev.md` 与文件/元数据；**我没有 clone、没有运行 `serve_wiki.py` 或 `analysis.ipynb`、没有抓取或核对任何 JD / 面试原始数据**，不保证链接有效、数据准确或结论成立。

## 什么时候会再看

- **准备 AI 工程岗面试**（尤其系统设计 / take-home / 行为面）时，直接查 `interview/` 的题库与 `interview/data/` 的逐家流程。
- 想**用数据（而非经验贴）理解"AI 工程师到底招什么"**时，下钻 `role/` 与 `job-market/data_structured/`。
- 想比较"**求职类资料**"的不同形态：**数据驱动的田野调研**（本篇）· **面试内幕翻译**（[SystemDesign](SystemDesign-系统设计面试内幕指南中译.md)）· **职业路线资源库**（[10-ai-careers-roadmap](10-ai-careers-roadmap-10条AI职业路线资源库.md)）· **本地求职工作流工具**（[jobflow-for-codex](jobflow-for-codex-面向Codex的本地求职工作流.md)）。
- 想研究"**用 LLM 给自己的一手研究生成 wiki 层、并在同一处标注作者立场**"这种写作取舍时（`wiki/` + `entities/alexey-grigorev.md`）。
- 想复盘"**没有许可证的调研型仓库**"该怎么用（本篇即一例：可直接读，但**再分发前须确认授权**）。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同为"AI 岗面试"的参考资料，但取法不同**：[SystemDesign：系统设计面试内幕指南（中文翻译）](SystemDesign-系统设计面试内幕指南中译.md)——那是**"系统设计面试"的方法/内幕译作**；本篇是**基于真实 JD 与面经的调研报告 + 题库**。可对照"**方法论**"与"**数据驱动调研**"。
- **同为"AI 职业 / 求职"资源**：[10-ai-careers-roadmap：10 条 AI 职业路线的免费资源库](10-ai-careers-roadmap-10条AI职业路线资源库.md)——那是**路线 + 资源清单**；本篇是**岗位画像 + 面试 + 学习路径**的调研。可对照"**清单式**"与"**研究式**"。
- **同类"求职工作流"工具**：[jobflow-for-codex：面向 Codex 的本地求职工作流](jobflow-for-codex-面向Codex的本地求职工作流.md)——那是**把求职流程做成面向编码 Agent 的本地工具**；本篇提供的是**先读懂市场再动手**的资料层，可"**先看本篇定方向，再用工具执行**"。
- **同为"研究型 / 一手实验"的调研仓库**：[agentic-rl-lab：用 PyTRIO 复现 LLM / Agent 强化学习算法的中文实验手册](agentic-rl-lab-复现LLMAgent的强化学习算法实验手册.md)——两篇都把**原始数据/可复现材料**当作可信度锚点，可对照"**求职调研**"与"**算法复现**"两种研究型仓库的组织方式。
- **同为"手册 / 指南"类（用于对照写作形态）**：[chinese-buy-us-stock-guide：中国人投资美股指南](chinese-buy-us-stock-guide-中国人投资美股指南.md)——可对照"**机构化整理的操作手册**"与"**个人化的数据调研**"在可信度标注上的差别。

## 参考来源

- 仓库主页与 README 全文（约 5.8 KB，核验日期 2026-11-24）：https://github.com/alexeygrigorev/ai-engineering-field-guide
- 作者立场与其自述（`wiki/entities/alexey-grigorev.md`）：https://raw.githubusercontent.com/alexeygrigorev/ai-engineering-field-guide/main/wiki/entities/alexey-grigorev.md
- 角色定义与复杂度阶梯（`role/01-my-vision.md`）：https://raw.githubusercontent.com/alexeygrigorev/ai-engineering-field-guide/main/role/01-my-vision.md
- 配套资源清单（`awesome.md`，约 34 KB）：https://raw.githubusercontent.com/alexeygrigorev/ai-engineering-field-guide/main/awesome.md
- 许可证：实测 `main` 分支 `LICENSE` / `LICENSE.md` / `LICENSE.txt` / `NOTICE` 均 404；shields.io `license` 显示 "not specified"（2026-11-24）
- 元数据（Star / Fork / Watcher / 创建与推送时间 / 默认分支 / Release 列表 / 完整文件清单）：ungh.cc `repos`、`releases`、`files` 接口，2026-11-24
- 徽章值（license / stars / forks / issues / contributors / languages·top / last-commit / created-at）：shields.io，2026-11-24
