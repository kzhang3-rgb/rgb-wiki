# Flutify：Flutter + Rust 写的 Spotify 第三方音乐客户端

> 记录这个用 Flutter + Rust（`flutify_core`）做的 Spotify 第三方客户端，覆盖 Windows / Android / macOS / Linux。第一句先记三件事：**它是非官方第三方客户端、README 明示与 Spotify AB 无关联、使用可能违反 Spotify 服务条款并存在账号受限风险（建议小号）**；**它涉及 Widevine / FairPlay 的 DRM 播放与协议流式解密 / AES-CTR 解密，并提供可选自建反代——本篇只记元数据与结构、不写任何安装或对接步骤**；**代码许可为 MIT，但第三方组件声明确有另行文件**。

- 状态：草稿
- 最近核验：2026-11-27（阅读 `main` 分支 `README.md`、`LICENSE`、根目录文件清单（1,404 项）与 ungh.cc / shields.io 元数据、Release 列表；**未 clone、未构建、未运行、未登录任何 Spotify 账号**）
- 适用范围：**Windows（x64 / ARM64）· Android · macOS · Linux**（README 自述；GitHub 描述另写作 Windows / Android）；**本篇只记元数据与结构**

> **说明**：本仓库涉及**第三方客户端、DRM（Widevine / FairPlay）播放与 Spotify 协议相关实现（含自建反代）**，属需要审慎对待的类别。**本篇只记元数据与结构**，不记录任何安装、登录、反代部署或规避操作步骤。

## 核心结论

**项目自述（事实）**：README 标题为「Flutify」，自述是「**Flutter + Rust（`flutify_core`）驱动的跨平台 Spotify 第三方客户端 · Windows (x64 / ARM64) · Android · macOS · Linux**」。功能覆盖：**多账号授权与媒体库浏览（主页 / 探索 / 搜索 / 歌单 / 专辑 / 艺人 / 播客 / Canvas）、全曲播放与边下边播、双层播放队列、多账号歌单备份、多源歌词与译文对齐（官方 + LRCLIB，可选 QQ 音乐 / 网易云译文）、Spotify Connect（双向控制与接收端）、Material 3 / 玻璃材质外观、网络路由与缓存管理、应用内更新**。

