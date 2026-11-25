# agent-skills：给 AI 编码 Agent 的生产级工程技能集

> 一句话说明：这是 Google Chrome 团队工程师 **Addy Osmani** 做的"**工程流程技能包**"——把资深工程师在写码各阶段（定需求 / 拆任务 / 写码 / 验证 / 评审 / 上线）用的**工作流、质量门与反合理化话术**，拆成一整套 `SKILL.md` 指令包，装进 Claude Code、Codex、Cursor、Gemini CLI 等编码 Agent 里，让 Agent 按同一套流程办事。它的价值不在"让 Agent 多会什么"，而在"**给 Agent 套一层工程纪律**"；但技能本体**是写给模型的 Markdown 指令，不是可执行代码**，"装上 ≠ 有效"。

- 状态：草稿
- 最近核验：2026-11-24（阅读 `README.md` 全文（414 行，含 25 技能表、命令表、各客户端安装说明、Project Structure）、`LICENSE`（MIT 全文）、`docs/skill-anatomy.md`（技能格式规范，204 行）、一份示例 `skills/code-review-and-quality/SKILL.md`（看 frontmatter 与正文结构）、Release 列表、`main` 分支文件清单，并核对元数据与 shields 徽章；**未 clone / 未安装任何 skill / 未在任何客户端里试跑**）
- 适用范围：面向**编码类 AI Agent**的**流程约束型**技能包；分发上支持 Claude Code（插件市场）、Codex、Cursor、Gemini CLI、GitHub Copilot、Kiro、OpenCode、Windsurf、Antigravity、Command Code 等；推荐走 `npx skills add`（vercel-labs 的 skills CLI）；技能依赖宿主对 skill 的**自动发现与触发**能力

## 核心结论

1. **事实：这是一套按"软件开发生命周期"组织的 Agent 技能包。** `main` 分支文件清单里共有 **26 个技能目录**，每个技能是 `skills/<name>/` 下的独立目录 + 一个必备的 `SKILL.md`；frontmatter 只允许 `name` + `description`（遵循 agentskills.io 规范），可选带该技能专属的 `scripts/` 与 `references/`。
2. **事实：技能本体是"写给模型的指令"，不是可执行代码。** README 明确说 "These aren't generic prompts - they're opinionated, process-driven workflows"；技能由 `SKILL.md` 的 `description` 被注入系统提示词、由 Agent 按触发条件自取。只有个别技能附带可选脚本（如 `skills/accessibility-engineering/scripts/audit-a11y.sh`、`skills/constraint-driven-development/scripts/quality-gate.mjs`），仓库层面的 `scripts/`（13 个）是**贡献者用的校验 / 评测工具**，不是运行技能所必需。
3. **事实：它把工程文化"写进流程"。** README 自述取材 Google 工程文化（`Software Engineering at Google` 与 Google 工程实践指南），并把 Hyrum's Law（API 设计）、Beyonce Rule 与测试金字塔（测试）、变更规模与评审速度规范（评审）、Chesterton's Fence（简化）、trunk-based development（Git 工作流）、Shift Left 与 feature flag（CI/CD）等直接嵌进各技能的分步工作流里。
4. **事实：作者是 Addy Osmani 及两位合作者。** README 的 Team 表标注 Creator 为 `@addyosmani`（Addy Osmani，公开身份为 Google Chrome 团队的知名工程师 / 开源作者，本笔记未独立核对其具体职务）；Collaborator 为 `@federicobartoli`（Federico Bartoli）与 `@nucliweb`（Joan León）。
5. **事实：迭代频繁、社区体量很大。** 2026-02-15 创建，到 2026-11-18 已发出 **19 条 Release**（`0.5.0` → `0.6.17`）；当前 **119,830 Star / 12,452 Fork / 583 关注 / 63 开放 Issue / 90 贡献者**（2026-11-24）。
6. **事实：分发与集成面很宽。** 除 `npx skills add`（一次装全 25 个技能，或按 `--skill` 单装）外，还提供 Claude Code 插件市场、Codex 原生插件、Gemini CLI 原生技能、Cursor / Windsurf（写进 `.cursor/` 或 rules）、OpenCode（`.opencode/skills/`）、Copilot、Kiro、Antigravity、Command Code 等多套宿主接入方式。
7. **口径不一致（需注意）**：README 的一节标题写 "All 25 Skills"、Quick Start 也写 "install all 25 skills"，但同页 Project Structure 表又写 `skills/ (26 skills)`；**文件清单实测为 26 个技能目录**，多出的一个是 `accessibility-engineering`（未出现在 25 技能表里）。采信时建议以文件清单为准并注明口径。

