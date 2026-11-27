# spotube：插件驱动的跨平台开源音乐流媒体播放器

> 记录这个 Star 过 5 万的开源音乐流媒体客户端：桌面与移动端，靠**插件**接入任意音乐服务，**播放控制在本机完成**。第一句先记三件事：**它是「自带音乐元数据 / 歌单 / 音源」的可扩展播放器——社区或自建插件负责取音频流（历史上对接 YouTube / YouTube Music 生态，如 NewPipe），这条取流路径存在版权与平台条款风险**；**代码许可为 AGPL-3.0-or-later（强 copyleft），默认分支是 `master`**；**技术栈已从早期 Flutter 迁移为 Kotlin Multiplatform + Compose + Rust + GraalVM 原生镜像，主力版本到 v6**。

- 状态：草稿
- 最近核验：2026-11-27（阅读 `master` 分支 `README.md`、`LICENSE`、根目录文件清单（779 项）与 ungh.cc / shields.io 元数据、Release 列表；**未 clone、未构建、未运行、未安装任何插件**）
- 适用范围：**桌面（Linux / Windows / macOS）+ 移动（Android）**（README 表述为跨平台，源码为 Kotlin Multiplatform 构建）；**本篇只记元数据与结构**

## 核心结论

**项目自述（事实）**：README 描述为「A cross-platform extensible open-source music streaming platform. Bring your own music metadata/playlist/audio-source with plugins created by community or by yourself.」（一个跨平台、可扩展的开源音乐流媒体平台，通过社区或自建的插件自带音乐元数据 / 歌单 / 音源）；GitHub 描述为 `🎧 Open source music streaming app! Available for both desktop & mobile!`。README 列出的特性包括：**插件驱动（可接入任意平台或自定义音乐服务）、社区驱动插件、可下载带标签元数据的曲目、跨平台、体积小 / 省流量、时间同步歌词（与插件是否支持无关）、无遥测 / 无诊断 / 无用户数据收集、原生性能、开源自由软件、播放控制在本机而非服务器**。

