# tubatools：图吧工具箱 CE——用 WinUI 3 重制的 Windows 硬件检测与维护工具箱

> 记录这个把"验机、跑分、装驱动、日常清理维护"收进一个现代 Windows 应用的社区重制版（`luolangaga/tubatools`，自称"图吧工具箱 CE"）。三条先记住：**它是一个"工具箱聚合器"——随包收录 89 款第三方经典工具 + 47 款自研工具（README 与文档数量口径略有出入）**；**主语言 C#、许可证 GPL-3.0、默认分支 `master`**；**它随包分发大量第三方二进制（各自许可与来源独立），并含会改动系统配置、查看已存 WiFi 密码等边界功能**。

- 状态：草稿
- 最近核验：2026-11-27（阅读 `master` 分支 `README.md`、`guide/bundled-tools.md`、`guide/builtin-tools.md`、`guide/features.md`、`LICENSE`、文件清单（5,376 项）与顶层文件、ungh.cc / shields.io 元数据、Release 列表；**未 clone、未安装、未运行、未下载任何随包工具、未执行任何清理 / 注册表 / 系统改写操作**）
- 适用范围：**Windows 10 1809 及以上**（x64 / ARM64 / x86 有多套安装器，另有便携版）；从源码构建需 **.NET 10 / Windows App SDK**；目标是"新电脑验机 + 日常硬件检测与维护"

## 核心结论

**项目自述（事实）**：描述为"基于图吧工具箱的使用 WinUI 3 全新重构的版本，一款由社区驱动、深度契合 Windows 11 设计美学的现代化工具箱……可满足高度自定义的个性化需求"。一句话——**把一台新电脑从验机、跑分、装驱动到日常清理维护用到的工具，收进一个 Fluent 风格的 WinUI 3 应用**，涵盖硬件检测、性能测试、格式转换、游戏工具、系统优化与安全、网络工具与本地 AI。

**五个最该记住的点：**

1. **它是"聚合器"，不是单个小工具。** README 称"**89 款经典工具与 47 款原生工具**"，共用卡片 / 收藏 / 排序 / 桌面快捷方式；`guide/bundled-tools.md` 的标题却是"收录工具（**88 款**）"，**与 README 的 89 存在口径出入**（见"使用前需要注意"）。
2. **两层工具：随包第三方 + 自研 Fluent 原生。** 随包第三方覆盖处理器 / 显卡 / 硬盘 / 内存 / 综合检测（CPU-Z、GPU-Z、CrystalDiskMark、AIDA64、RWEverything、Thaiphoon Burner 等）；原生工具覆盖系统工具、硬件工具、网络工具、游戏工具、实用工具五大类。
3. **它有会改动系统配置、查看敏感信息的功能。** 例如"配置修改器（改注册表里的 CPU / GPU / 系统硬件信息显示）""Hosts 编辑""启动项管理""WiFi 密码（查看已连接过的 WiFi 名称与密码）""游戏联机助手（虚拟局域网联机）"，测试目录中还可见 `HardwareSpooferServiceTests` 等。（按本仓库规则，**对这些边界功能本篇只记其存在与位置，不写操作步骤**。）
4. **它带一整套工程化外壳。** 有插件体系（API v2、SDK 以 NuGet 分发）、`TubaWinUi3.Tui`（.NET 8 控制台兼容版）、多套安装器（Inno Setup / MSIX / Store）、以及 **SignPath 免费代码签名**（证书由 SignPath Foundation 颁发，签名在 GitHub Actions 自动构建流程中完成、需 Approver 批准）。
5. **它登过几份榜单。** README 列 **AtomGit G-Star 毕业项目（编号 No.0614，2026-07-24）**、**HelloGitHub 收录推荐**、**Trendshift C# 日榜 / 月榜**。

