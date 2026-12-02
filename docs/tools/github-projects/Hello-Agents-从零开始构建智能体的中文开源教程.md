# Hello-Agents：从零开始构建智能体的中文开源教程

> Datawhale 的《从零开始构建智能体》——一本**系统性、重实践的中文 Agent 教程**：16 章分五部分，从"智能体是什么"讲到自研框架、MCP/A2A 协议、Agentic-RL 训练与毕业设计，教材与配套代码同仓库。**许可证是 CC BY-NC-SA 4.0（非商业 + 相同方式共享）**，不是常见的 MIT/Apache，用前先看清。

- 状态：草稿
- 最近核验：2026-11-24（阅读 `README.md` / `README_EN.md`、内容导航、`LICENSE.txt` 全文首段、仓库文件结构与元数据；**未 clone、未运行 `code/`、未通读章节正文**）
- 适用范围：具备基础 Python 能力、了解如何通过 API 调用 LLM 即可；教程侧重"应用与构建"，不需要深厚的算法或模型训练背景

## 核心结论

这是一本**把"从零构建 AI 原生智能体"做成开源教程**的项目。它明确把自己和另一派区分开：一边是 Dify / Coze / n8n 这类"**软件工程类 Agent**"（流程驱动的软件开发，LLM 当数据处理后端），另一边是"**AI 原生 Agent**"（真正以 AI 驱动）。本教程的目标是带读者深入并构建**后者**。

组织上很完整：**16 章分五部分**（概念与 LLM 基础 → 构建单智能体 → 高级扩展 → 综合案例 → 毕业设计），配**自研框架 HelloAgents**（基于 OpenAI 原生 API 从零搭），再加 **Extra-Chapter 社区精选**（14 篇：面试题、上下文工程补充、Dify 教程、Agent Skills 与 MCP 对比、GUI/Web Agent、写 Skill 最佳实践、Agent 自进化、后训练实战、Agent RL 环境等）、**视频课程**、**免费 PDF**（Release 发布）与**毕业设计共创**。

