# dsh-TUI：官方首推的 DSH 全屏终端界面

> 把 DeepSeek Harness 搬进全屏终端：**像素鲸鱼头图、流式思考、上下文进度条、TPS 表、双击 Esc 回退**，并且只消费 DSH 公开导出；它已从「挂载插件」长成**自带入口与启动器的独立 app**，还能切到 Claude / Codex 后端。本笔记未 clone、未运行、未复现。

- 状态：草稿
- 最近核验：2026-12-02（阅读 `main` 分支 `README.md`（80948 字节 / 80596 字符）、文件清单（3277 项，ungh 下界）、`LICENSE`、ungh.cc / shields.io 元数据；**未 clone、未安装、未运行、未复现任何功能**）
- 适用范围：习惯终端、想要 Claude Code 式全屏交互的 DSH 用户；愿意折腾多后端（DSH / Claude / Codex）与终端图形能力的人

## 核心结论

**事实：**

- 官方描述（API 原文）："DSH's officially top-recommended TUI plugin — high performance, low overhead, cute pixel whale, smooth mouse interaction. One-command install via npm."
- README 自述：面向 DeepSeek Harness 的交互式终端 UI，带像素鲸鱼头图、实时工作状态、流式思考、双击 Esc 时间回退、上下文进度条与 TPS 表；**零核心改动**，只消费 DSH 的公开导出；正在从「挂载插件」转向「自带入口与组合根的 app」，DSH 在同一进程内作为一方后端加载；装上即启用，卸载不留下补丁。
- 「官方首推」的出处（README `Featured & Listed`）：称在 DeepSeek Harness 官方负责人推荐的社区插件中排第一；另称被 DSH 官方微信公众号介绍、收录于 dshfind 插件目录、GitHub Trending 日榜 TypeScript 第 7 名。
- 主兼容目标为 DSH **0.2.2-rc.5**；适配器支持其 Shell API、V4 会话消息、声明式预设与 profile 设置，旧宿主保留兼容路径。
- 安装（README）：Windows x64 可下载 `dsh-tui-setup-win-x64.exe`（按用户安装、无需管理员、完全离线、无需预装 Node 或 DSH）；或用 `npm install -g @deepseek-ai/dsh @deepseek-harness-tui/dsh-tui`，再跑 `dsh-tui`（短别名 `dst`）；手工方式为 `dsh plugin --profile dsh-tui add @deepseek-harness-tui/dsh-tui`。
- 能力面（README 要点）：launchpad 与四步首次向导、终端原生 UI（流式 Markdown、工具卡、`/` 与 `@` 补全、`#L12-14` 行区间、历史搜索、中英 UI）、四类系统通知、原生光标、Kitty / Sixel 图片、Mermaid 与 LaTeX 的 Unicode 渲染、时间线轨道、`Ctrl+B` 侧面板（内置九个面板）、实时上下文 / TPS / 缓存命中 / 会话成本估算、统一会话管理器、`/new` `/compact` `/export` `/btw` 与 fork / rewind、从 Claude Code / Codex / OMP / zcode / Grok Build 迁移历史。
- 多后端（README 标为 experimental）：可用 Claude Agent SDK 跑 Claude 后端，或用 `codex app-server` 跑原生 Codex 后端（协议基线 0.160.1）；DSH 后端为默认，`/kernel` 切换会重启进入新会话。
- 安全边界（README）：不自带沙箱，沿用当前 DSH profile 的文件系统、Shell、沙箱与审批策略；并明确警告 **Windows profile 默认 `danger-full-access` 且审批为 `never`**。
- 许可 **MIT**（`Copyright (c) 2026 chimney (ccch1mneyyy)`）；主语言 TypeScript 86.7%；默认分支 `main`。

**判断（未经实测）：**

