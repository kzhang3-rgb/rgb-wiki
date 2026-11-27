# open-webui：用户友好的本地 AI 界面

> 它是一个**可完全离线自托管的 AI 界面**：前端接 Ollama 本地模型或任何 OpenAI 兼容 API，还能通过 ACP 接 Agent；但许可证是自定的 **Open WebUI License**——**默认不得移除 / 替换 "Open WebUI" 品牌**，除非终端用户在 50 人以内等例外情形。

- 状态：草稿
- 最近核验：2026-11-27（阅读 `main` 分支 `README.md`（约 7,278 字符）、`LICENSE`（Open WebUI License 全文）、文件清单（5,423 项，ungh 下界）与 Release 列表（30 条，达上限）；元数据取自 ungh.cc 与 shields.io。**未安装、未运行、未部署、未复现**）
- 适用范围：想在本地 / 内网用浏览器统一接入本地与云模型的人；有隐私要求、想离线运行的人。

## 核心结论

**项目自述（事实）**：

- README 自述 Open WebUI 是"**a home for AI**"：一个可扩展、易用、**完全离线运行**的自托管平台。
- 连接方式：**通过 Ollama 接本地模型**、用 **OpenAI 兼容 API** 接本地与云模型、通过 **Agent Client Protocol (ACP)** 加 Agent。
- 安装三条路径：**Python**（uvx / pip，Python 3.12）、**Docker**（镜像 tag：`:main` / `:slim` / `:cuda` / `:ollama` / `:dev`）、**桌面应用**（open-webui/desktop）。
- 生态：**Open Terminal**（含企业版 Terminals）、**Knowledge Base Sync（oikb）**、**Open WebUI Computer**。
- 许可证：**Open WebUI License，要求保留 Open WebUI 品牌**。

**我的判断（未经实测）**：

