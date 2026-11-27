# OpenTV-Remote：安卓与 iPhone 上的开源智能电视遥控器

> 记录这个"把手机当成智能电视遥控器"的开源 App（`levhakobyan/OpenTV-Remote`）：Android 用 Kotlin / Jetpack Compose、iPhone 用原生 SwiftUI，靠家里 Wi-Fi 本地控制电视，支持自定义布局、英 / 俄双语界面、**MIT** 许可。第一句先记三件事：**项目极新（2026-10-27 创建，几乎看不到后续提交）**、**单人维护**、**两个来源给的关注度数字差得很大（ungh 138 Star vs shields 225 Star）**。

- 状态：草稿
- 最近核验：2026-11-27（阅读 `main` 分支 `README.md`（29,793 B）、`LICENSE`（1,099 B）、`android/README.md` / `ios/README.md` / `downloads/README.md` / `shared/README.md`、文件清单（235 项）以及 ungh.cc / shields.io 元数据；**未 clone、未编译、未装 App、未连电视、未下载 APK / IPA**）
- 适用范围：想用手机当智能电视遥控器、家里电视属 **Android TV / Google TV、LG webOS（本版仅 3000 端口）、较新的 Samsung Tizen** 之一、且手机与电视在同一局域网的场景；想跑起来需**自行从源码编译** Android APK（JDK 17 + Android SDK 34）或用 **Xcode** 构建 iPhone App；**本篇只记元数据与结构，不含安装 / 配对步骤**

## 核心结论

**项目自述（事实）**：描述为 `Free, open-source smart TV remote for Android and iPhone. Custom layouts, local Wi-Fi control, and English/Russian interfaces. MIT licensed.`。README 首句写"**Free and open source, under the MIT License**，任何人可用、可改、可分享，**无订阅、无广告、无账号**"；定位是"一个带**自动网络发现、已保存电视、感知能力控件**的手机遥控器"。Android 侧用 **Kotlin / Jetpack Compose（Android 9+，debug 目标 API 34）**；iPhone 侧用**原生 SwiftUI（iOS 17+）**，两端共享同一套遥控器、可编辑网格、**八套视觉模板**、独立左右手偏好、主题色与快捷方式。README 明确"这是一个**开发构建，不声称通用电视兼容**"。

