# graph-memory：给 Agent 的知识图谱记忆插件，用"摘要 + SPO 导航"接管上下文

> 记录一个同时面向 DeepSeek Harness（DSH）与 OpenClaw 的**知识图谱记忆插件**：它不删 DSH 事件日志，而是接管"模型可见的历史面"——保留最近 N 轮、把旧历史归档，并自动召回带原文出处的旧问答。先记住三个取舍：**描述称"压缩上下文 75%"、README 实测表称 T20 首请求 -80.69% / T01–T20 -68.84%，均属项目自述、未经我复现**；**"全部计量 token"只降 6.43%，真正的收益是首请求上下文，不是总账**；**仓库含 `pro/`、`dsh-pro/` 目录，README 称其为实验性 DSH Pro 插件、图谱工作台仍在计划中，是否含商业 / 闭源部分未核验**。本笔记未 clone、未安装、未运行、未复现任何功能。

- 状态：草稿
- 最近核验：2026-12-02（阅读 `main` 分支 `README.md`（10,200 字符 / 133 行）、文件清单（128 项，ungh 下界）、`LICENSE`、ungh.cc / shields.io 元数据；**未 clone、未安装、未运行、未复现任何 benchmark**）
- 适用范围：在用 **DeepSeek Harness（DSH）** 或 **OpenClaw**、想给长会话 / 跨会话加"知识图谱 + 记忆"的开发者；README 要求 **Node.js 22.13+**，DSH 侧无需 fork；存储为本地 SQLite

## 核心结论

**事实：**

