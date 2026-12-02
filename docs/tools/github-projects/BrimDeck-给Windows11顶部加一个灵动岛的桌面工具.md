# BrimDeck：给 Windows 11 顶部加一个"灵动岛"的桌面工具

> 记录一个把 AI 编码工具配额、音乐、系统读数、外设电量、剪贴板与文件暂存集中到屏幕顶部的 Windows 11 原生小工具（`MoFeng2223/BrimDeck`）。三条先记住：**它是 C#/WPF 写的原生 Windows 应用，常驻屏幕顶部、指针悬停展开**；**能自动读取本机已登录的 Claude / Codex / Cursor 等工具的配额与用量，不要求手动填 key**；**README 明确"从不修改 / 续期 / 结束别人的登录"，token 只驻内存、API key 由 Windows 加密存储**。

- 状态：草稿
- 最近核验：2026-12-01（阅读 `main` 分支 README（中英双版）与 LICENSE 头部、文件清单（720 项）、Release 列表与 ungh / shields 元数据；**未下载、未安装、未运行**）
- 适用范围：想给 Windows 桌面加一个"顶部状态挂件"，或想找一个集中查看 AI 编码工具配额 / 用量的工具时

## 核心结论

**事实：它是一个"Windows 版灵动岛"。** 自我定位是 "A Dynamic Island for Windows 11"，用 C# + WPF（.NET）写成原生应用，常驻屏幕顶部（Notch / Capsule / Indicator 三种收起样式），指针悬停展开、移开关闭；主打"性能与顺滑"。

**事实：核心卖点是把 AI 编码工具的配额 / 用量集中显示。** 面板按工具分列（最多 7 个），显示套餐、配额用量与重置倒计时，并汇总今日 / 近 7 天的 token 与估算成本；支持 Claude、Codex、Cursor、Antigravity 等。README 强调"检测本机已登录的工具即可用，无需填 key、无需额外登录"。

**事实：它还聚合了五类桌面信息。** 除 AI 用量外，面板还含：音乐控制（封面 / 歌词 / 均衡器，支持 Windows 媒体控制及网易云、QQ 音乐、Apple Music、酷狗）、系统监控（CPU / GPU / 内存 / 网络 / 磁盘 / 功耗 / 温度 / 帧率，页面改编自 macOS 工具 ftop，MIT）、外设电量（鼠标 / 键盘 / 耳机 / 手柄 / AirPods，只读不改）、剪贴板历史与文件暂存（拖入文件只记位置、不复制文件）。

**事实：隐私边界写得明确。** README 称：只读取各应用已保存的登录状态与用量记录，**从不修改、续期或结束它们的登录**；登录 token 只在内存中使用、不落盘，手填的 API key 由 Windows 加密存储在本机；剪贴板历史与文件列表只存本机、不上传；联网仅用于读取配额 / 用量、更新模型价格、获取歌词封面与检查更新。

**事实：项目活跃、更新频繁。** 2026-09-03 创建，`pushedAt` 2026-11-30（几乎当天）；ungh 上 Release 已达上限（≥30 条），最新为 `v1.4.0-alpha.1`；贡献者 20 人。

