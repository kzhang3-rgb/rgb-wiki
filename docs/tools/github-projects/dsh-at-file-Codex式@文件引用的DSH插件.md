# dsh-at-file：Codex 式 @文件引用，但已被官方内置取代

> **在 DSH 输入框敲 `@` 就能检索工作区文件 / 目录，并把相对路径挂到提示词上**：只传路径不读内容，轻量且克制。但 **官方 DSH 已内置 `@file` / `@session` 同类能力，本仓库 0 Release、`pushedAt` 停在 2026-09-01**，新装应优先用官方实现。本笔记未 clone、未运行、未复现。

- 状态：草稿
- 最近核验：2026-12-02（阅读 `main` 分支 `README.md`（7,678 字节）、文件清单（81 项，ungh 下界）、`LICENSE`、ungh.cc / shields.io 元数据；**未 clone、未安装、未运行、未复现任何功能**）
- 适用范围：仍在用旧版 DSH、需要 `@` 路径引用且暂不想升级宿主的既有用户；想参考"如何做工作区索引 + 输入框补全 + 路径引用标记"的插件作者

## 核心结论

**事实：**

- 仓库 `omdsh-dev/dsh-at-file`；官方描述（API 原文）：`Codex-style @file mentions for DeepSeek Harness: search workspace files in the composer and attach their path to prompts.`
- README 置顶 **IMPORTANT** 原文：官方最新 DSH 已内置 `@file` 与 `@session` 引用功能，**新安装优先用官方实现**；本插件仅面向既有环境，**按 best-effort 偶尔维护**。
- 用法：在 composer 输入 `@` 检索当前工作区，插入文件或目录路径；选中路径保留在草稿中，可在引用栏打开或移除（示例 `Review @docs/spec.pdf`）。
- Agent 开始一步前，插件确认路径在活动工作区内，再追加一条短引用消息：`<workspace-reference path="docs/spec.pdf" kind="file" />`；**不打开文件、不列目录内容**，由 Agent 用当前会话已有工具自行检查。
- 粘贴文本默认按普通文本处理：跨应用复制来的 `@path` 不触发选择器、不进引用栏、不生成标记；可在 **设置 → File mentions** 关闭 "Ignore @ mentions in pasted text" 回到旧行为。
- **0.3.0 起行为变更**：早期版本在提交时读取文件内容并强制文件大小限制；新版本只做路径引用，文件格式与大小不再改变行为。
- 路径选择器：纯查询匹配文件名，精确 / 前缀 / 紧凑匹配优先；空查询浅路径优先、同层目录先于文件；菜单最多 50 个候选；含 `/` 按路径段顺序匹配；目录高亮时按 `ArrowRight` 进入。
- 默认索引跳过常见 VCS、IDE 元数据、依赖树、缓存与构建输出，以及 `desktop.ini`、`Thumbs.db`、`.DS_Store` 等 OS 元数据。
- 安装命令使用 tag tarball：`dsh plugin --profile web add https://github.com/omdsh-dev/dsh-at-file/archive/refs/tags/v0.7.0.tar.gz`，重启 `dsh web`；v0.7.0 同时支持 **0.1.1 与 0.1.2** 的 Harness client 包布局。
- 文件过滤分 **Global / Workspace** 两套，规则支持 **Exact（完整 basename）** 与 **Regex（对完整 basename 运行 JS 正则）**，可独立开 **Case-sensitive**；无效正则在保存前提示且宿主拒绝。
- 配置项为 `maxIndexedFiles` 与 `ignoreDirs`，写在所选 profile 的 `cordis.patch.yml`（如 `~/.dsh/profiles/web/cordis.patch.yml`）。
- 路径处理：宿主只接受工作区相对路径，绝对路径与越界路径忽略；索引按会话缓存 30 秒；点击引用走 `host.openPath`；`@path` token 不能含空白或另一个 `@`。
- 许可 **MIT**（`Copyright (c) 2026 dsh-at-file contributors`）；主语言 **JavaScript 82.8%**。

**判断（未经实测）：**

