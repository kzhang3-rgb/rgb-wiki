# mailflare-macos：自托管邮件服务 mailflare 的 macOS 客户端

> mailflare（自托管邮件平台，跑在 Cloudflare 上）的 **macOS 原生客户端**：邮件存本地所以打开快、可离线，登录方式有密码 / app password / 二维码，也能便捷接入 Gmail、Outlook、iCloud、Yahoo、Fastmail 或自填服务器；许可 **AGPL-3.0**，但它是**客户端而非服务**——必须有对应服务端或第三方邮箱账号才能用，且客户端与 mailflare 服务、第三方（Outlook OAuth）以及本机 macOS / Xcode 版本均需自行匹配。

- 状态：草稿
- 最近核验：2026-11-27（本项目**首次抓取失败**，改用补抓数据；阅读 `main` 分支 `README.md`（5,488 B）、`LICENSE`（AGPL-3.0 全文，34,488 B）、文件清单（244 项）、ungh.cc 补抓元数据与 shields.io 徽章；**未 clone、未用 Xcode 构建、未安装、未运行、未连接任何邮件服务器或 AI 服务**）
- 适用范围：macOS 15.3 或更高（README）；从源码构建需 Xcode 16 或更高。它是**本地桌面客户端**（Swift + `Mailflare.xcodeproj`），不自带邮件服务，需要连着 mailflare 服务端、第三方邮箱账号或自填服务器才有意义。

## 核心结论

**项目自述（事实）**：README 自述它是 "A fast Mac mail app for your Mailflare server, Gmail, Outlook, iCloud and more"，即 mailflare（**自托管邮件平台，跑在 Cloudflare 上**）的 Mac 客户端，也可接入其它邮箱；**邮件保存在 Mac 本地**，因此"打开快、可离线"。技术上为 Swift 源码 + Xcode 工程（`Mailflare.xcodeproj`），README 要求 **macOS 15.3 或更高**、构建需 **Xcode 16 或更高**，且从源码构建前须先 clone `mailflare-core`（共享引擎）到本项目同级目录。功能自述含：**Made for Mailflare**（密码 / app password / 二维码登录）、其它账号便捷接入（Gmail、Outlook、iCloud、Yahoo、Fastmail 等，或自填服务器）、多账号侧栏切换（单号一收件箱或合并查看）、离线阅读与重连后补发操作、富文本撰写（Cc/Bcc、草稿、回复、转发、撤销重做、模板、快速回复）、附件（拖放 / 粘贴文件与截图、预览裁剪、加文字箭头、发送前遮挡隐私）、**AI Writer**、整理（归档 / 删除 / 标垃圾 / 旗标 / 移动文件夹 / 退订）、标题栏搜索（本机保留的邮件里跨发件人 / 主题 / 正文搜，旧邮件搜服务器；可按未读 / 旗标过滤）、预读与 IMAP 推送、屏蔽远程图片与查看原始邮件、新邮件通知与 Dock 未读数、深浅色与快捷键、自动更新，以及**可读附件、可用 MCP 服务器的 AI 助手聊天面板**。README 另附 AI 功能说明、键盘快捷键表、Outlook OAuth 配置、隐私说明与构建步骤。

**我的判断（未经实测）**：

1. **它是 mailflare 官方客户端（同作者 `hieunc229`），但不自带服务**：价值取决于你是否用 mailflare 服务端或其它邮箱账号；单看客户端，Gmail / Outlook 等也能接入，但"Made for Mailflare"（专用登录方式）才是其差异点——**没有对应后端 / 账号，这个客户端本身不产生邮件能力**。
2. **"邮件存本地 + 离线 + 预读" 是卖点，也是使用重点**：本地留存意味着需关注**本地数据位置、Keychain 凭据管理与备份**；README 的隐私说明称密码与密钥存在 macOS Keychain，应用只连邮件服务器、更新用的 GitHub 与你选的 AI provider。
3. **版本兼容性未明确**：客户端要求 macOS 15.3+，而 mailflare 服务端在快速迭代（核验日前后仍在推送），**README 未给出客户端与服务端的明确兼容矩阵**，升级任一端前建议自测。
4. **AI 会把读到的邮件外发**：README 明示 AI 会把读到的邮件发送给你选择的 provider，想全本地可用本机 Ollama；AI 不会自行发信，草稿需人工点发送。
5. **AGPL-3.0 决定二次分发与商用边界**，改造后对外提供网络服务需开源修改版。
6. **我未实测**：功能、登录方式、OAuth 配置、AI / MCP 行为与费用均来自 `README.md`、`LICENSE` 与文件清单自述，实际可用性未验证；元数据亦来自补抓（见「使用前需要注意」）。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | `hieunc229/mailflare-macos` |
| 描述 | `Email client for macOS` |
| 许可证 | **AGPL-3.0**（`LICENSE`，34,488 B，GNU AGPL v3 全文） |
| 主语言 | **Swift**（文件清单以 `.swift` 源码与 `Mailflare.xcodeproj` Xcode 工程为主）；shields.io `languages/top` 报单项占比 **100.0%**（脚本仅记录百分比，**未记录具体语言名**） |
| 平台 / 技术要求 | 运行需 **macOS 15.3 或更高**；从源码构建需 **Xcode 16 或更高**，并先 clone `mailflare-core` 到同级目录（README） |
| 关注度 | **134 Star / 17 Fork / 2 关注**（ungh.cc 补抓，2026-11-27）/ shields.io 亦报 134 Star / 17 Fork |
| 开放 Issue / 贡献者 | **5 开放 Issue、2 贡献者**（shields.io，2026-11-27） |
| 维护状态 | **2026-10-21 创建**；`pushedAt` **2026-11-21**、`updatedAt` 2026-11-25（ungh） |
| 默认分支 | `main` |
| 发行版 | **8 Release**，最新 **1.7**（ungh，2026-11-27） |
| 体积 | **244 文件**（ungh 文件清单） |

