# n8n：公平代码的工作流自动化平台

> 一句话定位（README 自述）：**"Fair-code platform to build and deploy AI agents and workflows"**——**可视化画布 + 自定义代码**、可**自托管或云**、原生 AI 能力；**许可非 OSI 标准**，为 Sustainable Use License + 企业许可，商用前需看限制；本文仅记录形态与许可边界，**未安装、未运行、未复现**。

- 状态：草稿
- 最近核验：2026-11-27（读完 `master` 分支 `README.md`（3,980 字符，74 行）、`LICENSE.md`（Sustainable Use License 全文）、`master` 文件清单（36,830 项，ungh 下界）；元数据取自 ungh.cc 与 shields.io。**未安装、未运行、未复现**）
- 适用范围：想用**可视化工作流 + 代码**做自动化、接 AI Agent 的个人与团队；可 Docker 自托管或使用官方云

## 核心结论

**项目自述（事实）**：

- **公平代码（fair-code）的工作流自动化平台**：可视化画布 + JavaScript / Python / npm 自定义代码，**自托管或云**，README 称可连 **1,500+ 集成**、有 **9,000+ 工作流模板**。
- **原生 AI 能力**：可用自己的数据 / 模型 / 工具搭建并运营 **AI 工作流与多步 Agent**，支持逻辑、工具调用、人工审批与可观测性；**模型可换、无锁定**（OpenAI / Anthropic / Google / 开源模型）。
- **从原型到生产**：面向企业提供**角色访问控制、审计追踪**与敏感数据支持。
- **许可为"公平代码"**：`Sustainable Use License` + `n8n Enterprise License`——**仅限自用 / 非商业 / 个人用途**，非商业可为他人免费分发；含 `.ee.` 的文件须持企业许可；**非 master 分支内容不授权**。
- **上手方式**：一条安装脚本（需 Docker）或 Docker 手动部署，编辑器默认在 `localhost:5678`。
- **命名由来**：n8n 读作 "n-eight-n"，意为 "nodemation"（node + automation，创始人 Jan Oberhauser 自述）。

**我的判断（未经实测）**：

