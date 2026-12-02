# dsh-agent-teams：DSH 的多智能体协作插件

> 记住三点：它把**一个 DeepSeek Harness 会话**变成**队长（captain）+ 一群可续用的子智能体**；提供**团队协议、14 个协作工具、持久状态、自动共享任务调度器与实时 Web 面板**，**不需要独立的工作流引擎**；用自然语言或 `/agent-teams` 触发，**先出计划（roster + DAG）再批准执行**。

- 状态：草稿
- 最近核验：2026-12-01（阅读 `main` 分支 `README.md`、`LICENSE`、文件清单（982 项）、ungh.cc / shields.io 元数据；**未 clone、未安装、未运行**）
- 适用范围：**DeepSeek Harness（dsh）** 插件，同时支持 **Web 与 Headless**；README 推荐配对为 **Harness `0.2.2-rc.5` + AgentTeams `0.1.32`**；用 `dsh plugin --profile web add ...` 装入

## 核心结论

**事实：**
- 仓库 `NanmiCoder/dsh-agent-teams`；description 为 `DeepSeek Harness 的 Agent Teams 多智能体协作插件，支持多个 AI Agent 组成团队，协同完成复杂任务，实现任务分配、并行执行、成员通信与团队协作。`
- README 自述定位：**"One prompt. A working team."**——`dsh-agent-teams` 把**当前 DSH 会话**变成**队长**，可**装配可续用的子智能体**、把目标拆成**带依赖的任务**、通过**直接消息**协调；由插件提供**团队协议、14 个协作工具、持久状态、自动共享任务调度器与实时 Web UI**，**无需单独的工作流引擎**。
- **核心机制**（README「Why AgentTeams?」表）：**队长主导委派**（当前会话建队、派角色、汇总结果）· **可续用成员**（可被唤醒做聚焦的后续回合）· **工作交接**（重新分配时把前任用 `agent_teams_update_task(status="in_progress", output=...)` 保存的进度交给新成员）· **依赖感知任务**（显式状态，依赖未完成不可认领）· **自动复用与安全接管**（空闲成员认领下一个就绪任务，重分配先撤销旧尝试）· **成员间直接发信**（持久邮箱，不需中转）· **实时活动面板**（分段进度 + 名单 + 交互式任务 DAG）· **先计划后执行** · **质量门**（可选：需求 → 实现 → 验证 → 评审 → 集成契约）。
- **触发方式**：注册了**闭命名空间**的 `/agent-teams` 宿主命令（Web GUI 斜杠菜单出现占位项）；无命令裁决的界面（如 headless CLI）用**手势边界**：任何以 `/agent-teams` 开头的**真实用户消息**都会激活协议，句中提及不算。
- **先计划后执行**：普通 `/agent-teams` 运行会**先暂存未派生的名单与 DAG**（不建子会话、不认领任务）；在面板里编辑、回聊让队长修改同一草稿、丢弃、或点 **Approve & Run** 才真正调度；**只有 Approve & Run 才启用调度**，每个成员从各自第一个就绪任务起步。
- **状态与配置**：团队状态存于 **`<workspace>/.agent-teams/`**（Web 面板读该磁盘真值 + 实时子智能体活动）；`cordis.patch.yml` 可配 `stateDir`、`memberProvider`、`memberModel`、`memberMaxDepth`、`maxMembers`、`toolPolicies`、命名多角色 `profiles` 等。
- **成员模型解析**：默认**零交互**——队长当前 LLM 路由上的成员快照该 provider / model / 推理强度；异构团队请求（显式给某个成员的 `provider` + `model`）才逐个指定；无 per-member 模型提示。
- **边界**（README）：一个队长同时只带一支活跃团队；状态**文件化并在单个 DSH 进程内串行**，**并发进程编辑同一团队不受协调**；面板如实反映持久状态，模型有时会**没做预期的任务状态更新**就结束。
- 仓库还**自带一个开放的 Agent Skills 包 `dsh-plugin-development`**（`npx skills add NanmiCoder/dsh-agent-teams --skill dsh-plugin-development`），并 vendored 一批评审 / 基准 / 测试 / 发布技能。
- 许可 **MIT**（`Copyright (c) 2026 程序员阿江(Relakkes)`）；主语言 **JavaScript 73.4%**。

