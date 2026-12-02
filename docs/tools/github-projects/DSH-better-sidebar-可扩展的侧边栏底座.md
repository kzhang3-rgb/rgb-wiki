# DSH-better-sidebar：可扩展的侧边栏底座

> 给 DSH Web GUI 装一套"双工作台"：原生右侧栏 + 自绘底部面板，并把 `ctx.betterSidebar` 服务开给所有插件——社区插件可以往侧边栏注册自己的页面。本文记录它的能力、扩展方式与版本匹配前提。未安装运行。

- 状态：草稿
- 最近核验：2026-12-02（阅读 `main` 分支 `README.md`、`LICENSE`、文件清单（786 项）、ungh.cc / shields.io 元数据；**未 clone、未安装、未运行**）
- 适用范围：想在 DSH Web GUI 里获得文件树 / 编辑器 / Git / 终端 / 侧边对话 / 子代理等工作台能力的人；想知道"如何把三方页面注册进 DSH 侧边栏"的插件作者

## 核心结论

**事实：**
- 仓库 `omdsh-dev/DSH-better-sidebar`（canonical name 与输入一致 `DSH-better-sidebar`；npm 包名 `dsh-better-sidebar`），README 一句话自述为"A dual workbench for DSH: native right sidebar + self-drawn bottom panel, with the `ctx.betterSidebar` service open to every plugin"，中文描述为"开放的侧边栏底座，支持三方拓展注册新侧边栏页面。内置文件渲染编辑/终端/侧边对话/Git/子代理页面"。
- 安装：`dsh plugin --profile web add dsh-better-sidebar@latest`，然后**硬刷新浏览器**（Cmd/Ctrl+Shift+R）；要求 DSH **0.2.3-alpha.2+**。
- 内置能力（README 自述）：**文件管理**（懒加载树、Git 状态着色、目录实时监听、全局搜索、拖拽上传、多选批量操作、双源"Open with"菜单）、**Git**（Source Control 分组 + 本会话 AI 改动视角 + **只读提交图**）、**可编辑编辑器与预览**（CodeMirror 可编辑、Markdown + Mermaid + 浮动大纲、沙箱 HTML 预览、`.jsonl` 记录卡、超大文件分页预览、无大小上限的流式传输）、**Tasks**（子代理拓扑图 / 树 + 后台任务列表，含退出码、实时输出、强制终止）、**侧边对话**（Codex 风格 side threads，继承父上下文独立运行、可推送与撤回队列、每条线程可选模型、一键提升为顶层会话）、**底部工作台**（自绘底部面板，与原生右侧栏共存，拖拽分屏、多终端标签、按会话持久布局）。
- **面向插件的扩展点**：`ctx.betterSidebar` 向所有插件开放五个注册入口——`registerTab` / `registerFileViewer` / `registerFileIcon` / `registerFileAction` / `registerTabAction`；内置的 6 个标签与 5 个查看器用的是同一套 API。GitHub topic `dsh-better-sidebar` 已列出 **30+ 生态插件**。
- 另有 `sidebar_open` 工具（模型可自行打开侧边栏）、启动时核心约 ~325KB、重负载分块按需加载、i18n 跟随 DSH、窄屏切换为全宽抽屉。
- 许可 **MIT**（`Copyright (c) 2026 dsh-external`）；主语言 TypeScript 95.7%；默认分支 `main`。

**判断：**（我的评估，未实测）
- **它的定位是"底座"而非"成品"，价值主要在扩展点**：真正的文件树 / Git / 终端只是样板，`ctx.betterSidebar` 这类"把侧边栏页面开放给所有插件"的做法，才是它在 DSH 生态里被大量插件依赖的原因（README 的生态目录已列 28 个标签插件、4 个查看器插件、5 个增强插件）。
- **"双工作台"是它与其它 DSH UI 插件最大的形态差异**：在官方原生右侧栏之外，另画一块底部面板承载终端与分屏，二者共存——这比"替换 / 覆盖"更克制，也解释了它为何强调按会话持久布局。
- **版本匹配是使用它最现实的门槛**：README 用大段篇幅讲"把插件版本对上宿主版本"，并给出 0.2.3-alpha.3+ / 0.2.2-rc.x / 0.2.1 / 0.2.0 各线的精确钉版清单；0.x 的 caret 不跨次版本，一个构建只服务一条宿主线——**装错版本会被直接拒载**。
- **可信度**：README 含功能表、安装矩阵、FAQ、键盘快捷键、安全与已知限制、架构与构建说明，工程化信号充分；但本文**未 clone、未安装、未运行**，行为描述来自 README 与元数据。