- **它的设计取舍是"只挂路径、不读内容"。** 这样能减少上下文占用与误读，但也意味着 PDF / 图片能否被理解取决于会话里有没有对应工具（DSH 提供 `read` 与 `read_image`，PDF 支持依赖会话工具）。
- **维护状态已明显降级。** README 主动劝退新装，等于把项目定位从"功能插件"改成"旧环境兼容补丁"；后续适配不会积极。
- **版本与发布都很薄。** 0 个 Release、`pushedAt` 停在 2026-09-01，功能停在 v0.7.0，安装只能靠固定 tag 的 tarball，没有版本化升级通道。
- **单贡献者 + 11 个开放 Issue。** 问题响应与新宿主适配能力有限，遇到新版 DSH 的问题很可能无人处理。
- **可信度：** README 把索引规则、过滤语法、路径边界与版本变更写得很细，属于工程化文档；但本文未安装、未运行，行为均为 README 描述。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [omdsh-dev/dsh-at-file](https://github.com/omdsh-dev/dsh-at-file) |
| 描述（API） | `Codex-style @file mentions for DeepSeek Harness: search workspace files in the composer and attach their path to prompts.` |
| 许可证 | **MIT**（`Copyright (c) 2026 dsh-at-file contributors`） |
| 主语言 | **JavaScript 82.8%**（shields.io `languages/top`，2026-12-02） |
| 技术栈 | JavaScript；DSH Web 插件（Host + 浏览器 client 双半）；`cordis.patch.yml` 配置；索引与引用走 Host 连接与 `host.openPath` |
| 关注度 | **578 Star / 37 Fork / 0 关注**（ungh.cc，2026-12-02）；shields 报 578 Star 量级 |
| 开放 Issue / 贡献者 | **11 开放 Issue**、**1 贡献者**（shields.io，2026-12-02） |
| 维护状态 | **2026-08-13 创建**；`pushedAt` 2026-09-01（ungh）；last-commit 徽章未逐字记录 |
| 默认分支 | `main` |
| 发行版 | **0 Release**（仓库无 GitHub Release 记录；安装依赖 tag tarball `v0.7.0`） |
| 体积 | **81 文件**（ungh 文件清单，属下界）；顶层 lib:29、src:23、tests:13 |

## 功能与形态

- **`@` 路径选择器**：空查询按浅层优先展示，输入文件名或路径段逐步收窄，最多 50 个候选；目录可按右方向键进入后继续选。
- **路径引用标记**：选中后写入 `<workspace-reference path="..." kind="file|dir" />`，只含工作区相对路径与类型。
- **工作区安全边界**：只接受工作区内相对路径，绝对路径与越界路径被忽略；索引按会话 30 秒缓存。
- **文件过滤**：Global 与 Workspace 两层 Exact / Regex 规则，可独立大小写敏感；保存即清对应索引缓存。
- **默认排除**：VCS、IDE、依赖、缓存、构建目录与 OS 元数据默认不入索引，可通过 `ignoreDirs` 覆盖。
- **设置页**：`设置 → File mentions` 管理过滤规则、恢复默认、清空工作区规则。
- **安装 / 兼容**：tag tarball 安装，v0.7.0 覆盖 0.1.1 与 0.1.2 两种 client 包布局。

## 使用前需要注意

- **⚠️ 已被官方内置取代**：README 置顶明确建议新装用官方 `@file` / `@session`，本插件只服务既有环境且是 best-effort 维护；新项目不应选它。
- **⚠️ 0 Release、近三月无推送**：ungh 记 0 个 Release、`pushedAt` 2026-09-01（创建 2026-08-13）；没有版本化升级通道，修 bug 与新宿主适配基本停滞。
- **⚠️ 宿主兼容只覆盖旧包布局**：v0.7.0 只声明支持 0.1.1 / 0.1.2 的 Harness client 布局，与当前 0.2.x 线是否兼容未经验证。
- **⚠️ 索引会遍历工作区文件名**：默认排除 VCS / 依赖 / 缓存，但把 `ignoreDirs` 设为 `[]` 或放宽过滤会把大量路径纳入索引；索引只留路径不读内容，敏感目录仍应主动排除。
- **⚠️ 单贡献者 + 11 开放 Issue**：维护人手与响应能力有限，遇到问题更可能需要自行 fork 修复。
- **⚠️ 本文未做任何实测**：未 clone、未安装、未运行、未审计源码；功能与配置描述除 README 明确表述外为文件清单推断。

## 什么时候会再看

- 仍在跑旧版 DSH、需要 `@` 文件引用又暂不升级宿主时。
- 需要核对过滤规则语法（Exact / Regex / 大小写）或 `ignoreDirs` 行为时。
- 想参考"工作区索引 + 输入框补全 + 路径引用标记"的实现方式时。
- 排查新版 DSH 下 `@` 引用失效、索引为空、路径被忽略等问题时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **本插件服务的宿主**：[deepseek-harness：DeepSeek 开源的 Agent 框架](deepseek-harness-DeepSeek开源Agent框架.md)——那篇讲 DSH 本体与版本演进；本篇的"被官方内置取代"正是宿主能力内化的结果。
- **同为 DSH 侧边栏 / 输入侧扩展**：[DSH-better-sidebar：可扩展的侧边栏底座](DSH-better-sidebar-可扩展的侧边栏底座.md)——那篇是开放 `ctx.betterSidebar` 的底座；本篇是 composer 侧的路径引用。差异在"侧边栏容器"与"输入框补全"。
- **DSH Web 插件生态全景**：[dsh-web：DeepSeek Harness 的 Web 插件聚合生态](dsh-web-DeepSeek-Harness的Web插件聚合生态.md)——那篇梳理 Web 端插件集群；本篇是其中一个已被官方吸收的具体插件，可作为"插件生命周期"案例。

## 参考来源

- GitHub 仓库：<https://github.com/omdsh-dev/dsh-at-file>
- README / 许可：<https://github.com/omdsh-dev/dsh-at-file/blob/main/README.md>、<https://github.com/omdsh-dev/dsh-at-file/blob/main/LICENSE>
- 元数据来源：ungh.cc（`repos` / `releases` / `files`）与 shields.io 徽章，均于 2026-12-02 核验

以上信息核验于 2026-12-02：均按 `main` 分支 `README.md`、81 项文件清单与 `LICENSE`、ungh.cc / shields.io 元数据整理。**未 clone、未安装、未运行**；功能描述除 README 明确表述外为文件清单推断，未独立验证。
