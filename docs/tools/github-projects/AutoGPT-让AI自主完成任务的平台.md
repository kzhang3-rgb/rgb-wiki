# AutoGPT：让 AI 自主完成任务的平台

> 一句话定位（README 自述）：**"AutoGPT is the vision of accessible AI for everyone, to use and to build on."**——现以 **"Your team of AI Experts"** 叙事，用**一组具名专家**（Otto / Maria / Max / Frankie）在一段对话里协作完成任务；有**托管平台（付费）与自托管**两条路径；本文仅记录其形态与许可边界，**未安装、未运行、未复现**。

- 状态：草稿
- 最近核验：2026-11-27（读完 `master` 分支 `README.md`（9,504 字符，187 行）、`LICENSE`（Polyform Shield + MIT 双许可）、`master` 文件清单（12,345 项，ungh 下界）；元数据取自 ungh.cc 与 shields.io。**未安装、未运行、未复现**）
- 适用范围：想用"**多名 AI 专家协作**"完成内容 / 销售 / 研究 / 例行工作的人或团队；可分**托管云（付费）**或**自托管**

## 核心结论

**项目自述（事实）**：

- **定位已转向"AI 专家团队"**：README 以 "Your team of AI Experts" 为核心，由 **Otto（Head of AI）** 协调，**Maria（SEO Content Manager）、Max（Account Executive）、Frankie（Executive Assistant）** 等专家分工；用户用自然语言交代任务。
- **两条使用路径**：**托管平台**（付费，内置模型访问、无需自备 API Key）与**自托管**（自备模型凭据、自管部署与更新）。
- **自托管最快方式**：Docker Hub 单容器镜像 `significantgravitas/autogpt`，`docker run …` 后浏览器打开 `localhost:3000`，再用 `autogpt-admin promote` 把自己设为管理员。
- **工作流可视化**：专家可调用**技能与工作流**，可视化构建器连接块与分支逻辑；有工作流市场。
- **API 与 MCP server**：可从自己的代码或 AI 编码 Agent 调用与构建工作流。
- **双许可**：`autogpt_platform/`（平台）为 **Polyform Shield**；`classic/` 及其余为 **MIT**。
- **AutoGPT Classic 仍在**：README 保留 Classic 版入口（`classic/`、Forge、agbenchmark）。

**我的判断（未经实测）**：

