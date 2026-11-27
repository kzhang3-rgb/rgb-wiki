# dsh-superagent：给一个 GitHub 仓库当"主动型编码 Agent"的 DSH 包

> 一句话值得记住的取舍：它是 **DeepSeek 官方放出的"研究原型（research prototype）"**——一个**面向单个 GitHub 仓库的主动型编码 Agent**，打包成 **[DeepSeek Harness](deepseek-harness-DeepSeek开源Agent框架.md)（DSH）的一个 bundle**。它**听 GitHub（可选再听飞书）**：权限内的人开口要活，它就**开一张工单（Ticket）**、**在自己的 Agent Session 与目录里干活**、**回到原对话交付（例如一个 PR）**，并用一块 **Web 面板**只把"需要人来定"的事顶到前面。README 顶部就写着 **"仅供参照的研究原型，不是 DeepSeek 的官方产品"**，且**大量工程由编码 Agent 完成**。

- 状态：草稿
- 最近核验：2026-11-27（阅读 `main` 分支 `README.md`、`SETUP.md`、`docs/000-philosophy.md`～`docs/006-deployment.md`、`LICENSE`、文件清单（216 项）与 ungh / shields 元数据；**未 clone、未安装、未配置任何 DSH profile、未创建 Agent 账号、未运行 `scripts/dsh-superagent`、未跑 `pnpm check`、未复现 README / 文档中任何步骤**）
- 适用范围：想理解"**给一个仓库配一个常驻、主动、有授权边界的编码 Agent**"这种**形态与设计**的读者；以及想知道 **DeepSeek Harness（DSH）上一个"整装 bundle"长什么样**（多出独立 profile、后台服务与面板）的人。**本项目需改动宿主进程的 `PATH` / git 配置并以 `danger-full-access` 运行，本库只记元数据与结构、不写安装与使用步骤。**

## 核心结论

**事实：它是什么。** README 开头即写：`dsh-superagent` 是一个**面向单个 GitHub 仓库的主动型编码 Agent**，打包为 **DeepSeek Harness 的 bundle**。它**听 GitHub**、**可选地听飞书**；当**被允许的人**向它要活时，它**开一个 work item（工单）**、**在它自己的 Agent Session 与目录里做**，并**回到原对话作答**，例如**开一个 pull request**。另有一块 **Web 面板**用来显示"哪些事需要人"。

**事实：README 顶部是一段罕见的"自我限制"声明。** 原文要点：**"Research prototype for reference only, not an official DeepSeek product."**；代码**源自团队日常工作**，**大量工程由编码 Agent 完成**；**把它当研究代码、不是可上线的软件**，**可能含 bug、风格与工程实践可能不一致，用前请自行审阅与改造**；并说明**为发布做过改编，与内部版本及论文《Exploring Super-agent Design: Towards a More Autonomous Agent System》描述的实现并不相同**，**论文里有些设计是未来方向、本原型并未实现**。

**事实：它的设计主线是"注意力预算"。** `docs/000-philosophy.md` 把核心原则写成一句：**"Take as little human attention as possible, and give as much value as possible."**（尽量少占用人的注意力，尽量多给价值）。由此推出 Agent 行为：**只在被请求、或团队写下的规则允许时行动**；**只在"必须有人行动"或"有人能用上结果"时才说话**（确认一次请求后**工作中保持安静**，有结果 / 需决策 / 干不了时才再发言）；**一次只问一个具体问题**；**按影响而非按投入决定停在哪里**；**诚实报告**（草稿标未完成、失败报失败、不绕开限制以避免提问）。设计侧也照此裁剪：**概念少**（只有 Source 等少数领域概念）、**设置少**（能用默认就不设)、**面板只显示需要人的事**（健康状态不占地方）、**文档按编号顺序读**。

