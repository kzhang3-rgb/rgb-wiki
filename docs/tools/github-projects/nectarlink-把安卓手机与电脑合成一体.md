# nectarlink：把安卓手机与电脑合成一体（Rust core + Qt / Compose 双端）

> 记录一个把 **Android 手机与 PC 整合成一套体验**的项目：Rust core + Qt Quick 桌面端 + Jetpack Compose 安卓端，QUIC + TLS 1.3，**局部优先、端到端加密、无账号无云**。功能横跨通知 / 短信 / 通话 / 剪贴板 / 文件 / 投屏 / 摄像头 / 麦克风。需注意 **Windows 安装包未签名**、**部分地区 Play Protect 会拦截 APK**、**Linux 侧密钥仅靠文件权限**，以及**许可分三层（apps / core / docs 各不同）**。

- 状态：草稿
- 最近核验：2026-11-24（阅读默认分支 `main` 上的 `README.md` 全文（约 20 KB）与文件清单、`LICENSE` / `LICENSES/`、Release 列表，用 ungh.cc 与 shields.io 取元数据；**未 clone、未构建、未安装、未配对任何设备**）
- 适用范围：**Android 手机 + PC**（Windows 10 2004+ / 11；Linux；macOS 为**预览**）

## 核心结论

**事实：它是一套"手机 × 电脑"整合方案，核心是本地直连。** 技术栈：**Rust core + Qt Quick 桌面端 + Jetpack Compose 安卓端**；传输用 **QUIC + TLS 1.3 + iroh**；跨语言绑定用 **UniFFI / cxx-qt**。README 强调**局部优先、端到端加密、无账号、无云**。

**事实：功能覆盖面很宽。** 包括：统一收件箱（通知 / 短信 RCS / WhatsApp / Telegram / Signal）、通话、**剪贴板**（**不回传密码管理器密码、不保留一次性验证码**）、**文件双向传输**（支持与 **LocalSend** 设备互传）、**同步文件夹**、照片备份、Handoff、**投屏 60 fps**、**手机 App 独立窗口**、**手机当摄像头**（Win11）、**当麦克风**、**当音箱**、**Nectar Island**、**5 种主题**（Hive / Bloom / Glass / Graphite / Fluent）、**8 种界面语言含简体中文**。

**事实：README 逐条列清了"唯一会联网的场景"。** 包括：**GitHub 更新检查（可关）**、**匿名日活计数（无 ID）**、**用户主动上报**、以及**可选的"移动数据连接"（中转不可读密文）**。

**事实：密钥保护分级，其中一处明说不足。** **Windows 用 DPAPI、macOS 用 Keychain、Android 用 Keystore**，而**Linux 目前仅靠文件权限**——这是项目自己指出的薄弱点。

**事实：发行形态有两处明确的坑。** **Windows 安装包未签名**（会触发 SmartScreen 警告）；**印度等地区 Google Play Protect 会拦截 APK，且没有"仍要安装"按钮**。

**事实：许可分三层。** **apps 为 GPL-3.0-or-later（含 App Store exception）**、**core 为 MPL-2.0**、**docs 为 CC BY 4.0**，字体为 OFL-1.1——**因此 shields 报 `not identifiable by github`**。

