# Hyprland：不依赖 wlroots、把平铺与外观一起自研的 Wayland 合成器

> 一句话记住它的取舍：Hyprland 是一个 **100% 独立**的动态平铺 Wayland 合成器，README 明确它**不用 wlroots、libweston、kwin、mutter**，而是自己实现合成、动画、模糊、插件与 IPC；核心卖点是"**平铺效率 + 大量视觉特效 + 可插件的可定制性**"三件事同时给足。代价同样明确：**它只面向 Linux / Wayland 桌面**，追求前沿特性意味着配置与插件生态会随版本变动；许可为 BSD-3-Clause。本笔记未 clone、未构建、未运行、未复现。

- 状态：草稿
- 最近核验：2026-12-02（阅读 `main` 分支 `README.md`（4,240 字节）、文件清单（1343 项，ungh 下界）、`LICENSE`、ungh.cc / shields.io 元数据；**未 clone、未编译、未安装、未在 Wayland 会话中运行、未复现任何功能**）
- 适用范围：使用 Linux 桌面、想要"动态平铺 + 高度可定制外观"的进阶用户；做 Wayland 合成器 / 窗口管理 / 插件开发，想参考独立合成器实现的人。README 本身不含系统要求，按仓库与生态惯例需 Linux + Wayland + 可用的 GPU 驱动（判断，未实测）。

## 核心结论

**事实：**

- 官方描述（API 原文）：`Hyprland is an independent, highly customizable, dynamic tiling Wayland compositor that doesn't sacrifice on its looks.`
- README 开篇：**"100% independent"** 的动态平铺 Wayland 合成器；提供最新 Wayland 特性、高度可定制、"all the eyecandy"、强大插件、易用 IPC，并自称比其他合成器有更多 QoL 功能。
- 独立性（README 原文）：**"no wlroots, no libweston, no kwin, no mutter."**；同时"Special Thanks"里写 **wlroots "For powering Hyprland in the past"**，说明其早期曾依赖 wlroots、后转为自研。
- 视觉与动画：渐变边框、多种模糊、动画、发光、阴影；支持**自定义 bezier 与 spring 曲线**；配置保存后**立即重载**。
- 窗口模型：平铺 / 伪平铺 / 浮动 / 全屏；特殊工作区（scratchpads）；窗口组（tabbed 模式）；强大的窗口 / 显示器 / 图层规则；**完全动态工作区**。
- 布局：Dwindle、Scrolling、Master、Monocle、**Lua 自定义布局**、**插件自定义布局**；支持**按工作区指定布局**。
- 生态与接口：强大的插件支持 + **内置插件管理器**；**基于 socket 的 IPC**；全局快捷键可传给应用；原生 IME 与输入面板支持；tearing 支持以改善游戏性能。
- 开发取向（README 原文）：代码库"easily expandable and readable"、开发"fast and active"、"not afraid to provide bleeding-edge features"。
- 文档入口（README 链接）：安装、Quick Start、配置、贡献均指向 `wiki.hypr.land`；另有 CI、Issue、PR 与 Star 曲线链接。

**判断（未经实测）：**

