# apkstart：Windows 上双击即装的安卓应用运行器

> 它把"双击 `.apk` → 自动安装 → 生成桌面图标 → 像 Windows 原生软件一样打开"这条链路做成了产品，底层**不借助、也不接管你机器上已有的 MuMu / 雷电 / 蓝叠 / WSA**，而是**自持**一套运行时（Android Emulator + Android 14 通用系统镜像 + adb，组件来自 Google 官方源）。最需要记住的边界是：**MIT 只覆盖 ApkStart 自己的代码与 Electron 运行时，发行包里不含安卓系统镜像 / QEMU 二进制 / Google 组件**（用户首次启动时从官方源按需下载，各归各的许可）；另外它**默认自动授予所装应用申请的运行时权限**，且作者自己写明这是"**早期版本、自娱自乐产物……暂时也不是很好用**"。

- 状态：草稿
- 最近核验：2026-11-24（阅读 `main` 分支 README 全文（366 行）、根目录 `LICENSE` 全文、文件清单与顶层目录分布、ungh.cc 元数据与 Release 列表、shields.io 徽章；**未 clone、未下载任何发行包、未安装、未运行、未部署运行时、未连接 adb**）
- 适用范围：**Windows 10 / 11 x64 桌面**（README 徽章口径 `Windows 10/11 x64`）；壳层是 **Electron** 应用，运行时组件固定下载到 `%APPDATA%\apkstart\runtime`；被运行的安卓侧是 **Android 14（API 34）Google Play x86_64 通用系统镜像**

## 核心结论

**一句话定位（README 自述）**："**Windows 上的安卓应用运行器 —— 让安卓应用像 Windows 原生软件一样被安装和使用。**"

**项目自述（事实）：**

