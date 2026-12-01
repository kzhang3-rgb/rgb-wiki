# VioletToolBox（紫罗兰工具箱）：面向安卓玩机的 Windows 多功能工具箱

> 一句话值得记住的取舍：**这是一个把"刷机 + Root + EDL 救砖 + 分区读写 + ROM 下载"等约 110 项安卓设备服务功能收进一个 Windows 桌面 GUI 的工具箱**，自述"国内目前功能最多的免费搞机工具箱"；它把 ADB / Fastboot / 高通 9008（EDL）等底层操作做成可视化界面，并自带若干**预编译二进制与内核模块**。**属设备系统改写类工具，本库只记元数据与结构、不写安装 / 使用步骤**。

- 状态：草稿
- 最近核验：2026-11-30（阅读 `main` 分支 `README.md`（143 行）、`LICENSE`、文件清单（240 项）与 ungh / shields 元数据；**未 clone、未编译、未下载 Release、未对有设备执行任何操作**）
- 适用范围：想了解"安卓玩机 / 刷机工具箱"这类工具**能力边界与目录结构**的人；想评估此类工具**捆绑的可执行文件与内核模块风险**的人。**本库只记元数据与结构，不提供任何操作步骤**。

## 核心结论

**事实：它是什么。** (`Smart-Paocai/VioletToolBox`) README 自述"**一款面向 Android 设备开发的多功能搞机工具箱，总功能约 110 项，是国内目前功能最多的免费搞机工具箱，支持大部分品牌的安卓设备**，几乎涵盖了所有常用的 ADB 和 Fastboot 功能"。README 按 17 个板块罗列能力：**设备连接 / 投屏 / 基本刷入 / 可视刷写 / 欧加线刷 / EDL 刷写 / 降级助手 / 模块专区 / 断点续传 / 文件传输 / 脱机修补 / 应用管理 / Android 通用工具 / Payload / 备份助手 / 刷机资源 / ROM 专区**。项目带**自有官网（`violettool.top`）与 Telegram 频道**，发布方式为 GitHub Release（用户下载完整发布包解压运行 `VioletToolBox.exe`）。

**事实：技术形态是一套 .NET/WPF 桌面应用。** 文件清单显示根目录为 `VioletToolBox.sln`，主工程 `VioletToolBox/SmartTool.csproj`；README 的构建段给出 `dotnet restore / build / publish`（**Windows 10/11 + .NET 8 SDK 或更高**），发布目标 `win-x64`。代码按功能分目录组织：`EdlDynamicSuper/`（动态分区 super 处理）、`EdlVersionInfo/`（`Ext4Reader` / `ErofsReader` / `LpMetadataParser` / `Lz4Decompressor`）、`KernelPatch/`、`LKM_Patch/`（多版本内核模块 `.ko`）、`SuperRepair/`（`SuperPackageAnalyzer` / `EmptySuperImageBuilder` / `FastbootService` / 云端包目录）、`Payload_Dumper_C#/`（含 `update_metadata.proto` 与 `BsDiff`），以及 `MainWindow.*.cs` 系列分部类（EdlFlash / FastbootGpt / OnePlusAutoRoot / SuperRepair / ColorOSAssistant 等）。

**事实：仓库内直接携带第三方可执行文件与内核模块。** 从文件清单可读到非源码产物：`kptools.exe`、`msys-2.0.dll`、`msys-z.dll`（KernelPatch 工具链）、`QSaharaServer.exe`（高通 Sahara 通信）、`aapt-arm-pie`、`aapt`、`avbtool`，以及 **`LKM_Patch/` 下 KernelSU / ReSukiSU / SukiSU_Ultra 三个分支、覆盖 android12–android17 的 `.ko` 内核模块**与 `ksud.exe`。这些是刷机 / Root 工具链里的常见组件，但**本库未审计其来源、完整性与签名**。

**判断：它更像"把一堆官方 / 社区小工具缝进一个 GUI 的聚合器"，而不是单一算法项目。** 价值在于**把分散的 ADB / Fastboot / EDL / Payload / 分区分析操作做成可视化流程**（对不熟悉命令行的玩机用户降低门槛）；代价是**工具链复杂、依赖原生二进制、且面向的都是"改设备系统状态"的高风险操作**。评价它时应把重点放在"**它捆绑了什么、来源是否可核**"上，而非功能数量本身。

