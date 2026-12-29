# cua：面向计算机操作 Agent 的驱动与沙箱

> 记录 trycua 这套"给 AI Agent 操作真实电脑 / 沙箱"的开源基础设施（Cua Driver、Lume 本机 VM、cua-spacesd、SDK / CLI、CUA-S1 小模型、Cua Bench）；也记下三个使用前要点：**主体 MIT，但 Cua Spaces / Cua Driver Bench 为 FSL-1.1-MIT 源可用（发布两年后转 MIT）**、**许可分层复杂（部分组件 AGPL）**、以及它是 **3.3 万★的大项目、786 个开放 Issue**。

- 状态：草稿
- 最近核验：2026-11-24（阅读 `main` 分支 `README.md`、根 `LICENSE.md`（MIT，1,069 字节）、文件清单（11,879 项）与顶层文件、ungh.cc / shields.io 元数据、Release 列表；**未 clone、未安装任何组件、未创建沙箱 / VM、未运行、未调用任何模型**）
- 适用范围：**跨平台**——Cua Driver（macOS / Windows / Linux）、Lume（Apple Silicon 上的 macOS / Linux VM）、SDK（Python / TypeScript / Rust，Swift / Kotlin 未发布）；Cua Spaces 应用 README 称需 **macOS 26 或更高**

## 核心结论

**项目自述（事实）**：描述为 `Scale computer-use 2.0 with open-source drivers, cross-OS sandboxes, and benchmarks for training, evaluation, and data generation.`，口号 "Combine your existing computers into one supercomputer."。同一仓库承载多个组件：

1. **Cua Spaces**：给 Agent 的完整桌面（本机 macOS VM 或 Linux / Omarchy 镜像），支持 **Teleport**（把已登录的 App 迁移进 Space）与 **Multiplayer**（人与 Agent 同桌面、各自光标）。
2. **Cua Driver**：让 Agent 检查并操作 macOS / Windows / Linux 的**原生桌面应用与浏览器**（CLI / MCP / 类型化 SDK）。
3. **Lume**：在 Apple Silicon 上用 Apple Virtualization.framework 管理本机 macOS / Linux VM。
4. **cua SDK 与 CLI**：一个 SDK / 一条 `cua` 命令管理本机 VM、容器与任何运行 `cua-spacesd` 的电脑；README 称"沙箱内无需再装 Agent"。
5. **CUA-S1**：面向 computer-use 的小型"System 1"决策模型（权重托管在 Hugging Face）。
6. **Cua Bench**：构建 computer-use 任务、评测 Agent、导出轨迹。

