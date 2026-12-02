# agent-browser：Vercel 出的、给 AI Agent 用的原生 Rust 浏览器自动化 CLI

> 记录它反直觉的那一面：不是给 Agent 一个"写代码驱动浏览器"的库，而是把浏览器做成**一条条 shell 命令 + 带 `@e1` 引用的无障碍树快照**——Agent 一次只发一条命令、看完快照再发下一条，像人用命令行那样操作浏览器。

- 状态：草稿
- 最近核验：2026-11-24（阅读 README 全文、根目录 `LICENSE`、完整文件清单、Release 列表、贡献者列表与 shields.io / ungh.cc 元数据；**未 clone、未安装、未运行、未真正驱动浏览器**）
- 适用范围：`npm install -g agent-browser` 或 `npx agent-browser`（也可 Homebrew）即可用；原生二进制覆盖 macOS（ARM64/x64）、Linux（ARM64/x64，glibc 与 musl）、Windows（x64）；底层为 **Rust + Chrome DevTools Protocol（CDP）**。从源码构建需 Node.js 24+、pnpm 11+ 与 Rust 工具链。

## 核心结论

**项目自述（事实）**：agent-browser 是一个**原生 Rust CLI**，给 AI Agent 一个"能一条命令一条命令地驱动"的浏览器。核心机制是 `snapshot` ——它把页面返回成**紧凑文本 + 每个元素的引用 `@e1`**；Agent 对某个 ref 执行操作，再重新读快照确认结果，如此循环。浏览器在命令之间**保持打开**，所以每一步都是一次很短的 shell 调用。

**三条最值得记的点：**

1. **CLI 优先、命令式驱动**：每个命令发给一个**首次使用时启动的后台 daemon**，由它**通过 CDP 控制浏览器**；每个 `--session` 各有一个 daemon 与浏览器。默认 daemon 在**空闲一小时后关闭无头浏览器并退出**（若配置了 session persistence 会先保存状态）。"一次一条命令 + 快照回读"是它区别于"库式/一次跑完一个任务"的设计。
2. **默认无头、可接真实 Chrome**：默认浏览器是 **Chrome for Testing**，默认无头；可用 `--cdp` 或 `--auto-connect` **附着到正在运行的 Chrome**（CDP 模式），也可用 `--engine` 选 **Lightpanda / Obscura** 引擎，或接 Browserbase / Browserless / Browser Use / Kernel / AgentCore 等**云浏览器**；还支持在 iOS 模拟器里驱动 Mobile Safari。
3. **同时面向 Agent 生态**：内置随版本走的 **skills**（`agent-browser skills get core` 等），可经 `npx skills add vercel-labs/agent-browser` 装进 Agent 宿主；对 MCP 客户端提供 `agent-browser mcp`（**stdio** 上的 MCP server）；还有 `webmcp`、`flow`、`chat`、`batch`、`plugin` 等集成与编排命令。

