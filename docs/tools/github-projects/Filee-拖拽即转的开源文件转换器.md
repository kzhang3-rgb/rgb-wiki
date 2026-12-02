# Filee：拖拽即转的开源文件转换器

> 记录一个"按住快捷键、把文件拖到光标旁格式环上即可转换"的开源文件转换器（`KnifeLemon/Filee`）：支持约 263 种格式、离线本地转换、不依赖 Office，MIT 许可，用 C#/.NET 10 写成。三条先记住：**核心交互是"光标处的格式环（donut），拖拽投放"**；**大部分格式开箱即用，个别格式需按需下载可选引擎**；**文件不上传、无遥测**。

- 状态：草稿
- 最近核验：2026-12-01（阅读 `main` 分支 README 与 LICENSE、文件清单（1590 项）与 ungh / shields 元数据；**未下载、未安装、未运行**）
- 适用范围：需要在 Windows / macOS / Linux 上做**本地文件格式转换**，或想参考"拖拽式桌面转换器"的交互与引擎设计时

## 核心结论

**事实：它是一种"拖拽即转"的文件转换器。** 使用方式为：按住快捷键（Windows `Ctrl`、macOS `Option`）拖动文件，光标处弹出只包含"适用格式"的**格式环（donut）**，把文件拖到目标格式上即开始转换；不打开独立窗口。

**事实：覆盖面很广，且强调离线、不依赖 Office。** 描述称支持约 **263 种格式**（README 正文又写作"270 formats"），涵盖图片、矢量、PDF、文档、表格、演示、HWP/HWPX、文本、电子书、音视频、字幕、压缩包、CAD、字体、数据、3D 模型、地理矢量等；**多数格式开箱即用，无需 Office / Hancom Office / LibreOffice**，少数需按需下载可选引擎（Ghostscript、LibreOffice、Pandoc、calibre、FFmpeg）。

**事实：强调本地与隐私。** README 明确"文件在你自己的电脑上转换、从不上传"，无遥测；联网仅用于：检查更新（`api.github.com`）、按需下载更新与转换引擎 / OCR 语言包、点击链接时打开浏览器。

**事实：技术栈是 C#/.NET，工程化程度高。** 用 **.NET 10 SDK** 构建，跨 Windows / macOS / Linux；含 `src`、`tests`、`installer`、`docs`、`skills`、`build` 等目录；有 CI、CODE_OF_CONDUCT、CONTRIBUTING、SECURITY、CHANGELOG、THIRD-PARTY-NOTICES；发布由 GitHub Actions 流水线构建，Windows 发布用 Certum 开源签名证书签名。

**事实：热度很高、成长快。** 2026-09-29 创建，`pushedAt` 2026-11-29；ungh Release 达上限（≥30 条），最新 `v2.5.0`；**约 3.26 万 Star、1874 Fork、72 贡献者**；README 引用 Trendshift"C# 周榜 / 日榜第 1"与 HelloGitHub 推荐。

