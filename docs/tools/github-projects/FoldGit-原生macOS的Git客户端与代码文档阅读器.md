# FoldGit：原生 macOS 的 Git 客户端与代码 / 文档阅读器

> 记录一个 SwiftUI + AppKit 原生的 macOS Git 客户端：它把"AI 写代码、人来审 diff"当作主场景，把**仓库分组、工作树、提交图、单栏 / 双栏 diff、按代码块暂存、Markdown 与 Mermaid 预览**收进一个窗口；同时带一个 C# + WinUI 3 的 Windows 客户端，但作者自述没有 Windows 设备、那部分只是最简实现。安装包**未做 Apple 公证**，macOS 要求 **26 + Apple Silicon**。

- 状态：草稿（项目版本 **v0.6.0**，未到 1.0）
- 最近核验：2026-12-02（阅读 `main` 分支 `README.zh-CN.md` 218 行、`LICENSE`、文件清单 1,018 项、Release 列表 11 条，以及 ungh.cc / shields.io 元数据；**未 clone、未用 Xcode 构建、未安装、未打开任何仓库、未运行 Windows 客户端**）
- 适用范围：**macOS 26 及以上的 Apple Silicon Mac**（需已安装 Git）；Windows 侧另有 **Windows 11 24H2+ x64 / ARM64** 的最简客户端，但成熟度明显更低

## 核心结论

**事实：它是一个原生 macOS 应用，不是 Electron 套壳。** 界面用 **SwiftUI 与 AppKit** 实现，共享核心 **FoldGitCore** 是平台无关的 Swift 包（不依赖 AppKit / SwiftUI / macOS 偏好存储），macOS 应用通过本地 Swift Package 引用它；README 明确"不含 Electron，安装包小巧"。最低系统 **macOS 26**，仅支持 **Apple Silicon**，开发环境用 **Xcode 27.1 / Swift 6.4** 验证，共享核心要求 **Swift 6.2+**。

**事实：它的产品定位是"给 AI 生成代码做人工审阅的窗口"。** README 开篇写"越来越多的代码由 AI Agent 生成，人不必逐行写代码，查看改动也常常不必再打开 IDE。但生产代码仍需要有人过一遍：改了哪些文件、动了哪几行、有没有越界"。因此主界面围绕 **diff 与代码 / 文档阅读**：提交视角按提交看改动，目录视角浏览带语法高亮的完整文件；单栏与双栏 diff 随窗口宽度自动切换；可从任意差异跳转查看对应文件（macOS）；在目录视角打开 Markdown，可切换预览与源码，读当时的文档与 Mermaid 图表。

**事实：工作树是一等公民。** 自动发现关联工作树，带分支名显示在所属仓库下方；支持新建、移动、锁定、移除、清理缺失记录；「完成工作树」可合并到目标分支并收尾清理；侧边栏显示各工作树状态，已合并的可一键清理；合并冲突在原生弹窗中处理。仓库侧采用**分组而不移动文件夹**：导入一个目录，其中的仓库自动成组，也可自建分组把不同位置的仓库收在一起，不活跃仓库可再折一层。

**事实：日常 Git 操作覆盖得比较完整。** 提交图（当前分支或全部提交）、按代码块暂存、修改上次提交、撤销提交、提交信息模板与常用片段；分支 / 标签的切换、合并、重命名、删除与任意比较；快速搜索按作者、邮箱或提交信息实时筛选历史（后台执行、复用索引、分页返回、新输入取消旧查询、支持中文输入法上屏后触发）；推送 / 拉取、Stash、自动获取（只下载不合并）、在编辑器或终端中打开；亮暗色外观、8 种界面语言。

**事实：Windows 客户端存在，但作者自己标为"最简实现"。** 仓库里有一个基于 **C#、WinUI 3、.NET 10** 的 Windows 客户端（**Windows 11 24H2 及以上，x64 / ARM64**），Release 提供 EXE，README 说安装包已带运行时、无需另装；但作者明说"**目前只是最简实现，作者没有 Windows 设备，无法继续打磨**"，并欢迎他人参与。

**判断：它的差异化不在"又一个 Git GUI"，而在"把审阅链路做短"。** 工作树优先、提交 / 目录双视角、按代码块暂存、从 diff 直接跳到源文件、Markdown / Mermaid 预览——这些组合明显是围绕"看 AI 改了什么、上下文是什么"设计的，而不是围绕"执行复杂 Git 命令"。对经常审 AI 生成 diff 的人，这比功能更全但更重的客户端更贴合。

**判断：门槛与成熟度是主要问题。** **macOS 26 + Apple Silicon** 把大量用户直接排除在外；安装包**未公证、ad-hoc 签名**，首次打开要绕 Gatekeeper；应用内更新走 **Sparkle + EdDSA**，不使用 Developer ID；Windows 客户端又是"作者无法打磨"的状态。加上仓库 **2 位贡献者、v0.6.0、3 个开放 Issue**，更适合当"值得关注的原生小工具"，而不是团队标准工具。

