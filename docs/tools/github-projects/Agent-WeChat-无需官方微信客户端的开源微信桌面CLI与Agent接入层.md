# Agent WeChat：无需运行官方微信的开源微信桌面、CLI 与 Agent 接入层

> 用 Rust 直接实现微信协议/客户端的非官方替代：桌面 App、`wx` CLI、HTTP/WebSocket API、OpenClaw 插件共用后端，覆盖私聊群聊、朋友圈、视频号、语音视频通话、收藏、转账、联系人隐私等，并兼容官方 Linux 版配置档。MIT、约 4.1k★、17 贡献者、30 Release；但它直接触碰账号、支付与隐私功能，非官方协议极可能违反微信条款并带来封号、数据损坏与 Agent 提示注入风险，本笔记仅记元数据、结构与风险，不写安装/运行步骤。

- 状态：草稿
- 最近核验：2026-12-29（读 `main` 分支 `README.md` 前段（9,337 字符）、`README.zh-CN.md` 文件信息、`package.json`、ungh 文件清单（2,868 项）、Release 与元数据；**未下载/安装客户端、未登录任何微信账号、未读写官方配置档、未调用 CLI/API/OpenClaw 插件、未使用任何“免账号体验”**）
- 分类：敏感类别（非官方微信客户端 / 账号自动化 / 消息与支付接口 / AI Agent 接入）；仅记录元数据、结构与风险

## 核心结论