**我的判断（未经实测）**：这是一个**热度高、工程化程度超出"个人工具箱"预期**的 Windows 桌面项目——6,000+ Star、GPL-3.0、有插件 SDK、TUI 版、多安装器与代码签名流水线。它最大的产品取舍是"**一个壳装下一整排工具**"，并把"**随时可升级到最新版工具**"当卖点。需要额外权衡的是三点：① **它随包分发大量第三方二进制**——每个工具各有自己的许可与来源，项目用 `THIRD-PARTY-NOTICES.md` 与 `License.txt` 汇总，**"原子性信任"并不天然成立**；② 它包含**会改变系统配置 / 显示硬件信息 / 读取已存凭据**的功能（清理、驱动、注册表、Hosts、WiFi 密码、配置修改器等），**使用前应逐项确认**；③ 它**随包件里含 RWEverything 这类底层硬件访问工具**，权限面较大。**按本仓库对"系统配置改写类"的规则，本篇只记元数据与结构，不写操作步骤。** 所有功能与描述**均照录 README / 文档与元数据，我未 clone、未安装、未运行、未下载任何随包工具**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [luolangaga/tubatools](https://github.com/luolangaga/tubatools) |
| 描述 | 基于图吧工具箱、使用 WinUI 3 全新重构的社区驱动现代化工具箱 |
| 官网 / 文档 | <https://tubawinui3.cn>（功能页 <https://tubawinui3.cn/features>）；国内下载镜像 <https://gitcode.com/luolangaga/tubatool>；使用指南在仓库 `guide/` |
| 许可证 | **GPL-3.0**（根 `LICENSE`，GPLv3 全文 34,511 字节；另有 `License.txt`、`THIRD-PARTY-NOTICES.md` 汇总随包第三方工具许可） |
| 主语言 | **C# 68.5%**（shields.io `languages/top`，2026-11-27） |
| 技术栈 | **C# / .NET 10 / Windows App SDK（WinUI 3）** · 插件 SDK（API v2，NuGet 分发） · Inno Setup / MSIX 安装器 · .NET 8 TUI 兼容版 · JavaScript（`website-winui3/` 官网、Cloudflare Workers 后端） |
| 关注度 | **6,425 Star / 189 Fork / 14 关注**（ungh.cc，2026-11-27）/ **约 6.5k Star / 约 190 Fork**（shields.io） |
| 开放 Issue / 贡献者 | **12 开放 Issue**、**11 贡献者**（shields.io，2026-11-27） |
| 维护状态 | **2026-05-25 创建**；`pushedAt` 2026-11-24、`updatedAt` 2026-11-25（ungh）；**活跃** |
| 默认分支 | **`master`** |
| 发行版 | **29 Release**（ungh 上限约 30，按下界看待；版本名如 `图吧工具箱CE v1.9.0`，最新 **`v1.9.0`** 2026-11-11，前序 `v1.8.1` 2026-11-02、`v1.8.0` 2026-10-28、`v1.7.1` 2026-10-14 …） |
| 体积 | **5,376 文件**（ungh 文件清单，属下界） |
| 仓库根目录要点 | `README.md` / `README_EN.md`、`LICENSE` / `License.txt`、`THIRD-PARTY-NOTICES.md`、`CONTRIBUTING.md`、`SECURITY.md`、`CODE_OF_CONDUCT.md`、`AGENTS.md` / `CLAUDE.md`、`TubaWinUi3.sln`、`TubaWinUI3.WinUI3/`、`TubaWinUI3.BackEnd/`、`TubaWinUi3.PluginSdk/`、`TubaWinUi3.Tui/`、`TubaWinUi3.Tests/`、`guide/`、`installer*.iss`、`build-*.ps1`、`PrivacyPolicy.txt` |

## 收录与内置工具

**随包第三方（`guide/bundled-tools.md` 标题口径为 88 款；README 写 89）**：按类别列出代表——处理器 9（CPU-Z / Core Temp / ThrottleStop / LinX / Prime95 等）、显卡 9（GPU-Z / DDU / GpuTest 等）、硬盘 22（CrystalDiskMark / CrystalDiskInfo / DiskGenius / WizTree / finaldata 等）、内存 7（MemTest / TM5 / Thaiphoon Burner / ZenTimings 等）、综合检测 5（AIDA64 / HWiNFO / HWMonitor / Speccy / **RWEverything**）、外设 7、显示器 2、烤机 1（FurMark）、其他 26（Everything / Rufus / Ventoy / Autoruns / ProcessMonitor / BlueScreenView 等）。

**自研原生工具（`guide/builtin-tools.md`，47 款）**：分五类——系统工具 13（垃圾清理 / 流氓软件克星 / 恶意软件拦截器 / 启动项管理 / 时间同步 / Windows 镜像 / **配置修改器** / 隐藏功能等）、硬件工具 12（性能测试 / 烤机 / 毒蘑菇测试 / 快速验机 / 磁盘健康 / 键盘测试 / 电池分析等）、网络工具 8（网速测试 / 流量监控 / 端口占用 / **Hosts 编辑** / **WiFi 密码** / 网络优化 / 网络调度器 / 局域网文件分享）、游戏工具 5（游戏监控 / 记录查看 / **游戏联机助手（虚拟局域网）** / 运行库修复 / 防晕 3D）、实用工具 9（AI 助手 / 格式转换 / 正版软件商店 / UniGetUI 等）。

> 说明：以上为 README / 文档的**功能清单与结构**，本篇只为"它收录了哪些工具、分哪几类"留档，**不涉及任何工具的安装与使用步骤**。

## 使用前需要注意

- **⚠️ 随包分发大量第三方二进制，许可与来源各自独立。** 项目用 `THIRD-PARTY-NOTICES.md` / `License.txt` 汇总，但**每个随包工具各有自己的许可**（含免费软件 / 商业工具试用等），"信任本应用"不等于"信任其内每个工具"；使用前应逐个确认。
- **⚠️ 含会改动系统配置的功能。** 清理、驱动、注册表、Hosts、右键菜单、系统组件等功能可能**需管理员权限或重启**、也可能留下"未完成"状态；README / FAQ 亦提示 **UAC、杀毒误报**等情况。**使用前逐项确认并有备份。**
- **⚠️ 含查看已存凭据与显示硬件信息改写的功能。** "WiFi 密码"会查看本机保存过的无线密码；"配置修改器"会改注册表里的硬件信息显示；测试中另有 `HardwareSpooferService` 相关用例。**这类功能涉及隐私与"改系统显示"的边界，本篇只记其存在，不写操作步骤。**
- **⚠️ "游戏联机助手（虚拟局域网）"与隧道类能力边界相近。** 它把两台电脑接入同一虚拟网络，属于"内网穿透 / 虚拟局域网"范畴；**本篇只记其存在与分类，不展开配置步骤。**
- **⚠️ 数量口径不一致：README 写"89 款经典工具"，`guide/bundled-tools.md` 标题写"收录工具（88 款）"。** 记录时以"约 88–89 款"表述，**不把任一数字当定值**。
- **⚠️ 授权是 GPL-3.0（强 copyleft）。** 可自由使用与修改，但**分发衍生作品时须同样以 GPL-3.0 开源**；随包第三方工具的许可另行适用。
- **⚠️ 默认分支是 `master`（不是 `main`）。** 抓取 README / 文件清单时需按 `master` 取。
- **⚠️ 本笔记只读 README / 文档 / LICENSE / 文件清单 / 元数据与 Release**；Star / Fork / Issue / 贡献者等数字为 2026-11-27 快照，会随时间变化。

## 什么时候会再看

- 想给**新电脑验机 / 跑分 / 硬件检测**、或想找"一个壳装下常用硬件工具"的方案时；
- 想参考一个 **WinUI 3 桌面应用如何做插件体系（SDK / 市场 / 安全模式）、多安装器与 TUI 兼容版**的工程组织时；
- 想参考"**随包第三方二进制的许可汇总（THIRD-PARTY-NOTICES）**"与"**SignPath 免费代码签名 + 可信构建流程**"这类交付做法时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [light-c](light-c-Windows磁盘清理与系统瘦身工具.md)：那是偏"**C 盘清理 / 系统瘦身**"的单一用途 Windows 工具；本篇是"**硬件检测 + 维护 + 清理**的聚合工具箱"——功能有重叠（都含垃圾清理 / 注册表 / 右键菜单等会改系统配置的模块），可对照"**专精单点**"与"**一个壳装下全部**"两种做法（两篇都只记元数据与结构、不写操作步骤）。
- [kitty-tools](kitty-tools-原生macOS与Windows的菜单栏效率工具箱.md)：那是"菜单栏 / 托盘常驻的效率工具箱"（剪贴板 / 启动器 / 截图等）；本篇是"**硬件检测与维护**工具箱"。两者都是"**把一整排工具收进一个 App**"的思路，可对照它们在"**常驻轻量**"与"**重型检测**"上的不同取舍。

## 参考来源

- 项目仓库与 README：https://github.com/luolangaga/tubatools ；README 原始文件：https://raw.githubusercontent.com/luolangaga/tubatools/master/README.md
- 随包工具清单：https://raw.githubusercontent.com/luolangaga/tubatools/master/guide/bundled-tools.md ；内置工具清单：https://raw.githubusercontent.com/luolangaga/tubatools/master/guide/builtin-tools.md
- 许可证（GPL-3.0）：https://raw.githubusercontent.com/luolangaga/tubatools/master/LICENSE
- 官网与文档：https://tubawinui3.cn
- 元数据 / Release / 文件清单（ungh.cc 镜像）：https://ungh.cc/repos/luolangaga/tubatools 、https://ungh.cc/repos/luolangaga/tubatools/releases 、https://ungh.cc/repos/luolangaga/tubatools/files/master
- 徽章（许可 / Star / Fork / Issue / 贡献者 / 主语言 / 创建时间）：https://img.shields.io/github/license/luolangaga/tubatools.json 等

以上信息核验于 2026-11-27。未 clone / 未安装 / 未运行。
