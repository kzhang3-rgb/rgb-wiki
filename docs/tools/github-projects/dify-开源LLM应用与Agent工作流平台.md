# dify：开源 LLM 应用与 Agent 工作流平台

> 它把 **AI 工作流、RAG 管线、Agent、模型管理与可观测性**收进一个自托管工作台，主打"从原型到生产"；但许可证是**改版 Apache 2.0**——除非获授权，**不得用它运营多租户服务**，且**前端 LOGO 与版权信息不得移除**。

- 状态：草稿
- 最近核验：2026-11-27（阅读 `main` 分支 `README.md`（约 12,662 字符）、`LICENSE`（Dify Open Source License 全文）、文件清单（16,736 项，ungh 下界）与 Release 列表（30 条，达上限）；元数据取自 ungh.cc 与 shields.io。**未安装、未运行、未部署、未复现**）
- 适用范围：想自托管一套 LLM 应用开发平台（可视化工作流 + RAG + Agent）的团队或开发者。

## 核心结论

**项目自述（事实）**：

- README 自述："**Dify is an open-source LLM app development platform.**"，把 AI workflow、RAG pipeline、agent capabilities、model management 与 observability（含 **Opik、Langfuse、Arize Phoenix**）等组合在一起。
- 最低系统要求：**CPU ≥ 2 核、RAM ≥ 4 GiB**；用 **Docker Compose（v2.35.0 或更新）与 OpenSSL** 启动。
- 七大能力：**Workflow、Comprehensive model support、Prompt IDE、RAG Pipeline、Agent、LLMOps、Backend-as-a-Service**。
- Agent 自述为"**带沙箱**"：可运行命令、安装软件、处理文件；可从 **Dify Marketplace、MCP server 或自有 API** 接工具。
- 三种用法：**Dify Cloud（官方托管）、Self-hosting（社区版）、Dify Enterprise（自托管 + SSO / RBAC / SLA）**。

**我的判断（未经实测）**：