**记住它的许可，比记住它的内容更重要**：README 自述"本作品采用知识共享署名-非商业性使用-相同方式共享 4.0 国际许可协议（CC BY-NC-SA 4.0）"，`LICENSE.txt` 也确实是该协议全文。它与同类"开源教材/代码"常见的 MIT/Apache 不同——**不可商用，衍生作品需以相同许可共享**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [datawhalechina/Hello-Agents](https://github.com/datawhalechina/Hello-Agents) |
| 组织 | datawhalechina（Datawhale 社区） |
| 描述 | "📚 《从零开始构建智能体》—— 从零开始的智能体原理与实践教程" |
| 许可证 | **CC BY-NC-SA 4.0**（`LICENSE.txt` = "Attribution-NonCommercial-ShareAlike 4.0 International" 全文；README「开源协议」一节同述）。**非商业性使用 + 相同方式共享**；shields.io `license` 显示 `not identifiable by github`（CC 非 OSI 许可，机器不可识别，属正常） |
| 语言 | Python 68.9%（shields `languages/top`）；其余主要为 Markdown 教材 |
| 关注度 | **87,803 Star、10,964 Fork、240 关注、95 个开放 Issue、109 位贡献者**（ungh.cc 镜像 / shields.io，2026-11-24；shields 四舍五入为 88k Star / 11k Fork） |
| 维护状态 | **2025-09-07 创建**；`updatedAt` 2026-11-24、`pushedAt` 2026-11-13（ungh） |
| 默认分支 | `main` |
| 发行 | **3 个 Release**：`V1.0.0`（2025-11-03）、`V1.0.2`（2026-02-10）、`V1.0.3`（2026-07-17），主要用于发布 **PDF**（tag 总数未核实） |
| 仓库内容 | 约 **2,765 个文件**（ungh 镜像，**可能不完整，只作下界**）：`docs/`（教材正文 + 图片）、`code/`（配套代码，369 文件）、`Extra-Chapter/`（社区精选，128 文件）、`Co-creation-projects/`（毕业设计共创，约 1,997 文件）、`Additional-Chapter/`、`README.md` / `README_EN.md`、`LICENSE.txt` |
| 在线阅读 | 国外：https://datawhalechina.github.io/hello-agents/ ；国内加速：https://hello-agents.datawhale.cc |

## 内容结构（五部分 · 16 章，README 状态表均为 ✅）

- **第一部分 智能体与语言模型基础**（第 1–3 章）：智能体定义 / 类型 / 范式；从符号主义到 LLM 驱动的演进史；Transformer、提示、主流 LLM 及其局限。
- **第二部分 构建你的大语言模型智能体**（第 4–7 章）：手把手实现 **ReAct / Plan-and-Solve / Reflection**；低代码平台 **Coze / Dify / n8n**；主流框架 **AutoGen / AgentScope / LangGraph**；**从 0 构建自己的 Agent 框架**。
- **第三部分 高级知识扩展**（第 8–12 章）：记忆与检索（记忆系统 / RAG / 存储）；上下文工程；**智能体通信协议（MCP / A2A / ANP）**；**Agentic-RL（从 SFT 到 GRPO 的训练实战）**；性能评估。
- **第四部分 综合案例进阶**（第 13–15 章）：智能旅行助手（MCP + 多智能体协作）；自动化深度研究智能体（DeepResearch 复现）；构建**赛博小镇**（Agent 与游戏结合、模拟社会动态）。
- **第五部分 毕业设计及未来展望**（第 16 章）：构建自己的完整多智能体应用。

配套：自研框架 **HelloAgents**（<https://github.com/jjyaoao/helloagents>，基于 OpenAI 原生 API 从零搭）、**Extra-Chapter 社区精选 14 篇**、**视频课程**（陆续放出）、**免费 PDF**（作者说明为避免营销号加水印贩卖，PDF 预置了 Datawhale 水印）。

## 使用前需要注意

- ⚠️ **许可证是 CC BY-NC-SA 4.0，不是 MIT/Apache。** 意味着**不可用于商业用途**，且**衍生作品需以相同方式共享**。特别注意：**教材与配套代码在同一个仓库**，README 的"开源协议"一节只声明"本作品"用 CC BY-NC-SA——`code/` 目录里的代码是否另有条款、能否商用，**repo 内未见单独声明，需自行确认**，不要默认按宽松许可使用。
- ⚠️ **"教程稀缺"是项目自述，"8.7 万 Star"是热度，都不等于内容已验证。** Agent 领域迭代快，教程里引用的具体框架版本（LangGraph / AutoGen / Coze / Dify 等）与用法**以你实际拉到的版本为准**；章节状态表全为 ✅ 是**作者标记**，不代表每章都经社区独立校验。
- ⚠️ **本项目只读了 README 与目录，未 clone、未运行 `code/` 下任何示例、未通读任何一章正文**。上面的结构、章节内容、能力描述均来自 README 自述。
- ⚠️ **Fork 数偏高（约 1.1 万）**：在教程类仓库里，Fork 常对应"学习者复制留存/跟做"，与"参与共建"不是一回事；把 Star 与 Fork 一起看时注意这个口径（这是判断，不是事实）。
- ⚠️ **PDF 带水印**：作者明说是防"加水印后贩卖"，属可理解的防盗用措施，但如果你要二次分发，请遵守 CC BY-NC-SA 的署名与非商业条款。

## 什么时候会再看

- 想**系统学"从零构建 AI 原生智能体"**，而不是学 Dify / Coze / n8n 这类流程编排时——它的章节顺序（原理 → 单 Agent → 高级 → 案例 → 毕设）是一条完整的阶梯。
- 想找**某个具体主题的入口**时：MCP/A2A/ANP 协议在第 10 章、Agentic-RL 在第 11 章、DeepResearch 复现与赛博小镇在第 14–15 章，都在同一本里。
- 想参考**"一本开源教程如何工程化"**时：教材 + 配套 `code/` + 社区精选 + 视频课 + PDF + 毕业设计共创 + 引用 BibTeX，这套组织方式值得借鉴。
- 想对照**"驱动 Agent"与"训练 Agent"**两条线时：它第 11 章（Agentic-RL）与 [agentic-rl-lab](agentic-rl-lab-复现LLMAgent的强化学习算法实验手册.md) 是同一主题的"教材章"与"独立实验手册"。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同为 Datawhale 系，一个讲"驱动"、一个讲"训练"**：[agentic-rl-lab：复现 LLM / Agent 强化学习算法的中文实验手册](agentic-rl-lab-复现LLMAgent的强化学习算法实验手册.md)——那是**独立的 Agentic RL 实验仓库**（GRPO / DAPO / GSPO / Search-R1 / ReTool…，用 PyTRIO 降门槛），本篇第 11 章讲的是**同一主题的教材版本**（SFT → GRPO）。可对照"系统性教程里的一章"与"专项实验手册"。
- **同为 Datawhale 系的中文 Agent 教程，分工不同**：[NamiAgent：从零手写 Agent 的中文可运行教程](NamiAgent-从零手写Agent的中文可运行教程.md)——那篇聚焦"**从零手写一个 Agent**"（循环 / 工具 / 权限 / 记忆），本篇是**覆盖全生命周期的系统教程**（范式 → 框架 → 协议 → 训练 → 案例 → 毕设），并自带框架与社区精选。可对照"单点深耕"与"体系化"。
- **同为中文开源教材，学科不同**：[Foundations-of-LLMs：大模型基础教材](Foundations-of-LLMs-大模型基础教材.md)——那是**大模型原理**的中文教材（六章含微调、模型编辑、RAG），本篇是**智能体构建**的教程。想补"模型基础"看那本，想"动手搭 Agent"看这本。
- **同为"从零实现"的中文佳例，层次不同**：[LLMs-from-scratch：从零手写并训练一个 GPT 式 LLM 的官方配套代码仓库](LLMs-from-scratch-从零手写并训练一个GPT式LLM的官方配套代码仓库.md)——那本教"**从零写模型**"，本篇教"**从零构建用模型的 Agent**"；两本都在讲"亲手实现"，但一个在模型层、一个在应用层。
- **同为中文 Agent / 学习类体系化内容**：[minimind：从零训练 64M 小 LLM 的中文项目](minimind-从零训练64M小LLM的中文项目.md) 走"从零训练小模型"的全链路，本篇走"从零构建 Agent 应用"的全链路——可对照中文社区两条"从零"路线的组织方式。

- **同为中文开源 Agent 书稿，一为教程、一为全书**：[ai-agent-book：《深入理解 AI Agent》全书正文与配套实验的开源主仓库](ai-agent-book-深入理解AI-Agent开源书稿.md)——那是李博杰《深入理解 AI Agent》的正文 + 编译 PDF + 按章可跑代码（Apache-2.0），本篇是 Datawhale 的体系化教程（范式 → 框架 → 协议 → 训练 → 案例，CC BY-NC-SA 4.0）；可对照两本中文 Agent 书的组织方式与许可差异。
- **同为"中文 Agent 体系化内容"，面向不同阶段**：[ai-agent-handbook：阿里云的企业级 Agent 全生命周期实践手册](ai-agent-handbook-阿里云企业级Agent全生命周期实践手册.md)——那是**阿里云主导的"企业落地实践手册"**（架构 / 构建 / 运行 / 治理 / 调优 / 实践，含大量企业案例），面向**企业与架构师**、落点在**规模化 / 治理 / 组织**；本篇是 Datawhale 的**课程式教程**（从零构建 → 框架 → 协议 → 训练 → 案例），面向**学习者**。可对照"**怎么学会做 Agent**"与"**企业里怎么把 Agent 做成基础设施**"。
- **同为中文开源学习资料，主题分工不同**：[ai-guide：程序员鱼皮的 AI 资源大全与 Vibe Coding 零基础教程](ai-guide-程序员鱼皮的AI资源大全与Vibe-Coding教程.md)——本篇聚焦"**从零构建 Agent**"（范式 → 框架 → 协议 → 训练 → 案例）；那篇聚焦"**用 AI 编程做产品并变现**"（工具 → 实战 → 变现）。两套中文教程都以 **CC BY-NC-SA 4.0（禁商用）** 授权 Markdown 内容，可对照主题与许可写法的异同。

## 参考来源

- 项目仓库与 README：https://github.com/datawhalechina/Hello-Agents
- 英文说明：仓库 `README_EN.md`
- 许可证全文：https://github.com/datawhalechina/Hello-Agents/blob/main/LICENSE.txt（CC BY-NC-SA 4.0）
- 在线阅读：https://datawhalechina.github.io/hello-agents/ ；国内加速：https://hello-agents.datawhale.cc
- 自研框架：https://github.com/jjyaoao/helloagents
- PDF（Release）：https://github.com/datawhalechina/Hello-Agents/releases/latest
- 元数据（Star / Fork / 创建与推送时间 / 默认分支）与文件结构：ungh.cc 镜像 https://ungh.cc/repos/datawhalechina/Hello-Agents 、https://ungh.cc/repos/datawhalechina/Hello-Agents/files/main 与 shields.io 徽章

以上信息核验于 2026-11-24（元数据取自第三方镜像，会随时间漂移，只作量级参考）。**未 clone、未运行 `code/` 下任何示例、未通读章节正文、未核验 PDF 与 Release 内容。**
