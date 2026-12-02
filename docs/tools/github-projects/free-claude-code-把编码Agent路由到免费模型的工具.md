# free-claude-code：把编码 Agent 路由到免费模型的工具

> 记录这个"**把 12 种编码 Agent 接到 61 个服务商的模型上（含每月 1.3B+ 免费额度）**"的本地路由/代理工具；也记下三个使用前要点：**AGPL-3.0-only（强 copyleft）**、**"免费"依赖各服务商 ToS 且随时可能变**、以及它**在本地跑代理、可选 bearer 鉴权**。

- 状态：草稿
- 最近核验：2026-11-24（阅读 `main` 分支 `README.md` 与文件清单（1210 项）、根 `LICENSE`（AGPL-3.0 全文）、ungh.cc / shields.io 元数据、Release 列表；**未下载、未安装、未启动代理、未接入任何 Agent 或服务商**）
- 适用范围：终端 / 桌面 App / IDE / 手机 / 浏览器（README 自述）；安装脚本支持 **macOS / Linux / Windows**；开发态需 **Python 3.14 + uv**

## 核心结论

**项目自述（事实）**：描述自述为"**免费使用 Claude Code、Codex、Antigravity、VSCode、Pi、OpenCode（及另外 6 种 harness）——每月 1.3B+ 免费 token**，从终端、App、IDE 或手机使用，现在还支持浏览器原生会话（多 harness + 多模型），类似 OpenClaw（支持语音，**对服务商 ToS 友好**）"。一句话——**把多种编码 Agent 统一路由到多个（含免费）模型服务商的本地中转工具**。

**五个最该记住的点：**

1. **多 harness × 多服务商**：自述支持 **12 种 harness**（Claude Code、Codex、Pi、OpenCode、Cline、Hermes、DeepSeek Harness、Grok Build、Muse Code、Aider、Antigravity CLI、VS Code Chat）路由到 **61 个服务商**（含免费、付费、订阅与本地 provider）。
2. **四种 API 入口**：Anthropic Messages（`/v1/messages`）、OpenAI Chat Completions（`/v1/chat/completions`）、OpenAI Responses（`/v1/responses`）、Gemini（`generateContent`）——即对上层 harness 呈现多种接口形态。
3. **"免费额度"是核心卖点**：自述"**1.3B+ free tokens per month**"，并有 `fcc-claude` / `fcc-codex` / `fcc-aider` 等一整套包装命令；支持**终端 / 桌面 App / IDE 扩展 / Discord·Telegram / 浏览器会话**多入口。
4. **可靠性特性**：自动重试、可配置限流与并发、**模型/服务商自动回退**、**多 API Key 自动回退**；并称用 RTK / Headroom 可**最多降低约 90% token 用量**。
5. **安装姿态**：macOS/Linux 用 `curl … | sh`、Windows 用 `irm … | iex` 一键安装脚本；启动后开 **Admin UI**；Windows/macOS 有托盘/菜单栏；`fcc-server` 需保持终端开启。

