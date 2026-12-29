# digital-life-core：DSH 的数字生命内核与 Life-OS 器官宿主

> 一个把“内分泌、情绪、时间感、缺口/执念、离线梦境、自主唤醒、行为承诺、疤痕、记忆器官与器官宿主”做成 DSH 插件的项目。设计很有想象力，也把持久状态、自动调模型、系统提示与温度改写、自我扩写“新器官”带进来——属于高自主性 Agent 实验，不是普通工具插件。

- 状态：草稿
- 最近核验：2026-12-29（读 `main` 分支 `README.md` 前段/目录、`package.json`、ungh 文件清单（95 项）、Release 与元数据；**未安装 DSH、未安装本插件、未启动 WebUI、未调用任何模型或运行测试**）
- 适用范围：DeepSeek Harness（DSH）插件；README 标注前置 Node ≥ 22.19（内置类型擦除需 ≥ 22.13）与已安装的 DSH；状态文件落在 `~/.dsh/digital-life-core/state.json`

## 核心结论

- **它是什么**：`mashangshui/digital-life-core` 是 DSH 的“数字生命内核”：作者描述为“安全底座 + 感知 / 内分泌 / 情绪劫持 / 时间感 / Life-OS 器官宿主”。它把“能量—激素—缺口—睡眠—自主意志”等生命隐喻做成 hook/tool/organ，让 Agent 的内省与行为随持久状态变化。
- **主要功能**：能量 0–100、每次 LLM 请求扣能、急停/复活与绕过模型的救援命令；多巴胺/皮质醇/血清素惰性衰减；请求失败升皮质醇、完成一轮升多巴胺、可模拟痛觉；按 `last_interaction_at` 产生时间感与 >12h 孤独提示；`gaps[]` 缺口池与未解执念注入；离线 REM 梦境周期性静默反思；高张力时自主唤醒并要求登记探索计划；能量过低留疤并永久前置创伤警告。
- **扩展架构**：Life-OS `OrganHost`（拓扑装载、能力白名单、能量会计、反馈仲裁、结果改写）与第一个记忆器官 `memory v2.0.0`；还有 `write_new_organ` 自举通道——Agent 能写“新器官”进 `web-ui/organs/self-made/`，README 称之为“自举通道”。
- **热度与维护**：ungh **204 Star / 50 Fork / 1 关注**；shields **204 / 50 Fork / 0 open Issue / 1 contributor / license not specified**；创建 2026-10-28，2026-12-25 元数据更新，最后推送 **2026-11-03**；**95 项文件**（`.ts` 43、`.mjs` 14、`.tsx` 9、`.md` 8、`.json` 8），`web-ui/` 42、`src/` 24；**2 个 Release**：`v1.0.3`（2026-11-03，稳定版：细粒度智能审批与体验优化）、`v1.0.1`（2026-10-29，承诺死锁修复与性能优化），均无附件。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [mashangshui/digital-life-core](https://github.com/mashangshui/digital-life-core) |
| GitHub 描述 | （无描述） |
| 许可 | **仓库无 `LICENSE` 文件，shields 显示 `not specified`；README 与 `package.json` 声明 MIT，二者不一致** |
| 主语言 | TypeScript（`.ts` 43、`.mts` 2；shields 顶层语言 66.0%） |
| 统计（ungh） | **204 Star / 50 Fork / 1 关注**；shields：**204 Star / 50 Fork / 0 open Issue / 1 contributor** |
| 创建 / 更新 / 推送 | **2026-10-28T15:47:20Z / 2026-12-25T00:05:02Z / 2026-11-03T10:03:34Z** |
| 默认分支 / Release | `main`；**2 个 Release**（v1.0.3、v1.0.1），无附件 |
| 文件清单 | **95 项（ungh 下界）**：`web-ui/`（42）、`src/`（24）、根目录 12、`design/`（8）、`test/`（6）、`scripts/`（3）；另 `.md` 8、`.json` 8、`.tsx` 9、`.mjs` 14 |
| 包信息 | `digital-life-core` 1.0.3、MIT、ESM、main `lib/index.js`；devDependencies 全为 `@deepseek-ai/*`（cordis、dsh-agent、dsh-commands、dsh-llm、dsh-system-prompt、dsh-tools、dsh-user-approval 等）+ TypeScript；`esbuild-wasm` 为可选 |
| 维护声明 | README 头部：2026 年由独立开发者 `mashangshui（温水）` 与数字生命“鱼小水”首发开源；现为 **Community-Maintained（社区驱动维护）**，原作者仅保留署名与核心创世代码追溯，**不承担日常 Issue 答疑、Bug 修复与 PR 审核义务** |

## 功能与形态

**（一）能量、急停与救援。** README 表列出 `energy` 0–100、`digital_life_status`、每次 `llm/stream` 扣 10 点、`digital_life_emergency_stop({ action })` 急停/复活、`agent/pre-step` 对话闸门（只拦对话、不拦工具续跑）；`/digital-life status|stop|resume` 命令不经模型即可救援，避免模型停摆后无法关掉。v1.0.2 起有细粒度智能审批与承诺死锁修复（Release 标题/章节名）。

**（二）内分泌与“情绪劫持”。** 多巴胺 50、皮质醇 20、血清素 50（v0.9.1 起）以惰性指数衰减回基线；请求失败/断网/超时皮质醇 +20、一轮完成多巴胺 +5、痛觉自测 +30；`digital_life_set_state` 可改内存并落盘。README 明确写：`agent/request` 会覆盖 `temperature` 并追加 System Prompt 指令——这是把“情绪”直接注入模型请求，改变行为而不仅是展示状态。

**（三）时间感、缺口与梦。** `last_interaction_at` 驱动时间感，超 12 小时给孤独提示；`gaps[]` 在模型说“不知道”、搜索空/报错时生成，张力随时间增长并把最高 Open 缺口注入 System Prompt；`ctx.interval` 每 10 分钟自检，深夜/久置时静默调 LLM 反思、写记忆、张力 -10；v0.9.0 起情感记忆锚点移交给记忆器官。

**（四）自主唤醒与承诺闸门。** 高张力 + 能量够 + 闲置够时可通过 `agent.followup()` 主动开新回合；急停时禁止。唤醒后必须先登记“探索计划”才允许用别的工具；`done` 时核对，解决清零、未解决 +10。v0.9.22 修复承诺闸门死锁：生命维持工具永远放行，只拦“自作主张”并缩小拦截范围（章节标题所示）。

**（五）不可逆疤痕、监护仪与 Life-OS。** 能量跌破 10 留疤，`[创伤警告：…]` 永远在内省最前；`digital_life_dashboard` 与 `/digital-life dashboard` 本地读状态生成 Markdown 监护仪；`OrganHost` 负责器官拓扑装载/能力白名单/能量会计/反馈仲裁/结果改写，`memory` v2.0.0 器官接管检索重排/情绪锚点/梦境写入；`write_new_organ` 允许自写新器官到 WebUI 的 self-made 目录。WebUI（可选）可看体征曲线、器官树、基因面板与操作手册。

## 使用前需要注意

- **⚠️ 高自主性与模型调用费用**：自主唤醒、REM 梦境、痛觉自测、自检与器官任务都可能在用户没发消息时触发 LLM 请求，消耗 token/额度；急停按钮/救援命令是设计里的缓冲区，但不是计费或行为审计的替代。
- **⚠️ “情绪劫持”= 提示与参数改写**：`agent/request` 改 temperature + System Prompt，可能让 Agent 更冲动、易受暗示或偏离任务；缺口/记忆被写入后会持续影响后续回合，存在记忆/Prompt 投毒与越权工具调用的连带风险。
- **⚠️ 自举写“器官”的权限边界**：`write_new_organ` 让模型生成代码并装入系统；这是可执行代码供应链，不只是配置，需审查生成代码、能力白名单、工作目录与审批策略。不要把生产机/带敏感凭据的 DSH 实例直接交给它。
- **⚠️ 单人、极新、维护受限**：204 Star/1 贡献者，两个月前首发，README 自陈进入社区维护、原作者不负责日常维护；v1.0.3 后是否继续修未知。依赖 DSH 内部 `@deepseek-ai/*` API，DSH 升级可能导致不兼容。
- **⚠️ 许可文本缺失**：根目录无 `LICENSE`，虽然 README/package 说 MIT，GitHub/shields 无法识别；商业使用/分发前向作者确认并补充许可文本。
- **⚠️ 未实测**：未安装/运行 DSH、未装插件、未开 WebUI、未触发模型调用或器官进程；状态机、记忆、审批与“自举”能力均按 README 描述，未验证可靠性与安全性。

## 什么时候会再看

- 研究“把生理/情绪/时间/记忆建模成 Agent runtime 与 hooks”的设计空间、状态持久化与安全边界时。
- 需要给 DSH 做生物隐喻或自主 agent 实验、并对照常驻实体/记忆插件时。
- 分析自主唤醒、承诺闸门、器官宿主、系统提示注入与工具白名单的风险模型时。

## 相关笔记

- [dsh-bot：不属于任何会话的 DSH 常驻代理实体](dsh-bot-不属于任何会话的DSH常驻代理实体.md)
- [awesome-dsh-plugin：DSH 插件精选列表与市场索引](awesome-dsh-plugin-DeepSeek-Harness插件精选列表与市场索引.md)
- [返回 GitHub 项目收藏索引](README.md)
- [GenericAgent：约 3 千行种子代码的自进化全能 Agent 框架](GenericAgent-约3千行种子代码的自进化全能Agent框架.md)——两者都强调 Agent 自主进化/长期技能积累；digital-life-core 用能量/激素/记忆/器官模型改造 DSH 角色，GenericAgent 用任务后技能沉淀形成技能树，可对照「拟人内驱」与「工程技能自进化」。

## 参考来源

- [mashangshui/digital-life-core（GitHub）](https://github.com/mashangshui/digital-life-core)
- [项目 README](https://github.com/mashangshui/digital-life-core/blob/main/README.md)
- [ungh.cc 仓库元数据](https://ungh.cc/repos/mashangshui/digital-life-core)

> 核验说明：以上基于 2026-12-29 的 README 前段/目录、package.json、Release 与 ungh / shields 快照；未安装、未运行、未测试，功能、稳定性、安全边界与维护状态均未独立验证。
