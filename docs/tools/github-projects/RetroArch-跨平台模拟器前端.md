# RetroArch：跨平台模拟器前端

> 记录 libretro 生态里这个 **2010 年起、跨 40+ 平台**的模拟器前端（C 语言、菜单驱动、着色器、倒带 / 预运行）；也记下三个使用前要点：**GPL-3.0**、**它本身不带模拟功能、需另配 libretro core**、以及**版本化 Release 自 2025-11 起未再更新（日常构建走 buildbot）**。

- 状态：草稿
- 最近核验：2026-11-24（阅读 `master` 分支 `README.md`、根 `COPYING`（GPLv3 全文 35,147 字节）、文件清单（8,156 项）与顶层结构（`libretro-common/`、`deps/`、`gfx/`、`menu/`、`cores/`、`docs/`、大量 `Makefile.*`、`AGENTS.md`、`CLAUDE.md`）、ungh.cc / shields.io 元数据、Release 列表；**未 clone、未编译、未安装、未运行、未加载任何 core 或 ROM**）
- 适用范围：**跨平台**（README 列出 Android / iOS / macOS / Windows 各代 / Linux / 各 BSD / 游戏机 / 掌机 / 复古系统 等 40+ 平台）；PC 端无硬依赖，建议具备 OpenGL / Vulkan 等图形栈

## 核心结论

**项目自述（事实）**：描述为 `Cross-platform, sophisticated frontend for the libretro API. Licensed GPLv3.` README 一句话——**libretro API 的"参考前端（reference frontend）"**。

**五个最该记住的点：**

1. **它只是"前端"，不是模拟器**：模拟器 / 游戏引擎以 **libretro core**（动态库）形式提供，RetroArch 负责**视频输出、音频输出、输入与应用生命周期**；**"要跑起来必须有一个 libretro core"**（README 明确）。
2. **四种菜单驱动（Menu driver）**：**XMB / RGUI / GLUI / Ozone**；定位是 **gamepad 优先 + 触摸屏 UI**，同时提供**完整的命令行接口**。
3. **强调一些"不常见"的高级特性**：**多通道着色器（multi-pass shader）**、**实时倒带（Braid 风格 rewind）**、**视频录制（FFmpeg）**、**run-ahead 输入延迟消除**，以及方便被各种 launcher 前端集成。
4. **平台覆盖极广**：README 自述已移植到 40+ 平台，从 DOS、Windows NT 3.5 / 95、Blackberry、各 BSD、到 Nintendo / PlayStation / Xbox 全家桶与各类复古掌机。
5. **发行方式特殊**：README 称"**最新二进制托管在 [buildbot](http://buildbot.libretro.com/)**"——即**日常 / 持续构建走 buildbot**，GitHub Release 是**版本化标签发布**。

