# Sunshine：自托管的 Moonlight 游戏串流主机

> 记录这个"给 [Moonlight](https://moonlight-stream.org/) 当自托管游戏串流主机"的老牌开源项目；也记下三个使用前要点：**GPL-3.0 许可证**、**需要支持硬件编码的 GPU（NVENC / VAAPI / QuickSync 等）**、以及**它是体量很大、维护活跃、多平台成熟度各异的项目（默认分支为 `master`）**。

- 状态：草稿
- 最近核验：2026-11-24（阅读 `master` 分支 `README.md`、根 `LICENSE`（GPL-3.0 全文）与 `NOTICE`、文件清单（619 项）与顶层文件、ungh.cc / shields.io 元数据、Release 列表；**未下载安装包、未安装、未运行、未做任何串流 / 配对**）
- 适用范围：**主机（Host）端 FreeBSD / Linux / macOS / Windows**；客户端为任意平台的 **Moonlight**；README 列出各平台的最低硬件与系统要求（工作草稿，README 自述"**不要据此购买硬件**"）

## 核心结论

**项目自述（事实）**：描述为 `Self-hosted game stream host for Moonlight.` README 一句话——**"Sunshine is a self-hosted game stream host for Moonlight."**，提供**低延迟、云游戏式的主机端能力**，支持 **AMD / Intel / NVIDIA GPU 的硬件编码**（也支持软件编码），并提供一个 **Web UI** 用于配置与客户端配对。

**五个最该记住的点：**

1. **它是 Moonlight 生态里的"主机端"**：Sunshine 跑在**你要串流的那台电脑 / 服务器**上负责采集与编码，客户端用任意平台的 **Moonlight** 连接播放；**Web UI** 用于配置与配对（可在本机或移动设备上配对）。
2. **硬件编码矩阵很全**：README 用大表列出 **AMF / Media Foundation / NVENC / QuickSync / VAAPI / Video Toolbox / Vulkan Video / Software** 对 AMD / Intel / NVIDIA / Apple 在 FreeBSD / Linux / macOS / Windows 上的支持情况；采集方式也覆盖 DXGI、KMS/DRM、NvFBC、ScreenCaptureKit、Wayland、X11 等。
3. **手柄模拟依赖第三方组件**：README 注明部分手柄（如 Nintendo Switch Pro、Xbox 系列）需要**单独安装并授权的 "Virtual HID Broker"**；Windows 上 Xbox 360 与 DualShock 4 也可用 ViGEmBus。
4. **文档与发布形态完整**：官网 <https://sunshine.lizardbyte.dev/> 提供下载概览，文档托管在 Read the Docs；发布形态含 GitHub Release、**Docker / GHCR**、**Flathub**、**Winget** 等。
5. **项目体量大、维护活跃**：**44k★ / 2.4k Fork / 232 贡献者**，最近一次 `pushedAt` 为 2026-11-23；由 **LizardByte** 组织维护（该组织也维护 Moonlight 的多个相关项目）。