**我的判断（未经实测）**：它把"浏览器自动化"**降维成命令行**，这对**已经会用 shell 的编码 Agent**（Claude Code / Codex 等）很合身——不需要 Agent 写 Python，只要会跑命令、会读快照。安全面也写得比较完整（auth vault、域名白名单、action policies、`confirm`/`deny` 审批），但**"给不可信 Agent 一个能点击、能提交表单、能读你登录态的真实浏览器"本身就带风险**，其规模（54k Star）也意味着它已成为这条路线的事实主流之一。**我没有安装或运行**，命令行为、云 provider 与引擎均为照录 README。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [vercel-labs/agent-browser](https://github.com/vercel-labs/agent-browser) |
| 描述 | "Browser automation CLI for AI agents" |
| 归属 | 组织 `vercel-labs`（Vercel）；README 标注为 "Vercel Labs Product" |
| 许可证 | **Apache-2.0**；路径为仓库根目录 `LICENSE`（203 行，约 10.1 KB），署名 **`Copyright 2025 Vercel Inc.`**（LICENSE 附录 boilerplate 已填入该署名） |
| 主语言 | **Rust 92.4%**（shields.io `languages/top`，2026-11-24） |
| 技术栈 | Rust（原生 CLI + 后台 daemon）· **Chrome DevTools Protocol（CDP）** · 默认 **Chrome for Testing**（无头）· 可选引擎 Lightpanda / Obscura · 可选云浏览器 provider（Browserbase / Browserless / Browser Use / Kernel / AgentCore）· 顶层另有 `packages/dashboard`（Next.js 观测面板，含多个 provider 图标） |
| 关注度 | **53,601 Star / 3,757 Fork / 113 Watcher**（ungh.cc，2026-11-23）；开放 Issue **146**、贡献者 **121**（shields.io，2026-11-24） |
| 主贡献者 | `ctate`（426 次提交）、`Railly`（103）、`lahfir`（77）、`github-actions[bot]`（68） |
| 维护状态 | **2026-01-11 创建**；ungh 报 `pushedAt` 2026-11-23、`updatedAt` 2026-11-23；`last-commit` 徽章 "yesterday"（**活跃**） |
| 默认分支 | `main` |
| 发行版 | **30 个 Release**（ungh.cc，2026-11-24），最新 **`v0.43.0`（2026-11-12）**，均由 `github-actions[bot]` 发布；每个 Release 附带多平台原生二进制资产（macOS/Linux/Windows）。**tag 总数未核实**（Release 数与 tag 数不必然一致） |
| 体积 / 目录 | `main` 分支 **685 个文件**；顶层以 `docs`（218）、`cli`（156）、`packages`（133）、`examples`（83）、`skill-data`（27）、`evals`（21）、`scripts`（8）、`benchmarks`（8）为主；根目录含 `README.md`、`LICENSE`、`CHANGELOG.md`、`AGENTS.md`、`agent-browser.schema.json` |
| npm / 文档 | npm 包 `agent-browser`；文档站 <https://agent-browser.dev> |

## 能力与命令（README 自述）

CLI 把命令按组组织（`agent-browser --help` 看全量）：

| 组 | 命令 | 说明 |
| --- | --- | --- |
| 导航与读取 | `open` `back` `forward` `reload` `read` `snapshot` `get` `is` | 打开/读取页面；`snapshot` 返回带 `@eN` 引用的紧凑快照 |
| 交互 | `click` `dblclick` `fill` `type` `press` `keyboard` `hover` `focus` `select` `check` `uncheck` `scroll` `drag` `upload` `mouse` `find` | 点击、输入、表单、拖拽、上传等；`find` 支持 CSS / 文本 / XPath / 语义定位 |
| 等待 | `wait` | 等加载、等元素、等条件 |
| 采集 | `screenshot` `pdf` `record` `download` `diff` | 截图、导出 PDF、录屏、下载、页面 diff |
| 页面与网络状态 | `cookies` `storage` `network` `set` `clipboard` `eval` `pushstate` | 取 Cookie / storage / 网络，执行 `eval` |
| 标签页/框架/对话框 | `tab` `frame` `dialog` | 多标签、iframe、弹窗 |
| 调试与性能 | `console` `errors` `highlight` `inspect` `trace` `profiler` `vitals` `react` `a11y` | 控制台、错误、追踪、性能、a11y |
| 会话与鉴权 | `session` `state` `auth` `profiles` `confirm` `deny` | 会话隔离、状态保存、auth vault、审批 |
| Agent 与集成 | `skills` `mcp` `webmcp` `flow` `chat` `batch` `plugin` | 技能、MCP、编排 |
| 观测 | `stream` `dashboard` | 观测流与面板 |
| 安装/维护 | `install` `upgrade` `doctor` `connect` `close` | 装浏览器、升级、自检、连接、关闭 |

其它 README 明确的要点：

- **操作是一次一条命令**：`open example.com` → `snapshot -i`（列出可交互元素及 ref）→ `click @e1` → `get url` → `close`。
- **ref 只在快照当时有效**：页面导航或 DOM 变化后要**重新 snapshot** 再使用 ref。
- **点击会"失败而不是误报成功"**：当目标是隐藏、禁用、视口外或被别的元素（如同意横幅）遮挡时，点击会失败——需先移除遮挡、重新快照、再重试。
- **会话隔离**：每个 `--session` 有独立的 daemon 与浏览器；默认空闲 1 小时后关闭无头浏览器并退出（可配持久化）。
- **接真实 Chrome**：`--cdp` / `--auto-connect` 附着到已运行的 Chrome；另有 `profiles` 管理浏览器 profile。
- **MCP / Skills**：`agent-browser mcp` 起 stdio MCP server；`skills get core [--ref commands|--full]` 取与版本匹配的技能指令。
- **平台**：npm 包按宿主挑对应原生二进制（macOS ARM64/x64、Linux ARM64/x64 glibc/musl、Windows x64）。

## 使用前需要注意

- ⚠️ **Agent 自动点击/提交是有副作用的**：它能点按钮、填表单、按回车、上传下载，README 甚至专门说明"点击失败而不是误报成功"。**让 Agent 自主操作一个真实浏览器时，误点提交、下单、发消息、删数据都是可能的**——README 提供了 `confirm` / `deny` 与 action policies，但要不要用、边界设在哪儿是使用者的责任。
- ⚠️ **登录态与凭据**：`--cdp` / `--auto-connect` 可附着到你**正在运行的、已登录的 Chrome**，等于把"你已登录的一切"交给驱动它的 Agent；`auth`（auth vault）、`cookies`、`storage`、`state`、`profiles` 也都能触及会话与凭据。**授权前务必想清楚：哪个 Agent、能动哪些站点、能不能读凭据。**
- ⚠️ **把浏览器暴露给不可信 Agent / 不可信输入的风险**：`eval` 能在页面执行脚本、`network` / `console` 能读到页面与请求内容；若 Agent 被**页面内容（提示注入）**左右，可能被诱导执行危险操作。README 的 Security 文档提到 **content boundaries**、域名白名单等护栏，但这类护栏是"给对齐模型的边界"，**不应等同于沙箱**。
- ⚠️ **验证码 / 反爬 / 站点条款**：项目支持云浏览器 provider 与可选引擎（含面向自动化/轻量的内核）。**自动化操作、绕过站点防护与批量访问，可能触及目标站点的服务条款与当地法规**；用前请自行核对。
- ⚠️ **命令行为未在本笔记验证**：以上命令组、会话模型、云 provider、引擎均照录 README，**我未安装、未运行、未真正驱动浏览器**，不保证在特定环境可用或行为一致。
- ⚠️ **项目仍在快速迭代**：核验时推送与发布都活跃（最新 `v0.43.0`），命令面很宽，**版本间可能有变化**；同时有 **146 个开放 Issue**，可能撞到未修问题。
- ⚠️ **tag 数、是否使用 Fastify 未核实**：README 只提到"后台 daemon"与 `dashboard` / `stream` 观测能力，**未出现 Fastify 字样**；我没有读代码，无法确认 daemon 的具体实现框架，tag 总数也未核实。

## 什么时候会再看

- 需要给**已经会用 shell 的编码 Agent**（Claude Code / Codex 等）加上"操作浏览器"的能力，又不想让 Agent 写代码时。
- 想参考"**把浏览器做成命令行 + 无障碍树快照引用**"这条路线，以及"**CLI 优先、MCP 只是其中一种入口**"的做法时。
- 想对照"**浏览器自动化给 Agent 用**"的几种形态：CLI（本篇）· Python 库 + CDP · MCP 服务器（Playwright 系 / Chrome DevTools 系）· 复用登录态当 API（bb-browser）。
- 需要**安全边界**的参考：auth vault、域名白名单、action policies、`confirm`/`deny`、content boundaries 等怎么设计时。
- 想核对"原生 Rust 二进制 + npm 分发 + 多平台 CI 发布"这种工程姿势时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **被它在 README 里点名的对立方**：[ego-lite：给 AI Agent 用的、与用户并行的浏览器](ego-lite-给AI-Agent用的共享浏览器.md)——ego lite 官方把本篇（与 browser-use）归为"**a bridge to the browser, not a browser of their own**"（驱动别人的浏览器、数据难完整继承、连接不稳、用户与 Agent 抢浏览器），自居"**从设计之初就为两者共用而生的一个浏览器**"（每个 Agent 一个隔离 Space、能力包成 JS 函数一次调用）。可对照"**CLI 桥**"与"**共享宿主**"。
- **相关对照**：[agent-desktop：给 AI Agent 用的桌面操作 CLI](agent-desktop-给AI-Agent用的桌面操作CLI.md)——一句话值得记住的取舍：它让 AI Agent **不用截图、不做像素匹配**就能操作桌面 App——把操作系统的**无障碍树（accessibility tree）**读成 JSON，给**每个可操作元素一个 ref**…。

## 参考来源

- 仓库主页与 README 全文：https://github.com/vercel-labs/agent-browser
- 许可证：https://raw.githubusercontent.com/vercel-labs/agent-browser/main/LICENSE（Apache-2.0，`Copyright 2025 Vercel Inc.`）
- 元数据（Star / Fork / Watcher / 创建与推送时间 / 默认分支 / Release 列表 / 贡献者）：ungh.cc `repos`、`releases`、`contributors` 接口，2026-11-24
- 徽章值（license / stars / forks / issues / contributors / languages・top / last-commit / created-at）：shields.io，2026-11-24
- 完整文件清单（685 条目）：ungh.cc `files/main` 接口，2026-11-24
- 文档站：https://agent-browser.dev

以上信息核验于 2026-11-24。未 clone / 未安装 / 未运行 / 未真正驱动浏览器。
