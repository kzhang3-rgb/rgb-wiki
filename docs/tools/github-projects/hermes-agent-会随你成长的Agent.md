# hermes-agent：会随你成长的 Agent

> 一句话定位（README 自述）：**"The self-improving AI agent built by Nous Research"**——**"会随你成长"**指它带**内置学习循环**（从经验造技能、用中自改、跨会话检索与用户建模）；可跑在 5 美元 VPS / GPU 集群 / 无服务器，并经 Telegram 等渠道远程对话；本文仅记录其形态与边界，**未安装、未运行、未复现**。

- 状态：草稿
- 最近核验：2026-11-27（分段读完 `main` 分支 `README.md`（17,392 字符，244 行）、`main` 文件清单（27,801 项，ungh 下界）、README 内标注的 MIT 许可；元数据取自 ungh.cc 与 shields.io。**未安装、未运行、未复现**）
- 适用范围：想在**自己机器 / 云主机**上跑一个可接多渠道、带记忆与技能的个人 AI Agent 的人；Linux / macOS / WSL2 / Windows（原生）/ Android-Termux

## 核心结论

**项目自述（事实）**：

- **自我改进的 Agent**：README 称其为 "the only agent with a built-in learning loop"——**从经验创建技能、用中自改、提示自己沉淀知识、检索自己的历史对话、跨会话建立对你的建模**。
- **模型自由**：可用 Nous Portal、OpenRouter、OpenAI、自建端点等，`hermes model` 切换，README 称**无代码改动、无锁定**。
- **多渠道 + TUI**：一个 gateway 进程同时接 **Telegram / Discord / Slack / WhatsApp / Signal / CLI / Email**，具**语音备忘录转写**与跨平台会话连续性；终端为完整 TUI。
- **随处可跑**：内置六种终端后端——local / Docker / SSH / Modal / Daytona / Vercel Sandbox（另有 Singularity / Apptainer 等插件后端），Daytona、Modal 支持**空闲休眠、按需唤醒**的无服务器持久化。
- **定时自动化与子代理**：内置 cron 调度器可向任意平台投递；可派生隔离子代理并行工作，或用 Python 脚本经 RPC 调工具以压缩多步流程。
- **研究取向**：支持**批量轨迹生成与轨迹压缩**，用于训练下一代工具调用模型。
- **许可 MIT**（README 写作 "MIT"，并提供 `LICENSE`）。

**我的判断（未经实测）**：

