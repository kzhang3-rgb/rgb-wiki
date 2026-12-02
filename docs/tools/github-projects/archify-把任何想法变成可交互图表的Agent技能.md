# archify：把任何想法、计划或代码库变成可交互图表的 Agent 技能

> 一个给 AI Agent（Claude Code / Codex / Cursor / opencode / GitHub Copilot）用的**图表生成技能**：把"一个想法、一份计划、一个代码库"变成**可交互的 HTML 图**——**10 种图表类型**、**4 种风格的一页答案**、**Architecture Diagnosis**（读仓库做依赖星图 + 3D 模型）、**1080p 60fps 的 Story video** 与 **PR/MR 走查**。

- 状态：草稿
- 最近核验：2026-12-01（阅读 `main` 分支 `README.md`（约 44.5 KB / 608 行）、`LICENSE`、`NOTICE`、`LICENSE-MIT`、文件清单（2144 项）、Release 列表与 ungh / shields 元数据；**未 clone、未安装 Skill、未跑 `node archify/bin/archify.mjs`、未生成任何图或视频、未试用 DSH 插件**）
- 适用范围：想在**文档 / 博客 / 汇报 / 代码评审**里用 Agent 生成**可交互架构图、流程图、时序图、ERD 等**；想参考"把一套『typed JSON IR + 原子化校验 + last-good 交付』固化成 Agent 技能"的做法；或想在 Claude Code / Codex / Cursor 等宿主里装一个产图技能时

## 核心结论

**事实：**

- 仓库 `tt-a1i/archify`；description 为 `Turn any idea, plan, or codebase into an interactive diagram or one-page answer: 10 diagram types, Architecture Diagnosis, Story video and PR walkthroughs. An Agent Skill for Claude Code, Codex, Cursor and more.`；README 自述 "Turn anything you want to understand, plan, or share into an interactive visual."
- 许可 **Apache-2.0**（根 `LICENSE`）；README 声明**历史 MIT 授权仍有效**（见 `NOTICE`、`LICENSE-MIT`）；**第三方组件保留各自许可**；软件许可**不改变你所创作内容的所有权**，也**不授予使用 Archify 商标的一般许可**。
- 主语言 **JavaScript**（shields `languages/top` 87.8%）。
- 关注度 ungh **101448 Star / 236 关注 / 6951 Fork** vs shields **102k / 7k**、**159 open Issue、101 贡献者**。
- 创建 **2026-04-15**、`pushedAt` **2026-11-29**（`updatedAt` 2026-11-30）；默认分支 **`main`**；**28 Release**（ungh 返回 28 条、未触约 30 条上限，可视为完整）；**2144 文件**；当前稳定版 **v3.3.3**（2026-11-30）。
- **10 种图表类型**：Architecture、Workflow、Sequence、Data Flow、Lifecycle、ERD、Class、Tree、Timeline、Waterfall（其中 **ERD / Class / Tree / Timeline / Waterfall 为 v3.1 新增**）。各类型有推荐用途（如 Architecture 用于组件 / 服务 / 存储 / 边界，Sequence 用于 API 调用 / 缓存回退 / 鉴权 / 异步链路）。
- **一页答案 explainer**：把回答做成**结论先行**的一页——**4 种风格**，一个面板一个问题，面板里放表格 / 步骤 / 图表 / 代码与**校验过的图**；主张**可引编号来源**，**仓库摘录钉到某个 commit** 并在来源卡里打开；一个 HTML 文件即可分享，可**导出 PNG / WebP / JPG 长图或打印 PDF**。
- **Architecture Diagnosis**（**内置于技能、无需额外安装**）：读仓库并把依赖画成**径向星图（Atlas）**与**可旋转 3D 模型**，报**依赖环 / 强耦合模块 / 复杂度热点 / 层规则破坏**，每条链回源码，并给出可交回 Agent 的**修复任务**；支持 **JS/TS、Python、Java、Go、Rust、C、C++**；结果是一个**离线 HTML 文件**。它与架构图联动时，每个组件可显示 issue 数。
- **Story video**：给任意图加**带时间线和字幕的 Story 模式**，用 **Export → Story video** 以 **1080p、60 fps** 录制 **WebM 或 MP4**；多张图也可编排进一个舞台页 / 视频。
- **PR / MR walkthrough**：默认安装含 **`archify-pr`** 配套技能；在你准备 PR 时把改动**标在图上**，并可把明暗两版图附到 **GitHub PR / GitLab MR**；对文档、锁文件、格式化等**小改动保持沉默**，只对**实质性 diff** 提供图。
- **工程要点**：**typed JSON IR**（每个渲染模式都有 schema 与可复现源）；**原子化校验**（schema / layout / HTML-SVG / route / label-to-route clearance **全通过**才用候选替换 last-good）；`validate --json` 与 `deliver --json` 失败时返回**稳定 rule code、精确 subject、实测证据与受支持的修复项**，而不是 Node 堆栈；`preview` 是**仅回环**（随机 `127.0.0.1` 端口）的桌面模式，只在最新候选通过全部关卡后刷新，失败时保留上一版。
- **零依赖 CLI**：`node archify/bin/archify.mjs` 提供 `doctor` / `demo` / `guide` / `validate` / `preview` / `deliver` / `compare`（`compare` 用于 Architecture Delta：把校验过的 Before / Delta / After 快照做对比并给机器回执）。
- **安装**：`npx -y skills@latest add https://archify.si --skill archify --skill archify-pr --agent cursor --global --copy --yes`（`--agent` 支持 `cursor` / `codex` / `claude-code` / `opencode` / `github-copilot`）；也可让 Agent 读 `https://raw.githubusercontent.com/tt-a1i/archify/main/llms.txt` 自行安装；**DeepSeek Harness** 走社区插件 `dsh plugin --profile web add @tt-a1i/archify-dsh@1.2.0`。
- **联网行为**（README 声明）：可能 **GET 固定的稳定版 manifest**，**只为显示可选的更新提醒，从不下载或安装更新**；服务器只看到常规 HTTP 元数据（IP 与时间），**看不到版本 / Agent / 项目数据 / 提示词 / 账号或设备 ID / ETag**；可 `ARCHIFY_UPDATE_CHECK_DISABLED=1` 关闭联网与提醒状态写入，`ARCHIFY_UPDATE_NOTICE_DISABLED=1` 或 `--no-update-notice` 让页面保持原样。
- README 含**大量赞助与推广位**：Sponsors（**Kimi Work / Supercode / OpenLux / PackyCode / AICodeMirror / ZTURBO / Infistar**，多为**第三方 AI 模型 API 中转 / 代理服务**且各自带注册返利链接）、**WeChat Pay + Alipay 打赏码**、Discord / 微信 / QQ 群（QQ `1121948602`）与作者 X 账号；README 同时声明 "Archify is free and open source. Third-party online services and paid plans are operated by their respective providers and do not represent Archify."

