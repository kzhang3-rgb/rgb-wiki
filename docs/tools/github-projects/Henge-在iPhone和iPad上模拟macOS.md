# Henge：在 iPhone 和 iPad 上模拟 macOS（自研 arm64 JIT + 自研 MMU）

> 记录一个在 iPhone / iPad 上**模拟 macOS** 的项目：自研 arm64 JIT 与自研 MMU / 设备层，**不用 QEMU 或 Virtualization.framework**，虚拟 GPU 用 Metal 重放。**属"iOS 侧载 + JIT 突破"类别，本库只记录元数据与结构，不写安装或使用步骤**；需注意它**依赖 SideStore / AltStore / TrollStore / 越狱等侧载与 JIT 工具**、**目前只在 iPhone 17 Pro 实测**，以及**因组合 GPL 作品而无法上 App Store**。

- 状态：草稿
- 最近核验：2026-11-24（阅读默认分支 `main` 上的 `README.md` 全文与文件清单、`LICENSE`、Release 列表，用 ungh.cc 与 shields.io 取元数据；**未 clone、未构建、未侧载、未运行、未越狱任何设备**）
- 适用范围：**iOS / iPadOS 17+，A14 / M1 及以上**；**JIT 必需**；安装依赖侧载工具

## 核心结论

**事实：它用自研的模拟器在 iOS 上跑 macOS，而非套壳现有方案。** README 自述使用**自研 arm64 JIT + 自研 MMU 与设备层**，**不用 QEMU、也不用 Virtualization.framework**；虚拟 GPU **用 Metal 重放**实现。

**事实：系统镜像由设备自行下载恢复，项目"不解密不打补丁"。** README 说明设备会**自行下载并恢复 Apple restore image**，项目**不解密、不打补丁**——这是它主动划出的做法边界。

**事实：安装与运行都依赖"侧载 + JIT"工具链。** 安装方式：用 **SideStore / AltStore 侧载 `Henge.ipa`**，或用 **TrollStore / TrollStore Lite 安装 `Henge.tipa`**。**JIT 必需**，获取途径包括：**StikDebug**、**TrollStore（止于 iOS 17.0）**、**TrollStore Lite（需越狱）**、**越狱环境**、或 **iOS 26+ 的内建 StikJIT 助手**。

**事实：README 如实列了未验证项与限制。** 目前**只在 iPhone 17 Pro 实测，iPad 支持尚未在真机验证**；约需 **43 GB 空闲空间**（macOS Sequoia）；内存 4 / 6 / 8 GB；已知限制含 **"macOS 内登录 Apple 账号验证失败"**。

**事实：因组合 GPL 作品而无法上 App Store。** 许可证说明其**编译进 usbmuxd 与 Husk 的代码，组合成 GPL 作品，无法上 App Store**；项目许可为 **GPL-2.0-or-later**。

