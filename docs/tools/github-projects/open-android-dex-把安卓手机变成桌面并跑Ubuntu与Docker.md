# Open Android DeX：把安卓手机变成桌面，还能在手机里跑 Ubuntu 与 Docker（无 root）

> 记录一个 Tauri v2 + React 写的**开源桌面化工具**：插上 Android 8+ 手机，电脑上就出现带任务栏、应用抽屉、可拖拽窗口的"真桌面"；不插电脑也能把启动器装在手机里，或用浏览器打开；同一套代码里还塞进了 **proot 跑的 Ubuntu 24.04 XFCE**、**QEMU 跑的 Docker** 和一条 **Rust 写的端到端加密远程访问**。它和闭源的 Android DEX 同处"ADB + scrcpy 把安卓搬上桌面"这条赛道，但**主打开源、无 root，并且明确不给连点与宏**。

- 状态：草稿（项目版本 **v0.3.37**，未到 1.0）
- 最近核验：2026-12-02（阅读 `main` 分支 `README.md` 920 行、`COPYRIGHT`、`open-android-dex-tauri/README.md` 99 行、`doc/game-mode.md` 关键片段、`doc/` 目录清单、文件清单 808 项、Release 列表 25 条与最新 Release 资产，以及 ungh.cc / shields.io 元数据；**未 clone、未构建、未安装、未运行、未连接任何手机、未启动 Ubuntu / Docker、未验证远程访问**）
- 适用范围：想把安卓应用变成电脑上可缩放窗口的 Windows 10/11、macOS（Intel / Apple Silicon）、64 位 Linux 用户；或想在**手机本机**上获得桌面、Ubuntu、Docker、浏览器远程访问的 Android 8+ 用户

## 核心结论

**事实：它不是"把手机画面拉大"，而是两半协作的桌面系统。** 电脑侧是 **Tauri v2（Rust 后端）+ React 19 + TypeScript + Vite + Tailwind v4**，随包带 **adb** 与 **scrcpy**；手机侧是随包安装的启动器、负责搬窗口的 window daemon、通知与文件投放等组件。电脑上看到的是**任务栏、应用抽屉、带关闭 / 最小化 / 最大化 / 左右贴边的独立窗口、实时桌面小组件**；每个应用有自己的虚拟显示与窗口，关掉窗口等于在手机上把该应用从最近任务划掉（会先确认）。

**事实：两条使用路径，门槛不同。** ① 电脑模式：手机开 USB 调试，插线（或 Android 11+ 走无线调试）即可，电脑端自动装好手机侧启动器；拔线后可切 Wi-Fi 继续，重插切回有线。② 独立模式：直接装 `OpenAndroidDeX-Launcher-v<version>.apk`，**不需要电脑、不需要 USB 调试、不需要 root**，可在手机屏幕、兼容的外接显示器或 Samsung DeX 里使用；窗口能否自由缩放取决于手机自身的桌面模式支持。官方要求 **Android 8.0+**，不限于三星。

**事实：手机里还能跑一整套 Linux 与 Docker，同样不需要 root。** Ubuntu 24.04 + XFCE 通过 **proot** 跑在手机上，安装时可勾选 Firefox、Chromium、VS Code、git、Node.js（当前 LTS）、GIMP、IntelliJ IDEA Community，有与 Android 共享的文件夹；Linux 菜单里的每个应用也能以**独立窗口**出现在桌面应用抽屉里，带和安卓应用一样的标题栏与任务栏按钮。Docker 走 **QEMU 上的 Alpine 虚拟机**，`docker pull / run / compose` 可用，但 README 直言"不快，因为它是手机"。也可单独安装约 1 MB 的 **LinuxOnDroid APK**，不要电脑、不要线，留约 3 GB 空间即可。

**事实：远程访问是独立一套 Rust 实现，不依赖账号或路由器端口。** 配对过的电脑可以 SSH 进手机的 Ubuntu（`ssh <手机名>`，VS Code Remote-SSH / scp / rsync / git 可用），也可以直接打开手机的 XFCE 桌面；同一 Wi-Fi 下浏览器输入地址 + 六位码即可，没有电脑端 App 也能用。跨网络时优先设备直连，直连不通才经一个**读不到内容的中继**（`openandroiddex-signal/`，单个无依赖 Node 文件）。README 声称"屏幕和访问码从不经过服务器"，配对按电脑独立密钥、连接端到端加密。浏览器远程桌面的"从任何网络访问"走 **Cloudflare 快速隧道**，免费、无账号，但地址随手机重启变化，Cloudflare 称其为测试用途、不保证长期可用。

