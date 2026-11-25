# Vibepollo：AI 增强的 Sunshine / Apollo 串流主机 fork（约 99% 由 AI 生成）

> 记录一个基于 Apollo / Sunshine 的串流主机 fork：C++ 为主、GPL-3.0，主打显示设置自动化、自带虚拟显示与虚拟手柄驱动、PyroWave 小波编解码等；**README 明示"代码约 99% 由 AI 生成"**并长篇论述由此带来的技术债，这一点是它最值得记的地方。

- 状态：草稿
- 最近核验：2026-11-24（阅读默认分支 `master` 上的 `README.md` 全文与文件清单、`LICENSE` / `NOTICE`、Release 列表，用 ungh.cc 与 shields.io 取元数据；**未 clone、未构建、未运行、未串流、未安装任何驱动**）
- 适用范围：**Windows 为主**，**Linux 为 beta**（Arch / CachyOS、Linux 6.16+、DKMS 内核驱动）；需搭配兼容的 Moonlight 客户端

## 核心结论

**事实：它是 Apollo / Sunshine 串流主机的"AI 增强 fork"。** 技术栈以 **C++** 为主，许可 **GPL-3.0**，平台为 **Windows + Linux（beta，Arch / CachyOS，Linux 6.16+，DKMS 内核驱动）**。定位是在 Apollo / Sunshine 基础上做增强。

**事实：卖点集中在"把串流主机的痛点自动化 + 自带驱动"。** README 列出的能力包括：**显示设置自动化**（含 Windows 11 24H2 虚拟屏恢复）、**WGC 服务模式**、**原生虚拟显示器驱动**（捆绑驱动 + SudoVDA 回退）、Remote Monitor / Remote Input、**VRR 捕获**（需 Nonary 的 `moonlight-qt` fork）、**PyroWave GPU 小波编解码**（需有线 LAN）、**自带免费虚拟手柄驱动**（不依赖 ViGEmBus）、Playnite / Steam / Lutris 库同步、RTSS / NVIDIA 控制面板集成、帧生成捕获修复、Lossless Scaling / NVIDIA Smooth Motion、API Token 精细化、会话式认证。

**事实：README 明示"代码约 99% 由 AI 生成"，并长篇讨论其技术债。** 自述生成模型为 **GPT-6.1**、偶尔 **Claude Opus 5.5**；并说明由此带来的维护问题与**与上游合并可能性低**。Windows 构建签名由 **SignPath.io / SignPath Foundation** 免费提供。

