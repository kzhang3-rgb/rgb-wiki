# ossu/computer-science：免费自学计算机科学的完整课程路线

> OSSU（Open Source Society University）的**计算机科学课程路线索引仓库**：它把哈佛、MIT、普林斯顿、Coursera、edX 等处的在线课程，按"**计算机科学本科学位要求（除去通识部分）**"排成一条可自学的路线。三条先记住的事实：① 结构分 **Intro CS → Core CS → Advanced CS → Final Project** 四段，Core CS 为**必修**、Advanced CS 为**选修**、末尾以**同伴评审的最终项目**收口；② README 给出节奏参考——**约 2 年完成、每周约 20 小时**，并附一份 Google 表格估算完成日期；③ 根目录 `LICENSE` 是 **MIT**，但那**只覆盖这份索引与站点本身，仓库指向的第三方课程各有各的许可**。它**不是可运行软件，而是"课程索引 + 社区"**——本笔记**未 clone、未安装、未运行**（该仓库本就是文档与静态站点，无软件可运行）。

- 状态：草稿
- 最近核验：2026-11-27（阅读 `master` 分支 README 全文、38 项文件清单、ungh 元数据 JSON 与根目录 `LICENSE` 原文；对照 shields 同期徽章。**未 clone、未安装、未运行任何内容；未逐门打开 README 里的课程链接核验其当前可用性与收费状态**）
- 适用范围：想按"**计算机科学本科课程**"系统自学、需要一份**英文在线课程路线**的人；内容与社区以**英文**为主，课程大量托管在 **Coursera / edX / MIT OCW** 等第三方平台；适合希望"**有一条成体系的路径、并有人同行**"的自学者，而非只想随手找一门课看的人

## 核心结论

**事实：这是一个"课程索引 + 社区"项目，而不是软件仓库。** README 自述它是"**用在线材料构成的计算机科学完整教育**"（complete education in computer science using online materials），目的是给想要"**全面、均衡**"打底的人一条自学路线，并"**在世界范围的学习者社区支持下**"完成。仓库里**没有可运行的程序**：根目录主要是 `README.md`、`CONTRIBUTING.md`、`HELP.md`、`FAQ.md`、`CHANGELOG.md`、`CURRICULAR_GUIDELINES.md` 等文档，外加一套 Jekyll 站点文件（`_config.yml`、`_includes/`、`_layouts/`、`CNAME`）与 `coursepages/`、`extras/`、`images/` 目录——这也是 shields 把主语言记为 **HTML 100.0%** 的原因（它是站点，不是代码工程）。

**事实：课程结构是四段式，选课规则写得很明确。**
- **Intro CS**：试水计算机科学，看是否适合自己（首门为 MIT 的 *Introduction to Computer Science and Programming using Python*）。
- **Core CS**：对应本科前三年，**所有课程为必修**，细分 **Core programming / Core math / CS Tools / Core systems / Core theory / Core security / Core applications / Core ethics** 八块。
- **Advanced CS**：对应本科最后一年，**按兴趣选修**，细分 **Advanced programming / Advanced systems / Advanced theory / Advanced Information Security / Advanced math**；README 建议**选一个方向学透**（也可自定方向，Discord 社区可给反馈）。
- **Final Project**：在完成 Core CS 与相关 Advanced CS 后，**自己找一个真实问题做项目**，并由**全球同伴评审**；README 列出若干项目导向课程作为参考。

**事实：许可口径需要分层理解。** 根目录 `LICENSE` 是 **MIT**（原文 `The MIT License (MIT)` / `Copyright (c) 2015-2023 Open Source Society University`），**覆盖这份仓库内容与站点**。但 README 指向的课程来自哈佛 / MIT / 普林斯顿 / Stanford / Coursera / edX 等第三方，**各有各自的许可与收费政策**，MIT 并不适用于它们。README 另有一处**个别再分发内容**：Advanced programming 的 *Learn Prolog Now!* 书注明"由 Blackburn、Bos、Striegnitz 编纂，**按 CC 许可再分发**"（链接 `creativecommons.org/licenses/by-sa/4.0`，即 **CC BY-SA 4.0**）。原 README 还写着一条内容政策：若要公开自己的作业，只能分享**你有权分享**的文件，并遵守每门课开篇的行为准则。