**判断：它和闭源 Android DEX 是同题的两条路线，差别不只在许可。** 两者都用 **ADB + scrcpy** 把安卓应用变成桌面窗口；但 Android DEX 把"**反作弊识别不出模拟器**"当卖点并配 turbo 连点、脚本与组合宏，本篇的 `doc/game-mode.md` 则明确写"**Not there, on purpose: swipes and macros**"——只做手柄、手机当手柄、键鼠映射到屏幕按钮与按游戏保存的配置，并在 README 里对每个游戏提示"**有些网游不允许键鼠，可能封号**"。**这是定位差别，不只是开源 / 闭源差别**：一个卖"规则外优势"，一个卖"更顺手的桌面与输入"。

**判断：技术野心明显大于"镜像工具"，但成熟度仍是 0.3.x。** 一个仓库里同时有 Tauri 桌面端、Android 启动器、窗口守护进程、proot Linux 运行时、QEMU Docker、Rust 远程访问、可选中继和 43 篇 `doc/` 设计记录（808 文件），这在本库同类项目中很少见；README 对性能数字（S25 Ultra 上点击往返约 75 ms、浏览器约 50 ms）也标了具体机型与测量方式。但**贡献者只有 2 位**、版本仍在 0.3.x、最新 Release 是 2026-11-17 的 `v0.3.37`，且不少结论只在一台 Galaxy S25 Ultra 上测过，postmarketOS 路径自述"只在一台手机上试过"。

## 项目信息

