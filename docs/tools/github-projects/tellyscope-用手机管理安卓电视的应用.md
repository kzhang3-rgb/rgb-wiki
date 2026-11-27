# tellyscope：用手机管理安卓电视的应用

> 记录这个免 root、免 PC 的 Android TV 管理工具：用手机通过 Wi-Fi ADB 精简电视（停用预装应用）、安装商店外应用、浏览与传输文件、当遥控器；并标出它的 GPL-3.0、0.x alpha 阶段与改动电视系统应用的风险。

- 状态：草稿
- 最近核验：2026-11-27（阅读 `main` 分支 `README.md` 全文、根 `NOTICE`、根 `LICENSE`（GPLv3）头部、仓库元数据 / 文件清单（300 项）/ Release 摘要与 shields 徽章；**未下载 APK、未安装到电视、未连接运行、未实测**）
- 适用范围：手机需 **Android 8.0+**，且与电视在**同一 Wi-Fi**；**无线调试配对**需手机 **Android 10+**（Google Play 版需 Android 12+）；面向 **Android TV / Google TV / NVIDIA Shield / Fire TV**；免 root、免 PC

## 核心结论

**项目自述（事实）**：描述为 `Debloat your Android TV, install apps, browse and transfer files on it, all from your phone. no root, no PC.`；README 自述它"通过 ADB（开发者用的调试协议）在 Wi-Fi 上跟你的 Android TV / Google TV / NVIDIA Shield / Fire TV 对话"，**在 Fire TV（Fire OS 8）上测过，NVIDIA Shield 尚未在真机上测试**。它用手机当控制端，对电视做不可逆性较低的操作：**停用（disable）而非卸载预装应用**，并给出 **330+ 份预置停用清单**（改编自项目 cleanyourtv）。

**四条安全规则（README 自述）**：① 只对内置应用用 `pm disable-user`（可 `pm enable` 还原），仅对自己安装的应用（`pm list packages -3`）提供卸载，从不执行 `pm uninstall --user 0`；② 首次改动前先记录电视上已关闭的应用，每次改动进 History 可 Undo；③ 维护一份**受保护清单**（开机、更新、Wi-Fi、输入、桌面等关键应用不可停用，不可绕过）；④ 每次改动先列出受影响应用再询问。

