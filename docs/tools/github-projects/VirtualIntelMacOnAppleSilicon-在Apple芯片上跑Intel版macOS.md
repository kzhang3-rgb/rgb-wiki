# VirtualIntelMacOnAppleSilicon：在 Apple 芯片上跑 Intel 版 macOS（自带图形加速的混合虚拟化）

> 记录一个在 Apple 芯片（Apple Silicon）Mac 上跑 **Intel 版 macOS（Tiger 10.4 → Big Sur 11）**并带图形加速的项目：自家 Hybrid Hypervisor 把 x86 翻译到 AArch64，OpenGL / Metal 加速；值得记的是它在**图形加速**与**账号安全边界**上的取舍，也要记住部分致谢组件**具内核补丁背景**、README 建议"把仓库交给编码 Agent 现场诊断"。

- 状态：草稿
- 最近核验：2026-11-24（阅读默认分支 `main` 上的 `README.md` 全文与文件清单、`LICENSE`、Release 列表，用 ungh.cc 与 shields.io 取元数据；**未 clone、未构建、未运行、未安装任何 Guest 系统**）
- 适用范围：**主机需较新的 macOS（README 提到 macOS 27 / 26 / 15）且为 Apple 芯片**；Guest 为 Intel 版 macOS（Tiger 10.4 至 Big Sur 11）

## 核心结论

**事实：它用自研的混合虚拟化方案，在 Apple 芯片上运行 Intel 版 macOS。** README 自述核心是 **Hybrid Hypervisor**：把 **x86 指令翻译到 AArch64**，再借助 **Hypervisor.framework** 运行；**该 hypervisor 部分以 MIT 单独授权**。支持 **OpenGL / Metal 图形加速**；构建产物为 **Universal app**（在 Intel 主机上接近原生）。

**事实：它明确划出账号安全边界。** README **明示不支持在 Guest 里登录 iCloud / Apple 账号**，理由是**防止锁号**——这是它少见的、主动写清的"已知危险操作"。

**事实：README 把"交给编码 Agent 排障"写进了说明。** README 建议把仓库交给 **Codex / Claude Code** 之类工具进行现场诊断；异常时还建议临时卸载 **Ammonia**（一个系统扩展 / 注入类组件）。