## 项目信息

| 项 | 内容 |
| --- | --- |
| 仓库 | [dufu1991/foldgit](https://github.com/dufu1991/foldgit) |
| 归属 | 个人开发者 dufu；README 称"由 dufu 独立开发和维护"，自有代码版权归 dufu |
| 定位 | 自述 `A native, lightweight Git client for macOS. Manage repositories and worktrees, review diffs, and commit changes in one window.` |
| 许可证 | **MIT**（`LICENSE` 1,063 字节）；第三方组件保留各自许可 |
| 主语言 | shields `languages/top` 为 **73.0%**（未返回语言名；从目录看主体是 Swift + C#） |
| 技术栈 | macOS：**SwiftUI + AppKit**、共享 **Swift Package（FoldGitCore）**、XcodeGen、Sparkle 应用内更新；Windows：**C# + WinUI 3 + .NET 10**；网站为静态页（Python 脚本构建） |
| 关注度 | ungh **158 Star / 11 Fork / 2 watchers**；shields **193 Star / 14 Fork / 3 open Issue / 2 contributors**（2026-12-02 快照，两源星数差异明显） |
| 活跃度 | **2026-10-28 创建**；`updatedAt` 2026-11-11T04:38Z；`pushedAt` 2026-11-10T05:34Z；默认分支 **`main`** |
| Release | **11 条**（ungh 返回计数，低于其约 30 条上限）；最新 **`v0.6.0`（2026-11-25）**，此前 `v0.5.2`（11-10）、`v0.5.1`（11-09）、`v0.5.0`（11-06）；`pushedAt` 早于最新 Release，可能由发布工作流从 tag 构建 |
| 分发物 | macOS `FoldGit-macOS-arm64.dmg`（README 指定）、Homebrew cask `dufu1991/tap/foldgit`；Windows x64 / ARM64 EXE 安装包 |
| 文件规模 | **1,018 项**（ungh 文件清单，仅当下界） |
| 目录结构 | `Shared/`（`FoldGitCore`、品牌资源、文件图标、8 语言本地化、许可、跨语言样例、测试工具）、`Platforms/macOS/`（SwiftUI / AppKit、Xcode 工程、签名与导出配置）、`Platforms/Windows/`（WinUI 3、C# 核心、打包）、`Scripts/`（资源生成 / 校验 / 打包）、`website/`（落地页与手册） |
| 系统要求 | macOS **26+**、**Apple Silicon**、已安装 Git（可用 `xcode-select --install`）；Windows 侧 **Windows 11 24H2+**、x64 / ARM64 |

## 功能与形态

- **仓库分组**：所有仓库常驻侧边栏；导入目录自动成组，可自建分组跨位置收纳；分组不移动任何文件夹；可按目录名、仓库文件夹名或自定义显示名过滤；可按名称、最近打开、最近修改、最近添加排序或保留手动顺序。
- **工作树**：自动发现 / 新建 / 移动 / 锁定 / 移除 / 清理缺失记录；「完成工作树」合并到目标分支并收尾；侧边栏显示状态，已合并可一键清理；冲突用原生弹窗处理。
- **查看与提交**：提交图（当前分支或全部）、单栏 / 双栏 diff 自动切换、按代码块暂存、修改上次提交、撤销提交、提交信息模板与常用片段。
- **两种视角**：提交视角按提交看改动；目录视角浏览带语法高亮的完整文件，可从任意差异跳转（macOS）。
- **文档阅读（macOS）**：目录视角可打开 Markdown，切换预览 / 源码；提交差异里「预览此版本」可读当时的文档与 Mermaid 图表。
- **分支、标签与比较**：切换、合并、重命名、删除分支；管理标签；比较任意两个分支或标签。
- **搜索与导航**：按作者 / 邮箱 / 提交信息实时筛选历史；后台搜索、复用索引、分页、取消旧查询、支持中文输入法上屏触发；原生菜单栏可打开最近仓库、定位 HEAD、执行仓库与提交操作、控制差异显示。
- **日常操作**：推送 / 拉取、Stash、自动获取（只下载不合并）、在编辑器或终端中打开、亮暗色、8 种界面语言。

## 使用前需要注意

- **⚠️ 只支持 macOS 26+ 的 Apple Silicon Mac。** 最低系统版本非常新，Intel Mac 与更早的 macOS 都不在支持范围；README 也明确开发环境用 **Xcode 27.1 / Swift 6.4** 验证。**装之前先确认系统和芯片。**
- **⚠️ macOS 安装包未公证、ad-hoc 签名。** README 让用户在 Gatekeeper 拦截时去「系统设置 → 隐私与安全」点「仍要打开」，找不到时用 `xattr -dr com.apple.quarantine /Applications/FoldGit.app` 去掉隔离标记；本地打包脚本也明说"使用 ad hoc 签名，不执行 Apple 公证"。应用内更新走 **Sparkle + EdDSA**，不使用 Developer ID。**这意味着来源校验只能靠官方发布页与 SHA-256（仓库脚本会生成校验文件），不要从第三方镜像取包。**
- **⚠️ Windows 客户端只是最简实现。** README 直说作者**没有 Windows 设备**、无法继续打磨，Windows 11 24H2+ 之外不支持；把它当"可尝试的早期版本"，不要当 macOS 同等成熟度的成品。
- **⚠️ 需要本机已安装 Git。** macOS 上没有 Git 时需运行 `xcode-select --install`；应用本身不打包 Git。
- **⚠️ 版本与人手都还少。** **v0.6.0**、**2 位贡献者**、**3 个开放 Issue**；ungh 与 shields 的 Star / Fork 数差异明显（158/11 vs 193/14），引用时注明来源。**"原生、轻巧"目前更多是作者自述与界面定位，不是长期稳定性结论。**
- **⚠️ Markdown / Mermaid 预览、从 diff 跳转源文件等能力只在 macOS 侧。** Windows 客户端不提供同等阅读体验，跨平台协作时不要假设功能对齐。
- **⚠️ MIT 只覆盖自有代码。** Sparkle、ShikiSwift（MIT）、Swift Subprocess（Apache-2.0）、Swift System（Apache-2.0，含 Swift Runtime Library Exception）、Material Icon Theme（MIT）等第三方组件保留各自许可，清单在 `Shared/Resources/Licenses/LICENSE.txt` 并随应用分发。
- **⚠️ 本笔记未做任何实测。** 没有 clone、用 Xcode 构建、安装、打开仓库、执行提交或运行 Windows 客户端；所有行为描述来自 `README.zh-CN.md`、`LICENSE` 与公开元数据。

## 什么时候会再看

- 经常审 **AI Agent 生成的 diff**，想要一个"比 IDE 轻、比命令行直观"的原生窗口时。
- 同时管理多个仓库与**工作树**，希望不移动文件夹就能分组、并能一键完成 / 清理工作树时。
- 想在 Git 客户端里直接读 Markdown / Mermaid 文档、或从 diff 跳到源文件时（仅 macOS）。
- 想参考"**共享 Swift 核心 + 平台原生外壳**"如何在一个仓库里同时组织 macOS 与 Windows 客户端时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同为"把 Git 与 worktree 摆进一个审阅界面"，但服务对象不同**：[t3code](t3code-把编码智能体收进一个控制平面.md)——那篇是**编码 Agent 控制平面**，每个线程可独立 worktree，并在界面里 review diff、commit / push / 开 PR；本篇是**人用的原生 Git 客户端**，把审阅链路做短（提交 / 目录双视角、按代码块暂存、Markdown 预览）。可对照"Agent 跑完顺手审"与"人专门开窗审"两种工作流。
- **同为"围绕 worktree 与 PR 组织工作"，一个偏编排、一个偏阅读**：[agent-orchestrator](agent-orchestrator-编排编码Agent编队的桌面与移动工作台.md)——那篇管多个 Agent、分支与 worktree，并把评审意见回给对应 worker；本篇管仓库分组、工作树与 diff 阅读。可对照"编排运行"与"事后审阅"两类需求。
- **同为"审 AI 改动的 diff"，一个在隔离 worktree 里派 Agent、一个给人看**：[improve](improve-用最强模型审计代码库并为廉价模型写计划.md)——那篇让廉价 executor 在一次性 worktree 改代码、由更强模型审 diff；本篇是**人**在客户端里逐块暂存、逐版本读文档。可对照"模型审模型"与"人审模型"两条链路。

## 参考来源

- 仓库主页：<https://github.com/dufu1991/foldgit>（默认分支 `main`）
- 中文 README（218 行，本笔记主要依据）：<https://github.com/dufu1991/foldgit/blob/main/README.zh-CN.md>
- 英文 README：<https://github.com/dufu1991/foldgit/blob/main/README.md>
- 许可证（MIT）：<https://github.com/dufu1991/foldgit/blob/main/LICENSE>
- 第三方许可清单：`Shared/Resources/Licenses/LICENSE.txt`
- 官网与使用手册：<https://foldgit.com> / <https://foldgit.com/manual>
- 最新发布：<https://github.com/dufu1991/foldgit/releases/latest>（核验时为 `v0.6.0`）
- Windows 客户端说明：`Platforms/Windows/README.md`
- 元数据来源：ungh.cc `repos/dufu1991/foldgit`、`files/main`、`releases`，以及 shields.io 徽章（`stars` / `forks` / `license` / `languages/top` / `last-commit` / `created-at` / `contributors` / `issues`）
- 核验时间：2026-12-02

以上信息核验于 2026-12-02；未 clone、未用 Xcode 构建、未安装、未打开任何仓库、未运行 Windows 客户端，行为描述均来自仓库文档自述与公开元数据。
