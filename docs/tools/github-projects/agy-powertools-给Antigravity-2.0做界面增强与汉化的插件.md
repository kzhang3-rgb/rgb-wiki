# agy-powertools：给 Antigravity 2.0 做界面增强与汉化的插件

> 记录这个"**给 Google 的 Antigravity 2.0（Electron 客户端）做原生界面增强**"的插件；也记下四个使用前要点：它通过**本机调试接口注入界面脚本、不改客户端安装文件**、**强绑定 Antigravity 版本**、**多账号 / 免 TUN 代理 / 冷启动自动重启等默认关闭且涉及系统层操作**、以及**需先装好并启动过一次 Antigravity、需要 Node `>=22.13`**。

- 状态：草稿
- 最近核验：2026-11-27（阅读 `main` 分支 `README.md`（全文，43,417 B）与文件清单（137 项）、`LICENSE`（MIT，1,067 B）、`package.json`（705 B）、ungh.cc / shields.io 元数据；**未 clone、未安装、未运行、未审计源码**）
- 适用范围：Windows / macOS / Linux（含 WSL2）上**已安装 Antigravity 2.0+** 的用户；想参考"**用本机调试接口向官方 Electron 客户端注入界面增强、而不改安装文件**"这类做法的工具作者

## 核心结论

**项目自述（事实）**：README 自述它是"**Antigravity 2.0 原生增强插件**"，一句话——**通过本机调试接口挂载在 Antigravity 2.0 内部，只读解析本地 SQLite 与 JSONL 会话记录，不修改客户端安装文件，也不打开外部网页**。它在左侧栏新增 `Powertools` 页面，提供界面汉化（九种界面语言）、上下文与缓存监控、类 Codex 紧凑排版与阶段汇报、本地用量与请求看板、会话分支与消息编辑、多账号切换、免 TUN 独立代理、SSH 远程与 WSL2 支持等。安装环境要求**先安装并启动过一次 Antigravity**，优先使用本机 Node.js `>=22.13`，没有时自动使用客户端自带的 `agy-node`，**无需 `npm install` 或管理员权限**；`package.json` 版本为 `2.16.10`，徽章自述适配 Antigravity `2.35.0`。许可证为 MIT（`LICENSE`，`Copyright (c) 2026 WhiteBr1ck`）。

