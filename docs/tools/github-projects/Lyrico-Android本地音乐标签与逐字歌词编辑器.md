# Lyrico：Android 本地音乐标签与逐字歌词编辑器

> 记录这个**开源的 Android 本地音乐标签编辑与歌词管理工具**（读写音频元数据、插件化搜索源补全歌词 / 封面、支持逐字歌词与批量整理），也记下三个使用前要点：**主仓默认分支是 `master`**、**插件以 JavaScript 跑在嵌入式 quickjs-ng 运行时**、以及它是个**维护取向偏"满足作者自身需求"的个人项目**。

- 状态：草稿
- 最近核验：2026-11-24（阅读 `master` 分支 `README.md`、根 `LICENSE`（Apache-2.0 全文 11,341 字节）、文件清单（675 项）与顶层结构、ungh.cc / shields.io 元数据、Release 列表；**未 clone、未 `gradlew build`、未安装、未运行、未编辑任何音频文件**）
- 适用范围：**Android 应用**（`lyrico-app` 主模块）；从源码构建需 **JDK 21 + Android SDK + Android NDK 29 + CMake 4.1.2 + Git + GNU Make 4.x**；含 native 子模块（`.gitmodules`）

## 核心结论

**项目自述（事实）**：描述为 `一个开源的 Android 音乐标签编辑器，支持标签搜索与编辑，并提供逐字歌词支持。灵感来源于 LDDC 和音乐标签。` README 一句话——**面向 Android 的本地音乐标签编辑与歌词管理工具**。

**六个最该记住的点：**

1. **本地音乐库管理**：扫描本地音乐文件，按**歌曲 / 艺术家 / 专辑 / 文件夹**等维度浏览与搜索。
2. **音频元数据编辑**：读写**标题、艺术家、专辑、专辑艺术家、年份、流派、音轨号、歌词、封面、注释与自定义标签**等。
3. **多格式标签读写**：基于 **TagLib** 处理 **MP3、FLAC、OGG/Opus、M4A/AAC、WAV、APE** 等常见格式。
4. **歌词与封面补全**：通过**插件化搜索源**搜索歌词 / 翻译 / 音译 / 封面与候选元数据，并写回本地文件；歌词支持**普通 LRC、增强型逐字歌词、TTML** 的展示、匹配、转换与写入。
5. **批量与双界面**：多选 / 批量匹配 / 批量编辑 / 批量重命名 / 批量响度分析 / 批量分享 / 批量删除；内置 **Miuix 与 SaltUI 两套界面**，切换即时生效。
6. **插件是 JS，跑在嵌入式运行时**：搜索源插件以 **JavaScript** 编写，运行在 Android 端嵌入式 **quickjs-ng** 运行时里；插件可声明"搜索信息 / 获取歌词 / 搜索封面 / 配置项"等能力，由宿主按 manifest 生成配置界面并处理结果。

