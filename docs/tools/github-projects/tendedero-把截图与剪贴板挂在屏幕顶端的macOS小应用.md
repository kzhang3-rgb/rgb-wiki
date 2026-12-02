# tendedero：把截图与剪贴板挂在屏幕顶端的 macOS 菜单栏小应用

> 一个**本地、无网络**的 macOS 菜单栏小工具：你截的每一张图、复制的每一段文/图/链接，都"挂"在屏幕上沿一条细线上，鼠标靠上去就滑下来。最该先记清的两条边界是——**它是 MIT，但 MIT 只覆盖源码，名字与图标不在内**（所以 GitHub 的许可证徽章识别为"not identifiable"）；**它要在本机读取截图里的文字**（用于搜索），这是一次"把屏幕内容交给一个 App 在本地 OCR"的取舍。

- 状态：草稿
- 最近核验：2026-11-24（阅读 `main` 分支 `README.md` 全文（约 10 KB）、根目录 `LICENSE`（`MIT License`，含额外的 name/icon 条款）、`main` 分支完整文件清单（158 个文件）与 ungh.cc 元数据、Release 列表、shields.io 徽章；**未 clone、未下载安装包、未安装、未运行、未做任何截图或剪贴板测试**）
- 适用范围：**macOS 14 Sonoma 或更高**（Apple 芯片与 Intel 通用一份下载）；本体是菜单栏常驻的**原生 App**（Swift / AppKit / SwiftUI），可用 Homebrew（`brew install tendedero`）或 DMG 安装；**不适用于 Windows / Linux**

## 核心结论

**项目自述（事实）**：tendedero 是一个"**把截图与剪贴板挂在屏幕顶端的 macOS 小应用**"。README 首句即为 "Every screenshot you take, and anything you copy, hangs on a line just above your screen."——鼠标停在菜单栏中间，细线**滑下来**；移开，它**收起**。它把自己定位成"替代桌面上散落的截图缩略图 + 归拢剪贴板"的小工具，并强调 **"Private by design. No account. No network. No analytics."**（无账号、无网络、无遥测）。

**三条最值得记的点：**

1. **"挂线"是它的核心隐喻，截图/文字/链接/图片各有一条独立开关。** 截图会**跳过桌面**直接飞上来（不再有浮动缩略图、不再等 5 秒），屏幕录制也挂上去（带播放按钮、长按可裁剪）；复制来的**文本**变成一张"便签"，**Markdown 渲染、代码保留换行**；**链接**挂成带站点与路径的卡片，双击用浏览器打开。
2. **"看清内容"靠本地 OCR + 搜索线。** 按 `⌃⌥F`（或菜单"Search the line"）输入关键词，**只有命中的留在线上**——它能搜到**截图里的文字**（"read on your Mac the moment it hangs"），以及每条便签与链接的文字。**这段文字识别是在本机完成的**（配合 "No network" 的自述）。
3. **剪贴板有明确的"不采集清单"。** README 写明：**不保留密码框里的内容、密码管理器标记为私密的内容、以及通过 Universal Clipboard 从别台设备来的内容**——这是它对自己"读剪贴板"这一行为的边界声明。

