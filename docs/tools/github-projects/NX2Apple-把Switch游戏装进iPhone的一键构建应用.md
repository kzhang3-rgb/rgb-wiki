# NX2Apple：把 Switch 游戏装进 iPhone 的一键构建应用

> 记录一个把**自有 Switch 游戏 dump** 经**图形界面一键构建**后装到 **iPhone / iPad** 的 macOS / Windows 应用（**MIT**、Swift 为主、8,602★）：它自述**"不是模拟器"**——游戏自身代码在 Apple 芯片上**原生执行**、由 **Metal** 绘制，本质是社区 fork `nxnative` 并叠加"启动器 + 补丁队列"。使用前要点：**不提供任何游戏 ROM，需自备 NSP/XCI dump 与自有 `prod.keys`**、**iPhone 端要经 Xcode / 侧载安装（含 `.p12` 签名）等前置**、**模拟或原生执行任天堂游戏存在法律与合规风险**、**最新版为 rc 预发布**。**属"iOS 侧载 / 合规敏感"类别，本库只记元数据与结构、不写安装使用步骤**。

- 状态：草稿
- 最近核验：2026-11-27（阅读 `main` 分支 `README.md` 与文件清单（1,049 项）、`LICENSE`、ungh.cc / shields.io 元数据；**未 clone、未构建、未运行**）
- 适用范围：**macOS（Apple 芯片）**，启动器需 **macOS 13+**；构建需 **Xcode + iOS SDK**，NVN 游戏需 **Xcode 27.2**（macOS 26.6+）。目标设备为 **iPhone / iPad（iOS / iPadOS 26+、较新机型）**。整体受限于"**自有游戏 dump + 自有 `prod.keys`**"与 **iOS 侧载前置条件**

## 核心结论

**项目自述（事实）**：GitHub 描述为 `Play your own Switch games on iPhone/iPad — one-click macOS app, no terminal. | 把 Switch 游戏装进 iPhone：图形界面一键构建，不用命令行。Bring your own game.` README 头条写 **"Your Switch games, running on your iPhone."** 与 **"Not an emulator. No terminal. A macOS or Windows app does the whole build in a few clicks."** 据 README 归纳的关键事实：

1. **它自称"不是模拟器"**：游戏**自身代码在 Apple 芯片上原生执行**，由 **Metal** 绘制；一个 **Mac 启动器（launcher）** 在几步点击里完成构建（**解包 → 改写 → 翻译着色器 → 打包**），随后把游戏放入一个**像 Switch 那样用 Play 启动的库**。
2. **它是 `seedds/nxnative` 的社区 fork**：真正干活的是上游（**代码重写器、Horizon 宿主层、NVN-on-Metal、每个游戏的 profile**）；本仓库**只加启动器与一串补丁（patch queue）**，并**每日跟随上游**。
3. **面向两类目标**：**This Mac**（在 Mac 上跑）与 **iPhone / iPad**（构建成一个共享 shell App，装到设备）。
4. **iPhone / iPad 端是一个"共享外壳 App"**：所有游戏共用一个几十 MB 的 shell App，通过**热推 / 导出 `DmGame.framework`** 增改游戏**无需重装外壳**；**侧载用户**可在 iOS App 内**导入 `.p12` 证书做设备端自动签名**；UI 支持 **10 种语言**。
5. **游戏覆盖与形态**：README 称 **208 个游戏有 profile，含 19 个 Switch 2 游戏**（Switch 2 走游戏文件目录或 `.nup`，**不需要 `prod.keys`**）；README 同时如实列出**受限项**（只有有 profile 的游戏可跑、iPhone 上大游戏触发内存上限、外壳未签名需侧载等）。