- 描述（API 原文）：`Deepseek Harness、Openclaw知识图谱记忆插件。2026年4月受邀发布在清华大学讨论会。Knowledge Graph + Memory; Knowledge Graph Context Engine for OpenClaw — extracts structured triples from conversations, compresses context 75%...`（"受邀发布""压缩 75%"均为描述口径，**本笔记未核验**）。
- README 定位：`Bound the context. Keep the memory.`——"A native DeepSeek Harness memory plugin that keeps recent conversation turns, archives older history, and recalls exact source-backed knowledge when it matters."
- README 说它**接管"模型可见的历史面"但不删除 DSH 的事件日志**：默认保留最新 5 轮已完成用户回合、从后续请求中移除已完成的推理 / 工具轨迹，并自动召回相关的更早或跨会话的原文问答。
- 1.6 版"回合记忆导航"升级（README 表）：先为每个回合生成一条自包含摘要，再从同一句派生 SPO；**摘要 / SPO / 社群只做导航，原始问题与最终回答才是证据**；只排除仍在新窗口可见的来源；用本地 LPA 收窄候选、查询时 PPR 排序，只取匹配的问答；已完成回合保留"问题 + 最终回答"，更早前缀收拢成一个固定标记。
- README 称写入一个已完成回合**恰好一次辅助 LLM 调用**，社群检测与 PPR 都在本地；"没有硬编码的节点 / 边数量、语义方向闸门，也没有把非法输出修成可接受数据的 JSON 修复"。
- README 的"Measured first"表（真实 20 轮 GLM-5.2 运行）：T20 首请求 **56,998 → 11,008 token（-80.69%）**；T20 模型可见消息 **171 → 21（-87.72%）**；T01–T20 首请求上下文合计 **532,451 → 165,896（-68.84%）**；全部计量 token **2,487,776 → 2,327,728（-6.43%）**。脚注明确：候选含 166 个主 Agent 请求、20 次回合抽取、41 次 embedding 请求，基线条只有 77 个主请求，且 DSH 提交与非确定性工具循环不同，**因此不是同一时刻的严格 A/B**。
- README 称该 20 轮实验 **20/20 场景回合通过、20/20 结构化抽取成功、0 条被隔离、92 条 SPO 三元组、30 个社群、20 个摘要向量**；T11、T19、T20 自动召回了窗口外记忆，并带原始问题与最终回答。
- 能力清单（README 表）：上下文接管（可配置保留最新 N 个已完成回合，旧面用一个归档标记替代）；轻量抽取（只取用户问题与最终回答，严格结构化工具契约，不吞推理 / 工具转写）；查询优先召回（向量 Top-K，FTS5 兜底，精确原文问答随图谱命中一起返回）；持久记忆（本地 SQLite、稳定出处、跨会话 / 跨项目召回）；失败行为（非法抽取被隔离、前台对话继续、坏数据不修复不落库）；宿主支持（原生 DSH/Cordis 适配器 + 维护中的 OpenClaw Context Engine 适配器）。
- 工具：`gm_status` / `gm_search` / `gm_record` / `gm_stats` / `gm_maintain` / `gm_retry_extraction`；自动召回无需工具调用。抽取可走独立模型（`GRAPH_MEMORY_LLM_PROVIDER` / `GRAPH_MEMORY_LLM_MODEL`），可选 `GRAPH_MEMORY_LLM_REASONING_EFFORT` / `GRAPH_MEMORY_LLM_MAX_TOKENS`；SQLite 锁等待由 `GRAPH_MEMORY_DB_BUSY_TIMEOUT_MS`（默认 5000 ms）配置。
- 可选 embedding：支持 OpenAI 兼容端点；未配 embedding 时回落 FTS5，且不阻塞对话。
- 安装口径（README）：DSH 需 Node.js `22.13+`、无需 fork；**npm registry 当时仍提供旧版 `1.5.8`，README 要求先装固定 GitHub Release `#v1.6.0-beta.17`**，待 `npm view graph-memory version` 报 `1.6.0-beta.17` 或更新后再切 npm 安装。默认数据库 `$DSH_HOME/graph-memory/graph-memory.db`（通常 `~/.dsh/graph-memory/graph-memory.db`）。
- Graph Memory Pro（README）：仓库还含一个**实验性只读的 DSH Pro Lite Host + Client 插件**，后端为 Community SQLite；2D/3D 图谱工作台、分屏视图、拖拽入上下文仍属计划。
- 自述验证：`1.6.0-beta.17` 通过 **149/149 自动化测试**，含 DSH `0.2.0-rc.2` 官方 V4 校验器与真实 SQLite 写入竞争；GLM-5.2 20 轮数据来自 2026-09-09 的导航升级运行，该兼容性补丁**没有重跑这次付费实验**。
- 许可：**MIT**（`LICENSE`，`Copyright (c) 2026 adoresever`）。

**判断（未经实测）：**

