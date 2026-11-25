# CrunchyCleaner：Windows 与 Linux 的缓存清理 TUI（Go 单二进制、无依赖）

> 记录一个用 Go 写的**跨平台软件缓存清理工具**：单二进制、无外部依赖、终端 TUI，覆盖系统日志 / 临时文件 / 浏览器 / 应用 / 开发工具缓存；值得记的是它**覆盖面之广**与**`-d` 演练模式**这类做法，也要记住 README 的 **`[!WARNING] 自担风险`** 与 **`部分用了 AI，但不是 vibecoded`** 两条说明。

- 状态：草稿
- 最近核验：2026-11-24（阅读默认分支 `main` 上的 `README.md` 全文与文件清单、`LICENSE`、Release 列表，用 ungh.cc 与 shields.io 取元数据；**未 clone、未构建、未运行、未清理任何文件**）
- 适用范围：**Windows 与 Linux**（Go 单二进制，无外部依赖）；终端 TUI；**支持 Flatpak，不支持 Snap**

## 核心结论

**事实：它是一个覆盖面很广的缓存清理 TUI，Go 单二进制、无依赖。** 覆盖三类：

- **系统层**：系统日志、临时文件、缩略图、shell history、包管理器缓存、着色器缓存。
- **浏览器**：Firefox / Chrome / Edge / Brave / Opera / Zen。
- **应用**：Steam / Epic / Discord / Telegram / Spotify。
- **开发工具**：VSCode / JetBrains / Slack / Go / Pip / NPM / Yarn / Cargo / Electron / NuGet / Gradle / Playwright / uv / Node。

**事实：它提供演练模式与自动模式。** 选项包括 `-a` 自动清理、**`-d` 演练（dry-run）**、`-s` 热键、`-v` 版本。README 还说明**支持 Flatpak、不支持 Snap**。

**事实：README 直接写了风险与来源说明。** 有 **`[!WARNING] 自担风险`** 与 **`[!NOTE] 部分用了 AI，但不是 vibecoded`** 两条；并说明亦发布在 **SourceForge**，被 Awesome TUIs / Awesome Go / Awesome Windows 收录；外部依赖为 `eiannone/keyboard`（MIT）、`golang.org/x/term`（BSD-3）、`shirou/gopsutil`（BSD-3）。

**判断：它的阅读价值在"一个清理工具如何组织上百个目标 + 提供演练模式"。** 值得借的是**目标清单化的覆盖面**与 **dry-run 先行**的交互；对使用者则要记住：**清理=改动文件系统**，且它覆盖 shell history、各类包管理器缓存等**会影响使用习惯乃至可复现性**的内容（包的缓存删掉后需重新下载）。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [Knuspii/CrunchyCleaner](https://github.com/Knuspii/CrunchyCleaner) |
| 许可证 | **GPL-3.0**（根目录 `LICENSE`） |
| 主语言 | shields.io 报 **Go 93.0%** |
| 关注度 | **196 Star / 9 Fork / 2 关注**（ungh.cc）与 **约 197 Star**（shields.io）；**0 个开放 Issue / 1 位贡献者**（2026-11-24；Star 两源相差 1，取近似值） |
| 维护状态 | **2025-08-31 创建**；`pushedAt` **2026-11-18**；默认分支 `main` |
| 发行版 | ungh 返回 **11 条 Release**（可能被截断，按下界看待）；最新 **`v2.9.0`**（2026-10-29） |
| 仓库文件 | `main` **22 项**（ungh.cc 文件清单，**可能不完整，仅作下界**；**体量很小，单二进制项目**） |
| 外部依赖 | `eiannone/keyboard`（MIT）、`golang.org/x/term`（BSD-3-Clause）、`shirou/gopsutil`（BSD-3-Clause） |
| 分发 | 亦发布于 SourceForge；被 Awesome TUIs / Awesome Go / Awesome Windows 收录 |

## 功能与形态

- **命令行选项**：`-a` 自动清理、`-d` 演练（dry-run）、`-s` 热键、`-v` 版本。
- **系统层清理**：日志、临时文件、缩略图、shell history、包管理器缓存、着色器缓存。
- **浏览器**：Firefox / Chrome / Edge / Brave / Opera / Zen。
- **应用**：Steam / Epic / Discord / Telegram / Spotify。
- **开发工具**：VSCode / JetBrains / Slack / Go / Pip / NPM / Yarn / Cargo / Electron / NuGet / Gradle / Playwright / uv / Node。
- **平台**：Windows、Linux（**Flatpak 支持、Snap 不支持**）。

## 使用前需要注意

- **⚠️ 清理 = 改动文件系统（README 明示"自担风险"）**：虽有 `-d` 演练模式，**正式执行会删除文件**；建议先演练。
- **⚠️ 删除范围包含"使用习惯 / 可复现性"相关内容**：shell history、各包管理器缓存等被清掉后**无法还原**，且会导致后续需重新下载依赖。
- **⚠️ 不支持 Snap**：若依赖 Snap 安装的软件，其缓存不在清理范围内。
- **⚠️ `部分用了 AI` 的来源说明**：README 的 `[!NOTE]` 自述**部分使用了 AI，但不是 vibecoded**；**代码来源与质量本笔记未审计**。
- **⚠️ 单贡献者项目**：**1 位贡献者 / 0 个开放 Issue**；发布亦在 SourceForge（**分发渠道非唯一**）。
- **⚠️ GPL-3.0 强 copyleft**：二次分发与衍生需遵循 GPL-3.0。
- **本笔记未做任何实测**：未 clone、未构建、未运行、未清理任何文件；所有功能描述均取自 README 与第三方元数据，**未独立验证**。

## 什么时候会再看

- 想参考"**把上百个清理目标清单化组织进一个 Go 单二进制 TUI**"时的做法。
- 想参考"**清理工具提供 dry-run 演练模式**"这类交互时。
- 想对照"**Windows / Linux（本篇）与 macOS（`Vervain`）清理工具在安全承诺上的写法差异**"时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **跨平台对照：同为"清理工具"**：[Vervain：只进废纸篓的 macOS 清理工具](Vervain-只进废纸篓的macOS清理工具.md)——那是 **Swift + SwiftUI 的 macOS 原生应用**（"只进废纸篓 + 可还原 + 不确认不清理"三承诺）；本篇是 **Go 终端 TUI**（`-d` 演练 + 自担风险）。可对照两者安全承诺的写法差异。
- **同为 Go 编写的终端 TUI**：[bgscan：终端里的多协议 IP 扫描与隧道验证器](bgscan-终端里的多协议IP扫描与隧道验证器.md)——两者都是 **Go 单二进制 + 终端 TUI**，可对照"磁盘侧"与"网络侧"两类 TUI 的交互设计。

## 参考来源

- 仓库主页与 `README.md`（`main` 分支，核验日期 2026-11-24）：https://github.com/Knuspii/CrunchyCleaner
- 许可：根目录 `LICENSE`（GPL-3.0）；外部依赖许可：`eiannone/keyboard`（MIT）、`golang.org/x/term`（BSD-3-Clause）、`shirou/gopsutil`（BSD-3-Clause）
- 元数据（Star / Fork / 关注 / Issue / 贡献者 / 创建与推送时间 / 默认分支 / Release 列表 / 文件清单）：ungh.cc 的 `repos` / `releases` / `files` 接口与 shields.io 徽章，均于 2026-11-24 核验

以上信息核验于 2026-11-24：仓库内容、Star 数与 Release 列表可能变化。**未 clone、未构建、未运行、未清理任何文件**；文中所有功能描述均为 README 与第三方元数据自述，本笔记未独立验证。
