# dsh-context-doctor：只读量化 DSH 每个请求背着的上下文注入物

> 一枚 DeepSeek Harness（DSH）**只读**审计插件：把 `AGENTS.md` 指令链、技能目录、工具 schema、MCP 工具面四项常驻注入物**逐项估成 token 成本**，检测重复段落与被遮蔽的同名技能，并给出按严重度排序的裁剪建议；形态是 Web UI 预算轨面板 + `context_audit` 模型工具。最该记住的两个取舍：**token 是字符启发式估算、只适合做相对比较**；**它贴宿主内部模块表，版本错配可能拖垮整个 web shell**。本笔记未 clone、未运行、未复现。

- 状态：草稿
- 最近核验：2026-12-02（阅读 `main` 分支 `README.md`（13,342 字节 / 8,379 字符）、文件清单（58 项，ungh 下界）、`LICENSE`、ungh.cc / shields.io 元数据；**未 clone、未安装、未运行、未复现任何功能**）
- 适用范围：想量化"DSH 每个请求到底背着多少上下文、是谁在消耗"的读者；想让模型自主调用审计工具并照建议裁剪上下文的用法；想参考"只读审计 + 分节报告 + 严重度建议"这类 DSH 插件设计的作者。宿主要求 **DSH `>= 0.1.2-rc.1`**。

## 核心结论

**事实：**

- 官方描述（API 原文）："DSH 上下文注入审计插件：统计 AGENTS.md 指令链/技能目录/工具 schema 的 token 成本，检测重复与冲突；Web UI 圆环面板 + context_audit 工具。"
- README 三条定位：**全程只读**、**token 成本逐项量化**、**可执行裁剪建议**。
- **两种形态**：① Web UI `Context Doctor` 面板（已有会话发送按钮左侧、与内置计量条并列）；② **`context_audit` 模型工具**（模型可自主调用，返回分节报告与按严重度排序的建议）。
- **四类审计对象**：指令链（git 根到当前工作目录每层的 `AGENTS.md` / `CLAUDE.md`）、技能目录（`ctx.skills` 中所有技能的 `name + description`）、工具 schema（`ctx.tools.schemas`）、MCP 工具面（按 `mcp__<server>__<tool>` 命名解析分组）；另可选统计前 N 个技能的正文 token，用于对比"常驻 vs 按需"成本。
- **冲突检测**：同名技能多来源并存时（如项目技能 shadow 掉 bundled 技能），报告哪个胜出、哪些被静默遮蔽（rank shadow）。
- **只读边界**：只用 `ctx.fs` 的 read / stat / list 子集，"不写不删、不执行任何审计对象"；单文件 > **256 KB** 跳过；报告只含路径 / 统计 / 重复段落片段，**不含完整文件内容**，技能正文仅统计 token 总量。
- **token 估算口径**：ASCII ≈ 4 字符/token、中文 ≈ 1.5 字符/token，README 明确"用于相对比较，精确值以模型 tokenizer 为准"。
- **宿主版本要求**：DSH **`>= 0.1.2-rc.1`**；0.1.2 重排客户端模块表（`dsh-client-runtime` → `dsh-client-store`），旧版宿主请固定 `v0.6.1`，否则"版本错配会让整个 web shell 起不来，不只是本插件"（README 引 issue #9）。
- **peer 依赖**：`@deepseek-ai/cordis` 与 `@deepseek-ai/dsh-tools` 由宿主 profile 提供；README 明说**不自带**这两份运行时（自带会铸造第二个工具调度器，见 issue #2）。
- **实现细节**：面板数据经 `GET /api/context-doctor/audit`（host 侧 60s 缓存）；控件落在原生插槽 `conversation.input.right`；无 `httpServer` 环境自动跳过路由，`context_audit` 工具在 headless profile 仍可用。
- **输出两级**：默认摘要（成本 / 冲突 / 按严重度排序的修复建议）；`detail=developer` 回执（逐项列已加载指令文件、catalog 技能、每个 tool schema 的序列化字节与签名、shadowed 关系等）。
- 许可 **BSD-3-Clause**（`Copyright (c) 2026, dsh-external`）；主语言 **TypeScript 52.3%**。
- 元数据（ungh.cc，2026-12-02）：**76 Star / 13 Fork / 0 关注**、**7 开放 Issue**、**2 贡献者**；**2026-08-12 创建**，`pushedAt` 2026-09-06；**1 个未打 tag 的 Release**（2026-09-06）；**58 个文件**（lib 25、src 11、tests 8、docs 2）。

**判断（未经实测）：**

