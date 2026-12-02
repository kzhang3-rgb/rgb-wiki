# ego lite：给 AI Agent 用的、与用户并行的浏览器

> 记录它与其他"Agent 浏览器工具"的根本分歧：**不做一个驱动浏览器的桥，而是把浏览器本身做成用户和 Agent 共用的**——每个 Agent 分到互不干扰的隔离工作区（Space），你用你的标签页，它跑它的任务；以及它必须先看清的两条边界：**仓库是 MIT，但浏览器本体是仓库之外的另一份免费下载**；**上手第一步是把 Chrome 数据迁移进来**。

- 状态：草稿
- 最近核验：2026-11-24（阅读 `main` 分支 README 全文、根目录 `LICENSE`、完整文件清单与 ungh.cc / shields.io 元数据、Release 列表；**未 clone、未下载安装包、未安装、未运行、未迁移任何浏览器数据**）
- 适用范围：桌面应用，**当前支持 macOS（Apple Silicon / Intel）与 Windows（x64）**，README 称 **Linux 在 roadmap**；本体是下载安装的浏览器 App，仓库内另有 **`ego-browser` skill** 供编码 Agent（Claude Code / Codex / Cursor 或自定义）接上它

## 核心结论

**项目自述（事实）**：ego lite 是一个"**为 AI Agent 打造的更快浏览器**"——官方一句话就是"**The fastest browser for AI agents to run web automation**"。它把自己和既有工具明确划开，README 原文：

> Existing tools like browser-use and agent-browser are a bridge to the browser, not a browser of their own: they need a separate one to drive, your browser data rarely carries over intact, the connection is unstable, and you and the agent end up fighting over control of the browser. **ego lite is one browser designed from the start for the two of you to share.**

也就是说：**不另起一个被驱动的浏览器，而是把"你正在用的浏览器"改造成用户与 Agent 各占各的地方**。每个 Agent 分到独立的 **Space**（同一浏览器内的隔离工作区），你在前台浏览、Agent 在后台干活，互不抢夺鼠标与标签页；`ego-browser` 是"任意 Agent CLI ↔ ego lite"之间的连接层。

**三条最值得记的点：**

1. **"代码驱动"而非"CLI 驱动"**：它把暴露给 Agent 的能力**包成 JavaScript 函数**，Agent 直接写一段脚本一次调用多个工具（snapshot / fill / click / wait / navigate / capture），而不是"发两条命令、看结果、再发两条"地循环。官方据此宣称**复杂任务更快、工具调用更少、token 更省**。
2. **每个 Agent 一个隔离 Space + 并行**：官方举例"Claude Code 在 10 个并行 Space 里补 10 条线索、Codex 在另外 5 个里抓 5 个竞品站"，彼此不冲突、也不抢你的标签页；你可以随时接管或停掉某个 Space。"不劫持你的浏览器"和"并行多任务"是它主打的两条差异点。
3. **共享的前提是"数据迁移"**：首次启动会问你**是否迁移 Chrome 数据**，选"是"则 Agent 继承你已有的**登录、Cookie、扩展与书签**；官方称浏览数据、Cookie 等**都留在本机**，且"数据收集刻意保持很窄"（只取诸如"是否设为默认浏览器"这类产品信号）。