**判断：它的阅读价值主要在"在受控宿主上跑旧版系统 + 图形加速"的实现思路。** 需要额外注意两点：① 其**致谢名单里包含 Lilu / OpenCore / VoodooHDA / EDK II 等**——这些是**内核补丁 / 引导与驱动注入生态**的组件，**它们在本项目里的角色需以源码为准**，本笔记只记录"出现在致谢中"这一事实；② 它**不是黑苹果**（不是把 macOS 装到非 Apple 硬件上），而是**在 Apple 芯片 Mac 上虚拟化 Intel 版 macOS**，类别不同。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [nfzerox/VirtualIntelMacOnAppleSilicon](https://github.com/nfzerox/VirtualIntelMacOnAppleSilicon) |
| 许可证 | **MIT**（根目录 `LICENSE`）；README 说明**内置 Hybrid Hypervisor 部分以 MIT 单独授权** |
| 主语言 | shields.io 报 **C 39.5%** |
| 关注度 | **615 Star / 31 Fork / 8 关注**（ungh.cc）与 **约 730 Star / 约 37 Fork**（shields.io）；**20 个开放 Issue / 7 位贡献者**（2026-11-24；两源 Star / Fork 不一致，分别记录） |
| 维护状态 | **2026-10-19 创建**；`pushedAt` **2026-11-12**；默认分支 `main` |
| 发行版 | ungh 返回 **5 条 Release**（可能被截断，按下界看待）；最新 **`2.2.1`**（2026-11-18） |
| 仓库文件 | `main` **24,121 项**（ungh.cc 文件清单，**可能不完整，仅作下界**；**体量极大，clone 成本高**） |
| 致谢（部分） | QEMU、Lilu、OpenCore、UTM、VoodooHDA、EDK II、Samba、libusb、XZ Utils 等 |

## 功能与形态

- **主机要求**：Apple 芯片 Mac；README 提到主机需 **macOS 27 / 26 / 15**（按具体版本说明）。
- **Guest 范围**：Intel 版 macOS，**Tiger 10.4 至 Big Sur 11**。
- **图形**：OpenGL / Metal 加速。
- **构建产物**：Universal app（Intel 主机近乎原生）。
- **安全边界**：**明示不支持 Guest 内登录 iCloud / Apple 账号**（防锁号）。
- **排障建议**：README 建议用 Codex / Claude Code 现场诊断；异常时建议临时卸载 **Ammonia**。

## 使用前需要注意

- **⚠️ 属虚拟化 / 图形加速，非黑苹果**：与本库黑苹果类笔记类别不同——本篇是在 **Apple 芯片 Mac 上虚拟化 Intel 版 macOS**。
- **⚠️ 致谢含内核补丁 / 引导生态组件**：Lilu、OpenCore、VoodooHDA、EDK II 等出现在致谢中；**它们在本项目里的具体角色需以源码为准**，本笔记只记录该事实，不展开其用法。
- **⚠️ 明确禁止 Guest 内登录 Apple 账号**：README 明示"不支持登录 iCloud / Apple 账号（防锁号）"，**请勿在 Guest 内登录**。
- **⚠️ 涉及系统级扩展组件**：README 提到异常时建议临时卸载 **Ammonia**（注入 / 扩展类），说明其运行会触及较深的系统层。
- **⚠️ 主机系统版本要求较高**：README 提到 macOS 27 / 26 / 15，**旧系统可能不可用**。
- **⚠️ 仓库体量极大**：文件清单 **24,121 项**，clone 成本高。
- **⚠️ 关注度两源不一致**：ungh 报 615★ / 31🍴，shields 报约 730★ / 约 37🍴，**本笔记分别记录，不合并**。
- **本笔记未做任何实测**：未 clone、未构建、未运行、未安装任何 Guest 系统；所有功能描述均取自 README 与第三方元数据，**未独立验证**。

## 什么时候会再看

- 想参考"**在 Apple 芯片上通过 x86→AArch64 翻译 + Hypervisor.framework 运行 Intel 版系统**"的技术方案时。
- 想参考"**旧版 macOS 的图形加速（OpenGL / Metal）如何在虚拟化里实现**"时。
- 想参考"**README 主动写明不支持的危险操作（登录 Apple 账号）**"这类风险交代写法时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同为"在受限平台上运行另一套系统"**：[Henge：在 iPhone 和 iPad 上模拟 macOS](Henge-在iPhone和iPad上模拟macOS.md)、[LinuxRunner：在 iPhone 上跑 ARM64 Linux 用户态](LinuxRunner-在iPhone上跑ARM64-Linux用户态.md)——三者都在"非原生环境跑另一套操作系统"，可对照"虚拟化 / 模拟 + 图形路径"的不同实现层级。
- **同为本库"系统配置改写 / 引导生态"边缘类别**：可对照 [phoenix-hackintosh-toolkit：机械革命翼龙 15 Pro 的黑苹果调优笔记](phoenix-hackintosh-toolkit-机械革命翼龙15pro的黑苹果调优笔记.md)（黑苹果，类别不同）——可对照"在 Apple 硬件上虚拟化"与"把 macOS 装到非 Apple 硬件"两条完全不同的路线。
- **同为跨平台模拟 / 虚拟化**：[RetroArch：跨平台模拟器前端](RetroArch-跨平台模拟器前端.md)、[apkstart：Windows 上双击即装的安卓应用运行器](apkstart-Windows上双击即装的安卓应用运行器.md)——可对照"翻译 / 模拟 / 兼容层"的不同取舍。

## 参考来源

- 仓库主页与 `README.md`（`main` 分支，核验日期 2026-11-24）：https://github.com/nfzerox/VirtualIntelMacOnAppleSilicon
- 许可：根目录 `LICENSE`（MIT；Hybrid Hypervisor 部分单独以 MIT 授权）
- 元数据（Star / Fork / 关注 / Issue / 贡献者 / 创建与推送时间 / 默认分支 / Release 列表 / 文件清单）：ungh.cc 的 `repos` / `releases` / `files` 接口与 shields.io 徽章，均于 2026-11-24 核验

以上信息核验于 2026-11-24：仓库内容、Star 数与 Release 列表可能变化。**未 clone、未构建、未运行、未安装任何 Guest 系统**；文中所有功能描述均为 README 与第三方元数据自述，本笔记未独立验证。
