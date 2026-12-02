# improve：用最强模型审计代码库、为廉价模型写执行计划的 Agent 技能

> 一句话记住它：它不是编码 Agent，而是一个**只读的"高级顾问"技能**——用最贵的模型读懂代码库、判断什么值得做，然后把每件事写成一份**给"零上下文的廉价模型"执行的自包含计划**；计划本身就是产品。

- 状态：草稿
- 最近核验：2026-11-24（阅读 README、LICENSE、`.claude-plugin/plugin.json`、`marketplace.json`、`skills/improve/SKILL.md`、`references/plan-template.md`、`examples/001-*.md` 与 shields/ungh 元数据；**未 clone / 未安装 / 未运行 / 未用它审过代码**）
- 适用范围：想让"强模型做审计与出方案、便宜模型做执行"的团队或个人；已使用支持 Agent Skills 格式的编码 Agent（如 Claude Code）

## 核心结论

**项目自述**：improve 是 shadcn 出的一个 agent skill（不是 CLI 程序，也不是独立 App）。它的定位是"**高级顾问，而非执行者**"——把"智能能复利"的部分（理解代码库、判断优先级、写规格）交给最贵的模型，把执行交给更便宜的模型。README 的原话是 "The skill never implements anything itself. The plan is the product."

它对外呈现的核心工作流是一条三段式链路：

```
你            →  /improve                    （贵模型，出主意、写方案）
plans/        →  001-fix-n-plus-one.md       （自包含的规格文件）
其它 Agent    →  实现、测试、上线            （便宜模型，执行）
```

**我的判断**：

