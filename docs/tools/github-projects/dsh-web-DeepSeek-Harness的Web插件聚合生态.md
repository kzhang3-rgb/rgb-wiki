# dsh-web：DeepSeek Harness 的 Web 插件聚合生态

> 一个把 DSH Web GUI 插上"全家桶"的插件生态：任务看板、梁神模式、智能体小队、实时浏览器视图、手机远程、SSH 运维、用量统计、皮肤……以 25 个 `@linxin666/dsh-*` 包按需挂载。本文记录它的构成、安装与前提。未安装运行。

- 状态：草稿
- 最近核验：2026-12-02（阅读 `dev` 分支 `README.md`、`LICENSE`、文件清单（10402 项）、ungh.cc / shields.io 元数据；**未 clone、未安装、未运行**）
- 适用范围：已经在用 `dsh web` 或官方 DSH 桌面客户端、想加装任务看板 / 多智能体 / 远程访问等能力的人；想参考"如何用官方 profile 机制做零侵入插件家族"的人

## 核心结论

**事实：**
- 仓库 `zhu1090093659/dsh-web-ui`（README 标题为 `dsh-web`，canonical name `dsh-web`，**与输入名不同**），自述是"面向 DeepSeek Harness（DSH）Web GUI…的模块化插件生态与 AI 智能体开发工作台"，向 npm 公开发布 **25 个 `@linxin666/dsh-*` 模块**（21 个家族包 + 4 个卫星仓包）。
- 它通过 **DSH 官方 profile 机制**挂载到 `dsh web`，自述"零修改侵入官方源码"；既可在 `dsh web` CLI 环境一键装聚合包，也可在官方桌面客户端（DeepSeek Harness Desktop）中开箱即用。
- 主要能力：**任务看板**（Host 权威 Schema v7 五列看板、树状子任务与父卡自治派发、Cron / 单次定时、跨平台防休眠、GitHub / Team Hub / 手机远端 / SSH 远端四路扩展、8 项模型原生工具）、**梁神模式**（极简 Persona、PTC 程序化工具传输、按需工具族温和分页、事实登记簿、调度者架构、老虎机拨杆）、**智能体小队**（可复用成员定义 + 整队 Agent Teams、10 项 `squads_*` 工具）、**实时浏览器视图**（右侧栏 CDP 投屏、隔离 Chromium 与真实已登录浏览器接管、11 项 `browser_*` 工具）、**手机 App 远程访问**（`/ios/v1` WebSocket）、**SSH 运维面板**、**用量统计（Token 银行）**、**会话归档管理**，以及皮肤 / 桌宠 / 预设。
- 创意工坊 [dsh-market.com](https://dsh-market.com) 是它的资产分发站点，前端为纯静态构建，动态能力由 Cloudflare Workers + D1 提供。
- 许可 **Apache-2.0**；主语言 TypeScript 84.7%；默认分支 `dev`。
- 系统要求：npm 安装方式无需额外环境；从源码构建需 **Node.js >= 24.22.3 / >= 26.13.1 与 pnpm**。

**判断：**（我的评估，未实测）
- **它更像"DSH Web 的能力扩音器"而不是单点工具**：把任务自动化、多智能体、浏览器自动化、远程访问、运维、计费统计等一堆"原生 `dsh web` 没做的工程化能力"打包进同一 profile，用一套 `@linxin666/*` 命名空间分发——对重度用户价值在于"一次安装、多处补齐"。
- **"零修改侵入官方源码"是它的核心工程承诺**：走官方 profile 机制挂载，卸载聚合包即可回到纯净状态；这点与"直接改宿主文件"的插件（如 dsh-purge）路线相对。
- **代价是复杂度与表面积都很大**：25 个包、mobile / SSH / CDP / Cron / 公网中继等多条链路，README 自己就列了安装排障、已知限制、公网暴露等坑；门槛在"装配与运维"，不在"功能有没有"。
- **可信度**：README 极详尽（含 npm 包一览、兼容性表、FAQ、已知限制、第三方版权登记），工程化信号强；但本文**未 clone、未安装、未运行**，功能与行为描述来自 README 与元数据。

## 项目信息

| 项 | 值 |
| --- | --- |
| 仓库 | `zhu1090093659/dsh-web-ui`（canonical `dsh-web`） |
| 描述 | `DeepSeek Harness (DSH) Web 插件聚合生态 · 万物皆插件，通过创意工坊分发` |
| 许可 | **Apache-2.0** |
| 主语言 | **TypeScript 84.7%** |
| 技术栈 | TypeScript + React 客户端插件；通过 DSH 官方 profile 机制挂载（`dsh plugin --profile web add ...`）；创意工坊站点为纯静态构建 + Cloudflare Workers / D1 |
| 关注度 | ungh **10698 Star / 655 Fork / 9 关注** vs shields **11k / 655** |
| 社区 | **1 个开放 Issue、143 位贡献者**（shields） |
| 创建 / 推送 | **2026-08-12 创建**、`pushedAt` **2026-12-01**（`updatedAt` 2026-12-01；shields 报 last-commit=today） |
| 默认分支 | **`dev`** |
| Release | **30**（最新 `v0.4.18`，2026-11-12） |
| 文件数 | **10402**（ungh 文件清单，属下界；market 6250 / packages 1816 / .agents 1723 / docs 351 / scripts 105 / team-hub 62 / shared 42 / .github 24 / probe 8 / locale 2） |
| 分发 | npm 命名空间 `@linxin666/dsh-*`；创意工坊 <https://dsh-market.com> |

## 功能与形态

- **挂载方式**：聚合包 `@linxin666/dsh-web-all`，或按需单独安装某个功能包；命令形如 `dsh plugin --profile web add @linxin666/dsh-web-all@latest`，装完重启 `dsh web`。
- **任务看板**（`dsh-task-board`）：Host 权威 Schema v7 五列看板；树状子任务与父卡自治派发；循环 5 字段 Cron / 单次定时；跨平台防休眠（macOS `caffeinate`、Windows `ES_SYSTEM_REQUIRED`、Linux `systemd-inhibit`）；四路扩展（GitHub Issues、Team Hub、手机远端、SSH 远端）；8 项 `task_board_*` 工具。
- **梁神模式**（`dsh-liangshen`）：极简 Persona、`run_code` 程序化工具传输（PTC）、按需工具族温和分页、`fact_register` 关键事实登记、调度者（Dispatcher）架构、新建会话老虎机拨杆。
- **智能体小队**（`dsh-agents`）：可复用小队与成员定义；整队 Agent Teams 协同；10 项 `squads_*` / `squad_member_*` 工具；`$DSH_HOME/dsh-agents/ledger.json` 原子持久化。
- **实时浏览器视图**（`dsh-browser-view`）：右侧栏 CDP 实时投屏；隔离无头 Chromium 或经本地回环 CDP（默认 `http://127.0.0.1:9222`）接管真实已登录 Chrome / Edge（README 称不导出 Cookie）；11 项 `browser_*` 工具与无损区域截图。
- **手机 App 远程访问**（`dsh-remote-bridge`）：仅暴露 `/ios/v1` WebSocket；配对码一次性、有效期 30 秒；README 称默认公网中继开启、隧道与局域网转发默认关闭。
- **SSH 运维**（`dsh-ssh`）：xterm.js Web 终端、SFTP 传输、端口转发隧道、集群批量命令；配置存 `~/.dsh/dsh-ssh.json`。
- **用量统计**（`dsh-usage`）：每日 Token 明细、多供应商余额、编程套餐进度、Token 银行"鲸元券"。
- **会话归档管理**（`dsh-session-archive`）：多维检索、批量归档 / 恢复 / 级联物理删除、自动化生命周期策略。
- **皮肤 / 桌宠 / 预设**：Blue Fantasy 内置皮肤；创意工坊提供动态壁纸（Wallpaper Engine）与互动桌宠。
- **兼容性**：宿主为 `dsh web` 与官方 DSH 桌面客户端；OS 覆盖 macOS / Windows（含 WSL2）/ Linux；网络支持回环 / 局域网 / 公网隧道（Cloudflare Tunnel、Tailscale、FRP、Nginx 反代）。

## 使用前需要注意

- **⚠️ 这是第三方插件家族，非官方组件**：25 个包由个人（zhu1090093659）维护并发布于 npm，通过官方 profile 机制注入；虽然"零修改侵入官方源码"，但**装进 profile 的是第三方代码**，装前应按需评估。
- **⚠️ 从源码构建环境要求具体**：npm 安装方式无需额外环境，但**源码构建需 Node.js >= 24.22.3 / >= 26.13.1 与 pnpm**；README 专门列出 pnpm 严格依赖隔离、构建脚本审批（`allowBuilds: cloudflared / cpu-features / ssh2`）、pnpm 11 `minimumReleaseAge` 门禁等安装排障项。
- **⚠️ 手机远程默认走公网中继**：`dsh-remote-bridge` README 称默认公网可用（中继默认开启），配对二维码编码包含服务地址与令牌（形如 `wss://<origin>/ios/v1?token=...`）；令牌路由带回环门控、配对码一次性 30 秒，但**公网可达即意味着更大的暴露面**，需自行评估。
- **⚠️ 后台任务依赖宿主进程存活**：任务看板由 `dsh web` 后端 Host 统一调度，关闭浏览器标签不影响执行；但**宿主进程停止或整机深度睡眠期间错过的触发点会跳过、不补跑**，"电源保护"只阻止闲置休眠，无法阻止合盖 / 手动休眠 / 断电。
- **⚠️ SSH 凭据与重连语义要留意**：密码与私钥口令存本地 `~/.dsh/dsh-ssh.json`（README 称权限 0600）；README 明示**网络中断重连时可能重新发送非幂等命令**，且终端输出原样返回、不脱敏。
- **⚠️ 仓库 / 安装路径存在命名差异**：仓库名是 `dsh-web-ui`，但 README 里的安装与链接指向 `github.com/zhu1090093659/dsh-web`（`dsh.bundle` 装配清单）；识别来源时需注意这一差异（本文按给定仓库地址收录）。
- **⚠️ 皮肤与素材授权多样**：README 的"来源与版权"登记显示，部分皮肤 / 桌宠来自第三方作者或第三方素材（含 CC BY-NC-SA 4.0、角色 IP 等），**多为非商业用途授权**，二次使用前需核对授权链。
- **⚠️ 本文未实测**：**未 clone、未安装、未运行、未审计源码**；功能描述来自 `dev` 分支 README 与元数据，引用前请自行核对当前版本。
- **⚠️ README 中的徽章、图片与相对链接已改写为纯文本或 https 绝对链接**；关注度数据为 2026-12-02 快照。

## 什么时候会再看

- 已经用 `dsh web` 或官方 DSH 桌面客户端，想补齐任务看板、多智能体、远程访问、运维或用量统计时。
- 想参考"如何用官方 profile 机制做一套**零侵入的插件家族 + 聚合包**"时。
- 需要在 DSH 生态里区分"插件市场（目录）"与"插件家族（内容）"时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **它扩展的宿主**：[deepseek-harness：DeepSeek 开源的 Agent 框架](deepseek-harness-DeepSeek开源Agent框架.md)——本篇是挂在 DSH 上的第三方插件家族，那篇是宿主本体；理解"一切皆插件 + profile 机制"是理解本篇挂载方式的前提。
- **同为生态里的可视化市场**：[dsh-market：DSH 可视化插件市场](dsh-market-DSH可视化插件市场.md)——本篇自带的创意工坊（dsh-market.com）与它名字相近但定位不同，可对照"家族自带的资产工坊"与"装进 DSH 的第三方可视化市场"。
- **另一个方向的市场**：[dsh-plugins-store：DSH 插件市场](dsh-plugins-store-DSH插件市场.md)——那篇是聚合第三方插件的**目录**，本篇是自带创意工坊分发的**插件家族**。
- **同为生态里的桌面端**：[dsh-desktop：为 DeepSeek Harness 打造的插件化桌面端](dsh-desktop-为DeepSeek-Harness打造的插件化桌面端.md)——本篇 README 明确支持在官方桌面客户端 / DSH Desktop 中开箱即用；可对照"桌面容器"与"装进容器的插件家族"。
- **相关对照**：[dsh-TUI：官方首推的 DSH 全屏终端界面](dsh-TUI-DSH官方首推的终端界面插件.md)——把 DeepSeek Harness 搬进全屏终端：**像素鲸鱼头图、流式思考、上下文进度条、TPS 表、双击 Esc 回退**，并且只消费 DSH 公开导出。
- **相关对照**：[dsh-at-file：Codex 式 @文件引用，但已被官方内置取代](dsh-at-file-Codex式@文件引用的DSH插件.md)——在 DSH 输入框敲 `@` 就能检索工作区文件 / 目录，并把相对路径挂到提示词上**：只传路径不读内容，轻量且克制。
- **相关对照**：[dsh-workspace-search：挂在 better-sidebar 里的 VS Code 式工作区搜索](dsh-workspace-search-DSH的工作区关键词搜索插件.md)——给 DSH Web GUI 补一个 VS Code 式搜索页**：按文件名与内容搜索，支持 include/exclude glob、正则与大小写开关，结果在 better-sidebar 内置编辑器里打开。
- **相关对照**：[DSH-better-sidebar：可扩展的侧边栏底座](DSH-better-sidebar-可扩展的侧边栏底座.md)——给 DSH Web GUI 装一套"双工作台"：原生右侧栏 + 自绘底部面板，并把 `ctx.betterSidebar` 服务开给所有插件——社区插件可以往侧边栏注册自己的页面。

## 参考来源

- 仓库主页与 README（`dev` 分支，核验日期 2026-12-02）：<https://github.com/zhu1090093659/dsh-web-ui>
- 创意工坊：<https://dsh-market.com>
- 许可证文件：`LICENSE`（Apache-2.0）
- 元数据：ungh.cc（repos / files / releases）与 shields.io 徽章，2026-12-02

以上信息核验于 2026-12-02：阅读 `dev` 分支 `README.md`、`LICENSE`、文件清单（10402 项）与 ungh.cc / shields.io 元数据。**未 clone、未安装、未运行、未审计源码**，文中功能与技术栈除 README 明确表述外均为文件清单推断或元数据，未经实测。