- **"独立"是它的身份也是它的成本**：不依赖 wlroots/kwin/mutter 意味着合成、协议实现、动画与插件体系都要自己维护；好处是外观与行为可以做到别家难跟的程度，代价是与通用桌面生态（屏幕共享、输入法、门户、部分客户端兼容）的适配要自己补。
- **外观与平铺并非互斥**：README 把"渐变边框 / 模糊 / 发光 / 曲线动画"和"Dwindle / Master / Monocle 布局"放在同一卖点里，定位是"好看的效率桌面"，而不是极简 WM。
- **0.x 版本 + 前沿导向 = 配置会变**：最新 `v0.57.2`（2026-11-09），README 自述"bleeding-edge"，插件与配置语法随版本演进的风险高于成熟桌面环境；生产 / 日常使用宜锁版本并读对应 wiki。
- **社区规模大、贡献面广**：4 万+ Star、427 位贡献者、53 个开放 Issue，属于活跃的社区项目；但活跃也意味着讨论与变更密集。
- 可信度：README 主要是特性清单与文档入口，**不含安装步骤与硬件要求**；本文所有平台与运行前提均为仓库定位推断，**未实测**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [hyprwm/Hyprland](https://github.com/hyprwm/Hyprland) |
| 描述（API） | `Hyprland is an independent, highly customizable, dynamic tiling Wayland compositor that doesn't sacrifice on its looks.` |
| 许可证 | **BSD-3-Clause** |
| 主语言 | **C++ 96.5%**（shields.io `languages/top`，2026-12-02） |
| 技术栈 | C++ · 自研 Wayland 合成器（不依赖 wlroots / libweston / kwin / mutter）· 自绘动画与模糊 · socket IPC · 插件系统与 `hyprpm` · Lua 自定义布局；仓库另含 `hyprtester` / `tests` |
| 关注度 | **40834 Star / 2211 Fork / 147 关注**（ungh.cc，2026-12-02）；shields 报 **41k Star / 2.2k Fork** |
| 开放 Issue / 贡献者 | **53 开放 Issue**、**427 贡献者**（shields.io，2026-12-02） |
| 维护状态 | **2022-03-16 创建**；`pushedAt` 2026-11-29（ungh） |
| 默认分支 | `main` |
| 发行版 | **30 Release**（达 ungh 30 条上限，视为至少 30；最新 `v0.57.2` 2026-11-09） |
| 体积 | **1343 文件**（ungh 文件清单，属下界）；顶层 `src:1009`、`hyprtester:95`、`tests:83`、`.github:41`、`hyprpm:23` |

## 功能与形态

- **合成器本体**：独立实现的 Wayland 合成器，提供平铺 / 浮动 / 全屏窗口管理与多显示器、动态工作区。
- **视觉特效**：渐变边框、多类型模糊、发光、阴影、动画，以及可调的 bezier / spring 曲线。
- **布局系统**：Dwindle、Scrolling、Master、Monocle，另有 Lua 自定义布局与插件布局，可按工作区切换。
- **窗口组织**：特殊工作区（scratchpad）、窗口组 / tabbed 模式、窗口 / 显示器 / 图层规则。
- **扩展与自动化**：插件支持、内置 `hyprpm` 插件管理器、socket IPC、全局快捷键透传。
- **桌面细节**：配置保存即重载、原生 IME 与输入面板、tearing 支持。
- **工程配套**：`src` 千余文件、独立 `hyprtester` 与 `tests`、`.github` 工作流与 `hyprpm` 工具目录。

## 使用前需要注意

- **⚠️ 仅面向 Linux / Wayland，硬件与驱动是前置条件**：README 未列系统要求，但作为合成器必须在 Linux + Wayland + 可用 GPU 驱动下运行；NVIDIA 等专有驱动、老显卡与多 GPU 场景的兼容性需按 wiki 与社区经验单独确认。
- **⚠️ 0.x 且自述"bleeding-edge"**：`v0.57.2` 仍是 0.x，配置语法、插件 ABI 与默认行为都可能随版本变化；升级前应阅读对应版本的 wiki 与变更说明，日常使用建议锁版本。
- **⚠️ 插件与自定义布局引入第三方代码**：插件与 Lua / 插件布局由社区或本人编写，`hyprpm` 安装即把外部代码载入合成器进程；应只使用可信来源，并关注插件与主版本的兼容性。
- **⚠️ "独立"意味着生态适配要自己补**：不依赖 wlroots/kwin/mutter，屏幕共享、输入法、桌面门户、部分客户端的行为可能需额外配置；这类问题通常不在 README，而在 wiki 与 Issue 中。
- **⚠️ 高关注度不等于低风险**：4 万+ Star、427 贡献者、53 个开放 Issue，项目活跃但变更密集；追求稳定的工作环境应评估升级节奏。
- **⚠️ 本文未做任何实测**：**未 clone、未编译、未安装、未运行**，未验证任何特性、性能或兼容性；功能描述均来自 README 与文件清单。
- **⚠️ README 的横幅、徽章与画廊图片已改写为纯文本**：顶部 `assets/logo/header.svg` 横幅、若干 shields 徽章与 `./assets/prev1.png`～`prev3.png` 三张相对路径画廊图均未嵌入。

## 什么时候会再看

- 需要在 Linux 上搭一套"平铺 + 特效"的 Wayland 桌面，比较 Hyprland 与其他合成器时。
- 想研究"独立于 wlroots 的合成器如何实现动画、模糊、插件与 IPC"时。
- 遇到配置迁移、插件兼容或屏幕共享 / 输入法问题时，回查对应版本 wiki 与 Issue。
- 评估是否把一个日常桌面迁到 0.x、前沿导向的合成器时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同在 Linux 桌面，但一个是"桌面环境本身"、一个是 GNOME 里的应用**：[Kestrel：带整盘即时搜索的 GNOME 文件管理器](kestrel-带整盘即时搜索的GNOME文件管理器.md)——那篇是 GTK4 文件管理器，运行在既有桌面环境里；本篇是**提供桌面环境的 Wayland 合成器**，决定窗口如何排布与绘制。可对照"桌面上的应用"与"桌面底座"两层。
- **同为 Linux 图形工具，落点是"看图编辑"而非"窗口合成"**：[licasa：Linux 上的开源看图与图片编辑工具](licasa-Linux上的开源看图与图片编辑工具.md)——那篇解决图片查看与轻编辑；本篇解决窗口管理、合成与外观。可对照 Linux 桌面生态中"应用功能"与"桌面基础设施"的分工。
- **一个提供 Wayland 桌面，一个在桌面上读无障碍树**：[agent-desktop：给 AI Agent 用的桌面操作 CLI](agent-desktop-给AI-Agent用的桌面操作CLI.md)——那篇在 Linux 上通过 **AT-SPI** 读取并操作桌面 App，且明确支持 X11 或 Wayland；本篇正是可能承载这类 Agent 的 Wayland 合成器。可对照"被操作的桌面"与"操作桌面的工具"。

## 参考来源

- GitHub 仓库：<https://github.com/hyprwm/Hyprland>
- README / 许可：<https://github.com/hyprwm/Hyprland/blob/main/README.md>、<https://github.com/hyprwm/Hyprland/blob/main/LICENSE>
- 项目文档：<https://wiki.hypr.land/>
- 元数据来源：ungh.cc（`repos` / `releases` / `files`）与 shields.io 徽章，均于 2026-12-02 核验

以上信息核验于 2026-12-02：均按 `main` 分支 `README.md`、1343 项文件清单与 `LICENSE`、ungh.cc / shields.io 元数据整理。**未 clone、未安装、未运行**；功能描述除 README 明确表述外为文件清单推断，未独立验证。