- 定位是**前端 / 控制台**，**模型要自备**（Ollama 或 OpenAI 兼容服务）。
- 许可证是 **BSD-3 式条款 + 品牌附加限制**，**换皮 / 白标有硬约束**：除 ≤50 终端用户等例外外，不得移除 Open WebUI 品牌（见下）。
- Release 达 ungh **30 条上限，视为"至少 30"**；最新 **v0.13.5（2026-11-25）**，迭代快。
- **未验证**：部署、模型接入、Agent / ACP 的实际效果。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [open-webui/open-webui](https://github.com/open-webui/open-webui)（规范名与输入一致） |
| 描述（API） | User-friendly AI Interface (Supports Ollama, OpenAI API, ...) |
| 许可证 | **Open WebUI License**（BSD-3 式条款 + 品牌 / 标识附加限制；shields 报 "not identifiable by github"） |
| 关注度 | **159,608 Star / 23,159 Fork / 685 关注**（ungh，2026-11-27） |
| 开放 Issue / 贡献者 | 212 / 389（shields） |
| 创建 / 最近推送 | 2023-10-06 创建 / 2026-11-26 推送 |
| 默认分支 / Release / 文件数 | **main** / 30 条（达上限，视为至少 30；最新 v0.13.5，2026-11-25；最早 v0.8.10，2026-03-09）/ 文件清单 5,423 项（ungh 下界） |
| 主语言 / 形态 / 官网 | 语言占比 38.7%（**未核实语言名**）/ 自托管 Web 应用（Docker / pip / 桌面端）/ https://docs.openwebui.com |

**许可证要点（照 `LICENSE` 原文）**：

- Copyright (c) 2023- Open WebUI Inc. **[Created by Timothy Jaeryang Baek]**；主体是 **BSD 三条款式**（保留版权声明与免责声明、不得用其名背书）。
- **第 4 条为重要附加条件**：不得改动 / 移除 / 遮蔽 / 替换 **"Open WebUI" 品牌**（名称、logo 及任何区分软件与其界面的视觉 / 文字 / 符号标识）；例外为：(i) **滚动 30 天内终端用户不超过 50 人**的部署 / 分发；(ii) 获版权方**书面许可**；(iii) 已取得**明确允许改动的企业许可证**。其他情形下移除或改动品牌构成**实质性违约**。
- 早前许可覆盖的材料沿用原许可，见 `LICENSE_HISTORY`。

## 功能与形态

- 一个**可离线运行的自托管界面**，统一接本地与云模型，并可用 ACP 加 Agent；可扩展、易用。
- 部署形态多样：**Python（uvx / pip，Python 3.12）、Docker（多种镜像 tag，含 `:cuda`、`:ollama`）、原生桌面应用**。
- Docker 支持通过环境变量接远程 Ollama（`OLLAMA_BASE_URL`）、设 OpenAI key（`OPENAI_API_KEY`）、离线（`HF_HUB_OFFLINE=1`）、挂 GPU（`--gpus all`）。
- 默认端口：**pip 方式 8080、Docker 方式映射到 3000**（README）。
- 生态里有 **Open Terminal**（把 Open WebUI 变成完整 Agent harness 的动作层）、**oikb**（把文件夹 / 仓库 / 桶 / wiki 增量同步进知识库）、**Open WebUI Computer**（浏览器里的"电脑"）。
- 文件清单 5,423 项，工程体量较大。

## 使用前需要注意

- **⚠️ 许可证品牌条款是硬约束**：**换皮 / 白标前先读 `LICENSE`**——默认不得移除 / 替换 "Open WebUI" 品牌，仅 ≤50 终端用户、书面许可或企业许可证等例外适用。
- **⚠️ 它只管界面，模型要自备**：需自行提供 **Ollama** 或 **OpenAI 兼容**服务；README 未包含模型本体。
- **⚠️ 版本迭代快**（最新 v0.13.5）：升级前应读官方更新指引。
- **⚠️ 桌面端与企业能力在别的仓库**：桌面应用在 **open-webui/desktop**，企业相关能力在 **open-webui/terminals**——本篇只覆盖主仓库。
- **⚠️ 端口易混**：pip 方式默认 **8080**、Docker 方式示例映射到 **3000**（README）。
- **⚠️ 问题量不小**：开放 Issue 212、贡献者 389。
- **⚠️ 本篇未做任何验证**：未安装、未运行、未部署，所有能力描述均为 README 自述。

## 什么时候会再看

- 想在**本地 / 内网部署**一个统一接本地与云模型的 AI 界面时。
- 对比 open-webui 与 Chatbox、Cherry Studio、hob 等客户端的**定位与取舍**时。
- 需要参考 **"BSD 式许可 + 品牌限制"**这类授权写法时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同为桌面 / 本地 AI 客户端，形态不同**：[chatbox-桌面AI客户端社区版](chatbox-桌面AI客户端社区版.md)——Chatbox 是**桌面客户端**，open-webui 是**自托管 Web 平台**（浏览器访问、可多用户）。
- **同为多模型工作台**：[cherry-studio-多模型Agent与知识库的桌面工作台](cherry-studio-多模型Agent与知识库的桌面工作台.md)——Cherry Studio 是桌面端多模型工作台，可对照"桌面应用"与"自托管服务"。
- **同为在本地用开源模型**：[hob-在自己电脑上本地跑开源模型的桌面AI助手](hob-在自己电脑上本地跑开源模型的桌面AI助手.md)——hob 偏"桌面助手"，open-webui 偏"浏览器界面 + 服务端"。

## 参考来源

- GitHub 仓库：https://github.com/open-webui/open-webui
- 原文：`README.md`（约 7,278 字符）、`LICENSE`（Open WebUI License）
- 文件清单（5,423 项）与 Release（30 条，达上限）：ungh.cc，2026-11-27
- 元数据来源：ungh.cc 与 shields.io，2026-11-27 核验

以上信息核验于 2026-11-27：Star / 版本可能变化。仅阅读 `README.md`、`LICENSE`、文件清单与元数据；**未安装、未运行、未部署、未复现**。
