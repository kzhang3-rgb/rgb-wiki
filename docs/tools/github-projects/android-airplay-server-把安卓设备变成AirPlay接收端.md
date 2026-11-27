# android-airplay-server：把安卓设备变成 AirPlay 接收端

> 记录这个基于 UxPlay（C/JNI）实现的**安卓 / Android TV 开源 AirPlay 2 接收端**：把手机 / 平板 / 电视盒变成 iOS / macOS 可投屏的显示与音箱；也记下三个使用前要点：**GPL-3.0**、**不支持 DRM 内容（如 Apple TV App）**、以及它依赖 **`git submodule`（UxPlay 等子模块）**。

- 状态：草稿
- 最近核验：2026-11-24（阅读 `main` 分支 `README.md`、根 `LICENSE`（GPLv3 全文 35,148 字节）、文件清单（104 项）与元数据、Release 列表；**未 clone、未初始化子模块、未编译 APK、未安装、未投屏**）
- 适用范围：**Android 7.0+**（含 Android TV）；接收端与发送端需在同一子网；开发态需 **Gradle + CMake**（构建前须初始化子模块）

## 核心结论

**项目自述（事实）**：描述为 `First open-source AirPlay receiver implementation for Android with mirroring, video and audio support`；README 自述是"**首个面向 Android 与 Android TV 的开源 AirPlay 2 接收端**"，基于 [UxPlay](https://github.com/FDH2/UxPlay) 实现 AirPlay/RAOP 协议，用 JNI 桥接到安卓应用层。

**四个最该记住的点：**

1. **它不是"发送"而是"接收"**：把安卓手机 / 平板 / 电视盒变成 iOS/iPadOS、macOS 的投屏目标——**屏幕镜像**（H.264 / H.265 HEVC 硬解）、**音频流**（AAC-ELD / AAC-LC / ALAC）、**视频与音乐播放**（含封面、远程控制、HLS、下载）；支持 Android TV 的方向键导航与 PiP。
2. **技术栈是"原生 C 库 + Kotlin 应用"**：C 语言的 UxPlay（RAOP + mDNS + FairPlay + HLS）经 CMake 编译（`app/src/main/cpp`），上层 Kotlin（40 个 `.kt`）；镜像画面经 MediaCodec 渲染到 SurfaceView，音频可由 MediaCodec 或软件 ALAC 解码。
3. **明确的能力边界：不支持 DRM**：README 用 `> [!WARNING]` 写明 **DRM 内容（如 Apple TV App）不支持**；另支持**可选 PIN 认证**、分辨率 / 过扫描 / 帧率控制、音频延迟与软解回退、调试统计叠加层。
4. **面向"无屏 / 特殊显示"场景**：无屏设备可用 **ADB 广播**改设置（受 `android.permission.DUMP` 保护）；USB 网络共享（CDC-NCM）下可作 macOS/iPadOS 的**有线副屏**。

**我的判断（未经实测）**：这是"**用安卓设备接收苹果投屏**"这条小众需求里少见的开源实现，**复用成熟的 UxPlay C 代码 + 安卓媒体框架**是稳妥路线。三点提醒：**GPL-3.0（强 copyleft）**；README 给出 **Google Play / F-Droid / GitHub Releases** 三个下载渠道（各渠道版本与签名是否一致我未核实）；**构建需先 `git submodule update --init --recursive`**（仓库含 `.gitmodules`，104 文件中含 9 个 `.patch`，提示对 UxPlay 做了本地改动）。所有功能与描述**均照录 README，我未 clone、未编译、未安装、未投屏实测**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [jqssun/android-airplay-server](https://github.com/jqssun/android-airplay-server) |
| 描述 | `First open-source AirPlay receiver implementation for Android with mirroring, video and audio support` |
| 许可证 | **GPL-3.0**（根 `LICENSE`，GPLv3 全文 35,148 字节）；README 徽章亦标 GPLv3 |
| 主语言 | **Kotlin 73.9%**（shields.io `languages/top`，2026-11-24）；文件构成 104 项中 `.kt` 40、`.xml` 15、`.patch` 9、`.h` 8、`.cmake` 3、`.kts` 3 |
| 技术栈 | 原生 **C（UxPlay：RAOP / mDNS / FairPlay / HLS，CMake）+ JNI**；应用层 **Kotlin / Gradle**；视频解码 **MediaCodec**、音频 MediaCodec 或软件 ALAC；播放器基于 Next Player（ExoPlayer / HLS） |
| 关注度 | **1108 Star / 171 Fork / 4 关注**（ungh.cc，2026-11-24）；shields 报 1.1k Star / 172 Fork |
| 开放 Issue / 贡献者 | **21 开放 Issue**、**9 贡献者**（shields.io，2026-11-24） |
| 维护状态 | **2026-04-08 创建**；`pushedAt` 2026-10-19、`updatedAt` 2026-11-23（ungh）；`last-commit` 徽章 "october" |
| 默认分支 | `main` |
| 发行版 | **≥30 Release**（ungh 上限，属下界；最新 **`v0.0.36`**，2026-10-19） |
| 体积 | **104 文件**（ungh 文件清单，属下界）；顶层含 `README.md` / `LICENSE` / `build.gradle.kts` / `settings.gradle.kts` / **`.gitmodules`** |

## 使用前需要注意

- **⚠️ 授权是 GPL-3.0（强 copyleft）**：分发衍生作品须同样以 GPLv3 开源；闭源商用需另评估。它内嵌 **UxPlay**（其许可需自行确认），且含 9 个 `.patch`。
- **⚠️ 不支持 DRM 内容**：README 明确 **Apple TV App 等 DRM 片源无法投屏**；别把它当作完整的 Apple 生态替代。
- **⚠️ 构建依赖子模块**：仓库含 `.gitmodules`，README 要求先 `git submodule update --init --recursive` 再 `./gradlew assembleDebug`；**未初始化子模块会编译失败**。
- **⚠️ 版本很早期**：虽已有 ≥30 个 Release，但版本号仍停在 **`0.0.x`**（最新 `v0.0.36`），协议适配与稳定性仍在打磨。
- **⚠️ 多分发渠道需自行确认来源**：README 同时给出 Google Play、F-Droid 与 GitHub Releases 三种获取方式；**各渠道版本 / 签名是否一致我未核验**，安装前请确认来源与完整性（本仓库未声明签名信息）。
- **⚠️ 需要同一子网，且可能涉及系统设置改写**：接收端与发送端需在同一网段；做 USB 有线副屏时 README 给出需改 `tether_force_usb_functions` 等 ADB 设置（**属系统配置改写，本笔记不展开**）。

## 什么时候会再看

- 想把闲置的安卓手机 / 平板 / 电视盒改造成"**苹果设备可投屏的副屏或音箱**"时
- 想参考"**把 C 语言协议库（UxPlay）经 JNI 接入安卓**"的工程做法时
- 想对照其他"**局域网跨设备投送 / 共享**"类项目时（见"相关笔记"）

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [VisInkAndroidTVRelease](VisInkAndroidTVRelease-面向安卓TV的Emby客户端.md)：同为"**把内容送到电视 / 大屏**"的安卓 TV 方向——本篇是**接收苹果投屏**的接收端，那篇是**连 Emby 媒体库播放**的客户端。
- [localsend](localsend-局域网内跨设备传文件的开源AirDrop替代.md)：同为"**局域网内跨设备互通**"的开源工具，可对照"**投屏接收**"与"**文件互传**"两类做法的差异。
- [esp32-usb-to-airprint](esp32-usb-to-airprint-用ESP32-S3给旧打印机加AirPrint与AirScan.md)：同属"**给非苹果设备补齐苹果协议（AirPlay / AirPrint）**"的思路。

- [esp32-airplay2-surround](esp32-airplay2-surround-用ESP32做AirPlay2多房间环绕音响.md)：同为"**AirPlay 2 接收端**"，但**一个在安卓软件侧，一个在 ESP32 硬件侧**——那篇用一块 Gateway 把 5.1/7.1 环绕流分发给多块 ESP32-S3 音箱板、靠 Wi-Fi 信标 TSF 同步；可对照"**软件接收端**"与"**硬件接收端 + 多声道分发**"两条路线。

## 参考来源

- GitHub 仓库：<https://github.com/jqssun/android-airplay-server>
- 上游 UxPlay：<https://github.com/FDH2/UxPlay>
- Release 列表：<https://github.com/jqssun/android-airplay-server/releases>
- 元数据来源：ungh.cc（`repos` / `releases` / `files`）与 shields.io 徽章，均于 2026-11-24 核验
