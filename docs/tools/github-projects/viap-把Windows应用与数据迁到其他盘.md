# viap：把 Windows 应用与数据迁到其他盘、原路径仍可用

> 记录这个把已安装应用与选中的数据目录**迁到另一块本地盘、并让原路径继续可用**的 Windows 桌面工具（`Chunyu33/viap`）：它用 **NTFS 目录联接（junction）/ 符号链接**重定向存储、不改应用路径，**MIT** 许可，**Rust 55.7%**（Tauri + React + TypeScript + Rust）。第一句先记三件事：**它是文件系统级操作——需要管理员权限、只以本地 NTFS 盘为迁移目标**；**切换前会先校验副本，README 又明确"没有任何文件操作对硬件故障或意外掉电完全安全"**；**MS Store / UWP / MSIX / 系统组件 / 浏览器安装 / 显卡驱动都不归它搬**。

- 状态：草稿
- 最近核验：2026-11-27（阅读 `main` 分支 `README.md`、`LICENSE`、文件清单（151 项）、ungh.cc / shields.io 元数据与 Release 列表；**未 clone、未构建、未安装、未运行、未迁移任何应用或数据**）
- 适用范围：**Windows 10 或更高**（迁移目标须为本地 NTFS 盘）；开发态需 **Node.js 18+** 与 **Rust / Tauri** 工具链；提供标准安装、WebView2 离线安装与便携 ZIP 三种形态

## 核心结论

**项目自述（事实）**：描述为 `Windows application management and data migration tool.`；README 一句话——**把应用和选中的数据移到另一个盘位，同时保持它们的原始路径可用**。它"用 Tauri、React、TypeScript、Rust 构建，借助 **NTFS 目录联接或符号链接**重定向存储，而不改变应用路径"。

**六个最该记住的点：**

1. **它解决的是"C 盘满 / 单盘容量不够"，方式是整块搬走再留一个链接。** README 功能列表首条是"把已安装应用迁到另一个本地盘、并可稍后还原"，此外支持迁移**系统文件夹、选定的应用数据文件夹与自定义文件夹**。
2. **迁移前后有防护：先查占用与文件锁，再校验副本，最后才把原路径切成链接。** 功能项写明"迁移或还原前检查正在运行的进程与文件锁""在切链接前校验已复制数据"。
3. **它有一套"链接自愈"。** README 提到把迁移数据**镜像到另一个目录**，并**通过扫描目录联接来重建丢失的历史**（对应 `src-tauri/src/storage/mirror.rs`、`link_recovery.rs`）。
4. **它把"卸载与残留清理"也做了进来。** 支持卸载应用、扫描 / 清理关联残留，带运行进程处理、前后对比报告，以及匹配的服务、驱动或计划任务。
5. **它很在意"你撤不回去"。** README 的 Safety Notes 明确：切换被验证前会保留一份可用数据副本，但"没有任何文件操作对硬件故障或意外掉电完全安全"，并逐条列出应避开的迁移目标（见"使用前需要注意"）。
6. **它自带完整性校验。** 设置页可"验证文件完整性"——从 GitHub 下载当前 Release 的签名，用官方公钥校验正在运行的 exe；签名不匹配提示"文件可能被改动"，而网络失败 / 缺签名 / 签名格式错误会**单独区分、不当作篡改**。