**判断：本库收录它只作"设备服务类工具"的结构样本。** 它涉及刷机、解锁 / 回锁、Root（含 OnePlus 全自动 Root）、EDL 9008 读写、GPT / 分区擦写、AVB / 签名等**系统改写**能力——这类操作**可能触发厂商保修条款、账号风控与法律边界**。**本库只记元数据与结构、不写安装 / 使用步骤，也不对其安全性背书**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [Smart-Paocai/VioletToolBox](https://github.com/Smart-Paocai/VioletToolBox) |
| 描述（ungh） | 一款面向安卓开发的多功能玩机工具箱 |
| 许可证 | **GPL-3.0**（`LICENSE` 为 GNU GPL v3 全文；README 写明"GPL-3.0 或更高版本"） |
| 主语言 | shields `languages/top` 显示 **C#**（`name` 即语言名）；形态为 .NET 8 / WPF 桌面应用 |
| 关注度 | ungh **1,797 Star / 155 Fork**（2026-11-30；`watchers` 字段返回 1，**口径存疑**）；shields 同期 **1.8k Star / 155 Fork**、**2 贡献者、8 open Issue**（两源取整一致） |
| 创建 / 最近推送 | **2026-09-11 创建**；`pushedAt` **2026-11-11**、`updatedAt` 2026-11-30；shields `last-commit` "november"、`created-at` "september" |
| 默认分支 | **`main`** |
| Release | **2 个**（ungh `releases`）：`v3.7.0` 紫罗兰工具箱 V3.7.0（2026-10-05）、`v3.6.0`（2026-09-11） |
| 文件数 | **240**（ungh 清单；含 `VioletToolBox/` 主工程与 `Payload_Dumper_C#/` 子工程） |
| 形态 | Windows x64 桌面 GUI（WPF）+ 捆绑原生二进制（`kptools.exe` / `QSaharaServer.exe` / `avbtool` / `aapt` 等）+ 多版本内核模块 `.ko` |
| 外部入口 | 官网 <https://violettool.top/> · Telegram `@violettoolbox` |

## 功能与形态

- **设备连接与投屏**：识别设备状态、快捷重启 / 无线调试 / 槽位切换；基于 **scrcpy** 二次开发的投屏（虚拟按键、可调窗口 / 帧率 / 清晰度）。
- **刷写与线刷**：常规镜像刷入（`boot` / `init_boot` 等）、小米官方线刷、**欧加（OPPO / 一加）全量包与售后包线刷**（含 AB 通刷、FastbootD 修复、ARB 熔断检测、Super 修复、Payload 解包）。
- **EDL 刷写（高通 9008）**：Sahara / Firehose 通信、分区表读取、分区读 / 写 / 擦、恢复出厂、写 GPT、格式化 LUN、备份基带指纹与 GPT、强开 OEM 等。
- **可视刷写**：ADB / Fastboot / TWRP 模式下读取分区表并可视化读 / 写 / 擦，回读可生成 `.bin` 与 XML 刷写脚本。
- **脱机修补 / Root**：不依赖 Root 管理器修补 `boot` / `init_boot`，OnePlus 全自动 Root，制作 GKI 镜像、联想 AVB 签名、`vbmeta` 分析。
- **应用与模块管理**：应用列表读取、冻结 / 解冻、提取 APK、批量安装模块并自动隐藏 Root。
- **文件与备份**：ADB 批量传文件 / 装 APK、内部存储读取（根目录需 Root）、在线备份图片 / 视频 / 通讯录。
- **资源下载**：断点续传多线程下载 OPLUS ColorOS 动态 OTA 全量包；**ROM 专区**聚合 OPPO / OPLUS / realme / 魅族 / 联想 / 小米 / Redmi 的 OTA 卡刷包、线刷包与 Boot 镜像（另开放 ROM 专区 API，README 要求"合理使用"）。

## 使用前需要注意

- **⚠️ 属"设备系统改写"类敏感工具，本库只记元数据与结构、不写安装 / 使用步骤、不作背书。** 其功能覆盖刷机、解锁 / 回锁、Root、EDL 分区擦写、GPT 改写等，**可能使设备变砖、触发厂商保修与账号风控，并涉及法律 / 授权边界**；是否可用须自行判断合规性与风险。
- **⚠️ 仓库内捆绑预编译二进制与内核模块，来源与完整性未经审计。** `kptools.exe` / `msys-2.0.dll` / `QSaharaServer.exe` / `avbtool` / `aapt-arm-pie` 与 `LKM_Patch/` 下多版本 `.ko`（KernelSU / ReSukiSU / SukiSU_Ultra）均为**非源码产物**，本库**未核验其来源、签名与哈希**；下载运行前建议自行校验。
- **⚠️ 关注度与"维护人力"口径不一致。** 1.8k Star 但 shields 仅 **2 贡献者**、`pushedAt` 停在 2026-11-11（`updatedAt` 2026-11-30 仅表示仓库元数据/Star 变动）；**高关注度不等于持续维护**，勿只看 Star。
- **⚠️ 依赖官方发布包内的运行依赖。** README 明确"不要单独删除发布包内的 DLL、`exe`、`avbtool`、PEM 或其他运行依赖"，**从源码构建需额外把 `VioletToolBox-win-x64.zip` 依赖移动到 Release 目录才能运行**。
- **⚠️ ROM 专区 / 云端包依赖第三方接口。** README 提到 ROM 专区 API 向开发者开放、欧加线刷支持"从云端或本地 URL 提取镜像"，**这些外部接口的可用性与合规性本库未核实**。
- **⚠️ 本笔记仅阅读 `README.md`、`LICENSE`、文件清单与 ungh / shields 元数据；未 clone、未编译、未下载 Release、未运行任何命令、未对任何真实设备操作。**

## 什么时候会再看

- 想了解"**安卓玩机 / 刷机工具箱**"这类工具**按功能怎么分层组织**（连接 → 刷写 → EDL → 分区 → Root → 应用 / 文件 → 资源下载）时。
- 想研究"**把 ADB / Fastboot / EDL / Payload 等原生工具聚合进一个桌面 GUI**"的工程做法与目录结构时。
- 想评估此类工具**捆绑预编译二进制与内核模块的风险面**（来源可核性、签名、供应链）时。
- 想对照**移动端"设备层改动工具"的不同形态**时（见下"相关笔记"）。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同为"把平台 / 设备包还原成可分析形态"，层面不同**：[Apktool：Android APK 反编译与打包工具](Apktool-AndroidAPK反编译与打包工具.md)——那是**应用包层**的反编译 / 重打包（smali + 资源）；本篇是**设备 / 系统层**的刷写、分区与 Root 工具链。可对照"**改 APK**"与"**改设备系统状态**"两种深度。
- **同为"改设备识别 / 系统配置"，平台相对**：[GestaltX：给 iOS 改 MobileGestalt 设备配置的编辑器](GestaltX-给iOS改MobileGestalt设备配置的编辑器.md)——那是 **iOS 侧改设备配置缓存**（Region Code / 能力标志）；本篇是 **Android 侧的系统级刷写 / Root / EDL 工具箱**。两者都属"绕系统边界、改设备状态"，可对照两平台在**权限门槛与风险提示**上的差异（**两篇均为敏感工具，本库只记元数据与结构、不作背书**）。
- **同为"安卓设备层的特殊改动"**：[Nrfr：免 Root 修改 SIM 卡国家码](Nrfr-免Root修改SIM卡国家码.md)——那篇是**免 Root** 借助 Shizuku 改 SIM 国家码；本篇是**需要更高权限 / 刷写**的整机工具箱。可对照"**最小侵入的免 root 改法**"与"**重型刷写工具链**"两种路线。

## 参考来源

- 项目仓库与 README（143 行）：<https://github.com/Smart-Paocai/VioletToolBox>
- 许可证：`LICENSE`（GNU GPL v3 全文）
- Release：`v3.7.0`（2026-10-05）、`v3.6.0`（2026-09-11）
- 外部入口：官网 <https://violettool.top/> · Telegram `@violettoolbox`
- 元数据与徽章：ungh（<https://ungh.cc/repos/Smart-Paocai/VioletToolBox>）与 shields.io，核验于 2026-11-30

以上信息核验于 2026-11-30（仅阅读 `main` 分支 `README.md`（143 行）、`LICENSE`、文件清单（240 项）与 ungh / shields 元数据；**未 clone、未编译、未下载 Release、未运行任何命令、未对任何真实设备执行任何操作**）。