**我的判断（未经实测）**：这是**游戏串流 / 远程游玩**领域里最成熟的开源方案之一——与商业的 NVIDIA GameStream（已停更）/ Steam Remote Play 相比，它以**自托管 + 全平台 + 硬件编码矩阵广**取胜，适合"**把强机器当串流主机、在弱设备 / 电视 / 手机上玩**"的场景。使用时**硬件门槛与网络条件**是主要约束（README 对 4K / HDR 有单独的硬件建议，且强调 Host 与 Client 都要较好网络）；此外部分高级功能（手柄模拟）**依赖需单独授权的第三方组件**。另注意**默认分支是 `master`**（不是 `main`）。所有功能与描述**均照录 README，我未下载、未安装、未运行、未做任何串流**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [SunshineStream/Sunshine](https://github.com/SunshineStream/Sunshine) |
| 描述 | `Self-hosted game stream host for Moonlight.` |
| 官网 / 文档 | <https://sunshine.lizardbyte.dev/> · 文档 <https://docs.lizardbyte.dev/projects/sunshine/> |
| 许可证 | **GPL-3.0**（根 `LICENSE`，GPLv3 全文 35,149 字节；另有 `NOTICE` 文件） |
| 主语言 | **C++ 77.8%**（shields.io `languages/top`，2026-11-24）；文件构成 619 项中 `.cpp` 146、`.h` 90、`.cmake` 50、`.json` 47、`.vue` 37、`.hlsl` 34 |
| 技术栈 | **C++ + CMake**（`CMakeLists.txt`）；Web UI 含 **Vue** 前端；跨平台采集 / 编码（NVENC、VAAPI、QuickSync、AMF、Video Toolbox、Vulkan Video 等）；发布含 Docker / GHCR / Flathub / Winget |
| 关注度 | **43,801 Star / 2,434 Fork / 159 关注**（ungh.cc，2026-11-24）；shields 报 44k Star / 2.4k Fork |
| 开放 Issue / 贡献者 | **109 开放 Issue**、**232 贡献者**（shields.io，2026-11-24） |
| 维护状态 | **2021-12-15 创建**；`pushedAt` / `updatedAt` 2026-11-23（ungh）；`last-commit` 徽章 "yesterday" |
| 默认分支 | **`master`**（注意：不是 `main`） |
| 发行版 | **≥30 Release**（ungh 上限，属下界；最新 **`v2026.1123.40502`**，2026-11-23；`v2026.1122.180652` 2026-11-22 …；tag 形如日期 + 时间 + 序号） |
| 体积 | **619 文件**（ungh 文件清单，属下界）。顶层含 `README.md` / `LICENSE` / `NOTICE` / `CMakeLists.txt` / `AGENTS.md` / `DOCKER_README.md` / `package.json` / `pyproject.toml` / `sunshine.svg` |

## 使用前需要注意

- **⚠️ 硬件门槛不低**：README 的最低 / 4K / HDR 建议表要求**支持硬件编码的 GPU**（如 NVENC / VAAPI / QuickSync / AMCE 等）、较新的 CPU 与系统版本；**软件编码可用但性能与画质受限**。README 自述这些表"**尚在工作、不要据此购买硬件**"。
- **⚠️ 网络是体验瓶颈**：README 建议 Host 与 Client 都使用 **5GHz / 802.11ac 或更快的网络**（4K / HDR 建议有线 CAT5e 以上）；延迟与画质对网络质量高度敏感。
- **⚠️ 部分手柄模拟依赖第三方授权组件**：如 Xbox 系列、Switch Pro 等需**单独安装并授权的 "Virtual HID Broker"**；这些组件**不在本项目授权范围内**，使用前需自行了解其许可与来源。
- **⚠️ 授权为 GPL-3.0（强 copyleft）**：分发衍生作品须同样以 GPLv3 开源，闭源商用需另做评估；`NOTICE` 与第三方组件许可需一并留意。
- **⚠️ 默认分支是 `master`**：阅读源码、对比差异或提 PR 时**注意分支**（ungh 也按 `master` 返回文件清单）。
- **⚠️ 安全面较大、需自行加固**：串流主机开放了采集 / 编码 / 配对 / Web UI 等能力，**暴露到公网前应自行评估访问控制与网络边界**；**具体安全配置我未实测**。
- **⚠️ 仓库含 `AGENTS.md` 且多平台成熟度不一**：项目含 AI 编码约定文件；不同 OS 的功能支持程度差异较大（见 README 的兼容性表），升级前先确认目标平台能力。

## 什么时候会再看

- 想**把自己的 PC 当串流主机**，在弱设备 / 电视 / 手机上玩 PC 游戏（Moonlight 客户端）时
- 想参考"**跨平台屏幕采集 + 硬件编码矩阵 + Web 配对 UI**"的工程做法时
- 想对照其他"游戏串流 / 远程桌面 / 云游戏"类项目时（见"相关笔记"）

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [konode](konode-把浏览器书签同步到自己存储的扩展.md)：两者都体现"**自托管 / 数据自己掌控**"的思路——Sunshine 自托管串流主机、konode 把浏览器数据同步到**你自己的存储**，可对照"**把服务跑在自己机器上**"的不同落地形态。
- [crossdesk](crossdesk-轻量跨平台远程桌面与MCP远控服务端.md)：同为"**跨平台的远程访问 / 屏幕串流**"方向（那边偏远程桌面与 MCP 远控），可对照**游戏串流**与**通用远程桌面**的目标差异。
- [GameNative](GameNative-在安卓上原生跑已有PC游戏的容器式客户端.md)：同为"**在非 PC 设备上玩 PC 游戏**"的思路（那边是在安卓本地跑游戏，这边是把画面串到客户端），可对照两条技术路径。
- **同为"Moonlight 游戏串流主机"，一个是上游、一个是 AI 增强 fork**：[Vibepollo](Vibepollo-AI增强的Sunshine串流主机fork.md)——Vibepollo 是 Apollo/Sunshine 的 **AI 增强分支**（虚拟显示自动化、VRR 捕获、PyroWave 编解码、自带虚拟手柄驱动等），README 明示"代码约 99% 由 AI 生成"并长篇讨论技术债；可对照"**上游主干**"与"**AI 重写分支**"在维护模型与合并可能性上的差别。

## 参考来源

- GitHub 仓库：<https://github.com/SunshineStream/Sunshine>
- 官网：<https://sunshine.lizardbyte.dev/>
- 文档：<https://docs.lizardbyte.dev/projects/sunshine/latest/>
- 发布页：<https://github.com/SunshineStream/Sunshine/releases/latest>
- 元数据来源：ungh.cc（`repos` / `releases` / `files`）与 shields.io 徽章，均于 2026-11-24 核验
