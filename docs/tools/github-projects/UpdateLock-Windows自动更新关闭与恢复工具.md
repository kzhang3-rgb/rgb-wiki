# UpdateLock：Win7/10/11 原生单文件 Windows 自动更新关闭与恢复工具

> 记录这个用**原生 C++/Win32 写的单文件 EXE**（`hhht110/UpdateLock`，shields 报 **C++ 98.9%**）——它自动识别 Windows 7 / 10 / 11 或 Windows Server 2016，用**对应的注册表策略与（仅 Win7 的）`wuauserv` 服务**来关闭 Windows 自动更新，并支持一键恢复。第一句先记三件事：**它是"改系统更新策略 + 停服务"的系统级工具——需要 UAC 管理员权限，改前会备份原始状态并支持回滚**；**仓库没有 `LICENSE` 文件（shields 报 `not specified`），是"无许可证"状态**；**`pushedAt` 停在 2026-10-11，README 自述 Win7 / Win11 / Server 2016 未在本次发布完成实机全流程验证**。**本库只记其元数据与结构，不写任何关闭 / 恢复操作步骤；未 clone、未编译、未运行。**

- 状态：草稿
- 最近核验：2026-11-27（阅读 `main` 分支 `README.md`、文件清单（11 项，下界）、ungh 元数据与 shields.io 徽章；**`LICENSE` 抓取失败，故"无许可证"结论以 shields 的 `not specified` 与文件清单无 `LICENSE` 为准**；**未 clone、未编译、未运行、未下载 Release、未执行任何注册表 / 服务 / 策略变更**）
- 适用范围：**Win7 SP1 / Win10 / Win11 / Windows Server 2016**（README 自述 `/MT` 静态 CRT、原生 Win32 x86 EXE 可直接运行）；从源码构建需 **Visual Studio Build Tools、MSVC v141 工具链与 Windows 10 SDK 19041**；**本篇只记元数据与 README 所述策略，不含操作步骤**

## 核心结论

**项目自述（事实）**：描述为 `Win7/10/11 原生单文件 Windows 自动更新关闭与恢复工具`。README 一句话——"一个原生 C++/Win32 单文件工具，自动识别 Windows 7、Windows 10、Windows 11 或 Windows Server 2016，并使用对应策略关闭 Windows Update"。

**五个最该记住的点：**