**我的判断（未经实测）**：这是一个**体量很大、且已明确转型的开源音乐客户端**：**5 万+ Star、85 贡献者、pushed 与核验同日（2026-11-26）**，主力版本已到 **v6.0.0**。最值得记的两点：① **「插件 + 自带音源」的定位**——它本身不提供音乐内容，而是把「元数据 / 歌单 / 音源」解耦成插件（社区或自建），播放控制尽量放本机；② **它是第三方音乐客户端**——**取流路径（历史上对接 YouTube / YouTube Music 生态，如 NewPipe）存在版权与平台服务条款风险**，README 未展开合规声明，**本库按同类第三方客户端口径记其形态，不写规避步骤**。另需注意**技术栈迁移史**：从早期 Flutter 版本迁移到 **Kotlin Multiplatform + Compose + Rust + GraalVM 原生镜像**（README 的构建状态徽章仍指向旧 owner `KRTirtho/spotube`）。所有功能与描述**均照录 README / 元数据，我未 clone、未构建、未运行**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [team-spotube/spotube](https://github.com/team-spotube/spotube) |
| 描述 | `🎧 Open source music streaming app! Available for both desktop & mobile!` |
| 官网 / 文档 | <https://spotube.org>（下载与夜间构建页面在官网） |
| 许可证 | **AGPL-3.0**（根 `LICENSE`，AGPLv3 全文 34,526 字节；README 表述为 **AGPL-3.0-or-later**） |
| 主语言 | **Kotlin 98.2%**（shields.io `languages/top`，2026-11-27） |
| 技术栈 | **Kotlin Multiplatform + Compose Multiplatform**；**Rust**（经 Gobley 接入 KMP）；**GraalVM 原生镜像**（桌面原生构建）；**VLC（vlcj）** 音频播放；**Zipline**（运行 JS 插件）；桌面打包 **Nucleus** |
| 关注度 | **50,958 Star / 2,426 Fork / 288 关注**（ungh.cc，2026-11-27）；shields 报约 **51k Star / 2.4k Fork** |
| 开放 Issue / 贡献者 | **412 开放 Issue**、**85 贡献者**（shields.io，2026-11-27） |
| 维护状态 | **2021-02-14 创建**；`pushedAt` 2026-11-26、`updatedAt` 2026-11-26（ungh）；**非常活跃** |
| 默认分支 | **`master`** |
| 发行版 | **≥30 Release**（达 ungh 30 条上限，按下界看待；最新 `v6.0.0` 2026-11-10，另有 `v6.0.0-beta.0` 与 `nightly` 通道） |
| 体积 | **779 文件**（ungh 文件清单，属下界） |
| 仓库根目录要点 | `README.md`、`LICENSE`、`CHANGELOG.md`、`CONTRIBUTION.md`、`CODE_OF_CONDUCT.md`、**`PRIVACY_POLICY.md`**、**`AGENTS.md`**、`build.gradle.kts`、`settings.gradle.kts`、`gradle.properties`、`gradlew` / `gradlew.bat`、`cliff.toml`、`lefthook.yaml`、`.mcp.json`、`.gitmodules` |

## 功能与形态

**核心特性（README 自述）**：插件驱动、社区驱动插件、可下载带标签元数据的曲目、跨平台、体积小 / 省流量、时间同步歌词、**无遥测 / 无诊断 / 无用户数据收集**、原生性能、开源自由软件、**播放控制在本机而非服务器**。

**技术形态（README 自述）**：**Compose Multiplatform** 应用；桌面端通过 **GraalVM 原生镜像** 产出体积优化（`-Os`）的原生可执行文件（README 称原生构建约 10 分钟、跑满 CPU、峰值约 15 GB 内存）；**Rust** 库经 **Gobley** 进入 KMP（生产构建 `release` + LTO，31 MB → 1.8 MB）；音频播放走 **VLC（vlcj）**；插件经 **Zipline** 运行 JS；桌面打包用 **Nucleus**。仓库含 `.gitmodules`（子模块）与 `.mcp.json` / `AGENTS.md`（面向 Agent 的工程约定）。

**发布形态（README 自述）**：Release 由 `spotube-release-binary.yml` 手动触发（`workflow_dispatch`，可选 stable / beta / nightly）；桌面各平台（Linux x86_64 与 aarch64、Windows、macOS Apple 硅与 Intel）各自构建安装包，Android 产出签名 APK。

## 使用前需要注意

- **⚠️ 它是第三方音乐客户端，取流路径有版权与平台条款风险。** 它不提供音乐内容，而是靠**插件 / 自带音源**取音频流（历史上对接 YouTube / YouTube Music 生态，如 NewPipe）；**使用可能违反相关平台服务条款**。**本库只记元数据与结构，不写取流 / 规避 / 下载的具体步骤。**
- **⚠️ 代码授权是 AGPL-3.0-or-later（强 copyleft）。** 可自由使用与修改，但**分发衍生作品（含以网络服务方式提供）须同样以 AGPL 开源**；闭源商用需另做评估。
- **⚠️ 默认分支是 `master`（不是 `main`）。** 抓取 README / 文件清单时需按 `master` 取。
- **⚠️ 仓库已不在个人名下——README 徽章仍指向旧 owner。** 当前规范名为 **`team-spotube/spotube`**（属组织团队），但 README 里遗留了 **`KRTirtho/spotube`** 的构建状态徽章链接；**两者是同一仓库的前后关系，不要误当作两个项目**。
- **⚠️ 技术栈已大幅迁移，旧文档 / 旧教程可能过时。** 从早期 **Flutter** 版本迁移到 **Kotlin Multiplatform + Compose + Rust + GraalVM**；按旧版 Flutter 写的中文教程 / 插件说明**未必适用于 v6**。
- **⚠️ 桌面原生构建资源门槛较高。** README 自述原生构建**约 10 分钟、跑满全部 CPU 核心、峰值约 15 GB 内存**；Linux 运行还需 **VLC 运行时库**（README 列了 Debian / Fedora / Arch / openSUSE 的依赖）。**这些属构建 / 运行事实，照录不改写为步骤。**
- **⚠️ 「无遥测」为项目自述。** README 称 **no telemetry / diagnostics / user data collection**，并附 `PRIVACY_POLICY.md`；**属项目自述，未审计源码，仅记于此**。
- **⚠️ 本笔记只读 `README.md` / `LICENSE` / 文件清单与元数据、Release 列表，未 clone、未构建、未运行、未安装任何插件**；Star / Fork / Issue / 贡献者等数字为 2026-11-27 快照，会随时间变化。

## 什么时候会再看

- 想研究**「播放器 + 插件化音源」这种把内容与客户端解耦**的架构（对比 NonsPlayer / boxplayer）时；
- 想参考**从 Flutter 迁移到 Kotlin Multiplatform + Rust + GraalVM 原生镜像**这一技术栈演进路径时；
- 想找**桌面 + 移动、无遥测、可由社区插件扩展**的开源音乐播放器时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [NonsPlayer](NonsPlayer-多音源跨平台音乐播放器与插件系统.md)：两者都是**多音源、插件化、跨平台音乐播放器**；NonsPlayer 用 **Rust + Tauri** 并把**音源适配器做成带契约的 SDK（WASM Component）+ ADR**；spotube 用 **Kotlin Multiplatform + Compose + Rust**、插件走 **Zipline（JS）**——可对照「两套插件宿主与技术栈」的取舍。
- [go-music-dl](go-music-dl-多平台音乐搜索与下载工具.md)：那份是**多平台音乐搜索 / 下载工具**（含音频解密与会员整曲签名等能力，版权风险显著）；spotube 是**在线流媒体播放器（插件取流）**——同属「多平台音乐 + 版权 / 条款风险」类别，口径一致。
- [boxplayer](boxplayer-聚合网盘与影视的全平台播放器.md)：那份把**网盘 / 媒体服务器 / 音乐 / 阅读 / AI** 塞进一个客户端、且**多端并非同一客户端**；spotube 是**单一客户端、靠插件扩展音源**——可对照「大而全聚合」与「插件化单一播放器」两种做法。

## 参考来源

- 项目仓库与 README：https://github.com/team-spotube/spotube ；README 原始文件：https://raw.githubusercontent.com/team-spotube/spotube/master/README.md
- 官网（下载 / 夜间构建）：https://spotube.org
- 许可证（AGPL-3.0）：https://raw.githubusercontent.com/team-spotube/spotube/master/LICENSE
- 隐私政策：https://raw.githubusercontent.com/team-spotube/spotube/master/PRIVACY_POLICY.md
- 元数据 / Release / 文件清单（ungh.cc 镜像）：https://ungh.cc/repos/team-spotube/spotube 、https://ungh.cc/repos/team-spotube/spotube/releases 、https://ungh.cc/repos/team-spotube/spotube/files/master
- 徽章（许可 / Star / Fork / Issue / 贡献者 / 主语言）：https://img.shields.io/github/license/team-spotube/spotube.json 等

以上信息核验于 2026-11-27。未 clone / 未编译 / 未安装 / 未运行。
