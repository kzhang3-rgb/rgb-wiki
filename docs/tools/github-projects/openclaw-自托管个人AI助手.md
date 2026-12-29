# openclaw：自托管的个人 AI 助手

> 记录它的架构（本地 Gateway 作控制平面、模型与执行器都可换插件），以及它在隐私边界上写得很具体的声明。

- 状态：草稿
- 最近核验：2026-10-30（阅读仓库 README、文件列表与元数据，未安装运行）
- 适用范围：macOS / Linux / Windows；安装器需要 Node.js，官方包要求 Node 24.16+ 或 26.1+（推荐 26）

## 核心结论

一个开源的**自托管 AI 助手**：跑在你自己的电脑上，接入你已经在用的聊天工具（Discord、iMessage、Slack、Teams、Telegram、WhatsApp 等 20 多个），另有 macOS、iOS、Android、Windows、Linux 的原生应用。

架构上最关键的一点：**一个 Gateway 同时充当个人助手和团队部署**，configuration 是唯一区别。状态、记忆、凭据都在本机；**模型和 agent 执行器（Claude、Codex、本地模型）都是可替换的插件**，换模型不影响其他部分。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [openclaw/openclaw](https://github.com/openclaw/openclaw) |
| 许可证 | MIT |
| 技术栈 | TypeScript（pnpm workspace，Rust crate 目录用于部分组件）；另有 UI、Docker、Nix 等部署路径 |
| 关注度 | 361,670 Star、73,810 Fork、1,782 关注（2026-10-30 的 API 数据） |
| 活跃度 | 95,626 次提交、6,344 个分支、433 个 Tag；**提交量是我收藏过的项目里最高的** |
| 开放 Issue | API 显示 19,221，页面显示 4.8k Issue + 2.8k PR，两处不一致 |
| 仓库体积 | 约 492 MB（API `size` 字段 503,540 KB） |
| 治理 | OpenClaw Foundation（独立的 501(c)(3) 非营利组织），核心团队由基金会雇用、由基金会签署发布 |
| 站点 / 文档 | https://openclaw.ai/ 、https://docs.openclaw.ai/ |

治理部分 README 写得很明确：**没有付费层、没有托管服务、没有代币**；捐赠者和基础设施赞助方不拥有也不指挥项目，"OpenAI 是捐赠者而非所有者"。

## 组成

- **Gateway**：本地控制平面，管会话、工具、事件与渠道连接。
- **Control UI / CLI / TUI**：都连到 Gateway，用来操作与调试。
- **Channels**：把助手接进 WhatsApp、Telegram、Slack、Discord、Google Chat、Signal、iMessage 等。
- **Companion apps 与 nodes**：在支持的平台上提供语音、Canvas、摄像头、屏幕与设备本地操作。
- **Tools / Skills / Plugins**：扩展能力，通过 plugin SDK 开发、在 ClawHub 分发。

## 安装与上手

```bash
# macOS / Linux / WSL2
curl -fsSL https://openclaw.ai/install.sh | bash
```

```powershell
# Windows PowerShell
iwr -useb https://openclaw.ai/install.ps1 | iex
```

已有 Node 环境的话可以装官方包（Node 24.16+ 或 26.1+，推荐 26）：

```bash
npm install -g openclaw@latest --allow-scripts=openclaw
```

安装脚本会自动进入 onboarding；用包管理器装的要手动跑：

```bash
openclaw onboard --install-daemon
openclaw gateway status
openclaw dashboard
```

开发时注意：仓库是 pnpm workspace，**根目录不支持直接 `npm install`**。

## 隐私边界（README 的原话要点）

这段写得比我收藏的多数项目具体，值得单独记：

- 状态、记忆、凭据都存在**你自己的硬件**上；
- prompt 会发给你自己配置的**模型提供方和聊天平台**，以及你自己启用的诊断导出；
- 默认情况下 OpenClaw 自身**只做每日版本检查**；匿名功能统计是 opt-in；
- `update.checkOnStart: false` 可以**同时关掉这两项**；
- 官方提供了一页说明它到底发什么数据（docs 里的 telemetry 页面）。

也就是说：它没有服务端，但**你的聊天内容仍然会经过你选定的模型提供方**——"自托管"说的是数据和状态，不是推理过程。

## 使用前需要注意

- **默认没有沙箱，工具直接跑在宿主机上**。README 的安全一节写明：除非你自己配置 sandboxing，工具在主会话中是跑在宿主机的。要连接其他用户或把 Gateway 暴露到远程之前，应先读安全指南、暴露处置手册和沙箱指南。
- **要把入站消息当不可信输入**。这是它安全模型的前提：DM 类渠道默认对未知发送者启用配对，需要你手动 `openclaw pairing approve <channel> <code>` 才放行。
- **开放 Issue 数量巨大且两处口径不一致**（API 19k / 页面 4.8k）。以这种提交量（9.5 万次）和 PR 规模看，属于"跑得很快、问题池也很深"的项目，遇到问题时检索既有 Issue 会更有效。
- **仓库体积约 492 MB**，克隆成本高。
- **本项目历史上更名过**（从 Molty 相关的命名而来，README 也仍以"为 Molty 这只太空龙虾而建"叙事），检索资料时注意不同时期的叫法。
- 我未安装运行，以上均为文档信息。

## 什么时候会再看

- 想参考**"可信网关 + 不可信执行 + 确定性策略"**这套架构论证时，README 指向 docs 里的 Why OpenClaw 一节。
- 想参考**可替换插件式的模型与执行器抽象**：换 Claude、Codex、本地模型不改动其他部分，这是它和同类工具的主要区别之一。
- 想参考**开源项目的治理写法**：明确写出谁拥有、谁捐赠、有无商业层，并用基金会形式固化。
- 想给助手接多个聊天渠道时，看它的 channels 与 nodes 设计。

## 相关笔记

- **把领域能力装进宿主 Agent 的例子**：[social-auto-upload：多平台视频自动发布 CLI 与 Agent 技能](social-auto-upload-多平台视频自动发布CLI与Agent技能.md)——该项目把"多平台发布"封装成 18 个 Skill，并把 OpenClaw 列为首选运行环境；可对照"通用宿主 + 领域 Skill"的分工方式。
- 索引位置：[GitHub 项目收藏](README.md)。
- **同属"自托管、不上传"的取向**：[paseo：跨桌面与移动编排多个编码 Agent 的开发环境](paseo-编排多个编码Agent的桌面与移动开发环境.md)——两者都跑在自己的机器上，也都拿"**没有遥测 / 不强制登录**"当卖点；差别在那篇专注**编码 Agent 的并行与编排**（本地 daemon + 桌面 / 手机 / Web / CLI 客户端），本篇是更宽的个人 AI 助手。
- **同属"围绕 AI 编码 / 助手"的工具**：[pebrel：给 AI CLI 用的 GPU 加速终端与 SSH 工作区](pebrel-给AI-CLI用的GPU加速终端与SSH工作区.md)——那篇把**多个 AI CLI 会话收进一个原生桌面工作台**；本篇是**自托管个人 AI 助手**。可对照。
- **可以直接配合这个宿主使用的项目**：[AiToEarn](AiToEarn-AI内容变现与多平台发布.md)——它的使用方式之一就是"在 OpenClaw 中使用"，通过插件安装后接收任务；两篇可以对照看"宿主 + 插件"的关系。
- **以它为底座的垂直场景应用**：[Easel](Easel-开源AI社媒内容工作台.md)——浙大开源的社媒内容工作台（Apache-2.0），安装时会创建独立的 `easel` profile、不覆盖已有的 `~/.openclaw/`，v0.3.0 起还能把执行引擎切到 Codex / OpenCode / 通用 ACP。可对照"宿主 + 插件"（AiToEarn）与"宿主 + 垂直应用"（Easel）两种复用方式。
- **直接调用本宿主内置浏览器的工具**：[bb-browser：把真实浏览器登录态给 Agent 当 API 的 CLI 与 MCP](bb-browser-把真实浏览器登录态给Agent当API的CLI与MCP.md)——它可走 OpenClaw 内置浏览器（`--openclaw`），**无需 Chrome 扩展与常驻守护进程**，是"宿主 + 领域工具"复用方式的一个具体例子。
- **同为"本地 AI 客户端 / 助手"，形态不同**：[cherry-studio：把模型、Agent 与知识库收进一个桌面工作台](cherry-studio-多模型Agent与知识库的桌面工作台.md) 与 [chatbox：桌面 AI 客户端社区版](chatbox-桌面AI客户端社区版.md) 都是**安装在桌面的客户端**，本篇是**常驻自托管的助手服务**——可对照"给你一个客户端"与"给你一个服务"。
- **给本宿主补"跨会话记忆"的外挂之一**：[mnemos-mcp：让 AI 拥有自己长期记忆的 MCP 服务器](mnemos-mcp-让AI拥有自己长期记忆的MCP服务器.md)——它明确支持 `mnemos connect openclaw --write` 并附专门集成文档，让 Agent 带着一份存在你本机的长期记忆醒来；可作"**记忆作为宿主 Agent 的外挂能力**"的实例。
- **同为"把 Agent 接进聊天工具 + 一个控制面"，但宿主与沙盒取向相反**：[weclaws：多用户微信 AI 智能体控制台](weclaws-多用户微信AI智能体控制台.md)——本篇是**本地 Gateway 作控制平面**、接 20 多个渠道、面向**个人**，且**默认无沙箱、工具直接跑在宿主机**（要靠自己配）；那篇是**自托管服务端**、只做**微信**一个通道、面向**多用户**，且**默认按用户开远程沙盒**。两篇合看正好是"聊天通道 + Agent"的**个人单机**与**团队托管**两种形态；本笔记"[默认没有沙箱]"那条风险提醒，在那篇里就是它要解决的核心问题。
- **给本宿主做"用量观测"的本地工具**：[codeburn](codeburn-本地追踪AI编码Token用量与成本.md)——它显式支持追踪 OpenClaw（仓库内有 `docs/providers/openclaw.md`），只读本机会话文件、不要账号，按模型 / 项目 / 分支拆解花费；可作"给自托管助手做成本可观测"的实例。
- **同属"自托管的个人 AI 助手"，私有化落点不同**：[talorys：部署在自己 Cloudflare 账号里的个人 AI 助手](talorys-部署在自己Cloudflare账号里的个人AI助手.md)——本篇是**自建服务式助手**（本地 Gateway 作控制平面、模型与执行器可换插件）；talorys 把**聊天 + 记忆 + 任务 + 笔记 + 定时提醒**整套塞进**你自己的 Cloudflare 账号**、一条命令部署，可对照"**自建服务器**"与"**借宿主平台免费档**"两种私有化路线。
- **都从"本地 / 你的订阅"出发，组织规模不同**：[dontbemichael：用现有订阅跑一屋子 Agent 的本地多 Agent 框架](dontbemichael-用现有订阅跑一屋子Agent的本地多Agent框架.md)——本篇是**个人自托管助手**；dontbemichael 是**桌面版"AI 小办公室"**，把你现有的 Claude 订阅分给一组带独立文件夹 / 记忆 / 邮箱的会员、由经理 Michael 只把要拍板的事交给你，可对照"**单助手**"与"**一屋子会员**"，两篇都强调数据留在自己这边。
- **同为"个人 AI 助手"，交付形态不同**：[pinvou-agent：面向工作、设计与代码的开源桌面 AI Agent 工作台](pinvou-agent-开源桌面AI-Agent.md)——本篇重**自托管**（把助手跑在自己的服务器 / 通道上、接多个聊天渠道）；pinvou-agent 是**桌面应用**，把**工作 / 设计 / 代码**三条动线收进一个壳并**以可交付产物为中心**，可对照"**自托管服务**"与"**桌面工作台**"两条路线。

- **同为"个人 / 团队 AI 助手平台"，形态不同**：[rakazo：开源的 Grok Bot 替代](rakazo-开源的Grok-Bot替代可自选模型与沙箱.md)——那是**可自选模型 + 自选沙箱、多机器人群聊**的 Agent 平台（桌面 / 移动多端）；本篇是**自托管个人 AI 助手**。可对照"**多人群聊 Agent 平台**"与"**自托管个人助手**"两条路线。
- **同为"自托管个人 AI 助手"但落点不同**：[hermes-agent](hermes-agent-会随你成长的Agent.md)——那是带内置学习循环（从经验造技能、用中自改、跨会话检索与用户建模）、一个 gateway 接多渠道的"会成长的助手"；本篇是常驻自托管的"网关式助手"，也是多款垂直应用 / 插件复用的宿主。

- **同为“自托管、你拥有数据”的个人 AI 助手，但一个载虚拟角色、一个接聊天渠道**：[AIRI：自托管的 AI 虚拟角色与实时语音陪伴](AIRI-自托管的AI虚拟角色与实时语音陪伴.md) —— OpenClaw 是本地 Gateway + 20 多个 IM 渠道 + 可替换 Agent / 模型插件，偏通用任务与团队部署；AIRI 把 Web / 桌面 / 移动 Stage、Live2D / VRM 表现、VAD / ASR / LLM / TTS、角色记忆和 Minecraft / Factorio 集成收进一个虚拟角色产品。两者都需要注意“自托管”不等于“推理本地化”（AIRI 的云端 LLM / TTS、分析上报以及 README 架构里的托管后端另见该篇）。

- **可选的「记忆脑」外挂之一**：[gbrain：给 AI Agent 的共享 Markdown 记忆脑](gbrain-给AI-Agent的共享Markdown记忆脑.md)——Garry Tan 的「Garry's Opinionated OpenClaw/Hermes Agent Brain」，给 OpenClaw 等 Agent 提供共享、带引用的 Markdown 记忆（纯 Markdown 为真相 + 类型化图谱 + MCP/CLI）；可对照「助手本体」与「给助手用的共享记忆层」。

## 参考来源

- 项目仓库与 README：https://github.com/openclaw/openclaw
- 官网与文档：https://openclaw.ai/ 、https://docs.openclaw.ai/
- 数据处理说明（README 引用）：https://docs.openclaw.ai/gateway/telemetry
- 架构说明（README 引用）：https://docs.openclaw.ai/start/why-openclaw
- 基金会：https://openclaw.org/

以上信息核验于 2026-10-30。未安装运行，功能与安全边界均未验证。
