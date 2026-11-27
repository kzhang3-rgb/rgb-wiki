# Files：Windows 上的现代文件管理器

> 记录一个**面向 Windows 的现代文件管理器**（`files-community/Files`，描述 `A modern file manager that helps users organize their files and folders.`）：**C#（.NET 10）+ WinUI / Windows App SDK** 的社区开源项目，**46,674 Star**，主打多标签 / 双窗格、文件标签、多视图布局与云盘检测。三条使用前要点先记住：**只面向 Windows 10 / 11**（源码最低目标 `10.0.19041.0`）；**官方推荐通过 Microsoft Store 购买，经典安装器可侧载，另有预览版**；**源码为 MIT 或 MPL-2.0 双许可、二选一**。**未 clone、未构建、未安装、未运行。**

- 状态：草稿
- 最近核验：2026-11-27（阅读 `main` 分支 `.github/README.md` 与文件清单（2,465 项）、`LICENSE-MIT` / `LICENSE-MPL`、`global.json` / `Directory.Build.props` / `.github/NOTICE.md`、ungh.cc 与 shields.io 元数据；**未 clone、未构建、未安装、未运行**）
- 适用范围：**Windows 10 / 11 用户**（想用比资源管理器更现代的文件管理器，或多标签 / 双窗格 / 文件标签等场景）；以及想参考"**WinUI 3 桌面应用 + 多项目分层**"工程结构的开发者

## 核心结论

**项目自述（事实）**：Files 自称"a modern file manager that helps users organize their files and folders"，使命是"build the best file manager for Windows"并且"building it out in the open"；README 明确其"由开源社区构建与维护"，并称其特点为"**robust multitasking experiences, file tags, deep integrations, and an intuitive design**"。安装渠道上，README 让用户**通过 Microsoft Store 购买**或**支持经典安装器**，并说明"**可以用预览版与稳定版并存**"以提前尝鲜。README 还给出从源码构建的文档入口、贡献指引（issue 说明意图 + pull request + `CONTRIBUTING.md`）、任务看板入口与截图。

