# Stream Tube：原生跨平台 YouTube 客户端与去广告体验

> 用 Rust（GPUI 界面 + libmpv 播放）+ Kotlin（Android）写的非官方原生 YouTube 客户端：桌面端 Windows/Linux、移动端 Android；自带 SponsorBlock、DeArrow、Return YouTube Dislike，界面无网页壳、无推广卡片、无贴片广告。5 周冲到 3.2k Star，但客户端直接播放视频流会绕过 YouTube 广告与条款，且 Android 要登录 Google 同步历史/订阅。

- 状态：草稿
- 最近核验：2026-12-29（读 `main` 分支 `README.md` 前段（27,735 字符）、`Cargo.toml` 摘录、ungh 文件清单（446 项）、Release 与元数据；**未下载安装包、未编译、未登录任何账号、未测试广告拦截或视频播放**）
- 适用范围：README 标注 Windows、Linux 与 Android（未列 macOS/iOS）；桌面端为 Rust/GPUI，Android 为 Kotlin 原生

## 核心结论

- **它是什么**：`Avaneesh-Inamdar/Stream-Tube-Desktop`（Stream Tube 1.2.5）是“A native YouTube client for Windows, Linux, and Android. No browser, no ads, no tracking. SponsorBlock, DeArrow and Return YouTube Dislike built in.” 它不是 Electron 壳，而是 GPUI 在 GPU 上画 UI、libmpv 解码视频；Android 版同体验，并可同步 Google 账号的首页、订阅与历史。
- **核心能力**：直接播放 YouTube 视频流，因此不加载 pre-roll/mid-roll/overlay 广告；主页/搜索/Shorts 不含推广视频、横幅与赞助卡片；视频内赞助口播交给 SponsorBlock 跳过；用 DeArrow 替换标题/缩略图、Return YouTube Dislike 显示点踩；README 还提到本地订阅、SQLite 等。
- **热度与工程**：ungh **3,272 Star / 360 Fork / 19 关注**；shields **3.3k / 360 Fork / 159 open Issue / 50 contributors / MIT / 顶层语言 66.1%**；创建 2026-11-22，2026-12-27 仍有推送；**446 项文件**（`.rs` 221、`.kt` 91、`.xml` 25、`.png` 17、`.json` 16、`.toml` 8），`vendor/` 184、`Android/` 126、`src/` 81、`assets/` 18、`docs/` 9；`Cargo.toml`：`streamtube` 1.2.5，edition 2024，Rust + GPUI，MIT，关键依赖 gpui-kit、ureq、rusqlite（bundled）、sha2 等。
- **发布节奏**：**30 个 Release（ungh 截断）**，最新 `v1.2.5`（2026-12-27）含 8 个附件（5.38–65.96 MB，含 Android APK 5.38 MB 与各平台桌面包）；`v1.2.0`（12-23）、`android-v1.2.4`（12-23）在前；README 封面广告 Android 1.2.5 APK。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [Avaneesh-Inamdar/Stream-Tube-Desktop](https://github.com/Avaneesh-Inamdar/Stream-Tube-Desktop) |
| GitHub 描述 | Native YouTube client for Windows, Linux and Android, with SponsorBlock, DeArrow and Return YouTube Dislike built in. No ads, no tracking. |
| 许可 | **MIT**（根目录 `LICENSE`、`Cargo.toml` 一致） |
| 主语言 | Rust + Kotlin（`.rs` 221、`.kt` 91；shields 顶层语言 66.1%） |
| 统计（ungh） | **3,272 Star / 360 Fork / 19 关注**；shields：**3.3k Star / 360 Fork / 159 open Issue / 50 contributors** |
| 创建 / 更新 / 推送 | **2026-11-22T18:50:17Z / 2026-12-28T21:37:47Z / 2026-12-27T15:54:57Z** |
| 默认分支 / Release | `main`；**30 个 Release（ungh 截断）**，最新 `v1.2.5`（2026-12-27），v1.2.0 与 android-v1.2.4（12-23）在前 |
| 文件清单 | **446 项（ungh 下界）**：`vendor/`（184）、`Android/`（126）、`src/`（81）、`assets/`（18）、根目录 10、`docs/`（9）、`.github/`（6）、`packaging/`（4）、`third_party/`（4）、`.cargo/`、`installer/`、`tools/`、`userscript/` 各 1 |
| 包信息 | Cargo `streamtube` 1.2.5、MIT、edition 2024、description “A YouTube desktop client in Rust + GPUI with SponsorBlock, DeArrow, RYD, local subscriptions & more”；`vendor/` 含大量 vendored 依赖 |

## 功能与形态

**（一）原生 UI + 原生播放。** README 明确说因讨厌一直开浏览器标签、Electron 应用“每周坏一次”，所以用 GPUI 画界面、libmpv 播视频，桌面端是单一原生 App；因此启动快、滚动大信息流更顺。代价是界面/字幕/扩展生态与官方网页不同，YouTube 前端改动可能导致解析失效。

**（二）去广告 + 三件套增强。** 直接请求视频流让浏览器式广告不加载；首页/搜索/Shorts 无推广推荐；内置 SponsorBlock 跳赞助、DeArrow 众包标题/缩略图、Return YouTube Dislike 显示历史点踩。三者依赖对应社区服务的数据，需发请求获取元数据；“无跟踪”只是 README 承诺，仍需核对它与这些服务的网络通信和遥测。

**（三）桌面与 Android 双端。** Android v1.2.4/1.2.5 APK 在 12-23/27 发布；README 宣称 Android 版同体验，并可同步 Google 账号的 Home、订阅与历史。登录同步意味着客户端会处理 Google 会话/凭据或网页令牌，必须信任 APK 与登录实现。

**（四）合规与声明边界。** README 醒目标注 not affiliated with Google/YouTube；MIT 只覆盖客户端代码，不授予绕过广告/服务条款或再分发 YouTube 内容的权利。视频、字幕、缩略图版权仍归原作者/YouTube，广告拦截与去广告播放可能违反 YouTube ToS，不同司法辖区规则不同。

## 使用前需要注意

- **⚠️ 第三方客户端条款与失效风险**：非官方客户端会绕过广告、推荐与商业化；可能违反 YouTube 服务条款导致账号风控/封禁，且依赖内部播放接口，随时可能被改坏。README 的“无广告/无跟踪”不等于平台背书。
- **⚠️ 登录与账号安全**：Android 同步 Google 账号的订阅/历史需要账号凭据或会话；只从官方 Release/可信来源安装，核对签名与 APK 哈希，尽量用小号/最小权限，别在含敏感 YouTube 历史的账号上直接登录。
- **⚠️ 社区服务与网络外联**：SponsorBlock、DeArrow、RYD 都要访问第三方 API；这些数据可能暴露视频 ID/观看行为，也可能被投毒（错误的时间戳/标题/缩略图），不要默认“无跟踪”已独立验证。
- **⚠️ 供应链与工程成熟度**：5 周内 50 贡献者、159 open Issue、30 Release、`vendor/` 184 项与 libmpv/gpui 依赖，更新极快；下载 65 MB 桌面包或 5 MB APK 要核对发布者和哈希，避免第三方转载。
- **⚠️ 法律/版权**：下载离线、再分发视频、公开播放或搬运内容可能侵权；Android 版和桌面版自行播放流也不自动获得版权授权。
- **⚠️ 未实测**：未下载安装包、未编译、未注册任何 Google 账号、未验证去广告/SponsorBlock/DeArrow/RYD 的实际效果、稳定性与遥测。

## 什么时候会再看

- 想找原生、轻量的 YouTube 桌面/Android 客户端，或对比 Electron 网页壳与 Rust + GPUI + libmpv 路线时。
- 研究本地订阅、Sparkle/自动更新、SponsorBlock/DeArrow/RYD 等社区增强如何集成时。
- 评估第三方视频客户端与广告拦截的服务条款、账号与版权风险时。

## 相关笔记

- [SponsorSkipperNet：本地纯音频识别并跳过视频赞助片段的浏览器扩展](SponsorSkipperNet-本地纯音频识别并跳过视频赞助片段的浏览器扩展.md)
- [meiro：无浏览器壳的轻量 YouTube Music 桌面客户端](meiro-无浏览器壳的轻量YouTube-Music桌面客户端.md)
- [返回 GitHub 项目收藏索引](README.md)

## 参考来源

- [Avaneesh-Inamdar/Stream-Tube-Desktop（GitHub）](https://github.com/Avaneesh-Inamdar/Stream-Tube-Desktop)
- [项目 README](https://github.com/Avaneesh-Inamdar/Stream-Tube-Desktop/blob/main/README.md)
- [ungh.cc 仓库元数据](https://ungh.cc/repos/Avaneesh-Inamdar/Stream-Tube-Desktop)

> 核验说明：以上基于 2026-12-29 的 README 前段、Cargo.toml 摘录、文件清单、Release 与 ungh / shields 快照；未下载、未登录、未实测播放或增强功能，性能、隐私与合规结论均未独立验证。
