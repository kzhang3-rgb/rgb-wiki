# open-apex-drama：Flutter 写的红果第三方短剧客户端（Android / iOS / Windows / macOS）

> 记录这个以 `openhongguo` SDK 为底层、一套 Flutter 代码覆盖四端的第三方短剧客户端（`Sxuan-Coder/open-apex-drama`）：**AGPL-3.0、源码公开、免登录匿名设备直连**，自带**加密流解密播放**与**多镜像应用内更新**，20 天里从 v1.1.2 迭代到 v1.6.1。三件先记住：**它是"非官方客户端"，播放取址要跟随官方客户端的签名方案变化（多个 Release 就是在修"取址失效"）**；**iOS 包未签名、macOS 包 ad-hoc 未公证**；**仓库描述只写了 Windows / 安卓，README 实际宣称四端**。**本库只记元数据与结构，不写安装 / 使用步骤。**

- 状态：草稿
- 最近核验：2026-12-02（阅读 `master` 分支 `README.md` 全文、`LICENSE` 全文（AGPL-3.0）、`pubspec.yaml`、文件清单、ungh.cc 元数据与 Release 列表；**未 clone、未从源码构建或运行、未下载安装包、未安装、未播放任何内容、未审计源码**；shields.io 徽章在本环境请求超时，许可 / 语言 / Issue / 贡献者数据未取到）
- 适用范围：**四端第三方短剧客户端**——README 声明 Android 7.0+、Windows 10 / 11（x64）、iOS 15.0+、macOS 13.0+（Universal）；构建栈为 **Flutter + Dart `^3.13.7` · Riverpod · media_kit（mpv）· openhongguo SDK**；**本篇只记元数据与结构**

## 核心结论

**项目自述（事实）**：仓库描述为「第三方红果短剧客户端，免登录、免广告、免费使用，支持真人剧、AI漫剧、AI短剧等多种短剧。支持Windows和安卓双端播放」；README 标题为 `ApexDrama`，定位「第三方短剧客户端，非官方、免登录、免费使用」，并写「支持 Android、iOS、Windows 与 macOS，四个平台共用一套 Flutter 代码」。

**五个最该记住的点：**

1. **它是"源码公开的第三方客户端"，许可为 AGPL-3.0。** `LICENSE`（34,523 字节）为 **GNU Affero General Public License v3**（全文首行 `GNU AFFERO GENERAL PUBLIC LICENSE / Version 3, 19 November 2007`）；README 同时写明「闭源套壳或基于本项目的网络服务同样须开源修改后的源码」，并列出「仅供学习研究、禁止商业用途与大规模采集」的免责声明。
2. **它把播放能力压在自维护的 `openhongguo` SDK 上。** `pubspec.yaml` 里 `openhongguo` 以 **git 依赖**引用 `Sxuan-Coder/openhongguo.git` 的 `bindings/flutter`（`ref: df01210`，注释称上游 Apache-2.0、"含预编译原生库与最新播放协议修复"）；macOS 则通过 Runner 内的 Swift 通道接入同一 SDK 的 Go 静态库。**"最新播放协议修复"这句本身就是它依赖协议侧持续跟进的自述。**
3. **发版节奏极密，且多个版本都在修"播放取址失效"。** 抓到 **21 个 Release（含 1 个 prerelease 复测包）**：`v1.1.2`（2026-11-09）→ `v1.6.1`（2026-11-30）。`v1.5.5` / `v1.5.6` / `v1.5.7` 的更新说明反复出现「平台调整了播放取址的签名校验 / 接口路径，已同步官方客户端（对齐 7.4.3.32）并重编原生库」——**说明可用性取决于平台侧校验的持续逆向对齐**。
4. **iOS / macOS 的签名状态是"测试级"。** 每个 Release 都附 `ApexDrama-<版本>_ios_unsigned.ipa`，README 与更新说明均标注**未签名、未经真机验证**（只称在 iOS 模拟器验证过播放与基本使用）；macOS 包为 **ad-hoc 签名、未做 Apple 公证**（README 给了 `xattr` 解除隔离的命令，本库不转述为步骤）。
5. **工程不是壳，是有测试与 CI 的多端 Flutter 项目。** 文件清单覆盖 `lib/`（约 95 个 Dart 文件）、`android/`、`ios/`、`macos/`、`windows/`（含 `caption_pin.cpp` 置顶实现与原生桥）、`test/`（33 个测试文件 + 2 个 support）、`tool/`（Windows / macOS 打包脚本与 Inno Setup 安装器脚本）、`.github/workflows/`（ci / release / ios / contributors）；README 要求提交前 `flutter analyze` 零 issue 且测试全绿。