- 项目**已从"自主单 Agent"转向"托管 Agent 团队平台"**：README 的主视觉与叙述都围绕付费托管平台（agpt.co / platform.agpt.co），**自托管更像进阶选项**；引用"AutoGPT"时应区分"平台"与"Classic"。
- **"自主完成任务"的实际能力未验证**：README 的演示为**编辑加速后的真实运行片段**，且示例中团队只"准备待审内容、不发送 / 不发布"；本笔记未复现。
- **许可存在双轨**：想复用**平台代码**必须看 Polyform Shield 的**非竞争条款**，**不能当作通用开源**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [Significant-Gravitas/AutoGPT](https://github.com/Significant-Gravitas/AutoGPT)（规范名与输入一致） |
| 描述（API） | AutoGPT is the vision of accessible AI for everyone, to use and to build on. |
| 许可证 | 双许可（`LICENSE`）：`autogpt_platform/` 为 **Polyform Shield**；其余为 **MIT** |
| 关注度 | **188,204 Star / 45,830 Fork / 1,522 关注**（ungh，2026-11-27） |
| 开放 Issue / 贡献者 | 开放 Issue 332 / 贡献者 424（shields，2026-11-27） |
| 创建 / 最近推送 | 创建 2023-03-16 / 最近推送 2026-11-26（ungh） |
| 默认分支 / Release / 文件数 | 默认分支 `master` / Release 至少 30 条（达 ungh 上限；最新 `preview-seed-fixture`，2026-08-06）/ 文件 12,345（ungh 下界） |
| 形态 / 分发 | 托管平台（付费）+ 自托管（Docker 镜像 / 安装器）；另含 Classic、Forge、agbenchmark |
| 官网 / 文档 | <https://agpt.co>、<https://agpt.co/docs>、<https://platform.agpt.co> |

## 功能与形态

- **专家协作模型**：一段对话里让 Otto 协调专家、分派工作、回报进度；每个专家有可自定义的角色（指令 / 上下文 / 技能 / 连接的应用），并**可控制哪些账号可访问、设花费上限、看活动进度**。
- **自托管**：单容器镜像（Docker Hub `significantgravitas/autogpt`）一键起，或 Docker Compose 逐服务部署 / 源码开发；Linux / macOS / Windows 另有安装器。
- **托管 vs 自托管**（README 对照）：托管=平台管运维、内置模型访问、付费方案与用量；自托管=自管运维、自备模型凭据（或本地模型）、成本自负、数据跑在自己基础设施上。
- **可视化与集成**：可视化构建器、工作流市场、集成目录、API 与 MCP server。
- **仓库形态**：文件数 12,345（下界）；`autogpt_platform/` 为在开发中的平台源码，`classic/` 为原版 Agent / Forge / benchmark。

## 使用前需要注意

- **⚠️ 许可双轨，勿当通用开源**：`autogpt_platform/` 为 **Polyform Shield**——**可个人与内部商用，但不得作为竞争性托管服务出售**；其余（含 Classic）为 MIT。复用前先看 `LICENSE`。
- **⚠️ 主推的是付费托管平台**：README 顶部即"注册试用 / 定价"入口，**托管平台是付费服务**；自托管需自管运维、更新与模型凭据。
- **⚠️ 表面形象是"专家团队"，底层仍是 Agent 平台**：Otto / Maria / Max / Frankie 是可自定义角色的示例专家；**效果未验证**。
- **⚠️ 只读文档、未实测**：以上能力、命令与许可描述均来自 README 与 `LICENSE`，**我未安装、未运行、未复现**。
- **⚠️ Release tag 形态特殊**：最新 Release 名为 `preview-seed-fixture`（2026-08-06，非语义版本号），其余形如 `autogpt-platform-beta-v0.6.59`；**取版本时注意**。
- **⚠️ 自托管要求见官方指南**：单容器涉及 `--shm-size`、`ulimit nofile`、端口与备份 / 升级等，README 指向专门文档，**未逐条核验**。
- **⚠️ 数字按核验日为准**：Release 列表达 ungh 30 上限，视为"至少 30"。

## 什么时候会再看

- 想对照"**Agent 团队的托管平台**"（专家角色 + 卡控 + 计费）的形态时。
- 想自托管一套**可视化 Agent / 工作流平台**，评估 Docker 单容器与 Compose 两条路线时。
- 想厘清 **Polyform Shield 与 MIT 的边界**、确认哪些代码可复用 / 可商用 / 可竞争时。
- 想对照其它"**Agent / 工作流编排平台**"的定位差异时（见下）。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同为"Agent / 工作流平台"，编排取向不同**：[dify：开源 LLM 应用与 Agent 工作流平台](dify-开源LLM应用与Agent工作流平台.md)——那篇是**开源许可（修改版 Apache 2.0）**的 LLM 应用 / 工作流平台，本篇平台代码是**Polyform Shield**、主推付费托管；可对照许可与商业模型。
- **同为"自动化 / Agent 平台"，形态互补**：[n8n：公平代码的工作流自动化平台](n8n-公平代码的工作流自动化平台.md)——本篇以**专家团队 + 卡控**叙述，n8n 以**可视化节点画布**为核心；可对照"团队式"与"画布式"。
- **浏览器自动化能力的同源取向**：[browser-use：给 AI 用的浏览器自动化 Python 库](browser-use-给AI用的浏览器自动化Python库.md)——那篇是**浏览器自动化底层库**，本篇是**上层 Agent 平台**；可对照"底层能力"与"平台产品"。
- **同为"LLM / Agent 应用构建平台"但落点不同**：[langchain](langchain-Agent工程平台.md)——那是用统一接口把模型、工具与第三方集成串起来的**代码级 Agent 工程框架**（Python monorepo，另有 LangGraph / LangSmith 等兄弟产品）；本篇是主打"给定目标自主执行"、平台代码为 Polyform Shield 的**上层 Agent 平台**（专家团队 + 卡控）。

## 参考来源

- GitHub 仓库：<https://github.com/Significant-Gravitas/AutoGPT>
- 原文：`README.md`（9,504 字符）、`LICENSE`（Polyform Shield + MIT）
- 文件清单：`master` 分支 12,345 项（ungh 下界）
- 元数据来源：ungh.cc 与 shields.io，2026-11-27 核验

以上信息核验于 2026-11-27：Star / 版本可能变化。**未安装、未运行、未复现**。
