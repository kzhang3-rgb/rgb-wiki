# modureader：跨平台开源的电子书与 PDF 阅读器

> 记录这个**开源跨平台阅读器（默读 Modu Reader）**：整理书库，用标注、翻译、听书和 AI 读懂每一本书；也记下三个使用前要点：**GPL-3.0-or-later**、**基于 Anx Reader 分叉（并入 ReadAny 代码）**、以及**在线功能（AI / 翻译 / 听书 / 微信读书资料）需自备服务或联网**。

- 状态：草稿
- 最近核验：2026-11-24（阅读 `main` 分支 `README.md`、根 `LICENSE`（GPL-3.0 全文 34,722 字节）、文件清单（4924 项）与元数据、Release 列表；**未 clone、未构建、未安装、未导入任何书**）
- 适用范围：**跨平台**（Android / iOS / macOS / Windows / Linux / 原生鸿蒙）；**本地阅读无需 AI 账号**，在线功能按需选用

## 核心结论

**项目自述（事实）**：描述为 `An open-source, cross-platform ebook and PDF reader.`；README 自称"开源、跨平台的阅读器。整理书库，专注阅读，用标注、翻译、听书和 AI 读懂每一本书"，按 **GPL-3.0-or-later** 发布，**基于 Anx Reader，并包含 ReadAny 的相关代码**（原项目版权与许可均保留）。

**四个最该记住的点：**