**判断：它是"信息聚合型桌面挂件"，价值在"一处看清"而非单点功能。** 每个子功能（音乐控制、系统监控、剪贴板）都有更专一的替代品，BrimDeck 的取舍是"把常用的几件小事叠到一个顶部挂件里"。是否值得用，取决于你是否需要一个常驻顶部的信息聚合位，以及是否用到了它读取 AI 配额那部分——那部分是相对少见的。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [MoFeng2223/BrimDeck](https://github.com/MoFeng2223/BrimDeck) |
| 描述（API） | "A Dynamic Island for Windows 11 with AI coding tool quotas, usage tracking, music controls, and more." |
| 形态 | 原生 Windows 11 桌面应用（C# + WPF / .NET），常驻屏幕顶部的"灵动岛"挂件 |
| 许可证 | **Apache-2.0**（`LICENSE`；系统监控页改编自 MIT 的 ftop，第三方许可见 `ThirdPartyNotices.txt`） |
| 主语言 | **C# 99.1%** |
| 界面语言 | 英语、简体中文 |
| 关注度 | ungh **1084 Star / 107 Fork / 1 关注** vs shields **1.1k / 107**；**44 open Issue、20 贡献者**（2026-12-01） |
| 创建 / 最近推送 | **2026-09-03 创建**；`pushedAt` **2026-11-30**、`updatedAt` 2026-11-30 |
| 默认分支 / Release | **`main`**；Release **≥30**（ungh 上限），最新 `v1.4.0-alpha.1` |
| 文件规模 | **720 项**；`src`、`docs`、`installer`、`releases`、`scripts`、`tests` |
| 贡献流程 | 新功能与通用修复走 `dev` 分支；版本进入测试后建 `release/<version>` 分支只收修复 |

## 功能与形态

- **收起样式**：Notch（默认）、Capsule、Indicator 三种；可显示配额环、时间、系统读数、外设电量、文件计数，并可贴屏幕四边或藏进任务栏。
- **AI 用量页**：每工具一列，显示套餐、配额用量、重置倒计时；底部汇总 token 与估算成本；可按工具 / 日期看模型级明细。
- **音乐页**：曲目信息、同步歌词、进度与播放控制；多播放器切换 / 固定 / 忽略；均衡器可视化。
- **系统监控页**：CPU / GPU / 内存 / 网络 / 各核心占用、最忙应用、磁盘、功耗、电池，可选温度与帧率；页面取自 ftop（MIT）并适配 Windows。
- **外设电量页**：无线鼠标 / 键盘 / 耳机 / 手柄 / 笔的电量环，只读。
- **剪贴板与文件暂存**：剪贴板历史（可设保留 1/7/30 天或退出即清，支持收藏与分类）；拖入文件只记位置、点击粘贴或拖出。
- **面板主题**：内置 Dark / Light / One Dark Pro / GitHub / Dracula / Night Owl / Island Holiday / Pixel Blocks / Cyberpunk 等，可自定义；字体与透明度可调。
- **交互与兼容**：全局快捷键、鼠标穿透、100% / 150% 缩放、全屏自动隐藏、资源占用档位（Saver / Balanced / Smooth）。
- **安装**：Windows 11 x64（Win10 2004+ 有限支持）；安装版或便携版，数据存 `%LOCALAPPDATA%\BrimDeck`。

## 使用前需要注意

- **⚠️ 未下载、未安装、未运行。** 本笔记仅基于 README、文件清单与元数据；功能表现、资源占用与稳定性均未验证。
- **⚠️ 需要 Windows 11（x64）。** README 明示 Win10 仅"有限支持"；部分系统读数（CPU 温度 / 功耗）在不少机器上 Windows 不提供，需另开"增强传感器"或配合 HWiNFO / LibreHardwareMonitor。
- **⚠️ 读取第三方 AI 工具的登录态与用量。** 它靠读取本机已登录应用保存的凭证 / 记录来取配额。README 承诺"只读、不改登录、token 不落盘、key 由 Windows 加密存储"，但**这是项目自述，本笔记未审计代码验证**；对凭证敏感的机器请自行评估。
- **⚠️ 估算成本不等于实际账单。** README 明确成本来自各服务上报金额或公开模型价格，仅示意用量，实际订阅费用以各平台账单为准。
- **⚠️ 关注度两源略有差异。** ungh **1084 / 107** vs shields **1.1k / 107**，均按 2026-12-01 快照；44 open Issue 不算少。
- **⚠️ 项目较新（2026-09 创建）。** 存在 `alpha` 版本，接口 / 行为可能变动；README 中的 QQ 群与 roadmap 为其主要沟通渠道。
- **⚠️ README 中大量徽章与相对链接已改写为纯文本或 https 绝对链接**（如 `LICENSE`、`ThirdPartyNotices.txt`、`docs/…`，以及 ftop 仓库链接改为 https）。

## 什么时候会再看

- 想在 Windows 上找一个"常驻顶部的信息聚合挂件"（AI 配额 + 音乐 + 系统监控 + 剪贴板 + 外设电量）时；
- 想参考"**如何读取多家编码工具的登录态 / 用量来做统一配额面板**"（对照 [codeburn](codeburn-本地追踪AI编码Token用量与成本.md)）时；
- 想对照"**Windows 原生 WPF 做屏幕顶部覆盖层**"的实现形态时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同为"AI 编码工具用量 / 成本追踪"，界面形态不同**：[codeburn：本地追踪 AI 编码 Token 用量与成本](codeburn-本地追踪AI编码Token用量与成本.md)——那是**本地用量 / 成本追踪**（更聚焦 token 与花费）；本篇把配额 / 用量叠进一个**桌面顶部挂件**，还捎带音乐、系统监控等。可对照"**专一追踪器**"与"**信息聚合挂件**"两种做法。
- **同为"常驻桌面 / 顶栏的效率小工具"，覆盖不同**：[kitty-tools：原生 macOS 与 Windows 的菜单栏效率工具箱](kitty-tools-原生macOS与Windows的菜单栏效率工具箱.md)——那是**菜单栏效率工具箱**（批量处理类小工具）；本篇是**屏幕顶部信息挂件**。可对照"**工具箱**"与"**信息面板**"两种桌面增强形态。
- **都含"剪贴板历史"能力，定位不同**：[clipboardline：跨 macOS 与 Windows 的剪贴板收纳与本地库](clipboardline-跨macOS与Windows的剪贴板收纳与本地库.md)——那是**以剪贴板为核心**的收纳与本地库；本篇的剪贴板只是**多个挂件面板之一**。
- **同为"挂在屏幕顶端的桌面小挂件"，平台与重心不同**：[tendedero：把截图与剪贴板挂在屏幕顶端的 macOS 小应用](tendedero-把截图与剪贴板挂在屏幕顶端的macOS小应用.md)——那是 **macOS** 的截图 / 剪贴板挂件；本篇是 **Windows 11** 的多信息挂件。可对照两个平台"顶部挂件"的不同取舍。

## 参考来源

- 项目仓库与 README（中 / 英）：https://github.com/MoFeng2223/BrimDeck
- 许可证：https://github.com/MoFeng2223/BrimDeck/blob/main/LICENSE
- 系统监控页来源（ftop，MIT）：https://github.com/Nongfsq/ftop
- 元数据（Star / Fork / Issue / 贡献者 / 时间 / 文件数 / 许可）：ungh.cc 与 img.shields.io，2026-12-01

以上信息核验于 2026-12-01，Star 数与版本都可能变化。**未下载、未安装、未运行**；隐私与"只读不改登录"承诺均为项目 README 自述、未审计代码验证，不构成安全性背书。