**我的判断（未经实测）**：这是一个**工程上相当克制、把"可回退"放在第一位**的 Windows 工具——迁移本是危险的文件系统操作，它选择"先复制校验、再切片、保留历史、支持链接自愈与镜像备份"，并在 README 里把易出问题的场景（许可绑定、系统服务、内核驱动、自修复、硬编码路径）一条条摆出来，这是成熟做法。**真实取舍在"授权与兼容性"**：抱着"把 C 盘应用搬到 D 盘省空间"的期待来，能搬的很多，但 **Store / UWP / MSIX、系统组件、浏览器、显卡驱动明确不归它管**，而且**带许可校验或硬编码路径的软件搬完可能起不来**。授权是 **MIT**（宽松）；1,288 Star、单人维护、按版本持续发版。所有功能均**照录 README / 元数据，我未 clone、未安装、未运行、未迁移任何东西**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [Chunyu33/viap](https://github.com/Chunyu33/viap) |
| 描述 | `Windows application management and data migration tool.` |
| 官网 / 文档 | 无独立官网；README 另有简体中文版（`README.zh-CN.md`），下载走 GitHub Releases 与夸克网盘镜像 |
| 许可证 | **MIT**（根 `LICENSE`，1,065 字节，版权 `Copyright (c) 2026 Evan Lau`） |
| 主语言 | **Rust 55.7%**（shields.io `languages/top`，2026-11-27） |
| 技术栈 | **Tauri** · 前端 **React + TypeScript + Vite** · 后端 **Rust**（`src-tauri/`）· 图标脚本 **Node.js** |
| 关注度 | **1,288 Star / 46 Fork / 3 关注**（ungh.cc，2026-11-27）；shields 报 1.3k Star / 46 Fork |
| 开放 Issue / 贡献者 | **1 开放 Issue、贡献者 1**（shields.io，2026-11-27） |
| 维护状态 | **2026-02-26 创建**；`pushedAt` 2026-11-16、`updatedAt` 2026-11-27（ungh）；**活跃、单人项目** |
| 默认分支 | **`main`** |
| 发行版 | **29 Release**（未达 ungh 30 条上限，可视为接近完整；最新 `v1.3.3` 2026-11-16，前序 `v1.3.2` 2026-10-21、`v1.3.1` 2026-10-09、`v1.3.0` 2026-10-06、`v1.2.2` 2026-09-24） |
| 体积 | **151 文件**（ungh 文件清单，属下界，未含深层 `src-tauri/`、`src/` 内全部文件） |
| 仓库根目录要点 | `README.md`、`README.zh-CN.md`、`LICENSE`、`CHANGELOG.md` / `CHANGELOG-zh.md`、`package.json`、`vite.config.ts`、`index.html`、`src/`（React 前端：`pages/`、`components/`、`store/`、`hooks/`、`utils/`）、`src-tauri/`（Rust 后端）、`scripts/`（图标生成与完整性校验脚本） |

## 功能与形态

README 的功能清单可归为四组：

- **迁移**：把已安装应用、系统文件夹、选定应用数据文件夹、自定义文件夹迁到其他本地盘，并可还原；迁移 / 还原前检查运行进程与文件锁；切链接前校验已复制数据。
- **历史与自愈**：保留迁移历史，支持还原、**链接健康检查**、导入导出；把迁移数据镜像到另一目录，并可**扫描目录联接重建丢失的历史**。
- **卸载与清理**：卸载应用并扫描 / 清理关联残留，带运行进程处理、前后对比报告与匹配的服务 / 驱动 / 计划任务。
- **界面与工程**：磁盘用量、应用快照、图标懒加载、后台扫描进度；检测 HDD 冷启动并允许手动加载慢的应用数据目录；浅 / 深主题、可选"液态玻璃"外观、字号设置、便携模式、WebView2 离线安装包；**校验正在运行的 exe 是否匹配官方 Release 签名**。

**形态与数据**：提供**标准安装版**（支持更新）、**含 WebView2 运行时的离线安装版**、**便携 ZIP**（数据存于应用目录 `data/`，不能自更新但会检查新版本）。安装版数据通常在 `%APPDATA%\viap`，便携版在应用目录 `data/`；设置页可改数据目录，切换前会先复制受管数据。

## 实现结构（Rust 后端分层）

据文件清单，后端 `src-tauri/src/` 按职责分层：

- `migration/`：`copy_engine.rs`（复制引擎）、`links.rs`（联接 / 符号链接）、`restore.rs`（还原）、`cleanup.rs`、`danger_rules.rs`（危险路径规则）、`occupancy.rs`（占用检测）。
- `app_manager/`：`scanner.rs` / `detector.rs`（扫描与识别）、`snapshot.rs`、`uninstaller.rs` 与 `uninstall_report.rs` / `uninstall_snapshot.rs`（卸载与报告）、`appx.rs`、`traces.rs`、`pre_uninstall.rs`、`cache.rs`。
- `storage/`：`history.rs`、`mirror.rs`、`link_recovery.rs`、`migrated_app_metadata.rs`、`operation_log.rs`、`pending_migration.rs`、`reboot_cleanup.rs`、`size_cache.rs`、`user_settings.rs`、`data_dir.rs`。
- `system/`：`disk_usage.rs`、`icon.rs`；另有 `integrity/`（签名校验）与 `folder_manager/`（大小扫描、模板）。

前端 `src/` 为 React（`pages/AppMigration.tsx`、`LargeFolders.tsx`、`MigrationHistory.tsx`、`Settings.tsx` 等）加一组 `components/` 与 `store/`。**以上为文件结构的静态观察，未 clone、未编译。**

## 使用前需要注意

- **⚠️ 它是文件系统级操作，需要管理员权限。** README 明写："在 Windows 需要权限创建链接或访问受保护文件夹时，以管理员身份运行"。**它改动的是目录联接 / 符号链接与文件位置，"撤不回去"的代价是真实的。**
- **⚠️ README 自述"没有任何文件操作对硬件故障或意外掉电完全安全"。** 官方建议：迁移前**备份重要数据**，并在切换被验证前保留可用数据副本；**迁移记录生效期间不要手动删除目标目录**，需要时先还原。
- **⚠️ 有几类目标会被它"劝退"。** README 明确：**不要迁移整个 `AppData` / `Local` / `Roaming` 目录**（一次只选一个应用的数据文件夹）；**带有许可绑定、系统服务、内核驱动、自修复或硬编码路径的软件**，重定向后可能无法正常工作；**Microsoft Store、UWP、MSIX、系统组件、浏览器安装、GPU 驱动**应交由 Windows 或厂商工具处理。
- **⚠️ 只支持本地 NTFS 盘。** README 明写"使用本地 NTFS 驱动器；网络驱动器和不受支持的文件系统不是迁移目标"。
- **⚠️ 迁移前请关闭被迁移的应用。** 它虽做进程与锁检查，但"一些软件会用到服务、驱动或内存映射文件"——这些它未必都能拦到。
- **⚠️ 与"清理"工具定位不同。** 它是**迁移**（移动并留链接）而非**删除**；若目标是删缓存，应看专门的清理工具（见"相关笔记"）。
- **⚠️ 本笔记只读 `README.md`、`LICENSE`、文件清单与元数据、Release 列表，未 clone、未构建、未安装、未运行、未迁移任何应用或数据**；Star / Fork / Issue / 贡献者数字为 2026-11-27 快照，会随时间变化。

## 什么时候会再看

- 想**把已装应用或数据从 C 盘搬到别的本地盘、又要保留原路径**（而不是重装）时；
- 想参考"**用目录联接 / 符号链接做应用迁移，并把可回退、链接健康检查、历史重建做成一等公民**"这类工程取舍时；
- 想对照"**迁移（本篇）**"与"**清理（light-c / CrunchyCleaner）**"两条释放 C 盘空间的路线时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [light-c：Windows 磁盘清理与系统瘦身工具](light-c-Windows磁盘清理与系统瘦身工具.md)：同是 **Windows + Rust/Tauri** 的系统级桌面工具，目标都是"给 C 盘减压"；但 **light-c 是删缓存 / 清残留（"删"），本篇是把应用与数据搬到别的盘并留链接（"移"）**——两者常配合使用，风险面不同（一篇是清理误删，一篇是链接 / 迁移失败）。
- [CrunchyCleaner：Windows 与 Linux 的缓存清理 TUI](CrunchyCleaner-Windows与Linux的缓存清理TUI.md)：那篇是跨平台的"清理目标清单 + dry-run"命令行工具；本篇是 Windows 专属的 GUI 迁移工具。可对照"**清理（删除）**"与"**迁移（移动 + 链接）**"两类释放空间的思路。
- **对照"纯清理 / 纯搬运"之外的第三方**：[Vervain：只进废纸篓的 macOS 清理工具](Vervain-只进废纸篓的macOS清理工具.md)——那是 macOS 侧、以"只进废纸篓、可还原"降低误删风险；本篇用"先校验副本再切片 + 链接自愈"降低迁移风险。可对照两边"**可逆性**"是怎么设计的。

## 参考来源

- 项目仓库与 README：https://github.com/Chunyu33/viap ；README 原始文件：https://raw.githubusercontent.com/Chunyu33/viap/main/README.md
- 许可证（MIT）：https://raw.githubusercontent.com/Chunyu33/viap/main/LICENSE
- 元数据 / Release / 文件清单（ungh.cc 镜像）：https://ungh.cc/repos/Chunyu33/viap 、https://ungh.cc/repos/Chunyu33/viap/releases 、https://ungh.cc/repos/Chunyu33/viap/files/main
- 徽章（许可 / Star / Fork / Issue / 贡献者 / 主语言 / 创建时间）：https://img.shields.io/github/license/Chunyu33/viap.json 等

以上信息核验于 2026-11-27。未 clone / 未安装 / 未运行。
