# Vervain：只进废纸篓的 macOS 清理工具（Apple 签名公证 · 三条承诺）

> 记录一个免费的 macOS 清理工具：Swift 6 + SwiftUI，**已 Apple 签名并公证**，并公开三条承诺——**不永久删除（只进废纸篓、可 History 还原）**、**不确认不清理（危险项不预选）**、**数据不出 Mac（无分析、无账号）**。它的阅读价值主要在"**把删除动作收敛到单一服务**"与"**用固定工具 + 固定参数**"这两条工程约束。

- 状态：草稿
- 最近核验：2026-11-24（阅读默认分支 `main` 上的 `README.md` 全文与文件清单、`LICENSE`、Release 列表，用 ungh.cc 与 shields.io 取元数据；**未 clone、未构建、未安装、未运行、未清理任何文件**）
- 适用范围：**macOS 15+**；Swift 6 + SwiftUI 原生应用；官网 vervain.app

## 核心结论

**事实：它是一个"只进废纸篓"的 macOS 清理工具，并已签名公证。**

- **三条公开承诺**：① **不永久删除**——删除只进废纸篓，可从 **History** 还原；② **不确认不清理**——危险项不预选；③ **数据不出 Mac**——无分析、无账号，**唯一网络请求是可关闭的更新检查**。
- **签名与公证**：README 说明 **Apple 签名并公证**（与"未签名 / 需手动放行"的工具形成对照）。
- **功能**：Smart Scan 健康分、System Junk、App Uninstaller、Disk Analyzer、Project Artifacts（`node_modules` / `target` / `Pods`）、AI Models（Hugging Face / Ollama / LM Studio）、System Status / Maintenance。
- **语言**：8 种界面语言，含简体中文。

**事实：它在工程上把"删除"收敛得很紧。** README 说明：**唯一的删除调用是 `FileManager.trashItem` 与 `NSWorkspace.recycle`，集中在单一 `CleanupService`**；**不用 AppleScript、不跑 shell**；外部工具限定在**固定清单**（`qlmanage` / `killall` / `ps` / `tmutil` / `git`）且**参数固定**。

**判断：它的阅读价值在"如何把危险动作做成可审计的少数几条路径"。** 对一个"清理工具"来说，最值得学的是**删除路径唯一化 + 外部命令白名单 + 参数固定**这套约束；同时也说明清理工具并非必须索取完全磁盘访问（README 说明**可不给完全磁盘访问**）。需要记住它仍是**单贡献者项目**，且"只进废纸篓"意味着**空间回收依赖用户自己清空废纸篓**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [yakupbulbul/Vervain](https://github.com/yakupbulbul/Vervain) |
| 许可证 | **MIT**（根目录 `LICENSE`） |
| 主语言 | shields.io 报 **Swift 97.8%** |
| 关注度 | **102 Star / 4 Fork / 2 关注 / 0 个开放 Issue / 1 位贡献者**（2026-11-24；ungh.cc 与 shields.io 两源一致） |
| 维护状态 | **2026-05-25 创建**；`pushedAt` **2026-11-23**（**活跃**）；默认分支 `main` |
| 发行版 | ungh 返回 **5 条 Release**（可能被截断，按下界看待）；最新 **`v2.2.0`**（2026-11-10） |
| 仓库文件 | `main` **189 项**（ungh.cc 文件清单，**可能不完整，仅作下界**） |
| 官网 | <https://vervain.app> |

## 功能与形态

- **Smart Scan**：给出健康分并汇总可清理项。
- **System Junk**：系统垃圾清理。
- **App Uninstaller**：卸载应用。
- **Disk Analyzer**：磁盘占用分析。
- **Project Artifacts**：清理 `node_modules` / `target` / `Pods` 等工程产物。
- **AI Models**：管理 Hugging Face / Ollama / LM Studio 的本地模型缓存。
- **System Status / Maintenance**：系统状态与维护项。
- **承诺**：只进废纸篓 + History 还原；危险项不预选；无分析无账号、数据不出机。

## 使用前需要注意

- **⚠️ 清理类工具固有风险**：即便有"只进废纸篓 + History 还原"，**清空行为仍会改动文件系统**；建议先看 README 与对比表，自行判断。
- **⚠️ 必须自己清空废纸篓才能回收空间**：删除只进废纸篓，**空间不会立刻释放**。
- **⚠️ 单贡献者项目**：**1 位贡献者 / 0 个开放 Issue**；迭代节奏需自行观察。
- **⚠️ 与同类工具的对比来自项目自述**：README 附有与 Mole / CleanMyMac / OnyX / AppCleaner 的对比表，**属作者视角，非中立评测**。
- **⚠️ 功能与"承诺"未经复现**：三条承诺、删除路径唯一化、外部命令白名单等均为 README 自述，**本笔记未审计源码**。
- **本笔记未做任何实测**：未 clone、未构建、未安装、未运行、未清理任何文件；所有功能描述均取自 README 与第三方元数据，**未独立验证**。

## 什么时候会再看

- 想参考"**把危险动作（删除）收敛到单一服务、外部命令用白名单 + 固定参数**"的工程约束时。
- 想参考"**清理工具如何不索取完全磁盘访问也能工作**"的权限取舍时。
- 想对照"**macOS 清理工具（本篇）与 Windows / Linux 清理工具（`CrunchyCleaner`）在安全承诺上的不同写法**"时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **跨平台对照：同为"清理工具"**：[CrunchyCleaner：Windows 与 Linux 的缓存清理 TUI](CrunchyCleaner-Windows与Linux的缓存清理TUI.md)——那是 **Go 单二进制的终端 TUI**（Windows / Linux）；本篇是 **Swift + SwiftUI 的 macOS 原生应用**。可对照两者对**"自担风险"**与**"只进废纸篓 / 可还原"**两种安全承诺的写法差异。
- **同为 macOS 原生、本地运行的小工具**：[kitty-tools：原生 macOS 与 Windows 的菜单栏效率工具箱](kitty-tools-原生macOS与Windows的菜单栏效率工具箱.md)、[tendedero：把截图与剪贴板挂在屏幕顶端的 macOS 菜单栏小应用](tendedero-把截图与剪贴板挂在屏幕顶端的macOS小应用.md)——可对照"清理工具"与"效率工具"两类在**权限面**与**签名 / 公证**上的处理。

## 参考来源

- 仓库主页与 `README.md`（`main` 分支，核验日期 2026-11-24）：https://github.com/yakupbulbul/Vervain
- 许可：根目录 `LICENSE`（MIT）
- 官网：https://vervain.app
- 元数据（Star / Fork / 关注 / Issue / 贡献者 / 创建与推送时间 / 默认分支 / Release 列表 / 文件清单）：ungh.cc 的 `repos` / `releases` / `files` 接口与 shields.io 徽章，均于 2026-11-24 核验

以上信息核验于 2026-11-24：仓库内容、Star 数与 Release 列表可能变化。**未 clone、未构建、未安装、未运行、未清理任何文件**；文中所有功能描述与"承诺"均为 README 与第三方元数据自述，本笔记未独立验证。