- **它是什么**：`thisnick/agent-wechat`（Agent WeChat）自述为“开源微信客户端替代品，支持桌面端、AI agents 与自动化”，口号“无需运行官方微信（without running the official WeChat app）”；基于官方微信 Linux 实现，用 Rust 直接与微信通信，目标是给桌面、CLI、HTTP API、AI Agent 完整客户端能力。
- **差异化（README 自述）**：不走 RPA/自动化点击——不做 GUI 点击、无障碍树抓取、VNC 容器、Windows DLL/内存 Hook（这些会随客户端更新失效）；而是“Talks to WeChat directly in Rust”；性能/稳定性主张未验证；实际上是对微信协议的独立实现，可能涉及逆向工程。
- **能力覆盖面（README 自述）**：完整 API/CLI 访问微信账号——私聊、群聊、原图/视频、语音消息、视频号（Channels）、表情、语音/视频通话、朋友圈（Moments）、收藏（Favorites）、**转账（transfers）**、联系人隐私（contact privacy）等；同时给桌面 App、`wx` CLI、HTTP/WebSocket API、OpenClaw 插件共享后端，支持 JSON CLI、事件流、scoped API tokens、无头媒体调用、离线 profile 读取。
- **兼容官方 Linux profile**：可在官方微信 Linux 版关闭时原地读写其受支持配置档，或独立运行；协议库 `wechat-protocol` 为纯 Rust、`wasm32` 兼容，可嵌入 Rust/WASM/Node.js，无需 daemon；所以它既可做全功能客户端，也可做 Agent 的底层协议库。
- **热度与体量**：ungh **2,808 Star / 1,329 Fork / 8 关注**；shields **4.1k Star / 1.8k Fork / 52 open Issue / 17 contributors / MIT / 顶层语言 70.2% / last_commit=last sunday / created=february**（两源 Star 差异较大，分别记录）；创建 2026-02-01，2026-12-27 推送、2026-12-28 更新；**2,868 项文件（ungh 下界）**（`.rs` 1,304、`.mjs` 375、`.ts` 328、`.tsx` 181、`.c` 111、`.mdx` 88、`.css` 75、`.md` 68），`packages/` 2,511、`docs/` 154、`scripts/` 109、`.github/` 33、根 21、`interfaces/` 18、`.changeset/` 11、`deploy/` 7、`.agents/` 3、`.claude/` 1；**30 个 Release（ungh 截断）**，最新 `v4.18.0`（2026-12-26 23:40），同日 18:35 `v4.17.0`、`crates-v4.18.0`（21:58，Rust libraries）；每个应用 Release 带 2.8 KB 小文件与多个约 70–113 MB 安装包，下载数十至数百次。
- **包/许可**：`package.json` name `agent-wechat`、description “Standalone native WeChat daemon, CLI and OpenClaw channel”、version **0.1.0**、private、ESM、MIT；devDeps 为 Biome、changesets、turbo、TypeScript；根 `LICENSE`（MIT），但微信协议/官方客户端/商标与用户数据不属 MIT 授权范围。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [thisnick/agent-wechat](https://github.com/thisnick/agent-wechat) |
| GitHub 描述 | Open source WeChat client alternative for desktop, CLI, API & AI agents (OpenClaw) · 开源微信客户端 |
| 许可 | **MIT**（根 `LICENSE`、`package.json`、README 徽章）；不覆盖微信商标、官方客户端/协议、用户聊天数据与第三方服务 |
| 主语言 | Rust（`.rs` 1,304）+ JS/TS/TSX（`.mjs` 375、`.ts` 328、`.tsx` 181）+ C（111，可能为 FFmpeg/native）；shields 顶层语言 70.2% |
| 统计（ungh） | **2,808 Star / 1,329 Fork / 8 关注**；shields：**4.1k Star / 1.8k Fork / 52 open Issue / 17 contributors** |
| 创建 / 更新 / 推送 | **2026-02-01T10:54:54Z / 2026-12-28T11:04:24Z / 2026-12-27T17:24:51Z** |
| 默认分支 / Release | `main`；**30 个 Release（ungh 截断）**，最新 `v4.18.0`（2026-12-26 23:40），同日 `v4.17.0`（18:35）、`crates-v4.18.0`（21:58，无资产） |
| 文件清单 | **2,868 项（ungh 下界）**：`packages/`（2,511）、`docs/`（154）、`scripts/`（109）、`.github/`（33）、根 21、`interfaces/`（18）、`.changeset/`（11）、`deploy/`（7）、`.agents/`（3）、`.claude/`（1） |
| 文档/清单 | `README.md` 9,337 字符、`README.zh-CN.md` 5,999 字符；`LICENSE`；`package.json`；`docs/` 154 项（含 `docs/public/demo/` 截图）；`docs` 站点 thisnick.github.io/agent-wechat；`packages/` monorepo、`interfaces/`、`deploy/`、`.changeset/`；Trendshift 徽章 |

## 功能与形态

**（一）原生协议客户端替代官方 App。** 纯 Rust `wechat-protocol` crate + daemon 直接与微信服务通信，桌面 UI 与 CLI/API/OpenClaw 插件都调用同一后端；README 强调不是 UI 自动化/RPA/内存 Hook；协议实现是逆向/复刻，随微信协议更新需频繁适配（v4.17→v4.18 同日发布）。

**（二）全功能账号访问。** 消息、群、媒体、语音视频通话、朋友圈、视频号、收藏、表情、转账、联系人隐私；`wx` CLI 支持 JSON 输出，HTTP/WebSocket API 有事件流，scoped API tokens 限制权限，OpenClaw 插件可作为 AI Agent channel；`interfaces/` 18 可能含多个前端/插件接口；`deploy/` 7 提供部署配置。

**（三）Profile 兼容与可嵌入。** 可读写官方 Linux 微信受支持 profile（官方 App 关闭时），或独立运行；离线读取 profile；`wechat-protocol` 可嵌入 WASM/Node/Rust，无需启动 daemon；“Try it without an account”章节提供无账号体验（可能为演示模式/离线 profile，未验证）。

**（四）工程与发布。** Monorepo（packages 2,511、docs 154、interfaces 18、deploy 7、scripts 109、changesets 11、turbo 配置）；Rust workspace + Node/TS 前端；GitHub Releases 30+，最新 v4.18.0 附多平台 70–113 MB 安装包；`crates-v4.18.0` 单独发布 Rust 库；`.github/` 33、`.agents/` 3、`.claude/` 1 含开发/Agent 配置。

## 使用前需要注意

- **⚠️ 非官方客户端/协议，封号与法律风险高**：微信官方未授权第三方客户端/协议；直接通信、读写账号数据、调用未公开接口可能违反微信/腾讯服务条款、触发风控/封号/设备封禁，甚至涉及计算机信息系统/不正当竞争等法律风险；本笔记不提供下载、登录、协议使用或配置步骤；不要在主力微信/绑定支付/工作号上试。
- **⚠️ 涉及支付、转账与高度隐私**：README 宣称覆盖转账、钱包/收藏/联系人隐私/通话/朋友圈/视频号；这类功能一旦被恶意扩展、API token 泄露或 Agent 被提示注入，可能造成资金损失、聊天记录/联系人外泄、冒充发言、发错消息/转账；仅凭 README 无法确认转账是只读查询还是可发起，任何情况下都不应让 LLM 自动执行资金/隐私操作。
- **⚠️ 给 AI Agent 的完整账号权限是重大攻击面**：HTTP/WebSocket API、`wx` CLI、OpenClaw 插件共享完整微信后端；scoped API tokens 若配置不当/泄露，同机网页、恶意提示、日志/截图、第三方插件可被用来读消息、发消息、拉群、获取媒体；“Agent 接入”放大 prompt injection、过度授权与审计缺失风险；需严格最小权限、无转账、人工确认与隔离网络，但本笔记不建议实际授权个人主账号。
- **⚠️ 读写官方 Linux profile 可能损坏数据**：兼容官方 profile 的原地读写依赖微信内部存储格式/加密密钥，版本不匹配、同时运行官方客户端、异常退出或 bug 可导致 profile 损坏/丢消息/登录态失效；README 说需官方 App 关闭，但未提供恢复保证；务必用一次性测试账号/备份，且不要把 profile、数据库、密钥提交/上传。
- **⚠️ 闭源官方+开源替代的供应链与版本风险**：应用 Release 70–113 MB 多平台二进制、30+ 版本（v4.17/v4.18 同日）、52 open Issue、17 贡献者；Rust 代码虽可审，但依赖/FFmpeg/前端/OpenClaw 插件/安装包构建链庞大；1,304 Rust 文件与 2,868 项清单不可能由本笔记审计；MIT 不授权微信商标/协议/官方素材，商用/分发须评估。
- **⚠️ 热度与版本不一致**：ungh 2,808★/1,329 fork 与 shields 4.1k★/1.8k fork 差异明显（快照时间或统计口径不同，shields 约 2026-12-28）；package.json 0.1.0 与应用 v4.18.0 版本体系不同（monorepo 包版本 vs 产品版本）；52 open Issue 相对更新频率不一定被及时修复。
- **⚠️ 未实测**：未下载/安装/登录、未连接任何微信服务或官方 profile、未验证“无需官方 App”、全功能 API、跨平台/协议稳定性/安全性；所有能力来自 README 与文件结构。

## 什么时候会再看

- 仅作为“非官方协议客户端替代 RPA/GUI 自动化”的架构案例，研究纯 Rust 协议库、多入口共享 daemon、WASM 嵌入与 Agent channel 工程时（合规研究，不实际接入账号）。
- 评估微信第三方客户端的账号/法律风险、支付/隐私权限、Agent prompt injection 与 token 最小权限设计时。
- 对比 WCLab（只改微信本地实验缓存）与 Agent WeChat（直接实现客户端协议）两种“非官方微信工具”路线时。

## 相关笔记

- [返回 GitHub 项目收藏索引](README.md)
- [WCLab：在 iPhone 上开关微信灰度的实验管理器](WCLab-在iPhone上开关微信灰度的实验管理器.md)

## 参考来源

- [thisnick/agent-wechat（GitHub）](https://github.com/thisnick/agent-wechat)
- [项目 README](https://github.com/thisnick/agent-wechat/blob/main/README.md)
- [项目 README（简体中文）](https://github.com/thisnick/agent-wechat/blob/main/README.zh-CN.md)
- [项目文档站](https://thisnick.github.io/agent-wechat/)
- [ungh.cc 仓库元数据](https://ungh.cc/repos/thisnick/agent-wechat)

> 核验说明：以上基于 2026-12-29 的 README 前段、package.json、文件清单、Release 与 ungh / shields 快照；未下载安装、未连接任何微信账号或 profile、未审计协议实现，账号安全/法律/隐私风险均未验证；本笔记不提供安装、登录或 API/Agent 使用步骤。
