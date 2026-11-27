# JavaGuide：Java 面试与后端通用指南

> 它是中文圈最有名的 **Java / 后端面试知识库**：纯 Markdown 文档、按主题成册，覆盖 Java 基础到分布式、系统设计与高并发；但它是**文档型仓库而非代码工程**，**0 个 Release**，主要交付形式是网站 javaguide.cn 与仓库里的 md 文件。

- 状态：草稿
- 最近核验：2026-11-27（阅读 `main` 分支 `README.md`（约 19,992 字符）、文件清单（628 项，ungh 下界）与 Release 列表（0 条）；许可证由 shields 记为 Apache-2.0；元数据取自 ungh.cc 与 shields.io。**未安装、未运行、未逐篇阅读正文、未访问站外链接、未复现**）
- 适用范围：系统准备 Java 后端面试的人；想把后端知识点当索引快速定位的人。

## 核心结论

**项目自述（事实）**：

- README 自述覆盖：AI 应用开发面试指南、后端面试准备、**Java（基础 / 集合 / IO / 并发 / JVM / 新特性）**、计算机基础（操作系统 / 网络 / 数据结构 / 算法）、数据库（MySQL / Redis / MongoDB）、搜索引擎、开发工具（Maven / Gradle / Docker / Git）、系统设计、分布式、高性能、高可用。
- 推荐**在线阅读 javaguide.cn**；另有"面试突击版本" interview.javaguide.cn（只保留重点，附 PDF）。
- 关联项目：面向后端开发者的 **AI 应用开发指南 AIGuide**（`Snailclimb/AIGuide`）；付费专栏《Java 面试指北》《后端面试高频系统设计&场景题》。
- 转载须知：**转载须在文首注明出处**，否则作者会维权。

**我的判断（未经实测）**：

- 它是**文档型仓库（Markdown）**，不是可编译运行的代码工程；价值在**内容组织与覆盖面**，不在代码。
- META 的 `languages/top = 100.0%`，但 **未核实语言名**（shields 只给百分比、不给语言名）；从内容看，**主体是 Markdown 文档**。
- **0 个 Release**（ungh 返回空数组）——文档型仓库不靠 Release 分发，属正常。
- **未验证**：各篇内容的准确性、时效（新特性已一路列到 **Java 25**）与实际面试有效性。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [Snailclimb/JavaGuide](https://github.com/Snailclimb/JavaGuide)（规范名与输入一致） |
| 描述（API） | Java 面试 & 后端通用面试指南，覆盖计算机基础、数据库、分布式、高并发、系统设计与 AI 应用开发 |
| 许可证 | **Apache-2.0**（shields 取值） |
| 关注度 | **159,688 Star / 46,086 Fork / 4,451 关注**（ungh，2026-11-27） |
| 开放 Issue / 贡献者 | 21 / 415（shields） |
| 创建 / 最近推送 | 2018-05-07 创建 / 2026-10-25 推送 |
| 默认分支 / Release / 文件数 | **main** / **0 条**（ungh 返回空数组）/ 文件清单 628 项（ungh 下界） |
| 主语言 / 形态 / 官网 | 语言占比 100.0%（**未核实语言名**；主体为 Markdown 文档）/ 文档型仓库，主要交付为网站与 Markdown / https://javaguide.cn |

## 功能与形态

- 结构是"**目录 → 主题 → 单篇 md**"：README 本身就是一份大目录，逐条链接到 `docs/` 下各篇（例如 `docs/java/concurrent/java-thread-pool-summary.md`、`docs/database/mysql/mysql-index.md`）。
- 覆盖面：Java 基础与集合源码（ArrayList / HashMap / ConcurrentHashMap 等）、并发（锁 / CAS / JMM / 线程池 / AQS / CompletableFuture）、JVM（内存区域 / 垃圾回收 / 类加载），到操作系统、网络、数据库、分布式、高性能 / 高可用。
- **Java 新特性一路列到 Java 25**，另有"Java 学习路线"等面试准备类文章。
- 另设**独立的 AI 应用开发指南仓库 AIGuide**（LLM / Agent / RAG / MCP / Claude Code 等），与主站内容互补。
- 关注度极高（Star 约 16 万、Fork 约 4.6 万、关注 4,451），是典型的**高 Star 文档库**。

## 使用前需要注意

- **⚠️ 这是文档仓库，不是可运行代码**：不要期待克隆后能编译或跑测试，它的产物是 Markdown 与网站。
- **⚠️ 语言占比 100.0% 但未核实语言名**：shields 只给百分比，**别据此判断技术栈**；从内容看主体是 Markdown。
- **⚠️ 0 Release**：内容更新以提交体现，**没有版本号可参照**，难以锁定"某一版"。
- **⚠️ 内容为作者整理**：**准确性 / 时效需自行判断**，尤其 Java 版本、组件版本演进较快。
- **⚠️ 部分内容指向站外**：README 里含博客、付费专栏、公众号、在线站等链接，本篇**未访问其中任何外链**。
- **⚠️ 本篇未做任何验证**：未安装、未运行、**未逐篇阅读正文**，功能描述均为 README 自述。

## 什么时候会再看

- 需要某一后端主题（如 JMM、HashMap 源码、分布式事务、MySQL 索引）的**成体系中文材料**时。
- 给面试复习找一份**"目录式路线图"**时。
- 想参考**"把庞大知识库拆成目录 + 单篇 md"**的组织与维护方式时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同为中文 / 学习型知识库**：[computer-science-开源自学的计算机科学完整课程路线](computer-science-开源自学的计算机科学完整课程路线.md)——那是**英文计算机科学自学路线**，本篇是**中文 Java / 后端面试知识库**；可对照"课程路线"与"面试索引"两种组织。
- **另一处 Java 生态参照**：[java-sdk-MCP官方JavaSDK](java-sdk-MCP官方JavaSDK.md)——后者是一份 **Java 库（MCP SDK）的工程文档**，与"面试知识库"取向相反，可对照"库文档"与"学习文档"的差别。

## 参考来源

- GitHub 仓库：https://github.com/Snailclimb/JavaGuide
- 原文：`README.md`（约 19,992 字符）
- 文件清单（628 项）与 Release（0 条）：ungh.cc，2026-11-27
- 元数据来源：ungh.cc 与 shields.io，2026-11-27 核验

以上信息核验于 2026-11-27：Star / 版本可能变化。仅阅读 `README.md`、文件清单与元数据；**未安装、未运行、未逐篇阅读正文、未复现**。
