# cc-switch：多款编码 Agent 的统一桌面切换器

> 一句话值得记住的取舍：它把 Claude Code、Codex、Gemini CLI、OpenCode 等**十几款编码工具的 API 供应商配置、MCP / Skills / Prompts、会话与用量**收进**一个 Tauri 桌面应用**——"选预设、填 key、一键切换"，还能在你本机做**路由转发做协议转换与自动故障转移**。卖点是"**不再手改 JSON / TOML / YAML**"，代价是它**会直接改写各工具的配置文件**，且 README 里塞满了赞助商与推广链接。

- 状态：草稿
- 最近核验：2026-12-01（阅读 `main` 分支 `README.md`（约 700 行）、`LICENSE`、文件清单（2260 项）、ungh.cc / shields.io 元数据；**未 clone、未安装、未运行**）
- 适用范围：同时用多款编码 CLI、又被多套供应商配置折磨的开发者；想在一个界面里统一管 MCP / Skills / Prompts 的人；想参考"**Tauri 2 + Rust 后端 + React 前端**如何做一个配置管理型桌面应用"的工程师

## 核心结论

**事实：**

- 仓库 `farion1231/cc-switch`，README 标题 **`CC Switch`**，副标题列了 **12 款工具**（Claude Code、Claude Desktop、Codex、Gemini CLI、Grok Build、OpenCode、OpenClaw、Hermes、Pi、MiniMax Code、Kimi Code、Oh My Pi），功能表里另出现 **CodeBuddy**（合计 13 行）。
- **核心卖点**（README 自述）："**Switch API providers in one click and manage MCP, Skills, and Prompts in one place — no more hand-editing JSON / TOML / YAML config files.**"
- **为什么用它**：各家编码工具配置格式各异，切供应商要手改 JSON / TOML / YAML / `.env`；CC Switch 把这一切搬进一个桌面应用——**切换时只替换连接信息（endpoint、key、model）**，你自己加的 plugins / hooks / MCP / 注释保持不变；README 称**首次重写配置文件前会自动备份**。
- **三种连接模式**：
  - **Direct**：工具直连供应商。
  - **Routing**（本机路由）：请求经你本机转发，做**协议转换**（Anthropic Messages / OpenAI Chat Completions / OpenAI Responses / Gemini Native 之间互转，从而"在 Claude Code 里用 GPT、在 Codex 里用 Claude"）并**自动故障转移**（故障转移队列 + 熔断 + 供应商健康监控，另有 "Rectifier" 修复某些上游处理不了的请求）。
  - **Aggregation**（聚合）：把多家供应商的模型合并进 Claude Code / Codex 的**一个模型列表**，按所选模型路由；README 注明聚合**无故障转移**，且设计上参考了 [opencodex](https://github.com/lidge-jun/opencodex)。
- **统一管理**：**MCP**（一处管理、按工具勾选同步、可从各工具导入）、**Prompts**（按工具的 Markdown 库，启用后写入 `CLAUDE.md` / `AGENTS.md` / `GEMINI.md`）、**Skills**（搜 skills.sh 或从 GitHub / ZIP 一键装，支持 symlink 或复制同步）。
- **会话与用量**：**Sessions** 阅读视图（把各工具的会话日志解析成结构化内容，含每轮摘要、失败标红、大纲与导出）；**用量与成本追踪**（默认扫描各工具本地会话日志，统计请求 / token / 缓存命中 / 输出速度 / 花费；供应商卡片与托盘显示**剩余额度与重置倒计时**，覆盖官方订阅额度、Coding Plan 额度与账户余额）。
- **附加能力**：**账号（Beta）**——登录 GitHub Copilot / ChatGPT / xAI Grok / Kimi Code 把订阅当供应商；**云同步**（WebDAV / S3 兼容）；**Deep Link**（`ccswitch://` 一键导入）；**CLI 工具管理**（Apps 页显示版本 / 安装位置，一键装 / 升级 / 诊断重复安装，Windows 下也能管 WSL 内工具）；内置清理 Claude Code 首次确认、隐藏 AI 署名等工具；多语言（含简繁中文等 8 种）。
- **技术栈（README 明示）**：**Tauri 2 · Rust · React 18 · TypeScript · SQLite**。
- **安装与平台**：Windows（`msi` / Portable，含 arm64）、macOS（`brew install --cask cc-switch` 或 `.dmg`，Universal 构建、已签名公证）、Arch（`paru -S cc-switch-bin`）、Linux（`deb` / `rpm` / `AppImage`）。**系统要求**：Windows 10+；macOS 12+；Linux 需 glibc 2.35+ 与 WebKitGTK 4.1（Ubuntu 22.04+ / Debian 12+，**RHEL / Rocky / Alma 8–9 暂不支持**）。
- **元数据快照**：许可 **MIT**（`Copyright (c) 2025 Jason Young`）；主语言 **Rust**（shields `languages/top` 约 63.6%，另有前端源码）；关注度 ungh **158222 Star / 281 关注 / 10342 Fork** vs shields **158k / 10k**、**461 open Issue、394 贡献者**；**2025-08-04 创建**、`pushedAt` **2026-11-30**；默认分支 **`main`**；**30 Release**（最新 **`v4.0.46`**，2026-12-01）；**2260 文件**（`src` 751、`src-tauri` 634、`docs` 381、`tests` 361、`assets` 78、`.github` 17、`flatpak` 4）。

**判断：**（我的评估，未实测）

- **热度和活跃度都属顶格**：15 万+ Star、`pushedAt` 与核验日相邻、30 个 Release、394 位贡献者——是"被大量真实使用并持续迭代"的强信号，与"个人小工具"量级明显不同。
- **它解决的是真痛点**："多工具 × 多供应商 × 多格式"的组合爆炸，确实是编码 Agent 用户的日常摩擦；把"切换只改连接信息、其余配置不动 + 首次改写前自动备份"作为设计原则，方向是对的。
- **最强也最需要警惕的是 Routing**：本机转发能带来"跨协议复用供应商 + 自动故障转移"的便利，但也意味着**出站请求多经过一个本地进程**，且"退出时把 direct 配置写回"这类状态管理需要你理解它的语义。
- **商业化色彩很浓**：README 顶部有大段 sponsor 与 affiliate 链接，provider preset 里也大量是第三方中转站——**预设≠背书**，填 key 前应自行甄别供应商可靠性与合规性。
- **合规提示由作者自己给出**：README 明确"**在官方客户端之外使用订阅账号可能违反厂商 ToS，风险自负**"——这一点值得当真。
- **可信度**：README 结构清晰、功能表逐工具列了能力与差异；但本文**未 clone、未安装、未运行**，所有行为均来自 README 与元数据。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [farion1231/cc-switch](https://github.com/farion1231/cc-switch) |
| 描述 | `A cross-platform desktop All-in-One assistant for Claude Code, Codex, OpenCode, DeepSeek Harness and more. Only official website: ccswitch.io` |
| 许可证 | **MIT**（`Copyright (c) 2025 Jason Young`） |
| 主语言 | **Rust**（shields `languages/top` 约 63.6%；另有 React/TS 前端源码） |
| 技术栈 | **Tauri 2 · Rust · React 18 · TypeScript · SQLite** |
| 关注度 | ungh **158222 Star / 281 关注 / 10342 Fork**；shields 报 **158k / 10k** |
| 开放 Issue / 贡献者 | **461 open Issue / 394 贡献者** |
| 维护状态 | **2025-08-04 创建**；`pushedAt` **2026-11-30**（与核验日相邻） |
| 默认分支 | **`main`** |
| 发行版 | **30 Release**（最新 **`v4.0.46`**，2026-12-01） |
| 体积 | **2260 文件**（ungh 文件清单，属下界） |

## 功能与形态

- **多工具统一管理**：Claude Code、Claude Desktop、Codex、Gemini CLI、Grok Build、OpenCode、OpenClaw、Hermes、Pi、MiniMax Code、Kimi Code、Oh My Pi（功能表另含 CodeBuddy）。
- **供应商管理**：**90+ 预设**；切换仅替换 endpoint / key / model；支持自定义配置、拖拽排序、导入导出、通用供应商（一份配置同步多工具）。
- **三种连接模式**：**Direct** / **Routing**（本机协议转换 + 故障转移 + 熔断）/ **Aggregation**（多供应商合并为一份模型列表）。
- **MCP / Prompts / Skills**：统一面板；Prompts 按工具写入 `CLAUDE.md` / `AGENTS.md` / `GEMINI.md` 等；Skills 支持 skills.sh 搜索与 symlink / 复制同步。
- **会话与用量**：Session 阅读视图（结构化 / 摘要 / 失败标红 / 导出）；用量仪表盘（token / 缓存命中 / 花费 / 热力图）；供应商卡片与托盘显示额度与余额。
- **账号（Beta）**：GitHub Copilot / ChatGPT / xAI Grok / Kimi Code 订阅当供应商。
- **系统集成**：云同步（WebDAV / S3）、Deep Link（`ccswitch://`）、CLI 工具管理（含 WSL）、托盘切换、自动更新、原子写入与自动备份、8 种语言。

## 使用前需要注意

- **⚠️ README 含大量赞助商与推广 / affiliate 链接**：`## ❤️Sponsor` 一节及 provider preset 里大量是第三方 API 中转站（部分带邀请码）。**预设 ≠ 官方或背书**，填 key 前请自行甄别供应商的可靠性、价格与合规性。
- **⚠️ 用订阅账号当供应商可能违反厂商 ToS**：README 在"Accounts (Beta)"处明确提示"**在官方客户端之外使用订阅账号可能违反厂商服务条款，风险自负**"（除 Codex 的 OpenAI 官方外，其余须走 Routing 模式）。
- **⚠️ 它会直接改写各工具的配置文件**：切换只改连接信息（endpoint / key / model），但**确实会写盘**；README 称**首次重写前自动备份**、另有原子写入与自动备份——**操作前仍建议自行确认备份位置**（"设置 → 数据"）。
- **⚠️ Routing / Aggregation 有明确前提与代价**：Routing 会让**出站请求经本机进程转发**，且退出 CC Switch 时会把 direct 配置写回、下次启动重连；Aggregation **无故障转移**，Claude Code 需 **2.1.243+**，Codex 改列表后需**完整重启**（含后台 daemon）。
- **⚠️ 平台前提较具体**：Linux 需 **glibc 2.35+ 与 WebKitGTK 4.1**（Ubuntu 22.04+ / Debian 12+），**RHEL / Rocky / Alma 8–9 暂不支持**；**Flatpak 不在官方发布内**（需自行从 `.deb` 构建）。
- **⚠️ 体量大、迭代极快**：**2260 文件、30 个 Release、461 open Issue**——功能与配置字段变动频繁，**依赖其行为前建议锁版本**。
- **⚠️ 本文未做任何实测**：**未 clone、未安装、未运行**，未验证切换 / 路由 / 用量统计的实际效果，未审计源码；所有功能描述均来自 `README` 与 ungh / shields 元数据。
- **⚠️ README 中徽章、赞助商图片与相对链接已改写为纯文本或 https 绝对链接**；关注度数据为 **2026-12-01 快照**。

## 什么时候会再看

- 同时用多款编码 CLI、被"多套供应商配置 + 多处 MCP / Skills / Prompts"折磨、想统一到一个界面时。
- 想在 **Claude Code 里用 OpenAI / Gemini 格式的供应商**（或反向），或想要**本机故障转移**时。
- 想参考"**Tauri 2 + Rust 后端 + React 前端**"如何组织一个"配置管理 + 本机路由"型桌面应用时。
- 需要评估"，把订阅账号当 API 用"这类做法的**合规边界**时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同为"编码 Agent 的账号 / 环境切换器"，范式相反**：[claude-switcher：Fail-Closed 账号环境管理器](claude-switcher-Fail-Closed账号环境管理器.md)——那篇是**Fail-Closed 的账号环境管理器**；本篇是**多工具、多供应商的桌面切换 / 路由中心**。可对照"**账号与环境隔离**"与"**供应商与连接统一**"两条思路。
- **都做"把编码 Agent 接到别处"，目标不同**：[free-claude-code：把编码 Agent 路由到免费模型的工具](free-claude-code-把编码Agent路由到免费模型的工具.md)——那篇聚焦"**把请求路由到免费模型**"；本篇的 Routing 是"**跨协议转换 + 故障转移**"的通用能力。可对照"**单一目的路由**"与"**通用路由 / 聚合**"。
- **同为"围绕编码 Agent 的桌面中枢"**：[agent-orchestrator：编排编码 Agent 编队的桌面与移动工作台](agent-orchestrator-编排编码Agent编队的桌面与移动工作台.md)——那篇面向"**编排多个 Agent 编队**"；本篇面向"**配置 / 连接 / 账号的统一管理**"。可对照"**指挥 Agent 干活**"与"**伺候 Agent 配置**"两种中枢定位。

## 参考来源

- 仓库主页与 README（核验日期 2026-12-01）：https://github.com/farion1231/cc-switch
- 官方网站：https://ccswitch.io
- 许可证文件：`LICENSE`（MIT，`Copyright (c) 2025 Jason Young`）
- 元数据：ungh.cc（repos / files / releases）与 shields.io 徽章，2026-12-01

以上信息核验于 2026-12-01：以上内容基于该仓库 `main` 分支的 `README.md`、`LICENSE`、ungh.cc 文件清单与 shields.io 徽章整理。**未 clone、未安装、未运行、未审计源码**，文中功能与技术栈除 README 明确表述外均为文件清单推断或元数据，未经实测。
