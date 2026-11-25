# realtime-tex：毫秒级实时 LaTeX 排版库

> 记录这个 **Rust 写的实时 LaTeX 排版库（rtex）**：当你敲键时**只重排正在编辑的那一段**、约 **1 毫秒**把新行交回编辑器，且用的是**未经修改的 LuaTeX**，因此结果与一次完整 LuaLaTeX 编译完全一致；也记下三个使用前要点：**MIT**、**只支持 LuaLaTeX（不含 pdfLaTeX / XeLaTeX）**、以及**API / C ABI / 显示列表格式在 0.1 之前仍可能变动**。

- 状态：草稿
- 最近核验：2026-11-24（阅读 `main` 分支 `README.md`、根 `LICENSE`（MIT 全文 1,101 字节）、文件清单（316 项）与元数据、Release 列表；**未 clone、未安装 TeX Live、未构建、未在编辑器中试用**）
- 适用范围：**库 / 编辑器插件**（Linux / macOS / Windows）；需 **TeX Live 的 LuaLaTeX**（2021 起的内核）；可作 **Rust crate / C 库（`include/rtex.h`）/ JSON-lines 子进程**嵌入

## 核心结论

**项目自述（事实）**：描述为 `Realtime TeX: re-typesets only the paragraph you edit in ~1 ms with an unmodified LuaTeX. Exact, embeddable.`；README 标语为"**See your LaTeX document update as you type, in about a millisecond, without leaving LuaLaTeX**"，方法源自 Clemens Lode 的 TUG 2026 论文 *Real-Time LuaTeX: Recompiling Large Documents in 1 ms*。

**四个最该记住的点：**

1. **核心做法是"只重排当前段落"**：敲键时由一个已加载你 preamble 的 **LuaLaTeX 进程**只重排你正在编辑的那一段（≈1 ms 返回新行）；一次**完整编译在后台补上真正全局的部分**——分页、浮动体、目录、引用与文献。
2. **结果精确、等同完整编译**：与 LuaLaTeX 输出"**同样的换行、同样的字形、同样的位置，精确到 1/65536 pt**"；导出的 PDF 与常规 LuaLaTeX 构建相同；关键是它**使用 TeX Live 中未经修改的 LuaTeX**。
3. **两种使用 / 嵌入方式**：① 开箱即用的 **VS Code 扩展**（Realtime TeX，市场安装，首次使用时自动装好 rtex，必要时装一个最小 TeX Live，快捷键 `Ctrl+Alt+V` / `Cmd+Alt+V`）；② 作为**库**嵌入自己的编辑器——Rust crate、C 库（`include/rtex.h`）或 `rtex serve` 的 **JSON-lines 子进程**；编辑器通过 **display lists**（字形 + 精确位置）绘制，TikZ 等无法用显示列表描述的内容随附 PDF。
4. **性能（README 基准，4 vCPU 云 VM）**：一行 **0.50 ms**、四行 **~1.1 ms**、十行 **~1.8 ms**，且**与文档长度无关**（只与段落有关）；对照 Typst 0.15.1（10 页 19 ms ～ 300 页 455 ms）与一次完整 LuaLaTeX 运行（0.5～1.7 s）。