**判断：它的阅读价值主要在"本地优先的跨设备整合"的工程组织与"网络行为逐条披露"的写法。** 一方面它把通知 / 剪贴板 / 文件 / 投屏 / 摄像头 / 麦克风这些**多类系统能力**统一进一套 QUIC 直连；另一方面它**逐条说明唯一联网场景**与**各平台密钥保护的强弱**——这种披露方式值得参考。需要额外记住：**它是 2026-10 才创建的新项目（核验时仅约七周）**，**Windows 未签名、Linux 密钥保护不足、部分地区 APK 被拦**三处都会影响实际安装与信任判断。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [thtbee/nectarlink](https://github.com/thtbee/nectarlink) |
| 许可证 | **分层**：**apps 为 GPL-3.0-or-later（含 App Store exception）**、**core 为 MPL-2.0**、**docs 为 CC BY 4.0**、字体 OFL-1.1（根目录 `LICENSE` + `LICENSES/` 目录）；**故 shields 报 `not identifiable by github`** |
| 主语言 | shields.io 报 **Rust 60.7%** |
| 关注度 | **6,434 Star / 517 Fork / 32 关注**（ungh.cc）与 **约 6.5k Star / 约 527 Fork**（shields.io）；**61 个开放 Issue / 39 位贡献者**（2026-11-24；两源 Star / Fork 不一致，分别记录） |
| 维护状态 | **2026-10-04 创建**；`pushedAt` **2026-11-24**（**核验当日仍在更新**）；默认分支 `main` |
| 发行版 | ungh 返回 **13 条 Release**（可能被截断，按下界看待）；最新 **`v0.1.6-nightly.12`**（2026-11-22，**nightly 通道**） |
| 仓库文件 | `main` **902 项**（ungh.cc 文件清单，**可能不完整，仅作下界**）；含 `DCO.txt`、`TRADEMARKS.md`、`deny.toml`、`flake.nix`、`spikes/` |
| 平台 | Windows 10 2004+ / 11、Linux、**macOS（预览）**；Android 端 |

## 功能与形态

- **技术栈**：Rust core + Qt Quick（桌面）+ Jetpack Compose（Android）；QUIC + TLS 1.3 + iroh；UniFFI / cxx-qt。
- **通信**：统一收件箱（通知 / 短信 RCS / WhatsApp / Telegram / Signal）、通话。
- **剪贴板**：跨设备剪贴板（**不回传密码管理器密码、不保留一次性验证码**）。
- **文件**：双向传输（支持与 **LocalSend** 设备互传）、同步文件夹、照片备份。
- **互操作**：Handoff、**投屏 60 fps**、**手机 App 独立窗口**、**手机当摄像头**（Win11）/ **麦克风** / **音箱**、Nectar Island。
- **外观**：5 种主题（Hive / Bloom / Glass / Graphite / Fluent）；8 种语言含简体中文。
- **网络行为**：仅 GitHub 更新检查（可关）、匿名日活计数（无 ID）、用户主动上报、可选"移动数据连接"（中转不可读密文）。

## 使用前需要注意

- **⚠️ Windows 安装包未签名**：会触发 **SmartScreen 警告**；安装需自行判断。
- **⚠️ 部分地区 APK 会被拦截**：**印度等地区 Google Play Protect 会拦截 APK，且没有"仍要安装"按钮**；安装可能受阻。
- **⚠️ Linux 密钥保护不足（项目自述）**：Windows / macOS / Android 分别用 DPAPI / Keychain / Keystore，而**Linux 目前仅靠文件权限**。
- **⚠️ 剪贴板是敏感通道**：虽说明**不回传密码管理器密码、不保留一次性验证码**，跨设备剪贴板**天然会传递复制内容**，敏感环境需自行配置。
- **⚠️ "可选移动数据连接"会把流量交中转**：README 说明中转**不可读密文**，但仍属"经由第三方"的路径，可选。
- **⚠️ 会索取多类系统能力**：通知读取、短信 / 通话、摄像头、麦克风、文件访问等，**权限面较大**（功能所必需）。
- **⚠️ 许可三层、非单一许可**：apps GPL-3.0-or-later（含 App Store exception）、core MPL-2.0、docs CC BY 4.0；**使用 / 分发前须按层核对**。
- **⚠️ 新项目、nightly 通道**：**2026-10-04 创建**，核验时约七周；最新 Release 为 **nightly**；**61 个开放 Issue**，成熟度需观察。
- **⚠️ 关注度两源不一致**：ungh 报 6,434★ / 517🍴，shields 报约 6.5k★ / 约 527🍴，**本笔记分别记录**。
- **本笔记未做任何实测**：未 clone、未构建、未安装、未配对任何设备；所有功能描述均取自 README 与第三方元数据，**未独立验证**。

## 什么时候会再看

- 想参考"**本地优先 + QUIC 直连的跨设备整合**"（通知 / 剪贴板 / 文件 / 投屏统一进一套）时。
- 想参考"**逐条披露唯一联网场景**"与"**分平台密钥保护强弱对比**"这类诚实写法时。
- 想参考"**分层许可（apps / core / docs 各不同）+ DCO / TRADEMARKS / deny.toml**"的合规组织时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同为"手机 × 电脑 / 跨设备"方向**：[localsend：局域网内跨设备传文件的开源 AirDrop 替代](localsend-局域网内跨设备传文件的开源AirDrop替代.md)（本篇**支持与 LocalSend 设备互传**）、[iPhoneMirror：Windows 上投屏并反控 iPhone](iPhoneMirror-Windows上投屏并反控iPhone.md)、[android-airplay-server：把安卓设备变成 AirPlay 接收端](android-airplay-server-把安卓设备变成AirPlay接收端.md)、[apkstart：Windows 上双击即装的安卓应用运行器](apkstart-Windows上双击即装的安卓应用运行器.md)——可对照"传文件 / 投屏 / 跑应用"三类互联的分工。
- **同属"多端客户端 + 数据流向披露"**：[vyline：LINE 的非官方开源客户端](vyline-LINE的非官方开源客户端.md)——可对照两篇对**数据流向**交代的详略。

## 参考来源

- 仓库主页与 `README.md`（`main` 分支，约 20 KB；核验日期 2026-11-24）：https://github.com/thtbee/nectarlink
- 许可：根目录 `LICENSE` 与 `LICENSES/` 目录（apps GPL-3.0-or-later + App Store exception；core MPL-2.0；docs CC BY 4.0；字体 OFL-1.1）
- 元数据（Star / Fork / 关注 / Issue / 贡献者 / 创建与推送时间 / 默认分支 / Release 列表 / 文件清单）：ungh.cc 的 `repos` / `releases` / `files` 接口与 shields.io 徽章，均于 2026-11-24 核验

以上信息核验于 2026-11-24：仓库内容、Star 数与 Release 列表可能变化。**未 clone、未构建、未安装、未配对任何设备**；文中所有功能描述均为 README 与第三方元数据自述，本笔记未独立验证。
