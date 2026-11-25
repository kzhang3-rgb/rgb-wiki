# goku-image-to-svg-tool：位图转 SVG 的 Streamlit 工具

> 记录这个把 Vecto（.NET 矢量化引擎）包成 **Streamlit Web 界面**的图片转 SVG 工具；也记下三个使用前要点：**MIT 许可**、**随仓库分发第三方单文件二进制 `tools/vecto`（linux-x64）**、以及**仓库自 2026-08-21 后无代码推送、0 个 Release**。

- 状态：草稿
- 最近核验：2026-11-24（阅读 `main` 分支 `README.md`、根 `LICENSE`（MIT 全文 1,069 字节）、文件清单（34 项）与顶层结构（`streamlit_app.py`、`i18n.py`、`utils.py`、`pages_content/`、`locales/`、`tools/`、`tests/`）、ungh.cc / shields.io 元数据、Release 列表；**未 clone、未安装、未运行、未转换任何图片**）
- 适用范围：**本地运行（Python + Streamlit）或 Streamlit Community Cloud 免费托管**；仓库内 `tools/vecto` 为 **v0.4.2 linux-x64** 单文件引擎

## 核心结论

**项目自述（事实）**：描述为 `🐵 A Streamlit image-to-vector tool powered by the Vecto engine — upload PNG/JPG and get clean, editable SVG with live side-by-side preview. 基于 Vecto 引擎的图片转 SVG 工具:上传位图自动矢量化,分割视图对比,导出 SVG/PNG。` 一句话——**给 Vecto 命令行引擎套一层 Streamlit Web 界面，上传位图即得可编辑 SVG**。

**四个最该记住的点：**

1. **它只是"壳"**：矢量化核心是第三方 **Vecto**（作者 DanielMevit，**.NET / MIT**，用 ImageSharp 解码 + 多边形拟合生成矢量路径）；本项目负责 **Web 交互、参数透传、三视图对比与导出**。
2. **交互式界面**：上传即自动 trace；右栏参数（调色板 / 风格 / 细节）**与 Vecto CLI 对齐**，改动即时重转；支持**滑块对比**原图 / 矢量 / 分割视图；可导出 **SVG** 或按倍率渲染 **PNG**。
3. **随仓库分发二进制**：README 称"**单文件二进制引擎随仓库分发（`tools/vecto`，v0.4.2 linux-x64），一条命令跑起来**"，即仓库内**包含一个预编译的第三方可执行文件**。
4. **中英双语 + 可云端部署**：界面支持中英切换；可部署到 **Streamlit Community Cloud**（README 附在线入口 <https://image-to-svg.streamlit.app>）。