| 项 | 内容 |
| --- | --- |
| 仓库 | [dotnetdreamer/open-android-dex](https://github.com/dotnetdreamer/open-android-dex) |
| 归属 | 个人账号 dotnetdreamer；`COPYRIGHT` 署 **Copyright (C) 2026 Idrees** |
| 定位 | 自述 `Turn any android phone into Desktop class experience including full linux environment without root` |
| 许可证 | **GPL-3.0-or-later**（`COPYRIGHT` 明写 GPLv3+；`LICENSE` 35,151 字节；shields 报 `GPL-3.0`） |
| 主语言 | shields `languages/top` 为 **47.5%**（未返回具体语言名；从目录看主体是 Rust + TypeScript + Kotlin / Gradle + Shell） |
| 技术栈 | 电脑端 **Tauri v2 + React 19 + TypeScript + Vite + Tailwind v4**；手机端 **Android 启动器 / window daemon**；Linux **proot + Ubuntu 24.04 XFCE**；Docker **QEMU + Alpine**；远程 **Rust（两端）** + 可选 **Node 中继**；捆绑 **adb / scrcpy** |
| 关注度 | ungh **400 Star / 24 Fork / 4 watchers**；shields **407 Star / 25 Fork / 10 open Issue / 2 contributors**（2026-12-02 快照） |
| 活跃度 | **2026-08-19 创建**；`updatedAt` 2026-11-28T08:38Z；`pushedAt` 2026-11-24T20:42Z；默认分支 **`main`** |
| Release | **25 条**（ungh 返回计数，低于其约 30 条上限）；最新 **`v0.3.37`（2026-11-17）**；此前 11-16 一天两条、11-14 / 11-11 / 11-02 各一条 |
| 分发物 | Windows `*-setup.exe` / 免安装 zip、macOS Apple Silicon / Intel `.dmg`、Linux `.deb` / `.rpm` / `.AppImage`、Android `OpenAndroidDeX-Launcher-v*.apk`、`LinuxOnDroid-v*.apk`；最新 Release 资产体积约 17–147 MB（APK 与桌面包混排） |
| 文件规模 | **808 项**（ungh 文件清单，仅当下界） |
| 顶层结构 | `open-android-dex-tauri/`（电脑端）、`openandroiddex-launcher/`（手机桌面壳）、`openandroiddex-wmd/`（窗口守护）、`openandroiddex-linux/`（Ubuntu 供给与运行时）、`openandroiddex-docker/`（Alpine VM 与 QEMU）、`openandroiddex-remote/`（Rust 远程访问）、`openandroiddex-signal/`（可选中继）、`openandroiddex-scrcpy/`（scrcpy 补丁）、`openandroiddex-pmos/`、`doc/`（43 篇设计记录）、`test/` |
| 平台要求 | 电脑：Windows 10/11、Intel / Apple Silicon Mac、64 位 Linux 桌面；手机：Android 8.0+，或 64 位 postmarketOS + Plasma Mobile（USB，自述只测过一台手机）；**都不需要 root / Shizuku / 账号 / 订阅** |

## 功能与形态

- **像桌面的桌面**：底部任务栏含打开的应用、时钟 / 日历、电量、Wi-Fi / 蓝牙 / 移动数据 / 飞行模式 / 手电筒 / 旋转快捷开关，以及"关掉手机自己的屏幕但桌面继续跑"；可切换 **DeX 风格**与 **Windows 11 风格**（带开始按钮）；有可搜索的应用抽屉、可放快捷方式的桌面、**实时可交互的桌面小组件**。
- **手机通知与来电上桌面**：通知以系统通知形态弹出、进任务栏铃铛，带应用自己的回复 / 已读等按钮；来电横幅可接听 / 拒接——README 强调接听只是按下拨号应用已经放在通知上的按钮，应用本身没有拨号权限；可逐应用开关、选是否显示内容。
- **两种用手机的方式**：手机可变成桌面的**触控板**（滑动移动指针、点按、双指滚动 / 右键、三指手势可自定义），也可变成游戏的**手柄**（双摇杆、方向键、按钮）。
- **键鼠与剪贴板**：按你自己的键盘布局输入，双向剪贴板（电脑复制立即在手机剪贴板历史里；密码管理器复制的密码默认留在电脑）；文件可拖到窗口放进手机 Downloads，APK 拖上去直接安装，重名自动变 `report (2).pdf`。
- **窗口行为**：Android 14+ 可从任意边 / 角缩放（抓取区超出边框）；每个应用记住上次位置与大小；☰ 菜单有复制 / 粘贴 / 手机尺寸 / 平板尺寸 / 手机当触控板；关闭窗口即关闭手机上的应用并先确认；Windows 上桌面窗口标题栏左侧有 Back / Home / Recent，可逃出全屏应用。
- **只需单个应用的"Apps"模式**：打开 **Apps** 标签，手机应用按真实名称与图标列出，点一个就在独立窗口打开（通常半秒内），可固定到任务栏 / Dock，重启或换新版本后仍可一键只开该应用。
- **手机 → 电脑的单向投递**：分享菜单里的 **Send to computer** 把照片 / 文件放进电脑 Downloads、链接在浏览器打开、文本进剪贴板；**Photos** 标签显示最新照片与截图，可设置自动保存新照片到指定文件夹（只新增 / 全部），从手机删除、不重复保存、断线后继续。
- **不插电脑也行**：独立 APK 含应用抽屉、小组件、设置、Ubuntu、Docker 与 Web viewer；可设为默认桌面，让 Home 键 / 手势回到它；悬浮坞需要"显示在其他应用上层"，通知需要通知访问权限，触控板 / 浏览器控制需要无障碍服务。
- **浏览器里的桌面**：内置 **Web viewer**，手机显示地址与六位码，任意电脑浏览器打开即可点击、输入、浏览并下载手机文件、拖文件上传；不装扩展 / App、不注册账号。
- **Ubuntu / Linux 应用 / Docker**：Ubuntu 24.04 XFCE 在手机上以 proot 运行，Linux 应用可作为独立窗口出现在桌面；Docker 通过 QEMU Alpine VM 提供真实 `docker` 命令与容器 / 镜像窗口；`LinuxOnDroid` 可单独安装，约 1 MB，约 3 GB 空间。
- **远程访问**：配对电脑可 SSH 进手机 Ubuntu，或打开其 XFCE 桌面（`dexremote desktop` 可在浏览器标签里打开桌面）；浏览器路径用手机自签证书（首次要手动信任），有 Low / Medium / High 画质、双向复制粘贴、浏览器内文件管理（含 ZIP 下载与回收站撤销）、麦克风转发；跨网络时用中继，屏幕与访问码不经中继。
- **可逆性**：桌面运行期间切换的显示设置会在结束时自动还原，拔线中途也会在稍后自行清理；独立模式设为默认桌面是可选项，可在系统设置改回。

## 使用前需要注意

- **⚠️ 仍是 0.3.x，贡献者只有 2 位。** 最新 Release `v0.3.37`（2026-11-17），仓库 2026-08-19 创建；功能表极宽，但 README 的性能数字大多来自一台 **Galaxy S25 Ultra**，postmarketOS 路径自述**只在一台手机上试过**。把"README 写了"当作"普遍可用"会踩空。
- **⚠️ 电脑模式仍要开 ADB，无线调试要"始终允许"。** 高权限调试通道意味着电脑侧程序能对手机做很多事；无线调试首次连接需要网络授权，通常还要勾"始终允许此网络"。虽然项目开源可审计（GPL-3.0+、808 文件），但**"能审"不等于"已审"**——本笔记没有审计任何源码。
- **⚠️ 有一项设置会留在手机上。** README 明说：桌面运行期间改的显示设置都会还原，**唯独 Android 限制后台进程数的设置会被关掉**（因为 Ubuntu 需要更多进程），拔线后仍保持关闭；而且一旦被应用关掉，Developer options 里的开关就**无法再打开它**。README 给了恢复命令（`adb shell settings delete global settings_enable_monitor_phantom_procs` 与 `adb shell device_config delete activity_manager max_phantom_processes`），但下次连接时应用又会关掉。**这是对系统行为的持久修改，装前要知情。**
- **⚠️ macOS 包未公证，权限授予绑定到具体构建。** README 让用户执行 `xattr -dr com.apple.quarantine "/Applications/Open Android DeX.app"` 绕过"应用已损坏"提示；发布构建是 **ad-hoc 签名**，所以 macOS 的辅助功能授权会绑到那一份构建，**更新后可能要手动关掉再打开**。Wi-Fi 需要本地网络权限；USB 不需要。
- **⚠️ 游戏键鼠映射可能违反游戏规则。** 项目对每个游戏都会问一次并提示"有些网游不允许键鼠、可能封号"。`doc/game-mode.md` 明确**不做滑动与宏**（"Not there, on purpose"），这比闭源 Android DEX 的 turbo 连点 / 脚本宏克制得多；但**键鼠映射本身仍可能被反作弊或用户协议判定违规**，后果由使用者承担。本笔记只为事实记录，不为用途背书。
- **⚠️ "手机里的 Ubuntu / Docker"是 proot / QEMU，不是原生容器。** Ubuntu 走 proot、Docker 走 QEMU 上的 Alpine，性能受手机限制；Android 12+ 的"全机 32 个后台进程"限制会随手杀掉 Ubuntu（项目会在每次连接时替你关掉该限制，见上一条）；小米 / 三星 / 华为的省电策略需要先关电池优化；首次安装需约 3 GB 空间。
- **⚠️ 远程访问一旦打开，等于给手机开了对外入口。** 浏览器路径用手机自签证书，首次需手动信任；"从任何网络访问"依赖 Cloudflare 快速隧道，地址随重启变化且官方不保证可用；跨网络中继虽声明读不到内容，但**配对、密钥与转发链路的安全边界要自己评估**。不要把六位码与地址发给不可信的人。
- **⚠️ 内部文档有滞后与口径冲突。** `open-android-dex-tauri/README.md` 只写 Windows / macOS，且 Phase 0–7 清单几乎全未勾选，与主 README 已支持 Linux、已到 0.3.x 的现状明显不同步；`README` 的对比表也自述"2026 年 8 月根据各项目公开文档整理"。**读子目录文档时要按"历史设计稿"对待。**
- **⚠️ GPL-3.0-or-later 的传染性。** 二次分发修改版需要按 GPL 提供源码；它同时捆绑 **adb / scrcpy（Apache-2.0）**、**FFmpeg（LGPL-2.1+）**、**QEMU（GPL-2.0-only）**、**proot（GPL-2.0+）** 等第三方组件，`COPYRIGHT` 与随包的 `THIRD_PARTY_LICENSES.md` 是权威清单。商业集成前要逐条核对。
- **⚠️ README 未提遥测，但不能据此断定"零收集"。** 阅读范围内没看到遥测说明，只有用户手动生成的 **diagnostics report**；照片 / 文件默认只走 USB 或本地 Wi-Fi、无账号无云（README 自述）。**这属于文档未提及，不等于已独立验证。**
- **⚠️ 本笔记未做任何实测。** 没有 clone、构建、安装、连接手机、启动 Ubuntu / Docker、配对远程访问，也没有审计源码；所有行为描述来自 README、`COPYRIGHT`、设计文档片段与公开元数据。

## 什么时候会再看

- 想在**任意 Android 8+ 手机**上获得接近 Samsung DeX 的桌面，又不想买三星 / 显示器 / 扩展坞时。
- 想在手机里跑一个**不用 root 的 Ubuntu + VS Code / Docker**，并让它和安卓应用窗口并排时。
- 想参考"**Tauri v2 桌面端 + 手机侧启动器 / 窗口守护 + proot / QEMU 运行时**"如何在一个仓库里协作时；43 篇 `doc/` 设计记录适合当架构复盘材料。
- 想对照"**同是 ADB + scrcpy 的桌面化工具，开源与闭源、做不做宏与反检测**"两条路线时（见下"相关笔记"）。
- 想设计"**浏览器 + 自签证书 + 六位码 + 可选中继**"这种零安装远程访问时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同题最直接的对照：闭源 Android DEX vs 本篇开源实现**：[Android DEX](Android-Dex-把安卓应用投到桌面的闭源镜像工具.md)——两者都用 **ADB + scrcpy** 把安卓应用变成桌面窗口；那篇**闭源专有**、以"反模拟器检测 + 手游 turbo / 宏"为卖点；本篇 **GPL-3.0-or-later**、明确**不做滑动与宏**、对每个游戏提示可能封号。可对照"**规则外优势**"与"**更顺手的桌面与输入**"两种产品定位，以及可审计性差别。
- **同为"把安卓应用搬上桌面"，运行时路线不同**：[apkstart](apkstart-Windows上双击即装的安卓应用运行器.md)——那篇在 Windows 里**自持本地安卓模拟器**、把 APK 当安装包双击即装；本篇**镜像一台真手机**、把每个应用开成独立窗口。可对照"**本地模拟**"与"**真机镜像**"在兼容性、性能与权限面上的取舍。
- **同为"跨设备画面 / 输入搬运"，有没有 MCP Agent 是分界**：[crossdesk](crossdesk-轻量跨平台远程桌面与MCP远控服务端.md) 是桌面↔桌面的远控 + MCP；本篇是安卓→桌面的桌面化。再对照 [pinky](pinky-让任意MCP-Agent操作iPhone与安卓手机.md)：那篇把手机屏幕与输入交给 MCP Agent 并在网关扣住风险操作，本篇是**人直接操作**，没有 Agent 层。三篇可拼出"人控 / Agent 控 / 桌面化"三种手机↔电脑关系。
- **同为"在手机上跑 Linux 用户态"，宿主平台不同**：[LinuxRunner](LinuxRunner-在iPhone上跑ARM64-Linux用户态.md) 是在 iPhone 上跑 ARM64 Linux 用户态；本篇是在 Android 手机上用 proot 跑 Ubuntu 24.04 XFCE，并额外提供 QEMU Docker 与独立 APK。可对照两者在"无 root / 无越狱"约束下的运行时方案与性能预期。

## 参考来源

- 仓库主页：<https://github.com/dotnetdreamer/open-android-dex>（默认分支 `main`）
- 主 README（920 行，本笔记主要依据）：<https://github.com/dotnetdreamer/open-android-dex/blob/main/README.md>
- 版权与第三方许可摘要：<https://github.com/dotnetdreamer/open-android-dex/blob/main/COPYRIGHT>
- 许可证（GPL-3.0-or-later）：<https://github.com/dotnetdreamer/open-android-dex/blob/main/LICENSE>
- 电脑端说明（Tauri v2 / React / 构建）：<https://github.com/dotnetdreamer/open-android-dex/blob/main/open-android-dex-tauri/README.md>
- 游戏模式设计记录（含"不做滑动与宏"）：<https://github.com/dotnetdreamer/open-android-dex/blob/main/doc/game-mode.md>
- 远程访问设计记录：<https://github.com/dotnetdreamer/open-android-dex/blob/main/doc/remote-access.md>
- Linux 应用进程说明：<https://github.com/dotnetdreamer/open-android-dex/blob/main/doc/linux-apps-process.md>
- 最新发布：<https://github.com/dotnetdreamer/open-android-dex/releases/latest>（核验时为 `v0.3.37`）
- 元数据来源：ungh.cc `repos/dotnetdreamer/open-android-dex`、`files/main`、`releases`，以及 shields.io 徽章（`stars` / `forks` / `license` / `languages/top` / `last-commit` / `created-at` / `contributors` / `issues`）
- 核验时间：2026-12-02

以上信息核验于 2026-12-02；未 clone、未构建、未安装、未连接手机、未启动 Ubuntu / Docker、未验证远程访问，行为描述均来自仓库文档自述与公开元数据。