**我的判断（未经实测）**：这是一个**相当成熟、社区活跃**的 Windows 桌面项目——2019 年创建、`pushedAt` 2026-11-16、**46,674 Star / 3,032 Fork / 408 关注**（ungh，2026-11-27）、**314 位贡献者**。它的定位不是"轻量替换 shell"，而是**功能更全、外观更现代的桌面文件管理器**，因此**开放 Issue 数偏多（426）属可预期**。技术栈看 `.NET 10` + `WindowsSdkPackageVersion 10.0.26100.67-preview` + 大量 `.xaml`/CsWinRT 痕迹，基本可判定为 **WinUI 3 / Windows App SDK 桌面应用**（README 未点明，属**推断，未经实测**）。值得注意的是：**许可证是 MIT 或 MPL-2.0 双许可（二选一）**，而 **shields.io 只报 MIT**，引用时不要漏掉 MPL 这一选项。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [files-community/Files](https://github.com/files-community/Files) |
| 描述 | `A modern file manager that helps users organize their files and folders.` |
| 许可证 | **双许可：MIT 或 MPL-2.0**（根目录 `LICENSE-MIT` 1,082 B 与 `LICENSE-MPL` 16,726 B；shields 仅报 MIT） |
| 主语言 | **C# 97.4%**（shields.io `languages/top`，2026-11-27） |
| 技术栈 | **C# / .NET 10**（`global.json` sdk `10.0.403`；`Directory.Build.props` 目标 `net10.0`、Windows 目标 `10.0.26100.0`、最低 `10.0.19041.0`）· **WinUI 3 / Windows App SDK**（据 `Directory.Build.props` 的 CsWinRT / NativeAOT 诊断与大量 `.xaml` 文件**推断，未经实测**）· 解决方案 `Files.slnx` |
| 关注度 | **46,674 Star / 3,032 Fork / 408 关注**（ungh.cc，2026-11-27）/ **47k Star / 3.1k Fork**（shields.io） |
| 开放 Issue / 贡献者 | **426 开放 Issue**、**314 贡献者**（shields.io，2026-11-27） |
| 维护状态 | **2019-01-04 创建**；`pushedAt` 2026-11-16（ungh） |
| 默认分支 | `main` |
| 发行版 | **未核实**（ungh `/releases` 请求失败；README 含 Microsoft Store / 安装包等渠道） |
| 体积 | **2,465 文件**（ungh 文件清单，属下界）；根目录 README 位于 `.github/README.md` |
| 仓库结构（据文件清单） | `src/Files.App`（1978）· `src/Files.App.Controls`（145）· `src/Files.App.Server`（82）· `src/Files.Storage`（77）· `src/Files.Shared`（32）· `src/Files.App.SaveDialog`（22）· `src/Files.App.OpenDialog`（20）· `src/Files.SourceGenerators`（13）· `src/Files.App.Launcher`（5）· `src/Files.App.BackgroundTasks`（2）· `tests/`（含 UITests / InteractionTests） |
| 第三方组件（据 `.github/NOTICE.md`） | 7-Zip · LiteDB · ByteSize · .NET Community Toolkit · FluentFTP · SevenZipSharp · SQLitePCLRaw · libgit2sharp · DiscUtils · NaturalStringComparer |
| 官网 / 社区 | https://files.community/ （README 徽章与文档、下载页）· Discord（`discord.gg/files`）· 本地化 Crowdin（`crowdin.com/project/files-app`） |

## 功能与形态

（以下：**README 明说的**与**据文件清单推断的**分开标注。）

- **多任务体验（README 自述）**：README 称其有"robust multitasking experiences"；对应文件清单里有 `src/Files.App/UserControls/TabBar/`（`TabBar.xaml` 等）与 `src/Files.App/Data/Contexts/Multitasking/`、`src/Files.App/Helpers/Navigation/MultitaskingTabsHelpers.cs` → **多标签**（推断）。
- **双窗格（推断）**：`src/Files.App/Actions/Show/ToggleDualPaneAction.cs` 表明存在双窗格切换。
- **多种视图布局（推断）**：`src/Files.App/Views/Layouts/` 含 `DetailsLayoutPage`、`GridLayoutPage`、`ColumnLayoutPage`、`ColumnsLayoutPage`（含"列视图 / Miller 列"）。
- **文件标签（README 自述 `file tags`）**：对应 `src/Files.App/UserControls/Menus/FileTagsContextMenu.cs` 等。
- **深度集成（README 自述 `deep integrations`）**：推断包含云盘检测与归档能力——`src/Files.App.Server/Cloud/` 含 Box / DropBox / GoogleDrive / Synology / Generic 等 `*CloudDetector`；`src/Files.App/Actions/Content/Archives/` 含 Zip / 7z 的压缩与解压动作。
- **文件预览（推断）**：`src/Files.App/UserControls/FilePreviews/` 覆盖 Code / CSS / Folder / Html / Image / Markdown / Media / PDF / RichText / Shell / Text 等预览渲染器。
- **属性对话框（推断）**：`src/Files.App/Views/Properties/` 含 General / Details / Security / Hashes / Signatures / Compatibility / Shortcut / Library / Customization 等页。
- **侧栏（推断）**：`src/Files.App/UserControls/Pane/` 含 `InfoPane`（信息）与 `ShelfPane`（"货架"式暂存）。
- **设置页（推断）**：`src/Files.App/Views/Settings/` 含 General / Appearance / Layout / Folders / Actions / Advanced / ColumnCustomization / DevTools / About 等。
- **社区本地化（据仓库文件）**：README 徽章链到 Crowdin（`crowdin.com/project/files-app`），仓库含 `crowdin.yml` 与 `.github/workflows/format-xaml.yml`。
- **自动更新（推断）**：`src/Files.App.BackgroundTasks/UpdateTask.cs` 表明存在后台更新任务。
- **安装与分发（README 自述）**：Microsoft Store（`apps.microsoft.com/detail/9NGHP3DX8HDX`）、经典安装器（`files.community/download`）、预览版；从源码构建见 `files.community/docs/contributing/building-from-source`。

## 使用前需要注意

- **⚠️ 仅面向 Windows 10 / 11**：`Directory.Build.props` 显示源码目标框架为 `net10.0`、Windows 目标 `10.0.26100.0`、**最低 `10.0.19041.0`**（即 Windows 10 2004 及以上）；**不支持 macOS / Linux**。
- **⚠️ 商店版与侧载版是两条不同路径**：README 让用户**通过 Microsoft Store 购买**以支持项目，或走**经典安装器**侧载；另可装**预览版**与稳定版并存。商店版与侧载版在更新方式、签名与购买支持上并不相同，装前先选定渠道（**我未实测任一渠道**）。
- **⚠️ 双许可是"MIT 或 MPL-2.0 二选一"**：根目录同时提供 `LICENSE-MIT`（1,082 B）与 `LICENSE-MPL`（16,726 B），**使用者可在二者中择一**；**shields.io 只报 MIT**，引用许可时须注明双许可，不能只写 MIT。
- **⚠️ 第三方组件有独立许可，需另读声明**：`.github/NOTICE.md`（第三方声明，约 32 KB）逐条列出 7-Zip（LGPL/BSD 等）、libgit2sharp、SQLitePCLRaw、DiscUtils、FluentFTP、LiteDB、.NET Community Toolkit、ByteSize、SevenZipSharp、NaturalStringComparer 等的来源与许可；**整体 MIT/MPL 不等于这些组件也同一许可**。
- **⚠️ 开放 Issue 数量较大**：**426 个开放 Issue**（shields.io，2026-11-27）——功能多、覆盖面广，遇到边角问题未必已修复；**我未逐条核查这些 Issue 的状态与严重度**。
- **⚠️ 发行版信息未核实**：ungh `/releases` 请求失败，**Release 数 / 最新版本号均未取得**；README 含 Microsoft Store 与安装包等渠道，具体最新版本请以仓库 Releases 页面为准。
- **⚠️ 许可证版权方与日期（据 `LICENSE-MIT`）**：MIT 文本版权行为 `Copyright (c) 2018 - present Files Community`，主体为 **Files Community**（非个人）。
- **⚠️ 本笔记未实测**：以上功能、技术栈、结构均来自 **README、许可证、`Directory.Build.props`、`NOTICE.md`、文件清单与元数据**；**WinUI 3 / Windows App SDK 属推断**；**我未 clone、未构建、未安装、未运行**，Star / Issue / 贡献者数为 **2026-11-27 快照**（会变）。

## 什么时候会再看

- 想在 **Windows 上换掉默认资源管理器**，需要多标签、双窗格、文件标签、多视图布局、文件预览等更现代的功能时。
- 想参考"**WinUI 3 / Windows App SDK 桌面应用 + 多项目分层**"（App / Controls / Server / Storage / Shared / SourceGenerators 等）的工程组织方式时。
- 想参考"**云盘检测**（Box / Dropbox / Google Drive / Synology…）"或"**Zip / 7z 归档动作**"在桌面文件管理器里的落地写法时。
- 需要判断"**该走商店版还是侧载版**"、或核对"**MIT / MPL 双许可**"的授权条件时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同为"比系统自带更现代的文件管理器"但平台与技术栈不同**：[kestrel：带整盘即时搜索的 GNOME 文件管理器](kestrel-带整盘即时搜索的GNOME文件管理器.md)——那是 **Linux / GNOME 侧**（Rust + GTK4，主打 Everything 式整盘即时搜索）；本篇是 **Windows 侧**（C# / WinUI，多标签 / 双窗格 / 文件标签）。可对照两大桌面平台在"现代文件管理器"上的技术栈与分发方式。

## 参考来源

- 仓库主页与 README（核验日期 2026-11-27）：https://github.com/files-community/Files （README 位于 `.github/README.md`）
- 许可证文件：`LICENSE-MIT`、`LICENSE-MPL`（**双许可 MIT / MPL-2.0**）
- 第三方声明：`.github/NOTICE.md`
- 构建与目标框架：`global.json`、`Directory.Build.props`
- 仓库元数据（Star / Fork / 关注 / 贡献者 / 开放 Issue / 创建与推送时间 / 默认分支 / 文件数；`/releases` 请求失败）：https://ungh.cc/repos/files-community/Files 与 shields.io，2026-11-27

以上信息核验于 2026-11-27：Star / Fork / 关注 / 开放 Issue / 贡献者数与文件清单均为当日快照，可能变化。**未 clone、未构建、未安装、未运行、未审计源码**；功能、技术栈、仓库结构均来自 README、许可证、`Directory.Build.props`、`.github/NOTICE.md`、文件清单与元数据的自述或推断。**许可证为 MIT 或 MPL-2.0 双许可（二选一），shields.io 仅报 MIT，以根目录两份许可文件为准。**