**事实：README 自述的领域模型（`docs/001-domain.md`）。** 工作从 **Trigger → Eval → 执行**流动：**Source** 产生 **Trigger**；Trigger 扇出为上下文给订阅了同一 **Thread** 的 **Ticket**；其余 Trigger 进 **Eval**（分**确定性 gate** 与**模型研判 assessment** 两层）决定是否开新工；**Eval 接受则建 Ticket 并附 Mandate（授权：策略版本、范围、强度、命中规则）**；**Assignment** 把 Ticket 交给 **Executor**（DSH 的一个 Session + 一个目录）；结果经 **Channel** 写回 Source。领域概念含 Source / Trigger / Thread / Correlation / Channel / Policy / Eval / Mandate / Ticket / Assignment / Subscription；文档还专门列了一张 **"被否决的概念"表**（如"不做跨 Source 的身份映射"、"Eval 不自己排延迟"、"Ticket 状态不跟随 DSH Session"），**用"不做什么"来收敛设计**。

**事实：授权（`docs/002-authorization.md`）由宿主强制，且默认最保守。** Source 记录消息是否在**指向 Agent**（`mention` / `direct`）；**gate 查发送者与 Source 策略**：**在名单上的人 + 指向 Agent = 显式请求（explicit）**，**不在名单的人往往是 `inferred`**，其它机器人**默认不接纳**（除非列在 Source 的 bot 名单）。**accept 模式**三档：**`off`**（任何 inferred 都不成候选）、**`observe`（默认）**（对 inferred 做研判，正面的只记为"would accept"而不真接）、**`auto`**（正面的 inferred 直接接受）。文档明确建议**从 `observe` 起步**，观察记录后再切 `auto`。另有**准入表（admission table）**按"接收范围"逐格决定"explicit / inferred / 忽略"。**策略有版本（Policy version）**，每条 Mandate 记录它依据的版本；**策略变更会丢弃在跑的 Eval 并把 Trigger 重新排队**，但**不立即吊销**已开 Ticket 的 Mandate。

**事实：执行（`docs/003-execution.md`）与"人工介入点"定义得很细。** 每张 Ticket 得到一个 **`worker-<ticket id>` 的 Executor Session** 与**一个以其短名命名的目录**；**Executor Session 以操作者的 OS 用户身份、无需审批地跑命令**。Ticket 有明确的**阶段表**（如 `person / answer`＝等待答复、`person / review`＝等评审、`blocked / failed`、`idle`＝等 Trigger、`working`），**`person` 阶段即"没人就不能继续"**。**并发有配额**，且**给人留一个额外槽位**，保证"人的消息"不会被新活挤掉。**prepare 命令**（典型用 `git worktree`）为每张 Ticket 准备检出，**10 分钟超时**。**后台作业**一轮结束后**最多再跑 30 分钟**，超时杀 shell 作业并报等待。**自动合并"由提示词管、不由宿主专用逻辑管"**，默认**只对"本 Ticket 开的 PR、已就绪、必需审批覆盖 head commit、且增删合计少于 200 行"**才允许，且**Agent 账号自己从不开启 auto-merge**（GitHub 把合并归因于开启者）。

**事实：部署（`docs/006-deployment.md`）要一个独立 DSH profile 与一个专用 GitHub 账号。** 跑起来的东西是：**一个专用 DSH profile（指南里叫 `superagent`，来自 Web 模板、端口 `3082`、状态目录独立）**、**一个 Agent 专用 GitHub 账号**（用它自己的 `gh` 包装器），**可选一个飞书机器人**（用 `lark-cli`）。安装用固定的一段命令（`npm install -g @deepseek-ai/dsh@0.2.1-rc.3`、clone、`pnpm install && pnpm build`、`dsh superagent --from-default-profile web …`、`dsh plugin --profile superagent add "link:$PWD"`）。**前置**：Node.js 22.19+ 或 24、pnpm、git 2.32+、Python 3.8+、tmux、GitHub CLI 2.48+、以及符合 `engines.dsh` 范围的 DSH，还要给 DSH 配好一个模型提供方；**仅支持 github.com（不支持 GitHub Enterprise Server）**。面板背后是**只在 `127.0.0.1:3082` 的本地管理 API**（须带 `x-orchestrator-request: 1`，否则 403）。

**事实：README 把"装"这件事本身也交给 Agent。** `/SETUP.md` 是给**编码 Agent 读**的安装剧本：它规定 Agent **一次只问一个问题、每条消息 300 词以内**、**先收集完答案再执行**、**从不在聊天里索要密钥**（需要人工的步骤写成一段命令让操作者自己去终端跑）、**通过问问题来传授理念**。README 因此只说一句："让你的编码 Agent 读本仓库的 `SETUP.md`，和你一起装 dsh-superagent。"

