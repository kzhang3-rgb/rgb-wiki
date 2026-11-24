# phoenix-hackintosh-toolkit：机械革命翼龙 15 Pro 的黑苹果调优笔记

> 记录一份"装上之后怎么办"的黑苹果实战笔记与工具集：在 AMD Ryzen 7 8845H + RTX 4060 的机械革命翼龙 15 Pro 上跑 macOS 26.7.2，逐项打通功耗墙、风扇、Wi-Fi / 蓝牙、声卡、NTFS 读写、开机亮度与 iCloud，并附一份能直接引导的 OpenCore EFI 快照。**未装机、未下载 EFI、未运行其中任何脚本。**

- 状态：草稿
- 最近核验：2026-11-24（阅读 `main` 分支 `README.md`（9,194 B）、`efi/README.md`（5,987 B）、`docs/README.md`，并对 README 引用的路径逐个 `raw.githubusercontent.com` GET 核验；取 ungh 镜像与 shields 徽章。**未 clone、未装机、未下载 EFI、未运行任何脚本、未审计源码**）
- 适用范围：**只针对作者这一台机器**（机械革命翼龙 15 Pro，AMD Ryzen 7 8845H "Phoenix" + 同方 EC + MT7922 + RTX 4060 Laptop）；作者明说 EC 寄存器与 SMU 消息 ID **换机型即不适用**

## 核心结论

**1. 它的主题不是"怎么装上黑苹果"，而是"装完之后每一处不工作的地方怎么办"。** README 开篇就写明难点在装完之后：AMD 移动端没有可用的 P-State 调频、风扇没有 SMC 传感器、Wi-Fi / 蓝牙芯片没有原生驱动、macOS 26 删掉了 `AppleHDA`、NTFS 只读、NVIDIA 靠第三方驱动。仓库把这些**逐项打通的全过程**留下来——自研 kext 与工具、可复现的验证方法、能直接引导的 EFI 快照，以及每一个踩过的坑。

**2. 成果以一张"目标 / 手段 / 状态"表呈现，失败项也照实列。** ✅ 的包括：自研 `AMDProbe.kext` 直通 Phoenix SMU 邮箱（功耗墙 / 温度）、`amd-pmsync.sh` 随 macOS 原生电池状态切四档功耗、SwiftUI 菜单栏 App、风扇强冷位、开机亮度恢复、Win+L 锁屏、MT7922 Wi-Fi 与蓝牙可用、板载声卡输出、NTFS 读写、OpenCanopy 图形菜单、Apple ID 登录。❌ / ⚠️ 的也写明：独显 BAR 扩到 8 GB 会黑屏（已回滚）、240 Hz 与 HiDPI 只能二选一、RDNA3 核显无驱动、内置摄像头无解、隔空投送因缺 `awdl0` 不可用、iMessage 需人工验证。

**3. 几条结论写得具体、可复核（但仍属作者单机自述）。** ① AMD 移动端改 P-State 是死路，唯一有效路径是 **SMU 邮箱**（与 RyzenAdj 同机制，给出 msg / rep / arg 与 SMN 走 PCI 配置空间的索引 / 数据寄存器）；② 温度要读 **EC 而非 SMC**——SMC 的 `TC0P` 是模拟假读数，与真实值差 25–40℃；③ 风扇只有两态，唯一生效开关是 EC `0x751` bit6，且 `0x740` 是 PROJECT_ID（作者称误写会把机型 ID 改掉）；④ NTFS 只读的真正闸门不是卷的脏标志，而是 FSKit 要求回放 `$LogFile`，macOS 侧三条路全无效，只能回 Windows 正常关机；⑤ 开机亮度两边都不持久化，连驱动的 NVRAM 变量也只写不读（并给出实测编码与去抖延迟）；⑥ 硬解判定不能用 `VTIsHardwareDecodeSupported`（对 H.264 假阴性）。