**我的判断（未经实测）**：这是**老牌、体量大、社区活跃**的项目——**14,689★ / 2,398 fork / 332 关注 / 313 贡献者**、代码仍在活跃推送（`pushedAt` 2026-11-23），C 语言占 ~91%，**8,000+ 文件**。三处需要留意：**① 版本化 Release 明显放缓**——ungh 看到的最新 tag 是 **`v1.22.2`（2025-11-20）**，此后到 2026-11 未见新的版本化发行（**日常版本走 buildbot 持续构建，不等同 GitHub Release**）；**② 开放 Issue 约 2.9k**，属**超大型仓库的常态**，但意味着提问前应先查已有讨论；**③ 授权 GPL-3.0（强 copyleft）**。此外顶层有 **`AGENTS.md` / `CLAUDE.md`**，表明**部分开发借助 AI 编码工具**。所有功能与描述**均照录 README，我未 clone、未编译、未运行**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [libretro/RetroArch](https://github.com/libretro/RetroArch) |
| 描述 | `Cross-platform, sophisticated frontend for the libretro API. Licensed GPLv3.` |
| 官网 / 文档 | <https://www.retroarch.com/>（官网）；<https://docs.libretro.com/>（文档中心）；二进制：<http://buildbot.libretro.com/> |
| 许可证 | **GPL-3.0**（根 `COPYING`，GPLv3 全文 35,147 字节） |
| 主语言 | **C 91.1%**（shields.io `languages/top`，2026-11-24）；文件构成 8,156 项中 `.c` 2,732、`.h` 2,251、`.png` 351、`.py` 331、`.sh` 159、`.json` 144、`.yml` 114 |
| 技术栈 | **C**（含 C++）；libretro API；菜单驱动 **XMB / RGUI / GLUI / Ozone**；图形 **OpenGL 1/2/3 · Direct3D 11 · Vulkan**；着色器 **Cg / GLSL / Slang**；音频多后端（ALSA / PulseAudio / PipeWire / XAudio2 / CoreAudio 等） |
| 关注度 | **14,689 Star / 2,398 Fork / 332 关注**（ungh.cc，2026-11-24）；shields 报 **15k Star / 2.4k Fork** |
| 开放 Issue / 贡献者 | **约 2.9k 开放 Issue**、**313 贡献者**（shields.io，2026-11-24） |
| 维护状态 | **2010-05-27 创建**；`pushedAt` 2026-11-23、`updatedAt` 2026-11-23（ungh）；`last-commit` 徽章 "today" |
| 默认分支 | **`master`**（注意：不是 `main`） |
| 发行版 | **≥30 Release**（达 ungh 30 条上限，属实为下界；**最新 tag `v1.22.2`，2025-11-20**；`v1.22.1` 2025-11-15、`v1.22.0` 2025-11-14、`v1.21.0` 2025-05-01、`v1.20.0` 2025-01-05） |
| 体积 | **8,156 文件**（ungh 文件清单，属下界）。顶层含 `README.md`、`COPYING`、`CHANGES.md`、`CONTRIBUTING.md`、`SECURITY.md`、`AGENTS.md`、`CLAUDE.md`、`Makefile`（+ 数十个 `Makefile.*` 平台变体）、`libretro-common/`、`deps/`、`gfx/`、`menu/`、`cores/`、`docs/`、`tools/` |

## 使用前需要注意

- **⚠️ 它自带 0 个模拟器**：RetroArch 只是前端，**必须另配 libretro core**；**core 与 ROM 的合法来源、许可与使用范围由你负责**——**ROM 版权在不同地区法律地位不同，请自行确认合法性**，本笔记只记项目本身。
- **⚠️ 版本化 Release 与日常构建不是一回事**：README 明示最新二进制在 **buildbot**；GitHub 上**最新版本化 tag 停在 `v1.22.2`（2025-11-20）**，而代码 `pushedAt` 为 2026-11-23。**想用最新功能应走 buildbot / 发行渠道，而非 GitHub Release**（两者差异我未逐项核对）。
- **⚠️ 授权为 GPL-3.0（强 copyleft）**：分发衍生作品须同样以 GPLv3 开源；闭源集成需另做评估。
- **⚠️ 默认分支是 `master`**：与多数仓库的 `main` 不同；阅读源码、对比差异或提交 PR 时**注意分支**（ungh 亦按 `master` 返回文件清单）。
- **⚠️ 超大型仓库 + 高开放 Issue 数**：**约 2.9k 开放 Issue / 8,000+ 文件**，属活跃大项目的常态，但**提问前请先检索历史 Issue 与文档**，避免重复。
- **⚠️ 顶层含 `AGENTS.md` / `CLAUDE.md`**：项目**使用 AI 编码工具辅助开发**（`CLAUDE.md` / `AGENTS.md` 为编码助手约定），阅读源码时需把"AI 生成代码"与"人工设计"分开看。
- **⚠️ 平台极广但"支持列表"≠"现成安装包"**：README 列出的 40+ 平台多为**移植目标**，**具体平台是否有可用构建、spec 要求如何，需按平台文档核实**（我未逐平台核对）。

## 什么时候会再看

- 想找**统一管理多台模拟器 / 复古游戏**的跨平台前端（菜单、着色器、倒带、run-ahead）时
- 想参考"**libertro 前端 / 动态库式 core**"这种"前端与核心分离"的架构与超长平台移植史时
- 想对照其他"模拟 / 复古游戏"项目时（见"相关笔记"）

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [nowen-note](nowen-note-开源自托管的笔记与知识库.md)：同为 **GPL-3.0 项目**——可对照 GPLv3 强 copyleft 在"本地可执行大项目（RetroArch）"与"自托管服务（Nowen Note）"上的应用差异。
- [ra2](ra2-浏览器运行红色警戒2.md)：那是"**把红警 2 搬进浏览器**"的移植玩法，本篇是**通用模拟器前端**——可对照"单作重写 / 移植"与"通用前端 + core"两条路线。
- [ConcordRTS](ConcordRTS-用C++20重写红警2引擎.md)：那是"**用 C++20 重写红警 2 引擎**"，同为"以现代技术复现老游戏运行"的思路，可对照其工程取向。
- **同为"在当下设备上跑另一套系统 / 老游戏"**：[Henge：在 iPhone 和 iPad 上模拟 macOS](Henge-在iPhone和iPad上模拟macOS.md)、[LinuxRunner：在 iPhone 上跑 ARM64 Linux 用户态](LinuxRunner-在iPhone上跑ARM64-Linux用户态.md)——那两篇是在 **iPhone / iPad 上跑 macOS / Linux**（均涉及 iOS 侧载与可选 JIT，本库按敏感类别只记结构），本篇是**通用模拟器前端 + core**；可对照"上新设备跑旧内容"的不同技术路线与各自的合规边界。

## 参考来源

- GitHub 仓库：<https://github.com/libretro/RetroArch>
- README：<https://github.com/libretro/RetroArch/blob/master/README.md>
- Release（最新 tag）：<https://github.com/libretro/RetroArch/releases/tag/v1.22.2>
- 官网 / 文档 / 二进制：<https://www.retroarch.com/> · <https://docs.libretro.com/> · <http://buildbot.libretro.com/>
- 元数据来源：ungh.cc（`repos` / `releases` / `files`）与 shields.io 徽章，均于 2026-11-24 核验