**判断：**

- 核心价值在**"把『让 Agent 画图』做成一条带门禁的产线"**：不是随便让模型吐 SVG / Mermaid，而是 **typed JSON IR + 原子化校验 + last-good 交付**，把"看起来对"变成"schema / 布局 / 路由 / 标签间隙都过才交付"。这套思路**可迁移到任何"让 Agent 产出可校验文件"的场景**。
- 它的**真实卖点是"交付形状"而非"画得好看"**：产物是**自包含 HTML**（下载即可离线打开、交互随文件走），再加导出 PNG / WebP / JPG / PDF / 视频 / 分享卡——面向"给别人看 / 评审 / 汇报"。
- **维护上偏"高热度 + 快迭代"**：创建约 7 个月、**28 Release**、v3.3.3、**101 贡献者**、159 open Issue；README 明确把"自动 Mermaid 解析、托管分享、WYSIWYG 编辑"**排除在范围之外**，说明它有清晰取舍而非什么都做。
- **README 的商业密度要单独看**：Sponsors 几乎全是**第三方 AI API 中转 / 代理服务**且带注册返利链接——这些服务的合规性与稳定性由各自提供方决定，**与项目本身的开源价值应分开评估**。
- **许可要分层**：当前 **Apache-2.0**，**历史 MIT 授权仍有效**（`NOTICE` / `LICENSE-MIT`），第三方组件另有许可——再分发时建议保留 `NOTICE` 与署名。

## 项目信息

