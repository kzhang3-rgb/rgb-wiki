# Argus：用 Rust + GPUI 重写的 Windows 任务管理器

> 记录一个 6 周涨到近 3k Star 的 Windows 任务管理器替代品：Rust 直接调 Windows 原生接口、GPUI Kit 原生组件画界面，曲线按屏幕刷新率连续流动；除进程 / 性能外，还带历史回溯、文件占用查询、端口连接、服务与启动项、桌面与任务栏监控，并可**替换系统任务管理器**。最需要先看清的是它**当前发布仍未做 Windows Authenticode 签名**，以及替换任务管理器用的 IFEO 机制会被部分杀软按恶意行为告警。

- 状态：草稿（项目版本 **v0.7.0**，未到 1.0）
- 最近核验：2026-12-02（阅读 `main` 分支 `README.md` 221 行、`PRIVACY.md`、`docs/known-issues.md`、文件清单 1,101 项、Release 列表 11 条，以及 ungh.cc / shields.io 元数据；**未 clone、未构建、未下载安装包、未安装、未运行、未开启特权服务或内核传感器**）
- 适用范围：**Windows 10 22H2（19045）及以上、x64 或 ARM64、支持 DirectX 11 的机器**；想替换系统任务管理器、或需要历史回溯 / 文件占用 / 端口排查的 Windows 用户

## 核心结论

**事实：它是一个原生 Windows 任务管理器，不是跨平台监控面板。** 技术栈是 **Rust（直接调用 Windows 原生接口）+ GPUI Kit（原生桌面组件、窗口、表格与曲线）**，界面支持 Mica 材质、跟随系统强调色与深浅主题、9 种界面语言。系统要求为 **Windows 10 22H2（内部版本 19045）及以上（含 Windows 11），x64 / ARM64**，需要支持 **DirectX 11** 的图形设备与驱动。

**事实：功能面明显超过系统任务管理器。** 进程页可按**应用 / 进程树 / 列表**三种方式看，支持搜索、排序、结束进程树；性能页有 **CPU 每核心、频率、温度与功耗**，以及内存、磁盘、网络、GPU；**历史回溯**可选择时间范围并点击曲线上任意时刻，查看当时最忙的进程；把文件或文件夹拖进窗口可列出**占用它的进程**；右键可设优先级、开效率模式，或添加**每次启动时自动应用的规则**；连接页可按端口查连接及所属进程并直接断开；另有服务与启动项管理、托盘 CPU 读数、桌面 / 任务栏监控、`Ctrl+Alt+Esc` 全局唤起。

**事实：它可以替换系统任务管理器。** 项目文档给出了替换机制：通过 `taskmgr.exe` 的 **IFEO `Debugger` 值**把启动转给它自己，从而响应 `Ctrl+Shift+Esc`；也可运行新任务、重启资源管理器。README 同时给出代码签名策略与隐私策略，并注明**免费代码签名由 SignPath.io 提供、证书由 SignPath Foundation 提供，但目前只接入测试签名，正式发布仍使用未签署 Windows Authenticode 的文件**；应用内更新另用独立的 **Minisign 发布密钥**校验安装包与版本号。

**事实：隐私口径写得比较具体。** `PRIVACY.md` 声明：进程 / 硬件 / 网络 / 资源数据都在本机处理，设置、历史（默认保留 30 天）与诊断日志留在本机；**不内置使用行为遥测、广告追踪或自动崩溃上报**，也不会自动上传进程列表、命令行、账户名、文件内容或历史。会联网的只有三类：**默认开启的更新检查 / 下载**（启动约 1 分钟后检查、之后每天一次，失败约 6 小时后重试；支持官方镜像时默认先 GitHub，再尝试 `update.argustask.com` / `dl.argustask.com`，然后配置的代理与内置代理 `gh-proxy.com`、`gh-proxy.org`、`ghfast.top`）、**手动开启内核传感器时按需下载 PawnIO**、以及**用户主动点击的外链 / 反馈**。

