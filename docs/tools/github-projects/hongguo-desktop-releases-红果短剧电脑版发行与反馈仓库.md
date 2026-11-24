# hongguo-desktop-releases：红果短剧电脑版的发行与反馈仓库

> 记录这个**只发安装包、不发源码**的第三方红果短剧客户端发行仓库，以及它的四个绕不开的前提：**仓库无任何许可证、无源码**（自述"不代表应用源码已开源"）；**Windows 安装包未配置发布者代码签名**；**非官方客户端**，账号与内容版权边界自负；它和已收录的 `jackotom/hongguo-drama` 是**不同维护方**的同题材项目。

- 状态：草稿
- 最近核验：2026-11-24（阅读 README、`TV.md`、文件清单、发行记录与元数据；未下载安装包、未运行、未登录任何账号、未审计二进制）
- 适用范围：Windows 10/11 x64 正式版；Mac（Apple Silicon / macOS 14+）测试版；Android TV / 盒子 / 平板（Android 5.0+，ARM32 / ARM64）测试版

## 核心结论

这是一个**公开发行与反馈仓库**——仓库里没有应用源码，只有 README、发行说明、公告、截图与 Issue 模板；真正的产物在 Release 里（安装包、更新包、摘要与第三方源码附件）。README 自己在"关于本仓库"一节写明：

> 这是**公开发行与反馈仓库，不包含私有应用源码或签名私钥，不代表应用源码已开源**。

它把"红果短剧"的**找剧、选集、收藏、本机观看进度、倍速与自动连播**收进一个 Windows 桌面客户端，另发 Mac（M 系列）与 Android TV 测试版。由"渠道有数"独立维护，自述免费使用、靠自愿支持维护。功能取向比单纯的网页套壳更"桌面化"：迷你窗口 / 悬浮小电视、老板键、查找其他季、手机云片单只读查看、软件内更新与通知中心。

