# snow-shot：跨平台的开源截图与录屏工具

> 记录一个 Windows / macOS 上的免费开源截图与录屏工具（`mg-chao/snow-shot`）：截图标注、滚动长截图、离线 OCR、贴图、录屏与录 GIF，用 C++/Qt + Rust 写成。三条先记住：**主程序是 GPL-3.0-or-later（仓库为多许可证，部分组件 Apache-2.0）**；**提供完整版与精简版 Snow Shot Mini 两条发布线**；**支持通过 MCP 被兼容的 AI 客户端调用**。

- 状态：草稿
- 最近核验：2026-12-01（阅读 `main` 分支 README（中 / 英）与 `LICENSE.md`、文件清单（5985 项）与 ungh / shields 元数据；**未下载、未安装、未运行**）
- 适用范围：需要在 Windows / macOS 上找截图 / 标注 / OCR / 录屏工具，或想参考"Qt + Rust 桌面应用"结构时

## 核心结论

**事实：它是跨平台的截图 + 录屏 + OCR 工具。** 面向 Windows 与 macOS，功能含：区域 / 窗口 / 显示器 / 延时截图与**滚动长截图**；箭头 / 形状 / 文字 / 序号 / 高亮 / 模糊等**标注**并能编辑已有图片；把图片或剪贴板内容**固定到其他窗口之上（贴图）**；**本地 OCR** 提取文字与识别二维码（在线服务可选翻译 / 表格 / AI 转换）；**录屏**可并入系统音频 / 麦克风、导出视频或 GIF / APNG / WebP；图片拼接 / 分割与全屏画布讲解。

**事实：技术栈是 C++/Qt + Rust，仓库为"多许可证"。** README 称用 C++ / Qt 与 Rust 构建；`LICENSE.md` 明确仓库按组件分别授权——`snow_shot/`、`snow_image/`、`snow-crates/`、`snow_rust_ffi/` 为 **GPL-3.0-or-later**，`ant_design_qt/`、`snow_draw_engine_qt/` 与 SIMD OCR crate 为 **Apache-2.0**；仓库级编排文件默认 GPL-3.0-or-later，SPDX 标识为 `GPL-3.0-or-later`。

**事实：有"完整版 / Mini 版"两条发布线。** **Snow Shot** 功能完整；**Snow Shot Mini** 保留截图、标注、贴图、录屏与手动文字识别，不含二维码、表格、Markdown / HTML / LaTeX、翻译等，OCR 模型按需下载；Mini 支持 Windows 与 Apple Silicon Mac。

**事实：分发渠道较全，且可接入 AI 工作流。** Windows 支持安装包 / 便携 ZIP、WinGet（`mg-chao.snow-shot`）、Scoop（`extras/snowshot`）；macOS 15+ 支持 DMG 与 Homebrew。README 还提到"按需开启 MCP，让兼容的 AI 客户端调用 Snow Shot 支持的工具"。

**事实：项目活跃、体量大。** 2025-02-26 创建，`pushedAt` 2026-11-29；ungh Release 达上限（≥30 条），最新 `v1.6.9_snow-shot`；仓库文件 **5985 项**，含 `snow_draw_engine_qt`、`snow_image_viewer`、`snow_rust_ffi`、`snow-crates` 等多个子模块；contributors 8 人。