**判断：这是"单仓库常驻 Agent"里把"授权边界"讲得最细的样本之一。** 与常见的"Agent 框架 / 编码 Agent"不同，它的重心**不在模型循环**，而在**"谁能让它干活、它能干到哪、什么时候必须停下来问人"**：显式 vs 推断的强度区分、默认到 `observe` 的保守起步、Mandate 携带策略版本、策略变更不吊销在场工单、`person/*` 阶段显式建模"等人"。**判断：这些是"把 Agent 放进一个真实团队"时最容易被忽略、也最容易出事的部分**，值得当作"给团队级 Agent 写权限模型"的参照——尽管本原型未必能直接拿去用。

**判断：它暴露的更大的风险是"隔离性"而非"能力"。** `docs/006-deployment.md` 自己写明：两个预设（`dsh-superagent-worker` / `dsh-superagent-router`）都以 **`danger-full-access` 和操作者的 OS 用户身份**运行，**账号包装器只是选凭据、不隔离进程**，**worker 能按路径执行程序、能读操作者的家目录**；要隔离得**另开一个专用 OS 账号、只放 Agent 的凭据**。**判断：换句话说，"Agent 只能用被授权的身份说话"靠的是它自己的包装器与流程约束，而不是操作系统级沙箱**——把它原生装在常用机器上时，这一点需要格外清楚。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [deepseek-ai/dsh-superagent-prototype](https://github.com/deepseek-ai/dsh-superagent-prototype)（README 标题为 `dsh-superagent`） |
| 描述（ungh） | "Towards a More Autonomous Agent System" |
| 定位自述 | **研究原型（research prototype），"不是 DeepSeek 官方产品"**；**代码源自团队日常工作、大量由编码 Agent 完成**；**为发布做过改编，与内部版本及同名论文所述实现不同** |
| 许可证 | **MIT**（根目录 `LICENSE`，`Copyright (c) 2026 DeepSeek Harness Team`；shields `license` 同为 MIT） |
| 主语言 | **TypeScript 97.5%**（shields `languages/top`，`label` 即语言名 `typescript`） |
| 关注度 | **24,642 Star / 3,097 Fork / 190 关注**（ungh，2026-11-27）；shields 同期 **25k Star / 3.1k Fork**（取整）；shields `issues` 为 **0 open**、`contributors` 为 **0**（**存疑，疑为徽章统计失败，未核实**） |
| 创建 / 最近推送 | **2026-10-31 创建**；ungh `pushedAt` **2026-11-03**、`updatedAt` 2026-11-26；shields `last-commit` / `created-at` 均为 "october" |
| 默认分支 | **`main`** |
| Release | **0 个**（ungh `releases` 返回空数组；无版本化） |
| 文件数 | **216**（ungh 清单，仅为下界） |
| 顶层可见项 | `README.md`、`SETUP.md`、`LICENSE`、`cordis.patch.yml`、`package.json`、`pnpm-lock.yaml`、`tsconfig.json`、`tsdown.config.ts`、`vitest.config.ts`、`docs/`、`prompts/`、`scripts/`、`skills/`、`src/`、`examples/`、`locale/`、`tests/`、`.gitignore` |
| 文档 | `docs/000-philosophy.md`～`docs/008-cookbook.md`（按编号顺序读，每篇只依赖前文） |

## 功能与形态

**形态：一个"整装 bundle"，比"一枚插件"重得多。** 与常见 DSH 插件不同，它带来的是**一个专用 profile（模板复制、独立重启 / 升级）**、**一个后台服务（`scripts/dsh-superagent` 用 tmux 托管）**、**一块 Web 面板**、以及**两个专用 Agent 预设**（`dsh-superagent-worker` 给 Executor、`dsh-superagent-router` 给主 Session）。`cordis.patch.yml` 是它在宿主里的接线；`examples/profile.cordis.patch.yml` 是配置样例。

**四层源码结构（`src/` 216 项里可见的分层）**：`src/sources/`（`github*.ts` 约 34 KB + `feishu*.ts`，把各来源翻译成 Trigger）、`src/app/`（面板与运行时，模块最密，含 `runtime.ts` / `sessions.ts` / `store.ts` / `migration.ts`(46 KB) / `api.ts` 等）、`src/client/`（React 面板，含 `client.css` 40 KB、`locales.ts` 73 KB）、`src/core/`（领域模型：`tickets.ts` 27 KB、`engine.ts`、`evals.ts`、`model.ts`、`ports.ts` 等）；另有 `src/executor/dsh.ts`（约 47 KB，Executor 与 DSH 的桥）、`src/policy.ts`、`src/infra/`。

**提示词与技能是"一等文件"**：`prompts/` 下按角色分文件（`orchestrator.md`、`worker.md`、`admission.md`、`dispatch.md`、`replies.md`、`subscriptions.md`、`work.md` 及 `team/` 下的 `communication.md` / `delivery.md` / `scope.md`）；`skills/` 下有两个 **SKILL.md**（`dsh-superagent-github`、`dsh-superagent-feishu`）——**把"怎么和这两个来源交互"也做成了可加载的技能**。

**面板（`docs/005-panel.md`）按"三个问题"组织。** 打开面板依次回答：**① 现在有要我做的事吗？② 系统健康、在做对的事吗？③ 某件工作从 Trigger 到 Eval 到 Ticket 的经过是什么？** 对应六个页签 **Overview / Source / Trigger / Eval / Execution / Settings**；原则包括**"只显示需要人的事""健康状态不占地方""每个概念只有一处""诚实状态（计数等于它链接列表的长度）"**。

**测试量异常大。** `tests/` 里单个 spec 很大（如 `runtime.spec.ts` 约 142 KB、`core-engine.spec.ts` 约 107 KB、`sources.spec.ts` 约 103 KB），且 `README` 说 **`pnpm check` 一把跑类型检查、测试与构建**。

## 使用前需要注意

- **⚠️ 它是"研究原型"，README 明写"不是官方产品、非生产可用"。** 代码源自团队日常工作、**大量由编码 Agent 完成**；作者自述**可能有 bug、风格与工程实践可能不一致**，且**与内部版本 / 同名论文的实现并不相同**（论文部分设计**尚未实现**）。**「已整理」不等于「已验证」。**
- **⚠️ 隔离性弱，作者已明示不是安全边界。** 两个 Agent 预设都以 **`danger-full-access` 与操作者的 OS 用户身份**运行；**账号包装器只选凭据、不隔离进程**，**worker 能按绝对路径执行程序、能读操作者的家目录**；要隔离须**另开专用 OS 账号**。装到常用机器前请先想清这一点。
- **⚠️ 安装会改动宿主：**它**改宿主进程级的 `PATH` 与 git 配置**（`<stateDir>/worker-bin` 里放 `gh` / `lark-cli` 的 shim，`<stateDir>/worker-gitconfig` 替换全局 / 系统 git 配置），因此**必须用独立 profile**；`worker-bin` / `worker-gitconfig` 里出现**非它写入的文件会直接让 setup 停止**。
- **⚠️ 需要一个"专属 GitHub 账号"与网络凭据。** Agent 以**它自己的账号**评论、推分支、开 PR，通过**只以该账号登录的 `gh` 包装器**；**GitHub App 不能当这个 Agent**（因为它要读该账号的通知）。飞书侧要自建应用 + 机器人 + 独立的 `lark-cli` 配置，且**会拒绝"能作为用户身份行动"的 CLI**。
- **⚠️ 它会以"你的团队看得见的身份"对外发言，责任在人。** `docs/000-philosophy.md` 的 Responsibility 段强调：每条消息都花同事的注意力，**操作者要对 Agent 说的话负责**——**从小名单起步、把主动工作先设为只记录、吵了就收紧提示词或暂停、不要用它制造量产 PR / 广播**。
- **⚠️ 前置条件较多且平台受限**：Node.js 22.19+/24、pnpm、git 2.32+、Python 3.8+、tmux、GitHub CLI 2.48+、符合 `engines.dsh` 的 DSH 与一个模型提供方；**仅支持 github.com**（不支持 GitHub Enterprise Server）；本笔记**未验证任何一步**。
- **⚠️ 元数据自相矛盾处**：**2026-10-31 创建、2026-11-03 后无推送**（`updatedAt` 2026-11-26 更像 star / 关注活动），却有 **2.4 万+ Star**；shields 的 **`contributors` 返回 0** 与高 Star / Fork **明显不符**（**疑为徽章统计失败，未独立核实**）；**0 Release、无版本化**。
- **⚠️ 本笔记仅阅读 README、`SETUP.md`、`docs/000`～`006`、`LICENSE`、文件清单与元数据**；**未 clone、未安装、未配置任何 profile、未创建 Agent 账号、未运行 `scripts/dsh-superagent`、未跑 `pnpm check`、未复现任何步骤**。

## 什么时候会再看

- 想参考「**把 Agent 放进一个真实团队**」时**授权模型怎么写**：显式 / 推断的强度、默认 `observe` 的保守起步、Mandate 携带策略版本、策略变更不吊销在场工单、把"等人"做成显式阶段（`person/*`）。
- 想设计「**给某个仓库配一个常驻、主动、能开 PR 的编码 Agent**」时，参照它的**领域模型（Source / Trigger / Thread / Eval / Ticket / Assignment / Subscription）**与"**最少概念、最少设置**"的收敛方式。
- 想了解 **DeepSeek Harness（DSH）上"整装 bundle"的形态**（独立 profile + 后台服务 + 面板 + 专用预设 + 管理 API）时；或想比较"单体小插件"与"整套系统 bundle"两种规模时。
- 想参考「**把安装本身写成给 Agent 读的剧本**」（`SETUP.md`：一次一问、先收齐再执行、绝不在聊天里要密钥）这种交付方式时。
- 想评估「**不靠 OS 沙箱、只靠包装器约束身份**」这类设计的风险边界时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **它就是给这个宿主写的 bundle**：[DeepSeek Harness：DeepSeek 开源的 Agent 框架](deepseek-harness-DeepSeek开源Agent框架.md)——那是**宿主框架**（Cordis 插件体系、`profile` / bundle / patch 语义、developer preview）；本篇是**跑在它之上的一个整装 bundle**，用 `dsh plugin --profile superagent add` 装进**专用 profile**。**看本篇前先看宿主那篇**；宿主"developer preview、会有破坏性变更"正是这类 bundle 要按 rc 适配的直接前提。
- **同属"DSH 生态的 bundle / 插件"，规模相反**：[dsh-pixluna：把 PixLuna 图片能力移植成 DSH 插件的图像工具](dsh-pixluna-把PixLuna图片能力移植成DSH插件的图像工具.md)——那篇是**给宿主加一项能力（图片工具）的"单体小插件"**（`inject = ['tools']` + `cordis.patch.yml`，约 5 Star）；本篇是**一整套自托管 Agent 系统**（独立 profile、后台服务、Web 面板、多个 Agent 预设）。可对照"**一枚小插件**"与"**带独立进程与面板的 bundle**"两种规模与风险面。

## 参考来源

- 项目仓库与 README：<https://github.com/deepseek-ai/dsh-superagent-prototype>
- 安装剧本（README 指向，供编码 Agent 读）：仓库内 `SETUP.md`
- 文档（按编号顺序）：仓库内 `docs/000-philosophy.md`、`docs/001-domain.md`、`docs/002-authorization.md`、`docs/003-execution.md`、`docs/004-prompts.md`、`docs/005-panel.md`、`docs/006-deployment.md`、`docs/007-architecture.md`、`docs/008-cookbook.md`
- 宿主框架：[DeepSeek Harness](deepseek-harness-DeepSeek开源Agent框架.md)（<https://github.com/deepseek-ai/deepseek-harness>）
- 元数据与徽章：ungh（<https://ungh.cc/repos/deepseek-ai/dsh-superagent-prototype>）与 shields.io，核验于 2026-11-27

以上信息核验于 2026-11-27（仅阅读仓库 `main` 分支 `README.md`、`SETUP.md`、`docs/000-philosophy.md`～`docs/006-deployment.md`、`LICENSE`、文件清单（216 项）与 ungh / shields 元数据；未 clone、未安装、未配置任何 DSH profile、未创建 Agent 账号、未运行 `scripts/dsh-superagent`、未跑 `pnpm check`、未复现任何步骤）。本项目属"需改动宿主进程与系统配置、并以 `danger-full-access` 运行"的 Agent 系统，本笔记仅记元数据与结构，不写安装与使用步骤。