- 功能面很宽，但 README **只给能力清单，未给性能 / 并发 / 资源占用数据**，生产可用性未验证。
- 许可证是**改版 Apache 2.0**：**多租户需授权、前端须保留 LOGO / 版权**——做 SaaS 或多租户之前必须读 `LICENSE` 原文（见下）。
- Release 达 ungh **30 条上限，视为"至少 30"**；最新 **1.20.0（2026-11-18）**，迭代很快。
- **未验证**：自托管启动流程、模型接入、工作流与 Agent 的实际效果。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [langgenius/dify](https://github.com/langgenius/dify)（规范名与输入一致） |
| 描述（API） | Build Agentic workflows, RAG pipelines, with rich AI model and tool support on one collaborative workspace. |
| 许可证 | **Dify Open Source License**（改版 Apache 2.0 + 附加条件；shields 报 "not identifiable by github"） |
| 关注度 | **161,967 Star / 25,560 Fork / 846 关注**（ungh，2026-11-27） |
| 开放 Issue / 贡献者 | 614 / 457（shields） |
| 创建 / 最近推送 | 2023-04-12 创建 / 2026-11-27 推送 |
| 默认分支 / Release / 文件数 | **main** / 30 条（达上限，视为至少 30；最新 1.20.0，2026-11-18；最早 1.9.1，2025-09-29）/ 文件清单 16,736 项（ungh 下界） |
| 主语言 / 形态 / 官网 | 语言占比 57.1%（**未核实语言名**）/ 自托管 Web 平台（Docker Compose）+ 云版 / https://dify.ai |

**许可证附加条件（照 `LICENSE` 原文）**：

1. 可商用，但**多租户服务**未经书面授权**不得**用 Dify 源码运营（一个租户 = 一个 workspace）；使用前端时**不得移除或修改 Dify 控制台 / 应用中的 LOGO 与版权信息**（不涉及前端的使用不受此限）。
2. 作为贡献者须同意：生产者可自行把开源协议**收紧或放宽**；且贡献代码可被用于商业用途（含云业务）。
- 除上述外，其余权利与限制沿用 **Apache 2.0**；另有"交互设计受外观专利保护"与 **© 2025 LangGenius, Inc.**。

## 功能与形态

- **工作流**：在可视化画布上搭建与测试 AI 工作流。
- **模型支持**：接入数十家推理商与自托管方案，覆盖 GPT、Mistral、Llama3 及任何 **OpenAI API 兼容**模型。
- **Prompt IDE**：编写提示词、对比模型表现，并可给对话类应用加 TTS 等能力。
- **RAG Pipeline**：从文档引入到检索，**开箱支持 PDF、PPT 等常见格式的文本抽取**。
- **Agent**：带沙箱的自主 Agent，可自建、接 Marketplace 工具 / MCP server / 自有 API，作为聊天应用或工作流中的一步。
- **LLMOps**：按时间监控应用日志与性能，基于生产数据与标注持续改进。
- **BaaS**：所有能力都有对应 API，便于嵌入自有业务。
- 从文件清单可见工程规模很大：`api/`（Python 后端，含 `.ruff.toml`、Dockerfile）、`web/`（前端）、`docker/`，`.github/workflows/` 下**大量 CI**（api-tests、web-e2e、cli-e2e、db-migration-test、deploy-* 等），以及仓库内自带的 `.agents/skills/` 与 `.claude/skills/`、`AGENTS.md`、`Makefile`、`CONTRIBUTING.md`、`SECURITY.md`。

## 使用前需要注意

- **⚠️ 许可证是改版 Apache 2.0，有两个硬条件**：**多租户需授权**、**前端 LOGO / 版权不得移除**——商用 / SaaS 前务必读 `LICENSE`。
- **⚠️ 版本迭代极快**（最新 1.20.0）：自托管升级前要读官方升级指引，并**保留自己的 `.env`**（README 明确提示升级后要复核配置）。
- **⚠️ 启动有额外前置步骤**：除 Docker Compose v2.35.0+ 与 OpenSSL 外，还要**手动生成并写入 `DIFY_AGENT_LOCAL_SANDBOX_AUTH_TOKEN`**。
- **⚠️ README 只给最低资源**（2 核 / 4 GiB）：**实际生产资源需求未给**，别按最低配规划。
- **⚠️ Agent 沙箱会"跑命令、装软件、处理文件"**：自托管时需自行评估**隔离与安全边界**。
- **⚠️ 问题量不小**：开放 Issue 614、贡献者 457，遇到疑难不一定能及时得到响应。
- **⚠️ 本篇未做任何验证**：未安装、未运行、未部署，所有能力描述均为 README 自述。

## 什么时候会再看

- 要**自托管一套 LLM 应用 / 工作流 / RAG / Agent 平台**时。
- 对比 Dify 与 n8n、LangChain、AutoGPT 的**定位差异**时。
- 需要参考**"开源 + 云 + 企业版"三形态**与**"改版 Apache 2.0"授权写法**时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同为工作流自动化平台**：[n8n-公平代码的工作流自动化平台](n8n-公平代码的工作流自动化平台.md)——n8n 以集成与通用自动化见长（Sustainable Use License），Dify 把 **LLM / RAG / Agent 当一等公民**。
- **同为"让 LLM 自主完成任务"**：[AutoGPT-让AI自主完成任务的平台](AutoGPT-让AI自主完成任务的平台.md)——AutoGPT 偏"自主 Agent 平台"，Dify 更偏"可视化应用开发平台"。
- **底层框架对照**：[langchain-Agent工程平台](langchain-Agent工程平台.md)——LangChain 是**代码级 Agent 工程框架**，Dify 是**可视化平台**。

## 参考来源

- GitHub 仓库：https://github.com/langgenius/dify
- 原文：`README.md`（约 12,662 字符）、`LICENSE`（Dify Open Source License）
- 文件清单（16,736 项）与 Release（30 条，达上限）：ungh.cc，2026-11-27
- 元数据来源：ungh.cc 与 shields.io，2026-11-27 核验

以上信息核验于 2026-11-27：Star / 版本可能变化。仅阅读 `README.md`、`LICENSE`、文件清单与元数据；**未安装、未运行、未部署、未复现**。
