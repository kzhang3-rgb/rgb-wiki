# dsh-workspace-search：挂在 better-sidebar 里的 VS Code 式工作区搜索

> **给 DSH Web GUI 补一个 VS Code 式搜索页**：按文件名与内容搜索，支持 include/exclude glob、正则与大小写开关，结果在 better-sidebar 内置编辑器里打开。但它是**依赖 `dsh-better-sidebar` 的 7 文件微型插件：5 Star、0 Release、创建当天后再无推送**，成熟度极低。本笔记未 clone、未运行、未复现。

- 状态：草稿
- 最近核验：2026-12-02（阅读 `master` 分支 `README.md`（1,911 字节）、文件清单（7 项，ungh 下界）、`LICENSE`、ungh.cc / shields.io 元数据；**未 clone、未安装、未运行、未复现任何功能**）
- 适用范围：已经安装 `dsh-better-sidebar`（≥ 0.4.0）的 DSH Web 用户；想参考"如何通过 `ctx.betterSidebar.registerTab` 往侧边栏注册一个搜索标签"的插件作者

## 核心结论

**事实：**

- 仓库 `tsonglew/dsh-workspace-search`；官方描述（API 原文）：`VS Code-style workspace keyword search for DeepSeek Harness: a Search tab in dsh-better-sidebar`
- 形态是**注册进 `dsh-better-sidebar` 的一个 Search 标签页**；README 明确要求 `dsh-better-sidebar ≥ 0.4.0`（它暴露 `ctx.betterSidebar`）。
- 能力：跨会话工作区搜索**文件名与文件内容**，按文件分组并带行号；点击匹配可在 better-sidebar 内置编辑器打开。
- 搜索规则：**files to include / files to exclude** 逗号分隔 glob（支持 `**`、`*`、`?`、`{a,b}`）、正则查询（`.*` 开关）、大小写开关（`Aa`）。
- 默认排除隐藏文件、`.git`、`node_modules`、`dist`、`build`、`.next`、`target` 等；对文件数、匹配数与行长设上限，并**如实以"截断"提示**。
- 安装命令为本地相对路径：`dsh plugin --profile web add ./plugins/dsh-workspace-search`（README 原文）。
- 配置项全部可选：`maxFiles` 5000、`maxMatches` 300、`maxLineLength` 300、`maxFileBytes` 1048576（写在 profile patch 层）。
- 架构是**双层 bundle**：host 半注册 Connection RPC 通道 `/workspace-search`（loopback trust fence，与内置 `/api` 同级），浏览器半通过 `ctx.betterSidebar.registerTab` 注册标签，结果经 `openTab({type: 'editor'})` 打开。
- 许可 **MIT**（`Copyright (c) 2026 dsh-workspace-search contributors`）；主语言 **JavaScript 100.0%**；默认分支 **`master`**。

**判断（未经实测）：**