**我的判断（未经实测）**：这是国内 Android 音乐爱好者生态里一个"**标签编辑 + 逐字歌词 + 插件化搜索源**"较完整的实现（1.4k★、6 贡献者），并已被多款第三方播放器列为**外部编辑**入口（光锥音乐、Salt Player、棱镜音乐等）。要注意三处：README 的"**维护取向**"章节明说**开发主要围绕维护者自身需求**，高度定制 / 过窄场景**可能不进主线**（更适合插件或 fork）；主仓**默认分支是 `master`**（阅读源码 / 提 PR 时注意）；**构建链路较重**（JDK 21 + NDK 29 + CMake + 子模块）。所有功能与描述**均照录 README，我未 clone、未安装、未运行、未编辑任何音频文件**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [Replica0110/Lyrico](https://github.com/Replica0110/Lyrico) |
| 描述 | `一个开源的 Android 音乐标签编辑器，支持标签搜索与编辑，并提供逐字歌词支持。灵感来源于 LDDC 和音乐标签。` |
| 文档 | 插件与使用文档站点 <https://replica0110.github.io/Lyrico/>（`docs` 模块，VitePress） |
| 许可证 | **Apache-2.0**（根 `LICENSE`，11,341 字节）；第三方组件各依其原许可（`THIRD_PARTY_NOTICES.md`） |
| 主语言 | **Kotlin**（shields.io `languages/top`，2026-11-24）；文件构成 675 项中 `.kt` 462、`.md` 68、`.xml` 47、`.json` 36 |
| 技术栈 | **Kotlin（Jetpack Compose）**；UI 用 **Miuix**（HyperOS 风格）与 **SaltUI**；标签读写用 **TagLib**；插件运行时 **quickjs-ng**；响度分析 **libebur128**；构建 Gradle（含 `lyrico-app` / `lyrico-audiotag` / `docs` 模块，含 `.gitmodules` 子模块） |
| 关注度 | **1,472 Star / 44 Fork / 3 关注**（ungh.cc，2026-11-24）；shields 报 1.5k Star / 42 Fork |
| 开放 Issue / 贡献者 | **17 开放 Issue**、**6 贡献者**（shields.io，2026-11-24） |
| 维护状态 | **2025-12-25 创建**；`pushedAt` 2026-11-17、`updatedAt` 2026-11-19（ungh）；`last-commit` 徽章 "november" |
| 默认分支 | **`master`**（注意：不是 `main`） |
| 发行版 | **21 Release**（未达 ungh 30 条上限，视为较完整；最新 **`v1.7.0`**，2026-10-19；另有 `v1.6.0` 2026-09-16、`v1.5.0` 2026-08-17、`v1.4.0`（搜索源插件系统）2026-06-16 …） |
| 体积 | **675 文件**（ungh 文件清单，属下界）；主体在 `lyrico-app/`（556）与 `docs/`（70）；顶层含 `README.md` / `LICENSE` / `THIRD_PARTY_NOTICES.md` / `build.gradle.kts` / `settings.gradle.kts` / `.gitmodules` |

## 使用前需要注意

- **⚠️ 默认分支是 `master`**：与多数仓库的 `main` 不同；阅读源码、比对差异或提交 PR 时**注意分支**（ungh 亦按 `master` 返回文件清单）。
- **⚠️ 构建链路较重**：需 **JDK 21 + Android NDK 29 + CMake 4.1.2 + GNU Make 4.x**，且**首次构建前须初始化子模块**（`git submodule update --init --recursive`）；Windows 建议用 Git for Windows 自带 Bash。**我未 clone、未构建、未验证是否可一遍编过**。
- **⚠️ 插件 = 运行第三方 JavaScript**：搜索源插件是 **JS**，跑在嵌入式 **quickjs-ng** 运行时；**插件来源与行为须自行甄别**（README 未承诺对插件做安全审计）。
- **⚠️ 维护取向偏"作者自用"**：README 明说开发主要围绕维护者自身需求，**不追求覆盖所有个性化场景**；高度定制 / 过窄需求**可能不进主线**，更适合插件 / 配置 / fork。
- **⚠️ 改写元数据有风险**：它**直接读写本地音频文件的标签**（含批量重命名 / 删除），**操作前务必备份音乐库**；误操作可能影响文件标签。
- **⚠️ 功能描述未实测**：README、Release 说明与"已适配播放器"列表**均照录，我未 clone、未安装、未运行、未编辑任何音频文件**。

## 什么时候会再看

- 需要在 **Android** 上**批量整理本地音乐标签 / 补全歌词（含逐字歌词）与封面**时
- 想参考"**Android 应用 + 嵌入式 JS 运行时（quickjs-ng）的插件化搜索源**"这种扩展设计时
- 想对照其他"**音乐 / 音频工具**"项目时（见"相关笔记"）

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [NonsPlayer](NonsPlayer-多音源跨平台音乐播放器与插件系统.md)：同为"**音乐工具 + 插件系统**"，但那是**多音源播放器**，本篇是**标签 / 歌词编辑器**——可对照两者在"播放"与"编辑"上的插件化取舍。
- [go-music-dl](go-music-dl-多平台音乐搜索与下载工具.md)：同为**音乐相关工具**，可对照"**获取音乐**"与"**整理本地音乐元数据**"的不同环节。

## 参考来源

- GitHub 仓库：<https://github.com/Replica0110/Lyrico>
- README：<https://github.com/Replica0110/Lyrico/blob/master/README.md>
- 许可证：<https://github.com/Replica0110/Lyrico/blob/master/LICENSE>
- 文档站：<https://replica0110.github.io/Lyrico/>
- Releases：<https://github.com/Replica0110/Lyrico/releases>
- 元数据来源：ungh.cc（`repos` / `releases` / `files`）与 shields.io 徽章，均于 2026-11-24 核验