## 功能与形态

- **登录与账号（README 自述）**：为 mailflare 设计——用密码、app password 或二维码登录；其它账号对 Gmail、Outlook、iCloud、Yahoo、Fastmail 等有便捷设置，也可手填服务器；多账号从侧栏切换，可一个地址一个收件箱，也可合并查看。
- **本地与离线**：邮件存在 Mac 本地，可无网阅读，操作在重连后发送；设置 → 存储可控制每个文件夹在 Mac 上保留多少；下一条消息在打开前预读；IMAP 账号新邮件到达即取。
- **撰写与附件**：富文本、Cc / Bcc、草稿、回复 / 转发、撤销重做、模板，消息下方可快速回复；拖放或粘贴文件与截图，可预览并裁剪图片、加文字与箭头，或在发送前遮住隐私信息。
- **整理、搜索、阅读安全**：归档 / 删除 / 标垃圾 / 旗标 / 移动文件夹 / 退订；标题栏搜索覆盖本机留存邮件的发件人 / 主题 / 正文，旧邮件搜服务器，可按未读 / 旗标过滤；屏蔽远程图片、查看原始邮件。
- **桌面体验**：新邮件通知与 Dock 未读计数、浅色 / 深色、键盘快捷键，应用可自我更新。README 附快捷键表：`⌘N` 新邮件、`⌘,` 设置、`⌘R` / `⇧⌘R` 回复 / 全部回复、`⇧⌘F` 转发、`⌘⌥F` 搜索、`⌘⌫` 删除、`⌘↩` 发送、`⎋` 从设置返回收件箱。
- **AI 功能（README 自述）**：在 设置 → AI Providers 添加 provider（**OpenAI、Anthropic、OpenRouter、Groq、本机 Ollama** 或类似服务），密钥存 macOS Keychain；**助手**与 **AI Writer** 可各选模型并配各自提示词；可把表格 / CSV / 文档附到对话中（助手逐页读取、可搜表格行）；可为名单里每个人生成个性化邮件并在一张表里逐条查看 / 编辑 / 取消勾选 / 接受；**MCP 服务器**在 设置 → MCP Credentials 连接（令牌存 Keychain），运行可能改数据的工具前会先询问、可信任工具；聊天面板可放大铺满窗口，答问显示表格与列表，输入框按输入实时样式化 Markdown。README 强调 **AI 不会自行发信**，草稿开在撰写器里由你点发送，且 **会把你读到的邮件发送给所选 provider**（想全本地用 Ollama）。
- **Outlook 登录（OAuth，README 自述）**：Outlook / Microsoft 365 走系统浏览器（授权码 + PKCE），需在 Microsoft Entra 注册"Mobile and desktop applications"应用、重定向 `msauth.xyz.hieunguyen.Mailflare://auth`、支持账户类型"个人与组织"、委派权限 `IMAP.AccessAsUser.All`、`SMTP.Send`、`offline_access`，再把构建项 `MAILFLARE_OAUTH_MICROSOFT_CLIENT_ID` 设为应用（客户端）ID；`MAILFLARE_OAUTH_MICROSOFT_REDIRECT_SCHEME` 可选、默认 `msauth.<bundle id>`；Debug 构建也会从环境变量读取二者；没有 client id 时 Outlook 只显示密码表单；M365 租户可能需管理员同意并为邮箱开启 SMTP AUTH。
- **构建与发行**：源码为 Xcode 工程 `Mailflare.xcodeproj`（运行 `Mailflare` scheme），README 要求先 clone `mailflare-core` 到同级；版本说明按版本放在 `changelog/` 目录（`1.0` 至 `1.7`，共 8 个），最新 `1.7`；仓库含 `docs/icon.png`、`docs/demo.png` 及 `Mailflare/AI/`、`Models/`、`Store/`、`Support/`、`Theme/`、`Views/` 等源码目录。
- **关联项目（README 自述）**：`mailflare`（**服务端**）与 `mailflare-core`（Mailflare 应用共享引擎）。

## 使用前需要注意