**判断：它的差异化不是"又一个进程列表"，而是"把 Task Manager 缺的排查链路补齐"。** 历史回溯、文件占用、端口连接、规则化优先级 / 效率模式、托盘与任务栏常驻读数，这几项组合起来更像"轻量系统诊断台"；GPUI 让曲线按刷新率连续流动，也解释了它为什么能在 README 里拿界面动效当卖点。**但这也意味着权限面比系统任务管理器更大**：可选的内核驱动（PawnIO）与 SYSTEM 特权服务、以及替换任务管理器的 IFEO 写入，都是需要单独评估的部分。

**判断：热度和成熟度不匹配，且发布链路仍有明显缺口。** 仓库 2026-10-12 创建，核验时 **2,783 Star（ungh）/ 3.5k（shields）**、**10 位贡献者、48 个开放 Issue**，版本只到 **v0.7.0**；README 自述正式发布**还没有 Authenticode 签名**，而安装版又需要管理员授权装进 `Program Files` 并支持自动更新。**"高热度 + 未签名 + 可替换任务管理器 + 可选内核驱动"这四项叠在一起，装前应把来源校验（官网 SHA-256）和杀软告警当成必读项。**

## 项目信息

| 项 | 内容 |
| --- | --- |
| 仓库 | [Ray-lea/Argus](https://github.com/Ray-lea/Argus) |
| 归属 | 个人账号 Ray-lea；`README` 底部署 **© 2026 Argus contributors**；代码签名提交者与审批者均为 [@Ray-lea](https://github.com/Ray-lea) |
| 定位 | 自述 `现代 Windows 任务管理器 · A modern task manager for Windows, built with Rust and GPUI Kit.` |
| 许可证 | **AGPL-3.0-or-later**（`LICENSE` 34,525 字节；README 明写 "GNU Affero General Public License 第 3 版或任何更高版本"） |
| 主语言 | **Rust 75.3%**（shields `languages/top`） |
| 技术栈 | **Rust** + **GPUI Kit**（原生组件 / 窗口 / 表格 / 曲线）+ **windows-rs**（Windows API 绑定）；打包用 **NSIS**；开发检查用 **Biome**；可选 **PawnIO** 签名内核驱动采集传感器；配置与资源为 JSON |
| 关注度 | ungh **2,783 Star / 124 Fork / 11 watchers**；shields **3.5k Star / 151 Fork / 48 open Issue / 10 contributors**（2026-12-02 快照，两源星数差异明显） |
| 活跃度 | **2026-10-12 创建**；`updatedAt` 2026-11-25T08:32Z；`pushedAt` 2026-11-25T03:48Z；默认分支 **`main`**；shields `last-commit` 显示 `yesterday` |
| Release | **11 条**（ungh 返回计数，低于其约 30 条上限）；最新 **`v0.7.0`（2026-11-28）**，此前 `v0.6.0`（11-23）、`v0.5.0`（11-12）、`v0.4.0`（11-06） |
| 分发物 | `Argus_<版本>_x64-setup.exe` / `_arm64-setup.exe`（安装版，装进 `Program Files`、需管理员授权、支持应用内更新）；`_x64.exe` / `_arm64.exe`（单文件免安装版，共用设置与历史、不支持自动更新）；`SHA256SUMS.txt` |
| 文件规模 | **1,101 项**（ungh 文件清单，仅当下界） |
| 文档形态 | 仓库内 `docs/`（入门、使用指南、开发指南、架构、设计、已知问题、路线图）+ 官网 <https://argustask.com/> 与在线文档；截图与演示以 SVG 重绘为主，README 自述"所示进程与数据均为示例" |
| 系统要求 | Windows 10 22H2（19045）+ / Windows 11；x64 / ARM64；DirectX 11 图形设备 |

## 功能与形态

- **进程**：按应用、进程树或列表查看；搜索、排序、结束进程树；`Enter` 看详细信息，`Alt+E` / `Delete` 结束进程，`Shift+Delete` 跳过确认。
- **性能**：CPU 每核心利用率、速度、温度与功耗；内存、磁盘、网络、GPU；曲线随屏幕刷新率连续流动。
- **历史回溯**：选择时间范围后点击曲线上的任意时刻，列出该时刻最忙的进程；默认每帧约记录 20 个进程，可调为约 40 个或全部活跃进程。
- **文件占用**：把文件 / 文件夹拖进窗口，合并 Restart Manager 与句柄扫描，列出占用它的进程。
- **右键调整**：设置优先级、开启效率模式，或添加"每次启动时应用"的规则。
- **连接与端口**：按端口搜索连接与所属进程，可直接断开；每进程网络流量需要本地 ETW 会话或已授权的特权服务。
- **服务与启动项**：启停 / 删除服务、修改启动类型；启用 / 禁用 / 删除启动项；多数系统服务与"所有用户"启动项需要管理员权限。
- **常驻与替换**：托盘图标实时显示 CPU；桌面监控与任务栏监控常驻读数；`Ctrl+Alt+Esc` 全局显示 / 隐藏；可替换系统任务管理器并响应 `Ctrl+Shift+Esc`；可运行新任务、重启资源管理器。
- **外观与语言**：Mica 材质、跟随系统强调色与深浅主题；9 种界面语言。
- **更新**：稳定版与测试版通道，后台下载，可查看更新说明；安装版支持应用内更新，免安装版只提示并打开浏览器。
- **权限分层**：标准权限即可查看全部进程；特权服务、管理员运行、内核传感器均按需开启，相关程序放在只有管理员能修改的 `Program Files` 下。

## 使用前需要注意

- **⚠️ 正式发布仍未做 Windows Authenticode 签名。** README 明说"当前已接入测试签名，正式发布仍使用未签署 Windows Authenticode 的文件"；安装版又要管理员授权装进 `Program Files`。**下载后务必用官网公布的 SHA-256 校验值核对**，不要只看文件名；应用内更新的 Minisign 密钥校验的是更新包，不等于系统层面的可执行文件签名。
- **⚠️ 替换任务管理器会触发杀软告警。** `docs/known-issues.md` 直接列了 **卡巴斯基 `HEUR:Trojan.Multi.IfeoDeb.a`** 与 **Malwarebytes `RiskWare.IFEOHijack`**：替换通过对 `taskmgr.exe` 写 **IFEO `Debugger`** 实现，而恶意程序也用这一机制。按文件 / 文件夹 / 受信任程序加排除**不覆盖这类检测**；可在「设置 › 权限」恢复系统任务管理器，改用全局快捷键。**这不是"误报就没事"，而是安装前就该做的取舍。**
- **⚠️ 可选内核驱动与 SYSTEM 特权服务扩大了攻击面。** 内核传感器依赖 **PawnIO** 签名驱动，特权服务 / 管理员运行的程序放在 `Program Files\Argus Privileged`；README 说明它们**无需每次确认即以 SYSTEM 或管理员身份运行**，只在开启对应功能后创建。不需要传感器时保持关闭，可避免驱动下载与安装。
- **⚠️ 自动更新默认开启，并会回退到第三方代理。** 启动约 1 分钟后检查、之后每天一次；默认线路先 GitHub，再官方镜像，再配置的代理与内置代理 `gh-proxy.com`、`gh-proxy.org`、`ghfast.top`。`PRIVACY.md` 明说接收方能看到 IP、请求时间、资源地址与 `Argus/<版本>` User-Agent。**对网络出口敏感的环境，应在「设置 › 更新 › 下载线路」选「仅连接 GitHub」或关闭自动检查。**
- **⚠️ 磁盘温度与 NVMe 健康信息在厂商驱动下会缺失，这是刻意设计。** 项目只向 Windows 自带存储驱动（`stornvme`、`storahci`、`atapi`）发查询，因为部分厂商驱动收到查询后会不返回、让整机停止响应，甚至写坏内核内存导致蓝屏。**缺数据不等于工具坏了，但排查磁盘健康时要知道它看不到这一类盘。**
- **⚠️ 热度与版本不匹配。** 仓库 2026-10-12 创建、核验时 2,783–3.5k Star、48 个开放 Issue、10 位贡献者，但版本只到 **v0.7.0**；ungh 与 shields 的 Star / Fork 数差异明显（2,783/124 vs 3.5k/151），引用时注明来源。**不要把"Star 很多"当成"长期稳定"。**
- **⚠️ AGPL-3.0-or-later 的传染性。** 若修改后作为网络服务提供，需要按 AGPL 提供对应源码；二次分发修改版同样有源码义务。它依赖的 GPUI Kit、PawnIO、windows-rs 等第三方组件各有许可，见 `THIRD-PARTY-NOTICES.txt`。
- **⚠️ 本笔记未做任何实测。** 没有 clone、构建、下载安装包、安装、运行、开启特权服务或内核传感器，也没有审计 Rust 源码；所有行为描述来自 README、`PRIVACY.md`、`known-issues.md` 与公开元数据。

## 什么时候会再看

- 需要一个**比系统任务管理器更能排查问题**的 Windows 工具（历史回溯、文件占用、端口连接、规则化优先级）时。
- 想参考"**Rust + GPUI 做原生 Windows 桌面应用**"的工程组织、曲线动画与数据采样分层时。
- 想研究"**替换系统任务管理器**"的 IFEO 机制及其杀软误报代价时（仅作技术观察，不构成使用建议）。
- 想对照"**本机进程 / 资源观察**"与"**多机集中监控**"两类工具时（见下"相关笔记"）。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同为"进程浏览器 / 系统监视"，宿主平台相反**：[Procexp-Mac](Procexp-Mac-微软Sysinternals的macOS原生进程浏览器.md)——那篇是 **macOS 原生进程浏览器**（Swift + SwiftUI，进程树、句柄 / 模块 / 线程、签名与系统图表，可选 root helper）；本篇是 **Windows 原生任务管理器替代**（Rust + GPUI，历史回溯、文件占用、端口、替换 Task Manager）。可对照两端在"公共 API 能拿到什么、缺数据时怎么标注"上的取舍。
- **同为"看进程与端口"，形态不同**：[witr](witr-追踪进程端口容器是怎么起来的.md)——那篇是**命令行侧**追踪"某进程 / 端口 / 容器是怎么起来的"；本篇是**图形化全量观察 + 直接断开连接**。可对照"终端溯源取证"与"桌面诊断台"两种定位。
- **同属"系统监控"，层次不同**：[openITCOCKPIT](openITCOCKPIT-给Nagios与Prometheus做配置界面的监控平台.md)——那是**自托管的集中监控平台**（采集多主机指标并告警）；本篇是**单机即时诊断**。可对照"本地观察"与"多机集中监控"。

## 参考来源

- 仓库主页：<https://github.com/Ray-lea/Argus>（默认分支 `main`）
- 主 README（221 行）：<https://github.com/Ray-lea/Argus/blob/main/README.md>
- 隐私策略：<https://github.com/Ray-lea/Argus/blob/main/PRIVACY.md>
- 已知问题（IFEO 告警、特权服务、磁盘健康限制等）：<https://github.com/Ray-lea/Argus/blob/main/docs/known-issues.md>
- 许可证（AGPL-3.0-or-later）：<https://github.com/Ray-lea/Argus/blob/main/LICENSE>
- 第三方组件声明：`THIRD-PARTY-NOTICES.txt`
- 官网与在线体验：<https://argustask.com/>；下载页 <https://argustask.com/download/>
- 最新发布：<https://github.com/Ray-lea/Argus/releases>（核验时为 `v0.7.0`）
- 元数据来源：ungh.cc `repos/Ray-lea/Argus`、`files/main`、`releases`，以及 shields.io 徽章（`stars` / `forks` / `license` / `languages/top` / `last-commit` / `created-at` / `contributors` / `issues`）
- 核验时间：2026-12-02

以上信息核验于 2026-12-02；未 clone、未构建、未下载安装包、未安装、未运行、未开启特权服务或内核传感器，行为描述均来自仓库文档自述与公开元数据。
