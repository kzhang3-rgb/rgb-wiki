# rtx4060-laptop-tensor-unlock：在 Windows 引导前解锁 RTX 4060 Laptop 的张量算力

> 一篇"把显卡解锁类研究落到**一个具体型号**"的工程记录：在 Windows 引导之前跑一个 UEFI 程序，解除 RTX 4060 Laptop（`10de:28a0`，AD107）上 **FP16/BF16 的 FP32-累加半速限制**。它的价值不在"解锁"本身（机制来自上游），而在**一个新型号的完整移植过程 + 一份可复核的实测数据 + 明确的回滚与失败处置**。

- 状态：草稿
- 最近核验：2026-11-24（阅读 `main` 分支 `README.md` 全文、`LICENSE`、文件清单（156 项）与 ungh / shields 元数据；**未 clone、未编译、未刷入任何 UEFI 镜像、未在真机运行、未验证任何 TFLOPS 数字、未审计源码**）
- 适用范围：Windows 11 + UEFI 引导、**Secure Boot 关闭**、机器上**恰好一张** `10de:28a0`；构建需 **Python 3 + zig 0.14.1**。**单机、单 VBIOS、单厂商验证**

## 核心结论

**1. 一句话定位（README 自述）**：把上游的 `MarvinFS/rtx4090-uefi`（机制源头可追到 `JustAResearcher/gpu-unlock-ada` 与 `Zagitta/gpu-unlock`）**移植到 RTX 4060 Laptop（AD107）**，在 Windows 引导前用 UEFI 程序打开被固件限制的**张量累加路径**。作者强调三点：**不刷写 VBIOS、不替换 NVIDIA 驱动、不修改 Windows 系统文件**。

**2. 问题与机制（README 自述）**：消费级 Ada 卡的 **FP32-累加张量路径被固件限到 FP16-累加速率的一半**。这条限制由**速度选择器 `SS0`/`SS1` 与四个 PLM 权限寄存器**共同决定，而**只有 NVIDIA 自己的签名固件链**能改写它们——所以程序必须在系统起跑之前、用 NVIDIA 的签名组件（GSP Falcon / FWSEC / SEC2 上的 AD102 家族 Booter）把权限打开，再写选择器并回读确认。

**3. 一个关键性质：这是易失的、可回滚的**。选择器是易失寄存器，**完全断电后回到原值**，因此每次冷启动都要重跑一次。README 明确"这不是永久修改硬件，也无法改到永久——那要改写卡上签名的固件"。

**4. 作者给出的实测（自述，本笔记未复现）**：测试机是 **MECHREVO 翼龙 15 Pro GM5HG0A + RTX 4060 Laptop 8 GB（24 SM）**，Windows 11、驱动 610.62、torch 2.12.0+cu130、**8192³ GEMM、20 次取中位数**：

| 模式 | stock | 解锁 | 解锁 + 关 Whisper Mode |
| --- | ---: | ---: | ---: |
| FP16 → FP32 累加 | 10.78 | 24.27 | **49.74** |
| BF16 → FP32 累加 | 11.20 | 22.95 | **49.51** |
| TF32 | 7.37 | 10.45 | **23.71** |
| **FP32 SIMT（对照组）** | 4.65 | 3.73 | 7.03 |
| SM 中位频率 | — | 1215 MHz | 2370–2535 MHz |

**对照组设计是这份数据里最值得记的一点**：FP32 SIMT 不受该限制，它的"每 MHz 速率"在三种状态下基本一致（0.0031–0.0032 TF/MHz），作者据此说明提升来自**被解锁的累加路径与频率**，而不是功耗假象。

**5. 瓶颈已经不是解锁，而是散热**（README 自述）：30 秒满载诊断显示温度中位 **83 ℃**、最高 86 ℃，**82% 的采样命中软件温控降频**（`SwThermal 886/1080`）。作者由此把"已知限制"写成"散热是当前瓶颈"。

