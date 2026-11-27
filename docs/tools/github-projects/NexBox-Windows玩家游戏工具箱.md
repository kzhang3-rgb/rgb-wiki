# NexBox：给 PC 玩家的 Windows 游戏工具箱

> 记录这个把**硬件监控、系统优化、显示增强、游戏辅助、音乐播放**塞进一个 Windows 桌面应用的项目（`MuLiuSaMa/NexBox`）：**GPL-3.0**、**Rust 46.1%**（Tauri 2 + React 19 + Rust）、**871 Star**。第一句先记三件事：**它做的是系统级改动——注册表（120 项"深度调整"）、电源方案、启动项、驱动与反作弊进程调度，需管理员权限、请先备份**；**它含"准星叠加 / 自动点击器 / 从游戏内存读取每日密码 / 反作弊（ACE）进程优化"等游戏辅助功能，存在被反作弊误判与封号的风险**；**它极其活跃（约半年 30+ 个 Release），且同时铺在官网、微软商店、GitHub、GitCode、Gitee、AtomGit 多个渠道**。**本库只记其元数据与结构，不写任何安装 / 使用步骤。**

- 状态：草稿
- 最近核验：2026-11-27（阅读 `main` 分支 `README.md`、`LICENSE`、文件清单（1,494 项）与顶层目录、ungh.cc / shields.io 元数据与 Release 列表；**未 clone、未构建、未安装、未运行、未执行任何注册表 / 驱动 / 供电 / 启动项 / 系统修改变更、未运行任何游戏**）
- 适用范围：**Windows 10 22H2 或更高、仅 64 位**（README 推荐 4 GB 以上内存、至少 200 MB 磁盘）；从源码构建需 **Node.js 18+**、**Rust 1.90+** 与 **Visual Studio Build Tools（C++ 桌面工作负载）**；**本篇只记元数据与结构**

## 核心结论

**项目自述（事实）**：描述为 `NexBox 是一款专为现代玩家打造的游戏工具箱，集成了硬件监控、系统优化、游戏辅助等多种实用功能……其核心功能有：硬件监控 系统优化 辅助准心 监控悬浮框 显示器滤镜 DLSS模型修改 第三方工具`。README 用一句话概括动机——"PC 玩家在游戏中常常需要同时运行七八个工具软件……**NexBox 把这一切装进一个盒子**"，并给出四条自我定位：**零性能干扰（Tauri v2，内存占用低）**、**纯本地运行（核心功能无需联网、不上传隐私数据）**、**完全免费开源（GPL-3.0）**、**持续迭代（社区驱动）**。

**六个最该记住的点：**

1. **它是一个"玩家工具箱聚合器"，把四五类工具收进一个壳。** README 把功能分为：**硬件监控、系统优化、显示增强、游戏辅助、影音娱乐、工具集成、更多功能**七大类；底层是 **React 前端 → Tauri IPC → Rust 服务层 → Windows 原生能力**的分层架构。
2. **硬件监控基于 `LibreHardwareMonitorLib`。** README 说监控基于 **LibreHardwareMonitorLib**，覆盖 CPU / GPU / 内存 / 磁盘（含 SMART）/ 主板 / 显示器 / **FPS** / 网络，支持游戏内叠加与独立传感器窗口、报告导出（TXT / JSON）。文件清单里根目录直接放了 **`LibreHardwareMonitorLib.dll`**，另有 `monitor/`（C# 监控辅助程序）。
3. **"系统优化"这一块改动最深、最需要谨慎。** README 列了 20+ 项：内存清理 / 内存限制、**ACE 优化（优化腾讯反作弊引擎进程优先级与 CPU 亲和性）**、CPU 核心调度、游戏进程优化、磁盘碎片整理 / TRIM、着色器缓存清理、电源管理、启动项管理、网络优化器、外设优化、存储清理、**"系统优化器：6 大类共 120 项 Windows 深度调整（每项附风险等级标注）"**、Windows 更新管理、**NVIDIA 驱动管理**、磁盘健康检测、运行时修复、VT-x、网速测试。
4. **"显示增强 + 游戏辅助"里有几项和游戏公平性 / 反作弊擦边。** 包括**准星叠加**（十字 / 圆点等 6 种样式 + 自定义 PNG + 职业选手预设）、**叠加面板 / 悬浮导航框**、**自动点击器**、以及 **Delta Force 专区**里的"**每日密码：从游戏内存读取每日密码**""**DLSS 预设管理：切换 DLSS 神经网络模型预设（A–M）**""**显卡改写：修改注册表 GPU 名称展示（纯娱乐）**"。
5. **它是"本地优先 + 多镜像分发"。** README 主打"纯本地运行、不上传隐私数据"；同时铺在**官网 `nexbox.cn`、微软商店、GitHub、GitCode、Gitee、AtomGit**，并带**设备互联**（与"新境盒安卓端"配对、局域网传文件）。
6. **它带 269 个 Rust 单元测试与 CI。** README 称内置 **269 个 Rust 单元测试**，覆盖下载分片调度、代理配置、Winapp2 规则解析、音乐平台 API、显示缓存、显示滤镜等；CI（GitHub Actions）跑前端构建 + `cargo check` + `cargo test`。