**我的判断（未经实测）**：这是"**用一个本地中转把编码 Agent 与多服务商解耦**"的实用做法——**价值主要在"聚合与回退"**（多 Key、多 provider、限流并发）。但必须看清风险面：**它的"免费"取决于各服务商的政策与 ToS**（README 自己也写"Free-tier 可用性与限制由各服务商控制、**可能变化**"，并称"**FCC 遵守服务商 ToS，若不再允许会移除对应集成**"）——**随时可能失效**；它**在本机运行一个代理**（可选开启 bearer 鉴权保护），**接入多个第三方 provider 会把你/你的代码内容发往所选服务**，合规与隐私需自判；授权是 **AGPL-3.0-only（强 copyleft）**；且**开放 Issue 多达 332**、项目迭代很频繁（最新 Release `v6.19.49` 日期为 2026-11-24）。另外 README 明确"**与 Anthropic 无隶属/背书关系**"，Claude 与 Claude Code 为其商标。所有功能与描述**均照录 README，我未下载、未安装、未运行**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [alishahryar1/free-claude-code](https://github.com/alishahryar1/free-claude-code) |
| 描述 | `Use Claude Code, Codex, Antigravity, VSCode, Pi, and OpenCode (and 6 other harnesses) for free (1.3B+ free tokens) from your terminal, app, IDE, or phone, and now from the browser with native browser sessions (multi-harness + multi-model) like OpenClaw (voice supported + ToS friendly)` |
| 许可证 | **AGPL-3.0-only**（根 `LICENSE` 文件头含 `SPDX-License-Identifier: AGPL-3.0-only`，AGPLv3 全文 34,108 字节；README License 节标注 `AGPL-3.0-only`）。注：shields.io 的 `license` 徽章报 "not identifiable by github"（因文件前有自定义版权抬头），以文件内 SPDX 标识为准 |
| 主语言 | **Python 95.4%**（shields.io `languages/top`，2026-11-24）；文件构成 1210 项中 `.py` 1083、`.svg` 50、`.png` 18、`.yml` 10、`.md` 8 |
| 技术栈 | **Python 3.14 + uv**（pytest / pyrefly / ruff / loguru，README 徽章自述）；本机代理中转多服务商，向上层暴露 Anthropic / OpenAI / Gemini 兼容接口 |
| 关注度 | **72,740 Star / 11,295 Fork / 481 关注**（ungh.cc，2026-11-24）；shields 报 73k Star / 11k Fork |
| 开放 Issue / 贡献者 | **332 开放 Issue**、**56 贡献者**（shields.io，2026-11-24） |
| 维护状态 | **2026-01-28 创建**；`pushedAt` 2026-11-22、`updatedAt` 2026-11-23（ungh）；`last-commit` 徽章 "today" |
| 默认分支 | `main` |
| 发行版 | **≥30 Release**（ungh 上限，属下界；最新 **`v6.19.49`**，2026-11-24；`v6.19.48` 2026-11-24、`v6.19.47` 2026-11-22 …） |
| 体积 | **1,210 文件**（ungh 文件清单，属下界）。顶层含 `README.md` / `LICENSE` / `pyproject.toml` / `uv.lock` / `CONTRIBUTING.md` / `MAINTAINERS.md` |

## 使用前需要注意

- **⚠️ 授权是 AGPL-3.0-only（强 copyleft）**：分发修改版，或**基于它通过网络对外提供服务，须以 AGPL-3.0 公开完整对应源代码**；闭源商用需另做评估。
- **⚠️ "免费"取决于第三方服务商 ToS，且随时可能变**：README 原文"**Free-tier availability and limits are controlled by each provider and may change.**"，并称"FCC follows provider TOS and removes integrations if they stop being allowed"——**今日可用不代表明日可用**，请自行核实所用服务商的条款。
- **⚠️ 在本机运行代理**：工具会启动一个**本地代理**中转请求；README 提示**可在 Admin 开启 Proxy Authentication（bearer token）保护**——**未开启鉴权时需注意本机/局域网暴露风险**。
- **⚠️ 你的内容会发往所选服务商**：它把你/你的代码内容路由到第三方 provider（含免费与付费）；**隐私与合规由使用者自判**，敏感代码库慎用。
- **⚠️ 安装脚本为远程管道执行**：macOS/Linux 为 `curl … | sh`、Windows 为 `irm … | iex`，**会执行远端脚本**；建议先审阅脚本再运行。
- **⚠️ 商标与隶属声明**：README 明确"**独立开源项目，与 Anthropic 无隶属或背书关系**；Claude 与 Claude Code 为 Anthropic 商标"——使用时**注意名称与商标边界**。
- **⚠️ 开放 Issue 多、迭代快**：**332 个开放 Issue**，最新 Release 与当日（2026-11-24）同日，**行为与接口可能快速变化**；上手前对齐当前版文档。

## 什么时候会再看

- 想让**多种编码 Agent 共享"多服务商 + 多 Key + 自动回退"的统一接入层**时
- 想参考"**用本地代理把 Agent 与模型服务解耦**"（多 API 形态兼容 + 限流并发 + 回退）的实现思路时
- 想对照其他"**多模型/多服务商接入层、多 Agent 编排**"类项目时（见"相关笔记"）

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [ai-memory](ai-memory-跨厂商编码Agent的长期记忆服务器.md)：同样面向"**跨厂商、多 harness 的编码 Agent 基建**"——那是**记忆与交接**，本篇是**模型/服务商路由**，可对照两者打破"单一 Agent/单一厂商锁定"的取舍。
- [dashi-ppt-skill](dashi-ppt-skill-把文档生成可编辑PPT的Agent技能.md)：那是跑在这类 Agent 上的**技能**，本篇是**承载 Agent 的路由层**——可对照"**宿主层**"与"**能力层**"的分工。
- [dontbemichael](dontbemichael-用现有订阅跑一屋子Agent的本地多Agent框架.md)：同为"**把已有订阅/免费额度用于多 Agent**"的思路，可对照两者在"套餐复用"与"多服务商路由"上的差异。
- **相关对照**：[cc-switch：多款编码 Agent 的统一桌面切换器](cc-switch-多款编码Agent的统一桌面切换器.md)——一句话值得记住的取舍：它把 Claude Code、Codex、Gemini CLI、OpenCode 等**十几款编码工具的 API 供应商配置、MCP / Skills / Prompts、会话与用量**收进**一个…。

## 参考来源

- GitHub 仓库：<https://github.com/alishahryar1/free-claude-code>
- 元数据来源：ungh.cc（`repos` / `releases` / `files`）与 shields.io 徽章，均于 2026-11-24 核验