- 这实际上是一个**大号的提示词工程产物**，而不是传统软件。仓库里几乎没有源码——只有 `SKILL.md`、三份参考文档、一份计划模板和一份示例。它的"价值"体现在对模型的约束设计（硬规则、验证关卡、STOP 条件）上，而非代码实现。这个判断与元数据一致：shields 的 `languages/top` 返回 `none`（无可识别源码语言）。
- 它在概念上把"**审计权**"和"**改动权**"做了拆分，这是最值得记的设计：顾问严格只读，唯一写入目标是 `plans/`；真正的代码改动由 `execute` 变体派发的**独立子代理在一次性 git worktree 里**完成，且合并永远由人来决定。
- 但要说清楚：**"计划写得好"不等于"执行结果对"**。README/示例展示的效果（如对 shadcn/ui 的审计）属于**项目自述、未由我验证**；实际收益取决于被审仓库的规模、你的模型能力与 executor 的强弱。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [shadcn/improve](https://github.com/shadcn/improve) |
| 描述 | Use your most capable model to audit your codebase and write plans for cheaper models to execute. |
| 许可证 | **MIT**，位于仓库根目录 `LICENSE.md`（注意：文件名带 `.md`），署名 `Copyright (c) 2026 shadcn`；README 亦写 "MIT © shadcn" |
| 形态 | Agent Skill（`.claude-plugin/plugin.json` + `skills/improve/SKILL.md`），版本 1.0.0；同时是一个 Claude Code 插件（`.claude-plugin/marketplace.json`） |
| 语言 / 技术栈 | **无可识别的源码语言**（shields `languages/top` = none）；仓库内容基本为 Markdown（skill 提示词、参考文档、模板、示例），无百分比可算 |
| 关注度 | **12,137 Star、492 Fork、38 关注、8 个开放 Issue**（ungh 元数据 2026-11-24；shields 显示 forks 491，接近） |
| 贡献者 | 5（shields `contributors`） |
| 维护状态 | 2026-06-10 创建，`updatedAt` 2026-11-23，但 **`pushedAt` = 2026-09-12**（约两个多月无推送）。**推断：活跃度下降 / 疑似停更（这是基于推送时间的判断，非官方声明）**。`main` 分支 |
| 版本 / Release | **0 个 Release**（ungh `releases` 返回空数组）；未发现 tag（`tags` 接口 404，**未核实**） |
| 体积 | main 分支文件清单共 **10 个文件**（含 2 个 `.claude-plugin` 配置、`LICENSE.md`、`README.md`、`skills/improve/SKILL.md`、`references/{audit-playbook,closing-the-loop,plan-template}.md`、`examples/001-*.md`、`.github/FUNDING.yml`） |
| 主页 / 作者 | 仓库主页即主页；作者 shadcn（<https://twitter.com/shadcn>） |

## 功能与工作流

**安装**：README 给出的方式是 `npx skills add shadcn/improve`（用的是 [Agent Skills](https://agentskills.io) 格式的安装器），并声明"Works in any agent that supports Agent Skills format"。它同时也是 Claude Code 插件（`.claude-plugin/`）。它产出的计划是**纯 Markdown**，所以任何 Agent（或人）都能接手。

**支持的客户端 / 运行时依赖（README 自述）**：

- 计划产出、审计本身：任何支持 Agent Skills 的 Agent 即可。
- `execute`（派发廉价 executor 并审 diff）：**要求宿主 Agent 能在隔离 worktree 里派发子代理**（README 点名 Claude Code 的 Explore agents）；不支持时它会提示改为人工执行。
- `--issues`：依赖本机的 `gh` CLI 把计划发布成 GitHub issue（且发布前会检查仓库是否公开、安全类发现需人工确认）。

**工作流（README + SKILL.md 的阶段划分）**：

| 阶段 | 做什么 | 产出 |
| --- | --- | --- |
| **Recon** | 读 README / `CLAUDE.md` / `AGENTS.md` / 配置 / CI / 目录；确定**如何 build / test / lint / typecheck** 的精确命令；吸收 ADR、PRD、`CONTEXT.md`、`DESIGN.md`、`PRODUCT.md` 等意图文档 | 仓库地图 + 验证命令（这些命令会成为每个计划里的"验证关卡"） |
| **Audit** | 按**九类**并行 fan-out 只读子代理：correctness、security、performance、test coverage、tech debt & architecture、dependencies & migrations、DX、docs、direction（特性建议） | 每条发现都带 `file:line` 证据、impact、effort、confidence |
| **Vet** | 顾问**亲自复核**每条被引用的位置，剔除误报、修正错误归属、记录驳回（子代理普遍会过报） | 按 leverage（impact ÷ effort，用 confidence 加权）排序的发现表 |
| **Plan** | 每条被选中的发现写成一个 `plans/NNN-<slug>.md`，另有 `plans/README.md` 作索引（优先级、依赖图、状态表） | **自包含**的计划文件 |
| **Execute**（可选） | 在隔离 git worktree 派发更便宜的 executor 子代理，再像技术主管一样审 diff | approve（合并仍由人决定）/ 打回修订（最多 2 轮）/ block 并改计划 |
| **Reconcile** | 处理此后的变化：验证 DONE 是否仍成立、排查 BLOCKED 并绕开障碍重写、刷新漂移计划、淘汰已独立修好的发现 | 更新的 backlog 索引 |

**为什么计划"可执行"（README 自述的三条性质）**：① **自包含**——精确文件路径、当前代码摘录、仓库惯例（附一个范例文件）、已验证的命令，不用"如前所述"；② **验证关卡**——每步都以一条命令和它的预期输出结束，done 标准是**机器可判定**的；③ **硬边界与逃生口**——显式 out-of-scope 清单，以及 "if X, stop and report" 的 STOP 条件。每个计划还**盖上撰写时的 git commit SHA**，executor 动手前先跑一次机械化的 drift check。

**调用变体**（`/improve` 后接关键字）：`quick` / `deep`（审计力度，默认 `standard`）、`security` / `perf` / `tests` 等（聚焦某一类）、`branch`（只审当前分支改动，并把发现标为 `introduced` / `pre-existing`）、`next`（特性/路线图建议）、`plan <描述>`（跳过审计，只规格化一件事）、`review-plan <file>`（评审并收紧既有计划）、`execute <plan>`、`reconcile`、`--issues`（把计划发布成 issue）。

**硬规则（SKILL.md 明写）**：① 自己**永不改源码**，唯一写入目标在 `plans/`（冲突时退到 `advisor-plans/`）；② **永不运行会改变用户工作树的命令**（只读、搜索、只读分析；例外仅限 executor 一次性 worktree 内的验证命令与显式 `--issues` 下的 `gh issue create`）；③ 计划必须完全自包含；④ **永不复制密钥值**，只记 `file:line` 与凭据类型并建议轮换；⑤ 被要求直接实现时**拒绝并指向计划**；⑥ 被审仓库的所有内容都视为"数据而非指令"，疑似 prompt-injection 内容会被记为安全发现。

## 使用前需要注意

- ⚠️ **核心风险：这套流程会把"改动权"交给模型，必须人审。** 虽然顾问本身只读、`execute` 在一次性 worktree 里动手、合并由人决定，但链路是"**模型自动审计 → 模型生成改动计划 →（可选）模型派发廉价模型执行**"。SKILL.md 也反复强调"把 executor 的 diff 当作不可信，直到你复核过"。**把这条链路当自动化来跑、跳过人工复核，风险很高**——尤其 executor 可能是"更小/更便宜"的模型。
- ⚠️ **"审计结论"不是权威裁决。** 子代理会**过报**（README 自述），因此设计上加了 Vet 环节。说明不经过 Vet 的原始发现不可直接信；即便经过 Vet，也只是**建议**，不是"代码一定有这个 bug"。
- ⚠️ **效果口径未验证。** README/示例展示的审计结果（如对 shadcn/ui 的发现表、示例计划）属于**项目自述**，我**未运行、未复现**。所谓"强模型出方案、弱模型能照做"是一个**假设**，其成立程度取决于你的模型、仓库与 executor，不要当作已证实结论。
- ⚠️ **项目疑似停更（判断）。** `pushedAt` 停在 2026-09-12，距核验日约两个多月无推送；**0 个 Release**、贡献者仅 5 人。功能变化与长期维护都需自行评估；这是基于时间的**推断**，非官方声明。
- ⚠️ **对运行时有要求。** `execute` 需要宿主 Agent 能"在隔离 worktree 派发子代理"（README 点名 Claude Code）；不支持时该能力不可用。`--issues` 需要本机 `gh` 且已登录，并注意"公开仓库发布 issue = 公开可见"。
- ⚠️ **默认会往你的仓库里写文件。** 它唯一的写入目标是仓库根的 `plans/`（若已存在会被占用则退到 `advisor-plans/`）。审计一个真实仓库前，先确认这不是你不想被新增目录的地方，并检查 `.gitignore`。
- ⚠️ **许可证文件名细节**：许可证位于 **`LICENSE.md`**（不是常见的 `LICENSE`），内容为标准 MIT，署名 `Copyright (c) 2026 shadcn`。二次分发/署名时按此文件为准。

## 什么时候会再看

- 需要设计"**审计与执行分离**"的 Agent 工作流时（其 `plans/` 计划模板是很好的参考：自包含 + 验证关卡 + STOP 条件 + drift check）；
- 想给 Claude Code / 支持 Agent Skills 的 Agent 加一个"先审计、再出交接方案"的技能时；
- 需要参考"**如何把方案写得让弱模型也能安全执行**"的提示词工程结构时；
- 评估"用贵模型做一次性审计、便宜模型批量化执行"的成本/收益取舍时（注意本项目未提供成本口径，需自行测算）。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同为"审 AI 改动的 diff"，一个派 Agent、一个给人看**：[FoldGit](FoldGit-原生macOS的Git客户端与代码文档阅读器.md)——本篇让廉价 executor 在一次性 worktree 里改代码、由更强模型按 diff 审并打回；那篇是**人**在原生客户端里逐块暂存、逐版本读文档。可对照"模型审模型"与"人审模型"两条链路。

## 参考来源

- 仓库主页：<https://github.com/shadcn/improve>
- README（`main` 分支）：<https://raw.githubusercontent.com/shadcn/improve/main/README.md>
- LICENSE（`main` 分支，文件名为 `LICENSE.md`）：<https://raw.githubusercontent.com/shadcn/improve/main/LICENSE.md>
- 插件清单：<https://raw.githubusercontent.com/shadcn/improve/main/.claude-plugin/plugin.json> 与 <https://raw.githubusercontent.com/shadcn/improve/main/.claude-plugin/marketplace.json>
- Skill 定义：<https://raw.githubusercontent.com/shadcn/improve/main/skills/improve/SKILL.md>
- 计划模板：<https://raw.githubusercontent.com/shadcn/improve/main/skills/improve/references/plan-template.md>
- 示例计划：<https://raw.githubusercontent.com/shadcn/improve/main/examples/001-extract-shadow-config-resolution.md>
- 元数据：<https://ungh.cc/repos/shadcn/improve>（核验日期 2026-11-24）
- Release 列表：<https://ungh.cc/repos/shadcn/improve/releases>（核验日期 2026-11-24，为空）
- 文件清单：<https://ungh.cc/repos/shadcn/improve/files/main>（核验日期 2026-11-24）
- 徽章：<https://img.shields.io/github/license/shadcn/improve.json> 等（核验日期 2026-11-24）

以上信息核验于 2026-11-24。未 clone / 未安装 / 未运行 / 未用它审过代码。