## 项目信息

| 项 | 值 |
| --- | --- |
| 仓库 | `omdsh-dev/DSH-better-sidebar`（canonical `DSH-better-sidebar`） |
| npm 包 | `dsh-better-sidebar` |
| 描述 | `开放的侧边栏底座，支持三方拓展注册新侧边栏页面。内置文件渲染编辑/终端/侧边对话/Git/子代理页面` |
| 许可 | **MIT**（`Copyright (c) 2026 dsh-external`） |
| 主语言 | **TypeScript 95.7%** |
| 关注度 | ungh **5393 Star / 541 Fork / 11 关注** vs shields **5.4k / 544** |
| 社区 | **156 个开放 Issue、127 位贡献者**（shields） |
| 创建 / 推送 | **2026-08-07 创建**、`pushedAt` **2026-11-29**（`updatedAt` 2026-12-01；shields 报 last-commit=last sunday） |
| 默认分支 | **`main`** |
| Release | **30**（最新 `v0.34.0-alpha.2`，2026-11-29） |
| 文件数 | **786**（ungh 文件清单，属下界；tests 334 / src 271 / docs 128 / scripts 13 / .agents 8 / detail 5 / .github 3 / locale 2） |
| 宿主要求 | DSH **0.2.3-alpha.2+**（最新 alpha 版需 `0.2.3-alpha.3+`） |
| 构建前提 | **Node >= 20 + pnpm >= 10**，无原生依赖 |

## 功能与形态

- **文件管理**：懒加载文件树、Git 状态着色、目录实时监听、全局搜索、拖拽上传、多选批量操作、双源"Open with"菜单。
- **Git**：Source Control（Merge / Staged / Changes 分组 + 提交信息框 + 分支与同步页脚），外加本会话 AI 改动视角；**只读提交图**（泳道、分支 / tag 徽标、分支过滤、提交详情），只过滤历史、**不做 checkout / fetch**，分页读取有上限（每页 200 提交、offset 10000、1000 分支）。
- **可编辑编辑器与预览**：可编辑 CodeMirror（官方预览是只读的）、Markdown + Mermaid + 浮动大纲、沙箱 HTML 预览、`.jsonl` 记录卡、超大文件分页预览、无大小上限的流式传输。
- **Tasks**：实时子代理拓扑（workflow 图 / 树两种模式）+ 后台任务列表（退出码、实时输出、强制终止）。
- **侧边对话（Side Chat）**：Codex 风格 side threads，继承完整父上下文独立运行、实时推送、可见且可撤回的队列、每条线程可选模型、一键提升为顶层会话；默认共享一个原生页面，可在设置里改为每线程一页。
- **底部工作台**：自绘底部面板与原生右侧栏共存；拖拽分屏、多终端标签、按会话持久布局。
- **插件扩展点**：`ctx.betterSidebar` 提供 `registerTab` / `registerFileViewer` / `registerFileIcon` / `registerFileAction` / `registerTabAction`；内置 6 标签 + 5 查看器使用同一 API。
- **可选联动**：安装 `dsh-context` 后，Tasks 页的 agent 节点、后台任务输出窗口与会话头可一键跳到该会话的 Context 视图（未安装则不显示任何入口）。
- **架构**：单 npm 包分 host / client 两半——host 侧（`src/index.ts`）提供 `/sidebar/api/*` JSON API、媒体 / HTML 预览 / 上传路由与两个 WebSocket；client 侧（`src/client/index.tsx`）提供原生右侧栏标签与底部工作台；状态按会话存于 localStorage。

## 使用前需要注意