- 它是**采用极广的自动化 / AI 工作流平台**（Star 超 21 万），但它**不是 OSI 意义上的开源软件**：README 与 `LICENSE.md` 明确限制"给他人做商业服务"，**商用 / 二次发行前必须逐条核对许可**。
- **API 描述与 README 的集成数不一致**：API `desc` 写 "400+ integrations"，README 正文写 **1,500+ integrations**（另有 9,000+ 模板）；引用数字时以 README 与核验日为准。
- **实际能力未验证**：集成数量、AI Agent 效果、企业特性均为自述，本笔记未安装复现。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [n8n-io/n8n](https://github.com/n8n-io/n8n)（规范名与输入一致） |
| 描述（API） | Fair-code workflow automation platform with native AI capabilities. Combine visual building with custom code, self-host or cloud, 400+ integrations. |
| 许可证 | 非 OSI 标准：**Sustainable Use License v1.0 + n8n Enterprise License**（`LICENSE.md`）；`.ee.` 文件与企业功能须企业许可；非 master 分支内容不授权 |
| 关注度 | **212,269 Star / 61,675 Fork / 1,201 关注**（ungh，2026-11-27） |
| 开放 Issue / 贡献者 | 开放 Issue 312 / 贡献者 434（shields，2026-11-27） |
| 创建 / 最近推送 | 创建 2019-06-22 / 最近推送 2026-11-26（ungh） |
| 默认分支 / Release / 文件数 | 默认分支 `master` / Release 至少 30 条（达 ungh 上限；最新含特殊 tag `stable`，2026-11-26）/ 文件 36,830（ungh 下界） |
| 形态 / 分发 | 自托管（Docker / npm）或官方云；可视化编辑器 |
| 官网 / 文档 | <https://n8n.io/>、<https://docs.n8n.io> |

## 功能与形态

- **可视化 + 代码**：节点式画布搭建多步流程，需要时插入 JavaScript / Python / npm 包做高级逻辑。
- **AI 与 Agent 优先**：可搭建多步 AI 工作流与 Agent，接自己的模型 / 数据 / 工具，具备可观测性与人工审批节点；文档含专门的 AI 与 LangChain 指南。
- **集成与模板的体量**：README 称 1,500+ 集成、9,000+ 模板（站点 <https://n8n.io/workflows>）。
- **部署**：官方推荐 Docker；快速脚本 `curl -fsSL https://get.n8n.io | sh`；或 `docker run … docker.n8n.io/n8nio/n8n`，编辑器在 `localhost:5678`。
- **仓库形态**：文件数 36,830（下界），含前后端、节点包、`.agents/review-rules/`（审阅规则）等大量源码，是典型大型 monorepo。

## 使用前需要注意

- **⚠️ 许可不是 OSI 开源**：`Sustainable Use License` 限制"仅自用 / 非商业 / 个人用途"与"非商业免费分发"，**不得移除许可声明**；商业使用 / 转售须**企业许可**。引用"开源"说法前请先读 `LICENSE.md`。
- **⚠️ `.ee.` 文件与目录单独受限**：文件名 / 目录名含 `.ee.` 的源码**不适用** Sustainable Use License，需持 `n8n Enterprise License`（`LICENSE_EE.md`）。
- **⚠️ 非 master 分支内容不授权**：`LICENSE.md` 首条即声明**非 master 分支的内容未授权**，直接取自其它分支的代码有许可风险。
- **⚠️ 描述与 README 的集成数不一致**：API `desc` 写 400+，README 写 1,500+（及 9,000+ 模板）；**数字口径不一致，引用需注明出处**。
- **⚠️ 只读文档、未实测**：以上均来自 README、`LICENSE.md` 与文件清单，**我未安装、未运行、未复现**。
- **⚠️ Release 用特殊 tag**：最新 Release 为 `stable`（2026-11-26），日常版本形如 `n8n@1.123.96`；**取版本时注意 tag 形态**。
- **⚠️ 自托管需自行负责运维与数据**：官方云为付费，自托管要自管部署、备份与安全。

## 什么时候会再看

- 需要一个**可视化 + 可写代码**的自动化平台，且要评估**自托管 / 商用许可成本**时。
- 想搭**多步 AI 工作流与 Agent**（含人工审批、工具调用、可观测性）时。
- 想对照其它"**工作流 / Agent 编排平台**"的形态与许可差异时（见下）。
- 想确认某个集成是否存在、或核对许可条款（`LICENSE.md` / `LICENSE_EE.md`）时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同为"可视化 AI 工作流 / Agent 平台"，许可不同**：[dify：开源 LLM 应用与 Agent 工作流平台](dify-开源LLM应用与Agent工作流平台.md)——本篇是**公平代码**（Sustainable Use License）、面向自动化集成，dify 是**修改版 Apache 2.0**、面向 LLM 应用编排；可对照"自动化优先"与"LLM 应用优先"及两者许可差异。
- **同为"让 AI 自主完成任务"的平台，偏重不同**：[AutoGPT：让 AI 自主完成任务的平台](AutoGPT-让AI自主完成任务的平台.md)——那篇以"专家团队 / Agent"为核心，本篇以**可视化工作流编排**为核心。
- **可作为自动化下游的内容工作台**：[Easel：开源 AI 社媒内容工作台](Easel-开源AI社媒内容工作台.md)——那篇是**垂直场景**（社媒内容）工作台，本篇是**通用自动化 / Agent 平台**；可对照"垂直应用"与"通用编排"。

## 参考来源

- GitHub 仓库：<https://github.com/n8n-io/n8n>
- 原文：`README.md`（3,980 字符）、`LICENSE.md`（Sustainable Use License 全文）
- 文件清单：`master` 分支 36,830 项（ungh 下界）
- 元数据来源：ungh.cc 与 shields.io，2026-11-27 核验

以上信息核验于 2026-11-27：Star / 版本可能变化。**未安装、未运行、未复现**。