- **它的核心设计是"导航层 ≠ 证据层"。** 摘要 / SPO / 社群只负责把模型带到位置，真正回收的是原始问题与最终回答——这比"用图谱节点当事实载荷"更保守，也更容易核对。值得记的是这种"先导航、后取证"的结构。
- **"压缩 75%"不要当成总 token 省 75%。** README 自己的表里"全部计量 token"只降 6.43%；收益集中在**首请求上下文**（-80.69%）与**模型可见消息数**（-87.72%）。每回合还要付一次辅助 LLM 调用、外加 embedding 请求，属于"用额外调用换上下文窗口占用"的取舍。
- **README 自己承认基线不是严格 A/B。** 两侧请求数、提交、工具循环都不同；因此表里的百分比应看作"工程负载下的方向性数据"，不是可复现的基准分数。
- **`pro/`、`dsh-pro/` 的定位需要单独核查。** README 只把它们描述为"实验性只读 DSH Pro Lite 插件"，图谱工作台仍在计划中；根 `LICENSE` 是 MIT，但本笔记**未逐个核验这些目录内文件的许可头**，不能断言"全部开源"或"存在商业版"，只能说"目前未见独立商业许可声明"。
- **成熟度：有实质迭代，但仍在 beta。** 2026-03-10 创建、6 位贡献者、17 个开放 Issue；最新 tag 仍是 beta，且 ungh 与 README 的版本口径不一致（见下）。
- **可信度：** 未 clone、未安装、未运行；功能与结构除 README 明确表述外为文件清单推断。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [adoresever/graph-memory](https://github.com/adoresever/graph-memory) |
| 描述（API） | `Deepseek Harness、Openclaw知识图谱记忆插件。2026年4月受邀发布在清华大学讨论会。Knowledge Graph + Memory; Knowledge Graph Context Engine for OpenClaw — extracts structured triples from conversations, compresses context 75%...` |
| 许可证 | **MIT**（`LICENSE`，`Copyright (c) 2026 adoresever`） |
| 主语言 | **TypeScript 94.3%**（shields.io `languages/top`，2026-12-02） |
| 技术栈 | TypeScript；DSH/Cordis 原生插件 + OpenClaw Context Engine 适配器；本地 SQLite（FTS5，可选向量 Top-K + OpenAI 兼容 embedding 端点） |
| 关注度 | **681 Star / 98 Fork / 5 关注**（ungh.cc，2026-12-02）；shields 报 682 / 98 / 5 |
| 开放 Issue / 贡献者 | **17 开放 Issue**、**6 贡献者**（shields.io，2026-12-02） |
| 维护状态 | **2026-03-10 创建**；`pushedAt` 2026-10-01（ungh）；last-commit 徽章 "october" |
| 默认分支 | `main` |
| 发行版 | **2 Release**（ungh 最新 `v1.6.0-beta.16`，2026-09-09）；**README 已引用更新的 `1.6.0-beta.17`**，两处口径不一致 |
| 体积 | **128 文件**（ungh 文件清单，属下界）；顶层 dist:27、test:24、src:21、docs:19、benchmarks:8、pro:7、dsh-pro:5 及若干根文件 |

## 功能与形态

- **上下文接管（Context takeover）**：保留最新 N 个已完成回合，更早的模型可见面收拢为一个归档标记；DSH 事件日志本身不删。
- **轻量抽取**：每个已完成回合只取"用户问题 + 最终回答"，用一次辅助 LLM 调用生成自包含摘要，再派生 SPO；推理 / 工具转写不进入抽取。
- **图谱导航 + 原文取证**：`TASK` / `SKILL` / `EVENT` 节点只做导航，召回时把原始问题与最终回答一起带回。
- **查询优先召回**：向量 Top-K 为主、FTS5 兜底；可选 OpenAI 兼容 embedding，未配置时退化到 FTS5 且不阻塞对话。
- **本地持久记忆**：SQLite 存储（默认 `~/.dsh/graph-memory/graph-memory.db`），支持跨会话 / 跨项目召回；坏抽取隔离，不修复不落库。
- **DSH 工具面**：`gm_status` / `gm_search` / `gm_record` / `gm_stats` / `gm_maintain` / `gm_retry_extraction`；自动召回无需工具调用。
- **双宿主**：原生 DSH/Cordis 适配器 + OpenClaw Context Engine 槽位适配器。
- **Graph Memory Pro（实验性）**：`pro/`、`dsh-pro/` 下的只读 DSH Pro Lite Host + Client 插件；2D/3D 工作台、分屏、拖拽入上下文仍是计划。

## 使用前需要注意

- **⚠️ "压缩 75%" / -80.69% / -68.84% 是项目自述、未经我复现**：数字来自作者自述的 GLM-5.2 20 轮运行，README 同时承认基线不是严格 A/B；不要把百分比当成可直接套用的省 token 结论。
- **⚠️ 总 token 只降 6.43%，收益不是"全局减半"**：每回合要付一次辅助 LLM 调用，另加 embedding 请求；真正省的是**首请求上下文**与模型可见消息数。按"总账"评估会失望。
- **⚠️ 仍是 beta，且版本口径不一致**：ungh Release 列表最新为 `v1.6.0-beta.16`（2026-09-09），README 已引用 `1.6.0-beta.17`；npm registry 当时仍是旧版 `1.5.8`，README 要求先装固定 GitHub Release。**版本错装会直接影响 DSH 兼容性判断**。
- **⚠️ `pro/`、`dsh-pro/` 目录需单独核查**：README 称其为"实验性只读 DSH Pro Lite 插件"、工作台仍属计划；根许可是 MIT，但**本笔记未逐个核验这些目录内文件是否全部开源、是否存在商业 / 闭源部分**，依赖前应自行确认。
- **⚠️ 抽取会把会话内容发往模型 / 嵌入端点**：记忆本体在本地 SQLite，但抽取要一次辅助 LLM 调用，可选 embedding 也会把内容发往所配的 OpenAI 兼容端点；**数据流向取决于你配了哪个 provider**。
- **⚠️ 召回受 Top-K 限制**：README 明确宽泛的多主题查询可能需要更大 Top-K 或拆成多个问题；它不是"任意跨度全量回忆"。
- **⚠️ 未 clone、未安装、未运行、未复现 benchmark**：149/149 测试与 20 轮数据均为 README 自述；"已整理"不等于"已验证"。
- **⚠️ 关注度尚可但仍是小团队项目**：681 Star / 98 Fork，但只有 6 位贡献者、17 个开放 Issue、最新 tag 仍 beta；README 中的徽章 / 相对图片链接已改写为纯文本或 https 绝对链接。

## 什么时候会再看

- 想给 DSH / OpenClaw 加"长会话上下文接管 + 跨会话记忆"时，对照它"摘要 + SPO 导航 + 原文取证"的取舍。
- 想研究"为什么首请求上下文能降 80%、但总 token 只降 6%"这类计量差异时。
- 想评估一个"beta 阶段 + pro 目录 + 版本口径不一致"的项目该不该接入时。
- 想对照不同 Agent 记忆路线的存储与召回策略（本地 SQLite / 向量 / 图谱）时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **跨会话持久记忆插件（编码 Agent 侧）**：[claude-mem：给编码 Agent 跨会话持久记忆的插件](claude-mem-给Agent跨会话持久记忆的插件.md)——那篇用 observer Agent 把会话压成"观察"、分层索引按需拉取；本篇用回合摘要 + SPO 图谱导航、原文取证。可对照"观察流"与"知识图谱"两种记忆形态。
- **跨厂商长期记忆与交接**：[ai-memory：跨厂商编码 Agent 的长期记忆服务器](ai-memory-跨厂商编码Agent的长期记忆服务器.md)——那篇把记忆做成 git 支撑的 Markdown wiki + 单二进制；本篇是本地 SQLite + 向量 / FTS5 的插件。可对照"可读文本"与"结构化检索"。
- **Agent 自身连续记忆**：[mnemos-mcp：让 AI 拥有"自己"长期记忆的 MCP 服务器](mnemos-mcp-让AI拥有自己长期记忆的MCP服务器.md)——那篇记"Agent 自己"、记忆会衰减与再巩固；本篇记"会话事实 + 问答出处"。可对照两种记忆对象。
- **宿主框架**：[deepseek-harness：DeepSeek 开源的 Agent 框架](deepseek-harness-DeepSeek开源Agent框架.md)——本篇是它的原生第三方记忆插件；宿主仍处 developer preview，插件需按版本适配。

## 参考来源

- GitHub 仓库：<https://github.com/adoresever/graph-memory>
- README / 许可：<https://github.com/adoresever/graph-memory/blob/main/README.md>、<https://github.com/adoresever/graph-memory/blob/main/LICENSE>
- 元数据来源：ungh.cc（`repos` / `releases` / `files`）与 shields.io 徽章，均于 2026-12-02 核验

以上信息核验于 2026-12-02：均按 `main` 分支 `README.md`、128 项文件清单与 `LICENSE`、ungh.cc / shields.io 元数据整理。**未 clone、未安装、未运行**；功能描述除 README 明确表述外为文件清单推断，未独立验证；benchmark 数字均引自 README，未复现。