**我的判断（未经实测）**：从文档看，这是一个**完成度写得很细的单人开源项目**——把 Android TV Remote v2、Samsung Tizen WebSocket、旧版 LG SSAP、蓝牙 HID 四类本地协议都写进了 Android 实现，并用 `shared/` 下**跨 Kotlin / Swift 的 336 项运行时对比**锁定两端模板一致性，工程规范（`docs/` 里有架构、协议研究、测试与命名审计等文档）相当齐全。但**最该先记住的是它的"新"与"小"**：仓库 **2026-10-27 创建、同日最后推送**，几乎看不到后续迭代；**贡献者仅 1 人**；**两个来源给的 Star / Fork 数字对不上**（见下表，并存记录）；**Release 列表在首次抓取时取数失败、未能核实是否已有正式发行**。所以它更适合"**读源码 / 当参考实现**"，而不是当作"已在各种真机上验证成熟"的成品——README 本身也反复强调真机资格（尤其 LG 互操作、iOS 蓝牙、Samsung/LG 的 SSDP 权限）仍待验证。所有功能描述**均照录 README，我未 clone、未编译、未装 App、未连电视**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [levhakobyan/OpenTV-Remote](https://github.com/levhakobyan/OpenTV-Remote) |
| 描述 | `Free, open-source smart TV remote for Android and iPhone. Custom layouts, local Wi-Fi control, and English/Russian interfaces. MIT licensed.` |
| 官网 / 文档 | 下载页与安装指引（GitHub Pages）：https://levhakobyan.github.io/OpenTV-Remote/ ；开发版发行页：https://github.com/levhakobyan/OpenTV-Remote/releases ；仓库内另有 `docs/`（架构、协议研究、测试、iOS 对齐等文档） |
| 许可证 | **MIT**（`LICENSE` 1,099 B，`Copyright (c) 2026 levhakobyan and OpenTV-Remote contributors`；shields 亦报 `license: MIT`） |
| 主语言 | shields `languages/top` 报 **53.0%**（2026-11-27；**抓取值只到百分比、未带语言名，口径存疑**，按 README 推断 Android 侧主语言为 **Kotlin**） |
| 技术栈 | 据 README：Android 为 **Kotlin / Jetpack Compose**；iPhone 为 **原生 SwiftUI**；`shared/` 存跨平台预设契约与归一化 fixture；评测用 Python 脚本（`tools/`） |
| 关注度 | **两源并存**：ungh.cc 报 **138 Star / 9 Fork / 1 关注**（watchers）；shields.io 报 **225 Star / 17 Fork**（均 2026-11-27）。**两源数值不一致，勿混用为同一份数据** |
| 开放 Issue / 贡献者 | **0 开放 Issue**、**贡献者 1**（shields.io，2026-11-27） |
| 维护状态 | **2026-10-27 创建**；`pushedAt` **2026-10-27**、`updatedAt` 2026-11-02（ungh）；shields 的最近提交 / 创建时间只到月份粒度（`october`）。**非常新，几乎无后续提交** |
| 默认分支 | `main` |
| 发行版 | **未核实**（Release 端点在首次抓取时失败，未能确认是否已有正式发行） |
| 体积 | **235 文件**（ungh 文件清单） |
| 仓库结构要点 | `android/`（完整 Gradle 工程，含 `app/` 与其单元测试）、`ios/`（Xcode 工程 + Swift 核心 + 原生 UI 测试）、`shared/`（跨平台预设契约与 fixture）、`docs/`（研究 / 架构 / 截图）、`scripts/`（如 APK 分享脚本）、`tools/`（本地假电视 / 协议接收器与校验脚本） |

> 口径说明：应用包名 / bundle ID 仍为 `com.luma.remote` / `com.luma.remote.ios`（README 说明这是**有意保留**以兼容已安装 App 的更新）；项目 / scheme / 显示名已改为 **OpenTV-Remote**。README 另声明与电视厂商、与 NAGRA 的 OpenTV 平台**均无关联**。

## 功能与形态

README 把能力写得很细（**仅作结构记录，不含操作步骤**）：

- **两端形态**：Android（Kotlin / Compose，Android 9+）与 **iPhone（原生 SwiftUI，iOS 17+）** 一套同源体验——同一遥控器、**六列可编辑网格**、拖拽 / 缩放（含精确尺寸对话框）、碰撞自动下推、撤销与 Done / Cancel。
- **八套视觉模板**：Classic、Live TV、Streaming、Touchpad、Minimal、Big buttons、Full remote、Numbers & touch；**左右手偏好**与**主题色**独立于预设。主题色含 Lime / Sky / Lavender / Rose / Amber / Aqua 与自定义（饱和度 / 亮度场 + 彩虹色相滑块 / RGB hex）。可**保存最多 12 套命名布局**。
- **本地 Wi-Fi 控制（按能力自适应）**：Android 实现 **Android TV Remote v2**（配对即钉扎 TLS）、**Samsung Tizen WebSocket**、**旧版 LG SSAP**、**蓝牙 HID**（鼠标 / 键盘报告）。README 明列**不提供**：Fire TV Wi-Fi、Roku ECP、投屏镜像、仅安全模式的 LG 3001 端口、通用文字输入等。
- **发现与连接**：mDNS + 受限 SSDP 自动发现，也可 **Connect by IP**（仅接受本地 IPv4 字面量）；已保存电视可切换 / 遗忘，连接态掉线仅**自动重连一次**。
- **输入方式**：触摸板（滑动当方向键、点按当 OK；LG / 蓝牙可用相对指针）、**键盘**（Android TV 支持带读回的实时编辑与手动 Send）、**体感遥控**（握持时用陀螺仪，50 Hz 采样）、蓝牙 HID 鼠标模式。
- **应用与快捷方式**：内置频道目录 YouTube / Netflix / Prime Video / Spotify / Disney+ / Twitch / Plex；每台电视最多 8 个快捷方式，可加自定义 HTTPS 链接 / 深链 / Android TV 包名（走实验性 `market://launch?id=` 路由，需电视侧能处理）。
- **隐私取向（README 自述）**：`无账号、无遥测 SDK、无麦克风、无电视无障碍服务、无 ADB 控制`；`vault` 用 Android Keystore 保护的 AES-GCM 存储配对秘密，备份 / 迁移被禁用。

## 使用前需要注意

- **⚠️ 项目极新、几乎无后续提交。** 仓库 **2026-10-27 创建、同日最后推送**（`pushedAt` 2026-10-27），此后仅 `updatedAt` 到 2026-11-02；观察不到持续迭代，**稳定性与后续维护都无从判断**。
- **⚠️ 单人维护。** shields 报 **贡献者 1**、**0 开放 Issue**；项目功能口径很大（四种协议 + 双端 + 大量文档），但**人力仅一人**，遇到问题时的修复与真机验证未必跟得上。
- **⚠️ 两源关注度数字不一致，并存记录。** ungh.cc 报 **138 Star / 9 Fork / 1 关注**，shields.io 报 **225 Star / 17 Fork**（同日 2026-11-27）——**两者差别不小，不要当成同一份数据**；真实值以 GitHub 页面为准，且会随时间变化。
- **⚠️ 发行版未核实。** Release 端点在首次抓取时**失败**，**无法确认它是否已有正式 Release**；README 只给出 GitHub Pages 下载页与开发版发行页链接，并称"首次发行前页面会显示'即将推出'的诚实待定页"。**是否可直接下载 APK / IPA 未核实**。
- **⚠️ 是开发构建，不声称通用兼容。** README 原文："**This is a development build, not a claim of universal TV compatibility.**"；多篇文档自述 LG 互操作、iOS 蓝牙 HID、Samsung/LG 的 SSDP 权限（iOS 需 Apple 受限组播授权）等**仍待真机资格验证**。**别把 README 的能力清单当成"已在你那台电视上验证可用"**。
- **⚠️ 没有现成安装包，需自行构建。** Android 要 **JDK 17 + Android SDK Platform 34** 自行编译出 debug APK（Play 商店上架所需的 target-SDK / 依赖升级与合规审查尚未做）；iPhone 需 **Xcode 自行签名构建**，README 称**未签发 IPA、无 TestFlight 发行**，且 **Android APK 无法装到 iOS**。
- **⚠️ 需自行确认电视侧条件。** Android TV 需电视端 **Remote Service 已安装 / 启用**；Samsung 需较新 Tizen 固件并在电视上批准、首次连接为**自签证书 TOFU 信任**；LG 本版**仅支持 3000 端口**。这些前置条件 README 交代得很清楚，但**我未在任何真机上验证过**。
- **⚠️ 命名 / 包名不一致易混。** 显示名已改 **OpenTV-Remote**，但**包名与凭据命名空间仍是 `com.luma.remote` / `com.luma.remote.ios`**（有意保留以兼容更新）——检索或排查时不要因名字不同而误判。
- **⚠️ 本笔记只读文档与元数据。** 核验仅基于 `README.md` 与子目录 README、`LICENSE`、文件清单（235 项）与两源元数据；**未 clone、未编译、未装 App、未连电视、未下载 APK / IPA、未核对任何一行源码**。Star / Fork / Issue / 贡献者等为 2026-11-27 快照，会随时间变化。

## 什么时候会再看

- 想参考"**同一套遥控体验、跨 Kotlin/Compose 与原生 SwiftUI 两端实现**"的工程做法（含 `shared/` 跨平台预设契约与 336 项运行时对比）时；
- 需要一份**本地 Wi-Fi 直连电视、无云端中转**的遥控实现样本（Android TV Remote v2 / Samsung Tizen / LG SSAP / 蓝牙 HID 四类协议的组织方式）时；
- 关注**这个项目的成长**——时隔一段再看它是否有了正式 Release、是否仍只有 1 位贡献者、两源关注度是否收敛时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [lirc-remotes](lirc-remotes-LIRC红外遥控码数据库.md)：那是**红外遥控码的原始素材库**（数据仓库，供别的工具发码）；本篇是**跑在手机上的网络遥控 App**。可对照"**红外介质 + 码值数据**"与"**局域网协议 + 可运行客户端**"两种遥控路径。
- [VisInkAndroidTVRelease](VisInkAndroidTVRelease-面向安卓TV的Emby客户端.md)：那篇也是**面向安卓 TV 的客户端**，区别是它**只发 APK、仓库无源码、无 LICENSE**；本篇是**有源码、MIT、可自行构建**的开源项目。可对照"**闭源二进制分发**"与"**开源可审计**"两种交付形态。
- [aerial-tv](aerial-tv-给国产电视的tvOS风格桌面.md)：那是**给国产电视换一块干净桌面**（也是 MIT、Kotlin、面向 Android TV）；本篇解决的是"**把手机变成遥控器**"而非换桌面。可对照电视侧"**桌面 / 启动器**"与"**遥控 / 控制端**"两类改造。

## 参考来源

- 项目仓库与 README：https://github.com/levhakobyan/OpenTV-Remote ；README 原始文件：https://raw.githubusercontent.com/levhakobyan/OpenTV-Remote/main/README.md
- 子目录 README（仓库内文档）：https://github.com/levhakobyan/OpenTV-Remote/blob/main/android/README.md 、https://github.com/levhakobyan/OpenTV-Remote/blob/main/ios/README.md 、https://github.com/levhakobyan/OpenTV-Remote/blob/main/downloads/README.md 、https://github.com/levhakobyan/OpenTV-Remote/blob/main/shared/README.md
- 许可证原文：https://raw.githubusercontent.com/levhakobyan/OpenTV-Remote/main/LICENSE
- 下载页（GitHub Pages）：https://levhakobyan.github.io/OpenTV-Remote/
- 元数据 / 文件清单（ungh.cc 镜像）：https://ungh.cc/repos/levhakobyan/OpenTV-Remote 、https://ungh.cc/repos/levhakobyan/OpenTV-Remote/files/main
- 徽章（许可 / Star / Fork / Issue / 贡献者 / 主语言 / 创建时间）：https://img.shields.io/github/license/levhakobyan/OpenTV-Remote.json 等

以上信息核验于 2026-11-27。