**判断：它的阅读价值不在功能，而在两处"少见的诚实"。** ① **主动声明"约 99% 由 AI 生成"**，并解释技术债与上游关系——这类自我披露在同类项目中罕见，值得作为"AI 生成项目的风险交代"样本；② 它把一堆**驱动级能力（虚拟显示器 / 虚拟手柄 / DKMS 内核模块）**打包进串流主机，说明这类工具的**权限与兼容面很大**。需要额外记住：**它依赖第三方签名（SignPath）而非平台自身签名链**，且 **PyroWave / VRR 等卖点有硬性前置条件（有线 LAN、特定客户端 fork）**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [Nonary/Vibepollo](https://github.com/Nonary/Vibepollo) |
| 许可证 | **GPL-3.0**（根目录 `LICENSE`，另有 `NOTICE`） |
| 主语言 | shields.io 报 **C++ 56.1%** |
| 关注度 | **1,507 Star / 130 Fork / 9 关注**（ungh.cc）与 **约 1.7k Star / 约 155 Fork**（shields.io）；**85 个开放 Issue / 179 位贡献者**（2026-11-24；两源 Star / Fork 不一致，分别记录） |
| 维护状态 | **2025-08-22 创建**；`pushedAt` **2026-11-03**；**默认分支 `master`**（注意不是 `main`） |
| 发行版 | ungh 返回 **30 条 Release**（**已达上界，实际可能更多，按下界看待**）；最新 **`2.0.6`**（2026-11-03） |
| 仓库文件 | `master` **2,751 项**（ungh.cc 文件清单，**可能不完整，仅作下界**）；根目录含 `apollo.icns` / `.ico` / `.png` / `.svg`、`sunshine_state.json`、`CMakeLists.txt` |
| 代码来源 | README 明示**约 99% 由 AI 生成**（GPT-6.1，偶尔 Claude Opus 5.5）；Windows 签名由 SignPath.io / SignPath Foundation 提供 |

## 功能与形态

- **平台**：Windows（主）；Linux beta（Arch / CachyOS，Linux 6.16+，DKMS 内核驱动）。
- **显示与捕获**：显示设置自动化（Win11 24H2 虚拟屏恢复）、WGC 服务模式、原生虚拟显示器驱动（捆绑 + SudoVDA 回退）、**VRR 捕获**（需特定 `moonlight-qt` fork）、帧生成捕获修复。
- **输入与外设**：Remote Monitor / Remote Input、**自带免费虚拟手柄驱动**（不依赖 ViGEmBus）、Lossless Scaling / NVIDIA Smooth Motion。
- **编解码**：**PyroWave GPU 小波编解码**（需有线 LAN）。
- **集成**：Playnite / Steam / Lutris 库同步、RTSS / NVIDIA 控制面板集成、API Token 精细化、会话式认证。
- **签名**：Windows 构建由 SignPath.io / SignPath Foundation 免费签名。

## 使用前需要注意

- **⚠️ 代码约 99% 由 AI 生成（README 自述）**：作者本人长篇讨论了由此带来的技术债，并说明**与上游合并可能性低**。**是否接受这种来源的项目，需自行判断**。
- **⚠️ 驱动级能力 = 大权限与兼容面**：捆绑**虚拟显示器驱动**、**虚拟手柄驱动**，Linux 侧需 **DKMS 内核模块**；安装与卸载都涉及系统驱动层。
- **⚠️ 部分卖点有硬性前置条件**：**PyroWave 需有线 LAN**；**VRR 捕获需 Nonary 的 `moonlight-qt` fork**（客户端也须换）。
- **⚠️ 签名走第三方**：Windows 构建由 **SignPath Foundation** 签名，**非平台自身签名链**。
- **⚠️ 默认分支为 `master`**：与常见 `main` 不同，脚本 / 文档需注意。
- **⚠️ 关注度两源不一致**：ungh 报 1,507★ / 130🍴，shields 报约 1.7k★ / 约 155🍴，**本笔记分别记录**。
- **⚠️ GPL-3.0 强 copyleft**：二次分发与衍生需遵循 GPL-3.0（含 `NOTICE`）。
- **本笔记未做任何实测**：未 clone、未构建、未运行、未串流、未安装任何驱动；所有功能描述均取自 README 与第三方元数据，**未独立验证**。

## 什么时候会再看

- 想参考"**AI 生成占主导的项目如何在 README 里如实交代来源、技术债与上游关系**"时（这是本篇最值得记的点）。
- 想参考"**串流主机如何把显示 / 输入 / 编解码的痛点自动化**"（虚拟显示器、虚拟手柄、VRR、小波编解码）时。
- 想参考"**签名走第三方免费方案（SignPath Foundation）**"的发行做法时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同为串流主机 / 客户端方向**：[Sunshine：自托管的 Moonlight 游戏串流主机](Sunshine-自托管的Moonlight游戏串流主机.md)——那是**上游**（Sunshine）；本篇是其 fork（Apollo / Sunshine 的 AI 增强分支）。可对照"上游"与"AI 增强 fork"在功能与来源披露上的差异；另可对照 [GameNative：在安卓上原生跑已有 PC 游戏的容器式客户端](GameNative-在安卓上原生跑已有PC游戏的容器式客户端.md)、[DroidDeck：把 SteamOS 体验搬到安卓](DroidDeck-把SteamOS体验搬到安卓.md)。
- **同为"远程 / 串流"取向，形态不同**：[crossdesk：轻量跨平台远程桌面与 MCP 远控服务端](crossdesk-轻量跨平台远程桌面与MCP远控服务端.md)——可对照"游戏串流"与"远程桌面"两条路线。

## 参考来源

- 仓库主页与 `README.md`（`master` 分支，核验日期 2026-11-24）：https://github.com/Nonary/Vibepollo
- 许可：根目录 `LICENSE`（GPL-3.0）与 `NOTICE`
- 元数据（Star / Fork / 关注 / Issue / 贡献者 / 创建与推送时间 / 默认分支 / Release 列表 / 文件清单）：ungh.cc 的 `repos` / `releases` / `files` 接口与 shields.io 徽章，均于 2026-11-24 核验

以上信息核验于 2026-11-24：仓库内容、Star 数与 Release 列表可能变化。**未 clone、未构建、未运行、未串流、未安装任何驱动**；文中所有功能描述与"约 99% AI 生成"等声明均为 README 与第三方元数据自述，本笔记未独立验证。