**我的判断（未经实测）**：这是一个**极新但关注度极高**的项目——**2026-10-20 创建**、约五周内累积 **8,602★ / 1,062 fork**、**43 位贡献者**、**≥30 个 Release**，且 `pushedAt` 紧贴核验日（2026-11-26），迭代非常快。三点值得留意：**① 授权为 MIT（宽松）**，与上游 nxnative、d2r-mobile、Ryujinx 等的 MIT 一脉相承，注意它**只含"启动器 + 补丁"，引擎代码并不在本仓库提交**（引擎由 nxnative 的固定 commit + 补丁同步生成）；**② 版本节奏很快**——核验时最新 **`v1.5.1-rc1` 是 rc 预发布**，说明最新功能尚在候选阶段；**③ 合规与前置门槛都不低**——它自述**不含也不分发任天堂代码 / 素材 / 密钥**，但**运行前提是用户自有游戏 dump 与自有密钥，且 iOS 端要经侧载 / 签名**，这使其落在"iOS 侧载 / 合规敏感"这一类，本库按惯例**只记元数据与结构、不写安装使用步骤**。所有功能与描述**均照录 README 与第三方元数据，我未 clone、未构建、未运行、未做任何设备侧操作**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [LNPANDY/NX2Apple](https://github.com/LNPANDY/NX2Apple) |
| 描述 | `Play your own Switch games on iPhone/iPad — one-click macOS app, no terminal. | 把 Switch 游戏装进 iPhone：图形界面一键构建，不用命令行。Bring your own game.` |
| 许可证 | **MIT**（`LICENSE`，1,144 B；版权署名含 seedds、jhaizhou、LNPANDY and NX2Apple contributors） |
| 主语言 | **Swift 75.4%**（shields.io `languages/top`，2026-11-27） |
| 技术栈 | 桌面 App（**macOS，Swift / SwiftUI 启动器**，`frontend/`）+ **iOS shell App（Swift**，`frontend-ios/`）+ **Windows 启动器（Qt / Python**，`frontend-qt/`）；引擎来自上游 `nxnative`（**C / C++**：NSO 代码重写器、Horizon 宿主层、NVN-on-Metal、逐游戏 profile）；着色器翻译取自 **Ryujinx（Maxwell → SPIR-V）** 与 **SPIRV-Cross**，NSP 读取用 **LibHac**（据 README 与文件清单归纳） |
| 关注度 | **8,602 Star / 1,062 Fork / 19 关注**（ungh.cc，2026-11-27）/ **8.6k Star / 1.1k Fork**（shields.io） |
| 开放 Issue / 贡献者 | **70 开放 Issue**、**43 贡献者**（shields.io，2026-11-27） |
| 维护状态 | **2026-10-20 创建**；`pushedAt` 2026-11-26（ungh） |
| 默认分支 | `main` |
| 发行版 | **≥30 Release**（ungh 上限，属下界；最新 `v1.5.1-rc1`，为 rc 预发布） |
| 体积 | **1,049 文件**（ungh 文件清单，属下界） |

## 功能与形态

- **定位为"构建工具"**：README 称其为**给"你已拥有的游戏"用的构建工具**——读取你自己制作的游戏 dump，在**你自己的机器**上产出**给你自己设备**用的包；**仓库 / App / Release 均不含任天堂的代码、素材、密钥或其它受版权保护内容**（README 自述）。
- **Mac 启动器**：图形界面完成**解包 / 改写 / 着色器翻译 / 打包**，并把完成后的游戏放入**可用 Play 启动的库**；含**逐游戏启动选项**（帧率、底座 / 掌机模式、渲染缩放与 upscaling、游戏语言、控制等）与**控制器操作启动器**（据 README）。
- **高效复用形态**：README 称用 `1.5` 构建的游戏会**持久化 `build-seeds`**，后续引擎升级可经**Refresh / Batch refresh 在数分钟内完成**，**无需保留原始游戏包或 `_build` 目录**；并有三路缺 `.img` 恢复机制。
- **多引擎工作台（README 自述）**：Builds 页或设置里可在 **`nxnative`**、**`nxkit (Beta)`**（带 Ed25519 校验的自更新）与 **`MacNativeGames`**（面向受维护的第一方 Mac 标题）之间切换。
- **iPhone / iPad 端**：构建一个**承载所有游戏的共享 shell App**；库展示每个游戏的封面图（竖屏单列 + 顶部主图、横屏 Cover Flow、iPad 网格）；含**触控布局编辑器**、**Home Screen 快捷方式向导**、**后台音频混音（`DM_AUDIO_MIX`）**、**封面裁剪器**与控制器支持（据 README）。
- **支持范围**：README 称 **208 个游戏有 profile（含 19 个 Switch 2 游戏）**；游戏更新版本需与 profile 匹配；Switch 2 游戏**无需 `prod.keys`**。
- **语言**：App 与 iOS 外壳支持 **10 种语言**（英 / 简中 / 瑞典 / 德 / 法 / 意 / 西 / 日 / 韩 / 巴葡）。
- **开发与协作形态**：仓库含 `patches/`（编号补丁队列 + `patches/README.md`）、`tools/engine.py`（同步上游固定 commit 生成 `engine/`）、`.github/workflows/`（含 `sync-upstream.yml`、`build-mac-app.yml`、`tests.yml` 等）、多语言 README / BUILDING / CHANGELOG / CONTRIBUTING（据文件清单）。
- **运行环境自述**：App **自带构建工具与 Python**（无需 Homebrew / Python 安装）；**仅 S2Arm 引擎需要 .NET**（App 一键安装 .NET SDK）。

## 使用前需要注意

- **⚠️ 不提供任何游戏 ROM，需自备"自有游戏"**：README 明确**项目不含也不下载任何游戏数据、固件或密钥**；运行前提是你**自有的 NSP / XCI dump 与自有的 `prod.keys`**（Switch 2 游戏除外，走游戏目录或 `.nup`）。**本库里不存在可玩的游戏，也没有获取途径。**
- **⚠️ iPhone / iPad 端需侧载 / 签名等前置条件**：README 称**外壳未替你签名、需自行侧载**；iPhone App 由 **Xcode 以你自己的团队**签名；大游戏触发 iOS 内存上限（默认约 **3.4 GB**、不足以跑《王国之泪》），需 **Increased Memory Limit entitlement** 且**部分侧载工具（AltStore Classic / Impactor / Xcode Personal Team）才保留它**，`SideStore` 免费 Apple ID 需一次性修复、`Sideloadly` 会丢失该权限（见 README 与 `ENTITLEMENTS.md`）。**本笔记不写任何安装 / 侧载步骤。**
- **⚠️ 法律 / 合规风险**：项目自述**与任天堂无关联、未获其赞助或背书**，"Nintendo Switch"及游戏名称为任天堂商标；**个人备份的合法性因国家 / 地区而异，有些地方完全不允许**；README 要求**用户自负守法的责任，且不得分发游戏文件、密钥或由其构建的包**。**模拟或原生执行任天堂游戏本身在多地区处于法律灰色 / 受限地带，请自行确认合法性。**
- **⚠️ 最新版为 rc 预发布**：核验时 ungh 看到的最新 Release 是 **`v1.5.1-rc1`**——属 **release candidate**，非稳定正式版；README 亦强调大量"最新亮点"仍属持续迭代中的功能。
- **⚠️ README 自述与未验证项（如实照录）**：项目**很新**（2026-10-20 创建，核验时约五周）；README 自陈**只有有 profile 的游戏能跑**（清单外标题需自行移植）、**老 shard 归档（`romfs.idx`）不再被读取**（需重新发一次 `romfs.img`）、**外壳未签名**且**不含任何游戏数据**。这些均为**自述，我未独立验证**。
- **⚠️ 属"iOS 侧载 / 合规敏感"类别（本库只记元数据与结构）**：本库对此类项目**只记录元数据与结构、不写安装或使用步骤、不作背书**；上文一切形态描述**均照录 README**，仅供了解项目定位与结构。

## 什么时候会再看

- 想参考"**把命令行构建流程封成图形界面启动器**"（构建进度流、可断点续跑、批量刷新、逐游戏启动选项）的工程组织方式时。
- 想了解"**原生执行 + Metal 渲染**"这条与"传统模拟器"相区别的技术路线（游戏代码原生跑、着色器 Maxwell → SPIR-V → Metal）时。
- 想参考"**fork 上游 + 补丁队列 + 每日同步**"的维护形态（本仓库不含引擎、由 `tools/engine.py` 从固定 commit 合成）时。
- 想对照其它"**在 iPhone / iPad 上跑另一套系统或内容**"及"**iOS 侧载 / 合规敏感**"类项目时（见下方"相关笔记"建议与索引）。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。

## 参考来源

- 仓库主页与 README（核验日期 2026-11-27）：https://github.com/LNPANDY/NX2Apple
- 许可证文件：`LICENSE`
- 仓库元数据（Star / Fork / 关注 / 贡献者 / 开放 Issue / 创建与推送时间 / 默认分支 / Release 数 / 文件数）：https://ungh.cc/repos/LNPANDY/NX2Apple 与 shields.io，2026-11-27

以上信息核验于 2026-11-27：仓库内容、Star 数与 Release 列表可能变化（该项目更新极快，最新版为 rc 预发布）。**未 clone、未构建、未运行、未做任何设备侧操作、未审计源码**；文中所有功能描述均为 README 与第三方元数据自述，本笔记未独立验证。**本库对此类"iOS 侧载 / 合规敏感"项目只记录元数据与结构，不提供安装或使用指引，也不构成任何背书。**
