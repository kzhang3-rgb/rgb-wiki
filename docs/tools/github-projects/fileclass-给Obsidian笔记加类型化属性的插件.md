# fileclass：给 Obsidian 笔记加类型化属性的插件

> 记录这个 Obsidian 插件：用可复用的"笔记类型"给 frontmatter 提供带校验的引导式输入；同时记下它对 Obsidian 与 Bases 的版本要求、作为 Metadata Menu 继任者的迁移注意点，以及"项目尚新、开放 Issue 相对多"的现状。

- 状态：草稿
- 最近核验：2026-11-27（阅读 `README.md`、根 `LICENSE`、`package.json`、`demo/README.md`，以及仓库元数据汇总与文件清单；**未安装 Obsidian、未安装插件、未启用 Bases、未运行 CLI/TUI**）
- 适用范围：使用 **Obsidian** 并希望给 frontmatter 建立"类型化 schema + 引导输入 + 校验"的用户；从 **Metadata Menu** 迁移过来的用户。本文所有功能与版本要求均照录仓库文档，**未经实测**

## 核心结论

**项目自述（事实）**：仓库描述为 `Give your notes typed, validated properties with guided input — define reusable note types, like a schema for your frontmatter. Successor to Metadata Menu, powered by Bases.`。`package.json` 自述为 `Schemas, typed fields & data quality for your Obsidian vault — powered by Bases.`。README 把 fileClass 概括为"**给 frontmatter 的 schema 与输入表单**"：你定义可复用的**笔记类型**（fileClass）及其**带类型的字段**，之后该类笔记的字段获得**引导输入**（下拉、日期选择器、链接自动补全），并会**标出字段缺失或类型错误的笔记**。它自述**只操作 frontmatter**（经元数据缓存读、经 `processFrontMatter` 写，不解析也不改动笔记正文），**不依赖 Dataview**，查询与展示交给 Obsidian 核心的 **Bases** 插件。

