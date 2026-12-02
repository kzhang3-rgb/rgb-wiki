# Procexp-Mac：微软 Sysinternals 的 macOS 原生进程浏览器

> 记录微软在 `microsoft/Procexp-Mac` 放的 **Sysinternals Process Explorer for Mac**：Swift + SwiftUI + AppKit 原生应用，采样走 `libproc` / `sysctl` / Mach / IOKit / Metal，带**可选 root 特权 helper**（XPC + `SMAppService`）、代码签名与 VirusTotal 检查、系统性能图表；**1,079 Star**、已发 **2 个 DMG（1.0.0 / 1.0.1）**。三件先记住：**仓库属于 Microsoft 官方组织、`SECURITY.md` 为微软标准安全策略**；**根目录没有 `LICENSE` 文件——源码可见但不是开源许可**；**特权 helper 必须是稳定非 ad-hoc 签名并需用户在系统设置里批准**。

- 状态：草稿
- 最近核验：2026-12-02（阅读 `main` 分支 `README.md`、`SECURITY.md`、文件清单（约 153 项）、ungh.cc 元数据与 Release 列表；`LICENSE` 经 jsDelivr 读取 404、文件清单亦无许可文件；**未 clone、未用 Xcode / Swift 构建、未下载 DMG、未安装、未运行、未启用特权 helper、未审计源码**）
- 适用范围：**macOS 14+ 的桌面应用**（README 系统要求），Swift 5.9+、建议 Xcode 26.6；工程用 `project.yml` + `xcodegen` 生成 Xcode 项目

## 核心结论

**项目自述（事实）**：仓库描述为 `Process Explorer for MacOS`；README 称「Sysinternals Process Explorer for Mac is a native macOS implementation of the core Process Explorer experience」，并用 Swift、SwiftUI、AppKit 构建，采样依赖 `libproc`、`sysctl`、Mach host statistics、Security.framework、IOKit、Metal 与可选特权 helper。

**六个最该记住的点：**

1. **它是微软官方组织下的仓库，安全策略走微软统一流程。** 仓库位于 `microsoft` 组织下；`SECURITY.md` 是带 `BEGIN MICROSOFT SECURITY.MD V1.0.0 BLOCK` 标记的微软标准模板，明确「不要通过公开 GitHub Issue 报告漏洞」，指向 `aka.ms/SECURITY.md`。Release 由 `MarioHewardt` 发布，应用 bundle 标识为 `com.sysinternals.procexpmac`（开发版为 `…procexpmac.dev`）。
2. **源码可见，但仓库没有 `LICENSE`。** 根目录无任何许可文件（文件清单里只有 `README.md`、`SECURITY.md` 等），`LICENSE` 路径读取 404；**按默认著作权即"保留所有权利"**——可读代码，但**不能据此推定可再分发、修改或商用**。
3. **工程是"App + 多个 Swift Package 模块 + 特权 helper"的分层结构。** `App/`（SwiftUI / AppKit 界面）、`Sources/ProcexpModel`（模型、列、着色规则）、`ProcexpSampling`（`libproc` / `sysctl` 无特权采样）、`ProcexpNetwork`（socket 枚举 + GPU 利用率）、`ProcexpSigning`（签名、SHA-256、Keychain、VirusTotal）、`ProcexpGraphs`、`ProcexpActions`、`ProcexpAutostart`、`ProcexpPrivileged` / `ProcexpHelper`（XPC 特权客户端与守护进程）；`Tests/` 有 13 个测试文件。
4. **特权 helper 有明确的签名与批准门槛。** README 说明 helper 是 launchd 守护进程、经 XPC 通信、由 `SMAppService` 注册；**macOS 要求应用具备稳定且非 ad-hoc 的签名**（Developer ID 或自签名），并需用户在「系统设置 ▸ 通用 ▸ 登录项与扩展」中**一次性批准**；**ad-hoc 签名会被拒绝注册，应用退回无特权模式**。
5. **发版很克制：2 个 Release、只发 DMG。** `1.0.0`（2026-11-05，下载 2,911）与 `1.0.1`（2026-11-23，下载 316），资产均为单个 `.dmg`（约 4.6 MB）；**tag 与 Release 数一致（2 条，未触上限）**。
6. **仓库里保留了较多"开发过程文档"。** 除代码外有 `docs/IMPLEMENTATION_PLAN.md`（约 22 KB）、`docs/SUBAGENT_DISPATCH.md`、`docs/UX_OVERHAUL_PLAN.md`、`docs/DATA_CONTRACTS.md`、`docs/HIGH_PRIORITY_GAPS_TODO.md` 与根目录 `manual_test_bugs.md`（约 38 KB）——**这些是内部计划 / Bug 记录，不是用户手册**，也侧面说明项目在用"子代理分派 + 计划文档"的工程流程。