- **⚠️ AGPL-3.0 强 copyleft**：改造后对外提供网络服务需开源修改版。二次开发 / 商用前务必读 `LICENSE`（AGPL-3.0 全文 34,488 B），本笔记不构成法律意见。
- **⚠️ 它只是客户端，必须先有"后端"**：本项目不自带邮件服务；要连你自己的 **mailflare 服务端**（或 Gmail / Outlook / iCloud 等第三方账号、或自填服务器）。用 mailflare 服务端时，须**先在服务端建好账号、配好域名与收发信**，客户端才可用；本库另有对应的**服务端**笔记（见「相关笔记」）。
- **⚠️ 依赖对应服务端与账号 / 域名配置，且版本兼容未明示**：README 要求客户端运行 **macOS 15.3+**、构建 **Xcode 16+**；mailflare 服务端持续快速迭代（核验日仍在推送），**README 未给出 macOS 客户端与 mailflare 服务之间的版本兼容矩阵**——升级客户端或服务端任一端前，请自行确认兼容性并自测。
- **⚠️ 部分登录能力依赖第三方账号与配置**：Outlook / Microsoft 365 走 OAuth，需在 Microsoft Entra 注册应用、配置重定向与委派权限并设置构建项；**无 client id 时只显示密码表单**；M365 租户可能需管理员同意并开启邮箱 SMTP AUTH。
- **⚠️ AI 会把读到的邮件外发给你选的服务商**：AI 功能需在设置中配置 provider（OpenAI / Anthropic / OpenRouter / Groq / 本机 Ollama 等），密钥存 macOS Keychain；**README 明示 AI 会把读到的邮件发送给所选 provider**（想全本地可用 Ollama）；AI 不会自行发信，草稿须人工点发送。
- **⚠️ 与 macOS 生态绑定**：仅面向 macOS（Swift + `Mailflare.xcodeproj`），**无 Windows / Linux 桌面版**；依赖 macOS Keychain、系统通知等系统能力。
- **⚠️ 元数据来自补抓、主语言名未核实**：本项目**首次抓取失败**（ungh 元数据、文件清单、Release 均失败），Star / Fork / Release / 文件数等来自 2026-11-27 的**补抓**（ungh.cc 与 shields.io），shields `languages/top` 仅记录了百分比、**具体语言名未核实**。
- **⚠️ 我未做任何运行验证**：**未 clone、未用 Xcode 构建、未安装、未运行、未连接任何邮件服务器或 AI 服务**；上述功能、要求、OAuth 配置与隐私均**来自 `README.md`、`LICENSE` 与文件清单自述**。

## 什么时候会再看

- 需要 mailflare 自托管邮件的**原生 macOS 客户端**，或想给自托管 / 第三方邮箱配一个可离线、多账号的 Mac 应用时。
- 想参考"**邮件客户端把邮件存本地 + IMAP 推送 + 预读**"这类本地优先设计时。
- 想对照"**客户端 vs 服务端**"如何分工时（配合本库的 mailflare 服务端笔记一起看）。
- 评估 **AGPL-3.0 边界、与自托管后端 / 第三方账号（Outlook OAuth）的耦合、以及 AI 把邮件外发第三方**这些使用要点时。
- 想复盘"**首次抓取失败 → 补抓**"的记录样本，或核对 macOS 客户端类收藏的字段口径时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- 服务端对照：[mailflare：面向团队的自托管邮件服务](mailflare-面向团队的自托管邮件服务.md)——本库已收录其**服务端**项目；本篇是它的 **macOS 客户端**：客户端依赖对应服务端与账号 / 域名配置，且 macOS 客户端与 mailflare 服务的版本兼容需自行确认（详见「使用前需要注意」）。
- 自托管类对照：[gitea：自托管一体化 Git 服务平台](gitea-自托管一体化Git服务平台.md)、[docuseal：自托管的开源电子签名与 PDF 表单平台](docuseal-开源自托管电子签名与PDF表单平台.md)。

## 参考来源

- 仓库 `main` 分支 `README.md`（5,488 B）与 `LICENSE`（AGPL-3.0 全文，34,488 B）。
- 仓库文件清单（244 项）与元数据（Star / Fork / 关注 / 创建与推送时间 / 默认分支 / Release）：https://ungh.cc/repos/hieunc229/mailflare-macos 及 shields.io 徽章，均为 2026-11-27（**补抓**）。
- 仓库相关内容（如 `changelog/`、`docs/icon.png`、`docs/demo.png`、`mailflare-core`）仅以纯文本引述，不转为链接。

以上信息核验于 2026-11-27：Star 数与仓库内容可能变化。本项目**首次抓取失败、元数据来自补抓**，`languages/top` 仅记录百分比、具体语言名未核实；**未 clone、未用 Xcode 构建、未安装、未运行、未连接任何邮件服务器或 AI 服务**；功能、系统与构建要求、Outlook OAuth 配置、隐私与 AI / MCP 行为均来自 `README.md`、`LICENSE` 与文件清单自述。
