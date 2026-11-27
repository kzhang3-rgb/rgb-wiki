# generative-ai-for-beginners：微软出品的 21 课生成式 AI 入门课程

> 一套由 Microsoft Cloud Advocates 维护的免费课程：**21 课覆盖从 LLM 原理到 RAG、AI Agent、微调，"Learn" 课讲概念、"Build" 课给 Python 与 TypeScript 代码，并提供 50+ 语言翻译**。本笔记只读 README、文件清单与元数据，**未跑任何一课的代码、未复现**。

- 状态：草稿
- 最近核验：2026-11-27（阅读 `main` 分支 `README.md`（24,594 字符）、文件清单（11,071 项，ungh 下界）、许可信息（README 徽章与文件清单指向 `LICENSE`，MIT）、ungh.cc / shields.io 元数据；**未 clone、未运行任何一课代码、未申请任何模型 API、未复现**）
- 适用范围：想系统入门"如何构建生成式 AI 应用"的开发者；课程示例默认对接 Azure OpenAI / Microsoft Foundry / OpenAI API / Foundry Local，**需自备相应账号或 API**

## 核心结论

**项目自述（事实）**：

- 官方描述（API 原文）：**"21 Lessons, Get Started Building with Generative AI"**；README 自我标注为 **"Version 3"**，由 **Microsoft Cloud Advocates** 出品。
- 课程分两类：**"Learn" 课讲概念，"Build" 课讲概念并给代码示例（尽量同时提供 Python 与 TypeScript）**。
- 每课含：**短视频简介、README 正文、支持 Azure OpenAI 与 OpenAI API 的代码示例、延伸学习链接**。
- 运行代码可选四种模型来源：**Azure OpenAI Service、Microsoft Foundry Models、OpenAI API、Foundry Local（本地离线）**。
- 提供 **50+ 语言翻译**（README 顶部翻译表，含简体中文 `zh-CN`）；README 提示仓库因翻译体积大，建议用 **sparse checkout** 克隆。
- 许可为 **MIT**；另有独立的 .NET / Java / JavaScript 版课程（在其他仓库）。

**我的判断（未经实测）**：