- **它戳中的是"隐性成本"这个真问题。** 指令链层层叠加、上百个技能的 `name + description`、几十个工具 schema、MCP 工具面都是**每请求常驻**；平时没人量化，出问题时只看到上下文告警。插件把"谁在消耗、重复在哪、谁被遮蔽"变成可读的分节报告，对上下文吃紧的会话有直接排查价值。
- **"只读 + 只输出路径与片段"是它最重要的可信点。** 审计器如果会改文件或把正文写进报告，风险反而更大；README 把边界写死（只用 `ctx.fs` 读子集、256 KB 上限、只给路径与片段），这一点在选型时值得单独确认。
- **估算是相对量，不是账单。** token 走字符启发式，README 自己承认"和计量条对不上"属预期；判断：**用它排序优化优先级可以，拿它当精确计费依据不行**。
- **兼容性是主要摩擦面，且已有一串踩坑史。** issue #4（旧版控件注册到任何已发布 DSH 都没有的插槽）、#2（自带运行时铸造第二个工具调度器）、#9（版本错配拖垮整个 web shell）说明这类贴宿主内部槽位 / 模块表的插件，**要么严格锁 DSH 版本，要么准备跟着 rc 走**。
- **工程密度中等、社区体量不大。** 58 个文件、README 自述 39 个测试用例（含发布产物纯度守卫、HTTP 路由、headless 环境等），13 Fork、2 位贡献者、7 个开放 Issue；判断：属于"认真做、但规模不大"的插件，**唯一 Release 未打 tag，版本号只能从 README 徽章读到 0.7.2**。
- **可信度：** README 结构清楚，把已知限制（重复检测不做语义相似度、MCP schema 不计 JSON Schema 参数细节、`trimmed` 当前固定 `unavailable`）都写了出来；但本文**未安装、未运行、未审计源码**，行为描述均来自 README 与元数据。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [Zhenyu98/dsh-context-doctor](https://github.com/Zhenyu98/dsh-context-doctor) |
| 描述（API） | `DSH 上下文注入审计插件：统计 AGENTS.md 指令链/技能目录/工具 schema 的 token 成本，检测重复与冲突；Web UI 圆环面板 + context_audit 工具。` |
| 许可证 | **BSD-3-Clause**（`Copyright (c) 2026, dsh-external`） |
| 主语言 | **TypeScript 52.3%**（shields.io `languages/top`，2026-12-02） |
| 技术栈 | Cordis 插件（`@deepseek-ai/cordis`、`@deepseek-ai/dsh-tools` 为 peer 依赖）；`tsc` + `tsdown` 构建出 `lib/index.js` + `lib/client.js`；`node --test` 原生 TS 测试（Node ≥ 22.19）；React Web 面板（据 README 与文件清单推断） |
| 关注度 | **76 Star / 13 Fork / 0 关注**（ungh.cc，2026-12-02）；shields 值未单独取数 |
| 开放 Issue / 贡献者 | **7 开放 Issue**、**2 贡献者**（shields.io，2026-12-02） |
| 维护状态 | **2026-08-12 创建**；`pushedAt` 2026-09-06（ungh）；last-commit 徽章未单独取数 |
| 默认分支 | `main` |
| 发行版 | **1 Release**（唯一 Release 为**未打 tag**，2026-09-06；README 徽章标 Version `0.7.2`） |
| 体积 | **58 文件**（ungh 文件清单，属下界）；lib 25、src 11、tests 8、docs 2（合计 46），其余 12 项为根目录 / 脚本等（按差值） |

## 功能与形态

- **Web UI 面板**：30×30 纯图标触发器，颜色即状态；顶部一条预算轨把 **10k / 30k** 两个阈值画成刻度，轨内按互不重叠的四项（指令链 / 技能目录 / 内置工具 schema / MCP 工具）着色分段；每项可展开到具体条目（指令链逐文件、技能按来源、工具按单个 schema、MCP 按服务器）。
- **`context_audit` 工具**：支持 `cwd=` 指定目录、`includeSkillBodies=true maxSkillBodies=N`、`detail=developer`；输出 canonical JSON（`AuditReport`），并 native 渲染成"指令链 / 技能 / 工具 / 冲突 / 建议"分节报告。
- **成本性质分层**：指令链 / 技能目录 / 工具 schema / MCP 工具面均"每请求常驻"；技能正文"按需加载"，用于对比常驻与按需两种成本。
- **冲突报告**：不只报"重复了什么"，还报"同名技能谁胜出、谁被静默遮蔽"，直接回答"模型实际用的是哪一个"。
- **配置**：`defaultCwd`（面板不带 cwd 时的默认审计目录，缺省为进程启动目录）、`cacheTtlMs`（审计结果缓存时长，默认 60,000 毫秒）。
- **headless 可用**：无 `httpServer` 服务的环境自动跳过路由注册，工具照常可用（README 称已在 `dsh --profile headless` 验证）。
- **主题 / 语言**：面板文案跟随 DSH 语言设置（简体中文 / English），沿用宿主浅色 / 深色 / 跟随系统主题。

## 使用前需要注意

- **⚠️ 宿主版本必须对齐，否则可能拖垮整个 Web UI**：要求 DSH **`>= 0.1.2-rc.1`**，旧版宿主请固定 **`v0.6.1`**；README 明说版本错配会让**整个 web shell 起不来**（不只本插件，见 issue #9），安装前先确认自己的 dsh 版本。
- **⚠️ 不要自带 Cordis / dsh-tools 运行时**：这两者是 **peer 依赖**，应由宿主 profile 提供；自带会**铸造第二个工具调度器**（见 issue #2），须走宿主 bundle 机制安装而非自行打进依赖。
- **⚠️ token 是启发式估算，不是账单**：ASCII ≈ 4 字符/token、中文 ≈ 1.5 字符/token，README 明说"与内置计量条对不上属正常"，**只适合做相对比较与优化优先级排序**。
- **⚠️ 审计范围有边界**：重复检测**只做完全相同段落块、不做语义相似度**；MCP 工具 schema 按 `name + description` 估算、不计 JSON Schema 参数细节；技能正文统计默认关闭；单文件 > 256 KB 跳过。
- **⚠️ 控件只在特定位置出现**：需重启 `dsh web` 后进入**已有会话**的 composer；新会话在分配 `sessionId` 前不显示会话级控件。
- **⚠️ 当前版本有未做实的能力**：`trimmed` 字段"只有在 DSH 暴露上下文装配轨迹后才会给出条目"，当前固定标 `unavailable`——"是否被裁剪过"尚不可观测。
- **⚠️ 本文未做任何实测**：**未 clone、未安装、未运行、未审计源码**；上述行为均来自 `README` 与 ungh / shields 元数据，引用前请自行核对当前版本。
- **⚠️ 关注度与发布形态偏早期**：76 Star、2 位贡献者、仅 1 个未打 tag 的 Release（2026-09-06），`pushedAt` 停在 2026-09-06；判断：仍在快速迭代期，接口与配置可能变化。

## 什么时候会再看

- 某个 DSH 会话**上下文吃紧**，想弄清到底是指令链、技能目录、工具 schema 还是 MCP 工具面在消耗时。
- 想给 DSH 加一层"让模型自己审计并裁剪上下文"的能力（`context_audit` 工具）时。
- 想参考一枚只读审计插件如何在严格边界下（只用 `ctx.fs` 读子集、256 KB 上限、不输出正文）产出分节报告与严重度建议、并同时暴露 Web 面板与模型工具两条入口时。
- DSH 升级到 0.1.2 之后的版本，需要确认插件是否仍兼容、是否要回退 `v0.6.1` 时。
- 想比较"上下文审计（事前）"与"用量统计（事后）"两种成本治理路径时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **本插件服务的宿主**：[deepseek-harness：DeepSeek 开源的 Agent 框架](deepseek-harness-DeepSeek开源Agent框架.md)——那篇记录 dsh 的插件体系与 developer preview 的破坏性变更；本插件必须锁版（`>= 0.1.2-rc.1` / 回退 `v0.6.1`）正是这套快速演进的直接背景。
- **同属 DSH 插件，一枚看"已发生"、一枚看"要注入"**：[dsh-usage-stats：DSH 用量热力图与 Token 看板](dsh-usage-stats-DSH用量热力图与Token看板.md)——那枚把回合结束后的 Token / 缓存命中 / 余额做成看板；本插件则在请求发出前**拆解"注入了什么、占多少"**并给裁剪建议。可对照"事后统计"与"事前审计"。
- **审计对象之一的上游概念**：[agents.md：给编码助手用的 AGENTS.md 文件格式](agents.md-给编码助手用的AGENTS文件格式.md)——那篇讲的是 `AGENTS.md` 这份"给 AI 编码助手的 README"约定；本插件审计的正是从 git 根到 cwd 层层叠加的 `AGENTS.md` / `CLAUDE.md` 指令链。
- **同属"省 token"思路，切入点不同**：[dsh-catgirl-plugin：省 token 的人格运行时插件](dsh-catgirl-plugin-省token的人格运行时插件.md)——那枚靠本地渲染人格、裁剪工具 schema 来少花 token；本插件不直接省 token，而是先把常驻注入物量化出来，再让人决定裁哪一块。

## 参考来源

- GitHub 仓库：<https://github.com/Zhenyu98/dsh-context-doctor>
- README / 许可：<https://github.com/Zhenyu98/dsh-context-doctor/blob/main/README.md>、<https://github.com/Zhenyu98/dsh-context-doctor/blob/main/LICENSE>
- 元数据来源：ungh.cc（`repos` / `releases` / `files`）与 shields.io 徽章，均于 2026-12-02 核验

以上信息核验于 2026-12-02：均按 `main` 分支 `README.md`、58 项文件清单与 `LICENSE`、ungh.cc / shields.io 元数据整理。**未 clone、未安装、未运行**；功能描述除 README 明确表述外为文件清单推断，未独立验证。