**我的判断（未经实测）**：这是一个**完成度较高的"成品型"第三方短剧客户端**——功能密度大（加密流解密播放、多档清晰度、弹幕、WebDAV 同步、多镜像更新测速、封面取色缓存、窗口置顶与小窗），且有真实测试与 CI，不是单纯套壳。**但它的可用性是"跟着平台校验走"的**：Release 历史显示每隔几天就要对齐一次官方客户端的取址签名，一旦维护停摆或平台改协议，播放会整批失效。同时对**内容版权、平台条款与"解密播放"本身的合规边界，README 只做了免责声明，没有也无法给出授权依据**。**本库只记元数据与结构、不写安装 / 使用步骤**；所有功能均照录 README / Release 说明，**我未 clone、未构建、未下载安装包、未安装、未运行、未播放任何内容**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [Sxuan-Coder/open-apex-drama](https://github.com/Sxuan-Coder/open-apex-drama) |
| 描述 | `第三方红果短剧客户端，免登录、免广告、免费使用，支持真人剧、AI漫剧、AI短剧等多种短剧。支持Windows和安卓双端播放` |
| 许可证 | **AGPL-3.0**（`LICENSE` 34,523 字节，AGPL v3 全文；README「开源协议」一节同述） |
| 主语言 | **Dart**（Flutter 工程；`pubspec.yaml` 为 Dart `^3.13.7`。shields `languages/top` 本环境未取到，按工程结构判定） |
| 技术栈 | 据 `pubspec.yaml` 与 README：Flutter + Dart、**flutter_riverpod 3**、**media_kit / media_kit_video（mpv 内核）**、`openhongguo`（git 依赖自维护 fork，Apache-2.0 上游）、`shared_preferences`、`window_manager`、`http` + 自定义 WebDAV 方法、`flutter_cache_manager`、`share_plus`、`url_launcher`、`package_info_plus`、`open_filex` |
| 关注度 | **299 Star / 63 Fork / 0 Watcher**（ungh.cc，2026-12-02 抓取，`updatedAt` 2026-11-25）；shields 未取到，故无 Issue / 贡献者数 |
| 维护状态 | **2026-11-06 创建**；`pushedAt` **2026-11-25**、`updatedAt` **2026-11-25**；**最新 Release `v1.6.1` 发布于 2026-11-30**（晚于最后一次推送）；**很新但很活跃** |
| 默认分支 | **`master`** |
| 发行版 | **21 个 Release**（`v1.1.2` 2026-11-09 → `v1.6.1` 2026-11-30；含 1 个 prerelease `issue15-test-v1.5.5`）；**tag 总数未核实**（ungh `tags` 端点常 404，未单独确认） |
| 体积 / 文件 | 文件清单约 **284 项**（ungh 清单计数，**仅当下界**）：`lib/`、`android/`、`ios/`、`macos/`、`windows/`、`test/`、`tool/`、`.github/workflows/`、`docs/`（`build.md` 与 13 张截图）等 |
| 平台 | README：**Android 7.0+ / Windows 10·11（x64）/ iOS 15.0+ / macOS 13.0+（Universal）**；仓库描述只写"Windows 和安卓双端"，**与 README 不一致** |
| 官网 | README 徽章给出 `apexdrama.sxapex.com`（本笔记未访问核验） |
| 发布物形态 | 每个正式 Release 附 5 个资产：Windows `setup.exe` + `windows-x64.zip`、Android `arm64-v8a` / `armeabi-v7a` APK、iOS 未签名 IPA |

> 口径说明：Release 数量 21 条小于 ungh 30 条上限，按**完整列表**看待；README 的 `version: 1.6.1+161`（`pubspec.yaml`）与最新 Release `v1.6.1` 一致。关注度数据为 2026-12-02 的 ungh 快照；核验日未直接调用 api.github.com，shields.io 徽章因本环境请求超时未取到。

## 功能与形态

README 把能力列得很细（**仅作结构记录，不含操作步骤**）：

- **内容浏览**：首页多频道内容流与「换一换」、最近更新日历；按剧名搜索；分类与题材筛选；全站播放热度榜单（每日更新）；详情页简介、多季切换、选集网格、收藏与系统分享。
- **播放器（README 称核心）**：**内置解密与播放协议，自动处理签名与过期**；多档清晰度播放中即时切换；多档倍速与长按临时加速；选集面板与播完自动连播；每 5 秒保存进度并续播；定时关闭（15 / 30 / 60 / 90 分钟或"播完本集"）；单击暂停、横屏双击、左右滑快进快退、上下滑切集；横屏控制层锁定防误触；弹幕层可调开关 / 字号 / 速度 / 位置（滚动 / 顶部 / 底部）。
- **播放页改版（v1.5.0 起）**：竖屏去掉底部下一集面板，右侧保留选集 / 倍速 / 弹幕 / 收藏，其余收进「设置」面板；长按中间开设置、长按两侧临时加速；详情页选集默认展示 20 集并可展开全部。
- **多季剧（v1.3.0 起）**：详情页与选集面板顶部可切换「第 N 季」，各季进度与收藏独立；v1.6.1 增加"换季连播"与"打开详情定位到最近在看的那一季那一集"。
- **桌面增强**：Windows 键盘快捷键（空格、←/→、↑/↓ 或 PageUp/PageDown、F、M、Esc）；**窗口置顶（图钉，v1.6.0）**；**Windows 悬浮小窗（v1.5.8）**；宽窗口左侧导航、窄窗口底部导航。
- **观看数据与同步**：追剧 / 收藏 / 历史本地保存；**WebDAV 同步**（收藏、观看记录，支持手动 / 每日自动 / 改动后自动，按最近观看时间合并，多设备冲突合并，云端只存一个 `watch-sync.json`）；封面取色缓存（只存种子，过期仍能还原渐变）。
- **应用内更新**：启动后后台检查更新，GitHub 接口失败回退国内镜像清单；**多镜像并发下载 + 启动后测速**（README 称默认顺序 gh-proxy → xget → ghfast → 官方直链，结果缓存 6 小时）；Android 下载完直接调起安装器，Windows 提供安装器与便携 zip。
- **外观**：深浅双主题（可跟随系统）、语义化配色、详情页封面取色渐变与氛围光。

> 工程结构补充（据文件清单）：`lib/screens/player_screen.dart` 单文件约 **190 KB**，播放器逻辑集中度很高；`lib/data/repository/sdk_repositories.dart` 约 37 KB；测试覆盖弹幕层、连播边界、手势、横屏滑动、定时关闭、更新镜像探测、WebDAV、UI 布局等。

## 使用前需要注意

- **⚠️ 属"第三方短剧客户端 / 平台协议对接"敏感类别。** 本库**只记元数据与结构、不写安装 / 使用步骤**。README 自述"内置解密与播放协议"，Release 也多次写到"同步官方客户端的签名校验"——**内容授权、平台条款与解密播放的合规边界不在本仓库能保证的范围内，风险由使用者自担**。
- **⚠️ 可用性依赖对平台协议的持续跟随。** `v1.5.3` / `v1.5.5` / `v1.5.6` / `v1.5.7` 均以"播放取址失效"为主修复项，其中 `v1.5.6` 明确写"平台再次调整签名校验，本次同步上游最新签名方案（对齐官方客户端 7.4.3.32）"。**维护一旦停摆，取址可能整批失效**，这不是普通客户端的稳定性问题。
- **⚠️ iOS / macOS 安装包是测试级签名。** IPA **未签名、未经真机验证**（README 只称 iOS 模拟器验证过）；macOS 包 **ad-hoc 签名、未公证**，首次打开会被系统拦截。README 还提到 iOS 的渲染管线与加密流解密链路尚未在真机验证。
- **⚠️ 仓库描述与实际平台范围不一致。** 描述写"支持 Windows 和安卓双端"，README 与 Release 资产实际覆盖 **Android / Windows / iOS / macOS 四端**。检索时以 README 与 Releases 为准。
- **⚠️ AGPL-3.0 的强 copyleft 与 README 的使用限制并存。** 许可允许使用、修改、再分发并要求网络服务开源修改源码；README 另加"仅供学习研究、禁止商业用途与大规模采集、内容版权归原平台"的免责声明。**两者约束的层面不同，二次分发 / 部署前应分别读 `LICENSE` 与 README 全文**。
- **⚠️ Windows 包曾在 1.6.0 因缺少运行库集体闪退。** `v1.6.1` 说明写明"1.6.0 电脑版启动失败与你的机器无关，是发布包缺少运行库，本版已修正"——**说明它的桌面打包链路仍在快速修补期**。
- **⚠️ 更新链路经过第三方镜像。** README 自述默认下载顺序含 gh-proxy / xget / ghfast 等第三方中转，**安装包来源与完整性校验需自行确认**。
- **⚠️ 本笔记只读 README、`LICENSE`、`pubspec.yaml`、文件清单、Release 列表与 ungh 元数据**；未 clone、未构建、未运行、未安装、未播放、未审计源码；Star / Fork 为 2026-12-02 快照，会随时间变化；shields 徽章数据缺失。

## 什么时候会再看

- 想复盘"**一套 Flutter 代码覆盖 Android / iOS / Windows / macOS 四端的短剧客户端**"时，看它如何用 `media_kit` 统一播放内核、用 Swift / C++ 原生通道接同一套 Go 静态库。
- 想参考"**把播放协议 / 加密流解密下沉到独立 SDK（git 依赖 + 预编译原生库）**"这种分层方式时。
- 想对照"**源码公开 + AGPL-3.0**"与同题材"**无许可证 / 非商业许可 / 纯二进制发行**"几种版权状态时。
- 想研究"**多镜像测速 + 并发下载 + 回退清单**"的应用内更新实现时（`lib/services/update_*` 一组文件）。
- 想看清"**第三方客户端可用性取决于平台校验对齐**"这一结构性风险时（连续多个 Release 的"取址失效"记录）。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [guoapp：Flutter 写的多端短剧 / 影视聚合客户端](guoapp-多端短剧影视聚合客户端.md)：那篇也是 **Flutter 多端**，但站源是**编译期 Go provider、多站源聚合**（红果 / 韩小圈 / 鬼片…）且**无许可证**；本篇是**聚焦红果单一平台、经 openhongguo SDK 取流、AGPL-3.0**。可对照"多源聚合"与"单平台深做"，以及"无许可证"与"AGPL"两种授权状态。
- [HGhubX：从 HGhub 分叉出的跨平台短剧客户端](HGhubX-从HGhub分叉出的跨平台短剧客户端.md)：那是 **Tauri 2（React + Rust）跨平台短剧客户端**、PolyForm Noncommercial 禁商用、README 有强地域限制声明；本篇是 **Flutter + Dart 四端客户端**、AGPL-3.0。可对照"两种跨平台栈 + 两种许可路线"。
- [hongguo-drama：红果短剧桌面版](hongguo-drama-红果短剧桌面版.md)：那是 **Electron 桌面端**的红果社区客户端（GPL-3.0，含下载 / NAS 落库 / 弹幕归档），只覆盖桌面；本篇是**四端播放客户端**（含移动端与 iOS）。可对照"单一平台 + 下载归档"与"四端 + 播放"。
- [HGTV：面向安卓 TV / 手机 / 平板的短剧客户端](HGTV-安卓TV与手机平板的短剧客户端.md)：那是**闭源、只发 APK、无许可证**的安卓客户端，面向 TV / 触屏两套交互；本篇**源码公开、四端发行**。可对照"闭源纯发行"与"开源多端"两种交付方式。

## 参考来源

- 仓库主页与 README：https://github.com/Sxuan-Coder/open-apex-drama
- README 原始文件（jsDelivr 镜像读取）：https://cdn.jsdelivr.net/gh/Sxuan-Coder/open-apex-drama@master/README.md
- 许可证 `LICENSE`（AGPL-3.0，34,523 字节）：https://cdn.jsdelivr.net/gh/Sxuan-Coder/open-apex-drama@master/LICENSE
- 依赖与版本（`pubspec.yaml`，`version: 1.6.1+161`）：https://cdn.jsdelivr.net/gh/Sxuan-Coder/open-apex-drama@master/pubspec.yaml
- Release 列表（v1.1.2 → v1.6.1）：https://github.com/Sxuan-Coder/open-apex-drama/releases
- 元数据与文件清单（ungh.cc 镜像）：https://ungh.cc/repos/Sxuan-Coder/open-apex-drama 、https://ungh.cc/repos/Sxuan-Coder/open-apex-drama/releases 、https://ungh.cc/repos/Sxuan-Coder/open-apex-drama/files/master

以上信息核验于 2026-12-02。**未 clone、未构建、未运行、未安装、未播放任何内容、未审计源码**；内容来源、许可边界与平台条款请以 `LICENSE` 全文、README 与维护者公开记录为准。Star / Fork 与 Release 均在快速变化。
