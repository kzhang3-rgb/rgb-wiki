# e486-web（Retro486 Pro）：纯 JavaScript 的 Intel 80486DX2 主板与 PC 网页模拟器

> 用无依赖的 ES6 JavaScript 在浏览器里模拟 80486DX2-66、i440FX 主板、ISA/VLB 扩展卡，能启动 SeaBIOS、VGA BIOS 与 FreeDOS 并运行经典 DOS 游戏。它的看点是硬件层次拆得清、可热插拔声卡/显卡/MIDI 卡与可交互主板可视化；ROM 与 DOS 游戏镜像的版权要自己解决。

- 状态：草稿
- 最近核验：2026-12-29（读 `main` 分支 `README.md`、`package.json`、ungh 文件清单（55 项）、Release 与元数据；**未打开演示页、未加载 ROM/磁盘镜像运行**）
- 适用范围：现代浏览器（ES6 JavaScript、无第三方运行依赖）；项目提供静态站点运行方式与单元测试

## 核心结论

- **它是什么**：`jandej/e486-web`（Retro486 Pro）是 100% 浏览器端、零依赖的 **Intel 80486DX2-66 PC、主板与模块化 ISA/VLB 扩展卡模拟器**，用纯 ES6 JavaScript 实现；README 称可不经修改运行 SeaBIOS、VGA BIOS、FreeDOS 1.3 与 Commander Keen 4、Wolfenstein 3D、Duke Nukem II、DOOM 等 DOS 游戏。
- **模拟范围**：CPU 支持 Real Mode、16/32-bit Protected Mode、V86 Mode、32-bit 分页与 512 项 TLB、硬件任务切换、CPUID/BSWAP/CMPXCHG/XADD/INVLPG 与集成 x87 FPU（`js/cpu_486.js`、`js/fpu_487.js`）；主板含双 8259A PIC、8254 PIT、CMOS RTC/NVRAM、8042 PS/2 控制器、A20 门及可视化总线/IRQ/POST 显示。
- **扩展卡**：SVGA/Bochs VBE（多文本/CGA/EGA/VGA 模式、Mode-X、VBE LFB）、EGA/CGA、SoundBlaster 16 + AdLib OPL3（WebAudio）、MPU-401 + 内置 SC-55 风格 GM 合成器；v0.3 增加输入、存储、音频与串口桥接。
- **状态**：ungh **72 Star / 9 Fork / 1 关注**；shields **76 / 9 Fork / 0 open Issue / 2 contributors**；创建 2026-10-21，最后推送 2026-12-08；3 个 Release：v0.1（2026-10-21）、v0.2（11-09）、**v0.3（12-08，pre-release）**，无附件。`package.json` 标 `BSD-3-Clause`，shields 无法识别许可，根目录有 `LICENSE`，使用前以该文件为准。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [jandej/e486-web](https://github.com/jandej/e486-web) |
| GitHub 描述 | Standalone 100% Pure-JavaScript Intel 80486DX2 PC, Motherboard & Modular ISA/VLB Adapter Card Web Emulator |
| 许可 | `package.json` 写 **BSD-3-Clause**；shields 显示不可识别；根目录 `LICENSE` 待直接核对 |
| 主语言 | JavaScript（`.js` 38 个文件；shields 顶层语言 92.4%） |
| 统计（ungh） | **72 Star / 9 Fork / 1 关注**；shields：**76 Star / 9 Fork / 0 open Issue / 2 contributors** |
| 创建 / 更新 / 推送 | **2026-10-21T14:06:31Z / 2026-12-01T02:09:00Z / 2026-12-08T13:46:32Z** |
| 默认分支 / Release | `main`；**3 个 Release**，最新 `v0.3` 为 **pre-release**（2026-12-08），无 Release 附件 |
| 文件清单 | **55 项（ungh 下界）**：`js/`（30）、`tests/`（8）、根目录 5、`docs/`（5）、`css/`（3）、`data/`（3）、`.github/`（1）；另有 `.bin`/`.img` 数据文件 |
| 包信息 | `package.json`：`retro486-web` 0.3.0，`type: module`，description 与 README 一致 |

## 功能与形态

**（一）完整 PC 栈可视化。** 不只是 CPU 指令解释器：含 BIOS ROM 加载、AT/i440FX 芯片组、ISA/VLB 插槽、CRT 显示、存储仓与预置磁盘库、CPU 寄存器与物理内存十六进制检查器；主板视图实时显示地址/数据总线、IRQ 线与七段 POST 码。

**（二）模块化扩展卡与测试台。** 显卡、声卡、MIDI 卡以独立 JS 模块接入，可通过 “Custom ISA/VLB Adapter Card Studio & Test Bench” 调整跳线/IRQ/DMA；v0.3 描述含串口桥、输入、存储、音频与即时存档（v0.2 起）。

**（三）静态运行与离线。** README 给出本地静态 HTTP 服务方式（例如 Python 的 `http.server`）以及自动化单元测试；仓库含 `tests/` 与 `js/` 模块，页面无外部 JS 依赖，容易在本地离线运行（演示页链接仍为 GitHub Pages）。

**（四）资料与致谢。** README 附大量截图链接（CRT 显示器、主板、存储仓、扩展卡工作台、诊断界面），并列出对 BIOS/开源模拟器/文档的 credits；具体 ROM 与系统镜像是否随仓库分发、各自许可，本笔记未逐项核对。

## 使用前需要注意

- **⚠️ ROM 与游戏镜像版权**：SeaBIOS/VGA BIOS/FreeDOS/DOS 游戏镜像各有许可证或版权；仓库能“运行”不代表可以随意分发或下载商业镜像，需自行确认来源与授权。
- **⚠️ 许可信息不一致**：`package.json` 标 BSD-3-Clause，shields 无法识别；使用/再分发前直接读 `LICENSE`，不要只信徽章。
- **⚠️ 模拟器准确性与性能**：README 的兼容性结论主要基于所列经典软件；未覆盖的 DOS 程序、保护模式/mapper、时序敏感软件可能失败；纯 JS 在低端浏览器/移动端的性能未测。
- **⚠️ 浏览器音频/输入权限与体验**：WebAudio 需用户手势解锁，键鼠捕获在 iframe/移动端可能冲突；从不可信页面加载镜像或脚本有风险。
- **⚠️ 未实测**：未打开演示页、未提供 BIOS/硬盘镜像，未运行任何 DOS 游戏或测试用例。

## 什么时候会再看

- 研究纯前端实现 x86/486 PC 模拟器、模块化 ISA/VLB 外设与 WebAudio 合成时。
- 想在浏览器里做复古计算教学、计算机组成原理演示或交互式主板可视化时。
- 需要一个不依赖 Node 运行时、无第三方 JS 库的完整小型模拟器代码样本时。

## 相关笔记

- [返回 GitHub 项目收藏索引](README.md)

## 参考来源

- [jandej/e486-web（GitHub）](https://github.com/jandej/e486-web)
- [项目 README](https://github.com/jandej/e486-web/blob/main/README.md)
- [Live Demo（GitHub Pages）](https://jandej.github.io/e486-web/)
- [ungh.cc 仓库元数据](https://ungh.cc/repos/jandej/e486-web)

> 核验说明：以上基于 2026-12-29 的 README、package.json、Release 与元数据快照；未打开演示页或运行模拟器，兼容性、性能与许可细节均未独立验证。