**判断：它是"功能密度很高的一体化截图 / 录屏工具"，代价是体积与构建复杂度。** 近 6000 文件、多子模块、CMake + vcpkg + Rust FFI，构建门槛明显高于纯 Qt 或纯 Electron 的同类工具；换来的是一次装齐截图 / 标注 / OCR / 贴图 / 录屏。对普通用户它更像"开箱即用的成品"，对开发者它是一份"跨语言桌面工程"的参考。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [mg-chao/snow-shot](https://github.com/mg-chao/snow-shot) |
| 描述（API） | "Snow Shot is free, open-source screenshot software and a screen recording tool for Windows and macOS, with annotation, scrolling screenshots, offline OCR and image pinning. 免费开源截图软件，支持截图标注、滚动长截图、离线 OCR、贴图与录屏。" |
| 形态 | 跨平台桌面应用（Windows / macOS），C++/Qt + Rust |
| 许可证 | **GPL-3.0-or-later**（主程序；仓库为多许可证，`ant_design_qt/` 等为 Apache-2.0，详见 `LICENSE.md`） |
| 主语言 | **C++ 69.6%** |
| 界面语言 | 简体中文、繁體中文、English |
| 关注度 | ungh **7800 Star / 533 Fork / 17 关注** vs shields **7.9k / 540**；**7 open Issue、8 贡献者**（2026-12-01） |
| 创建 / 最近推送 | **2025-02-26 创建**；`pushedAt` **2026-11-29**、`updatedAt` 2026-11-29 |
| 默认分支 / Release | **`main`**；Release **≥30**（ungh 上限），最新 `v1.6.9_snow-shot` |
| 文件规模 | **5985 项**；含 `snow_draw_engine_qt`、`snow_image_viewer`、`snow_rust_ffi`、`snow-crates`、`ant_design_qt`、`cmake`、`vcpkg` 等 |
| 构建 | CMake + vcpkg + Rust（`git clone --recurse-submodules`）；官网 snowshot.top |

## 功能与形态

- **截图**：区域、焦点窗口、当前显示器、延时、滚动长截图。
- **标注**：箭头、形状、文字、序号、高亮、模糊；可编辑已有图片。
- **贴图**：把图片 / 剪贴板内容固定到其他窗口之上，可整理与恢复。
- **OCR**：本地识别文字与二维码；可选在线翻译、表格识别、AI 转换（在线服务需配置）。
- **录屏**：录制屏幕，并入系统音频 / 麦克风，导出视频或 GIF / APNG / WebP 动图。
- **图片处理**：拼接、分割、全屏画布讲解。
- **定制**：快捷键、工具栏、主题、导出选项；简体 / 繁體 / English 界面。
- **集成**：按需开启 MCP，供兼容的 AI 客户端调用其工具。
- **发布线**：Snow Shot（完整）与 Snow Shot Mini（精简，OCR 模型按需下载）。
- **安装**：Windows（安装包 / 便携 ZIP / WinGet / Scoop）、macOS 15+（DMG / Homebrew）。

## 使用前需要注意

- **⚠️ 未下载、未安装、未运行。** 本笔记仅基于 README、`LICENSE.md` 与元数据；功能表现、OCR 准确率、录屏性能均未验证。
- **⚠️ 许可证以 GPL-3.0-or-later 为主，属强传染许可。** 若基于其代码做衍生再分发，需遵循 GPLv3 的开放义务；仓库同时含 Apache-2.0 组件，**各目录许可不同，二次使用需逐个目录核对**（以其 `LICENSE.md` 与各 `COPYRIGHT` 为准）。
- **⚠️ 仓库体量大、构建链复杂。** 近 6000 文件、多子模块 + vcpkg + Rust FFI，自行从源码构建的成本明显高于一般桌面工具；README 也指向多份构建指南（Windows / macOS / ARM64）。
- **⚠️ 部分功能依赖"在线服务"。** 翻译、表格识别、AI 转换等需额外配置在线服务；纯离线场景请以"本地 OCR"为界。
- **⚠️ MCP 集成意味着可被 AI 客户端调用。** 开启后，兼容的 AI 客户端可调用其工具，请注意授权范围与本地数据暴露面。
- **⚠️ 关注度两源略有差异。** ungh **7800 / 533** vs shields **7.9k / 540**，均按 2026-12-01 快照。
- **⚠️ README 中徽章与相对链接已改写为纯文本或 https 绝对链接**（如 `snow_shot/COPYRIGHT`、`docs/…`、snowshot.top、LINUX DO 徽章等）。

## 什么时候会再看

- 需要在 Windows / macOS 上找**截图 + 标注 + 滚动长截 + 离线 OCR + 贴图 + 录屏**的一体化工具时；
- 想参考"**C++/Qt 主体 + Rust 加速（FFI）**"的桌面应用工程组织与子模块拆分时；
- 想对照"**桌面工具如何按需接入 MCP 供 AI 客户端调用**"时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同为"截图类桌面小工具"，平台与重心不同**：[tendedero：把截图与剪贴板挂在屏幕顶端的 macOS 小应用](tendedero-把截图与剪贴板挂在屏幕顶端的macOS小应用.md)——那是 **macOS** 的"截图 + 剪贴板挂顶端"小工具；本篇是 **Windows / macOS** 的**全功能截图 / 录屏套件**。可对照"**单一场景小工具**"与"**功能一体化套件**"两种定位。
- **都涉及"图像 / 格式处理"，一个是桌面套件、一个是网页工具**：[squoosh：浏览器内的图片压缩工具](squoosh-浏览器内的图片压缩工具.md)——那是**浏览器内**的图片压缩；本篇在**桌面**里做截图标注、拼接与导出。可对照"**网页轻量**"与"**桌面套件**"两类图像处理形态。
- **同为"原生跨平台桌面效率工具"，覆盖不同**：[kitty-tools：原生 macOS 与 Windows 的菜单栏效率工具箱](kitty-tools-原生macOS与Windows的菜单栏效率工具箱.md)——那是**菜单栏效率工具箱**；本篇是**截图 / 录屏专用工具**。

## 参考来源

- 项目仓库与 README（中 / 英）：https://github.com/mg-chao/snow-shot
- 许可证范围：https://github.com/mg-chao/snow-shot/blob/main/LICENSE.md
- 官网：https://snowshot.top
- 元数据（Star / Fork / Issue / 贡献者 / 时间 / 文件数 / 许可）：ungh.cc 与 img.shields.io，2026-12-01

以上信息核验于 2026-12-01，Star 数与版本都可能变化。**未下载、未安装、未运行**；功能描述为 README 自述，未复现验证，不构成使用建议。