**我的判断（未经实测）**：这是一个**薄壳项目**——价值集中在"**把命令行引擎变成开箱即用的 Web 交互**"，代码量很小（**34 个文件**、`.py` 14 个）。三条需要留意的点：**仓库内直接分发一个预编译二进制**（`tools/vecto`，且标注为 **linux-x64**，非 Linux 环境需自行从上游下载对应平台版本）；**项目活跃度低**——`pushedAt` 停在 **2026-08-21**、**0 个 Release**（README 末尾标注 "Last updated: 2026-08-21"），而 `updatedAt` 显示 2026-11-24（更可能是 star / 元数据变化而非代码更新）；**引擎是上游项目**，能力与许可以上游 Vecto 为准。授权为 **MIT（宽松）**。所有功能与描述**均照录 README，我未 clone、未安装、未运行、未转换任何图片**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [goku-open/goku-image-to-svg-tool](https://github.com/goku-open/goku-image-to-svg-tool) |
| 描述 | `🐵 A Streamlit image-to-vector tool powered by the Vecto engine — upload PNG/JPG and get clean, editable SVG with live side-by-side preview. 基于 Vecto 引擎的图片转 SVG 工具:上传位图自动矢量化,分割视图对比,导出 SVG/PNG。` |
| 在线入口 | <https://image-to-svg.streamlit.app>（README 提供的推荐在线使用入口） |
| 许可证 | **MIT**（根 `LICENSE`，MIT 全文 1,069 字节）；README 注明"Vecto 引擎 © Daniel Mevit" |
| 主语言 | **Python 100.0%**（shields.io `languages/top`，2026-11-24）；文件构成 34 项中 `.py` 14、`.png` 6、`.json` 3、`.svg` 2、`.md` 2、`.jpg` 1 |
| 技术栈 | **Python + Streamlit**；通过 `subprocess` 调用仓库内 **`tools/vecto`**（v0.4.2 linux-x64）；矢量化核心 **Vecto（.NET, MIT）** |
| 关注度 | **358 Star / 25 Fork / 2 关注**（ungh.cc，2026-11-24）；shields 报 358 Star / 25 Fork |
| 开放 Issue / 贡献者 | **5 开放 Issue**、**1 贡献者**（shields.io，2026-11-24） |
| 维护状态 | **2026-08-17 创建**；`pushedAt` **2026-08-21**、`updatedAt` 2026-11-24（ungh）；`last-commit` 徽章 "august"（**代码约 3 个月未推送**） |
| 默认分支 | `main` |
| 发行版 | **0 Release**（ungh 返回空；README 末尾自标 "Last updated: 2026-08-21T10:30:08+08:00"） |
| 体积 | **34 文件**（ungh 文件清单，属下界）。顶层含 `README.md` / `README_EN.md`、`streamlit_app.py`、`i18n.py`、`utils.py`、`pages_content/`、`locales/`、`tools/`、`tests/`、`.devcontainer/`、`requirements.txt` |

## 使用前需要注意

- **⚠️ 仓库内分发预编译二进制**：`tools/vecto` 是**随仓库提供的单文件可执行引擎**（README 标为 **v0.4.2 linux-x64**）。**二进制来源 / 完整性我未核验**，非 Linux 平台需从上游 [Vecto Releases](https://github.com/DanielMevit/Vecto/releases) 自行获取对应版本；使用前建议自行校验来源。
- **⚠️ 项目活跃度低**：`pushedAt` 停在 **2026-08-21**、**0 个 Release**、**1 贡献者**；README "Last updated" 也停在 2026-08-21。虽然 `updatedAt` 显示 2026-11-24，但更可能来自 star / 元数据变化，**代码长期无更新**（**我未核实更新时间差异的原因**）。
- **⚠️ 核心能力来自上游**：矢量化质量、参数语义与许可**取决于 Vecto 引擎**；它 `pushedAt` 若变化、或引擎不同版本行为不同，本项目表现也会随之变化。
- **⚠️ 云部署会处理你的图片**：README 提供 **Streamlit Community Cloud 在线入口**——在线使用时**你的上传图片会离开本机**到托管环境；**离线 / 隐私敏感场景请本地运行**。
- **⚠️ 输入格式与体积**：README 称支持 PNG / JPG / BMP / GIF / TGA / TIFF / WebP / PBM / PPM；并自述"实测单次转换峰值 60~490 MB"内存占用，大图需留意资源。
- **⚠️ 单贡献者项目**：**358★ / 1 贡献者 / 5 开放 Issue**，社区兜底有限。

## 什么时候会再看

- 想**快速把位图转成可编辑 SVG**、又不想敲命令行时（本地跑或在线用）
- 想参考"**把 CLI 引擎包成 Streamlit 交互页**"（含双语、在线对比、导出）这种薄壳做法时
- 想对照其他"图像处理 / SVG 生成"工具时（见"相关笔记"）

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [ai-image-manager](ai-image-manager-本地优先的AI照片管理器.md)：同为"**图像处理**"工具（本篇是位图 → SVG 的矢量转换，那篇是照片管理与 AI 检索），可对照"Streamlit Web"与"Electron 桌面"两种形态。
- [svg-diagram](svg-diagram-手写SVG图表的Agent技能与linter.md)：那聚焦"**手写 / 生成 SVG 图表**"，本篇聚焦"**把位图自动矢量化成 SVG**"——可对照 SVG 的两条来源路径。
- [image-prompt-reverse](image-prompt-reverse-Codex图片反推提示词技能.md)：那是"**图片 → 提示词**"的逆向，本篇是"**位图 → 矢量**"的转换——同属"从一张图出发产出另一种表示"。

## 参考来源

- GitHub 仓库：<https://github.com/goku-open/goku-image-to-svg-tool>
- README：<https://github.com/goku-open/goku-image-to-svg-tool/blob/main/README.md>
- 上游引擎 Vecto：<https://github.com/DanielMevit/Vecto>
- 元数据来源：ungh.cc（`repos` / `releases` / `files`）与 shields.io 徽章，均于 2026-11-24 核验