**我的判断（未经实测）**：这是一个**工程完成度看起来较高、而且明确标注了风险的第三方音乐客户端**：Flutter 表现层 + Rust 核心（`flutter_rust_bridge`）的分层清晰，Release 频繁（30 条达上限，最新 `v0.18.264`）、宣称跨四平台。**真正的关注点在合规与安全面**：它走的是**非官方路线**——README 自己把「与 Spotify AB 无关联、可能违反 ToS、建议小号」写在免责声明里，并**用警告块明确提示「使用 Cloudflare 反向代理导致 Spotify 封号概率极高」**；功能描述中直接出现 **Widevine（Windows WebView2 / Android Media3 / Linux Chrome）、FairPlay（macOS）、协议流式解密与 AES-CTR 解密**，以及自建 HTTPS 反代（FlutifyPS）。**这些属于需要审慎对待的类别，本库只记元数据与结构、不写任何对接或规避步骤**。所有功能与描述**均照录 README / 元数据，我未 clone、未构建、未运行**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [is-hp-is-mad/Flutify](https://github.com/is-hp-is-mad/Flutify) |
| 描述 | `Spotify 风格的第三方音乐客户端（Flutter，Windows / Android）`（GitHub 描述） |
| 官网 / 文档 | 无独立官网；开发与构建指南见仓库 `docs/DEVELOPMENT.md`，平台说明见 `docs/MACOS.md` / `docs/LINUX.md` |
| 许可证 | **MIT**（根 `LICENSE`，1,101 字节）；第三方组件声明见 `THIRD_PARTY_NOTICES.md` |
| 主语言 | **Dart 73.9%**（shields.io `languages/top`，2026-11-27） |
| 技术栈 | **Flutter + Dart** 表现层；**Rust（`flutify_core`，经 `flutter_rust_bridge`）** 核心（HTTP/2 客户端与按请求代理隔离、会话 / TOTP 刷新、AP 协议 DH / Shannon / Mercury / AudioKey、分段并发下载、Protobuf / Pathfinder / LRC / OpenCC 编解码） |
| 关注度 | **169 Star / 8 Fork / 0 关注**（ungh.cc，2026-11-27）；**shields 报 213 Star / 10 Fork**（两源不一致，均记录） |
| 开放 Issue / 贡献者 | **9 开放 Issue**、**4 贡献者**（shields.io，2026-11-27） |
| 维护状态 | **2026-10-02 创建**；`pushedAt` 2026-11-01、`updatedAt` 2026-11-02（ungh）；**较活跃** |
| 默认分支 | **`main`** |
| 发行版 | **≥30 Release**（达 ungh 30 条上限，按下界看待；最新 `v0.18.264`，另有 `-beta` / `-selftest` 预发通道） |
| 体积 | **1,404 文件**（ungh 文件清单，属下界） |
| 仓库根目录要点 | `README.md`、`LICENSE`、`THIRD_PARTY_NOTICES.md`、`pubspec.yaml`、`pubspec.lock`、`analysis_options.yaml`、`flutter_rust_bridge.yaml`、`l10n.yaml`、`.metadata` |

## 功能与形态

**README 自述的功能面（事实，仅描述形态、不作操作说明）**：

- **听歌与媒体库**：应用内授权后浏览主页 / 探索（WatchFeed）/ 搜索 / 歌单 / 专辑 / 艺人 / 播客 / Canvas；全曲播放与边下边播（依赖平台 DRM 组件：Windows WebView2 / Android Media3 / Linux Chrome 的 Widevine，macOS 的 FairPlay）；响度均衡（ReplayGain）、淡入淡出与断点续播；双层队列（手动 + 上下文）、随机 / 循环；多账号歌单备份。
- **歌词**：官方同步歌词优先，缺失时补 LRCLIB；可选启用 QQ 音乐 / 网易云社区译文按时间轴对齐、简繁转换；桌面沉浸歌词与 Windows 任务栏歌词。
- **Spotify Connect**：基于 Dealer WebSocket 与 `connect-state/v1`，可作双向遥控 / 接收端，设备名可自定义。
- **外观与网络**：Material 3 Expressive 与玻璃材质；响应式三栏 / 底栏；系统媒体控制（SMTC / MPRIS / MediaSession）；系统或手动 HTTP 代理、按任务隔离的 Rust HTTP/2 连接池、**可选 `FlutifyPS` HTTPS 反代并按出口国家 / 地区自动切换**。
- **自建服务**：[FlutifyPS](https://github.com/is-hp-is-mad/FlutifyPS) 是可选的自建 HTTPS 反代（覆盖 API、媒体下载与 Connect）；README 以警告块提示**「已知使用 Cloudflare 反向代理导致 Spotify 封号概率极高」**。

**技术分层（README 自述）**：`lib/ui` / `lib/providers` / `lib/bootstrap`（UI 与状态层）→ `lib/services`（按 storage / playback / backup / eme / connect / 歌词分模块解耦）→ `rust/flutify_core`（Rust 核心，经 `flutter_rust_bridge` 暴露）。

## 使用前需要注意

- **⚠️ 非官方第三方客户端，账号与合规风险显著。** README 免责声明明示：**与 Spotify AB 无任何关联**；**仅供学习与研究**；**使用第三方客户端可能违反 Spotify 服务条款，存在账号受限风险，建议使用小号**。本库**只记元数据与结构**，不写登录 / 对接 / 规避步骤。
- **⚠️ 涉及 DRM 与协议逆向，属敏感类别。** README 功能面直接出现 **Widevine / FairPlay、协议流式解密、AES-CTR 解密与 AP 协议（DH / Shannon / Mercury / AudioKey）**，并提供**自建反代（FlutifyPS）**；**这一类别本库只记元数据与结构、不记录任何可操作步骤**。
- **⚠️ 反代有明确封号警告。** README 用警告块写明**「已知使用 Cloudflare 反向代理导致 Spotify 封号概率极高，请谨慎反代」**。
- **⚠️ 两源关注度不一致。** ungh 报 169 Star / 8 Fork，shields 报 213 Star / 10 Fork（均取于 2026-11-27）；**两个来源统计时点 / 口径不同**，以实际为准。
- **⚠️ 代码许可为 MIT，但第三方组件须另行核对。** 代码 MIT；`THIRD_PARTY_NOTICES.md` 另行声明第三方组件（DRM 组件、歌词源 LRCLIB 等）；**请勿把「代码 MIT」当作「音乐内容 / DRM 组件也已授权」**。
- **⚠️ 平台差异需按 README 平台说明核对。** macOS 版 README 称**未做 Developer ID 签名与公证**（首次打开需在隐私与安全性放行）；Linux 版**不内置 WebView，全曲播放依赖本机 Chrome / Chromium（含 Widevine）与 `libmpv`**。
- **⚠️ 描述与 README 口径略有不一致。** GitHub 描述写作「Flutter，Windows / Android」，README 则宣称 Windows / Android / macOS / Linux 四平台；**以 README 为准但需自行核验各平台完成度**。
- **⚠️ 本笔记只读 `README.md` / `LICENSE` / `THIRD_PARTY_NOTICES.md` / 文件清单与元数据、Release 列表，未 clone、未构建、未运行、未登录任何账号**；Star / Fork / Issue / 贡献者等数字为 2026-11-27 快照，会随时间变化。

## 什么时候会再看

- 想研究**「Flutter 表现层 + Rust 核心（flutter_rust_bridge）」的分层与网络层设计**时；
- 想参考一份**把「非官方客户端 + DRM + 反代」风险明明白白写进 README**（免责声明 + 封号警告）的诚实写法时；
- 想评估**第三方音乐客户端的合规 / 账号风险口径**（与本库同类笔记对照）时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [NonsPlayer](NonsPlayer-多音源跨平台音乐播放器与插件系统.md)：两者都是**跨平台音乐播放器**，NonsPlayer 走 Rust + Tauri 并把**音源适配器与插件做成带契约的 SDK**；本篇是**单一平台（Spotify）的 Flutter + Rust 客户端**——可对照「多音源可插拔」与「专攻一家官方服务」两种路线。
- [BiliSail](BiliSail-跨平台Bilibili第三方客户端.md)：两者都是**需要登录的跨平台第三方客户端**、都用 **Flutter**；BiliSail 是 B 站客户端且**仓库无许可证**，本篇是 Spotify 客户端且**代码许可为 MIT**——可对照「第三方客户端的账号 / 合规风险如何声明」。
- [music-geshizhuanhuan](music-geshizhuanhuan-加密音乐格式解密转换工具.md)：那份是**加密音乐格式的解密 / 转码工具**；本篇涉及 **DRM（Widevine / FairPlay）播放与解密**——同属「加密音乐 / DRM 相关」类别，两篇都**只记元数据与结构、不写操作步骤**。

- **同为"第三方非官方音乐客户端"**：[mygo-cloudmusic：第三方网易云音乐原生客户端](mygo-cloudmusic-第三方网易云音乐原生客户端.md)——那是网易云音乐的第三方客户端、**已因平台来函下架（仓库仅存公告、无源码）**；本篇是 Spotify 客户端（代码许可 MIT）。可对照"第三方客户端的合规与存续风险"两类处置。

## 参考来源

- 项目仓库与 README：https://github.com/is-hp-is-mad/Flutify ；README 原始文件：https://raw.githubusercontent.com/is-hp-is-mad/Flutify/main/README.md
- 许可证（MIT）：https://raw.githubusercontent.com/is-hp-is-mad/Flutify/main/LICENSE
- 第三方组件声明：https://raw.githubusercontent.com/is-hp-is-mad/Flutify/main/THIRD_PARTY_NOTICES.md
- 可选自建反代（FlutifyPS）：https://github.com/is-hp-is-mad/FlutifyPS
- 元数据 / Release / 文件清单（ungh.cc 镜像）：https://ungh.cc/repos/is-hp-is-mad/Flutify 、https://ungh.cc/repos/is-hp-is-mad/Flutify/releases 、https://ungh.cc/repos/is-hp-is-mad/Flutify/files/main
- 徽章（许可 / Star / Fork / Issue / 贡献者 / 主语言）：https://img.shields.io/github/license/is-hp-is-mad/Flutify.json 等

以上信息核验于 2026-11-27。未 clone / 未编译 / 未安装 / 未运行。