**我的判断（未经实测）**：这是"**用手机接管 Android TV**"里功能面较全的一个——把 ADB 调试、预装应用精简、商店外应用安装、文件互传、遥控器、去广告 DNS 等收进一个 App，且**垂直切分了几条边界**（只 disable 不 uninstall、受保护清单、改动前记录 + Undo、不改系统 / 免 root）。三点提醒：**授权是 GPL-3.0（强 copyleft）**，且 `NOTICE` 列出多个第三方（含同样 GPLv3 的 spake2-java）；**版本号仍在 0.x（最新 `v0.17.0-alpha.1`，属 alpha 测试构建）**；**它终究会通过 ADB 改动电视的系统状态**，虽然项目做了防护，误停用关键应用仍可能让电视异常。所有功能与描述**均照录 README / NOTICE，我未下载、未安装、未连接、未实测**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [man15h/tellyscope](https://github.com/man15h/tellyscope) |
| 描述 | `Debloat your Android TV, install apps, browse and transfer files on it, all from your phone. no root, no PC.` |
| 许可证 | **GPL-3.0**（根 `LICENSE`，GPLv3 全文 35,149 字节）；README 徽章亦标 GPL-3.0；根 `NOTICE` 含第三方致谢 |
| 主语言 | **Kotlin 97.5%**（shields.io `languages/top`，2026-11-27）；构建用 Gradle（Kotlin DSL） |
| 关注度 | **2,216 Star / 117 Fork / 7 关注**（ungh，2026-11-27）；shields 徽章报 **2.3k Star / 120 Fork** |
| 开放 Issue / 贡献者 | **21 个开放 Issue**、**6 位贡献者**（shields.io，2026-11-27） |
| 维护状态 | **2026-10-22 创建**；`pushedAt` **2026-11-21**、`updatedAt` 2026-11-23（ungh）；shields `last-commit` 标 "yesterday"、`created-at` "october"（相对时间，核验日 2026-11-27） |
| 默认分支 | `main` |
| 发行版 | **30 个 Release**（ungh 上限，属下界）；最新 **`v0.17.0-alpha.1`** |
| 规模 | **300 文件**（清单，属下界）；含 `app` / `adb` / `cli` 模块、`data/` 列表与 `docs/` 站点 |
| 内容自述 | README 徽章自述：体积 **under 5 MB**、**无跟踪（tracking none）**、**免 root**、**8 种语言** |

## 功能与形态

- **连接**：局域网发现电视（每 10 秒重扫或手动 **Rescan**），或按 IP 添加；支持**网络调试**与 **Android 11+ 无线调试**及其**配对码**；一机管理多台电视、重命名、遗忘、自动重连。
- **概览**：查看电视的空闲空间、CPU、内存、网速，以及已配对的设备和插上的外设；查看各应用的 CPU / 内存 / 网络占用、进程、连接与已用数据。
- **Debloat**：匹配 **330+ 份预置停用清单**停用预装应用（可随时恢复），执行前先列出**将停用的每个应用**及其包名与可能的连带影响；可取消勾选常用应用或整组、可"不再建议"某组；也可用**自定义停用清单**（来自 tellyscope-devices 的副本）。
- **应用管理**：查看运行中 / 已安装应用、搜索、启动或停止；卸载自己安装的应用；**安装商店外应用**（单个 APK、split APK，或 `.apks` / `.xapk` / `.apkm` 包），安装前提示是新装 / 更新 / 降级；打开电视的 Play Store（Fire TV 为 Appstore）。
- **换桌面**：装入 **Projectivy / FLauncher / AT4K / Monet** 之一并可随时切回电视自带桌面；**只关闭电视自带桌面**，仅在 Home 验证能打开新桌面后才关旧桌面；桌面无障碍服务仅在你同意时开启。
- **文件与播放**：把文件发到电视的 Download / Movies 目录，也可从那里保存到手机；在电视上播放图片 / 音乐 / 视频（电视打不开时提示用 VLC，仅安装 VideoLAN 签名的 VLC）。
- **当遥控器**：方向键 / 触控板，Back / Home / Menu / 静音 / 音量，用手机键盘在电视上打字（可选每键震动）；可用手机当**鼠标指针**，或横置当**游戏手柄**。
- **快捷操作**：一键打开 Netflix / YouTube / Plex 等 **20+ 流媒体应用**（最多选 3 个），或打开任意应用；关屏保持音乐播放（Android 13 及以下）或重启电视。
- **高级**：运行 `adb shell` 命令并复制输出（会改动电视的操作先询问）；用 **Private DNS** 全机去广告、加快动画、清应用缓存；给电视**截图**并保存到手机。
- **历史与还原**：回顾 Tellyscope 做过的每次改动、撤销单项，或整体还原；一键把电视恢复成出厂形态（预装应用与卸载的都应回来，自带桌面恢复为 Home）。
- **调试授权**：查看允许 ADB 的所有电脑、移除除本机外的访问、在手机上回应电视的"允许调试？"提示。
- **其他**：查看每个版本的更新内容；**GitHub 版**有新版本提示；报告问题或帮添加电视列表（自动填一份 GitHub Issue 供你在自己账号下发布）。

## 使用前需要注意

- **⚠️ 授权是 GPL-3.0（强 copyleft）**：分发衍生作品须同样以 GPLv3 开源；闭源商用需自行评估。`NOTICE` 列出的第三方包括 **spake2-java（GPL-3.0，随 Kadb 用于 Android 11+ 无线调试配对）**、**Kadb（Apache-2.0，ADB 协议客户端）**、**Material Icons / scrcpy（Apache-2.0）**、**cleanyourtv（MIT，debloat 列表改编来源）** 等。
- **⚠️ 通过 ADB / 无线调试改动电视系统应用有风险**：项目虽坚持"**只 disable 不 uninstall 内置应用**、改动前记录、可 Undo、受保护清单不可绕过"，但**误停用关键应用仍可能让电视异常**；执行 Debloat 前务必看清将停用的应用清单，并保留还原手段（本点为我基于 README 判断，未实测）。
- **⚠️ 免 root，但须开启开发者选项与（无线）调试**：必须先在电视上打开 USB 调试 / 网络调试或 Android 11+ 无线调试并配对；**开启调试本身会放宽电视的安全边界**——在电视上勾选"始终允许"后，同一网络的电脑可能也能通过 ADB 接管（本点为我基于 ADB 机制的判断）。
- **⚠️ 处于 0.x alpha 阶段**：仓库 2026-10-22 才创建，最新版为 **`v0.17.0-alpha.1`**（README 说明 `-alpha` 是可与正式版并存的**测试构建**）；版本号仍在 **0.x**，功能与稳定性仍在打磨。
- **⚠️ 有最小系统要求**：手机需 **Android 8.0+**；无线调试配对需手机 **Android 10+**，**Google Play 版需 Android 12+**。
- **⚠️ 部分功能依赖联网下载"共享列表"与文件**：debloat 列表 / 额外受保护清单 / 遥控器流媒体图标来自**另一个列表仓库 tellyscope-devices**（README 与 NOTICE 提及，其确切地址**我未核实**）；launchers / app names / streaming 列表来自本仓库 `data/`（README 称由维护者签名）。**GitHub 版**每 30 分钟检查更新、并按需从 GitHub 或 VideoLAN 下载 Projectivy / VLC；**Play 版**无更新检查、不从 GitHub 下载。
- **⚠️ 兼容性未实测且有限**：项目仅**在 Fire TV（Fire OS 8）上测过**，**NVIDIA Shield 未在真机测试**；其他品牌能支持到什么程度不确定。README 另注明：经 HDMI 时电视音量固定，故在 Fire TV 上**静音与音量键置灰**。
- **⚠️ 本笔记未做任何实测**：我没有下载 APK、没有安装到任何电视、没有连接运行；功能、权限行为与兼容性**全部来自 README / NOTICE 自述**，均未经我验证。

## 什么时候会再看

- 想**免 root、免 PC**用手机精简 / 管理 Android TV（停用预装应用、装商店外 APK、传文件、当遥控器）时
- 想参考"**手机上实现 ADB over Wi-Fi + Android 11+ 无线调试配对**"这套做法时
- 想对照一个**会改动系统状态的工具**如何把"只 disable 不 uninstall、改动前记录、受保护清单、先展示后询问"写成硬规则时

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同为"改造 Android TV、都要先开 ADB"，落点不同**：[aerial-tv：给国产电视的 tvOS 风格桌面](aerial-tv-给国产电视的tvOS风格桌面.md)——那篇给国产电视换**桌面**（用无障碍接管主页键），本篇从手机**管理 / 精简电视**（停用预装、装应用、传文件、当遥控器）；可对照"换桌面这一层"与"整机管理"两类做法。
- **同属"靠 ADB 从外部接管安卓设备、都涉及系统级权限"**：[Android DEX：把安卓应用搬进桌面窗口的闭源镜像工具](Android-Dex-把安卓应用投到桌面的闭源镜像工具.md)——那篇把**手机**投到桌面（闭源、scrcpy 镜像），本篇把**电视**交给手机管理（开源 GPL-3.0、免 root）；两篇都该先看清"权限范围 + 数据流向"。
- **同为"安卓 TV 方向"**：[VisInkAndroidTVRelease：面向安卓 TV 的 Emby 客户端](VisInkAndroidTVRelease-面向安卓TV的Emby客户端.md)——那篇是装在电视上看 Emby 的**客户端**，本篇是装在手机上**管理电视**的工具。

## 参考来源

- 项目仓库：https://github.com/man15h/tellyscope
- README：https://github.com/man15h/tellyscope/blob/main/README.md
- 许可证（GPLv3 全文）：https://github.com/man15h/tellyscope/blob/main/LICENSE
- 第三方致谢：https://github.com/man15h/tellyscope/blob/main/NOTICE
- 应用内共享列表目录：https://github.com/man15h/tellyscope/tree/main/data
- 上游 ADB 库 Kadb：https://github.com/flyfishxu/Kadb
- 元数据来源：ungh.cc（`repos` / `releases` / `files`）与 shields.io 徽章，均于 2026-11-27 核验

以上信息核验于 2026-11-27。未下载 APK、未安装、未连接运行，功能、权限行为与兼容性均未实测。