1. **交互范式是"APK = 安装包"**：注册 `.apk` 文件关联后，在资源管理器里**双击 APK** 即自动"解析 → 安装 → 生成桌面图标"，全程不用打开任何模拟器界面；每个应用有独立的桌面 + 开始菜单（`程序\ApkStart\`）快捷方式，图标从 APK 内**离线提取**并转为多尺寸 ICO，双击图标就是直接启动那个应用，任务栏按应用分组。
2. **"应用 = 一个窗口"而非投屏**：运行时以带窗口模式启动（README 解释：无头模式下 Android 不出 VSYNC，应用活着但屏幕是空的），ApkStart 把模拟器窗口改标题、换真实图标、按竖屏比例摆好，再 `SetParent` 嵌进宿主窗口，做成"一个独立应用窗口"；全屏铺满或窗口模式，按应用记忆尺寸。README 强调是"**原生渲染（非投屏）**"。
3. **自持运行时，明确与第三方模拟器无关**：运行时组件（adb / Android Emulator / Android 14 系统镜像 / 可选 AEHD 驱动）**全部由项目自己下载、校验、管理**；README 原话"**ApkStart 不探测、不接管、也不驱动你机器上装的 MuMu / 雷电 / 蓝叠 / WSA**"，设置里也不再提供"切换引擎"选项。
4. **网络走主机 NAT，不建虚拟网卡**：安卓侧走 QEMU 用户态 NAT，出口复用主机物理网卡，**不在 Windows 上创建任何虚拟网卡 / 虚拟交换机**（不用装额外网络驱动，也不多一个网络适配器）。
5. **共享目录是"同步"而非"挂载"**：`%USERPROFILE%\ApkStartShared` ↔ 安卓内 `/sdcard/ApkStartShared` 秒级双向同步（README 解释：Windows 无 root 时无法在安卓侧挂载 NTFS 目录）。
6. **adb 跑在专用端口 5044**（与系统自带 adb 的 5037 隔开），避免与 Android Studio / scrcpy 抢设备，也不会误杀你手动开的模拟器。

**三条最值得记的取舍（事实）：**

- **发行包刻意不含运行时本体**：README"许可证"节明写"发行包只含 ApkStart 自身代码与 Electron 运行时，**不分发安卓系统镜像、QEMU 二进制或 Google 组件**；这些由用户本机首次启动时从官方源按需下载，遵循各自的许可协议"。即**首次使用必须联网**（轻量版更是如此），且那次下载的**来源与体积逐项写在 README 里**（见下表）。
- **对硬件加速有硬依赖（但可降级）**：安卓模拟器在 Windows 上只有两条加速路——**WHPX**（Windows 功能"虚拟机监控程序平台"，开功能需管理员、需重启）或 **AEHD**（Google 内核驱动，装驱动需管理员、不用重启）。没加速**也能跑**，但 README 说会"慢到几分钟"。
- **作者对成熟度与用途的自我定性很直白**：README 第二段原文——"注：本项目为**早期版本，作者自娱自乐产物**，所有修改都是作者下班和休息日在处理，开源免费，不插广告，**暂时也不是很好用**，没有找过营销号推广"。

**我的判断（未经实测）**：它把"**把 APK 当安装包**"这个体验做得比同类（MuMu / 雷电 / 蓝叠 / WSA / 应用宝电脑版）更彻底；而这些"同类"的共同架构思路（站在 AOSP / QEMU / adb 肩膀上做原生应用级体验），README 也主动承认了。**真正决定能不能用的是两件事**：① 你要跑的 APK 是否是 **x86_64 / 兼容**的（纯 arm64-only 应用要走"ARM 兼容模式"，靠 Android 14 镜像里的 ndk_translation 翻译层，README 只举了"红果免费短剧"一例跑通）；② 你机器的**虚拟化与显卡**是否撑得住。**我没有下载任何发行包、没有安装、没有运行、没有连过 adb**，以上功能与体积口径全部来自 README 与元数据。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [RoutineMiku/apkstart](https://github.com/RoutineMiku/apkstart) |
| 描述 | README 首行："**Windows 上的安卓应用运行器 —— 让安卓应用像 Windows 原生软件一样被安装和使用。**" |
| 归属 | 账号 `RoutineMiku`（**个人**；README 落款"ApkStart 由 RoutineMiku 开发维护"，附微信公众号） |
| 许可证 | **MIT**（`LICENSE`，`Copyright (c) 2026 ApkStart contributors`）；README 另注明**发行包不含系统镜像 / QEMU 二进制 / Google 组件**，这些"遵循各自的许可协议"（见"使用前需要注意"①） |
| 主语言 | **JavaScript 83.3%**（shields.io `languages/top`，2026-11-24）；壳层为 Electron，README 强调"壳层本身零第三方依赖（连 ZIP / PNG / ICO / AXML 解析都是手写的）" |
| 技术栈 | **Electron**（`src/main.js` / `src/preload.js` / 原生 HTML·CSS·JS 渲染层，无框架）+ **手写解析器**（ZIP / Android 二进制 XML `axml.js` / `resources.arsc` `arsc.js` / PNG / ICO）+ **运行时：Android Emulator + QEMU + adb**；运行时目录 `%APPDATA%\apkstart\runtime` |
| 关注度 | **9,304 Star / 886 Fork / 23 Watcher**（ungh.cc，2026-11-24）；shields.io 同日报 **9.6k Star / 915 Fork**（**两源略有出入**）。开放 Issue **96**、贡献者 **4**（shields.io，2026-11-24）。**关注度数据为 2026-11-24 快照** |
| 维护状态 | **2026-10-29 创建**；ungh 报 `pushedAt` **2026-11-22**（距核验日约 2 天，**活跃**）；**但项目极新——创建至今仅约 1 个月** |
| 默认分支 | `main` |
| 发行版 | **30 个 Release**（ungh.cc，触及约 30 条上限，属**下界**，可能更多），最新 **`v0.6.4`（2026-11-22）**；同时提供 **Gitee 镜像发行**（`gitee.com/daily-miku/apkstart/releases`） |
| 体积 / 目录 | `main` 分支 **252 个文件**；顶层分布：`src` 78、`test` 48、`docs` 47、`.github` 26、`build` 22、`tools` 16（其余为 `engine/` 运行时缓存位、`scripts/`、根配置等） |
| 官网 / 文档 | 无独立官网；文档在仓库内 `docs/`（如 `docs/preflight.md`、`docs/drivers.md`）；下载在 GitHub Release 与 Gitee Release |

## 它怎么用（README 自述）

**四种发行形态**（README 表格，内容与版本号一致）：

| 形态 | 文件名 | 何时选它 |
| --- | --- | --- |
| 商店版 | `ApkStart_<四段版本>_x64.msix` | 从 Microsoft Store 装，**内置完整运行时，装完不联网**；自更新交给商店 |
| 完整便携版 | `ApkStart-v*-win64-full.zip`（约 **830 MB**，解压约 **1.3 GB**） | 不想装、也不想等下载：解压即用，运行时全在包里 |
| 安装版 | `ApkStart-v*-Setup.exe`（约 **1.3 GB**） | 想要桌面 / 开始菜单快捷方式与卸载项 |
| 轻量便携版 | `ApkStart-v*-win64-portable.zip`（**96 MiB**，解压约 **227 MB**） | 先试试，**首次启动再联网下载运行时** |

**上手三步**：装 → 打开 → 在"运行时"页走"**一键部署**"（下载 adb + 运行时引擎 + 系统镜像，README 称官方源实测 10+ MB/s），部署完成后自动开机，之后双击桌面图标即拉起。

**命令行**：

```
ApkStart.exe                      打开主界面
ApkStart.exe <路径\to.apk>        安装 APK
ApkStart.exe --launch <包名>      直接启动应用（桌面快捷方式使用此参数）
```

**从源码构建**：`npm install` → `npm start`（一次性下载并部署运行时）→（可选）`npm run assoc:on` 注册 `.apk` 双击关联 → `npm run pack` 打包便携版。单文件 EXE 走 `npm run runtime` + `npm run build:exe`。

## 运行时：它到底依赖什么、又从哪来（README 自述）

| 组件 | 来源 | 大小（README 口径） | 用途 |
| --- | --- | --- | --- |
| adb（platform-tools） | `dl.google.com` 官方源 | ~8 MB | 安装 / 启动安卓应用 |
| Android Emulator | `dl.google.com` 官方源（8 线程并行） | ~440 MB | 运行时引擎（自带设备模型与 GPU 转译） |
| Android 14 通用系统镜像（Google Play x86_64） | `dl.google.com` 官方源 | 源镜像 ~3.1 GB（xz 后 ~1.1 GB） | 唯一基础层；x86 应用、仅含 ARM 库的应用、GMS 都能跑 |
| AEHD 驱动（可选） | `dl.google.com` 官方源 | ~0.2 MB | 硬件加速（或用 Windows WHPX） |

**"兼容模式"**：设置里开"ARM 兼容模式"即切到 Android 14（API 34）Google Play 镜像（内置新版 ndk_translation 翻译层），让**仅含 ARM 原生库**的应用也能装。README 举例"红果免费短剧（`com.phoenix.read`，arm64-v8a-only）可正常安装、进入推荐流并播放视频"。个别应用若自带更深的反模拟检测（校验真实传感器 / 基带）**仍可能受限**。

**硬件加速两条路**（README 表格）：

| 方式 | 是什么 | 谁需要管理员 | 装完要重启吗 |
| --- | --- | --- | --- |
| WHPX | Windows 功能"**虚拟机监控程序平台（HypervisorPlatform）**" | 开这个功能时 | 要 |
| AEHD | Google 自家内核驱动 | 装驱动时 | 不用 |

README 特别提醒：**别只开"虚拟机平台（VirtualMachinePlatform）"**——那是 WSL2 要用的；只开前者，`emulator -accel-check` 依然会报不可用。

**adb 专用端口**：ApkStart 的 adb 跑在 **5044**（系统自带 adb 是 5037）。命令行要连它需先 `$env:ANDROID_ADB_SERVER_PORT = 5044`。

## 使用前需要注意

**① 许可证只覆盖"ApkStart 自己"，不覆盖你机器上要下载的安卓运行时。** 根 `LICENSE` 是标准 **MIT**（`Copyright (c) 2026 ApkStart contributors`）。但 README"许可证"节紧接着写："发行包只含 ApkStart 自身代码与 Electron 运行时，**不分发安卓系统镜像、QEMU 二进制或 Google 组件**；这些由用户本机首次启动时从官方源按需下载，**遵循各自的许可协议**"。也就是说：**MIT 覆盖的是这个壳层工程；安卓系统镜像、emulator / QEMU、Google Play 镜像（含 GMS）各有各的许可**，**不能因为仓库是 MIT 就以为整条链路都可自由再分发**。想商用 / 二次分发时，务必分清"仓库代码"与"运行时组件"两层。

**② 首次使用要联网，且要从外部源下载 GB 级二进制——请自行核对来源与校验值。** 轻量版（96 MiB）**必然**在首次启动时下载 adb / emulator / 系统镜像；完整版虽号称"内置完整运行时、装完不联网"，其内置的镜像与 emulator 也是打包时从 Google 官方源取来的。README 声明的下载源是 `dl.google.com`，并提到轻量版"默认从**本项目的 GitHub Release** 下载整包运行时（`ApkStart-runtime-*.zip`），拿不到才退回官方源"。**我没有下载、没有校验任何哈希**——README 本次核验也未给出各运行包的公开哈希值；请按"只从官方源 / 官方 Release 下载并核对来源"处理。

**③ 它默认自动授予所装应用申请的运行时权限。** README"开箱即有的默认行为"明写："**安装后自动授予应用申请的运行时权限，不会卡在系统授权框**；应用闪退会自动重试、必要时重置应用数据后再拉起"。**个人判断（风险）**：这让"双击即装即用"更顺，但也意味着**你装进去的 APK 不再经过安卓的运行时权限确认**——权限面完全交给所装应用，装来源不明的 APK 时风险更高。授权前请想清楚：这个 APK 从哪来、要哪些权限。

**④ 共享目录双向同步 + adb 特权通道，都扩大了本机与安卓侧的接触面。** `%USERPROFILE%\ApkStartShared` ↔ `/sdcard/ApkStartShared` 秒级双向同步，安卓应用存的文件直接落到 Windows 用户目录；adb 跑在 5044 端口（README 提醒**不要**手动 `adb connect 5555`，Play 版镜像会弹 USB 调试框、盖在正在运行的应用上）。这是双刃剑：方便，但也意味着**安卓侧进程与你这台 Windows 之间有一条预置的读写与调试通道**。README 未提供"关闭共享目录 / 关闭 adb"的开关说明（我未看到）。

**⑤ 发行包来源有 GitHub 与 Gitee 两个，体积与签名情况需自行确认。** README 提供 GitHub 与 Gitee 两个下载源，并说"两个源的同名包体积并不完全一样，客户端按测速结果只挑一个源下完，不会混拼"。**README 未提及代码签名（如 Authenticode）情况，我也未核实发行包是否签名**；商店版走 Microsoft Store（签名由商店负责），便携版 / 安装版请自行核对下载来源。在线自更新会用一段独立 PowerShell 脚本"等主进程退出 → 覆盖 → 重新拉起"——**这会替换程序目录里的可执行文件**，请确认你信任更新链路。

**⑥ 项目极新、作者自评很低、贡献者极少。** 创建于 **2026-10-29**（核验时仅约 1 个月大），README 自称"早期版本、作者自娱自乐产物……**暂时也不是很好用**"；贡献者 **4**、开放 Issue **96**（2026-11-24）。**Issue 数相对贡献者数偏高**，遇到问题不一定有现成答案——这是"先把期望值放低"的信号。

**⑦ 未下载、未安装、未运行、未审计。** 以上功能、体积、来源、权限行为全部来自 README 与元数据；我**没有下载任何发行包、没有安装、没有部署运行时、没有连过 adb、没有审计源码**，不保证在你的机器 / 特定 APK 上行为一致。

## 什么时候会再看

- 想在 **Windows 上把某个安卓 APK 当普通软件双击就用**（又不想装整套模拟器前端）时，先来查它的发行形态、运行时来源与硬件加速要求。
- 想对照"**把安卓应用搬到桌面**"的几条路线：**镜像真机**（[Android DEX](Android-Dex-把安卓应用投到桌面的闭源镜像工具.md)，ADB + scrcpy，闭源、面向手游）· **自持本地模拟器 + 应用级封装**（本篇）· **官方子系统**（[WSL](WSL-Windows上的Linux子系统.md) 是"把 Linux 搬进 Windows"的同形态样本）。
- 想抄它的"**APK 元信息离线解析**"做法（手写 AXML / `resources.arsc` / ZIP / ICO 解析，从 APK 里提取应用名、启动 Activity 与图标）时，可先看 [Apktool](Apktool-AndroidAPK反编译与打包工具.md)。
- 想研究"**引擎自持 vs 复用宿主已有运行时**"这类架构取舍（与容器式客户端对照）时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同为"把安卓应用搬到桌面"，但路线完全不同**：[Android DEX：把安卓应用投到桌面的闭源镜像工具](Android-Dex-把安卓应用投到桌面的闭源镜像工具.md)——那是**闭源**工具，用 **ADB + scrcpy 镜像你的一台真手机**，并以"**反模拟器检测 / 手游宏**"为卖点；本篇是**开源（MIT）**、**自持一套本地模拟器**、把 APK 当安装包来"双击即装"。两者可对照"**镜像真机**"与"**本地运行**"两条路径，以及**闭源 / 开源**与**用途定性**的差别。
- **同为"在一套系统里跑另一套系统的运行时"，且加速前置条件相同**：[WSL：Windows 上的 Linux 子系统](WSL-Windows上的Linux子系统.md)——它把 **Linux** 搬进 Windows，运行时也依赖 Windows 的**虚拟化平台**；本篇把**安卓**搬进 Windows，同样要 **WHPX / AEHD** 加速。两者"先开 HypervisorPlatform、需管理员、可能要重启"是同一类前置坑（本篇 README 还专门提醒别把 `HypervisorPlatform` 和 WSL2 的 `VirtualMachinePlatform` 搞混）。
- **同为"容器式客户端 + 依赖一个外部运行时"**：[GameNative：在安卓上原生跑自己已有的 PC 游戏](GameNative-在安卓上原生跑已有PC游戏的容器式客户端.md)——那是把 **PC 游戏**跑进安卓，且**捆绑了部分专有组件 / 默认开 PostHog 遥测**；本篇反过来把**安卓应用**跑进 Windows，且**发行包刻意不含系统镜像与 QEMU 二进制**。两篇的"**运行时从哪来 / 许可怎么分**"标注可合看。
- **同属"解析 APK 内部结构"的技术面**：[Apktool：Android APK 反编译与重打包工具](Apktool-AndroidAPK反编译与打包工具.md)——Apktool 走"**解码资源 + smali 重打包**"的完整逆向链路；本篇只做"**离线读取 AndroidManifest.xml / resources.arsc 提取应用名、启动 Activity 与图标**"这一轻量子集（自述手写解析器、零第三方依赖）。可对照"**改包**"与"**只读元信息**"两种用法。
- **同属"把某平台的完整体验搬到另一平台、且运行时体积不小"**：[DroidDeck：把 SteamOS 体验搬到安卓](DroidDeck-把SteamOS体验搬到安卓.md)——那要另装约 3 GB 的 Linux 运行时，且 README 明确"只能从本仓库 Releases 下载"；本篇同样要先备好 GB 级安卓运行时。两者的"**运行时从哪下、要多大、许可如何**"可对照。
- **同为"在一台设备里跑另一套系统的运行时"，宿主平台相反**：[Henge：在 iPhone 和 iPad 上模拟 macOS](Henge-在iPhone和iPad上模拟macOS.md)、[LinuxRunner：在 iPhone 上跑 ARM64 Linux 用户态](LinuxRunner-在iPhone上跑ARM64-Linux用户态.md)——那两篇把**别的系统搬进 iPhone / iPad**（均涉及 iOS 侧载，本库按敏感类别只记结构），本篇把**安卓应用搬进 Windows**；可对照"宿主平台相反、运行时都得自备"的同类问题（运行时从哪来 / 体积 / 许可均需自行核算）。

- **同为"把别平台的应用 / 游戏装到本设备上运行"，平台相对**：[NX2Apple：把 Switch 游戏装进 iPhone 的一键构建应用](NX2Apple-把Switch游戏装进iPhone的一键构建应用.md)——那是把 **Switch 游戏**装进 **iPhone**（iOS 侧载、需自备游戏文件）；本篇是把 **安卓应用**装到 **Windows**（双击即装）。可对照移动端与桌面端在"跨平台内容运行"上的路径与合规风险。
- **同为"把安卓应用搬到桌面"，路线与许可不同**：[Open Android DeX](open-android-dex-把安卓手机变成桌面并跑Ubuntu与Docker.md)——那篇是 **GPL-3.0-or-later**、**镜像一台真手机**（ADB + scrcpy）并把每个应用开成独立窗口，还附带无 root 的 Ubuntu / Docker；本篇是 **MIT**、**自持本地模拟器**、把 APK 当安装包双击即装。可对照"**真机镜像**"与"**本地模拟**"两条路线。

## 参考来源

- 仓库主页与 README 全文（366 行，核验日期 2026-11-24）：https://github.com/RoutineMiku/apkstart
- 许可证：https://raw.githubusercontent.com/RoutineMiku/apkstart/main/LICENSE（MIT，`Copyright (c) 2026 ApkStart contributors`）；README"许可证"节说明发行包不含系统镜像 / QEMU 二进制 / Google 组件
- 元数据（Star / Fork / Watcher / 创建与推送时间 / 默认分支 / Release 列表 / 文件清单）：ungh.cc `repos`、`releases`、`files` 接口，2026-11-24
- 徽章值（stars / forks / issues / contributors / languages·top）：shields.io，2026-11-24
- Gitee 镜像发行：https://gitee.com/daily-miku/apkstart/releases
- README 引用的仓库内文档：`docs/preflight.md`、`docs/drivers.md`、`CONTRIBUTING.md`