**判断：它的阅读价值主要在"不依赖现成虚拟化框架、自研 JIT / MMU 在 iOS 上跑 macOS"的技术路线。** 按本库长期原则，**此类"越狱 / 侧载 / JIT 突破"类别只记录元数据与结构，不写任何安装或使用步骤**。需要额外记住：**它能用的前提是拿到 JIT 权限**，而拿到 JIT 的手段（TrollStore / 越狱 / StikDebug）本身就是平台边界之外的途径，**稳定性与合规性都取决于这些外部工具**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [Leviidev/Henge](https://github.com/Leviidev/Henge) |
| 许可证 | **GPL-2.0-or-later**（根目录 `LICENSE`）；README 说明因编译进 usbmuxd 与 Husk 代码而**组合成 GPL 作品，无法上 App Store** |
| 主语言 | shields.io 报 **C 50.2%** |
| 关注度 | **2,621 Star / 238 Fork / 13 关注**（ungh.cc）与 **约 2.6k Star**（shields.io）；**56 个开放 Issue / 19 位贡献者**（2026-11-24；两源 Star 口径不同，取近似值） |
| 维护状态 | **2026-11-02 创建**；`pushedAt` **2026-11-15**；默认分支 `main` |
| 发行版 | ungh 返回 **3 条 Release**（可能被截断，按下界看待）；最新 **`0.3`**（2026-11-10） |
| 仓库文件 | `main` **954 项**（ungh.cc 文件清单，**可能不完整，仅作下界**） |
| 构建依赖 | README 说明**需从 Husk checkout 取依赖** |

## 功能与形态

- **核心**：自研 arm64 JIT + 自研 MMU / 设备层（不用 QEMU、不用 Virtualization.framework）。
- **图形**：虚拟 GPU 用 **Metal 重放**。
- **系统镜像**：设备自行下载并恢复 Apple restore image（**不解密、不打补丁**）。
- **输入**：触摸映射为 **Magic Trackpad 2 手势**。
- **外接显示**：支持 USB-C 视频外接显示器（README 称 iPhone 17 Pro / iOS 27 已由用户确认）。
- **安装 / JIT**：SideStore / AltStore 侧载 `.ipa`，或 TrollStore / TrollStore Lite 安装 `.tipa`；**JIT 必需**（StikDebug / TrollStore（止于 iOS 17.0）/ TrollStore Lite（需越狱）/ 越狱 / 内建 StikJIT 助手（iOS 26+））。
- **资源要求**：约 **43 GB** 空闲空间；内存 4 / 6 / 8 GB。

## 使用前需要注意

- **⚠️ 属"iOS 侧载 + JIT 突破"类别（本库只记录元数据与结构，不提供安装或使用步骤）**：运行前提是取得 JIT 权限，途径（TrollStore / 越狱 / StikDebug）本身在平台边界之外。
- **⚠️ 依赖侧载与越狱类工具**：安装与运行都要借助 **SideStore / AltStore / TrollStore / TrollStore Lite / StikDebug / 越狱**；**这些工具的可用性与合规性自负**。
- **⚠️ 硬件与实测范围有限**：**只在 iPhone 17 Pro 实测，iPad 支持尚未在真机验证**；需 **A14 / M1 及以上**、**iOS / iPadOS 17+**。
- **⚠️ 明确列出的限制**：**macOS 内登录 Apple 账号验证失败**；约需 **43 GB** 空闲空间；内存上限 8 GB。
- **⚠️ 组合 GPL 作品，无法上 App Store**：README 说明因编译进 usbmuxd 与 Husk 代码而**组合成 GPL 作品**，不能上架 App Store。
- **⚠️ 项目很新**：**2026-11-02 创建**，核验时仅约三周；**3 条 Release、56 个开放 Issue**，成熟度需随时间观察。
- **⚠️ 构建需外部依赖**：需从 **Husk** checkout 取依赖，**不是单仓库即可构建**。
- **本笔记未做任何实测**：未 clone、未构建、未侧载、未运行、未越狱任何设备；所有功能描述均取自 README 与第三方元数据，**未独立验证**。

## 什么时候会再看

- 想参考"**不依赖 QEMU / Virtualization.framework，自研 JIT 与 MMU 在 iOS 上运行另一套系统**"的技术路线时。
- 想参考"**虚拟 GPU 用 Metal 重放**"的实现思路时。
- 想参考"**README 如实列出未验证平台（iPad）与已知限制（Apple 账号登录失败）**"的写法时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同为"在 iPhone 上跑另一套系统"**：[LinuxRunner：在 iPhone 上跑 ARM64 Linux 用户态](LinuxRunner-在iPhone上跑ARM64-Linux用户态.md)——本篇模拟 **macOS**、**JIT 必需**；那篇跑 **ARM64 Linux 用户态**、**JIT 可选**。两篇同属"iOS 侧载 / JIT"类别，可对照"模拟 vs 兼容层""JIT 必需 vs 可选"的差异。
- **同为"在受限平台上虚拟化另一套系统"**：[VirtualIntelMacOnAppleSilicon：在 Apple 芯片上跑 Intel 版 macOS](VirtualIntelMacOnAppleSilicon-在Apple芯片上跑Intel版macOS.md)——那是**在 Apple 芯片 Mac 上虚拟化**，本篇是**在 iPhone 上模拟**；可对照两者对图形加速与账号安全边界的处理。

- **同属"iOS 侧载 / 在 iOS 上跑非本平台内容"**：[NX2Apple：把 Switch 游戏装进 iPhone 的一键构建应用](NX2Apple-把Switch游戏装进iPhone的一键构建应用.md)——那是把 **Switch 游戏**装进 iPhone（需自备游戏文件、属**侧载合规敏感类别**）；本篇是**在 iPhone / iPad 上模拟 macOS**（JIT 必需）。可对照两端"把别的平台内容跑上 iOS"的侧载与 JIT 依赖。

## 参考来源

- 仓库主页与 `README.md`（`main` 分支，核验日期 2026-11-24）：https://github.com/Leviidev/Henge
- 许可：根目录 `LICENSE`（GPL-2.0-or-later；README 说明组合 GPL 作品、无法上 App Store）
- 元数据（Star / Fork / 关注 / Issue / 贡献者 / 创建与推送时间 / 默认分支 / Release 列表 / 文件清单）：ungh.cc 的 `repos` / `releases` / `files` 接口与 shields.io 徽章，均于 2026-11-24 核验

以上信息核验于 2026-11-24：仓库内容、Star 数与 Release 列表可能变化。**未 clone、未构建、未侧载、未运行、未越狱任何设备**；文中所有功能描述均为 README 与第三方元数据自述，本笔记未独立验证。**本库对此类越狱 / 侧载 / JIT 突破工具只记录元数据与结构，不提供安装或使用指引。**