| 项 | 内容 |
| --- | --- |
| 仓库 | [tt-a1i/archify](https://github.com/tt-a1i/archify) |
| 用途自述 | `Turn any idea, plan, or codebase into an interactive diagram or one-page answer: 10 diagram types, Architecture Diagnosis, Story video and PR walkthroughs. An Agent Skill for Claude Code, Codex, Cursor and more.` |
| 许可证 | **Apache-2.0**（`LICENSE`）；**历史 MIT 授权仍有效**（`NOTICE` / `LICENSE-MIT`）；第三方组件保留各自许可 |
| 主语言 | **JavaScript**（shields 87.8%） |
| 形态 | Agent 技能（`archify` + `archify-pr`）+ 零依赖 Node CLI + 自包含 HTML 产物 + 官网 / Proof Lab + DSH 社区插件 |
| 关注度 | ungh **101448 Star / 236 关注 / 6951 Fork** vs shields **102k / 7k**、**159 open Issue、101 贡献者** |
| 时间 | 创建 **2026-04-15**；`pushedAt` **2026-11-29**；`updatedAt` 2026-11-30 |
| 默认分支 / Release / 文件 | `main` / **28 Release**（最新稳定 v3.3.3，2026-11-30）/ **2144 文件** |
| 结构要点 | `archify/`（技能真源：`SKILL.md`、`bin/archify.mjs`、`schemas/`、`modules/code-analysis/`、`references/`、`examples/`）· `test/` · `docs/`（含 `docs/cases/`、`authoring-cookbook.md`）· `website/` · `benchmarks/` · `experiments/` · `integrations/deepseek-harness/` · `viewer/` · `community/` |

## 功能与形态

- **10 种图表类型**：Architecture（组件 / 服务 / 存储 / 边界）· Workflow（CI/CD、审批、工具调用、runbook）· Sequence（API 调用、缓存回退、鉴权、异步链路）· Data Flow（管线、血缘、PII、消费方）· Lifecycle（状态、重试、等待、终态）· ERD（表 / 列 / 键 / 基数）· Class（类 / 接口 / 成员 / 类型关系）· Tree（单亲层级）· Timeline（事件挂到一条时间轴、每来源一条泳道）· Waterfall（一次请求 / 一次 Agent 运行的时间去哪了）。
- **一页答案 explainer（4 种风格）**：结论先行、一个面板一个问题；步骤与它解说的图**并排**、读到哪亮到哪；点节点可打开完整交互视图；可导出长图或打印 PDF。
- **Architecture Diagnosis（Code Analysis）**：依赖星图（Atlas）+ 可旋转 3D 模型，报依赖环 / 耦合 / 热点 / 层规则破坏，附修复任务；**结果为一个离线 HTML**。
- **Story 与 PR**：Story 模式（时间线 + 字幕）可录 **1080p 60fps WebM / MP4**；`archify-pr` 在准备 PR 时把改动标在图上、可附到 GitHub PR / GitLab MR。
- **交互与链接**：`?` 图例、`/` 查找节点、`Upstream` / `Downstream` 触达、`R` 路径、`L` 角色对比、`M` 概览雷达、`F` 演示舞台；稳定链接可还原 `#focus=` / `#route=` / `#lens=` 等视图。
- **CLI**：`doctor` / `demo` / `guide` / `validate` / `preview` / `deliver` / `compare`；`preview` 仅回环、`deliver --open` 为 commit 后的一次性交接（打开失败不影响交付成功）。
- **本地化**：`meta.locale` 已内置 `en` / `zh-CN` / `zh-TW` / `es` / `ko` / `ar` / `ru`，可用 `meta.translations` 覆盖单条文案。

## 使用前需要注意

- **⚠️ README 商业密度高**：Sponsors 区几乎全是**第三方 AI 模型 API 中转 / 代理服务**（Kimi Work / Supercode / OpenLux / PackyCode / AICodeMirror / ZTURBO / Infistar），**均带注册返利链接**，另有打赏码与社群入口——这些服务的**合规、定价与稳定性由各自提供方决定**，请与项目本身的开源价值分开评估。
- **⚠️ 未安装、未运行、未生成任何产物**：本篇所有能力（10 图类型、Diagnosis、Story video、PR 走查、原子化校验与交付）均来自 README 与目录结构，**未 clone、未安装 Skill、未跑 CLI、未生成图 / 视频、未审计 `archify/SKILL.md` 全文**。
- **⚠️ 高热度但仍在快速迭代**：创建约 7 个月、**28 Release**、v3.3.3、159 open Issue、**101 贡献者**，`pushedAt` 为 **2026-11-29**；**图表类型、schema 与 CLI 参数都可能变动**，直接依赖前建议**锁版本 / 锁 commit**。
- **⚠️ 许可要分层、要保留声明**：当前 **Apache-2.0**，但**历史 MIT 授权仍有效**（`NOTICE` / `LICENSE-MIT`），且**第三方组件另有许可**；软件许可**不改变你创作内容的所有权**，也不授予使用 Archify 商标的许可——再分发与商用前请读 `LICENSE` / `NOTICE`。
- **⚠️ 技能会写入你的工程**：安装会把技能放进 `~/.claude/skills/`、`~/.agents/skills/`、`~/.config/opencode/skills/` 等位置（`--copy` 为拷贝、否则可能软链）；`deliver` 会**原子替换目标文件**、`--open` 会拉起本地文件，注意写入范围与版本保存。
- **⚠️ 存在联网行为（可关）**：安装版可能 GET 固定 manifest 检查更新以显示可选提醒（**声称不上传版本 / Agent / 项目 / 提示词 / 账号或设备 ID**）；如需完全离线，用 `ARCHIFY_UPDATE_CHECK_DISABLED=1`。
- **⚠️ 有明确的"不做什么"**：README 声明**自动 Mermaid 解析、托管分享、WYSIWYG 编辑在范围之外**；它**不是通用绘图编辑器、也不是 Mermaid 主题**——选型前请确认你要的正是"技术意图 → 沟通产物"这条线。
- **⚠️ 时间与时长类图有"示意"风险**：Timeline 与 Waterfall 的示例用**示意数据**，README 也提示**只有当时间戳 / 时长来自日志或 trace 时才当作真实**；引用这类图时需先确认数据来源。

## 什么时候会再看

- 需要**用 Agent 把架构 / 流程 / 时序等图做成可交互 HTML**、并希望**产物带来源与校验**时。
- 想给**代码库做一次依赖诊断**（依赖环 / 耦合 / 热点 / 分层破坏）并拿到**离线 HTML 报告**时。
- 想参考"**typed JSON IR + 原子化校验 + last-good 交付 + 结构化修复回执**"这套**让 Agent 产出可校验文件**的工程范式时。
- 想把**评审 / 汇报**做成**图 + 一页答案 + 录制视频 / 分享卡**的统一产物时。
- 想在 **DeepSeek Harness / Claude Code / Codex / Cursor** 里装一个产图技能，或对照不同宿主的技能安装方式时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **都是"让 Agent 产出图表的技能"，偏重不同**：[svg-diagram：手写 SVG 图表的 Agent 技能与 linter](svg-diagram-手写SVG图表的Agent技能与linter.md)——那篇**让 Agent 手写 SVG 常规图表并配一个可判定的 linter**，产物是**纯 SVG、可 diff、无运行时**；本篇让 Agent 产出 **typed JSON IR → 自包含 HTML**，并带**原子化校验 + 视觉交互**。可对照"**静态矢量图表 + 规则检查**"与"**交互式 HTML + 全链路门禁**"两条路线。
- **都从代码库读出结构，落点不同**：[floorplan：用 AI 把代码库画成可交互地图](floorplan-用AI把代码库画成可交互地图.md)——那篇把**已有代码库画成白话可交互地图 + Health check**（不读 runtime、只画图理解）；本篇的 **Architecture Diagnosis** 把**依赖画成星图 / 3D 模型并报依赖环、耦合与分层破坏**（附修复任务与源码链接）。可对照"**面向非开发者的白话地图**"与"**面向工程的结构诊断**"。
- **都是"用代码 / 脚本产出复杂插图的技能"**：[anatomy：做机器等距解剖插图的 Agent 技能](anatomy-做机器等距解剖插图的Agent技能.md)——那篇**用绘图库造等距机械实体图并做几何审计**（无穿透证明 + 线条端点检查），偏**机制插图**；本篇偏**系统 / 流程类图表**且自带**布局与路由校验**。可对照"**机制插图的几何自检**"与"**系统图的结构自检**"。

## 参考来源

- 项目仓库与 README：https://github.com/tt-a1i/archify
- 许可证：https://raw.githubusercontent.com/tt-a1i/archify/main/LICENSE（Apache-2.0）；历史 MIT 授权见 `NOTICE`、`LICENSE-MIT`
- 技能真源与参考：`archify/SKILL.md`、`archify/schemas/README.md`、`archify/modules/code-analysis/docs/USAGE.md`、`docs/authoring-cookbook.md`、`CHANGELOG.md`、`ROADMAP.md`
- 在线资源：官网 https://archify.si 、Proof Lab https://archify.si/gallery.html 、场景指南 https://archify.si/guide.html
- 元数据（Star / Fork / 关注 / 创建与推送时间 / 默认分支 / Release / 文件清单）：ungh.cc `repos`、`releases`、`files` 接口，2026-12-01
- shields 徽章（`stars` / `forks` / `issues` / `contributors` / `license` / `languages/top` / `last-commit` / `created-at`），2026-12-01

以上信息核验于 2026-12-01。
