# Markpad：轻量跨平台 Markdown 查看与编辑器

> 记录它"**像记事本一样轻、像 Markdown 一样雅**"的桌面定位——Tauri + SvelteKit、内置 VS Code 版 Monaco 编辑器，也记下三个使用前要点：**`.deb` / `.rpm` 装完只能手动升级**、**签名 / 公证情况需自核**、以及**仓库承认用 AI 工具辅助开发**。

- 状态：草稿
- 最近核验：2026-11-24（阅读 `master` 分支 `README.md`、根 `LICENSE`（BSD-3-Clause 全文 1,496 字节）、文件清单（394 项）与顶层文件、Release 列表、ungh.cc / shields.io 元数据；**未 clone、未安装、未运行**）
- 适用范围：**桌面端**（Windows / macOS / Linux）；含 Windows 安装版与免安装版、macOS 通用 `.dmg`、Linux `.AppImage` / `.deb` / `.rpm` / Snap

## 核心结论

**项目自述（事实）**：描述为 `The Notepad equivalent for Markdown`，README 副标题 `Light as Notepad, elegant as Markdown.` 一句话——**一个轻量、极简的跨平台 Markdown 查看器与文本编辑器**。

**四个最该记住的点：**

1. **"读"一侧很全**：GitHub 风格渲染 + 代码高亮、**KaTeX 数学**与 **Mermaid 图表**、跟随滚动的**目录（TOC）**、按标题折叠、**Zen 模式**、缩放与自定义排版、**可导入 VS Code 主题**。
2. **"写"一侧用 VS Code 内核**：编辑器是 **Monaco（VS Code 编辑器）并支持 Vim**；有**分栏视图 + 可选逐行滚动同步**、标题链接补全、可自定义格式工具栏、**粘贴即插图 / 拖入即打开**。
3. **文档与窗口体验**：标签页 / 多窗口 / 窗口标签 + **会话恢复**、带最近文件的**主页**、可固定一组文件的标签、**磁盘文件变更自动重载**、**导出 HTML / 打印 PDF**，并支持 **Wikilinks、嵌入与 callout**。
4. **克制与广覆盖**：**Windows / macOS / Linux 三平台**、**无遥测**、免费开源、**26 种界面语言**。

**我的判断（未经实测）**：这是本组合里**最成熟的一个**——**2023-12 就创建、25 位贡献者、已迭代到 `v2.9.x`**，走的是"**把 VS Code 的编辑体验塞进一个 Notepad 体积的应用**"路线，定位清晰。使用前需注意：**Linux 的 `.deb` / `.rpm` 是"一次性安装"**（README 明说 `tauri-plugin-updater` 换不了包管理器装的版本，也没有 apt / dnf 源，升级要重新下包）；**安装包的签名 / 公证情况我未逐一核验**（只在测试包说明里提到未签名）；仓库含 `AGENTS.md`，**承认用 AI 编码工具辅助开发**。所有功能描述**均照录 README，我未 clone、未安装、未运行**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [sftwrdotdev/Markpad](https://github.com/sftwrdotdev/Markpad) |
| 描述 | `The Notepad equivalent for Markdown` |
| 官网 / 下载 | <https://markpad.dev>（与 [最新 Release](https://github.com/sftwrdotdev/Markpad/releases/latest) 同源） |
| 许可证 | **BSD-3-Clause**（根 `LICENSE`，全文 1,496 字节；Copyright (c) 2023, Alec Ames） |
| 主语言 | **TypeScript 75.5%**（shields.io `languages/top`，2026-11-24）；文件构成 394 项中 `.ts` 233、`.svelte` 20、`.rs` 13、`.md` 14 |
| 技术栈 | **SvelteKit（Svelte）+ TypeScript** · 桌面壳 **Tauri（Rust）** · 编辑器 **Monaco（含 Vim）** · **KaTeX / Mermaid**；`vitest` 测试；含 Chocolatey / Snap / Homebrew 打包配置 |
| 关注度 | **1,422 Star / 105 Fork / 4 关注**（ungh.cc，2026-11-24）；shields 报 1.4k Star、112 Fork |
| 开放 Issue / 贡献者 | **29 开放 Issue**、**25 贡献者**（shields.io，2026-11-24） |
| 维护状态 | **2023-12-21 创建**；`pushedAt` 2026-11-16、`updatedAt` 2026-11-17（ungh）；`last-commit` 徽章 "last thursday" |
| 默认分支 | `master` |
| 发行版 | **≥30 Release（下界）**（ungh 上限约 30 条即触顶，实际更多）；最新 tag `v2.9.2`（2026-11-02），此前 `v2.9.1`（2026-10-29）、`v2.8.4`（2026-10-07） |
| 体积 | **394 文件**（ungh 文件清单，属下界）；顶层含 `README.md` / `README.zh-CN.md` / `LICENSE` / `AGENTS.md` / `RELEASING.md` / `package.json` / `snapcraft.yaml` |

## 使用前需要注意

- **⚠️ Linux 包管理器安装只能手动升级**：README 明说 **`.deb` / `.rpm` 是"一次性安装"**，`tauri-plugin-updater` **无法替换包管理器安装的版本**，且**没有 apt / dnf 源**——升级需回 Release 页重新下载整包。Chocolatey / Snap 则由对应包管理器更新。
- **⚠️ 安装包签名 / 公证情况需自核**：README 只说明了**测试包**"无 Developer ID 公证 / 无 Windows Authenticode 签名"；**正式发行包的签名与公证我未逐一核验**，Windows / macOS 上请自行确认来源与完整性后再装。
- **⚠️ 自更新走 GitHub Release**：直接下载的 `.dmg` / Homebrew / `*-setup.exe` / `.AppImage` 版本会**从 GitHub releases 自更新**，更新链路依赖 GitHub 可达。
- **⚠️ 含 `AGENTS.md`，承认 AI 辅助开发**：仓库含 `AGENTS.md`，说明该项目**使用 AI 编码工具辅助开发**，阅读源码时需把"AI 生成代码"与"人工设计"分开看。
- **⚠️ README 里的相对链接不要照抄**：如 `samples/markdown-syntax.md` 等在 GitHub 页面外可能变断链，需要时改用仓库的 https 绝对链接。

## 什么时候会再看

- 想找一个"**轻量、无遥测、跨平台、带 VS Code 编辑体验**"的 Markdown 编辑 / 查看器时
- 想参考"**Tauri + SvelteKit 把 Monaco 装进桌面应用**"的实现时
- 想对照其它桌面 Markdown 工具时（见"相关笔记"）

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [MarkDew](MarkDew-Typora风格的桌面Markdown编辑器.md)：同为桌面 Markdown 编辑器，那条走**Typora 风格 WYSIWYG**，本篇走**分栏源码编辑 + Monaco**，可对照两种编辑范式。
- [wiwme](wiwme-轻量级本地Markdown编辑器.md)：同为主打"轻量、本地"的 Markdown 编辑器，可对照两者在体积与技术栈上的取舍。
- [mythpen](mythpen-本地优先的AI小说创作桌面应用.md)：同为 **Tauri 桌面应用**，可对照"通用 Markdown 编辑器"与"垂类创作应用"在桌面壳上的不同用法。

## 参考来源

- GitHub 仓库：<https://github.com/sftwrdotdev/Markpad>
- README：<https://github.com/sftwrdotdev/Markpad/blob/master/README.md>
- Releases：<https://github.com/sftwrdotdev/Markpad/releases>
- 官网：<https://markpad.dev>
- 元数据来源：ungh.cc（`repos` / `releases` / `files`）与 shields.io 徽章，均于 2026-11-24 核验