**我的判断（未经实测）**：这份插件把"**给闭源 Electron 客户端做界面层定制**"做得相当全面——**走调试接口注入而非改安装包**，安装 / 卸载都有脚本、应用内更新带 SHA-256 校验与失败回滚，工程化程度较高；功能面也比"只汉化"或"只换皮"宽得多（汉化 + 统计 + 用量看板 + 会话增强 + 账号 / 代理 / SSH/WSL 支持）。但要留意三点：**① 它虽自述不改安装文件，仍改变了官方客户端的运行形态**（注入脚本、可能带 `--remote-debugging-port` 重启）；**② 强绑定 Antigravity 版本**（徽章 `2.35.0`，changelog 里大量"适配 2.34 / 2.35"记录）；**③ 多账号、免 TUN 代理、冷启动自动重启等会触碰系统层**（系统凭据管理器、启动参数、自动重启官方客户端），且默认关闭、需确认风险提示。所有功能与机制**均照录 README，我未安装、未运行、未审计源码**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [WhiteBr1ck/agy-powertools](https://github.com/WhiteBr1ck/agy-powertools) |
| 描述 | Antigravity 2.0 原生界面增强插件：界面汉化、类 Codex 紧凑排版与阶段汇报、上下文与缓存监控、会话分支及本地用量面板 |
| 许可证 | **MIT**（`LICENSE`，1,067 B，`Copyright (c) 2026 WhiteBr1ck`） |
| 主语言 | **JavaScript 99.9%**（shields.io `languages/top`，2026-11-27） |
| 技术栈 | 纯 **Node.js**（ESM，`.mjs` / `.js`）+ 前端注入脚本；据 README / `package.json`：通过**本机调试接口（CDP）**挂载、只读解析 SQLite 与 JSONL 会话记录，含 WebGL 着色器（输入框流光）、sidecar 伴生进程与模块化语言包（`lib/locales/`）；运行时依赖 `react-day-picker 10.0.2`，devDependency `esbuild`；Node `engines: >=22.13`；测试用 Node 原生 test runner（`tests/*.test.mjs`）；CI 为 GitHub Actions |
| 关注度 | **811 Star / 37 Fork / 1 关注**（ungh.cc，2026-11-27）/ **1.6k Star / 67 Fork**（shields.io，两源不一致） |
| 开放 Issue / 贡献者 | **9 开放 Issue**、**7 贡献者**（shields.io，2026-11-27） |
| 维护状态 | **2026-11-16 创建**；`pushedAt` 2026-11-25（ungh）；shields `last-commit` 徽章 "today"、`created-at` "november" |
| 默认分支 | `main` |
| 发行版 | **≥30 Release**（ungh 上限，属下界；最新 `v2.16.10`） |
| 体积 | **137 文件**（ungh 文件清单，属下界；顶层含 `README.md`（中文）与 `README_EN.md`、多语 `docs/README_*.md`、`install.ps1` / `install.sh` / `uninstall.ps1` / `uninstall.sh`、`lib/` `scripts/` `sidecars/` `tests/` `skills/` `ui/` 等） |

## 功能与形态

- **界面汉化（九种语言）**：翻译 Antigravity 常用侧栏、菜单、权限弹窗、模型说明、设置页与 Swarm 面板，**不改动聊天正文与代码块**；按需加载的模块化语言包（简体中文、繁體中文、English、Français、日本語、한국어、Deutsch、Español、Русский），支持自定义词典 `custom-i18n.json` 覆盖。
- **上下文与速度统计**：输入框旁查看上下文窗口占用（含缓存复用、压缩次数、Orchestrator 分模型进度）与生成速度（`tok/s`、首字延迟、模型 / 工具耗时、本会话参考费用），支持子智能体统计。
- **本地用量与请求看板**：左侧栏 `Powertools` 页面合并统计桌面端与 `agy` CLI 用量，含用量概览（热力图、模型分布、参考费用）、请求记录、短间隔缓存异常标红、报错一键复制、配额估算与官方参考单价拉取。
- **紧凑排版与阶段汇报**：保留客户端字号，收紧正文行高与段落间距；Agent 连续调用工具时先简要汇报进度，整轮完成后折进顶部用时栏。
- **会话分支与消息编辑**：可从任意历史回答或会话菜单分支出新会话（完整保留历史，含子智能体会话）；点击已发消息旁编辑按钮可原位修改重发。
- **多账号切换（默认关闭）**：基于 Windows 凭据管理器 / macOS 钥匙串 / Linux Secret Service **本地隔离多个 Google 账号，不落明文令牌**；侧栏底部看额度、切号，支持耗尽自动切号。
- **免 TUN 独立代理（默认关闭）**：无需系统全局代理，单独给 Antigravity 注入代理参数与环境变量；内置连通性测试、冷启动未启用提醒，以及可选 `GODEBUG=http2client=0` 缓解 `EOF` 断连。
- **SSH 远程与 WSL2 支持**：桌面端连 `SSH` 远端窗口时直接读取远端会话与用量统计（无需在服务器装插件）；Windows Antigravity 开启内置 WSL2 模式时自动处理跨系统 CDP 连接（兼容 NAT 与 Mirrored）、多账号凭据与重启。
- **其他实用项**：文件右键（引用到输入框 / 打开 / 定位 / 复制）、窗口标题未读数、可选输入框额度边框与用户消息气泡底色；右侧概览支持可折叠的任务进度与当前额度。
- **安装与更新形态**：方式一"**发给 Agent 自动安装**"（把一段话发给 Antigravity 或其他可执行本地命令的 Agent，读取 `docs/INSTALL_AGENT.md` 后统一安装）；方式二"**命令行安装**"（下载最新 ZIP 解压或克隆后在项目目录运行 `install.ps1` / `install.sh`）。覆盖安装会保留已有设置、不强制关闭客户端，完成当前任务后需重启 Antigravity，左侧栏出现 `Powertools` 即可用。应用内更新走 **`Powertools -> 设置 -> 关于 -> 检查更新`**（SHA-256 校验、失败自动回滚）；卸载用 `uninstall.ps1` / `uninstall.sh`，可加 `--keep-settings` 保留个人配置，不影响原有聊天记录与账号。
- **配置与目录**：所有选项在 `Powertools -> 设置` 中实时生效并自动保存；程序安装目录 `~/.gemini/config/plugins/agy-powertools/`，个人设置 / 账号记录 / 配额采样缓存目录 `~/.gemini/antigravity/plugin_data/agy-powertools/`，并支持 `ANTIGRAVITY_USER_DATA_DIR`、`ANTIGRAVITY_CLI_DATA_DIR`、`ANTIGRAVITY_CDP_PORT_FILE` 等环境变量。

## 使用前需要注意

- **⚠️ 它虽自述"不改安装文件"，但改变了官方客户端的运行形态**：README 称通过**本机调试接口挂载在 Antigravity 2.0 内部**、只读解析本地 SQLite 与 JSONL，不修改客户端安装文件；但这意味着它会向官方客户端注入界面脚本，并可能在未检测到调试端口时**自动带参数重启客户端**（macOS 冷启动自动重启；内置防循环保护，也可关闭改手动重启）。改动的是官方产品运行时的行为，需自行确认是否可接受。
- **⚠️ 强绑定 Antigravity 版本**：徽章自述适配 **Antigravity `2.35.0`**；changelog 里大量记录为"适配 2.34 / 2.35 / 2.35.1 / 2.35.2"而改动绑定特征，说明上游客户端改版可能使插件失效或漏译。运行时请确认 Antigravity 版本是否在适配范围内。
- **⚠️ 需要 Node 或客户端自带 runtime，且要"先启动过一次 Antigravity"**：README 要求本机 Node.js `>=22.13`，缺失时回退到客户端自带的 `agy-node`；安装前须**安装并启动过一次 Antigravity**（需已存在用户数据目录与调试端口文件）。
- **⚠️ 多账号 / 免 TUN 代理 / 冷启动自动重启等涉及系统层操作，且默认关闭**：多账号写入系统凭据管理器（Windows Credential Manager / macOS Keychain / Linux Secret Service）；免 TUN 代理会向 Antigravity 注入代理参数与环境变量；冷启动自动重启会**自动重启官方客户端**。README 也提到为规避企业杀软 / EDR 误报多次重构重启脚本（改用静态纯 Node.js 脚本、移除 PowerShell 动态投放等）。开启前请阅读其风险提示。
- **⚠️ 安装后需重启客户端才生效**：完成当前任务后需重启 Antigravity，左侧栏出现 `Powertools` 才可用；覆盖安装会保留已有设置，不强制关闭当前客户端。
- **⚠️ 未实测**：本笔记仅据 README / 文件清单 / 元数据整理，**未 clone、未安装、未运行任何安装 / 卸载 / 更新脚本、未使用任何功能、未审计源码**；汉化范围、注入机制、只读解析、缓存与用量统计、多账号 / 代理 / SSH / WSL2 机制、原子更新与回滚**均为 README 自述，未独立验证**。

## 什么时候会再看

- 想在 **Antigravity 2.0 客户端**里同时得到**中文界面 + 上下文 / 缓存监控 + 本地用量看板 + 会话增强**时
- 想参考"**用本机调试接口（CDP）向官方 Electron 客户端注入界面增强、而不改安装文件**"这类做法时
- 想对照"给现成 AI 编码客户端做界面层定制"的**不同侵入层级**（换皮 / 解包汉化 / 注入式增强）时

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。

## 参考来源

- 仓库主页与 README（核验日期 2026-11-27）：https://github.com/WhiteBr1ck/agy-powertools
- 许可证文件：`LICENSE`（MIT，Copyright (c) 2026 WhiteBr1ck）
- 包描述：`package.json`（`agy-powertools`、`version 2.16.10`、`private: true`、`engines.node >=22.13`、依赖 `react-day-picker 10.0.2`、devDependency `esbuild`）
- 仓库元数据（Star / Fork / 关注 / 贡献者 / 开放 Issue / 创建与推送时间 / 默认分支 / Release 数 / 文件数）：https://ungh.cc/repos/WhiteBr1ck/agy-powertools 与 shields.io，2026-11-27

以上信息核验于 2026-11-27：Star / Fork / Release 等易变信息可能变化；ungh.cc 报 **811 Star / 37 Fork / 1 关注**，与 shields.io 报 **1.6k Star / 67 Fork** 两源不一致，均已如实记录并注明来源；Release 数 `30` 为 ungh 接口上限、属下界。功能、安装方式、注入机制、系统层操作与跨平台支持**均来自 README 自述**，**未 clone、未安装、未运行、未审计源码**；插件自身为 MIT，但**被增强的 Antigravity 客户端为 Google 产品，改动其运行时行为的边界需自行确认**。