- 它不是一层皮肤，而是终端前端 + 启动器 + profile 的组合体：有独立命令、`/update` 三件套对齐、`doctor` / `safe` 诊断，甚至能切换内核——形态已接近「另一个客户端」，而非单枚 UI 插件。
- 多后端是它区别于其它 DSH TUI 的关键：同一套交互可指向 DSH、Claude、Codex，CLAUDE.md / Codex 配置与 MCP 按各自 CLI 的加载方式生效；但这也让「版本矩阵」从一条宿主线扩成三条。
- 「官方首推」目前只是 README 的叙述（负责人推荐、公众号介绍、Trending 名次），本文**未独立核实**，引用时应标明口径。
- 可信度：README 极长，行为写得很细（粘贴、鼠标、通知、更新、权限持久化等都有边界说明），并单列已知限制；但本文**未 clone、未安装、未运行**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [ccch1mneyyy/dsh-TUI](https://github.com/ccch1mneyyy/dsh-TUI) |
| 描述（API） | DSH's officially top-recommended TUI plugin — high performance, low overhead, cute pixel whale, smooth mouse interaction. One-command install via npm. |
| 许可证 | **MIT**（`Copyright (c) 2026 chimney (ccch1mneyyy)`） |
| 主语言 | **TypeScript 86.7%**（shields.io `languages/top`，2026-12-02） |
| 技术栈 | React + Ink / Yoga 渲染到终端；Cordis 补丁把 TUI 装进 DSH profile；另有 Claude Agent SDK 与 Codex app-server 两条实验性后端；npm 包 `@deepseek-harness-tui/dsh-tui`（据 README 架构与安装段） |
| 关注度 | **8466 Star / 397 Fork / 11 关注**（ungh.cc，2026-12-02）；shields 徽章未逐字抓取，按此数应显示约 8.5k / 397 |
| 开放 Issue / 贡献者 | **112 开放 Issue**、**74 贡献者**（shields.io，2026-12-02） |
| 维护状态 | **2026-08-13 创建**；`pushedAt` 2026-11-30（ungh）；last-commit 徽章未逐字抓取，以 `pushedAt` 为准 |
| 默认分支 | `main` |
| 发行版 | **30 Release**（达 ungh 30 条上限，视为至少 30；最新 `v0.20.2` 2026-11-19） |
| 体积 | **3277 文件**（ungh 文件清单，属下界）；顶层 src:1827、scripts:864、assets:282、tui-profile:104、docs:56 |

## 功能与形态

- **终端形态**：全屏 TUI，流式 Markdown、工具卡、`/` 与 `@` 补全、行区间跳转、历史搜索、中英界面；启动落在带真实输入框的 launchpad，首动向导四步（账号与模型 / 语言与主题 / 模型与工作区 / 快捷键），可用 `/setup` 重跑。
- **视觉与交互细节**：像素鲸鱼三套开场、点击唤醒；双 Esc 在空输入空闲时回退；`Ctrl+B` 侧面板（终端足够宽时与聊天分栏，可拖拽分隔线）；时间线轨道、原生光标继承、Kitty / Sixel 图片、Mermaid 与 LaTeX 的 Unicode 渲染。
- **会话与状态**：上下文进度条、TPS、缓存命中率、effort、Token、会话成本估算（含子代理）；`/resume` `/home` `/agentview` `/bg` 共用会话管理器；`/new` `/compact` `/export` `/btw`、模型热切、fork、rewind、全屏草稿编辑器。
- **通知**：一个开关覆盖任务完成、工具审批待决、问题待答、计划审阅四类系统通知；支持 `osc9` / `bel` / `windows` 与 `auto`，按终端自动选择 OSC 777 / 99 / 标题前缀等通道。
- **DSH 生态集成**：预设、skills、MCP、goals、todos、子代理、问卷；DSH Agent Teams（`/team on|off`）与任务板状态投影；VS Code 选区可直接落进提示词。
- **迁移**：`dsh-tui migrate` 可把 Claude Code、Codex、OMP、zcode、Grok Build 的本地会话导入 DSH 会话库，只读源数据、确定性 UUID 幂等、保留轮次与压缩检查点。
- **多后端**：默认 DSH；`--backend claude` 经 Claude Agent SDK 驱动（可选依赖，向导可代装）；`--backend codex` 经 `codex app-server` 驱动（协议基线 0.160.1，最低 0.144.0）。
- **运维命令**：`dsh-tui update` / `doctor` / `safe` / `safe --rescue` / `version` / `help`；`/update` 把 TUI、dsh 引擎与全局启动器作为一套对齐，失败时拒绝重启并打印修复命令。

## 使用前需要注意

- **⚠️ Windows 默认权限非常宽松**：README 明确 Windows profile 默认 `danger-full-access`、审批设为 `never`，工具可无限制访问；在敏感凭证旁或不可信仓库里启动前应先收紧 profile。
- **⚠️ 版本耦合面比一般插件大**：主兼容目标为 DSH `0.2.2-rc.5`，同时要跟 Claude Agent SDK、Codex app-server（基线 0.160.1）对齐；`/update` 只装经过 TUI 验证的引擎线，但仍需按 README 核对当前矩阵。
- **⚠️ Claude / Codex 后端是实验性的**：两者都有明确的能力缺口（如 Claude 后端不可用 `/tree` `/preset` `/provider` 等 DSH 专属命令）；用 ChatGPT 订阅令牌跑第三方客户端还受 OpenAI 条款约束，README 也说明真实订阅登录与真实 TTY 交互未在其验证中运行。
- **⚠️ 「官方首推」未经独立核实**：该表述来自 README 的 `Featured & Listed` 段（官方负责人推荐、公众号介绍、Trending 名次），本文只照录，不代表官方背书结论。
- **⚠️ 终端能力有硬前提**：通知依赖终端支持相应 OSC；图片需 Kitty / Sixel；扩展键协议只对固定终端清单默认开启，其余需 `DSH_TUI_FORCE_EXTENDED_KEYS=1`；内嵌 / SSH / Windows ConPTY 场景 README 列了多处边界与 opt-out 变量。
- **⚠️ 仓库状态是 public beta**：README 徽章标 `public beta`，最新 Release 为 `v0.20.2`；行为细节多、回归脚本多（`scripts` 864 项），升级前应按 Getting started 的 profile 生命周期说明操作。
- **⚠️ 本文未实测**：**未 clone、未安装、未运行、未审计源码**；功能与行为描述来自 `main` 分支 README 与元数据，引用前请自行核对当前版本。

## 什么时候会再看

- 想给 DSH 换一套 Claude Code 式全屏终端交互，且在意像素鲸鱼 / TPS / 上下文进度这些细节时。
- 需要在终端里用同一套界面切 DSH、Claude、Codex 三种后端时。
- 想把 Claude Code / Codex 的历史会话导入 DSH 并继续时。
- 需要核对它的权限默认值、终端兼容清单或更新三件套语义时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **它服务的宿主**：[deepseek-harness：DeepSeek 开源的 Agent 框架](deepseek-harness-DeepSeek开源Agent框架.md)——本篇是 DSH 的终端前端（并正转为独立 app），那篇是宿主本体；理解 DSH 的 profile / 插件机制才能理解它的安装与「零核心改动」承诺。
- **同样在 DSH 界面层做文章**：[DSH-better-sidebar：可扩展的侧边栏底座](DSH-better-sidebar-可扩展的侧边栏底座.md)——那篇在 Web GUI 内加原生侧边栏与底部面板，本篇换掉整个终端渲染层；可对照「在原界面加面板」与「另起终端前端」。
- **功能家族 vs 单点终端**：[dsh-web-ui：DSH Web 插件聚合生态](dsh-web-DeepSeek-Harness的Web插件聚合生态.md)——那篇用聚合包补齐任务看板 / 多智能体 / SSH 等能力，本篇专注交互与渲染；可对照「广度补齐」与「形态替换」。
- **插件发现入口**：[dsh-plugins-store：DSH 插件市场](dsh-plugins-store-DSH插件市场.md)——本篇 README 称被 dshfind 目录收录，那篇是基于 Topic 自动收录的第三方目录；可对照「自述曝光」与「目录收录」。

## 参考来源

- GitHub 仓库：<https://github.com/ccch1mneyyy/dsh-TUI>
- README / 许可：<https://github.com/ccch1mneyyy/dsh-TUI/blob/main/README.md>、<https://github.com/ccch1mneyyy/dsh-TUI/blob/main/LICENSE>
- npm 包：<https://www.npmjs.com/package/@deepseek-harness-tui/dsh-tui>
- 元数据来源：ungh.cc（`repos` / `releases` / `files`）与 shields.io 徽章，均于 2026-12-02 核验

以上信息核验于 2026-12-02：均按 `main` 分支 `README.md`、3277 项文件清单与 `LICENSE`、ungh.cc / shields.io 元数据整理。**未 clone、未安装、未运行**；功能描述除 README 明确表述外为文件清单推断，未独立验证。
