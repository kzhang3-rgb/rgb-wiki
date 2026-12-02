# t3code：把编码智能体收进一个控制平面

> 记录它把 Claude Code、Codex 等本机编码 Agent 统一到一个「桌面 / 网页 / 手机同源」控制界面的做法，也记下三个使用前要点：**源码 MIT 但品牌商标另有限制**、**发行版基本只有每日 nightly**、以及**远程接管本机 Agent 意味着把执行权放到网络上**。

- 状态：草稿
- 最近核验：2026-11-24（阅读 `main` 分支 `README.md`、根 `LICENSE`（MIT 全文 1,070 字节）、文件清单（33,444 项）与顶层文件、Release 列表、ungh.cc / shields.io 元数据；**未 clone、未安装、未运行、未接入任何 Agent**）
- 适用范围：**桌面端**（macOS / Windows / Linux）+ **移动端**（iOS / Android）+ **浏览器**；需本机已安装并登录至少一个编码 Agent（如 Claude Code、Codex）

## 核心结论

**项目自述（事实）**：描述为 `The best way to control Claude Code, Codex and more from any computer or phone`，README 副标题是 `The open-source control plane for coding agents.` 一句话——**把本机运行的编码 Agent 收进一个统一控制面**，在电脑上开线程，用手机批准下一步。

**四个最该记住的点：**

1. **它自己不卖 Token，只驱动你已登录的 Agent**：README 强调 "T3 Code does not resell tokens. It drives the agents you are already signed in to."，支持 **Claude Code、Codex、Cursor、OpenCode、Grok Build、Antigravity、Kiro、Pi、Muse Code、fx** 以及任何 **ACP** 协议 Agent。
2. **一套服务、多端同源**：桌面 / 网页 / 手机是同一台服务端，各端看到同一批线程；**远程接入**支持局域网、**Tailscale** 或官方 **T3 Connect**。
3. **把 Git 与性能当卖点**：每个线程可独立在工作树（worktree）里跑，可在界面里 review diff、一键 commit / push / 开 PR；README 明说"把掉帧当 bug"。
4. **开源但品牌受限**：源码 **MIT**，但 README 专门用 "Trademarks and forks" 一节声明 **MIT 只覆盖源码，不含 T3 Tools, Inc. 的名称、字标、Logo、应用图标**；fork 必须换自己的品牌并注明"非官方"。