1. **它靠"注册表策略 + 按系统停服务"关闭更新，而非改系统文件。** 注册表一律走 **Win32 Registry API**、Win7 的 `wuauserv` 走 **SCM API**；README 强调**不调用 PowerShell、CMD、`reg.exe` 或 `sc.exe`**。
2. **关闭范围按系统分档，并刻意收窄。** **Win7** 只处理 `NoAutoUpdate`、`DisableWindowsUpdateAccess` 且**停止并禁用 `wuauserv`**，**不碰** BITS、CryptSvc、TrustedInstaller、SoftwareDistribution、Catroot2 或系统文件；**Win10/11** 处理原六项策略（`ExcludeWUDriversInQualityUpdate`、`SetUpdateNotificationLevel`、`UpdateNotificationLevel`、`NoAutoUpdate`、`NoAutoRebootWithLoggedOnUsers`、`AUOptions`），2.1 起另加 `SetDisableUXWUAccess=1`，但**不停止** `wuauserv`、BITS、UsoSvc、WaaSMedicSvc 或 Update Orchestrator。
3. **"恢复"以"改前备份原始状态"为前提。** README 称修改前保存原始状态，支持**一键恢复、写入后回读验证和失败回滚**；备份写在 `%ProgramData%\UpdateLock\` 下的若干 `*-backup-v1.txt`（Win7 为 `windows7-original-state-v1.txt`）。`AUOptions` 是**关闭时删除、恢复时按原状态还原**。
4. **还有一个独立开关：Win10 禁止升级到 Win11。** 该功能与自动更新控制独立，只写入 `ProductVersion=Windows 10`、`TargetReleaseVersion=1`、`TargetReleaseVersionInfo=当前功能版本`；功能版本按 `RtlGetVersion` 的真实 Build 与 `DisplayVersion` / `ReleaseId` 交叉校验（支持 1507–22H2），**未知 Build 拒绝写入**。
5. **它是无签名的单文件发行 + 无许可证仓库。** 发布包只分发一个文件（`Win7-10-11自动更新关闭工具v3.3.exe`），README 提示从 Releases 下载并用 SHA-256 校验；同时明说 v3.3 EXE 未用**受信任 Authenticode 证书**签名，Windows 可能提示"未知发布者"或 SmartScreen 警告。**仓库无 `LICENSE` 文件。**

**我的判断（未经实测）**：这是一个**目标极窄、形态干净**的 Windows 系统工具——**单文件、无运行时依赖、不用外部命令、改前备份并支持回滚**，在"关闭自动更新"这个具体需求上，比"改一堆服务 + 删目录"的粗暴做法克制（README 明确划出了不动的组件清单）。**但风险集中在两点**：一是**它没有许可证**——无 `LICENSE` 意味着默认保留全部权利，**再分发 / 商用 / 二创的授权基础不明**；二是**它直接改写系统更新相关策略与服务**，`pushedAt` 停在 2026-10-11、README 自述 Win7 / Win11 / Server 2016 未做实机全流程验证，**在新补丁级别或定制系统上与系统更新组件冲突、或"恢复"未能完全还原的风险由使用者承担**。所有功能与描述**均照录 README / 元数据，我未 clone、未编译、未运行、未做任何系统变更**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [hhht110/UpdateLock](https://github.com/hhht110/UpdateLock) |
| 描述（API） | `Win7/10/11 原生单文件 Windows 自动更新关闭与恢复工具` |
| 许可证 | **无 `LICENSE` 文件**（shields 报 `not specified`；文件清单亦无 `LICENSE`） |
| 主语言 | **C++ 98.9%**（shields.io `languages/top`，2026-11-27） |
| 关注度 | **251 Star / 23 Fork / 0 关注**（ungh，2026-11-27；shields 同期 251 / 23）；**0 开放 Issue、贡献者 1 人**（shields） |
| 创建 / 最近推送 | **2026-08-15 创建**；`pushedAt` **2026-10-11**、`updatedAt` 2026-11-23（ungh）；shields 报 `last-commit` october、`created-at` august——**push 已停在 2026-10-11** |
| 默认分支 / Release / 文件数 | 默认分支 **`main`**；**4 条 Release，最新 `v3.3`**（以 ungh 为准；**tag 总数未核实**）；文件清单 **11 项**（ungh，属下界） |
| 根目录可见文件 | `README.md`、`CHANGELOG.md`、`SECURITY.md`、`.gitignore`、`assets/`（`UpdateLock.ico`）、`native/`（`UpdateLock.cpp`、`NativeTests.cpp`、`UpdateLock.manifest`、`UpdateLock.rc`、`resource.h`、`build-native.cmd`） |

## 功能与形态

README 自述的形态与机制（**仅作结构记录，不含操作步骤**）：

- **工程形态**：原生 **Win32 x86 EXE**，**无 .NET、无额外运行时依赖**；使用 **`/MT` 静态 CRT**，README 称可在 Win7 SP1、Win10、Win11、Windows Server 2016 上直接运行。仓库内实现集中在 `native/`（`UpdateLock.cpp` 主程序 + `NativeTests.cpp` 自测 + `.manifest` / `.rc` / `resource.h` 资源），构建脚本 `native/build-native.cmd`。
- **关闭手段（按系统）**：注册表走 **Win32 Registry API**，Win7 的 `wuauserv` 走 **SCM API**；README 明确**不调用 PowerShell、CMD、`reg.exe`、`sc.exe`**。
  - **Win7**：`NoAutoUpdate`、`DisableWindowsUpdateAccess`、`wuauserv` 停止并禁用；**不处理** BITS、CryptSvc、TrustedInstaller、SoftwareDistribution、Catroot2、系统文件。
  - **Win10 / Win11**：原六项策略 + 2.1 的 `SetDisableUXWUAccess=1`（隐藏 / 禁用 Windows Update 页面里的手动检查、下载、安装入口）；**不停止** `wuauserv`、BITS、UsoSvc、WaaSMedicSvc、Update Orchestrator。
  - **Windows Server 2016**：仅对真实版本 `10.0 / Build 14393 / Server` 启用，复用可恢复的注册表控制，写 `NoAutoUpdate`、`NoAutoRebootWithLoggedOnUsers`、`ExcludeWUDriversInQualityUpdate`、`SetDisableUXWUAccess`，删除 `AUOptions`；**不写** Server 2016 不支持的 `SetUpdateNotificationLevel` / `UpdateNotificationLevel`（界面显示"当前系统不适用"）。
- **Win10 禁止升级到 Windows 11**：独立开关，写 `ProductVersion=Windows 10`、`TargetReleaseVersion=1`、`TargetReleaseVersionInfo=当前实际 Windows 10 功能版本`；功能版本按 `RtlGetVersion` 的真实 Build 与 `DisplayVersion` / `ReleaseId` 交叉校验（支持 1507–22H2），未知 Build 拒绝写入。Win7 / Win11 / Server 2016 上该按钮不可用。README 称该功能**不会**禁用更新服务、改 TPM / Secure Boot 或删系统文件。
- **可恢复性**：修改前保存原始状态（Win7 为 `%ProgramData%\UpdateLock\windows7-original-state-v1.txt`；Win10/11 为 `policy-backup-v1.txt` 与 `windows-update-access-backup-v1.txt`；Win10 禁升级为 `windows11-upgrade-backup-v1.txt`），支持**一键恢复、写入后回读验证、失败回滚**；`AUOptions` 关闭时删除、恢复时按原状态还原。
- **运行防护与界面**：**UAC 管理员权限**与**单实例保护**；窗口支持最大化与拖动调整大小，按客户区整体缩放，高度不足时显示垂直滚动条。README 提示**不要在系统正在安装 / 卸载更新时运行关闭或恢复操作**。

## 使用前需要注意

- **⚠️ 仓库没有 `LICENSE` 文件（无许可证）。** shields 报 `not specified`，文件清单中也没有 `LICENSE`——**默认保留全部权利，再分发 / 商用 / 二次开发的授权基础不明**；使用与传播前请自行确认授权意图。
- **⚠️ 它会改写 Windows 更新相关的注册表策略与服务，存在安全与稳定性风险。** README 所列改动包括 `NoAutoUpdate`、`AUOptions`、`SetDisableUXWUAccess`、`DisableWindowsUpdateAccess` 等策略，以及 **Win7 上停止并禁用 `wuauserv`**；这些改动与系统更新组件耦合，**在特定补丁级别或定制系统上可能行为不同、或影响系统更新行为**——使用前应了解每一项具体含义，并**先做备份 / 系统还原点**。
- **⚠️ 需要管理员权限，且"恢复"未必对所有环境都能完全回滚。** 它以 **UAC 管理员**运行，并靠"改前备份原始状态 + 回读验证 + 失败回滚"实现可恢复；但 README 也提示**不同补丁级别和定制系统可能存在行为差异**，且**自动化测试不能替代实机验证**——**"恢复"的可回滚性依赖备份未被破坏，跨系统状态搬迁不保证完全一致**。
- **⚠️ 关闭更新会带来补丁滞后风险。** README 明说关闭驱动更新后，**新接入的 USB 或其他硬件可能无法自动在线获取驱动**；同理，**关闭自动更新意味着安全补丁与质量更新不再自动安装**，长期停留旧版本会暴露已知漏洞。
- **⚠️ 单文件发行但未用受信任签名。** 发布包只分发一个 EXE，README 称 v3.3 的作者元数据为"啊常用户"、**未使用受信任 Authenticode 证书签名**，Windows 可能提示"未知发布者"或 SmartScreen 警告；**应从 Releases 下载并核对 README 公布的 SHA-256**（我未下载、未校验）。
- **⚠️ 维护与验证边界。** `pushedAt` 停在 **2026-10-11**（`createdAt` 2026-08-15、`updatedAt` 2026-11-23）；README 自述"**本次发布已检查 Windows 10 运行界面；Windows 7、Windows 11 和 Windows Server 2016 未在本次发布中重新完成实机禁止、重启及恢复全流程验证**"。且**贡献者仅 1 人**。
- **⚠️ 状态显示有边界。** README 称界面状态"表示所检查策略达到目标值，**不代表所有后台更新通道永久停止**"——即"显示已关闭"不等于"更新绝对不再发生"。
- **⚠️ 本笔记只读 `README.md`、文件清单与元数据、徽章，未 clone、未编译、未运行、未下载 Release、未做任何注册表 / 服务 / 策略变更**；Star / Fork / Issue / 贡献者数字为 2026-11-27 快照，会随时间变化。

## 什么时候会再看

- 需要一份"**按系统分档、以注册表策略为主、并用单文件 EXE 关闭 / 恢复 Windows 自动更新**"的工具参照时；
- 想参考"**原生 C++/Win32 单文件工具如何做状态备份、回读验证与失败回滚**"这种小而克制的实现取舍时；
- 想对照其他"**会改 Windows 系统配置**"类工具（工具箱型 / 清理型 / 迁移型）在"需管理员 + 可回退"上的不同做法时（见"相关笔记"）。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [NexBox：给 PC 玩家的 Windows 游戏工具箱](NexBox-Windows玩家游戏工具箱.md)：NexBox 的"系统优化"里含 **Windows 更新管理**一项，与本篇的"关闭 / 恢复自动更新"是**同一目的域**；但 NexBox 是 **Rust / Tauri 的大型工具箱**（注册表 120 项深度调整等），本篇是**单一目标的原生 C++ 单文件工具**。可对照"**大而全的系统优化套件**"与"**窄而专的单文件更新开关**"两种取向，以及两者"需管理员 / 改注册表"的共同风险。
- [light-c：Windows 磁盘清理与系统瘦身工具](light-c-Windows磁盘清理与系统瘦身工具.md)：同是**面向 Windows、会改注册表 / 系统配置且需管理员权限**的工具；定位不同——light-c 做"清理 / 瘦身"，本篇做"关闭 / 恢复系统更新"。可对照两类工具"**改系统配置的可逆性设计**"（light-c 强调安全边界与操作前确认，本篇强调改前备份 + 回读 + 回滚）。
- [tubatools：图吧工具箱的 WinUI 3 现代化重制版](tubatools-图吧工具箱的WinUI3现代化重制版.md)：那篇是**把大量工具聚进一个 WinUI 3 应用**的"工具箱聚合器"，其中也含"配置修改器 / 启动项管理"等改动系统配置的功能；本篇是**只做一件事的原生单文件小工具**。可对照"**聚合式工具箱**"与"**专用单功能工具**"在权限面与信任面上的差异。

## 参考来源

- 项目仓库与 README：https://github.com/hhht110/UpdateLock ；README 原始文件：https://raw.githubusercontent.com/hhht110/UpdateLock/main/README.md
- 许可证：**未取到 `LICENSE`**（该文件抓取失败；shields 报 `not specified`，文件清单亦无 `LICENSE`）
- 元数据 / Release / 文件清单（ungh 镜像）：https://ungh.cc/repos/hhht110/UpdateLock 、https://ungh.cc/repos/hhht110/UpdateLock/releases 、https://ungh.cc/repos/hhht110/UpdateLock/files/main
- 徽章（许可 / Star / Fork / Issue / 贡献者 / 主语言 / 创建时间）：https://img.shields.io/github/license/hhht110/UpdateLock.json 等

以上信息核验于 2026-11-27。未 clone / 未编译 / 未运行 / 未下载 Release / 未做任何系统变更。
