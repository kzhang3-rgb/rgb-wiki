# piko：高性能跨平台的 PikPak 第三方客户端

> 记录这个"优雅、易用、高性能的 PikPak 客户端"；也记下三个使用前要点：**AGPL-3.0（强 copyleft）**、**它是非官方第三方客户端（需 PikPak 账号，存在风控 / 封禁风险）**、以及**iOS / macOS / Linux 均标注为"实验性"、iOS 为未签名 IPA**。

- 状态：草稿
- 最近核验：2026-11-24（阅读 `main` 分支 `README.md`、根 `LICENSE`（AGPL-3.0 全文）、文件清单（1,263 项）与顶层文件、ungh.cc / shields.io 元数据、Release 列表；**未下载安装包、未安装、未登录任何 PikPak 账号、未运行、未实测任何平台**）
- 适用范围：**Android 8.0+（正式支持）· Windows（正式支持）· macOS 12+（实验性）· Linux x64（实验性）· iOS / iPadOS 15+（实验性，未签名 IPA 侧载）**；源码为 **Kotlin Multiplatform** 构建

## 核心结论

**项目自述（事实）**：描述为 `高性能、跨平台的 PikPak 客户端 | A fast, cross-platform PikPak client`。README 一句话——**"优雅、易用、高性能的 PikPak 客户端"**，支持 **Android、Windows、macOS、Linux、iOS 与 iPadOS**。

**五个最该记住的点：**