**个人判断（未验证）**：这份仓库最值得记的不是"某块 Wi-Fi 卡能不能用"，而是**它的记录方式**——每条结论都标了"已测明 / 已修待验证 / 无解 / 已回滚"，把"没试"和"试到底了"分开写，并给出日志证据与回滚方式。这种写法可以直接照搬到任何"和硬件 / 固件纠缠"的排障笔记里。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [NekoMirra/phoenix-hackintosh-toolkit](https://github.com/NekoMirra/phoenix-hackintosh-toolkit) |
| 描述（GitHub） | `机械革命翼龙 15pro 运行黑苹果的全部进展` |
| 许可证 | **未见许可证**：根目录无 `LICENSE` / `COPYING`（三种常见后缀均 404），shields 报 `not specified`。`efi/README.md` 说明**其中第三方 kext 按各自原许可分发**（多为 GPL / BSD / Apache-2.0），但**仓库自身的自研代码未见授权声明**——按默认即"保留所有权利" |
| 关注度 | **5 Star / 1 Fork / 0 关注**（ungh 与 shields 同值，2026-11-24）；**0 开放 Issue、贡献者 1 人**（shields） |
| 创建 / 最近推送 | **2026-11-05 创建**；ungh `pushedAt` **2026-11-05**（与创建同日，相隔约 15 分钟）、`updatedAt` 2026-11-23 |
| 默认分支 / Release / 文件数 | `main`；**0 Release**；ungh 文件清单 **265 项** |
| 主语言 | Shell（shields 顶层 **28.9%**），另有 C / Objective-C / Swift（SwiftUI）与 kext 二进制 |
| 硬件基准 | 机械革命翼龙 15 Pro · AMD Ryzen 7 8845H（Phoenix，family 0x19）· RTX 4060 Laptop · MT7922 · 内外屏 2560×1600@240Hz · macOS 26.7.2（25G332）· SMBIOS 伪装为 MacBookPro16,4 |

## 它由哪些部分组成

目录结构（README 自述）：`probe/` 自研 `AMDProbe.kext` 源码；`tools/` 用户态工具与脚本（README 称"全部附源码"）；`app/` SwiftUI 单文件的菜单栏 App；`docs/` 按主题整理的结论 + `journal/` 逐日工作记录；`efi/` 可引导的 OpenCore 快照。

- **`tools/`**：`amdctl.c`（SMU 直读直写）、`ectool.c`（EC 读写，写操作有 32 次配额、需先 arm）、`brightness.c`（走 DisplayServices 私有 API）、`amd-pmsync.sh`、`ntfs4mac-automount.sh`（磁盘操作带硬超时）、`wifi-autoconnect.sh`、`sleep-fix.sh`，以及大量 `ntfs-*` 探针脚本与 `vtprobe/`（硬解 / 硬编实测用的 Objective-C 小程序）。
- **`docs/`**：`wifi-mt7922` · `bluetooth-mt7922` · `audio-and-mic` · `apple-id` · `camera-uvc` · `gpu-and-display` · `opencore-and-esp` · `open-issues`，另有 `journal/2026-11-03..05` 三篇逐日记录。
- **`efi/`**：`OC/config.plist`（**三码已置空**，需自填）、11 个 SSDT、4 个 UEFI 驱动、**28 个 kext**（含作者自研的 `AMDProbe` / `XHCILagFix`，以及在上游基础上改过的 `itlmt7922` 0.2.2）、OpenCanopy 主题与 `NullMothSafe.efi`。

## 使用前需要注意

- **⚠️ 无许可证**：仓库自身的自研代码未见任何授权声明（详见上表），**默认保留所有权利**；若要复用其中的自研代码 / kext，需先确认授权。第三方 kext 的许可另计。
- **⚠️ 单机型专用，且靠"改硬件层的寄存器"实现**：EC 寄存器地址与 SMU 消息 ID 换机型即不适用；作者明确警告"盲目写 EC 可能改坏机型 ID 或触发风扇看门狗，**写之前先只读确认**"，并自陈**曾把 PROJECT_ID 误当风扇 duty 写坏过**。
- **⚠️ README 里的启动命令与实际文件对不上**：README 写 `cd tools && ./powermode save status`，但 `tools/powermode` 与 `tools/powermode.sh` 均 404，实际存在的是 **`tools/amd-pmsync.sh`**；另 `amdctl` / `ectool` / `brightness` 在仓库里**只有 `.c` 源码、没有可执行文件**，用之前需自行编译。**属文档与仓库未同步，本笔记未验证其原意。**
- **⚠️ 属于需要放宽系统完整性校验的方案**：kext 只能走 OpenCore 注入（属 boot KC 成员，**无法热替换**），并依赖 `AMFIPass` 一类手段；改 Wi-Fi / 蓝牙 kext 后**必须关机断电 10 秒**（作者称热重启有 1/5~1/20 panic 概率）。
- **⚠️ 关注度极低且很新**：5 Star、1 位贡献者、创建于核验前约 3 周、`pushedAt` 与创建同日；**没有任何第三方验证**。
- **⚠️ 本笔记未做任何实测**：未装机、未下载 EFI、未运行脚本、未核对任何 kext 二进制；上表"状态 ✅/❌"全部照录 README，**不代表本笔记的验证结论**。

## 什么时候会再看

- 需要"**和硬件 / 固件层纠缠时的记录模板**"：把"已测明 / 已修待验证 / 无解 / 已回滚"分开写，并给每条结论配日志证据与回滚方式。
- 想了解 **AMD 移动端黑苹果具体卡在哪**：P-State 无效 → 走 SMU 邮箱、SMC 温度不可信 → 读 EC、风扇无曲线表 → 找唯一开关位、macOS 26 无 AppleHDA → 用替代方案。
- 想参考"**把一份可引导的 EFI 脱敏后开源**"的做法：三码置空 + 说明第三方 kext 的许可归属 + 列出换大版本后要重新确认的项。
- 想对照"**改设备私有配置让系统多出能力**"这一类做法（见下方互链）。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同一位作者、同在"机械革命翼龙 15 Pro 上做开机前改造"**：[rtx4060-laptop-tensor-unlock：在 Windows 引导前解锁 RTX 4060 Laptop 的张量算力](rtx4060-laptop-tensor-unlock-引导前解锁RTX4060Laptop张量算力.md)——同为 `NekoMirra` 的仓库、同为机械革命（MECHREVO）翼龙 15 Pro 平台：本篇改 macOS 侧的 EC / SMU / OpenCore 配置，那篇从 U 盘 EFI 在 Windows 引导前解除 NVIDIA 独显的算力钳制、断电复原。可对照同一台机器上"黑苹果"与"独显解锁"两条不同的改造线。
- **同在"驱动 / 内核之前的那一层"动手，且都改硬件固件策略**：[nv-uefi-unlocker：在驱动加载前解锁 NVIDIA 显卡的算力钳制](nv-uefi-unlocker-驱动加载前解锁NVIDIA显卡算力.md)——那篇是从 U 盘启动的 EFI 程序，在驱动加载前改 NVIDIA 显卡固件 / 寄存器层面的算力策略、断电复原；本篇是 OpenCore + 自研 kext，把 AMD 移动端的功耗与风扇从 SMU / EC 层打通。**两者都涉及 NVIDIA 独显、都在 UEFI / EFI 层介入、都强调"可回滚"**，但一个追求一次性解锁，一个追求长期可用。
- **同属"改系统私有配置，让官方不支持的能力出现"**：[GestaltX：给 iOS 改 MobileGestalt（设备配置缓存）的编辑器](GestaltX-给iOS改MobileGestalt设备配置的编辑器.md)——那篇改 iOS 的 `CacheExtra` 能力标志与 Region Code（最被关注的用途是在中国大陆设备上试启 Apple Intelligence）；本篇改的是 macOS 侧的 EC / SMU / OpenCore 配置，让非苹果笔记本多出功耗控制、Wi-Fi、声卡等能力。**两者都自陈"标志置位 ≠ 功能可用"以及改坏设备的风险**，可对照"改缓存标志"与"改硬件寄存器"两种不同深度。
- **同属"让官方不支持的软硬件组合跑起来"**：[GameNative：在安卓上原生跑自己已有的 PC 游戏](GameNative-在安卓上原生跑已有PC游戏的容器式客户端.md)——那篇靠 Wine / Proton + Box64 / FEX 把 Windows 游戏搬进安卓；本篇靠 kext / SSDT / EFI 补丁把 macOS 搬进 AMD 笔记本。**共同点是都得坦白"哪些还不行"**，可对照兼容层与内核扩展这两种不同层级的做法。
- **同一位贡献者的另一个项目**：[Ac-Wiki：大学生的百科全书](Ac-Wiki-大学生的百科全书.md)——`NekoMirra` 是那本百科全书的**头号贡献者**（贡献者榜 92 次），也即本仓库的作者；两篇主题无关，仅记录这层作者关联。

## 参考来源

- 仓库主页与 `README.md`（9,194 B；核验日期 2026-11-24）：https://github.com/NekoMirra/phoenix-hackintosh-toolkit
- `efi/README.md`（5,987 B，含三码置空说明与 28 个 kext 的清单 / 许可归属）· `docs/README.md`（专题索引与"一句话结论"）· `docs/journal/2026-11-03.md`、`2026-11-04.md`、`2026-11-05.md`
- 逐路径核验（2026-11-24）：`docs/` 下七篇专题文；`tools/` 中的 `amd-pmsync.sh` / `amdctl.c` / `ectool.c` / `brightness.c` / `brightness-daemon.sh` / `ntfs4mac-automount.sh`；并确认 `tools/powermode`、`tools/powermode.sh` 与 `LICENSE` / `LICENSE.md` / `LICENSE.txt` 均 **404**
- 元数据（Star / Fork / 关注 / Issue / 贡献者 / 创建与推送时间 / 默认分支 / Release / 文件数）：ungh.cc 镜像与 shields.io，2026-11-24

以上信息核验于 2026-11-24：仓库内容与 Star 数可能变化。**未 clone、未装机、未下载 EFI、未运行任何脚本或工具、未核对任何 kext 二进制**；表内各项"状态"与硬件结论均为 README / 文档自述，本笔记未独立验证，也不对该方案的可用性或合法性作判断。
