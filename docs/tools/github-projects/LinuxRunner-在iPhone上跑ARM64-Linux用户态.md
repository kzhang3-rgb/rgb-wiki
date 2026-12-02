# LinuxRunner：在 iPhone 上跑 ARM64 Linux 用户态（自研解释器 + 可选 JIT）

> 记录一个在 iPhone / iPad 上跑 **ARM64 Linux 用户态与桌面**的项目：自研指令解释器 + 可选 JIT + 兼容层，**不引导 Linux 内核**、**无需越狱**、**JIT 可选**；内置 10 个发行版与 6 种 Modes。**属"iOS 侧载 + 可选 JIT"类别，本库只记录元数据与结构，不写安装或使用步骤**；需注意它**派生自 iSH**、**许可组合复杂（GitHub 无法识别）**，以及 GPU 帧率数据**系维护者观察、非受控基准**。

- 状态：草稿
- 最近核验：2026-11-24（阅读默认分支 `main` 上的 `README.md` 全文（约 26.5 KB）与文件清单、`LICENSE.md` / `LICENSE.IOS` / `licenses/`、Release 列表，用 ungh.cc 与 shields.io 取元数据；**未 clone、未构建、未侧载、未运行、未复现任何基准**）
- 适用范围：**iPhone / iPad**（用 Sideloadly / AltStore Classic 侧载 IPA）；**无需越狱，JIT 可选**

## 核心结论

**事实：它不是"全系统虚拟化"，而是"用户态 Linux"。** README 自述核心是**自研指令解释器 + 可选 JIT + 兼容层**，**不引导 Linux 内核**、**不是全系统虚拟化**；**无需越狱**、**JIT 可选**。自称**比 UTM 快 10–15×**（项目自述）。

**事实：它内置 10 个发行版与 6 种 Modes。** 发行版（README 列出）：Debian 13、Ubuntu 24.04、Zorin 18、Pop!_OS 24.04、Void、Arch Linux ARM、Fedora 44、Kali 2026.3、Alpine 3.24、以及**实验性 SteamOS ARM64**。Modes：**Agent Mode**（Claude Code / Codex CLI / OpenCode）、**RDP**、**SSH:2222**、**Liftoff**、**Pocket Cloud**、**Arcadia**（RetroArch，README 说明**不含游戏**）。另有 **DeX Mode** 支持外接显示。

**事实：GPU 路径是一条多级翻译链。** README 描述为：**Linux 图形 API → guest Mesa / virgl → virglrenderer → ANGLE → Apple Metal**。维护者报告的帧率（**iPhone 16 Pro / iOS 27.2，Hyprland 软件渲染约 10 FPS、Metal 55–60 FPS**）**自称是观察、非受控基准**。

**事实：它派生自 iSH。** README 说明派生自 **iSH（Theodore Dubois）**，经 **ios-linuxkit（Rui Carmo）**；bundle id 为 `dev.linuxrunner.app`；并**提示 Kali 只用于合法开发 / 诊断 / 授权安全研究，且无内核 / systemd、监视模式等不可用**。

**事实：许可组合复杂，GitHub 无法识别。** 仓库含 `LICENSE.IOS`、`LICENSE.md`、`licenses/` 目录、`SOURCE_DISTRIBUTION.txt`、`SOURCE_ORIGIN.txt`、`THIRD_PARTY_NOTICES.md`——**许可分层，shields 报 `not identifiable by github`**。