- **它是"底座的标签页"，不是独立产品。** 离开 `dsh-better-sidebar` 就无法工作；底座版本或 `ctx.betterSidebar` 接口一变，搜索页可能直接消失。
- **成熟度极低。** 5 Star / 3 Fork / 0 关注、7 个文件、0 Release、`createdAt` 与 `pushedAt` 同为 2026-08-14，之后没有任何推送——更像作者自用的一次性脚本，而非可长期依赖的插件。
- **安装方式说明它未发布。** README 用 `./plugins/dsh-workspace-search` 相对路径，意味着用户需要自行获取源码并放进 profile 的 plugins 目录，没有 npm 版本化通道。
- **搜索会读文件内容。** 虽然默认排除依赖与构建目录、单文件上限 1 MiB，但内容扫描本身会触及工作区里的敏感文件；上限截断也意味着结果可能不完整。
- **可信度：** README 简短但把依赖、配置、架构与截断口径写清楚了；本文未安装、未运行，行为均为 README 描述。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [tsonglew/dsh-workspace-search](https://github.com/tsonglew/dsh-workspace-search) |
| 描述（API） | `VS Code-style workspace keyword search for DeepSeek Harness: a Search tab in dsh-better-sidebar` |
| 许可证 | **MIT**（`Copyright (c) 2026 dsh-workspace-search contributors`） |
| 主语言 | **JavaScript 100.0%**（shields.io `languages/top`，2026-12-02） |
| 技术栈 | JavaScript；DSH 双层 bundle（host 半 + 浏览器半）；依赖 `dsh-better-sidebar ≥ 0.4.0` 的 `ctx.betterSidebar`；host 侧 Connection RPC `/workspace-search` |
| 关注度 | **5 Star / 3 Fork / 0 关注**（ungh.cc，2026-12-02）；shields 报 5 Star |
| 开放 Issue / 贡献者 | **1 开放 Issue**、**1 贡献者**（shields.io，2026-12-02） |
| 维护状态 | **2026-08-14 创建**；`pushedAt` 2026-08-14（ungh）；last-commit 徽章未逐字记录（创建后再无推送） |
| 默认分支 | `master` |
| 发行版 | **0 Release**（仓库无 GitHub Release 记录） |
| 体积 | **7 文件**（ungh 文件清单，属下界）；顶层 lib:2，另有 `cordis.patch.yml`、`package.json`、`LICENSE`、`README.md` 等根文件 |

## 功能与形态

- **搜索标签页**：通过 `ctx.betterSidebar.registerTab` 注册为 sidebars 内的 Search 标签，与文件树 / 编辑器共处。
- **文件名 + 内容双搜**：结果按文件分组，内容命中带行号；点击可跳转到编辑器。
- **VS Code 式过滤**：include / exclude glob、正则开关、大小写开关；默认排除依赖、构建与隐藏目录。
- **诚实截断**：文件数、匹配数、行长都有硬上限，达到后明确提示"结果被截断"。
- **可调上限**：`maxFiles` / `maxMatches` / `maxLineLength` / `maxFileBytes` 均可通过 profile patch 调整。
- **本地 RPC 架构**：host 半跑索引与搜索，浏览器半只做 UI，通道走 loopback trust fence。

## 使用前需要注意

- **⚠️ 成熟度极低**：5 Star、7 个文件、0 Release，`createdAt` 与 `pushedAt` 同为 2026-08-14，之后无更新；不建议作为生产或长期依赖。
- **⚠️ 强依赖 `dsh-better-sidebar ≥ 0.4.0`**：底座未安装或版本不足时搜索标签不会出现；底座升级若改动 `ctx.betterSidebar` 接口，插件可能失效。
- **⚠️ 未发布到 npm、安装走本地相对路径**：README 的 `dsh plugin --profile web add ./plugins/dsh-workspace-search` 要求用户自行获取代码并放到 profile 的 `plugins` 目录，没有版本化升级通道。
- **⚠️ 内容搜索涉及隐私与性能**：会在后端扫描会话工作区文件内容（单文件上限默认 1 MiB），可能触及含密钥 / 隐私的文件；默认排除项只是便利，不是安全过滤。
- **⚠️ 单贡献者、1 开放 Issue**：问题响应与长期维护无保障；遇到兼容问题大概率需自行 fork。
- **⚠️ 本文未做任何实测**：未 clone、未安装、未运行、未审计源码；所有能力与上限均来自 1,911 字节的 README 与元数据。

## 什么时候会再看

- 已装 `dsh-better-sidebar`、想在 DSH Web 里补"按内容搜工作区"能力时。
- 需要核对 include / exclude glob 语法、上限配置或截断行为时。
- 想参考"如何用 `ctx.betterSidebar.registerTab` + Connection RPC 做一个侧边栏标签"的最小样例时。
- 排查搜索标签不出现、结果不全、编辑跳转失败等问题时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **本插件的硬依赖**：[DSH-better-sidebar：可扩展的侧边栏底座](DSH-better-sidebar-可扩展的侧边栏底座.md)——那篇讲 `ctx.betterSidebar` 的五个注册入口与版本匹配；本篇是使用 `registerTab` 的一个搜索标签。差异在"底座"与"底座之上的一个小标签"。
- **本插件服务的宿主**：[deepseek-harness：DeepSeek 开源的 Agent 框架](deepseek-harness-DeepSeek开源Agent框架.md)——那篇讲 DSH 本体与预览版状态；本篇依赖宿主 0.2.x 线的 Web profile 与 Connection 机制。
- **DSH Web 插件生态全景**：[dsh-web：DeepSeek Harness 的 Web 插件聚合生态](dsh-web-DeepSeek-Harness的Web插件聚合生态.md)——那篇梳理 Web 端插件集群；本篇是其中体量最小、成熟度最低的一类样本。

## 参考来源

- GitHub 仓库：<https://github.com/tsonglew/dsh-workspace-search>
- README / 许可：<https://github.com/tsonglew/dsh-workspace-search/blob/master/README.md>、<https://github.com/tsonglew/dsh-workspace-search/blob/master/LICENSE>
- 元数据来源：ungh.cc（`repos` / `releases` / `files`）与 shields.io 徽章，均于 2026-12-02 核验

以上信息核验于 2026-12-02：均按 `master` 分支 `README.md`、7 项文件清单与 `LICENSE`、ungh.cc / shields.io 元数据整理。**未 clone、未安装、未运行**；功能描述除 README 明确表述外为文件清单推断，未独立验证。