**判断：**（我的评估，未实测）
- **它把"多智能体编排"下沉成宿主内的一层协议 + 调度器**，而不是独立进程 / 外部编排平台：队长、成员、任务、邮箱、调度器都长在 dsh 会话里，团队状态落在工作区磁盘。对**已经在用 dsh 的人**，这是"**一句话拉起一支可续用、可审核的团队**"的路线。
- **最值得记的不是"多个 Agent"，而是"没被工作流引擎绑住"**：README 反复强调"无独立工作流引擎""不动系统提示 / 工具 schema"，把编排做成宿主原生能力——**代价是强耦合 DSH 的（rc 级）接口**，兼容矩阵写得很细本身就是这种耦合的证据。
- **"先计划后批准"是它的安全阀**：默认先暂存 roster + DAG、要 **Approve & Run** 才建成员会话，这对"多 Agent 会大幅消耗额度 / 上下文"的场景是合理默认；但质量门被 README 明确标注为**完成时审计、不是宿主写入拦截**，别当成强约束。
- **热度高但要盯 rc 兼容**：3.1k+ Star、259 Fork、14 贡献者、46 开放 Issue，README 给出**逐宿主版本的兼容矩阵与固定推荐配对**；**宿主与插件各有独立 latest**——**依赖前建议锁版本 / 锁配对**。
- **可信度：** README 结构清晰、把权力边界（模型工具可见性策略"不是 OS 沙箱 / 授权边界"）讲清；但本文**未 clone、未安装、未运行**，所有机制描述均来自 README 与元数据。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [NanmiCoder/dsh-agent-teams](https://github.com/NanmiCoder/dsh-agent-teams) |
| 描述 | `DeepSeek Harness 的 Agent Teams 多智能体协作插件，支持多个 AI Agent 组成团队，协同完成复杂任务，实现任务分配、并行执行、成员通信与团队协作。` |
| 许可证 | **MIT**（`Copyright (c) 2026 程序员阿江(Relakkes)`） |
| 主语言 | **JavaScript 73.4%** |
| 技术栈 | JavaScript / TypeScript 工程（`lib/` 内提交已构建产物）、pnpm；**DSH Web + Headless** 插件；14 个协作工具 + 文件化持久状态 + 自动共享任务调度器；状态目录 `<workspace>/.agent-teams/`；配置走 `cordis.patch.yml` |
| 关注度 | **3152 / 259 / 3**（ungh.cc，Star / Fork / Watcher）；shields 报 **Star 3.2k、Fork 262、license MIT、last-commit today、created-at august** |
| 开放 Issue / 贡献者 | **46 开放 Issue、14 贡献者**（shields） |
| 维护状态 | **2026-08-12 创建**；`pushedAt` **2026-11-18**（`updatedAt` 2026-11-30） |
| 默认分支 | `main` |
| 发行版 | **26**（ungh 快照，最新 **`v0.1.31`**，2026-11-18）；**README 正文已出现 `0.1.32`** 与 `release-notes/v0.1.32.md` |
| 体积 | **982** 文件（ungh 文件清单，属下界；目录分布：`docs` 439、`skills` 131、`.dsh` 128、`scripts` 87、`lib` 79、`src` 42、`release-notes` 29、`assets` 18、`.agents` 11、`.github` 2） |

## 功能与形态

- **团队协议**：队长主导委派、可续用成员、依赖感知任务、成员直接发信、工作交接、安全接管、实时活动面板、先计划后执行、可选质量门。
- **14 个协作工具**：队长侧有全部业务工具直接可用（无需加载工具 / 额外激活调用）；成员侧持有 4 个协调工具（`agent_teams_claim_task`、`agent_teams_update_task`、`agent_teams_send_message`、`agent_teams_status`）与各自编码 / 研究工具。
- **调度器**：用真实 `running / idle / ready` 状态，每个空闲成员原子认领一个就绪任务并唤醒；进程冷启后重试被搁置的开放工作。
- **Web 面板**：原生「团队协作」标签；分段进度 + 可折叠名单 + 交互式任务 DAG；运行中显示成员所用模型，归档保留成员与任务历史；界面文案随宿主 locale 实时切换中英文。
- **命令与配置**：`/agent-teams [目标]`；`profiles` 可定义完整团队（成员 provider / model / role / 推理强度 + seed 或 captain 规划的任务模板）；`toolPolicies` 按 id 复用成员工具可见性策略。
- **随附技能**：开放 Agent Skills 包 `dsh-plugin-development`；另 vendored 评审 / 审计 / 基准 / 测试 / 发布技能（固定源修订）。
- **兼容矩阵**：README 给出 Harness × AgentTeams 的逐版本测试矩阵与固定推荐配对（当前推荐 `0.2.2-rc.5` + `0.1.32`）。

## 使用前需要注意

- **⚠️ 强耦合 DSH 的 rc 级宿主接口**：插件与宿主**各有独立 latest**，README 用**逐版本兼容矩阵**列出被测配对并建议固定配对；**升级宿主可能让插件暂时对不上**——依赖前建议锁版本。
- **⚠️ 消耗的是你自己的模型额度**：多成员 = 多子智能体并行（`maxMembers` 默认 8），**会显著放大 token / 上下文消耗**；默认"先计划后批准"（Approve & Run 才建成员会话）正是缓解手段，**别绕过它**。
- **⚠️ `toolPolicies` 是"模型工具可见性 / 调用策略"，不是 OS 沙箱或授权边界**：README 明确这一点——它决定成员能看见 / 调用哪些全局工具，**不等于安全隔离**。
- **⚠️ 并发编辑不受协调**：状态**文件化并在单个 DSH 进程内串行**，README 明写**多进程并发编辑同一团队不受协调**；面板如实反映状态，**模型可能漏做预期的任务状态更新**。
- **⚠️ 嵌套子智能体有深度上限**：`memberMaxDepth` 默认 `0`（成员不能再开子智能体），且**受宿主 `subagent.maxDepth` 绝对预算约束**（README 给出 `min(memberMaxDepth, max(0, hostMaxDepth − memberDepth))` 的生效公式）。
- **⚠️ 版本口径以 README 为准**：元数据快照的最新 Release 为 **v0.1.31**，但 README 正文已出现 **0.1.32** 与对应 release notes——**安装时应以 README / 兼容矩阵给出的版本为准，并核对是否已同步到 npm**。
- **⚠️ 本文未做任何实测**：**未 clone、未安装、未运行、未组任何团队**；协议、工具、调度与配置细节均来自 README 与元数据。
- **⚠️ README 中的徽章与相对图片链接（hero / workspace 图、dshfind 徽章等）均改写成纯文本或 https 绝对链接**，关注度数据为 **2026-12-01 快照**。

## 什么时候会再看

- 想给**一个复杂目标**配一支**队长 + 分工成员**的团队，并希望**成员可续用、任务带依赖、能被实时观察**时。
- 想让多 Agent 协作**不离开宿主、不进外部工作流引擎**，且**先在面板审计划再批准执行**时。
- 想参考"**团队协议 + 文件化持久状态 + 自动共享任务调度器 + 实时 Web DAG**"这套多智能体编排怎么在宿主插件里落地时。
- 想对照不同"**多 Agent 编排**"路线（宿主原生插件 / 独立桌面应用 / 角色定义库）时（见下方互链）。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **它就是给这个宿主写的插件，宿主见本篇**：[deepseek-harness：DeepSeek 开源的 Agent 框架](deepseek-harness-DeepSeek开源Agent框架.md)——那是官方自己做的插件化 Agent 框架；本篇是跑在它之上、把会话变成"队长 + 团队"的编排插件。看本篇要理解 DSH 的 profile / patch / 子智能体语义，先看宿主那篇。
- **同为"多 Agent 编排"，形态不同**：[dontbemichael：用现有订阅跑一屋子 Agent 的本地多 Agent 框架](dontbemichael-用现有订阅跑一屋子Agent的本地多Agent框架.md)——那是**面向业务所有者、开箱即用的桌面应用**（办公室里的一屋子会员 + 邮箱 + 审批，跑在你自己订阅上）；本篇是**宿主内的编排协议**（队长 + 可续用子智能体 + 任务 DAG），靠自然语言 / 斜杠命令触发。可对照"**桌面组织**"与"**宿主协议**"两种形态。
- **链条更上游的"编排编码 Agent"工作台**：[agent-orchestrator：编排编码 Agent 编队的桌面与移动工作台](agent-orchestrator-编排编码Agent编队的桌面与移动工作台.md)——那篇面向开发者、以看板四车道组织从任务到 PR；本篇以**队长 + 团队面板 + 任务 DAG**组织同一会话内的协作。可对照两种"**编排界面**"。
- **同为"多角色 Agent"，一个给定义、一个给运行时**：[agency-agents：326 个 AI 专家角色的 Agent 定义库与多工具安装器](agency-agents-326个AI专家角色的Agent定义库与多工具安装器.md)——那篇偏**角色提示词资产**（可装到多种工具）；本篇是**角色 + 运行时**（队长、成员、任务、调度器都在插件里跑起来）。可对照"**定义**"与"**运行**"。

## 参考来源

- 仓库主页与 README（核验日期 2026-12-01）：https://github.com/NanmiCoder/dsh-agent-teams
- 许可证文件：`LICENSE`（MIT，`Copyright (c) 2026 程序员阿江(Relakkes)`）
- 兼容矩阵与发布说明：`compatibility.json`、`release-notes/v0.1.32.md`（README 引用）
- 元数据：ungh.cc（repos / files / releases）与 shields.io 徽章，2026-12-01

以上信息核验于 2026-12-01：上述协议、工具、调度与配置均来自 README 自述，Star / Fork / 时间可能变化。**未 clone、未安装、未运行、未审计源码**，文中功能与技术栈除 README 明确表述外均为文件清单推断或元数据，未经实测。