**我的判断（未经实测）**：这是一个**有明确产品主张的商业公司产品**（CitroLabs / ego.app），而不是社区工具——它把核心卖点押在"**浏览器内核级定制**"（自述能做出"市场上最强的页面快照"、稳定处理深层嵌套 iframe）与"**用户与 Agent 共享同一浏览器**"上。仓库里放的是 **skill / 插件 / 工具层**（`skills/`、`plugins/`、`tools/`、多语言 README），而**浏览器本体在仓库外单独下载**。所有性能口径（"比其它工具快 47%–63%"、对比表里的满屏 ✓）**均为厂商自测、我未复现**。**我没有安装或运行**，功能与行为均照录自述。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [citrolabs/ego-lite](https://github.com/citrolabs/ego-lite) |
| 描述 | "The fastest browser for AI agents to run browser automation, built for sharing your logged-in browser state with your AI agents, like Codex or Claude Code, without disturbing you. Zero cost, zero config." |
| 归属 | 组织 `citrolabs`（公司产品，站点 `ego.app` / 文档 `lite.ego.app`），附 Discord 与 X（`@ego_agent`），**非个人开源项目** |
| 许可证 | **MIT**（根目录 `LICENSE`，篇幅约 1 KB，署名 **`Copyright (c) 2026 CitroLabs`**）；但 README 末段明写 "**The ego lite browser is a separate, free download**"——**仓库内容的许可 ≠ 浏览器本体的许可**（见"使用前需要注意"①） |
| 主语言 | **JavaScript 64.1%**（shields.io `languages/top`，2026-11-24） |
| 技术栈 | 桌面浏览器 App（分发为 macOS `.dmg` / Windows `.exe`，经 `cdn.ego.app` 下载）· 仓库侧为 Node / JS（`package/` 144 文件、`tools/` 34、`plugins/` 43）· **`ego-browser` skill**（`skills/` 24 文件）· 多宿主插件目录（`.claude-plugin` / `.cursor-plugin` / `.agents` / `.claude` / `.codex`） |
| 关注度 | **24,177 Star / 1,376 Fork / 54 Watcher**（ungh.cc，2026-11-23）；开放 Issue **258**、贡献者 **11**（shields.io，2026-11-24） |
| 维护状态 | **2026-04-16 创建**；ungh 报 `pushedAt` 2026-11-23、`updatedAt` 2026-11-23，`last-commit` 徽章 "november"（**活跃**） |
| 默认分支 | `main` |
| 发行版 | **7 个 Release**（ungh.cc，2026-11-24）：`v1.2.3-beta.1`（最新，2026-06-24 建）· `v1.2.2` · `v1.2.2-beta.1` · `v1.2.1` · `1.2`（=v1.2.0）· `1.1`（=v1.1.0）· `latest`（=v1.0.1）。资产为约 100–110 KB 的 `ego-browser-*.zip` 与小体积 `index.js`，**并非浏览器安装包**；多个 Release 的 `publishedAt` 被统一回填为 **2026-08-11**，且**发行停在 2026-06 而代码推送到 2026-11**——即 App 版本另有分发渠道（**仓库里看不出 App 的真实版本**）。tag 总数未核实 |
| 体积 / 目录 | `main` 分支 **296 个文件**；顶层以 `package`（144）、`plugins`（43）、`tools`（34）、`skills`（24）、`.github`（16）、`docs`（10）为主；根目录含 `README.md` 与 **8 个语言版 README**（`zh-CN` / `ja` / `ko` / `pt` / `es` / `fr` / `it` / `ru`）、`AGENTS.md`、`CONTRIBUTING.md`、`install.md`、`LICENSE`、`lefthook.yml` |
| 文档 / 社区 | 文档站 <https://lite.ego.app/document/>（另见 roadmap）；Discord、GitHub Discussions、X `@ego_agent` |

## 它怎么用（README 自述）

**三种装法**（任选其一即可）：

1. **下载 App 本体**：从 `cdn.ego.app` 下 macOS（Apple Silicon / Intel）`.dmg` 或 Windows `.exe`；安装后它会往**机器上每个 Agent 的 skills 目录**装一份 `ego-browser` skill。
2. **只装 skill**：`npx skills add citrolabs/ego-lite`；首次让 Agent 跑浏览器任务时，它会引导你安装 ego lite App。
3. **让 Agent 自己装**：把固定话术贴给 Agent（读 `skills/ego-browser/references/install.md` 照做）。

**上手**：在 Agent CLI 里输入 `/ego-browser` 再用自然语言描述任务（如 `ego-browser follow @ego_agent on x.com for me`）；Agent 取到 `ego-browser` skill，在它自己的 Space 里打开页面、读 **Snapshot**（页面被转成结构化文本）、操作页面、回报结果，**你自己的标签页不受影响**。

**README 宣称的能力**（表格摘录）：

- **代码化而非 CLI 化**——能力封装为 Agent 直接调用的 JS 函数，复杂任务更快、更省 token；
- **每个 Agent 一个专属 Space**——完全隔离、可随时接管或停止；
- **Space 内并行多任务**——多 Agent / 多任务同时跑，不撞车、不抢标签；
- **"市面上最强页面快照"**——引擎内定制，专治深层嵌套 iframe；
- **任意 Agent 经 `ego-browser` 驱动**——暴露 snapshot / fill / click / wait / navigate / capture 等页内 JS 工具；
- **经验累积（coming soon）**——把成功动作沉淀成可复用工具与工作流，称同类任务可快至 5 倍。

**基准（自测）**：官方称用同一 Agent、同一模型在 "Real-World Bench" 的 **31 个真实网站复杂任务**上对比 ego-browser 与 Browser Harness / playwright-cli / chrome-devtools-cli / agent-browser，**宣称快 47%–63%**。**以上均为厂商自述、未独立复现。**

## 使用前需要注意

**① 仓库是 MIT，但浏览器本体不在这份许可内，也不在仓库里。** 根 `LICENSE` 是标准 MIT（`Copyright (c) 2026 CitroLabs`），README 紧接着声明"仓库内容"按 MIT 发布、"**ego lite 浏览器是另一份独立的免费下载**"。也就是说：**这份 MIT 覆盖的是仓库内容（skill / 插件 / 工具层），不覆盖你实际要装的那只浏览器**——App 本体只是"免费下载"，其许可与源码情况**未在仓库中说明**，属"**只发安装包、不发源码**"的分发形态。**"免费"≠"开源"，读 MIT 徽章时别把两者混为一谈。**

**② 安装包来自 `cdn.ego.app`，不是 GitHub Release，版本也无从在仓库核对。** README 的下载链接指向 `cdn.ego.app`（文件名带一串不透明 token，如 `egolite-Y7MbxKIuhzFB.dmg` / `egoliteSetup-Y7MbxKIuhzFB.exe`）；而仓库 Release 里只有约 100 KB 的 `ego-browser-*.zip` 与 `index.js`，**不含 App 安装包**。加上**发行记录停在 2026-06、代码却推到 2026-11**，**仓库里根本无法确认你装到的是哪个版本、有无签名/校验值**。请自行核对下载来源。

**③ 上手第一步就是"迁移 Chrome 数据"。** 首次启动询问是否迁移 Chrome 数据，选"是"则 Agent 继承你的**登录态、Cookie、扩展与书签**。这与 [bb-browser](bb-browser-把真实浏览器登录态给Agent当API的CLI与MCP.md) / [browser-use](browser-use-给AI用的浏览器自动化Python库.md) 属同一片雷区：**把"你已登录的一切"交给 Agent 去用**。官方称数据留在本机、收集很窄，但**该 App 是闭源二进制，我无法审计其真实数据行为**——授权前请想清楚：哪个 Agent、能动哪些站点、能不能读凭据。

**④ 所有性能与对比口径都是厂商自测。** "快 47%–63%"、"最强快照"、对比表里 ego lite 满屏 ✓ 而竞品几乎空白，均出自官方 README / 基准，**我没有复现任何一项**。判断"是否真的更快"之前，建议用自己的任务实测。

**⑤ 它是公司产品，且有商业语境。** 归属 `citrolabs`（ego.app），带 Discord / X / 文档站 / Trendshift 徽章等运营元素，"Zero cost"指当前免费，**长期商业模式与是否会转闭源/收费未说明**；258 个开放 Issue、11 位贡献者，开发由公司主导（贡献者名单亦以 `section9-lab` / `WUXM5` / `aute` 等为主）。

**⑥ 未安装、未审计、未运行。** 以上功能、基准、安装步骤全部来自 README 与元数据；我**没有下载安装包、没有安装、没有运行、没有迁移任何数据、没有审计源码**，不保证在特定环境可用或行为一致。

## 什么时候会再看

- 想给**编码 Agent（Claude Code / Codex / Cursor）**接一个"能同时用我真实登录态、又不打扰我浏览"的浏览器时，先来查它的 Space 模型与 `ego-browser` 接入方式。
- 想对照"**Agent 用浏览器**"的几条路线在**架构层**的分歧：**做一个被驱动的桥**（[browser-use](browser-use-给AI用的浏览器自动化Python库.md) / [agent-browser](agent-browser-给AI-Agent用的浏览器自动化CLI.md) / [bb-browser](bb-browser-把真实浏览器登录态给Agent当API的CLI与MCP.md)）· **做一个独立无头内核**（[moli](moli-为AI-Agent打造的Rust无头浏览器.md)）· **把"你已经在用的浏览器"改造成用户与 Agent 共享**（本篇）。
- 想研究"**代码化驱动（写一段 JS 一次跑完）比 CLI 化驱动（一条命令一次往返）更省 token**"这条主张时。
- 想复盘"**仓库 MIT 但分发闭源二进制**"这类许可边界该怎么记（MIT 徽章 + "浏览器是另一份独立下载"两句话并存）时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **README 自己点名的对象、且路线正好相反**：[browser-use：给 AI 用的浏览器自动化 Python 库](browser-use-给AI用的浏览器自动化Python库.md) 与 [agent-browser：Vercel 出的、给 AI Agent 用的原生 Rust 浏览器自动化 CLI](agent-browser-给AI-Agent用的浏览器自动化CLI.md)——官方把这两者归为"**a bridge to the browser, not a browser of their own**"（驱动别人的浏览器、数据难完整继承、连接不稳、用户与 Agent 抢浏览器）；本篇自称"**从设计之初就为两者共用而生的一个浏览器**"。可对照"**桥**"与"**共享宿主**"两种架构。
- **同为"把真实登录态交给 Agent"**：[bb-browser：把真实浏览器登录态给 Agent 当 API 的 CLI 与 MCP](bb-browser-把真实浏览器登录态给Agent当API的CLI与MCP.md)——那是把**网站变成命令、登录态当 API**；本篇是把**浏览器本体**改造出隔离 Space、让 Agent 继承你的登录。两者都在"**如何安全地把真实账号会话暴露给 Agent**"上踩同一片雷区。
- **同属"给 AI Agent 的浏览器"，但有无头内核自研之别**：[moli：为 AI Agent 打造的 Rust 无头浏览器](moli-为AI-Agent打造的Rust无头浏览器.md)——那是**自带的独立无头内核**（不依赖你既有的浏览器）；本篇是**你要日常使用、并与 Agent 共享的完整浏览器**。可对照"**独立执行层**"与"**共享宿主**"。
- **同为"上手第一步就触碰你的浏览器数据"**：[bb-browser](bb-browser-把真实浏览器登录态给Agent当API的CLI与MCP.md)、[browser-use](browser-use-给AI用的浏览器自动化Python库.md) 的"接管已登录 Chrome"与本篇的"迁移 Chrome 数据"，**三者的权限与数据流向标注可合看**。
- **同为"面向 Agent 的能力分发"**：[agent-skills：给 AI 编码 Agent 的生产级工程技能集](agent-skills-给AI编码Agent的生产级工程技能集.md)——本篇把浏览器能力以 **`ego-browser` skill**（`npx skills add citrolabs/ego-lite`）装进各 Agent 宿主，可对照"**技能如何注入 Agent**"这一层的做法。
- **被具体应用嵌进来的下游一例**：[OpenBiliClaw：本地私有的跨平台内容发现 Agent](OpenBiliClaw-本地私有的跨平台内容发现Agent.md)——它 README 明确提到自定义网站采集会**托管 Ego Lite**；可对照"**给 Agent 用的浏览器底座**"如何被具体应用引用。

## 参考来源

- 仓库主页与 README 全文（约 11.5 KB / 158 行，核验日期 2026-11-24）：https://github.com/citrolabs/ego-lite
- 许可证：https://raw.githubusercontent.com/citrolabs/ego-lite/main/LICENSE（MIT，`Copyright (c) 2026 CitroLabs`）；README 末段声明浏览器本体为"a separate, free download"
- 元数据（Star / Fork / Watcher / 创建与推送时间 / 默认分支 / Release 列表 / 文件清单）：ungh.cc `repos`、`releases`、`files` 接口，2026-11-24
- 徽章值（license / stars / forks / issues / contributors / languages·top / last-commit / created-at）：shields.io，2026-11-24
- 文档站与安装指引（README 指向）：https://lite.ego.app/document/；`skills/ego-browser/references/install.md`