**我的判断（未经实测）**：这是"computer-use"赛道里体量很大的开源基础设施（32,829★ / 2,488 fork / 159 贡献者 / 786 开放 Issue），把"驱动 + 沙箱 + VM + SDK + 小模型 + 基准"都收进一个 monorepo（11,879 文件），并提供 MCP 可直接接 Claude Code / Codex / Cursor 等。但**它不是单一许可**：主体 MIT，**Cua Spaces 与 Cua Driver Bench 为 FSL-1.1-MIT**（源可用、附"不得提供竞争性托管服务"限制、每个版本发布两年后转 MIT），另有 `cua-som`、`cua-perception` 等带 **AGPL-3.0** 义务。README 还主动标注已弃用的 `cuabot` 有安全问题、勿运行——这类"自我标注"在同类里较少见。所有功能与描述**均照录 README，我未安装、未运行**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [trycua/cua](https://github.com/trycua/cua) |
| 描述 | `Scale computer-use 2.0 with open-source drivers, cross-OS sandboxes, and benchmarks for training, evaluation, and data generation.` |
| 官网 / 文档 | <https://cua.ai> · <https://cua.ai/docs> · Spaces 应用 <https://spaces.cua.ai> |
| 许可证 | **主体 MIT**（根 `LICENSE.md`，1,069 字节；Copyright (c) 2025 Cua AI, Inc.）；**Cua Spaces 与 Cua Driver Bench 为 FSL-1.1-MIT**（源可用，每个版本发布两年后转 MIT）；`libs/cua-som` 为 AGPL-3.0-or-later；`cua-perception` 等含 AGPL-3.0 / Apache-2.0 混合组件（详见仓库 `legal/LICENSING.md`） |
| 主语言 | **Rust 52.2%**（shields.io `languages/top`，2026-11-24）；文件构成 11,879 项中 `.rs` 2,722、`.py` 1,763、`.json` 1,197、`.ts` 1,188、`.swift` 678、`.tsx` 576、`.sh` 545、`.md` 520 |
| 技术栈 | **Rust 核心 + Python / TypeScript / Swift SDK** · Lume（Apple Virtualization.framework）· `cua-spacesd`（沙箱内 gRPC 守护进程，端口 3211）· Cua Spaces 应用（macOS 原生，另有 Linux / Windows 的 Tauri 版）· MCP / CLI |
| 关注度 | **32,829 Star / 2,488 Fork / 98 关注**（ungh.cc，2026-11-24）；shields 报 33k Star / 2.5k Fork |
| 开放 Issue / 贡献者 | **786 开放 Issue**、**159 贡献者**（shields.io，2026-11-24） |
| 维护状态 | **2025-01-31 创建**；`pushedAt` / `updatedAt` 2026-11-23（ungh）；`last-commit` 徽章 "today" |
| 默认分支 | `main` |
| 发行版 | **≥30 Release**（ungh 上限，属下界，且按组件分别发版；最新 `lume-v0.8.0` 2026-11-24、`bench-v0.4.22` 2026-11-23、`cua-spaces-v0.41.8` 2026-11-23、`cua-spacesd-v0.17.6` 2026-11-23 …） |
| 体积 | **11,879 文件**（ungh 文件清单，属下界）。顶层含 `README.md` / `LICENSE.md` / `CITATION.cff` / `CLAUDE.md` / `AGENTS.md` / `pyproject.toml` / `package.json` / `flake.nix` / `Makefile` |

## 使用前需要注意

- **⚠️ 许可分层、并非全 MIT**：主体 MIT，但 **Cua Spaces 与 Cua Driver Bench 为 FSL-1.1-MIT**（源可用，附"不得提供竞争性托管服务"限制，两年后转 MIT）；`cua-som`、`cua-perception` 等含 **AGPL-3.0** 义务。分发或对外提供服务前，务必按 `legal/LICENSING.md` 逐目录核对。
- **⚠️ "操作真实电脑" = 高权限**：Cua Driver 让 Agent 检查 / 操作用户的原生应用（README 称可在"不移动指针、不抢占焦点"下后台投递），这意味着给 Agent 授予了较强的系统控制面；请评估隔离与最小授权。
- **⚠️ 沙箱 / 运行时隔离强度不一**：SDK 的容器沙箱基于 gVisor、Lume 基于 Apple Virtualization.framework；不同平台隔离强度与可用性不一致，README 建议按平台支持矩阵确认边界。
- **⚠️ 官方标注弃用与安全问题**：README 明确 `cuabot` "Do not run it: it has known security issues"，并列出多个已弃用包（CI/CD 关闭，仅保留历史发布）；直接用旧包有风险。
- **⚠️ 大项目、Issue 积压、迭代极快**：786 个开放 Issue、159 贡献者，单日可有多个 Release，**接口与包边界可能频繁变动**；同时存在商业版（Pro \$18 / 月、Teams \$30 / 席 / 月），需分清哪些是开源可用、哪些指向其商业服务。
- **⚠️ 部分能力要求 Apple 硅与较新系统**：Cua Spaces 应用 README 称需 **macOS 26+**，Lume 限 Apple Silicon；Swift / Kotlin SDK "尚未发布"。

## 什么时候会再看

- 想给 Agent（Claude Code / Codex / Cursor 等）接"操作真实电脑 / 用沙箱跑任务"的能力，并在 Driver / 沙箱 / VM / SDK 之间做选型时
- 想参考"**开源内核 + 源可用商业层（FSL）**"这种分层许可与"按组件发版（release-please）"的工程做法时
- 想做 computer-use 的评测 / 轨迹导出 / 训练数据生成（Cua Bench、CUA-S1）时

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [director-desk](director-desk-面向AI视频的三维预演工具.md)：两者都为 AI Agent 提供"与图形世界交互"的接口（本篇用 MCP / Driver 让 Agent 操作真实桌面与沙箱，director-desk 用 MCP / Skill 让 Agent 编辑三维工程），可对照"操作真实系统"与"操作专用工程"两种 Agent 接入面。
- [browser-use](browser-use-给AI用的浏览器自动化Python库.md)：同为"给 Agent 操作软件界面"的能力，但那是**浏览器自动化库**，本篇覆盖**整个桌面 + 跨系统沙箱**——可对照范围与隔离边界。
- [agent-browser](agent-browser-给AI-Agent用的浏览器自动化CLI.md)：同属"让 Agent 操作界面"的工具，可对照 CLI 形态与权限模型。
- [substrate](substrate-面向Kubernetes的Agent零信任沙箱运行时.md)：同为"给 Agent 提供隔离运行环境"的项目——本篇覆盖**整个桌面与跨系统沙箱**（让 Agent 操作真实系统），那是**面向 Kubernetes、只支持 VM 级沙箱（gVisor / microVM）的零信任运行时**；可对照"操作真实系统"与"在集群上给大量不可信 Agent 划隔离边界"两种隔离思路。

- **同属"给 Agent 提供隔离沙箱"**：[rakazo：开源的 Grok Bot 替代](rakazo-开源的Grok-Bot替代可自选模型与沙箱.md)——那里把**沙箱做成可选项**（Docker / e2b / novita / daytona 等），本篇是**面向计算机操作 Agent 的驱动与沙箱**。可对照"**平台内置多沙箱后端**"与"**专门的 Agent 驱动 / 沙箱层**"。
- **相关对照**：[agent-desktop：给 AI Agent 用的桌面操作 CLI](agent-desktop-给AI-Agent用的桌面操作CLI.md)——一句话值得记住的取舍：它让 AI Agent **不用截图、不做像素匹配**就能操作桌面 App——把操作系统的**无障碍树（accessibility tree）**读成 JSON，给**每个可操作元素一个 ref**…。
- **相关对照**：[dsh-computer-use：文本优先的后台电脑控制插件](dsh-computer-use-文本优先的后台电脑控制插件.md)——一枚给 DeepSeek Harness（DSH）用的**文本优先**电脑控制插件：用 Playwright/CDP 驱动 Chromium、用无障碍树（AX）+ Vision OCR 驱动 macOS，**后台定位到正…。

- **同为 computer-use，底座 vs 终端产品**：[freefall：语音与屏幕驱动的跨平台桌面 Agent](freefall-语音与屏幕驱动的跨平台桌面Agent.md)——那篇是面向终端用户的开源桌面 Agent 产品（Swift 菜单栏 App + Python brain + Rust 多端、语音 + 读屏、模型可换）；本篇是**面向开发者的驱动 + 跨 OS 沙箱 + 基准 + 小模型**基础设施。可对照「**给用户直接用的 Agent**」与「**给开发者造 Agent 的底座**」。

## 参考来源

- GitHub 仓库：<https://github.com/trycua/cua>
- 官网 / 文档：<https://cua.ai>、<https://cua.ai/docs>
- 元数据来源：ungh.cc（`repos` / `releases` / `files`）与 shields.io 徽章，均于 2026-11-24 核验