**判断：它的阅读价值主要在"**自研用户态兼容层 + 可选 JIT**"的路线，以及"**在一台手机上装多发行版 + 多种远程 / Agent 接入模式**"的产品组织。** 按本库长期原则，**此类 iOS 侧载 / 可选 JIT 类别只记录元数据与结构，不写安装或使用步骤**；需要额外记住：**帧率等性能数字为维护者自述观察，非受控基准**，且**Kali 相关能力在没有内核 / systemd 的前提下有实质限制**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [mxhm11cr/LinuxRunner](https://github.com/mxhm11cr/LinuxRunner) |
| 许可证 | **许可组合、GitHub 无法识别**（shields 报 `not identifiable by github`）；仓库含 `LICENSE.md` + `LICENSE.IOS` + `licenses/` 目录 + `SOURCE_DISTRIBUTION.txt` + `SOURCE_ORIGIN.txt` + `THIRD_PARTY_NOTICES.md`，**分层且复杂**，使用前须逐一核对 |
| 主语言 | shields.io 报 **C 45.3%** |
| 关注度 | **1,140 Star / 75 Fork / 10 关注**（ungh.cc）与 **约 1.1k Star**（shields.io）；**3 个开放 Issue / 1 位贡献者**（2026-11-24；Star 取近似值） |
| 维护状态 | **2026-10-25 创建**；`pushedAt` **2026-11-18**；默认分支 `main` |
| 发行版 | ungh 返回 **5 条 Release**（可能被截断，按下界看待）；最新 **`v1.1.2`**（2026-11-15） |
| 仓库文件 | `main` **1,652 项**（ungh.cc 文件清单，**可能不完整，仅作下界**）；根目录含 `Gemfile`、`meson.build` 等构建文件 |
| 来源 | 派生自 **iSH（Theodore Dubois）**，经 **ios-linuxkit（Rui Carmo）**；bundle id `dev.linuxrunner.app` |

## 功能与形态

- **核心**：自研指令解释器 + 可选 JIT + 兼容层（**不引导内核、非全系统虚拟化**）。
- **发行版**（10 个）：Debian 13、Ubuntu 24.04、Zorin 18、Pop!_OS 24.04、Void、Arch Linux ARM、Fedora 44、Kali 2026.3、Alpine 3.24、**实验性 SteamOS ARM64**。
- **Modes**（6 种）：Agent Mode（Claude Code / Codex CLI / OpenCode）、RDP、SSH:2222、Liftoff、Pocket Cloud、Arcadia（RetroArch，**不含游戏**）。
- **显示**：DeX Mode 外接显示。
- **GPU 路径**：Linux 图形 API → guest Mesa / virgl → virglrenderer → ANGLE → Apple Metal。
- **资源控制**：README 提供 CPU / 内存配额表。
- **安装**：Sideloadly / AltStore Classic 侧载 IPA。

## 使用前需要注意

- **⚠️ 属"iOS 侧载 + 可选 JIT"类别（本库只记录元数据与结构，不提供安装或使用步骤）**：需侧载 IPA；**JIT 为可选**（与"JIT 必需"的项目不同）。
- **⚠️ 许可分层且 GitHub 无法识别**：`LICENSE.md` + `LICENSE.IOS` + `licenses/` + `SOURCE_*` + `THIRD_PARTY_NOTICES.md` 组合，**使用前须逐一核对**。
- **⚠️ 不是完整 Linux**：**不引导内核**，README 明示**无内核 / systemd**，**监视模式等不可用**；需要内核特性的场景不可用。
- **⚠️ Kali 只限合法用途**：README 提示 Kali 仅用于**合法开发 / 诊断 / 授权安全研究**；且因无内核 / systemd，**许多安全工具能力受限**。
- **⚠️ 性能数字为自述观察**：帧率（约 10 FPS 软件 / 55–60 FPS Metal）与"比 UTM 快 10–15×"均为**维护者观察、非受控基准**，**本笔记未复现**。
- **⚠️ 派生项目，来源链需知晓**：派生自 **iSH**，经 **ios-linuxkit**；上游许可与义务需自行核对。
- **⚠️ 单贡献者项目**：**1 位贡献者 / 3 个开放 Issue**；2026-10 创建，**很新**。
- **本笔记未做任何实测**：未 clone、未构建、未侧载、未运行、未复现任何基准；所有功能描述均取自 README 与第三方元数据，**未独立验证**。

## 什么时候会再看

- 想参考"**在 iOS 上以用户态兼容层（非全系统虚拟化）运行 ARM64 Linux**"的路线时。
- 想参考"**在一台设备里装多发行版 + 多种接入模式（Agent / RDP / SSH / 外接显示）**"的产品组织时。
- 想参考"**图形栈多级翻译（Mesa / virgl → virglrenderer → ANGLE → Metal）**"的路径时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同为"在 iPhone 上跑另一套系统"，形态不同**：[Henge：在 iPhone 和 iPad 上模拟 macOS](Henge-在iPhone和iPad上模拟macOS.md)——那篇模拟 **macOS**、**JIT 必需**；本篇跑 **ARM64 Linux 用户态**、**JIT 可选**。两篇同属"iOS 侧载 / JIT"类别，可对照"模拟 vs 兼容层""JIT 必需 vs 可选"。
- **同为"在受限平台上运行另一套系统"**：[VirtualIntelMacOnAppleSilicon：在 Apple 芯片上跑 Intel 版 macOS](VirtualIntelMacOnAppleSilicon-在Apple芯片上跑Intel版macOS.md)——可对照"虚拟化 / 模拟 / 用户态兼容层"三种不同层级。
- **同为终端 / 远程接入取向**：[apkstart：Windows 上双击即装的安卓应用运行器](apkstart-Windows上双击即装的安卓应用运行器.md)、[iPhoneMirror：Windows 上投屏并反控 iPhone](iPhoneMirror-Windows上投屏并反控iPhone.md)——可对照"手机 × 电脑"两类互联做法。
- **同为"在手机上跑 Linux 用户态"，宿主与桌面化程度不同**：[Open Android DeX](open-android-dex-把安卓手机变成桌面并跑Ubuntu与Docker.md)——那篇在 Android 上用 **proot** 跑 Ubuntu 24.04 XFCE，并把它接进桌面窗口、附带 QEMU Docker 与浏览器远程访问；本篇是在 **iPhone** 上跑 ARM64 Linux 用户态。可对照"无 root / 无越狱"约束下两端的运行时与可用性边界。

## 参考来源

- 仓库主页与 `README.md`（`main` 分支，约 26.5 KB；核验日期 2026-11-24）：https://github.com/mxhm11cr/LinuxRunner
- 许可与来源文件：`LICENSE.md`、`LICENSE.IOS`、`licenses/`、`SOURCE_DISTRIBUTION.txt`、`SOURCE_ORIGIN.txt`、`THIRD_PARTY_NOTICES.md`
- 元数据（Star / Fork / 关注 / Issue / 贡献者 / 创建与推送时间 / 默认分支 / Release 列表 / 文件清单）：ungh.cc 的 `repos` / `releases` / `files` 接口与 shields.io 徽章，均于 2026-11-24 核验

以上信息核验于 2026-11-24：仓库内容、Star 数与 Release 列表可能变化。**未 clone、未构建、未侧载、未运行、未复现任何基准**；文中所有功能描述与性能数字均为 README 与第三方元数据自述，本笔记未独立验证。**本库对此类 iOS 侧载 / 可选 JIT 工具只记录元数据与结构，不提供安装或使用指引。**