**个人判断（未验证）**：这类项目的可用性**高度绑定"具体型号 + 具体 VBIOS"**。作者自己把这一点写在最前面——**单机、单 VBIOS（`95.07.40.40.32`）、单厂商验证；其他 AD107 板卡需自行确认准入日志全过**。所以它的正确读法是"**一份针对该型号的可复核移植记录**"，而不是"一个能通用解锁的工具"。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [NekoMirra/rtx4060-laptop-tensor-unlock](https://github.com/NekoMirra/rtx4060-laptop-tensor-unlock) |
| 描述（GitHub） | `RTX 4060 Laptop (10de:28a0) Windows UEFI 预启动张量速率解锁：FP16/BF16 FP32-累加 10.78 -> 49.74 TFLOPS，不刷 VBIOS、不换驱动` |
| 许可证 | **GPL-2.0-only**（根 `LICENSE` 18,092 B = GPLv2 全文；README "许可与来源"段自述"与上游一致"，并保留上游多个 `LICENSE-*` / `THIRD_PARTY_NOTICES.md` / `provenance.json`） |
| 主语言 | **C（shields 顶层 77.0%）**；另有 Python 构建脚本（`build.py` / `benchmark.py` / `scripts/`）与 PowerShell 安装器 |
| 关注度 | **21 Star / 4 Fork / 0 关注；0 开放 Issue**（ungh.cc + shields.io 一致，2026-11-24）；**贡献者 2 人** |
| 创建 / 最近推送 | **2026-10-26 创建**；`updatedAt` **2026-11-22**、`pushedAt` **2026-11-05** |
| 默认分支 / Release | `main`；**0 Release** |
| 体积 | **156 个文件**（ungh.cc；`vendor/` 58 · `compat/` 14 · `package/` 13 · `tests/` 12 · `assets/` 6 · `firmware/` 6 · `scripts/` 5 · `prebuilt/` 4 · `tools/` 2），顶层另有大量 `.c/.h`（`app.c` / `port.c` / `checks.c` / `runtime.c` / `release.c` 等） |
| 硬件基准 | MECHREVO 翼龙 15 Pro GM5HG0A · RTX 4060 Laptop 8 GB（24 SM，AD107，`10de:28a0`）· Windows 11 · 驱动 610.62 · torch 2.12.0+cu130 |

## 它做了什么（README 自述的结构）

- **四个 EFI 镜像**（`prebuilt/` 有预构建产物，也可自己 build）：`UNLOCK4090.EFI`（倒计时后自动解锁）、`UNLOCK4090M.EFI`（按 U 解锁）、`DRYRUN4090.EFI`（**全部写门关闭**，只跑准入预检）、`RELTEST4090.EFI`（只做显示释放与重连，不写 GPU）。作者用"**一组越来越激进的镜像**"来分层验证，而不是一把梭。
- **两种使用方式**：装成固件启动项（"重启后先跑解锁条目，倒计时内按 Esc 可选进不解锁的 Windows"），或**U 盘方式**（只写 U 盘，`磁盘管理`/BCD/`BootOrder`/内置 ESP 都不改）——U 盘方式同样分 `dryrun` / `reltest` / `unlockm` 三档。
- **准入判据写在日志里**：第一轮应看到 `PCI scan: 10de:28a0 functions found=1`、`FLR_capable=1`、`FWSEC from this card's VBIOS: ...`、`release preflight: status=0`；其中"能解析本卡 VBIOS"是事务能否进行的前提。
- **失败处置只有一条**：出现 `STOPPED. Power OFF with the power button.` 就**长按电源断电，不要软重启**；日志已在 U 盘上。
- **安装器还顺手处理了工程细节**：读回校验资产 SHA-256、把 Windows Boot Manager 保留在第二位作为回退、**关闭快速启动**（`HiberbootEnabled=0`，原值存档、卸载时还原）、导入新分区盘符。
- **固件资产**：`assets/` 带 5 个 NVIDIA 签名固件（含 80.4 MB 的 `gsp_ga10x.bin`），README 给出各自 SHA-256 与来源；作者说明这些是"按 NVIDIA 自己的许可原样附带"，**上游项目不分发这些文件**，且 `scripts/make_assets.py` 能从 NVIDIA 官方输入重新生成。**若不使用预构建资产，需自行生成（需 `zstd` 在 PATH 中）。**

## 使用前需要注意

- **⚠️ 这是"改硬件运行状态"的操作，不是零风险**：程序在固件层写 GPU 寄存器；README 自陈可能出现**黑屏或进不去 Windows**，并给出"长按电源断电 → 在固件启动菜单选 Windows Boot Manager"的恢复路径。**改坏与否取决于型号/固件匹配，作者只在一台机器上验证过。**
- **⚠️ 强前置条件**：**Secure Boot 必须关闭**（EFI 未签名）；**BitLocker 需先挂起**（README 给了 `Suspend-BitLocker -RebootCount 3`）；需要约 **85 MB FAT32 空间**；`gsp_ga10x.bin` 单文件 80.4 MB，**FAT32 单文件上限 4 GB** 刚好够。
- **⚠️ 每次冷启动都要重跑**：选择器易失；且**该机固件不支持 S3**（只有 S0 modern standby），休眠唤醒、驱动更新、`devcon restart` 之后都要重启重新解锁。**开了快速启动时"关机"= 会话休眠**，卡可能以 stock 状态启动。
- **⚠️ 别把数字当普遍结论**：`10.78 → 49.74 TFLOPS` 是**作者单机、单场景（8192³ GEMM）、Whisper Mode 关闭**下的中位数；换机器、换功耗策略、换散热都会变。**引用时务必带上测试条件。**
- **⚠️ 数据未独立复现**：上表、日志片段、`temperature/throttle` 采样均为 README 自述；本笔记**未真机运行**，也未审计代码是否如描述那样工作。
- **⚠️ 固件资产的许可**：`assets/` 是 NVIDIA 签名固件，按其自身许可附带（`assets/NVIDIA-LICENSE`）；转发/分发前需自行确认。
- **本笔记未做任何实测**：未 clone、未构建、未写入任何 EFI 或 U 盘。

## 什么时候会再看

- 需要**把"上游通用解锁机制移植到某个具体 GPU 型号"**时——本仓库的"相对上游的改动"表把 `port.h` / `vendor/prep_*.h` / `vendor/unlock_*.c` / `app.c` / `release.c` / 安装脚本 / 测试夹具要改哪几处列得很清楚，是一份现成的**移植清单**。
- 需要参考**"高风险系统改动如何做分级验证与回滚"**时：`DRYRUN` / `RELTEST` / `UNLOCK` 三档镜像、准入日志、失败只允许断电、安装器记录原值——这套写法可以直接照搬到别的固件/EFI 类项目。
- 想理解 **Ada 消费卡的 FP16/BF16 FP32-累加为什么是半速**、以及选择器/PLM 权限寄存器在其中扮演什么角色时（细节见 README 与上游）。
- 手上有**同一台翼龙 15 Pro（GM5HG0A）**、想知道这台机器上 RTX 4060 Laptop 能到什么程度时（**同型号才具参考价值**）。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同一套方法、不同型号**：[nv-uefi-unlocker：驱动加载前解锁 NVIDIA 显卡算力](nv-uefi-unlocker-驱动加载前解锁NVIDIA显卡算力.md)——那篇讲的是"在驱动加载前从 U 盘 EFI 解锁 NVIDIA 显卡算力"的通用工具与原理，本篇是它的一种**具体型号落地（RTX 4060 Laptop / AD107）**，并额外补上了"移植要改哪几处 + 单机实测表 + 失败处置"。两篇合起来正好是"机制"与"落到一台机器"。
- **同一位作者、同一台机器**：[phoenix-hackintosh-toolkit：机械革命翼龙 15 Pro 的黑苹果调优笔记](phoenix-hackintosh-toolkit-机械革命翼龙15pro的黑苹果调优笔记.md)——两篇都是作者 **NekoMirra** 围绕**同一台 MECHREVO 翼龙 15 Pro** 的记录，且都以"**逐项标明已测/无解/可回滚**"的方式写硬件级改动；不同的是那篇是在同一台机器上装黑苹果（RTX 4060 独显未被驱动），本篇是在 Windows 侧解锁这块独显的张量算力。

## 参考来源

- 仓库主页与 `README.md`（核验日期 2026-11-24）：https://github.com/NekoMirra/rtx4060-laptop-tensor-unlock
- 上游（README 列出）：`MarvinFS/rtx4090-uefi`（直接基线）· `JustAResearcher/gpu-unlock-ada`（Ada 资产、Booter 与四 PLM payload）· `Zagitta/gpu-unlock`（机制最初实现）· `impacifist/Windows-GPU-UNLOCK`（UEFI 策略参考）· `Q1y1ng/gpu-unlock-win`（笔记本 dGPU 直连拓扑实测参考）
- 许可与来源文件（仓库内）：`LICENSE`（GPL-2.0）· `LICENSE-gpu-unlock-ada` · `THIRD_PARTY_NOTICES.md` · `UPSTREAM-WINDOWS-NOTICES.md` · `NVIDIA-FILES.md` · `provenance.json` · `assets/NVIDIA-LICENSE`
- 元数据（Star / Fork / 关注 / Issue / 贡献者 / 创建与推送时间 / 默认分支 / 语言占比）：ungh.cc 镜像与 shields.io 徽章，2026-11-24

以上信息核验于 2026-11-24：仓库内容与 Star 数可能变化。**未 clone、未编译、未刷入任何 UEFI 镜像、未在真机运行、未复现任何 TFLOPS 数字、未审计源码**；文中所有性能数字、日志片段与温控采样均为 README 自述，本笔记未独立验证。
