# pal98-hd：《仙剑奇侠传 98 柔情版》的 SDLPAL 高清重制分支

> jhaizhou-ops 对开源重实现 SDLPAL 的分支，加入 HD 资源包 `.pal98pak`、高清美术/着色器与 macOS `Pal98HD` 目录等 2D 高清化改动；GPL-3.0、约 288★、937 文件、0 Release。仓库不含原版游戏数据或现成 HD 资源包，需自备合法游戏素材与 `.pal98pak`，16 open Issue，分支较新。

- 状态：草稿
- 最近核验：2026-12-29（读 `main` 分支 `README.md`（根 14 字符，仅指向 `docs/README.md`）与 `docs/README.md`（6,291 字符）、ungh 文件清单（937 项）、元数据；**未 clone、未编译、未下载/安装游戏或 HD 资源包、未运行/截图**）
- 适用范围：SDLPAL 跨平台重实现（Windows Desktop/UWP、Linux、macOS 13+、Android、iOS 等），本分支 macOS 要求 macOS 13+、Apple Silicon/Intel，HD 资源部分 Windows x64 需额外构建依赖；需自备原版游戏数据（及 HD 包）

## 核心结论

- **它是什么**：`jhaizhou-ops/pal98-hd` 自述“仙剑奇侠传 98 柔情版高清重制（SDLPAL 分支）”。它基于经典中文 RPG《仙剑奇侠传》（PAL）的 SDL 跨平台重实现 **SDLPAL**，原始 SDLPAL 由 Wei Mingzhi 创建、SDLPAL 开发团队维护；本仓库是带高清化改动的分支，不是从零新引擎。
- **高清化特征（docs/README 及文件结构）**：文档称 Windows 有 HD 资源包（`.pal98pak`，x64 only），构建 HD 支持需先跑 `win32\build_deps.ps1`（VS2022+、nasm、pip 的 meson/ninja），否则无 HD 支持；macOS 首次启动要求选择/拖入 `.pal98pak`，游戏文件、高清美术与存档分别放 `~/Library/Application Support/Pal98HD` 下 `game/`、`hd2d/`、`save/`；仓库含 `pal98hd/` 90 项、`shaders/` 24 项、`winrt/` 84、`android/` 48、`ios/` 24、`macos/` 18、`win32/` 14，以及 libopusfile/liboggvorbis/libmad/adplug/timidity 等音频依赖。
- **热度与工程**：ungh **218 Star / 28 Fork / 0 关注**；shields **288 Star / 47 Fork / 16 open Issue / `contributors=invalid` / GPL-3.0 / 顶层语言 94.7% / last_commit=last wednesday / `created=invalid`**（两源 Star/Fork 不一致，分别记录）；ungh 创建 **2026-12-12**，2026-12-15 最后推送、2026-12-20 元数据更新；**937 项文件（ungh 下界）**（`.h` 281、`.c` 279、`.py` 78、`.png` 67、`.cpp` 28、无扩展名 25、`.md` 13、`.xml` 13），`libopusfile/` 282、根 111、`pal98hd/` 90、`winrt/` 84、`liboggvorbis/` 72、`android/` 48、`adplug/` 39、`libmad/` 30、`timidity/` 25、`ios/` 24、`shaders/` 24、`macos/` 18、`win32/` 14、`.github/` 11；**0 Release**；有 `LICENSE`；无根 manifest。
- **文档来源需注意**：根 `README.md` 只有 “docs/README.md” 指针；`docs/README.md` 主要仍是 SDLPAL 上游说明（含 SDLPAL 团队版权、Gitee 镜像、各平台构建、配置、FAQ），本分支新增的 HD 构建/资源说明混在其中；未见独立详细的中文本分支改动说明，Star/Fork 与贡献者/创建时间 shields 解析异常。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [jhaizhou-ops/pal98-hd](https://github.com/jhaizhou-ops/pal98-hd) |
| GitHub 描述 | 仙剑奇侠传98柔情版高清重制（SDLPAL 分支） |
| 许可 | **GPL-3.0**（根 `LICENSE`、shields 一致；docs/README 声明 SDLPAL 为 GPLv3，Copyright 2009–2011 Wei Mingzhi、2011–2026 SDLPAL 开发团队） |
| 主语言 | C/C++（`.c` 279、`.h` 281、`.cpp` 28；shields 顶层语言 94.7%），辅以 Python 构建脚本、GLSL 着色器与多平台工程 |
| 统计（ungh） | **218 Star / 28 Fork / 0 关注**；shields：**288 Star / 47 Fork / 16 open Issue / contributors=invalid / last_commit=last wednesday** |
| 创建 / 更新 / 推送 | ungh：**2026-12-12T04:49:10Z / 2026-12-20T13:08:00Z / 2026-12-15T19:53:40Z**（shields 的 created=invalid 与两源 Star/Fork 差异按原样记录） |
| 默认分支 / Release | `main`；**0 Release** |
| 文件清单 | **937 项（ungh 下界）**：`libopusfile/`（282）、根 111、`pal98hd/`（90）、`winrt/`（84）、`liboggvorbis/`（72）、`android/`（48）、`adplug/`（39）、`libmad/`（30）、`timidity/`（25）、`ios/`（24）、`shaders/`（24）、`macos/`（18）、`win32/`（14）、`.github/`（11）；`.png` 67、`.py` 78 |
| 文档/清单 | 根 `README.md` 仅 14 字符指向 `docs/README.md`；`docs/README.md` 6,291 字符；根 `LICENSE`；无根 manifest；`win32/build_deps.ps1`（HD 依赖，文档提及）；`pal98hd/`、`shaders/`、各平台目录；`.github/` 11 项 |

## 功能与形态

**（一）SDLPAL 多平台重实现。** 原始 SDLPAL 用 SDL 重实现《仙剑奇侠传》，支持 Windows Desktop/UWP、GNU/Linux、macOS、Android、iOS，历史还含 Windows Phone/Mobile、3DS/Wii/PSP 等（部分可能不再维护）；支持多版本原版游戏配置（`sdlpal.cfg`）、MIDI（Windows/Android/iOS/macOS 正式支持，Linux 需 timidity，其他平台不支持）、图形启动器（FLTK，可 `PAL_NO_LAUNCH_UI` 关闭）。

**（二）本分支的高清重制。** `pal98hd/` 90 项 + `shaders/` 24 项显示 HD 渲染/资源加载/着色器改动；Windows HD 资源包 `.pal98pak` 仅 x64（构建需 VS2022+、nasm、meson/ninja）；macOS App 首次启动选 `.pal98pak`，游戏/高清美术/存档在 `Pal98HD` 三大子目录；Linux/Android/iOS 的 HD 支持程度文档未明确，Android/iOS 工程仍存在但可能只跑基础 SDLPAL。

**（三）音视频与资源依赖。** `libopusfile/`、`liboggvorbis/`、`libmad/`、`adplug/`、`timidity/` 等第三方音频/解码库入库/子模块式存在（体量占 400+ 文件），可能支持增强 BGM/语音；文档列 SDL/SDL_mixer、libmad、libogg/vorbis、libopus/opusfile、FLTK、TinySoundFont、AdPlug/OPL、FFmpeg、stb 等依赖。

**（四）构建/发布。** 无 Release 资产；构建各平台（Windows Visual Studio/MinGW、Linux make、macOS Xcode、iOS CocoaPods、Android Studio）；`.github/` 11 项可能含 CI；`docs/README.md` 偏上游通用说明，HD 资源包 `.pal98pak` 来源、大小、获取方式、校验与本分支相对上游的 commit diff 未在已读文档说明，需自行核对。

## 使用前需要注意

- **⚠️ 不含原版游戏数据，版权归软星/大宇等**：docs/README 明确本项目**不包含原版游戏任何代码/数据**，游戏素材为 **SoftStar Inc.** 专有版权；要运行须自备合法《仙剑奇侠传 98 柔情版》数据（文档建议 Steam 购买）；本机若没有正版素材、或从第三方下载“整合包/HD 包”，有版权与恶意软件风险。
- **⚠️ HD 资源包 `.pal98pak` 的来源/许可未明**：macOS 首启要求 `.pal98pak`，Windows HD 也需对应资源；仓库 0 Release、未说明 HD 包是否随源码构建、是否含同人美术/重制素材、由谁授权、是否可再分发；同人高清素材可能涉及原画师/版权方权利，需确认来源与许可后再使用。
- **⚠️ 极新分叉且维护面窄**：ungh 创建 2026-12-12、最后推送 12-15，仅 3 天改动；shields 报 16 open Issue，contributors/created 解析无效，ungh 与 shields 的 Star/Fork 不一致；无 Release、无预构建安装包，文档主要是上游 SDLPAL README，分支改动/已知缺陷/HD 包兼容性说明不足；适合观察/自行编译，不适合期待一键安装。
- **⚠️ 平台支持与 HD 范围有限**：HD 资源包仅 Windows x64（文档）和 macOS 路径说明；Linux/Android/iOS/UWP 是否完整支持 HD 未验证；macOS 13+、Windows VS2022+/nasm/meson/ninja、iOS CocoaPods、Android symlink/路径长度等构建坑多；未逐平台测试。
- **⚠️ GPL-3.0 与第三方库**：仓库整体 GPL-3.0；分发修改版需提供对应源码并保留上游版权/许可；随仓音频/解码库、SDL、FFmpeg、字体、着色器资源各自许可需遵守；不要把 HD 美术/原创资源当作 GPL 自动授权。
- **⚠️ 安全与完整性**：未审计 937 文件中的 C/C++、Python 构建脚本与第三方库；从第三方获取的 `.pal98pak`/游戏数据可能被篡改；仅从官方仓库与可信来源构建，运行未知二进制前查哈希/杀软/隔离。
- **⚠️ 未实测**：未 clone、未编译、未运行任何平台或 HD 资源、未测画质/兼容性/性能；以上仅依据 docs/README、文件清单与元数据。

## 什么时候会再看

- 想用 SDLPAL 在现代平台重玩《仙剑奇侠传 98 柔情版》，并愿意自备正版素材与 HD 资源包、自行编译时。
- 研究 SDLPAL 代码结构、SDL 多平台重实现与 2D 游戏高清化（`pal98hd`、着色器、外置 pak）的改法时。
- 评估同人重制分支的素材版权、散装资源与构建维护状态时。

## 相关笔记

- [返回 GitHub 项目收藏索引](README.md)
- [RA Arena：用红色警戒 2 评测 Agent 算法与工程能力的开源竞技场](RA-Arena-用红色警戒2评测Agent算法与工程能力的开源竞技场.md)

## 参考来源

- [jhaizhou-ops/pal98-hd（GitHub）](https://github.com/jhaizhou-ops/pal98-hd)
- [项目 docs/README.md](https://github.com/jhaizhou-ops/pal98-hd/blob/main/docs/README.md)
- [原始 SDLPAL 项目](https://github.com/sdlpal/sdlpal)
- [ungh.cc 仓库元数据](https://ungh.cc/repos/jhaizhou-ops/pal98-hd)

> 核验说明：以上基于 2026-12-29 的 `docs/README.md`、文件清单与 ungh / shields 快照；未 clone、未编译、未运行游戏，HD 资源包与原版游戏素材均未验证，素材版权与来源需自行确认。