**我的判断（未经实测）**：这是同一作者对 **Metadata Menu** 的一次架构换代——把取值来源从 Dataview 迁到 Obsidian 自带的 **Bases**，因此**它的能力上限与 Obsidian 版本强绑定**（README 要求 **Obsidian 1.12.7+ 且启用 Bases**）。对已有 Metadata Menu 用户，最大价值是"**旧 fileClass 定义按原格式可直接读**"；但 `Lookup` / `Formula` 已被移出范围（旧定义只读加载），旧的 FileClassView 也被 `fileclass-table` 取代，**迁移并非零成本**。README 另有明确纪律：**不要同时运行 Metadata Menu 与 Fileclass**（前者已进入维护模式）。整体看，它处在一个**很新且仍在快速演进**的阶段（创建至今约四个月、已有 22 个 Release），叠加 **32 个开放 Issue**，采用前建议先在**副本 vault** 上试。以上均为**基于文档的判断，我未安装、未运行、未实测**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [mdelobelle/fileclass](https://github.com/mdelobelle/fileclass) |
| 描述（自述） | `Give your notes typed, validated properties with guided input — define reusable note types, like a schema for your frontmatter. Successor to Metadata Menu, powered by Bases.` |
| 许可证 | **MIT**（根 `LICENSE`，1,064 字节，`Copyright (c) 2026 mathieu`；shields.io 亦报 MIT） |
| 默认分支 | `main` |
| 主语言 | 单一主语言占比 **93.5%**（shields.io `languages/top`，2026-11-27；**具体语言名未核实**） |
| 关注度 | **79 Star / 3 Fork / 1 关注**（元数据汇总，2026-11-27） |
| 开放 Issue / 贡献者 | **32 开放 Issue**、**3 贡献者**（shields.io，2026-11-27） |
| 维护状态 | **2026-07-15 创建**；`pushedAt` **2026-09-01**、`updatedAt` 2026-11-22（元数据，2026-11-27） |
| 发行版 | **Release 22**，最新 **`0.2.15`**（与 `package.json` 的 `version: 0.2.15` 一致） |
| 体积 | **2,880 文件**（文件清单，属下界） |
| 运行要求 | **Obsidian 1.12.7+ 且启用核心 Bases 插件**（README 自述）；`package.json` 的 `obsidian` devDependency 为 `^1.7.2`，与 README 版本要求不一致，**以实际安装为准** |
| 依赖 / 工程 | 运行依赖 `obsidian-bases-adapter ^0.1.0`；devDeps 含 `obsidian ^1.7.2`、`typescript ^5.4.0`、`vitest ^2.0.0`、`esbuild`、`eslint`；`type: module` |
| 官网 / 文档 | <https://mdelobelle.github.io/fileclass/> |

## 功能与形态

- **fileClass（笔记类型）**：带类型的 schema，支持继承（`extends` / `excludes`），可经 **别名、标签、路径、书签分组、Base 视图或全局默认**来绑定笔记。
- **带类型的字段**：README 称共有 **26 种类型**，涵盖 Input、Number、Boolean、Select、Cycle、Multi、Date/DateTime/Time、File/MultiFile、Media/MultiMedia、Object/ObjectList、JSON/YAML、Canvas 等，并在多处（弹窗、原生 Properties 编辑器、右键菜单、指示器）提供引导输入。
- **数据质量**：支持**必填字段**与**逐笔记校验**，结果在表格视图以及 **CLI / API** 中呈现。
- **视图**：可为 fileClass 生成 `.base` 并保持单向同步；另有可编辑的 **`fileclass-table`** Bases 视图，支持单元格内类型化编辑。
- **终端能力**：插件实例暴露公开 **API**；仓库另有独立的 **CLI 与交互式 TUI**（在单独仓库 [fileclass-cli](https://github.com/mdelobelle/fileclass-cli)），可在命令行检查、校验、编辑类型化 frontmatter。
- **schema 画布**：`Fileclass: draw the schema canvas` 可在 Obsidian Canvas 上画出"类—字段—依赖的 base"关系，并保留你给的位置。
- **工程自述**：README 称项目"以质量为重重建"，含 **541 个单元测试**、**TypeScript strict**；`package.json` 提供 `typecheck` / `lint` / `test`（vitest）/ `test:e2e` 脚本。
- **安装**：设置 → 社区插件 → 浏览，搜索 **Fileclass** 安装启用；或手动将 `main.js`、`manifest.json`、`styles.css` 拷入 `<vault>/.obsidian/plugins/fileclass/` 后重载 Obsidian。
- **形态**：属于 **Obsidian 社区插件**；仓库内另含 `demo/` 录屏工具链（用 puppeteer-core 搭建一次性 vault 并显示字幕，配音走 macOS `say`）与 `tests/e2e/`。
- **配套材料**：官网文档 + 一套 **44 个短视频**的功能系列（见"参考来源"）。

## 使用前需要注意

- **⚠️ 依赖 Obsidian 与 Bases 特性，需较新版本**：README 明确要求 **Obsidian 1.12.7+ 且启用核心 Bases 插件**；schema 与类型化输入在无 Bases 时仍可用，但**依赖查询的部分（File/Media 候选、生成的视图）需要 Bases**，缺失时会"降级"而非报错。旧版 Obsidian 用户可能无法使用。
- **⚠️ 作为 Metadata Menu 继任者的迁移与兼容问题**：旧 fileClass 定义**按原格式可直接读取**，但 **`Lookup` / `Formula` 已移出范围**（旧定义只读加载，改用 Bases 视图做反向关系与计算列），**旧 FileClassView 被 `fileclass-table` 取代**。若你依赖 Dataview 行内字段（`key:: value`），README 明确建议**继续用 Metadata Menu**——Fileclass 只面向 frontmatter。
- **⚠️ 不要与 Metadata Menu 同时运行**：README 明确"**不要把两者同时开着**"；Metadata Menu 已进入维护模式、不再加新功能。
- **⚠️ 项目较新、开放 Issue 相对多**：仓库 **2026-07-15 创建**，创建至今约四个月；当前 **32 个开放 Issue、3 名贡献者、22 个 Release**。功能与行为**仍可能频繁变动**，采用前建议先在**副本 vault** 试，并关注 Issue 与 Release 记录。
- **⚠️ 属 Obsidian 插件生态，卸载 / 改动 frontmatter 前建议备份 vault**：插件会**写入笔记的 frontmatter**（经 `processFrontMatter`）。批量绑定文件夹、生成视图、CLI/TUI 批量编辑等操作都可能**改动大量笔记的 frontmatter**；**卸载或大规模改动前请先备份整个 vault**，并注意配合社区插件、第三方 CLI 使用时的自身风险。
- **⚠️ 版本信息不一致，勿臆断**：README 写 **1.12.7+**，而 `package.json` 的 `obsidian` devDependency 为 `^1.7.2`；二者口径不同，**以实际安装与你的 Obsidian 版本实测为准**（本次未安装验证）。

## 什么时候会再看

- 想在 **Obsidian** 里给 frontmatter 建一套"**类型化 schema + 引导输入 + 必填校验**"，而不是靠手写 YAML 时
- 正**从 Metadata Menu 迁移**，需要确认旧 fileClass 能否直接读、哪些能力（`Lookup` / `Formula` / FileClassView）需要替换时
- 想评估"**由 Bases 驱动**"的查询/视图方案，对照 Dataview 路线时
- 想把类型化 frontmatter 的检查 / 编辑**放到命令行或脚本里**（CLI / TUI / 公开 API）时

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [nowen-note](nowen-note-开源自托管的笔记与知识库.md)：都在做"**笔记 / 知识库**"，那篇是**自托管服务**（并可导入 Obsidian），本篇是**扎根 Obsidian 的社区插件**，可对照"数据自持"在两种形态下的落点。
- [llm_wiki](llm_wiki-会自己长大的个人知识库桌面应用.md)：那篇产出**可直接当 Obsidian vault 的 Markdown**（每页带 YAML frontmatter），本篇则给 Obsidian 的 frontmatter **加一层类型与校验**，可对照"生成知识"与"约束元数据"两条思路。
- [edgeever](edgeever-AI原生笔记与Obsidian替代方案.md)：同为"**笔记 / 知识库**"生态——那篇是**整栈开源、可自托管的笔记应用**（含多维表格 / 剪藏 / 原生 MCP，AGPL-3.0），本篇是**扎根 Obsidian 的属性插件**；可对照“**独立笔记应用**”与“**寄生在 Obsidian 上的插件**”两种做法。

## 参考来源

- GitHub 仓库：<https://github.com/mdelobelle/fileclass>
- 官方文档：<https://mdelobelle.github.io/fileclass/>
- 功能视频系列：<https://mdelobelle.github.io/fileclass/videos/>
- 最新 Release：<https://github.com/mdelobelle/fileclass/releases>
- 命令行工具仓库：<https://github.com/mdelobelle/fileclass-cli>
- 前身 Metadata Menu：<https://github.com/mdelobelle/metadatamenu>
- 元数据与文档来源：仓库 `README.md`、`LICENSE`、`package.json`、`demo/README.md` 与元数据汇总 / 文件清单，均于 2026-11-27 核验

以上信息核验于 2026-11-27。