**我的判断（未经实测）**：这是一个**热度极高的编码 Agent 控制面**（74,812★、480 贡献者），方向是"**不重造 Agent，只统一入口**"，与它自述的定位一致。但要留意：**发行渠道以每日 nightly 为主**（Release 列表几乎全是 `v0.1.12-nightly.*`，最新一条为 2026-11-24 当天构建），说明仍在快速迭代、无稳定版承诺；**仓库体积巨大**（33,444 文件，且顶层 `ts` 文件约 26,023 个，含 `.repos/` 下 vendored 的 `effect`、`alchemy-effect` 等依赖源码），clone 与构建成本不低。所有功能描述**均照录 README，我未 clone、未安装、未运行**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [pingdotgg/t3code](https://github.com/pingdotgg/t3code) |
| 描述 | `The best way to control Claude Code, Codex and more from any computer or phone`（README 副标题：`The open-source control plane for coding agents.`） |
| 官网 / 下载 | <https://t3.codes>（下载入口 <https://t3.codes/download>） |
| 许可证 | **MIT**（根 `LICENSE`，全文 1,070 字节）；**源码授权不含商标/品牌**，另见 `TRADEMARK.md` |
| 主语言 | **TypeScript 96.7%**（shields.io `languages/top`，2026-11-24）；文件构成 33,444 项中 `.ts` 26,023、`.tsx` 1,985、`.json` 1,120、`.mdx` 624、`.md` 608 |
| 技术栈 | **TypeScript** 为主，含 `.astro`（Astro）页面、`vite.config.ts`、`tsconfig.effect.json`（Effect 生态）、`pnpm` 工作区（`pnpm-workspace.yaml`） |
| 关注度 | **74,812 Star / 12,420 Fork / 124 关注**（ungh.cc，2026-11-24）；shields 报 76k Star、13k Fork |
| 开放 Issue / 贡献者 | **约 1,300 开放 Issue**（shields `issues` = "1.3k open"）、**480 贡献者**（shields.io，2026-11-24） |
| 维护状态 | **2026-02-08 创建**；`pushedAt` 2026-11-24、`updatedAt` 2026-11-24（ungh）；`last-commit` 徽章 "today" |
| 默认分支 | `main` |
| 发行版 | **≥30 Release（下界）**（ungh 上限约 30 条即触顶，实际远超）；最新 tag `v0.1.12-nightly.20261124.5178`（2026-11-24）；列表几乎全为 **nightly** 构建 |
| 体积 | **33,444 文件**（ungh 文件清单，属下界）；顶层含 `README.md` / `LICENSE` / `TRADEMARK.md` / `CONTRIBUTING.md` / `SECURITY.md` / `AGENTS.md` / `CLAUDE.md` / `t3.json` |

## 使用前需要注意

- **⚠️ 远程接管本机 Agent = 把执行权放到网络上**：手机 / 其它机器能批准并驱动你电脑上运行的编码 Agent。走 **Tailscale** 时依赖其网络边界，走 **T3 Connect / 隧道**时等于把控制入口暴露到公网，**认证、访问控制与网络暴露面必须自己评估**，不要在不可信网络下随手上线。
- **⚠️ 发行渠道以每日 nightly 为主**：Release 列表几乎全是 `v0.1.12-nightly.*`，**没有稳定的正式版承诺**，功能与数据格式可能随时变动；生产使用需自担风险。
- **⚠️ 它驱动的是你已登录的账号，不是它自己的额度**：README 明说不卖 Token、只驱动你已登录的 Agent（Claude Code / Codex 等），因此**计费与账号合规遵循你原有订阅**；这类"把订阅额度接到编码 Agent"的用法，是否贴合各服务条款需使用者自行判断。
- **⚠️ 源码 MIT，但品牌不属于你**：README 的 "Trademarks and forks" 声明 **MIT 仅覆盖源码**，T3 的名称 / 字标 / Logo / 应用图标受商标保护；**公开 fork 或再分发必须换品牌并明确标注非官方**。
- **⚠️ 仓库庞大、构建成本高**：33,444 文件、约 26,023 个 `.ts`，且含 `.repos/` 下 vendored 依赖源码；clone 与首次构建的磁盘 / 时间开销明显大于普通项目。
- **⚠️ 含 `AGENTS.md` / `CLAUDE.md`**：仓库承认使用 AI 编码工具辅助开发，阅读源码时需把"AI 生成代码"与"人工设计"分开看。

## 什么时候会再看

- 想给"**多个本机编码 Agent 一个统一入口、且能手机远程审批**"找现成实现时
- 想参考"**每个线程独立 worktree + 一键 PR**"与"**多端同源服务端**"的架构时
- 想对照其它"编排 / 控制编码 Agent"的工具时（见"相关笔记"）

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [codex-with-chatgpt](codex-with-chatgpt-把ChatGPT当规划大脑接给Codex.md)：同为"给编码 Agent 加控制 / 规划层"的思路——那条路是**用 ChatGPT 网页版当规划大脑、只读 MCP 桥接**，本篇是**把本机 Agent 收进统一控制面 + 多端审批**，可对照两者在"思考端"上的不同取舍。
- [paseo](paseo-编排多个编码Agent的桌面与移动开发环境.md)：同为"**桌面 + 移动编排多个编码 Agent**"的开发环境，可对照两者在"本地多 Agent 编排"上的做法。
- [agent-orchestrator](agent-orchestrator-编排编码Agent编队的桌面与移动工作台.md)：同样是编排编码 Agent 编队的桌面工作台，可对照"控制面"与"编队编排"两种定位。
- **同为"把 Git 与 worktree 摆进审阅界面"，服务对象不同**：[FoldGit](FoldGit-原生macOS的Git客户端与代码文档阅读器.md)——本篇是**编码 Agent 控制平面**（每线程独立 worktree，界面里 review diff、commit / push / 开 PR）；那篇是**人用的原生 macOS Git 客户端**（仓库分组、工作树、提交 / 目录双视角、Markdown 预览）。可对照"Agent 跑完顺手审"与"人专门开窗审"两种工作流。

## 参考来源

- GitHub 仓库：<https://github.com/pingdotgg/t3code>
- README：<https://github.com/pingdotgg/t3code/blob/main/README.md>
- Releases：<https://github.com/pingdotgg/t3code/releases>
- 官网：<https://t3.codes>
- 元数据来源：ungh.cc（`repos` / `releases` / `files`）与 shields.io 徽章，均于 2026-11-24 核验