**我的判断（未经实测）**：这是**一个"官方出品、工程化程度高"的 macOS 原生工具**——它把 Process Explorer 的核心体验（进程树、下半窗模块 / 句柄 / 线程、属性页、TCP/IP、签名与 VirusTotal、系统图表）按 macOS 公共 API 重新实现，并在 README 里明确「取不到的数据留空而不编造」，这一点比很多同类工具克制。**但两点必须先看清**：一是**没有 `LICENSE`**，"源码公开"不等于"开源授权"；二是**可选特权 root helper 会显著扩大能力与攻击面**，且安装 / 签名 / 批准流程依赖稳定证书，普通用户直接装官方 DMG 体验与自建开发版是两套身份（`ProcExp (Dev).app` 不会覆盖已装正式版）。**本笔记只读 README、`SECURITY.md`、文件清单与元数据**；**我未 clone、未构建、未下载 DMG、未安装、未运行、未启用 helper、未审计源码**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [microsoft/Procexp-Mac](https://github.com/microsoft/Procexp-Mac) |
| 描述 | `Process Explorer for MacOS` |
| 许可证 | **无 `LICENSE` 文件**（文件清单无许可文件；`LICENSE` 经 jsDelivr 读取 404）——按默认著作权即"保留所有权利" |
| 主语言 | **Swift**（`App/` 与 `Sources/` 均为 Swift；shields 本环境超时未取到，按文件清单判定） |
| 技术栈 | Swift + SwiftUI + AppKit；Swift Package（`Package.swift`）+ `project.yml`（`xcodegen`）；`libproc` / `sysctl` / Mach host statistics / Security.framework / IOKit / Metal；XPC + `SMAppService` 特权 helper |
| 关注度 | **1,079 Star / 34 Fork / 5 Watcher**（ungh.cc，2026-12-02 抓取）；shields 未取到，Issue / 贡献者数缺 |
| 维护状态 | **2026-07-06 创建**；`pushedAt` **2026-11-23**、`updatedAt` **2026-11-29**；**2 个 Release**（1.0.0 / 1.0.1） |
| 默认分支 | **`main`** |
| 发行版 | **2 个 Release**：`1.0.0`（2026-11-05）、`1.0.1`（2026-11-23）；资产均为单个 macOS `.dmg` |
| 体积 / 文件 | 文件清单约 **153 项**（ungh 清单计数，仅当下界）：`App/`、`Sources/`（11 个模块）、`Tests/`、`Scripts/`（13 个脚本）、`Helper/`、`docs/`、Xcode 工程与 `project.yml` |
| 系统要求 | **macOS 14+**；Swift 5.9+；建议 Xcode 26.6；`xcodegen` 用于生成工程 |
| 安全策略 | `SECURITY.md` 为微软标准模板（Microsoft SECURITY.MD V1.0.0），漏洞不走公开 Issue |
| 开发过程文档 | `docs/IMPLEMENTATION_PLAN.md`、`docs/SUBAGENT_DISPATCH.md`、`docs/UX_OVERHAUL_PLAN.md`、`docs/DATA_CONTRACTS.md`、`docs/HIGH_PRIORITY_GAPS_TODO.md`、`manual_test_bugs.md` |

> 口径说明：Star / Fork 为 2026-12-02 的 ungh 快照；核验日未直接调用 api.github.com，shields.io 徽章因本环境请求超时未取到；Release 数 2 条远低于 ungh 30 条上限，按完整列表看待。

## 功能与形态

README 列出的能力（**仅作结构记录，不转述构建 / 安装命令**）：

- **进程视图**：实时进程树，按服务 / 自身进程 / 新建或退出 / 挂起 / 沙箱 / 加壳图片着色；进程名窗格冻结、指标列横向滚动；列宽、顺序、列集与选中列持久化；列表内打字定位；截断单元格与进程路径 / 命令行即时提示；空格暂停 / 恢复刷新。
- **下半窗（Lower pane）**：DLL / 镜像、句柄 / 文件描述符、线程三种模式；新增与删除项高亮。
- **进程属性**：Image、Performance、Performance Graph、Threads、TCP/IP、Security、Environment、Strings 页；TCP/IP 页含本地 / 远端地址、异步反向 DNS、TCP 状态与列持久化。
- **签名与安全检查**：签名者、发布者、证书链、Team ID、公证状态、平台 / ad-hoc 状态、校验原因、SHA-256 与 **VirusTotal 集成**；模块 / 镜像详情窗与句柄详情窗。
- **系统信息与图表**：Summary / CPU / Memory / I/O / Network / GPU 页；CPU、内存、交换、磁盘 I/O、网络 I/O、GPU、逐核 CPU 图表；Apple Silicon 上区分性能核 / 能效核；硬件拓扑 / 缓存、内存分页、存储、网卡、GPU 能力与系统信息；菜单栏 CPU 历史项。
- **进程动作**：kill / kill tree / 挂起恢复 / 设置优先级（nice）/ 重启 / 置前 / 采样进程 / 在线搜索 / VirusTotal 检查；动作带确认元数据。
- **特权能力（可选）**：跨用户与特权进程的完整列表、线程、模块、环境，以及特权进程控制——**仅在 helper 安装并获用户批准后可用**。

## 使用前需要注意

- **⚠️ 仓库没有 `LICENSE`，不能当作开源项目使用。** 源码在 GitHub 可见，但无任何许可文件；**按默认著作权即"保留所有权利"**，再分发、修改、商用前必须另行获得授权。
- **⚠️ 特权 helper 是 root 守护进程，攻击面与权限边界要看清楚。** 它经 XPC 提供跨用户 / 特权操作，由 `SMAppService` 注册；README 明确要求**稳定、非 ad-hoc 签名 + 用户在系统设置中一次性批准**，ad-hoc 签名会被拒绝并退回无特权模式。**自建脚本会把应用装到 `/Applications` 并配置 launchd 守护进程**，请自行评估。
- **⚠️ 安装身份分"开发版"与"正式版"两套。** `ProcExp (Dev).app` / `com.sysinternals.procexpmac.dev` 与正式 `ProcExp.app` / `com.sysinternals.procexpmac` 是不同 tuple，**开发版不会覆盖已安装的官方版**；混装时留意两套 helper、偏好与 LaunchServices 注册。
- **⚠️ 签名详情与 VirusTotal 会把哈希发往第三方。** README 写明签名页含 SHA-256 与 VirusTotal 集成；**这类查询涉及把文件哈希提交到外部服务**，对隐私敏感环境需先确认是否启用。
- **⚠️ macOS 公共 API 覆盖不全，部分数据只有在 helper 下才可见。** README 的 Notes 明确：macOS 未通过公共 API 暴露的数据源，界面**留空而不编造**；跨用户 / 系统进程详情依赖特权 helper。
- **⚠️ 项目很新、版本只到 1.0.x。** 2026-07-06 创建、2 个 Release；README 仍要求 Xcode 26.6 与 `xcodegen`，**工程构建链偏新**，未验证在旧环境下的兼容性。
- **⚠️ 仓库含大量内部开发文档。** `docs/*_PLAN.md`、`docs/SUBAGENT_DISPATCH.md` 与 `manual_test_bugs.md` 是开发过程材料，**不代表产品文档或功能承诺**，阅读时注意区分。
- **⚠️ 本笔记只读 README、`SECURITY.md`、文件清单、Release 与 ungh 元数据**；未 clone、未构建、未下载 DMG、未安装、未运行、未启用 helper、未审计源码；Star / Fork 为 2026-12-02 快照。

## 什么时候会再看

- 想参考"**微软如何用 Swift / SwiftUI 在 macOS 上重做一个 Windows 经典工具**"的模块划分与工程组织时。
- 想研究"**无特权采样 + 可选 root helper（XPC + SMAppService）**"的权限分层与签名 / 批准约束时。
- 想对照"**进程浏览器 / 系统监视工具**"在 macOS 公共 API 限制下的取数边界（留空而不编造）时。
- 想复盘"**大厂官方仓库却不带 LICENSE**"这类"源码可见 ≠ 开源"的边界时。
- 想观察"**内部计划 / 子代理分派文档随仓库公开**"这种发布方式时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [witr：追踪进程端口容器是怎么起来的](witr-追踪进程端口容器是怎么起来的.md)：那篇是**命令行侧**的进程 / 端口 / 容器来源追踪（回答"这东西是怎么起来的"）；本篇是**图形化进程浏览器**（进程树、句柄 / 模块 / 线程、签名与系统图表）。可对照"终端取证式追踪"与"桌面全量观察"两种定位。
- [openITCOCKPIT：给 Nagios 与 Prometheus 做配置界面的监控平台](openITCOCKPIT-给Nagios与Prometheus做配置界面的监控平台.md)：那是**自托管的服务器监控平台**（集中采集多台主机指标并告警）；本篇是**单机 macOS 的本地进程 / 系统观察工具**。可对照"集中式监控"与"本机即时诊断"。
- **同为"原生进程 / 系统观察工具"，宿主平台相反**：[Argus](Argus-用Rust与GPUI重写的Windows任务管理器.md)——本篇是 **macOS 原生进程浏览器**（Swift + SwiftUI，进程树、句柄 / 模块 / 线程、签名与系统图表，可选 root helper）；那篇是 **Windows 原生任务管理器替代**（Rust + GPUI，历史回溯、文件占用、端口、可替换 Task Manager）。可对照两端在"公共 API 能拿到什么、缺数据时怎么标注"上的取舍。

## 参考来源

- 仓库主页与 README：https://github.com/microsoft/Procexp-Mac
- README 原始文件（jsDelivr 镜像读取）：https://cdn.jsdelivr.net/gh/microsoft/Procexp-Mac@main/README.md
- 安全策略 `SECURITY.md`（微软标准模板）：https://cdn.jsdelivr.net/gh/microsoft/Procexp-Mac@main/SECURITY.md
- Release 列表（`1.0.0` / `1.0.1`，仅 DMG）：https://github.com/microsoft/Procexp-Mac/releases
- 元数据 / 文件清单（ungh.cc 镜像）：https://ungh.cc/repos/microsoft/Procexp-Mac 、https://ungh.cc/repos/microsoft/Procexp-Mac/releases 、https://ungh.cc/repos/microsoft/Procexp-Mac/files/main

以上信息核验于 2026-12-02。**未 clone、未构建、未下载 DMG、未安装、未运行、未启用特权 helper、未审计源码**；功能、系统要求与签名流程均为 README 自述，许可状态以仓库内是否存在许可文件为准。