**个人判断（未验证）**：这个仓库真正可借鉴的是它的**组织方法**——把"资深工程师的隐性纪律"显式化为 `SKILL.md` 的三件套：**分步工作流 + 反合理化表（Rationalizations）+ 验证门（Verification）**，并配一套 `docs/skill-anatomy.md` 格式规范与校验 / 评测脚本。但**技能的实际效果我未验证**，且它改变的是 Agent 的"行为约束"，效果高度依赖模型是否遵循、宿主是否支持技能自动触发、以及项目自身是否已有冲突的规则。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [addyosmani/agent-skills](https://github.com/addyosmani/agent-skills) |
| 描述 | 自述 "Production-grade engineering skills for AI coding agents."——把资深工程师的工作流、质量门与最佳实践封装成技能，让 AI Agent 在开发各阶段一致执行 |
| 归属 / 作者 | 个人账号 `addyosmani`；Creator：Addy Osmani（`@addyosmani`），Collaborator：Federico Bartoli（`@federicobartoli`）、Joan León（`@nucliweb`） |
| 许可证 | **MIT**（根目录 `LICENSE`，MIT License 全称，署名 `Copyright (c) 2025 Addy Osmani`；shields 报 `MIT`） |
| 主语言 | **JavaScript 75.8%**（shields languages/top，2026-11-24）；实际是**"文档 + 少量 Node.js 脚本"型**：核心为 Markdown 技能 / 规则 / 检查清单，脚本集中在 `scripts/`（校验、评测）与个别技能的 `scripts/` |
| 关注度 | **119,830 Star / 12,452 Fork / 583 关注 / 63 开放 Issue / 90 贡献者**（ungh.cc 与 shields.io，2026-11-24） |
| 维护状态 | **2026-02-15 创建**；ungh 报 `pushedAt` **2026-11-18**、`updatedAt` **2026-11-23**（距核验日 1 天内，活跃）；默认分支 `main` |
| 版本 | **19 条 Release / 19 个 tag**（`0.5.0` → `0.6.17`）；最新 `0.6.17`（2026-11-18） |
| 体积 | `main` 分支 **262 个文件**；结构含 `skills/`（26 技能）、`agents/`（5 个 persona）、`references/`（7 份共享检查清单）、`commands/` 与各客户端适配目录（`.claude/`、`.gemini/`、`.codex-plugin/`、`.opencode/`、`.agents/`）、`hooks/`、`scripts/`、`evals/`、`docs/` |
| 是否可执行 | **技能本体是 Markdown 指令（`SKILL.md`），不是可执行代码**；仅少数技能带可选脚本，仓库无独立可运行应用 |

## 收录技能（26 个）

下表按 README 的生命周期阶段归类（核验日期 2026-11-24）。前 25 行取自 README 的 "All 25 Skills" 表；第 26 行 `accessibility-engineering` **仅出现在文件清单与 Project Structure 表**，未列入该表。

| 技能 | 阶段 | 作用（README 摘要） |
| --- | --- | --- |
| `using-agent-skills` | Meta | 把到来的工作映射到合适的技能工作流，并定义共享操作规则 |
| `interview-me` | Define | 一次一问的访谈，逼出用户**真正想要**的（而非以为自己想要的），直到约 95% 置信度 |
| `idea-refine` | Define | 发散 / 收敛思维，把模糊想法变成具体提案 |
| `spec-driven-development` | Define | 写任何代码前先写 PRD：目标、命令、结构、代码风格、测试、边界 |
| `constraint-driven-development` | Define | 访谈出质量底线（含默认阈值），写 `CONSTRAINTS.md`，并按成本放置检查，专门抓"Agent 为凑绿而关检查 / 跳测试" |
| `planning-and-task-breakdown` | Plan | 把 spec 拆成小而可验证、带验收标准与依赖顺序的任务 |
| `incremental-implementation` | Build | 薄垂直切片：实现→测试→验证→提交；feature flag、安全默认、可回滚改动 |
| `test-driven-development` | Build | 红绿重构、测试金字塔（80/15/5）、测试粒度、DAMP 优于 DRY、Beyonce Rule、浏览器测试 |
| `context-engineering` | Build | 在恰当时机给 Agent 喂恰当信息：规则文件、上下文打包、MCP 集成 |
| `source-driven-development` | Build | 每个框架决策都落到官方文档：验证、标注来源、标出未核实项 |
| `doubt-driven-development` | Build | 对每个非平凡决策做对抗式"新鲜上下文"审查（CLAIM→EXTRACT→DOUBT→RECONCILE→STOP），可选经用户授权的跨模型升级 |
| `frontend-ui-engineering` | Build | 组件架构、设计系统、状态管理、响应式设计、WCAG 2.1 AA 无障碍 |
| `api-and-interface-design` | Build | 契约优先设计、Hyrum's Law、One-Version Rule、错误语义、边界校验 |
| `browser-testing-with-devtools` | Verify | 用 Chrome DevTools MCP 拿实时运行时数据：DOM 检查、console 日志、网络追踪、性能剖析 |
| `debugging-and-error-recovery` | Verify | 五步分诊：复现→定位→缩小→修复→加护栏；停线规则、安全回退 |
| `code-review-and-quality` | Review | 五轴评审（正确性 / 可读性 / 架构 / 安全 / 性能）、变更规模（~100 行）、严重度标签、评审速度规范、拆分策略 |
| `code-simplification` | Review | Chesterton's Fence、Rule of 500；在**保持行为不变**的前提下降低复杂度 |
| `security-and-hardening` | Review | OWASP Top 10 防护、认证模式、密钥管理、依赖审计、三层边界系统 |
| `performance-optimization` | Review | 先测量：Core Web Vitals 目标、性能剖析流程、bundle 分析、反模式检测 |
| `git-workflow-and-versioning` | Ship | 主干开发、原子提交、变更规模（~100 行）、提交即存档点 |
| `ci-cd-and-automation` | Ship | Shift Left、Faster is Safer、feature flag、质量门流水线、失败反馈环 |
| `deprecation-and-migration` | Ship | 代码即负债、强制 / 建议式弃用、迁移模式、僵尸代码清理 |
| `documentation-and-adrs` | Ship | ADR、API 文档、内联文档标准——记录 **why** |
| `observability-and-instrumentation` | Ship | 结构化日志、RED 指标、OpenTelemetry 追踪、基于症状的告警——边构建边埋点 |
| `shipping-and-launch` | Ship | 上线前检查清单、feature flag 生命周期、灰度发布、回滚流程、监控设置 |
| `accessibility-engineering` | （未列入 25 技能表） | 目录内有 `SKILL.md` 与 `scripts/audit-a11y.sh`；从命名与脚本看是 **WCAG 无障碍审计**类技能（README 的 "All 25 Skills" 表未收录，仅见于文件清单与结构表） |

**配套资产（非技能，但随技能一起用）**：

- **5 个 persona（评审角色）**：`code-reviewer`（资深 Staff 工程师、五轴评审）、`test-engineer`（QA）、`security-auditor`（安全）、`web-performance-auditor`（Web 性能，经 `/webperf` 调用）、`accessibility-auditor`（无障碍，经 `/a11y` 调用）。
- **7 份共享检查清单（`references/`）**：definition-of-done、testing-patterns、security-checklist、performance-checklist、accessibility-checklist、observability-checklist、orchestration-patterns。
- **9 个生命周期斜杠命令**：`/spec`、`/plan`、`/build`、`/test`、`/constraints`、`/review`、`/webperf`、`/code-simplify`、`/ship`（`/build auto` 可一次审批后连续执行；Claude Code 里与内置同名时用命名空间 `/agent-skills:review`）。注意 Gemini CLI 用 `/planning` 以避开内置命令。

## 技能的组织格式

- **位置**：每个技能在 `skills/<name>/` 下，**`SKILL.md` 是唯一必需文件**；需要时再加该技能专属的 `scripts/` 与 `references/`。
- **frontmatter（必需）**：仅两个字段——`name`（小写连字符，须与目录名一致）与 `description`（第三人称说明**做什么**，并含一条或多条 "Use when" 触发条件，最长 1024 字符）。顶层键受 agentskills.io 规范限制为 `name` / `description` / `license` / `compatibility` / `metadata` / `allowed-tools`；`model`、`tools` 等运行时控制要放进 `metadata` 或各客户端适配文件，否则校验器会拒绝。
- **正文推荐结构**：Overview（做什么）→ When to Use（触发 / 排除）→ 核心流程（分步工作流）→ Common Rationalizations（借口 vs 事实表）→ Red Flags（出问题的信号）→ Verification（退出标准与证据要求）。
- **设计取向**：Process not prose（是流程不是文档）、Anti-rationalization（预置"我稍后再补测试"这类借口并附反驳）、Verification non-negotiable（以测试产物 / 构建输出 / 运行时数据作证据，"看起来对"不算）、Progressive disclosure（入口是 SKILL.md，附属资料按需加载以省 token）。

## 安装与集成（各 AI 客户端）

- **通用（推荐）**：`npx skills add addyosmani/agent-skills` 一次装全（README 写 "all 25 skills"）；或 `--list` 先浏览、`--skill <name>` 单装。此方式走 vercel-labs 的开源 [skills CLI](https://github.com/vercel-labs/skills)，声称支持 70+ Agent。
- **Claude Code**：插件市场 `/plugin marketplace add addyosmani/agent-skills` + `/plugin install agent-skills@addy-agent-skills`；或 `claude --plugin-dir /path/to/agent-skills` 本地加载。
- **Codex**（CLI v0.122+）：`codex plugin marketplace add addyosmani/agent-skills` + `codex plugin add agent-skills@agent-skills`，用 `@` 调用技能。
- **Gemini CLI**：`gemini skills install <repo> --path skills`（原生技能自动发现）。
- **Cursor**：技能放到 `.cursor/skills/`，短策略放 `.cursor/rules/*.mdc`（**仓库不自带 `.cursor/` 目录**，需自行同步）。
- **其它**：OpenCode（`.opencode/skills/` + 项目 `AGENTS.md`）、GitHub Copilot（用 `agents/` 作 persona + `.github/copilot-instructions.md`）、Windsurf（写进 rules）、Kiro（`.kiro/skills/`）、Antigravity CLI（`agy plugin install`）、Command Code（`cmd skills add`）等；README 另附各宿主的 `docs/*-setup.md`。

> 注意 portability 缺口：单技能 `npx` 安装只复制 `skills/<name>/`，**不含仓库级 `references/`**，共享检查清单路径会失效（README 自述 #361）。

## 使用前需要注意

- **⚠️ 技能是"写给模型的指令"，不是可执行程序**：装上的是一批 Markdown 工作流与规则，**不会给 Agent 新增任何工具能力**；它改变的是 Agent 的行为纪律。别把它当成"插件 / 工具"来期待功能。
- **⚠️ "装上 ≠ 有效"（核心风险）**：技能靠 `description` 被注入系统提示词、由 Agent 按触发条件自取。若宿主**不支持 skill 自动发现**、或模型**不严格遵循指令**，技能可能根本不触发或触发后不照做；效果**高度依赖模型能力与工具环境**。
- **⚠️ 可能与其它 skill / 规则冲突**：市面上已有多个同类技能库（README 自己点名 Superpowers、Matt Pocock's skills，并提供 `docs/comparison.md` 对比）。若同时安装多个技能库或你项目已有 `AGENTS.md` / rules，**触发条件与建议可能重叠或互相打架**；README 的对比页不代表兼容性保证。
- **⚠️ 同名命令需命名空间**：Claude Code 里 `/review` 与内置命令同名，须用 `/agent-skills:review`；Gemini CLI 特意把 `/plan` 换成 `/planning` 以避开内置命令——说明**命名冲突是真实存在的坑**。
- **⚠️ 单技能安装会缺共享清单**：只装 `skills/<name>/` 不带仓库级 `references/`，技能引用的共享检查清单会找不到（README 自述 #361，未修复）。
- **⚠️ 安装会写入你的配置目录 / 走 SSH**：无论 plugin marketplace、`--plugin-dir` 还是 `npx skills`，都会往 `.claude/`、`.cursor/`、`.opencode/`、`.codex-plugin/` 等宿主目录写文件；Claude Code 市场默认以 **SSH clone**（需 SSH key，或改用 HTTPS URL / 配置 URL 重写）。**装前建议先读 `docs/*-setup.md` 与相关脚本。**
- **⚠️ 采用需按项目来**：README 的 `docs/adoption-guide.md` 区分两条路径——绿地项目可"第一天就跑全生命周期"，存量代码库建议"增量、验证优先"地逐步引入。**全套一次性套上强流程，未必适配所有团队。**
- **⚠️ 数量口径不一致**：README 一处写 25、一处写 26，文件清单为 26（见"核心结论"第 7 条）；引用时**注明口径**。
- **⚠️ MIT 许可的边界**：可自由使用、修改、再分发，但须**保留版权与许可声明**；软件按 **"AS IS" 不带任何担保**。许可只覆盖本项目自身，**不为其技能在任一场合的正确性 / 有效性背书**。
- **⚠️ 我未做任何验证**：**未 clone、未安装任何 skill、未在任何客户端里试跑**；上述技能清单、作用摘要、组织格式、安装方式与命令均来自 README / `docs/skill-anatomy.md` / 示例 `SKILL.md` 与文件清单。

## 什么时候会再看

- 想给编码 Agent 装一层"**工程流程约束**"（先写 spec、测试即证明、评审有门、上线有清单），而不是装"某个具体功能"时。
- 想参考"**如何把资深工程师的隐性纪律拆成可被 Agent 读的规则包**"——尤其是 `SKILL.md` 的 Overview / When to Use / Process / **Rationalizations** / Red Flags / Verification 这套骨架与"反合理化表"的写法时。
- 想学习"**同一套技能如何适配十几种不同宿主**"（各客户端适配目录 + 各自的 setup 文档）时。
- 想研究"**技能包的一致性治理**"：agentskills.io frontmatter 约束 + `scripts/validate-*.js` 校验 + `evals/` 路由评测 + `docs/comparison.md` 横向对比。
- 想把本项目与已有的 `everything-ai-coding` / `agency-agents` / `book-to-skill` 等笔记**放在一起选型**，判断"该装哪一类、会不会冲突"时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同为"把能力做成 skill 装进 Agent 宿主"，但一为方法论、一为具体工具**：[ego-lite：给 AI Agent 用的、与用户并行的浏览器](ego-lite-给AI-Agent用的共享浏览器.md)——ego lite 把浏览器能力做成 **`ego-browser` skill**（`npx skills add citrolabs/ego-lite`）装进各 Agent 宿主；本篇是把"工程流程纪律"做成 skill（`npx skills add …`）。可对照"**skill 如何注入 Agent**"这一层在不同用途下的做法。

- **同为"AI 资源 / 技能"的聚合与导航，形态不同**：[Awesome-AI-Pedia：把 AI 工具与 Agent 经验收进一座 VitePress 知识库](Awesome-AI-Pedia-AI资源百科导航库.md)——那篇是自写的 316 篇中文正文、按 AI 主题分类的**导航知识库**（MIT），本篇是写给编码 Agent 的**工程流程技能包**；可对照"知识库式导航"与"技能包式交付"。

- **同为"面向编码 Agent 的技能集"**：[computer-repair-skill](computer-repair-skill-让Agent当电脑维修助手的技能包.md)：那是聚焦垂直领域的维修技能包，本篇是通用工程技能集，可对照两者在技能划分与安全边界上的做法。

## 参考来源

- 项目仓库与 README（414 行；核验日期 2026-11-24）：https://github.com/addyosmani/agent-skills
- 技能格式规范：https://github.com/addyosmani/agent-skills/blob/main/docs/skill-anatomy.md
- 示例技能（frontmatter 与正文结构）：https://github.com/addyosmani/agent-skills/blob/main/skills/code-review-and-quality/SKILL.md
- 许可证（MIT 全文，`Copyright (c) 2025 Addy Osmani`）：https://github.com/addyosmani/agent-skills/blob/main/LICENSE
- 采用指南 / 与同类对比（README 内链接）：https://github.com/addyosmani/agent-skills/blob/main/docs/adoption-guide.md 、https://github.com/addyosmani/agent-skills/blob/main/docs/comparison.md
- 元数据与文件清单（Star / Fork / 关注 / 创建与推送时间 / 默认分支 / 26 技能目录 / 262 文件 / 19 Release）：ungh.cc（`https://ungh.cc/repos/addyosmani/agent-skills`、`/releases`、`/files/main`）与 shields.io（license / stars / forks / issues / contributors / languages / last-commit / created-at），2026-11-24

以上信息核验于 2026-11-24。未 clone / 未安装任何 skill / 未在客户端里试跑。