**事实：社区入口是 Discord + GitHub Issues。** README 把 **Discord 服务器**（邀请链接 `discord.gg/wuytwK5s9h`）列为"**与其它 OSSU 学生交流的第一站**"，并邀请新成员自我介绍；课程变更 / 问题走 **GitHub Issues**；另有 **LinkedIn** 学校主页。README 同时警示：搜索时会遇到若干**第三方 / 已废弃 / 过时**的 OSSU 材料（如弃用的 firebase App、停更的 trello 看板、第三方 notion 模板），**建议只用官网 `cs.ossu.dev` 或本仓库**。

**我的判断（未经实测）**：这个项目最大的价值是"**它把'计算机科学该学什么'这件事给定死了**"——用 CS2013 课程准则作对标门槛，把散落各处的名校公开课串成一条有先修关系、有时长估算、有必修/选修之分的路线，并配一个成规模的 Discord 社区解决"自学没人陪"的问题。但它的**可靠性边界也很清楚**：它是一个**链接索引**，价值随外部课程的可访问性、收费策略与版本变化而衰减；README 自己都要用"生成式表格可能过期，请以官网/仓库为准"这类措辞来兜底。**判断它时不应看代码质量，而应看它的路线设计与社区活跃度。** 以上均来自 README 与元数据，**本笔记未 clone、未安装、未运行、未逐门核验课程**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [ossu/computer-science](https://github.com/ossu/computer-science) |
| 描述（API） | "🎓 Path to a free self-taught education in Computer Science!" |
| 许可证 | 根目录 **MIT License**（`LICENSE`，原文 "The MIT License (MIT)" / "Copyright (c) 2015-2023 Open Source Society University"）；**仅覆盖本仓库内容/站点**，指向的第三方课程各有各的许可；README 另注 *Learn Prolog Now!* 书按 **CC BY-SA 4.0** 再分发 |
| 主语言 | **HTML 100.0%**（shields `languages/top`，2026-11-27）——仓库实为 **Jekyll 静态站点**，非代码工程 |
| 关注度 | **211,599 Star / 26,162 Fork / 5,993 关注**（ungh，2026-11-27；shields 同期 **212k / 26k**）；**18 开放 Issue、贡献者 158 人**（shields，2026-11-27） |
| 创建 / 最近推送 | **2014-05-04 创建**；ungh `pushedAt` **2026-11-09**、`updatedAt` 2026-11-26；shields `last-commit` 徽章 **"november"**、`created-at` "may 2014" |
| 默认分支 / Release / 文件数 | 默认分支 **`master`**；ungh releases 接口返回空 → **0 Release**；**文件数 38**（ungh 清单，仅为下界）。tag 总数**未核实** |
| 根目录可见文件 | `README.md`、`LICENSE`、`CONTRIBUTING.md`、`HELP.md`、`FAQ.md`、`CHANGELOG.md`、`CURRICULAR_GUIDELINES.md`、`CNAME`、`_config.yml`、`.gitignore`；目录 `_includes/`、`_layouts/`、`coursepages/`（`intro-cs`/`intro-programming`/`spd`/`class-based`/`ostep`）、`extras/`（`courses.md`/`readings.md`/`other_curricula.md`/`puzzles-practice-plods.md`）、`images/`、`.github/` |

## 功能与形态

**它是"路线 + 索引"，不是课程本体。** 仓库提供的是**选课顺序、先修关系、时长/投入估算、必修与选修划分**，以及每门课对应的**第三方托管地址**与**Discord 讨论频道**；课程视频、作业、证书实际发生在 Coursera / edX / MIT OCW 等平台上。README 明确课程必须满足四条标准（**开放注册 · 定期开课 · 教学质量高 · 对标 CS2013 课程准则**），当没有课程满足时用**书**补位。

**课程结构（README 原文标题）：**

- **Prerequisites**：Core CS 假定已具备高中数学（代数 / 几何 / 预备微积分）；Advanced CS 假定已学完整个 Core CS；Advanced systems 还假定学过基础物理。
- **Intro CS**：首门 MIT *Introduction to Computer Science and Programming using Python*（14 周，6–10 小时/周）。
- **Core CS（必修）**：`Core programming`（Systematic Program Design、Programming Languages 等）· `Core math`（MIT 微积分 1A/1B/1C、Mathematics for Computer Science）· `CS Tools`（The Missing Semester of Your CS Education）· `Core systems`（Nand to Tetris I/II、OSTEP、Computer Networking）· `Core theory`（Stanford 算法设计 1/2）· `Core security`（Cybersecurity Fundamentals、Secure Coding、漏洞识别等）· `Core applications`（数据库、机器学习、计算机图形学、软件工程）· `Core ethics`（技术伦理、知识产权、数据隐私）。
- **Advanced CS（选修）**：`Advanced programming`（并行编程、编译原理、Haskell、Prolog、软件调试/测试）· `Advanced systems`（MIT Computation Structures 1/2/3）· `Advanced theory`（计算理论、计算几何、算法博弈论）· `Advanced Information Security`（Web 安全、安全治理、数字取证、安全软件开发的三个阶段）· `Advanced math`（线性代数本质/线性代数、数值方法、形式逻辑、概率）。
- **Final project**：示例选项含 Fullstack Open、Modern Robotics、Data Mining / Big Data / IoT / Cloud Computing / Data Science / Scala 函数式 / Unity 游戏开发等 specialization。

**节奏与成本（README 自述）：** 认真规划、**每周约 20 小时，约 2 年**可完成；可用一份 Google 表格（`Timeline` 表填开始日期与每周小时数、`Curriculum Data` 表填实际完成日期）估算完成时间——README **同时警示该表格可能滞后于路线**，请以官网或仓库为准。**成本**上，"全部或几乎全部材料可免费获取"，但**部分课程对作业/测验/项目评分收费**；Coursera 与 edX 均提供**助学金（financial aid）**。

**站点与协作：** 仓库带 Jekyll 站点配置与 `CNAME`，对应官网 **`cs.ossu.dev`**；协作走 `CONTRIBUTING.md` 与 GitHub Issues，答疑见 `HELP.md`（FAQ 与聊天室）；团队含创始人 **Eric Douglas**、技术维护 **Josh Hanson**、学术维护 **Waciuma Wanjohi** 及贡献者。README 还给出"**如何展示进度**"的建议：**Fork 本仓库，在自己完成的条目旁打 ✅**，充当个人看板。

## 使用前需要注意

- **⚠️ 它是"索引"，不是课程本体，可靠性命系于外部链接。** 仓库不托管课程视频/作业，价值随 Coursera / edX / MIT OCW 等平台的内容迁移、下架与收费变化而衰减。README 用 Google 表格估算时间时也提醒"**可能滞后**"——**引用或选课前，务必以官网 `cs.ossu.dev` 与本仓库当前版本为准**。
- **⚠️ MIT 只覆盖这份仓库，不覆盖它指向的课程。** 根 `LICENSE` 是 MIT（覆盖仓库内容与站点），但**仓库里的第三方课程与教材版权各归其主**；README 只提供 `extras/courses.md`、`extras/readings.md` 收录额外材料，并单独把 *Learn Prolog Now!* 书标为 **CC BY-SA 4.0** 再分发。**不要因为"仓库是 MIT"就认为其指向的课程可自由搬运或商用。**
- **⚠️ "免费"要分层看。** README 说"全部或几乎全部材料可免费获取"，但**部分课程的作业/测验/项目评分要收费**；需要证书/评分时先确认价格与助学金政策（Coursera、edX 均自称提供 financial aid）。
- **⚠️ 默认分支是 `master`（不是 `main`）。** clone 或拼链接时写 `main` 会拿不到内容。
- **⚠️ 有大量过时/第三方的同名材料，不要走错。** README 明确点名若干**已弃用或停更**的 OSSU 相关材料（firebase App、trello 看板、第三方 notion 模板），**建议只用官网或本仓库**。
- **⚠️ 关注度两源略有出入（均为量级参考）。** Star/Fork 采用 **ungh（211,599 / 26,162 / 5,993 关注）**，shields 同期为 **212k / 26k**；开放 Issue **18**、贡献者 **158**（shields）。精确值请直接打开仓库页面。
- **⚠️ 本笔记未 clone、未安装、未运行、未逐门核验课程。** 课程结构、时长、免费程度与链接可用性**均来自 README 自述与元数据**，我**没有打开任何课程链接、没有注册任何平台、没有按路线学习**，不保证相关课程的当前状态与 README 一致。

## 什么时候会再看

- 想按"**计算机科学本科课程**"成体系自学、需要一份**有先修关系与时长的英文在线课程路线**时——作为起点最合适，但每门课都要自己确认时效与收费。
- 想参考"**一份自学路线如何组织**"（四段式结构 + 必修/选修 + 先修 + 时长/投入 + 对标 CS2013 准则 + 最终项目）时。
- 想了解"**课程索引类项目如何用 Discord 社区把自学者聚起来**"（Discord + Issues + 进度看板 Fork 法）时。
- 想对照"**教材型 / 清单型 / 路线型**"三类免费学习资源的组织差异时（见"相关笔记"）。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同属"自学方法论 / 中文书稿"**：[the-craft-of-selfteaching：李笑来《自学是门手艺》书稿仓库](the-craft-of-selfteaching-自学是门手艺.md)——那是讲"**怎么自学**"的方法论书稿（CC-BY-NC-ND），本篇是"**学什么、按什么顺序学**"的课程路线；一个给方法，一个给路径，可配对使用。
- **同为"学习 / 职业路线清单"**：[10-ai-careers-roadmap：10 条 AI 职业路线资源库](10-ai-careers-roadmap-10条AI职业路线资源库.md)——那是**AI 与技术岗位**的职业路线清单（每行一页、强调"选一条别全学"），本篇是**计算机科学学位**的课程路线；可对照两类"路线"在组织方式与免费程度标注上的差异。
- **同为"成体系的开源教材 / 课程资源"（学科分工不同）**：[cs249r_book：ML Systems 开源教材四卷与配套工具](cs249r_book-ML-Systems开源教材四卷与配套工具.md) 与 [Foundations-of-LLMs：大模型基础教材](Foundations-of-LLMs-大模型基础教材.md)——那两篇是**具体的 ML / 大模型教材本体**（含 PDF 与配套代码），本篇是**通用 CS 课程的路标**；想先打计算机科学底子看本篇，想深入某门专业教材看那两篇。
- **同为"学习型知识库"但落点不同**：[JavaGuide](JavaGuide-Java面试与后端通用指南.md)——那是中文 Java / 后端面试知识库（按主题成册的 Markdown 文档）；本篇是计算机科学学位课程的自学路线图。

## 参考来源

- 仓库主页与 `README.md` 全文（`master` 分支，核验日期 2026-11-27）：https://github.com/ossu/computer-science
- 许可证原文：仓库根目录 `LICENSE`（1,102 字节，MIT，"Copyright (c) 2015-2023 Open Source Society University"）
- 课程结构、四段划分与免费/成本说明：README《Summary》《Curriculum》《Intro CS / Core CS / Advanced CS / Final project》（2026-11-27 所读版本）
- 个别再分发内容：README 脚注"(*) book by Blackburn, Bos, Striegnitz ... redistributed under CC license"（CC BY-SA 4.0）
- 元数据（Star / Fork / Watcher / 创建与推送时间 / 默认分支 / Release 列表 / 文件清单）：ungh 接口，2026-11-27
- 徽章值（license / stars / forks / issues / contributors / languages·top / last-commit / created-at）：shields.io，2026-11-27
- 官网入口（README 指向）：https://cs.ossu.dev

以上信息核验于 2026-11-27。**仅阅读 README 全文、38 项文件清单、ungh 元数据与根目录 `LICENSE` 原文**；**未 clone、未安装、未运行任何内容，未逐门打开或核验 README 中课程链接的可用性、收费与许可状态**。关注度数据来自 ungh 与 shields 两个第三方口径，两源略有出入，仅作量级参考；仓库许可证以 `LICENSE` 原文为准（MIT），但**不适用于其指向的第三方课程**。