- 与"编码助手"不同，它更像"**个人常驻 Agent / 助理平台**"：卖点是**学习循环 + 多渠道 + 随处部署**的组合；这些能力**均为 README 自述，未验证**。
- **"self-improving / 自我改进"的实际效果难以证伪**，需长期使用自评；本笔记未复现。
- **跨会话记忆与用户建模涉及隐私**：README 提到 Honcho 做用户建模、FTS5 会话检索；数据放在自己机器，但**会流经你选定的模型提供方**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [NousResearch/hermes-agent](https://github.com/NousResearch/hermes-agent)（规范名与输入一致） |
| 描述（API） | The agent that grows with you |
| 许可证 | MIT（README 与徽章均标 MIT） |
| 关注度 | **266,264 Star / 60,401 Fork / 1,020 关注**（ungh，2026-11-27） |
| 开放 Issue / 贡献者 | 开放 Issue 约 20k / 贡献者 403（shields，2026-11-27） |
| 创建 / 最近推送 | 创建 2025-07-22 / 最近推送 2026-11-26（ungh） |
| 默认分支 / Release / 文件数 | 默认分支 `main` / Release 至少 30 条（达 ungh 上限；最新为 canary 频道 `canary.20261125T064800Z-v0.23.4`，2026-11-25）/ 文件 27,801（ungh 下界） |
| 形态 / 分发 | CLI / TUI + 网关服务 + 桌面端；shell 安装脚本、MSIX / App Installer、Android-Termux APT 仓库 |
| 官网 / 文档 | <https://hermes-agent.nousresearch.com/>、<https://hermes-agent.nousresearch.com/docs/> |

## 功能与形态

- **CLI 与网关双入口**：`hermes` 起 TUI；`hermes gateway setup` 与 `hermes gateway start` 起网关后在 Telegram / Discord / Slack / WhatsApp / Signal / Email 对话，两者共享大量斜杠命令（`/new`、`/model`、`/personality`、`/compress`、`/skills` 等）。
- **安装**：Linux / macOS / WSL2 用 `curl … install.sh | bash`；Windows 原生用 `iex (irm … install.ps1)`；Android / Termux 用签名 APT 仓库（分 `stable` 与 `canary` 频道）。安装器委托 Python 3.14、Node.js、pnpm、ripgrep、FFmpeg 等，并捆绑 Astral 的 `uv` 管理 Python 环境。
- **Nous Portal**（可选）：一个订阅覆盖"模型 + 工具网关"（web 搜索、图像生成 FAL、TTS OpenAI、云浏览器 Browser Use），`hermes setup --portal` 一键登录；也可逐工具自带 key。
- **迁移其它 Agent**：可从 **OpenClaw / Claude Code / Codex CLI / Cursor** 导入设置、记忆、技能（OpenClaw 可含 API key），有 `hermes import-agent` 与 `--dry-run` 预览。
- **文档结构**：仓库文件清单里含大量 `.github/workflows/`（桌面打包、canary、e2e、安装 e2e 等）与 `website/docs/`，显示**桌面端、Termux、CI 安装测试**都是重点。

## 使用前需要注意

- **⚠️ 只读文档、未实测**：以上命令、渠道、后端清单均来自 README，**我未安装、未运行、未复现**，未逐一验证。
- **⚠️ 开放 Issue 口径为"约 20k"**（shields `issues open` 给的是 "20k"），而贡献者 403、推送频繁，属**跑得快、问题池深**的项目，遇问题建议先检索既有 Issue。
- **⚠️ 文件数极大（27,801 为下界）**：仓库体积大，克隆 / 检索成本高。
- **⚠️ 遥测 / 隐私未在 README 给出集中说明**：记忆、用户建模、会话检索是本项目核心，但 README 未集中说明"发什么数据"；敏感场景请读官方 security / privacy 文档，**这一点本笔记未核实**。
- **⚠️ 发布含 canary 频道**：最新 Release 是 `canary.*` 预发布标签，**稳定频道 tag 与 canary 不同**，取版本时注意区分。
- **⚠️ 原生 Windows 有杀软误报**：README 专设一节说明捆绑的 `uv.exe` 可能被杀软（Bitdefender / Defender）误判，并给出白名单与校验步骤，属需自行甄别的事项。
- **⚠️ 数字按核验日为准**：Release 列表达 ungh 30 上限，视为"至少 30"。

## 什么时候会再看

- 想对比"**自我改进 / 学习循环**"这类 Agent 卖点的具体机制（技能自动创建、会话检索、用户建模）时。
- 想参考"**一个 gateway 接多渠道 + 随处部署**"的架构，或 `hermes import-agent` 的跨 Agent 迁移设计时。
- 想研究"**空闲休眠 / 按需唤醒**"的无服务器 Agent 运行时（Modal / Daytona 后端）时。
- 想对照其它自托管个人助手 / 桌面 Agent 的形态时（见下）。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同为自托管个人 AI 助手**：[openclaw：自托管个人 AI 助手](openclaw-自托管个人AI助手.md)——本篇还内置**从 OpenClaw 等导入设置 / 记忆 / 技能**的迁移；可对照"**会学习的助手**"与"**网关式助手**"。
- **同为桌面 / 个人 AI Agent，端形态不同**：[pinvou-agent：面向工作、设计与代码的开源桌面 AI Agent 工作台](pinvou-agent-开源桌面AI-Agent.md)——本篇以**服务 / 多渠道**为中心，那篇是**桌面工作台**；可对照"服务式"与"桌面式"。
- **同属"把现有资源跑成一组 Agent"**：[dontbemichael：用现有订阅跑一屋子 Agent 的本地多 Agent 框架](dontbemichael-用现有订阅跑一屋子Agent的本地多Agent框架.md)——那篇是本地"AI 小办公室"，本篇是**单个自改进助手 + 子代理**；可对照"多会员"与"单助手"。
- **同为“Agent 被别的产品调用”的形态**：[OpenAmika：MekaHime 的开源 AI 伴侣与 Live2D 实时语音陪伴](OpenAmika-MekaHime的开源AI伴侣与Live2D实时语音陪伴.md) —— OpenAmika 把 Hermes Agent 作为可选 helper 之一：独立程序、不内嵌，由 `launch.py` 可选自启、经本机 HTTP 8642 与 MCP bridge（ask / status / answer / stop）被角色语音伴侣调用，审批与引用校验后才指派任务。可对照“自托管 Agent 本体”与“把 Agent 当受控工具接入的产品”。

- **可选的「共享记忆脑」外挂之一**：[gbrain：给 AI Agent 的共享 Markdown 记忆脑](gbrain-给AI-Agent的共享Markdown记忆脑.md)——Garry Tan 的「Garry's Opinionated OpenClaw/Hermes Agent Brain」，给 Hermes 等 Agent 提供共享、带引用的 Markdown 记忆，README 附 Hermes 的 MCP 集成文档；可对照「会成长的 Agent 本体」与「给 Agent 用的共享记忆层」。

## 参考来源

- GitHub 仓库：<https://github.com/NousResearch/hermes-agent>
- 原文：`README.md`（17,392 字符）
- 文件清单：`main` 分支 27,801 项（ungh 下界）
- 元数据来源：ungh.cc 与 shields.io，2026-11-27 核验

以上信息核验于 2026-11-27：Star / 版本可能变化。**未安装、未运行、未复现**。