- **⚠️ 必须把插件版本对上宿主版本线**：README 明确 0.x 的 caret 不跨次版本，**一个构建只服务一条宿主线**。`v0.34.0-alpha.2` 需 DSH `0.2.3-alpha.3+`，稳定版 `v0.33.0` 需 `0.2.2-rc.3+`，更旧的宿主线（`0.2.2-rc.2` / `rc.1`、`0.2.1-rc.x`、`0.1.7` 等）各有必须精确钉住的版本；**市场安装器只认 `latest`，旧宿主装 `latest` 会被版本拒载**。
- **⚠️ 自 v0.23.0 起 fs 路由不做工作区包含检查**：README 明确这些路由**可读写宿主用户能触达的任意路径**（仅受 OS 权限约束），调用方不能把它们当作被围栏保护的路由。
- **⚠️ HTML 预览走不透明源（opaque-origin）沙箱 iframe**：仅按特性在设置中可关闭沙箱（默认关闭并带警告）；关闭后风险自负。
- **⚠️ 功能边界**：不做 git push / pull / fetch（提交图只读）；文件树只监听**已展开**目录；Markdown 预览渲染的是保存后的文件；只读格式（表格 / PDF / 图片 / Office）由 DSH 自带文档预览渲染，跟随宿主版本。
- **⚠️ 终端能力由 DSH 提供**：本插件不附带 PTY；底部终端若提示"host provides no terminal capability"，说明该部署没挂终端控制器。
- **⚠️ 安装 / profile 有若干已知坑**：pnpm 11 拦截构建脚本需 `pnpm approve-builds`；24 小时内新发布触发 `minimum release age`；profile 目录未初始化需先 `dsh web`；宿主若同时携带自带 `@deepseek-ai/dsh-*` 副本可能与静态导入混版导致启动致命错误（README 附 `check-profile-host-tree.mjs` 自检脚本）。
- **⚠️ 本文未实测**：**未 clone、未安装、未运行、未审计源码**；功能与行为描述来自 `main` 分支 README 与元数据，引用前请自行核对当前版本。
- **⚠️ README 中的徽章、图片与相对链接已改写为纯文本或 https 绝对链接**；关注度数据为 2026-12-02 快照。

## 什么时候会再看

- 想在 DSH Web GUI 里补齐文件树 / 编辑器 / Git / 终端 / 侧边对话 / 子代理工作台时。
- 想写一个"往 DSH 侧边栏注册新页面"的插件、需要参考 `ctx.betterSidebar` 的扩展点与生态清单时。
- 需要在 DSH 生态里对照"界面底座（扩展宿主 UI）"与"单个功能插件"两种角色时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **它扩展的宿主**：[deepseek-harness：DeepSeek 开源的 Agent 框架](deepseek-harness-DeepSeek开源Agent框架.md)——本篇是挂在 DSH Web GUI 上的界面底座，那篇是宿主本体；理解"一切皆插件 + developer preview 会有破坏性变更"是理解本篇为何要逐版本钉版的前提。
- **同属 DSH 生态的"装进 profile 的插件家族"**：[dsh-web：DeepSeek Harness 的 Web 插件聚合生态](dsh-web-DeepSeek-Harness的Web插件聚合生态.md)——本篇把侧边栏开放给所有插件，那篇是自带创意工坊的一整套 `@linxin666/dsh-*` 家族；可对照"界面底座"与"功能全家桶"两种分发方式。
- **DSH 生态里的插件发现入口**：[dsh-plugins-store：DSH 插件市场](dsh-plugins-store-DSH插件市场.md)——本篇 README 用 GitHub topic `dsh-better-sidebar` 汇总生态插件，那篇是基于 Topic 自动收录的第三方目录；可对照"插件自建的生态页"与"独立插件目录"。
- **相关对照**：[dsh-TUI：官方首推的 DSH 全屏终端界面](dsh-TUI-DSH官方首推的终端界面插件.md)——把 DeepSeek Harness 搬进全屏终端：**像素鲸鱼头图、流式思考、上下文进度条、TPS 表、双击 Esc 回退**，并且只消费 DSH 公开导出。
- **相关对照**：[dsh-at-file：Codex 式 @文件引用，但已被官方内置取代](dsh-at-file-Codex式@文件引用的DSH插件.md)——在 DSH 输入框敲 `@` 就能检索工作区文件 / 目录，并把相对路径挂到提示词上**：只传路径不读内容，轻量且克制。
- **相关对照**：[dsh-workspace-search：挂在 better-sidebar 里的 VS Code 式工作区搜索](dsh-workspace-search-DSH的工作区关键词搜索插件.md)——给 DSH Web GUI 补一个 VS Code 式搜索页**：按文件名与内容搜索，支持 include/exclude glob、正则与大小写开关，结果在 better-sidebar 内置编辑器里打开。

## 参考来源

- 仓库主页与 README（`main` 分支，核验日期 2026-12-02）：<https://github.com/omdsh-dev/DSH-better-sidebar>
- 插件生态指南：`docs/external-plugin-guide.md`（仓库内）
- 许可证文件：`LICENSE`（MIT，`Copyright (c) 2026 dsh-external`）
- 元数据：ungh.cc（repos / files / releases）与 shields.io 徽章，2026-12-02

以上信息核验于 2026-12-02：阅读 `main` 分支 `README.md`、`LICENSE`、文件清单（786 项）与 ungh.cc / shields.io 元数据。**未 clone、未安装、未运行、未审计源码**，文中功能与行为除 README 明确表述外均为文件清单推断或元数据，未经实测。