**判断：它把"格式转换"从"选软件、开窗口、选格式"简化成"拖一下就完"，再加上"离线 + 不依赖 Office"，正好命中常见痛点。** 主要代价是：少数格式依赖可选引擎（首次用到才下载）、macOS 版仍是 preview、部分文档 / 电子书格式的能力边界受第三方引擎约束。仓库还带 `skills/` 目录，可能面向 AI 技能集成，具体未展开核对。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [KnifeLemon/Filee](https://github.com/KnifeLemon/Filee) |
| 描述（API） | "Free, open-source file converter. Convert 263 formats offline by drag & drop … No upload, no Office needed." |
| 形态 | 跨平台桌面应用（Windows 10/11、Linux x64/ARM64、macOS 13+ preview），C#/.NET 10 |
| 许可证 | **MIT**（`LICENSE`；捆绑第三方组件各自许可，见 `THIRD-PARTY-NOTICES.md`） |
| 主语言 | **C# 98.5%** |
| 界面语言 | 20+ 种（含简体 / 繁體中文、英日韩、阿拉伯语 / 波斯语 RTL 等） |
| 关注度 | ungh **32642 Star / 1874 Fork / 62 关注** vs shields **33k / 1.9k**；**171 open Issue、72 贡献者**（2026-12-01） |
| 创建 / 最近推送 | **2026-09-29 创建**；`pushedAt` **2026-11-29**、`updatedAt` 2026-11-30 |
| 默认分支 / Release | **`main`**；Release **≥30**（ungh 上限），最新 `v2.5.0` |
| 文件规模 | **1590 项**；`src`、`tests`、`installer`、`docs`、`skills`、`build` |
| 作者 / 签名 | 由 Myeonggu Kim（KnifeLemon）开发；Windows 发布用 Certum 开源签名证书签名（2.0.0 之前未签名） |

## 功能与形态

- **核心交互**：按住键 + 拖文件 → 光标处**格式环**只显示适用格式 → 拖入即转。
- **浏览器直拖**：可把图片、文件链接或下载项从 Chrome / Edge / Firefox / Safari 拖入转换。
- **按类型的工具条**：可为每个文件类型排布工具条并设预设（质量 / 尺寸 / DPI、PDF 页与压缩、音视频、输出目录与文件名）。
- **预设画廊**：从 filee.sh/presets 安装他人分享的预设，也可导出分享自己的。
- **批量与多步**：多文件并行；自动串联多步路由（如 HWP → HWPX → DOCX）。
- **监视文件夹**：对落入指定文件夹的文件自动转换。
- **其他入口**：右键菜单、快捷键、投放区与 `filee` 命令行。
- **可选引擎**：Ghostscript / LibreOffice / Pandoc / calibre / FFmpeg，按需下载。
- **安装**：Windows（安装包 / 便携 ZIP / WinGet / Microsoft Store）、macOS 13+ preview、Linux x64/ARM64。

## 使用前需要注意

- **⚠️ 未下载、未安装、未运行。** 本笔记仅基于 README 与元数据；"263 / 270 格式"、"离线转换"、转换质量与稳定性均未验证。
- **⚠️ "270 格式"里有一部分依赖可选第三方引擎。** README 用上标标出需引擎的格式（¹ Ghostscript、² LibreOffice、³ Pandoc、⁴ calibre、⁵ FFmpeg），**首次用到才下载**；因此"离线"指的是"不上传文件"，但部分转换仍需先联网取引擎。
- **⚠️ 平台成熟度不同。** Windows 为主；Linux 有 x64/ARM64（Ubuntu 22.04+，拖拽手势需 X11，Wayland 下受限）；**macOS 仍是 preview 且未公证**，首次启动需手动放行。
- **⚠️ Windows 上有已知启动问题与缓解手段。** README 提到在过旧的 Win10 或支持 CET（硬件强制栈保护）的机器上可能"无窗口无报错"直接退出，需装最新累积更新，或用 `Set-ProcessMitigation` 单独为 Filee 关闭该保护。**该命令会修改本机进程缓解设置，请自行判断是否执行。**
- **⚠️ 涉及专有 / 受限格式时能力受引擎约束。** 文档、电子书、HWP 等格式的转换依赖第三方引擎与其许可，能力边界与合法性由这些引擎决定。
- **⚠️ 关注度两源略有差异。** ungh **32642 / 1874** vs shields **33k / 1.9k**，均按 2026-12-01 快照；171 open Issue 较多。
- **⚠️ README 中大量徽章与相对链接已改写为纯文本或 https 绝对链接**（如 `LICENSE`、`docs/…`、filee.sh、Trendshift、HelloGitHub 徽章、各语言 README 链接等）。

## 什么时候会再看

- 需要一个**本地、离线、拖拽即用**的文件格式转换器，且不想装 Office / LibreOffice 时；
- 想参考"**光标处格式环 + 拖拽投放**"这种交互范式时；
- 想参考"**核心转换开箱即用、重引擎按需下载**"的桌面应用分层设计（含多语言 README、引擎清单 JSON）时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同为"文件格式转换"，面向对象不同**：[markitdown：文件转 Markdown 工具](markitdown-文件转Markdown工具.md)——那是把多种文件**转成 Markdown**（面向 LLM / 文本消费）；本篇是**通用格式互转**（图片 / 文档 / 音视频等）。可对照"**单一目标格式**"与"**多向互转**"两类转换工具。
- **同为"本地文档 / 格式处理工具"，窄专与宽泛不同**：[pdf-manage：免费开源的 Windows PDF 工具箱（纸序 PDF）](pdf-manage-免费开源的Windows-PDF工具箱纸序PDF.md)——那是**聚焦 PDF 的 Windows 工具箱**；本篇是**跨格式的通用转换器**（PDF 只是其中一类）。可对照"**垂直深耕**"与"**横向铺开**"。
- **都涉及"图片 / 格式处理"，形态不同**：[squoosh：浏览器内的图片压缩工具](squoosh-浏览器内的图片压缩工具.md)——那是**浏览器内**的图片压缩工具；本篇是**桌面**的全格式转换器（含图片）。可对照"**网页轻量**"与"**桌面套件**"。

## 参考来源

- 项目仓库与 README：https://github.com/KnifeLemon/Filee
- 许可证：https://github.com/KnifeLemon/Filee/blob/main/LICENSE
- 官网：https://filee.sh
- 元数据（Star / Fork / Issue / 贡献者 / 时间 / 文件数 / 许可）：ungh.cc 与 img.shields.io，2026-12-01

以上信息核验于 2026-12-01，Star 数与版本都可能变化。**未下载、未安装、未运行**；功能与格式覆盖为 README 自述，未复现验证，不构成使用建议。