- 这是一份**"读 + 动手"并重**的入门材料，价值在广度与多语言，而非深度；**每一课的实际质量与代码可运行性本笔记未验证**（未复现）。
- 课表把 **00 课（环境搭建）也算作一课**，与"21 课"的说法存在计数差异（见"使用前需要注意"），引用课数时需注明口径。
- 仓库有较多面向教学的治理动作（`.github/workflows` 含 markdown 校验、欢迎 issue/pr、stale 等），**说明维护自动化程度较高**；但 **0 Release**，内容以 `main` 分支滚动更新。
- 课程依赖的 **GitHub Models 已退役**（README 明示 2026 年 7 月底），**旧引用会失效**，需改用 Microsoft Foundry Models。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [microsoft/generative-ai-for-beginners](https://github.com/microsoft/generative-ai-for-beginners)（规范名与输入一致） |
| 描述（API） | 21 Lessons, Get Started Building with Generative AI |
| 许可证 | **MIT** |
| 关注度 | **124,318 Star / 67,052 Fork / 1,031 关注**（ungh，2026-11-27） |
| 开放 Issue / 贡献者 | 0 开放 Issue / 163 贡献者（shields.io，2026-11-27） |
| 创建 / 最近推送 | 2023-06-19 创建 / 2026-11-26 推送 |
| 默认分支 / Release / 文件数 | `main` / 0 Release（ungh 返回空数组）/ 文件清单 11,071 项（ungh 下界） |
| 形态 | 纯内容课程仓库（Markdown 课程 + 多语言翻译 + 图片）；无发布版本 |
| 语言 | 顶层语言占比 99.6%（shields.io，**未核实语言名**） |

## 功能与形态

README 称这是"**21 Lessons 教你开始构建生成式 AI 应用所需的一切**"，是可从任一课切入的课程；每课自带"Keep Learning"延伸资源段。

课表列出 **00（课程环境搭建）至 21 共 22 行**，主题依次覆盖：生成式 AI 与 LLM 介绍、模型对比与选型、负责任地使用生成式 AI、Prompt 工程基础与进阶、文本生成应用、对话应用、向量数据库搜索应用、图像生成应用、低代码应用、Function Calling 集成、AI 应用 UX 设计、安全、生成式 AI 应用生命周期（LLMOps）、RAG 与向量数据库、开源模型与 Hugging Face、AI Agent、微调 LLM、SLM（小语言模型）、Mistral 家族模型、Meta 家族模型。

**运行环境（README 自述）**：课程给出四类模型来源与对应课号（`aoai-assignment` 对 Azure OpenAI、`githubmodels` 对 Microsoft Foundry Models、`oai-assignment` 对 OpenAI API，以及 Foundry Local 的完全本地离线运行）；另有 **`00-course-setup` 专课**帮助搭建开发环境。

**多语言与体积**：README 顶部列出约 50+ 语言翻译入口（含简体中文 `zh-CN`、繁体 `zh-TW` / `zh-HK` / `zh-MO`），由 Azure Co-op Translator 维护。文件清单中 **`translations/` 3,821 项、`translated_images/` 6,930 项**——这也是"总文件数 11,071"的主要来源，仓库整体体积偏大，README 因此建议 sparse checkout。

**课外的关联资源**：README 末尾列出同一团队的其他课程（LangChain 系列、MCP/AI Agents/Edge AI for Beginners、ML/Data Science/AI for Beginners、Copilot 系列等），以及单独的 .NET / Java / JavaScript 版生成式 AI 课程仓库。

## 使用前需要注意

- **⚠️ "21 课"与课表行数的口径差异**：README 称 "21 lessons / 21 Lessons teaching..."，但课表实际列出 **00–21 共 22 行**（含第 00 课"环境搭建"）。**引用课数时请注明是否包含第 00 课**。
- **⚠️ 需自备模型账号或 API**：示例运行依赖 Azure OpenAI / Microsoft Foundry / OpenAI 或本地 Foundry Local；**本笔记未申请任何账号、未验证可用性与费用**。
- **⚠️ GitHub Models 已退役**：README 明示 **GitHub Models 于 2026 年 7 月底退役，改用 Microsoft Foundry Models**；若照旧教程引用 GitHub Models 会失效。
- **⚠️ 仓库体积大**：11,071 项多为翻译与图片，README 建议用 `git sparse-checkout`（排除 `translations`、`translated_images`）克隆，否则下载很重。
- **⚠️ 无发布版本**：**0 Release**，内容随 `main` 分支滚动更新，**无法用版本号锁定一份快照**。
- **⚠️ 语言占比只有百分比**：shields 未随附语言名，**语言名未核实**。
- **⚠️ 本笔记未做任何运行验证**：**未 clone、未运行任何一课代码、未复现**；课程结构、课表与依赖均来自 README 与文件清单。

## 什么时候会再看

- 需要一个**成体系、带代码、且有中文翻译**的生成式 AI 入门课程时。
- 想参考它"**每课 = 短视频 + README 正文 + 双语言代码 + 延伸资源**"的课程结构，用于自建教学材料时。
- 想比较"**入门课程**"与"**系统性教材**""**从零训练小模型**"三条学习路线时（见"相关笔记"）。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同为"大模型学习材料"，形态不同**：[Foundations-of-LLMs：大模型基础教材](Foundations-of-LLMs-大模型基础教材.md)——那边是一本**系统性中文教材**（偏理论贯通），本篇是**21 课带代码的动手课程**（偏广度与可跑示例）；可对照"读一本教材"与"跟一套课"。
- **同属"自学导向的计算机 / 编程学习资源"**：[computer-science：开源自学的计算机科学完整课程路线](computer-science-开源自学的计算机科学完整课程路线.md)——那边铺的是**计算机基础知识的自学路线**，本篇是**生成式 AI 应用开发的入门课**，可作为其"AI 应用"方向的专门补充。
- **都面向"从零理解并动手 LLM"，深度不同**：[minimind：从零训练 64M 小 LLM 的中文项目](minimind-从零训练64M小LLM的中文项目.md)——那边**从零训练一个小 LLM**（下沉到训练细节），本篇**覆盖应用层全流程但不深入训练**；可对照"造模型"与"用模型"。

## 参考来源

- GitHub 仓库：<https://github.com/microsoft/generative-ai-for-beginners>
- 原文：`README.md`（24,594 字符）
- 元数据来源：ungh.cc 与 shields.io，2026-11-27 核验

以上信息核验于 2026-11-27：Star / 课程内容可能变化。**未 clone、未运行任何一课代码、未申请任何模型 API、未复现**；课程结构、课表与依赖均以 README、文件清单与元数据为准。