1. **它是一个跨平台的非官方 PikPak 客户端**：PikPak 是网盘 / 云端离线下载服务；本项目用**多平台一套代码**覆盖移动与桌面，主打工作区浏览、瀑布流 / 信息流浏览、链接解析与压缩包浏览、文件处理与自定义。
2. **安装包由 CI 从源码公开构建**：README 称"项目源码完全开源，**所有安装包均由 GitHub Actions 从源码公开构建**，附带 **SLSA Build L3 来源证明**，构建过程全程可审计"；桌面端与 Android 端支持应用内更新。
3. **平台成熟度分层**：仅 **Android、Windows 为"正式支持"**，**macOS / Linux / iOS 均标注"实验性"**；**iOS 为未签名 `.ipa`**，需 AltStore / SideStore / Sideloadly / TrollStore 侧载。
4. **依赖 mpv / FFmpeg**：Android 安装包**内置以 GPLv3 构建的 mpv 与 FFmpeg**（第三方组件），Windows 端 mpv 的零拷贝渲染由 [MediaMP](https://github.com/open-ani/mediamp) 实现。
5. **许可证有版本切换**：源码以 **AGPL-3.0-or-later** 开源，但 README 注明 **"1.1.0 及更早的版本以 MIT 许可证发布"**——即**新版已从 MIT 改为强 copyleft 的 AGPL**。

**我的判断（未经实测）**：这是"**用一套 Kotlin 代码做全平台第三方客户端**"的代表性做法，工程与发布流程（CI 构建 + SLSA 来源证明）看起来是认真的。但它有**两条必须自己权衡的风险**：其一它是**非官方客户端**，使用**你需要自担账号风控 / 封禁风险**（上游对非官方客户端的态度不受本项目控制）；其二**授权从 MIT 改为 AGPL-3.0**，若想基于它做闭源分发会受限。此外 iOS / macOS / Linux 仍为"实验性"、iOS 为未签名侧载，**长期可用性与安全性我未核验**。所有功能与描述**均照录 README，我未下载、未安装、未运行**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [NihilDigit/piko](https://github.com/NihilDigit/piko) |
| 描述 | `高性能、跨平台的 PikPak 客户端 | A fast, cross-platform PikPak client` |
| 更新频道 | Telegram <https://t.me/piko_dev>（README 自述） |
| 许可证 | **AGPL-3.0-or-later**（根 `LICENSE`，AGPLv3 全文 34,523 字节）；README 注明 **1.1.0 及更早版本曾以 MIT 发布** |
| 主语言 | **Kotlin 98.7%**（shields.io `languages/top`，2026-11-24）；文件构成 1,263 项中 `.kt` 975、`.xml` 65、`.md` 54、`.jpg` 52、`.kts` 17、`.tsv` 15 |
| 技术栈 | **Kotlin Multiplatform**（含 Jetpack Compose 相关配置）· 播放依赖 **mpv / FFmpeg**；构建为 Gradle（`build.gradle.kts` / `settings.gradle.kts`） |
| 关注度 | **802 Star / 29 Fork / 1 关注**（ungh.cc，2026-11-24）；shields 报 983 Star / 40 Fork |
| 开放 Issue / 贡献者 | **10 开放 Issue**、**4 贡献者**（shields.io，2026-11-24） |
| 维护状态 | **2026-09-18 创建**；`pushedAt` 2026-11-22、`updatedAt` 2026-11-23（ungh）；`last-commit` 徽章 "yesterday" |
| 默认分支 | `main` |
| 发行版 | **23 Release**（未达 ungh 30 条上限，视为较完整；最新 **`v1.6.0`**，2026-11-22；`v1.5.0` 2026-11-12、`v1.4.0` 2026-10-31 …） |
| 体积 | **1,263 文件**（ungh 文件清单，属下界）。顶层含 `README.md` / `README.en.md` / `README.ja.md` / `README.ko.md` / `README.zh-Hant.md` / `LICENSE` / `CLA.md` / `CONTRIBUTING.md` / `AGENTS.md` / `CLAUDE.md` |

## 使用前需要注意

- **⚠️ 非官方第三方客户端**：本项目是**非官方**的 PikPak 客户端，**需使用你自己的 PikPak 账号登录**；因使用非官方客户端导致的**账号风控 / 封禁风险由使用者自担**，本项目无法保证上游一直放行。
- **⚠️ 授权为 AGPL-3.0-or-later（强 copyleft）**：分发衍生作品须同样以 AGPL 开源；若想闭源商用需另做评估。**注意它曾以 MIT 发布（1.1.0 及更早）**，不同版本授权口径不同。
- **⚠️ 多数平台仍"实验性"**：仅 **Android、Windows 为正式支持**，**macOS / Linux / iOS 为实验性**；**iOS 为未签名 `.ipa`**，需第三方工具侧载——**签名 / 公证 / 来源完整性请自行确认**。
- **⚠️ 签名 / 来源证明需自行核验**：README 称附 **SLSA Build L3 来源证明**、由 CI 从源码构建，但**我未核验任何 attestation 或安装包内容**，请以官方 Release 页与 attestation 页自行确认。
- **⚠️ 第三方组件授权不同**：Android 包内置 **GPLv3 的 mpv 与 FFmpeg**；二次分发 / 商用前需把各组件的许可一并纳入评估。
- **⚠️ 仓库含 `AGENTS.md` / `CLAUDE.md`**：项目**承认使用 AI 编码工具辅助开发**（并设有 CLA），阅读源码时宜把"AI 生成代码"与"人工设计"分开看。

## 什么时候会再看

- 想在多平台（尤其移动端 + 桌面端）上使用一个**统一的 PikPak 第三方客户端**、并需要应用内更新时
- 想参考"**Kotlin Multiplatform 做全平台客户端 + CI 公开构建 + SLSA 来源证明**"的工程做法时
- 想对照其他"网盘 / 下载 / 云盘客户端"类项目时（见"相关笔记"）

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [magnet-finder](magnet-finder-多站点磁力搜索与种子数排序.md)：两者都围绕"**资源获取与下载**"——piko 的 PikPak 支持**磁力 / 种子预解析**，magnet-finder 是**多站点磁力搜索**并把磁力推给 qBittorrent，可对照"**云盘式下载**"与"**本地 BT 下载**"两条路径。
- [workbuddy2api-panel](workbuddy2api-panel-把CodeBuddy账号转成OpenAI兼容API的网关.md)：两者都是"**围绕第三方账号 / 非官方接口**"的项目（一个是非官方客户端、一个是非官方反代网关），可对照"**非官方接入的账号风控风险**"这一共同注意事项。
- [boxplayer](boxplayer-聚合网盘与影视的全平台播放器.md)：同为"**把网盘 / 云端内容聚合到本地客户端播放 / 管理**"的工具，可对照两者的平台与播放方案。
- [YunX](YunX-安卓网盘与视频平台解析下载App.md)：同为"**把网盘 / 视频平台内容解析下载到本地客户端**"的非官方工具——本篇是 **PikPak 第三方客户端**，那是把多家网盘分享链接与多个视频平台塞进一个安卓 App；两者都依赖非官方接口、都需注意账号风控与合规边界。

## 参考来源

- GitHub 仓库：<https://github.com/NihilDigit/piko>
- 发布页：<https://github.com/NihilDigit/piko/releases/latest>
- SLSA 来源证明：<https://github.com/NihilDigit/piko/attestations>
- 元数据来源：ungh.cc（`repos` / `releases` / `files`）与 shields.io 徽章，均于 2026-11-24 核验