**我的判断（未经实测）**：这是一款**功能密度极高、工程化程度不低**的 Windows 玩家工具箱（Tauri 2 + React 19 + Rust、分层架构、大量单测、多语种、装机量可观），对"不想装一堆小工具"的玩家确实有吸引力，且**核心是 GPL-3.0 开源、可审计**。**但它的真实风险集中在"系统级改动"与"游戏辅助"两处**：**120 项注册表调整、电源 / 启动项 / 驱动 / 服务改动**一旦与既有环境冲突，可能影响系统稳定性；而**准星叠加、自动点击器、"从游戏内存读取每日密码"、ACE（反作弊）进程优化**这类功能，**在带反作弊的网游里可能被判违规甚至封号**（README 未说明与任何游戏官方的关系）。**本库只记元数据与结构、不写安装 / 使用步骤**；所有功能均**照录 README / 元数据，我未 clone、未安装、未运行、未做任何系统修改、未运行任何游戏**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [MuLiuSaMa/NexBox](https://github.com/MuLiuSaMa/NexBox) |
| 描述 | `NexBox 是一款专为现代玩家打造的游戏工具箱……核心功能有：硬件监控 系统优化 辅助准心 监控悬浮框 显示器滤镜 DLSS模型修改 第三方工具` |
| 官网 / 文档 | 官网 <https://nexbox.cn>；另分发在微软商店、GitCode、Gitee、AtomGit；仓库内文档 `ARCHITECTURE.md`、`CONTRIBUTING.md`、`CODE_OF_CONDUCT.md` |
| 许可证 | **GPL-3.0**（根 `LICENSE`，35,149 字节，GNU GPLv3 全文；shields 报 `GPL-3.0`） |
| 主语言 | **Rust 46.1%**（shields.io `languages/top`，2026-11-27） |
| 技术栈 | 前端 **React 19 + TypeScript 5.8 + Vite 6 + Chakra UI 2 + Zustand + React Router 7 + i18next + Framer Motion + three.js**；后端 **Tauri 2.12 + Rust 1.90**（NVML / WMI / sysinfo / windows-sys / winreg、Axum + Tower、Tokio + reqwest）；**硬件传感器由独立 .NET 子进程（LibreHardwareMonitorLib）采集**；下载引擎为独立 Rust crate |
| 关注度 | **871 Star / 24 Fork / 4 关注**（ungh.cc，2026-11-27）；shields 报 871 Star / 24 Fork（两源一致） |
| 开放 Issue / 贡献者 | **0 开放 Issue、贡献者 2**（shields.io，2026-11-27） |
| 维护状态 | **2026-05-05 创建**；`pushedAt` 2026-11-22、`updatedAt` 2026-11-27（ungh）；**极活跃（约半年 30+ Release）** |
| 默认分支 | **`main`** |
| 发行版 | **≥30 Release**（达 ungh 30 条上限，按下界看待；**发版很密**，最新 `v10.6.3` 2026-11-22，前序 `v10.5.5` 2026-11-14、`v10.4.9` 2026-11-10） |
| 体积 | **1,494 文件**（ungh 文件清单，属下界） |
| 仓库根目录要点 | `README.md`、`LICENSE`、`ARCHITECTURE.md`、`CONTRIBUTING.md`、`CODE_OF_CONDUCT.md`、`.gitmodules`、`package.json`、`src/`（React 前端 `pages/`、`components/`、`contexts/`、`stores/`、`locales/`）、`src-tauri/`（Rust 后端，含 `music_api/`、`utils/`、`Cargo.toml`、`tauri.conf.json`）、`installer/`、`uninstaller/`、`monitor/`（C# 硬件监控）、`power-plans/`（`.pow` 电源方案）、`aq_registry/` 与 `aq_registry_restore/`（注册表脚本与恢复）、`R560-developer/`（NVIDIA NVAPI SDK）、`NexBox-Android/`（配套安卓端）、`LibreHardwareMonitorLib.dll`、`msix/`、`docs/` |

## 功能与形态

README 的七大板块（**仅作结构记录，不含操作步骤**）：

- **硬件监控**：CPU / GPU / 内存 / 磁盘（含 SMART）/ 主板 / 显示器 / FPS / 网络；游戏内叠加、独立传感器窗口、报告导出（TXT / JSON）。
- **系统优化**：20+ 项（内存清理 / 限制、**ACE 反作弊进程优化**、CPU 核心调度、游戏进程优化、碎片整理 / TRIM、着色器缓存清理、电源管理、启动项、网络优化器、外设轮询率、存储清理、**120 项 System Optimizer（按风险分级）**、Windows 更新管理、NVIDIA 驱动管理、磁盘健康、运行时修复、VT-x、网速测试）。
- **显示增强**：显示滤镜（色温 / 亮度 / 对比度 / 饱和度 / RGB 伽马 / ICC / 多显示器）、**准星叠加**、叠加面板、悬浮导航框、垂直叠加面板。
- **游戏辅助**：Delta Force 专区（改枪码平台、主播设置、每日密码、随机装备、**DLSS 预设管理**、快捷跳转、地图工具、壁纸）、游戏启动器、Steam 库管理、Epic 免费游戏、音频均衡器、**自动点击器**、**显卡改写（注册表改 GPU 名称，纯娱乐）**、分辨率转换器。
- **影音娱乐**：内置音乐播放器（网易云 / QQ 音乐 / 酷狗 / 咪咕 / 汽水音乐）、桌面歌词、歌曲频谱。
- **工具集成**：检测并启动 MSI Afterburner、CPU-Z、GPU-Z、Process Lasso、OBS、Wallpaper Engine 等。
- **更多**：设备互联（与新境盒安卓端配对）、主题定制、全局热键、系统托盘、公告、今日人气 / 一言、启动画面、赞助、自动更新、多语言（简繁 + EN / FR / JA / DE）。

**形态与架构**：README 称架构为"**React 前端 → Tauri IPC → Rust 服务层 → Windows 原生能力**"，**硬件传感器由独立 .NET 子进程采集**，**下载引擎为独立 Rust  crate**；构建产物在 `src-tauri/target/release/`，安装程序由 `installer/`（Tauri 安装器工程）生成。`.gitmodules` 说明其含**子模块**。

## 使用前需要注意

- **⚠️ 它以"系统级改动"为核心能力，务必先备份、再逐项谨慎使用。** README 明列会改动：**注册表（120 项"深度调整" + 启动项管理 + "显卡改写"）**、**电源方案（导入 / 激活内置 `.pow`）**、**服务 / 驱动（NVIDIA 驱动管理、运行时修复 VC++ / DirectX）**、**反作弊进程的优先级与 CPU 亲和性（ACE 优化）**——这些都可能影响系统稳定性，README 也把"系统优化器"标注了**风险等级**。
- **⚠️ 含游戏辅助功能，可能触发反作弊 / 封号。** 准星叠加、叠加面板、**自动点击器**、以及 Delta Force 专区的"**从游戏内存读取每日密码**""**DLSS 预设管理**""**显卡改写**"，在带反作弊（如腾讯 ACE）的游戏中**可能被判违规**；README 未声明与任何游戏官方的关系，**公平性与封号风险由使用者自担**。
- **⚠️ "纯本地运行"是项目自述，需按功能区分。** README 称"核心功能无需联网、不上传隐私数据"，但它同时含**音乐平台 API、Epic 免费游戏、公告系统、自动更新、设备互联**等联网功能，以及**官网 / 微软商店 / 多镜像渠道**——**"本地优先"不等于"完全离线"。**
- **⚠️ 随包分发第三方二进制与 SDK。** 仓库直接包含 **`LibreHardwareMonitorLib.dll`** 与 **`R560-developer/`（NVIDIA NVAPI SDK）**，并有 `.gitmodules` 子模块；**这些第三方组件各自的许可与来源独立**，需分别核对。
- **⚠️ 多镜像分发带来"来源核对"问题。** 同一项目同时铺在官网、微软商店、GitHub、GitCode、Gitee、AtomGit——**从非官方渠道拿到的安装包，其可信度不由本仓库背书**；建议只从官方渠道获取并核对。
- **⚠️ 授权是 GPL-3.0（强 copyleft）。** 使用 / 修改自由，但**分发衍生作品须同样以 GPL-3.0 开源**；闭源商用需另做评估。
- **⚠️ 本笔记只读 `README.md`、`LICENSE`、文件清单与元数据、Release 列表，未 clone、未构建、未安装、未运行、未执行任何注册表 / 驱动 / 供电 / 启动项 / 系统修改变更、未运行任何游戏**；Star / Fork / Issue / 贡献者数字为 2026-11-27 快照，会随时间变化。

## 什么时候会再看

- 想记录"**把硬件监控 + 系统优化 + 显示增强 + 游戏辅助聚进一个 Tauri 桌面壳**"这类"玩家工具箱"的形态与风险边界时；
- 想参考"**分层架构（React → Tauri → Rust → Windows 原生）+ 独立 .NET 传感器子进程 + 独立 Rust 下载引擎 + 269 个单测**"的组织方式时；
- 想对照"**硬件检测 / 系统维护工具箱**"的不同取向（图吧工具箱 CE 偏"聚合第三方经典工具"，本篇偏"自研功能 + 游戏向"）时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [tubatools：图吧工具箱的 WinUI 3 现代化重制版](tubatools-图吧工具箱的WinUI3现代化重制版.md)：那篇是 **C# / WinUI 3** 的"硬件检测与维护工具箱"，主打**随包聚合大量第三方经典工具**（GPL-3.0）；本篇是 **Rust / Tauri 2** 的"玩家工具箱"，主打**自研的监控 / 优化 / 游戏辅助功能**。可对照"**聚合第三方工具**"与"**自研功能集合**"两种工具箱路线，以及两者共有的"会改动系统配置"的风险。
- [light-c：Windows 磁盘清理与系统瘦身工具](light-c-Windows磁盘清理与系统瘦身工具.md)：同是 **Windows + Rust/Tauri** 系统级桌面工具；**light-c 聚焦"C 盘清理 / 瘦身"**，**NexBox 覆盖面更广（监控 + 优化 + 显示 + 游戏）**。可对照"**单一目标的系统工具**"与"**多合一的工具箱**"，以及两者"改注册表 / 需管理员"的共同风险。
- [CrunchyCleaner：Windows 与 Linux 的缓存清理 TUI](CrunchyCleaner-Windows与Linux的缓存清理TUI.md)：那篇是跨平台命令行清理工具（有 dry-run 演练）；本篇是 GUI 工具箱，其中"存储清理 / 着色器缓存清理"与之功能重叠。可对照"**命令行 + dry-run**"与"**图形化 + 一键**"两种风格的清理设计。
- [Sunshine：自托管的 Moonlight 游戏串流主机](Sunshine-自托管的Moonlight游戏串流主机.md)：那篇服务"**把游戏画面串流到别的设备**"；本篇服务"**本机上监控 / 调优 / 辅助游戏**"。同属"围绕 PC 游戏的外围工具"，可对照"**串流**"与"**本机调优**"两个方向。

- [UpdateLock：Windows 自动更新关闭与恢复工具](UpdateLock-Windows自动更新关闭与恢复工具.md)：NexBox 的"系统优化"里含 **Windows 更新管理**，那篇是**只做"关闭 / 恢复自动更新"一件事的原生单文件工具**（C++/Win32，改前备份 + 回读 + 回滚，**无 `LICENSE`**）。可对照"**大而全工具箱**"（本篇）与"**窄而专的单文件工具**"（那篇）在权限面与信任面上的差异。

## 参考来源

- 项目仓库与 README：https://github.com/MuLiuSaMa/NexBox ；README 原始文件：https://raw.githubusercontent.com/MuLiuSaMa/NexBox/main/README.md
- 许可证（GPL-3.0）：https://raw.githubusercontent.com/MuLiuSaMa/NexBox/main/LICENSE
- 官网：https://nexbox.cn ；架构说明（仓库内）：https://github.com/MuLiuSaMa/NexBox/blob/main/ARCHITECTURE.md
- 元数据 / Release / 文件清单（ungh.cc 镜像）：https://ungh.cc/repos/MuLiuSaMa/NexBox 、https://ungh.cc/repos/MuLiuSaMa/NexBox/releases 、https://ungh.cc/repos/MuLiuSaMa/NexBox/files/main
- 徽章（许可 / Star / Fork / Issue / 贡献者 / 主语言 / 创建时间）：https://img.shields.io/github/license/MuLiuSaMa/NexBox.json 等

以上信息核验于 2026-11-27。未 clone / 未安装 / 未运行。