1. **多格式书库 + 扫描书重排 + 离线 OCR**：支持 EPUB、PDF、MOBI、AZW3、FB2、TXT、Markdown、文字 UMD；扫描 PDF 可**离线 OCR**（轻量模型在设备上运行，下载后离线可用）并重排；**原页与文字对照**阅读；可批量导入或从 WebDAV 远程书库下载，也能迁移 ANX Reader 备份。
2. **阅读与标注**：自由排版（字体 / 粗细 / 间距 / 页边距、翻页与滚动、浅深色与 OLED / 墨水屏模式）、**竖排阅读**、CSS 自定义样式；划词工具（复制 / 标注 / 翻译 / 查询 / 交 AI）、高亮与笔记（按书 / 章回顾，导出 Markdown / TXT / CSV）、综合查询（可导入 MDX、StarDict 词典离线查词）。
3. **翻译与听书**：**逐段翻译**（语种翻译与文言 / 现代汉语互译分别设置，仅译文或原文对照，可独立调译文字体）；**听书**支持系统朗读、Edge TTS、小米 MiMo、OpenAI 兼容服务与 DashScope，语速 0.1～4.0 倍。
4. **AI 阅读 + 跨设备同步 + 插件体系**：接入**自己的 AI 服务**做解释选文 / 总结章节 / 梳理论证 / 追踪人物 / 生成思维导图，可自定义阅读技能；用**自建 WebDAV 或 S3 兼容存储**同步书籍 / 笔记 / 书签 / 阅读位置；**插件**独立维护在 [modu-plugin](https://github.com/sobranie2406/modu-plugin)，需审核上架并校验签名（本机"开发者调试"默认关闭）。

**我的判断（未经实测）**：这是"**本地优先 + 多平台**"的阅读器里功能面较宽的一个——**把扫描书 OCR 重排、逐段翻译、听书、AI 阅读、跨设备同步都收进一个 App**，且强调"本地阅读无需 AI 账号"。三点提醒：授权是 **GPL-3.0-or-later（强 copyleft）且来源多元**（基于 Anx Reader、含 ReadAny，用到 / 再分发需逐项确认）；**多数高级能力（AI / 翻译 / 部分 TTS / 微信读书资料 / 同步）依赖联网或你自备的服务端点**；它是**较年轻的项目**（2026-09 创建，24 位贡献者）。所有功能与描述**均照录 README，我未 clone、未构建、未安装、未导入任何书实测**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [sobranie2406/modureader](https://github.com/sobranie2406/modureader) |
| 描述 | `An open-source, cross-platform ebook and PDF reader.` |
| 许可证 | **GPL-3.0-or-later**（根 `LICENSE`，GPLv3 全文 34,722 字节）；README 注明**基于 Anx Reader**、含 **ReadAny** 代码；shields `license` 报 `not identifiable by github`（因是 `-or-later` 变体） |
| 主语言 | **Dart 86.4%**（shields.io `languages/top`，2026-11-24） |
| 技术栈 | **Flutter / Dart** 跨平台（Android / iOS / macOS / Windows / Linux / 原生鸿蒙）；**插件脚本运行时**（独立仓库 `modu-plugin`）；OCR 采用设备端轻量模型 |
| 关注度 | **286 Star / 22 Fork / 0 关注**（ungh.cc，2026-11-24）；shields 报 304 Star / 24 Fork |
| 开放 Issue / 贡献者 | **2 开放 Issue**、**24 贡献者**（shields.io，2026-11-24） |
| 维护状态 | **2026-09-05 创建**；`pushedAt` 2026-11-20、`updatedAt` 2026-11-20（ungh） |
| 默认分支 | `main` |
| 发行版 | **≥30 Release**（ungh 上限，属下界）；ungh 列表首条 **`v1.3.9`**（2026-11-13），`shields v/release` 报 **`v1.3.11`**（README 亦提到 Linux "从 1.3.11 起"） |
| 体积 | **4924 文件**（ungh 文件清单，属下界）；顶层含 `README.md` / `README_EN.md` / `LICENSE` / `UPSTREAM.md` / `NOTICE` / `CONTRIBUTING_zh.md` / `docs/` |

## 使用前需要注意

- **⚠️ 授权是 GPL-3.0-or-later（强 copyleft）且多来源**：可自由使用 / 修改，但**分发衍生作品须同样以 GPLv3 开源**；它**基于 Anx Reader 且并入 ReadAny 代码**，用到 / 再分发时请逐项确认各来源许可（仓库内有 `LICENSES/` 与 `UPSTREAM.md`、`NOTICE`）。
- **⚠️ 部分功能依赖联网或自备服务**：本地阅读无需 AI 账号，但 **AI 阅读 / 逐段翻译 / 部分听书（Edge TTS / OpenAI 兼容 / DashScope）/ 微信读书资料** 需联网或你自备服务端点，届时书稿内容可能**发送给所选服务**；离线 / 合规要求高时需自行评估。
- **⚠️ 同步依赖自建存储**：跨设备同步要**自己的 WebDAV 或 S3 兼容存储**，不是开箱即用的官方云。
- **⚠️ 插件可携带较广权限**：插件独立更新，经审核的插件可声明**更广权限与资源额度**；本机"开发者调试"默认可临时装**未审核包**（关闭调试或重启后清除）——**注意来源与签名**。
- **⚠️ 跨平台包多、项目较年轻**：**24 贡献者**、2026-09 创建；Mac / Windows / Linux 分架构分发（Linux 从 1.3.11 起为 Debian 13 x64 / ARM64 `.deb` 与 Arch x64 AppImage），**各渠道安装包来源与完整性请自行确认**。
- **⚠️ 未实测**：**未 clone、未构建、未安装、未导入任何书**，所有功能均照录 README。

## 什么时候会再看

- 想找"**本地优先、跨平台、还带扫描书 OCR + 翻译 + 听书 + AI**"的一体化阅读器时
- 想参考"**导入各阅读器备份（如 ANX Reader）/ 用自建 WebDAV / S3 同步**"这类数据迁移与同步的做法时
- 想对照其他"**开源阅读 / 电子书**"项目时（见"相关笔记"）

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [epublib](epublib-读写EPUB的Java库.md)：同处"**电子书 / EPUB**"主题，可对照"**完整阅读器 App**"与"**底层 EPUB 读写库**"的分工。
- [abts](abts-把B站当有声书库的安卓听书播放器.md)：同为"**开源免费的内容消费 App**"，可对照"**阅读（EPUB）**"与"**听书（B 站音频）**"两种形态；两者都做了离线与进度管理。
- [realtime-tex](realtime-tex-毫秒级实时LaTeX排版库.md)：同为"**文本排版**"相关——本篇做**书籍重排（含扫描书 OCR 后重排）**，那篇做**实时 LaTeX 排版**，可对照两者对"版式"的处理目标。
- [yuyue（语阅）：本地优先的读书与听书阅读器](yuyue-本地优先的读书与听书阅读器.md)：同为"**跨平台开源电子书阅读器**"，两者都做 EPUB / PDF 多端阅读；差异在那篇额外整合**听书（TTS 含声音克隆）+ 笔记导出 + AI 书伴 + 自备网盘同步**，且用 **Rust 核心 + 各端原生 UI**。可对照"**阅读器**"与"**读听记一体 + 本地优先**"。

## 参考来源

- GitHub 仓库：<https://github.com/sobranie2406/modureader>
- 插件仓库：<https://github.com/sobranie2406/modu-plugin>
- Release 列表：<https://github.com/sobranie2406/modureader/releases>
- 元数据来源：ungh.cc（`repos` / `releases` / `files`）与 shields.io 徽章，均于 2026-11-24 核验