**我的判断（未经实测）**：这是"**在纯 LaTeX 上做实时预览**"的一个精巧方向——**不换引擎、不改 LuaTeX**，只在"段落级"做增量重排、把全局留给后台，因此能同时拿到"快"和"与最终 PDF 一致"。三点提醒：**只支持 LuaLaTeX**（不收 pdfLaTeX / XeLaTeX）；**字体设置会显著影响速度**（`fontspec` 默认 OpenType shaping 会让长段落慢 **4–5 倍**）；**版本仅 `0.0.8`，作者明说 0.1 前 API、C ABI 与显示列表格式仍可能变**。所有内容**均照录 README，我未 clone、未装 TeX Live、未构建、未在编辑器里实测**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [HenryXiaoYang/realtime-tex](https://github.com/HenryXiaoYang/realtime-tex) |
| 描述 | `Realtime TeX: re-typesets only the paragraph you edit in ~1 ms with an unmodified LuaTeX. Exact, embeddable.` |
| 许可证 | **MIT**（根 `LICENSE`，MIT 全文 1,101 字节）；README 注：论文基准（vendored 于 `bench/upstream/`）保留其自有 MIT 许可 |
| 主语言 | **Rust 98.0%**（shields.io `languages/top`，2026-11-24） |
| 技术栈 | **Rust** 主体 + **未经修改的 TeX Live LuaTeX**（LuaLaTeX）；提供 **C ABI（`include/rtex.h`）**、JSON-lines 子进程、Rust crate；配 **VS Code 扩展**（独立仓库 `realtime-tex-vsc-plugin`）；发布预编译二进制 |
| 关注度 | **297 Star / 28 Fork / 2 关注**（ungh.cc，2026-11-24）；shields 亦报 297 Star / 28 Fork |
| 开放 Issue / 贡献者 | **3 开放 Issue**、**7 贡献者**（shields.io，2026-11-24） |
| 维护状态 | **2026-10-07 创建**；`pushedAt` 2026-11-22、`updatedAt` 2026-11-23（ungh） |
| 默认分支 | `main` |
| 发行版 | **7 Release**；最新 **`v0.0.8`**（2026-11-22）——每个 Release 附多平台预编译二进制（Linux x86_64 / arm64、macOS Apple silicon / Intel、Windows x86_64） |
| 体积 | **316 文件**（ungh 文件清单，属下界）；顶层含 `README.md` / `README.zh-CN.md` / `LICENSE` / `CHANGELOG.md` / `include/rtex.h` / `docs/` / `bench/` |

## 使用前需要注意

- **⚠️ 只支持 LuaLaTeX**：README 明确**仅 LuaLaTeX（不含 pdfLaTeX 与 XeLaTeX），需 2021 或更新的 LaTeX 内核**；它跑的是 TeX Live 的 LuaTeX，**你仍需自备一个带 LuaLaTeX 的 TeX Live**（扩展会帮你装一个最小版）。
- **⚠️ 授权是 MIT**：可自由使用 / 修改 / 分发；注意 `bench/upstream/` 内 vendored 的上游基准保留其自有 MIT 许可。
- **⚠️ 版本早期、接口未冻结**：最新仅 **`v0.0.8`**，README 明说**在 0.1 之前 API、C ABI 与显示列表格式都可能变动**——要嵌入自己的编辑器需接受这点。
- **⚠️ 字体设置影响速度**：README 指出 `fontspec` 默认的 OpenType shaping 会让长段落比 TFM 字体或 `Renderer=Basic` **慢 4–5 倍**，对速度敏感需按文档调整。
- **⚠️ 需要联网下载 / 自备工具链**：从源码构建需 **Rust**，脚本会下载一个最小 TeX Live（**约 15 分钟**，Windows 上需在 Git Bash 运行）；VS Code 扩展为**独立仓库**（`realtime-tex-vsc-plugin`）。
- **⚠️ 未实测**：**未 clone、未安装 TeX Live、未构建、未在编辑器里试用**；所有性能数字均引自 README 基准。

## 什么时候会再看

- 想在 **VS Code / 自己的编辑器里做"边写边看"的 LaTeX 实时预览**、又要求**与最终 PDF 完全一致**时
- 想参考"**只重排当前段落 + 后台补全全局**"这种增量排版思路，或"**未改动引擎以换取结果一致性**"的工程取舍时
- 想对照其他"**文本 / 文档排版与编辑**"项目时（见"相关笔记"）

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [modureader](modureader-跨平台开源的电子书与PDF阅读器.md)：同为"**文本排版**"主题——本篇做 **LaTeX 段落的实时重排**，那篇做**书籍（含扫描书 OCR 后）的重排**，可对照两者对"版式"的不同目标。
- [Markpad](Markpad-轻量跨平台Markdown查看与编辑器.md)：同为"**文档编辑 / 预览**"方向，可对照"**LaTeX 实时排版**"与"**Markdown 查看编辑**"两类编辑体验的实现差异。

## 参考来源

- GitHub 仓库：<https://github.com/HenryXiaoYang/realtime-tex>
- VS Code 扩展源码：<https://github.com/HenryXiaoYang/realtime-tex-vsc-plugin>
- Release 列表：<https://github.com/HenryXiaoYang/realtime-tex/releases>
- 方法出处：Clemens Lode，*Real-Time LuaTeX: Recompiling Large Documents in 1 ms*（TUG 2026）
- 元数据来源：ungh.cc（`repos` / `releases` / `files`）与 shields.io 徽章，均于 2026-11-24 核验