**记住它属于哪一类，比记住它能干什么更重要**：这不是一个开源项目，而是一个**闭源第三方客户端的二进制分发点**。它的"开放"只开放到 Issue 与发行记录这一层。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [waligoraamodio288-rgb/hongguo-desktop-releases](https://github.com/waligoraamodio288-rgb/hongguo-desktop-releases) |
| 描述 | "红果短剧电脑版｜在 Windows 电脑上找剧、选集、收藏和接着上次看。免费第三方客户端，由渠道有数独立维护，提供 Windows 正式版、Mac M 系列和 Android TV 测试版。" |
| 许可证 | **未指定**（shields.io 返回 `not specified`；仓库文件清单中**无 `LICENSE`**） |
| 主语言 | **无源码语言**（shields.io `languages/top` 返回 `none`；`main` 分支仅 14 个文件，全是文档 / 截图 / Issue 模板） |
| 关注度 | **6,206 Star、344 Fork、14 关注、约 1,400 个开放 Issue、1 位贡献者**（ungh.cc 镜像 / shields.io，2026-11-24；第三方镜像会漂移） |
| 维护状态 | 2026-09-14 创建，`pushedAt` 2026-11-22（ungh）；shields.io `last-commit` 显示 "today"，两处镜像口径不一 |
| 默认分支 | `main` |
| 仓库内容 | 14 个文件：`README.md`（20,495 B）、`TV.md`（6,722 B）、`announcements.json`、`assets/` 5 张截图、`.github/ISSUE_TEMPLATE/` 5 个模板 |
| 当前版本 | Windows 正式版 **1.0.139**；TV **0.5.12** 测试版；Mac **1.0.9 beta.2** |
| 发行数 | **≥30 个 Release**（ungh 返回 30 条恰为工具上限，只能当下界；tag 端点 404，tag 总数未核实） |

## 发行物里都有什么

Release 附件按 Windows / Mac / TV 三条线放出，以 Windows 为例，单个版本包含：

- `hongguo-<版本>-windows-x86_64-setup.exe`（安装包，1.0.139 为 `118,820,465` 字节，约 113.2 MiB）
- `hongguo-<版本>-windows-x86_64-update.exe`（应用内更新用的包）
- `hongguo-<版本>-windows-x86_64-setup.exe.sig`（**应用内更新**的签名）
- `SHA256SUMS.txt`（文件摘要）、`latest.json`（更新清单）
- `hongguo-<版本>-third-party-sources.zip`（**约 163 MB**，第三方对应源码 / 许可附件）

TV 版是 `HongguoTV-0.5.12-arm32.apk`（约 1.39 MB）与 `-arm64.apk`（约 4.22 MB）；Mac 版是 `Hongguo_1.0.9-beta.2_aarch64.dmg`（约 158 MiB，仅 M 系列）。

README 明确区分了三件事：**更新签名**（应用内更新用固定公钥验证）、**Windows 发布者代码签名**（当前未配置）、**文件摘要**（只核对一致性，不证明发布者身份）。这三者不是一回事，它写了，也承认了。

## 使用前需要注意

**① 仓库无许可证、无源码，别把它当开源项目。** shields.io 许可证字段是 `not specified`，仓库里也确实没有 `LICENSE` 文件；README 自述"不包含私有应用源码……不代表应用源码已开源"。也就是说：**代码不可审计，许可状态不明**。"免费使用"与"开源"是两回事。

**② 未配置 Windows 发布者代码签名。** README 在"下载与安装说明"一节明写"当前版本尚未配置 Windows 发布者代码签名，系统可能显示未知发布者或 SmartScreen 提示"，并提示不要关闭系统防护。请自行核对下载来源与 `SHA256SUMS.txt`；摘要"不能代替发布者身份认证"。Mac 版同样注明是 **ad-hoc 签名、尚未公证**，首次打开可能被系统拦截。

**③ 非官方客户端，账号与内容版权边界自负。** 红果短剧是第三方内容平台，本仓库未获平台背书。它支持**保存登录、读取手机云片单（只读）**，涉及账号凭据（README 称用 Windows DPAPI 与本机回环端口处理）。用它取内容、登录平台的合规性完全取决于你所在地区与平台条款——这里只作信息记录，不作合规定性，也不构成使用建议。

**④ 维护者身份无法核实。** 账号名 `waligoraamodio288-rgb`、公开邮箱 `WaligoraAmodio288@gmail.com`、网站 `shiyuemenghui.top`（README 称部分网络下打不开），均无法交叉核实真实主体。README 自己也提醒"软件名称、截图或版权文字本身不能证明镜像文件未被修改，请对照原发行页同版本摘要"——这句话对**它自己的包**同样适用。

**⑤ 与已收录的 `jackotom/hongguo-drama` 不是同一个项目。** 两者都叫"红果短剧桌面版"，但维护方不同、仓库形态不同（本篇为**纯发行仓库**、无源码无许可证；那篇是 **GPL-3.0 的 Electron 源码项目**）。README 中提到"第三方介绍或镜像请标明身份，避免读者误认开发和维护方"，说明此类同名项目容易混淆。

**⑥ 版本口径不一致。** README 自述当前 Windows 正式版为 **1.0.139**，但 ungh 镜像返回的最新 Release 是 **v1.0.138**（2026-11-23）。两者不一致，可能是镜像滞后或发行节奏差异，**未核实**。

**⑦ 未安装、未审计。** 以上能力与安全说明全部来自 README / 文件清单 / 发行记录的自述，我没有下载任何安装包、没有运行、没有审计二进制。

## 什么时候会再看

- 需要在桌面端追短剧、且看重"迷你窗口 / 悬浮小电视 / 老板键"这类本机体验时。
- 想复盘"**只发安装包、不发源码的发行仓库**"该怎么记录时：无许可证、无源码、无代码签名，这三条正好是一份"闭源二进制分发"的典型风险清单。
- 想对比"同名第三方客户端谁是谁"时：把它和 [hongguo-drama](hongguo-drama-红果短剧桌面版.md)、[guoapp](guoapp-多端短剧影视聚合客户端.md)、[HGhubX](HGhubX-从HGhub分叉出的跨平台短剧客户端.md) 放在一起看维护方与许可差异。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同为"红果短剧桌面客户端"，形态与许可完全不同**：[hongguo-drama：红果短剧桌面版](hongguo-drama-红果短剧桌面版.md)——那是 **GPL-3.0 的 Electron 源码项目**（三来源搜索、下载、NAS 落库、弹幕归档，源码可见）；本篇是**无源码、无许可证的发行仓库**（只发 Windows / Mac / TV 安装包与更新包）。同名不同源，可对照"**开源可审计**"与"**闭源二进制分发**"两种交付。
- **同为"只发安装包、不发源码"的内容客户端**：[AvPlay：成人视频聚合播放客户端](AvPlay-成人视频聚合播放客户端.md)——那是多源成人内容的聚合客户端、同样只发安装包；本篇是围绕单一平台的短剧客户端。可对照两者在"来源授权、账号凭据、可审计性"上的共同风险。
- **同为"看短剧的客户端"，覆盖面不同**：[guoapp：Flutter 写的多端短剧 / 影视聚合客户端](guoapp-多端短剧影视聚合客户端.md)——那是**Flutter 多端 + 多站源聚合**（且无许可证、源码来自他人）；本篇是**单一平台的闭源发行仓库**、端更多（含 Mac / Android TV）。可对照"多端多源"与"单平台多端发行"两条路。
- **同为"短剧客户端"，端与许可不同**：[HGhubX：从 HGhub 分叉出的跨平台短剧客户端](HGhubX-从HGhub分叉出的跨平台短剧客户端.md)——那是 **Tauri 2 跨平台客户端**（PolyForm Noncommercial，含 iOS）；本篇是**只发 Windows / Mac / TV 安装包的闭源发行仓库**。可对照"跨平台源码项目"与"单平台多端二进制发行"。
- **同为"第三方内容客户端"，都涉及账号与安装包签名**：[BiliSail：跨平台 Bilibili 第三方客户端](BiliSail-跨平台Bilibili第三方客户端.md)——两者都需账号登录、都对安装包签名有要求；可对照第三方客户端在合规与账号风险上的共同点。
- **同为"短剧"主题，处在产业链两端**：[huobao-drama](huobao-drama-一句话生成AI短剧的自动化生产平台.md) 是**用 AI 生产短剧**（生产侧），本篇是**看短剧的桌面客户端**（消费侧）；一产一消，版权与平台条款风险的落点不同。

## 参考来源

- 发行仓库与 README：https://github.com/waligoraamodio288-rgb/hongguo-desktop-releases
- 固定最新版发行页：https://github.com/waligoraamodio288-rgb/hongguo-desktop-releases/releases/latest
- TV 端说明：仓库 `TV.md`；公告：`announcements.json`
- 元数据（Star / Fork / 创建与推送时间 / 默认分支）：ungh.cc 镜像 https://ungh.cc/repos/waligoraamodio288-rgb/hongguo-desktop-releases 与 shields.io 徽章
- 发行记录（含各版本附件与摘要）：https://ungh.cc/repos/waligoraamodio288-rgb/hongguo-desktop-releases/releases

以上信息核验于 2026-11-24（元数据取自第三方镜像，会随时间漂移，只作量级参考）。**未下载安装包、未运行、未登录账号、未审计二进制、未核验 release 附件签名。**