**我的判断（未经实测）**：这是一个**单人开发、更新极勤的原生小工具**（创建到核验仅一个多月，已发 13 个 Release）。它值得记的不是功能多，而是**"本地优先 + 明确不做网络/账号/遥测"这条取舍**，以及**一条容易被忽略的许可边界**：源码 MIT，但 **`LICENSE` 后半段额外声明"MIT 不授予 Tendedero 名字与图标的任何权利"**，改版再分发必须换名换图标——所以 GitHub 的许可证徽章会显示 `not identifiable by github`，**不能只看徽章就当成"标准 MIT"**。功能、性能与 OCR 效果**我均未复现**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [alejandrobujan/tendedero](https://github.com/alejandrobujan/tendedero) |
| 描述 | "Capture it. Copy it. Hang it all out to dry. A tiny native macOS app that hangs every screenshot, and anything you copy, on a line at the top of your screen, and finds any word on it." |
| 归属 | 个人开发者 **Alejandro Buján**（`LICENSE` 署 `Copyright (c) 2026 Alejandro Buján`；官网/作者站 <https://alejandrobujan.com>，作品站 <https://tendedero.app>） |
| 许可证 | `LICENSE` 为 **MIT**（标准全文）+ **一条额外条款**：MIT 只覆盖源码，**不授予 Tendedero 名字与图标（含 `scripts/make-icon.swift` 生成的图标与 `docs/` 图片）任何权利**；修改/再分发版**必须换名换图标**，且不得暗示与作者有关。**因含附加文字，GitHub/shields 徽章识别为 `not identifiable by github`**（另有 Tech Specs 表口径"MIT for the code. The name and icon are not included."） |
| 主语言 | **Swift 97.2%**（shields.io `languages/top`，2026-11-24） |
| 技术栈 | **Swift + AppKit + SwiftUI** 原生 App（`Package.swift` 声明）；菜单栏常驻、自定义透明面板（`LinePanel` / `LineView` / `PeggedView`）；本机文字检索（`SearchIndex`）；用自家 `scripts/*.swift` **以代码画出图标与 README 插图**，`scripts/make-dmg.sh` 打包 DMG |
| 关注度 | **3,402 Star / 303 Fork / 8 Watcher**（ungh.cc，2026-11-24 快照）；开放 Issue **26**、贡献者 **26**（shields.io，2026-11-24；shields Star 同期显示 **3.4k**） |
| 维护状态 | **2026-10-07 创建**；ungh 报 `pushedAt` **2026-11-18**、`updatedAt` **2026-11-23**，`last-commit` 徽章 "today"（**活跃**） |
| 默认分支 | `main` |
| 发行版 | **13 个 Release**（ungh.cc，2026-11-24）：最新 **`v2.0.0`**（"Tendedero 2.0.0"，2026-11-10 发布），其后为 `v1.9.0` · `v1.8.1` · `v1.8.0` · `v1.7.0` · `v1.6.1` · `v1.6.0` · `v1.5.0` · `v1.4.0` · `v1.3.0` · `v1.2.0` · `v1.1.0` · `v1.0.0`。资产为约 2.1–2.7 MB 的 `Tendedero-<版本>.dmg`（另有同名 `Tendedero.dmg` 固定链接）；多个 Release 说明里附 **SHA-256**，并称"**Signed with a Developer ID and notarized by Apple**"（ungh 未显示 tag 总数，属**下界**） |
| 体积 / 目录 | `main` 分支 **158 个文件**；顶层以 `docs`（91）、`Sources`（50）、`scripts`（8）、`.github`（4）为主；根目录含 `README.md`（约 10 KB）· `LICENSE`（含 name/icon 条款）· `CONTRIBUTING.md` · `Package.swift`；`Sources/Tendedero/` 下为各 `.swift` 源码与 `Resources/<lang>.lproj/` 本地化（README 称共 **15 种语言**） |
| 官网 / 文档 | 产品站 **<https://tendedero.app>**（可在浏览器里试用其"小桌面"演示）；安装见 README 的 Install / Build from source 两节，贡献见 `CONTRIBUTING.md` |

> 口径说明：关注度为 **2026-11-24 快照**（ungh.cc 与 shields.io，两者 Star/Fork 略有时间差）。本次**只用 ungh.cc / shields.io，未调用 api.github.com**；**未 clone、未安装、未运行**。

## 它能做什么（README 自述）

- **截图即上墙**：每个截图飞上来挂在线的最右；**跳过桌面**（可替你把系统截图设置改成"不显示浮动缩略图、存到它自己的文件夹"，改前的设置会被保存、退出或关闭时还原）。
- **屏幕录制也挂**：带播放按钮，长按可裁剪。
- **剪贴板三开关**（默认全关）：复制的**图片**、**文本**、**链接**各有一个开关，开哪个挂哪个；菜单栏"衬衫"图标在任一开关打开时会被填色。
- **复制来的文本 → 便签（Note）**：首行作标题，Markdown 渲染，代码保留换行；单击复制回原样式，长按编辑，"Hold"可钉在你面前当可选中文本。
- **搜索线（`⌃⌥F`）**：输入关键词，只留命中项；能搜**截图里的文字**（挂上时在本机读取）、每条便签与链接的文字；`Return` 复制最新的命中。
- **手势与快捷键**：单击复制、长按（Markup）标注、双击预览（链接则在浏览器打开）、Force click 快速查看、拖进 App 发送副本、拖进文件夹留存、拖到废纸篓或点叉丢弃；`⇧` 点选多张、`⌘Z` 撤回、指针在照片上时 `Space`/`⌫` 生效。
- **Pin / Hold**：Pin 把某张定格在线左端（新截图不会把它挤掉）；Hold 把它摘下线、悬浮在你面前（可拖动、缩边、捏合缩放，可同时 Hold 多个）。
- **Finder 集成**：右键图片或文本文件 → "Hang on Tendedero"，以 Pin 形式挂上（原文件留在原地）。
- **肯綮的隐私口径**：READM 的 "Private by design" 明写 **无账号、无网络、无分析**，一切（含截图内文字识别）都在本机完成，挂上去的东西不会离开你的 Mac。

## 怎么用

- **下载**：从 GitHub 最新 Release 取 DMG，打开后把 Tendedero 拖进"应用程序"；或用 Homebrew：`brew install tendedero`。README 称它**已进入 Homebrew 本体**（早前在作者自建 tap `alejandrobujan/tap`，从旧 tap 迁移有专门命令）。
- **从源码构建**：`git clone` → `cd tendedero` → `scripts/build-app.sh` → `open build/Tendedero.app`。需要 Swift 工具链（Xcode 可选）；README 提示用 macOS 27 的命令行工具时，脚本会退回随附的 macOS 26 SDK，因为新 SDK 需要只有 Xcode 才带的 SwiftUI 宏插件。**本地构建是 ad-hoc 签名**，每次重建 macOS 会再问一次桌面访问权限。
- **首次启动**会**询问是否代管你的截图**（"Handle your screenshots"），同意则改掉浮动缩略图与保存位置；该设置随时可从菜单栏还原。
- **快捷操作**见 README 的"手势表"：`⌃⌥T` 显示/隐藏线，`⌃⌥F` 搜索线（均可在菜单栏改键或关闭）。

## 使用前需要注意

**① MIT ≠ 你可以随便改名分发。** `LICENSE` 前半是标准 MIT，**后半多加一段**：MIT **不授予名字与图标（含代码生成的图标与 `docs/` 图片）任何权利**，修改/再分发的版本**必须使用不同的名字与图标**，且不得暗示是 Tendedero 或被作者背书。这正是 GitHub 许可证徽章报 `not identifiable by github` 的原因——**别把徽章的"未识别"当成"无许可证"或"标准 MIT"**。

**② 它会读取你屏幕截图里的文字（本地 OCR）。** "Search the line" 能把截图中的字搜出来，意味着**截图内容会在你本机被识别成文本**。README 声称全程本机、无网络，但**该 App 我未安装、未运行、未抓包**——若你对"某类截图里的文字被解析"有顾虑，请自行评估，或对该功能保持关闭。

**③ 剪贴板监听有明确的排除项，但仍是"读剪贴板"。** README 声明**不保留密码框内容、密码管理器标记为私密的内容、以及 Universal Clipboard 跨设备内容**；但监听剪贴板本身意味着它能看到你复制的东西——**剪贴板里出现过的一切都应视为"可能被这个进程看到"**，这是所有剪贴板工具共有的取舍。

**④ 仅 macOS 14+，且我未验证签名/公证。** 发行说明称 DMG **经 Developer ID 签名并 Apple 公证**、并给出 **SHA-256**；但**我未下载、未校验哈希、未验签**，请在安装前自行核对哈希与签名（`spctl` / `codesign`）。

**⑤ 单人项目、迭代很快，风险随版本变化。** 核验时贡献者 26 人、开放 Issue 26 个、一年多来由作者主导高频发版（一个多月 13 个 Release）。**早期版本的功能与行为可能变动**，以你安装到的具体版本为准。

## 什么时候会再看

- 想找"**把截图与剪贴板从桌面/角落收成一条可搜索的线**"的 macOS 本地小工具时，先来查它的手势表与开关模型。
- 想复盘"**源码 MIT 但名字/图标另设条款**"这类许可边界该怎么记（MIT 全文 + 一段附加说明 → GitHub 徽章"未识别"）时。
- 想对照"**本地优先、无网络、无账号**"的小工具取舍时。
- 想参考"**用代码画出 App 图标与 README 插图、并用脚本打包 DMG**"这套自管理发布流程时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同为 macOS 原生、菜单栏常驻、本地运行的小工具**：[bowel：macOS 上不用 WebView 的 mihomo 客户端](bowel-macOS上原生Go渲染的mihomo客户端.md)——那是一个 macOS 菜单栏代理客户端（Go 原生渲染、无 WebView）；本篇是 macOS 菜单栏的截图/剪贴板挂线工具。两者可对照"**把一个常驻小能力做成菜单栏 App**"的两种做法。
- **同为桌面端、面向日常的轻量应用**（可对照"本地小工具"这一类目）：[MarkDew：Typora 风格的桌面 Markdown 编辑器](MarkDew-Typora风格的桌面Markdown编辑器.md)——一个桌面编辑器；[autoclip：把一个链接剪成多平台短视频的桌面工具](autoclip-把一个链接剪成多平台短视频的桌面工具.md)——一个桌面剪辑工具。二者与本篇都属"**桌面端的单点效率工具**"，只是处理的对象不同（编辑 / 剪辑 / 截图与剪贴板）。
- **同为 macOS 菜单栏的效率工具，但"单点工具 ←→ 一站式工具箱"**：[kitty-tools：原生 macOS 与 Windows 的菜单栏效率工具箱](kitty-tools-原生macOS与Windows的菜单栏效率工具箱.md)——它同样是 macOS 菜单栏常驻，但把剪贴板历史、启动器、翻译、截图、录屏录音与 12 个插件打包成一个工具箱；本篇只做"截图与剪贴板挂线"这一件事。可对照"**一个工具只做一件事**"与"**一个 App 装下很多件事**"的两种产品取舍；另可对照两者的许可边界——本篇是**源码 MIT（名字/图标另设条款）**，kitty-tools 则是**三支分支均未声明许可证**。

- **同源，却走向跨平台**：[ClipBoardLine](clipboardline-跨macOS与Windows的剪贴板收纳与本地库.md)——那是基于本篇 Tendedero（MIT，上游 1.5.0）修改而来的 fork，把剪贴板货架与本地 Library 扩展到 macOS + Windows 两端并加上 OCR 搜索；本篇是 macOS 菜单栏端的原版。可对照“上游单平台小工具”与“下游跨平台分支”的演进。
- **同为"把信息挂在屏幕顶端的常驻挂件"，平台与范围不同**：[BrimDeck：给 Windows 11 顶部加一个"灵动岛"的桌面工具](BrimDeck-给Windows11顶部加一个灵动岛的桌面工具.md)——那是 Windows 11 顶部聚合一排桌面信息（AI 用量、音乐控制等）的"灵动岛"；本篇是 macOS 菜单栏上挂截图与剪贴板的单点小工具。可对照"**顶部挂件**"在两大平台上的不同落法。
- **同为截图取向、平台不同**：[snow-shot：跨平台的开源截图与录屏工具](snow-shot-跨平台的开源截图与录屏工具.md)——那是跨平台（Windows/macOS）的专职截图录屏工具；本篇只把截图挂在菜单栏上做临时暂存。可对照"**专职截图录屏**"与"**截图只当挂件的一环**"。

## 参考来源

- 仓库主页与 README 全文（约 10 KB，核验日期 2026-11-24）：https://github.com/alejandrobujan/tendedero
- 许可证：https://raw.githubusercontent.com/alejandrobujan/tendedero/main/LICENSE（标准 MIT + "Name and icon" 附加条款）
- 元数据（Star / Fork / Watcher / 创建与推送时间 / 默认分支 / Release 列表 / 文件清单）：ungh.cc `repos`、`releases`、`files` 接口，2026-11-24
- 徽章值（stars / forks / issues / contributors / languages·top / last-commit / created-at / license）：shields.io，2026-11-24
- 产品站（README 指向）：https://tendedero.app
