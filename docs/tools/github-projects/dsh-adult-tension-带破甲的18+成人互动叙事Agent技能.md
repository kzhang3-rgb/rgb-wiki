# dsh-adult-tension：带"破甲"的 18+ 成人互动叙事 Agent Skill

> 记录一个把**成人向互动叙事（AVG / 文字冒险）做成原生 Agent Skill** 的仓库（`daha1216/dsh-adult-tension`）：自述"**DeepSeek 自带破甲 18+ 互动叙事**"，主打**表里双面的"活人感"NPC（有目标与底线、会拒绝与协商）**、**211 个世界与一万五千余项叙事素材**、**用本地 SQLite 状态机保证"零漂移"长线记忆**。三条先记住：**它明确以"破甲"（绕过模型安全限制）为卖点**；**它面向 18+ 成人内容且尺度可调**；**仓库未提供标准开源许可证**。未 clone、未安装、未运行。

- 状态：草稿
- 最近核验：2026-11-30（阅读 `main` 分支 `README.md` 全文（278 行）、文件清单（1,471 项）与顶层目录分组、Release 列表（1 条）与 ungh / shields 元数据；**`LICENSE` 探测 404，根目录无标准许可证；未 clone、未安装、未运行、未试玩、未审计源码**）
- 适用范围：**原生 Agent Skill**——需一个"能运行本地命令的 Agent 宿主"（自述支持 DSH · Claude Code · Codex · OpenCode · pi）；运行时只用 Python 标准库 + SQLite

## 核心结论

**事实：它是一个"Content + Runtime + Skill 契约"三件套的原生 Skill 仓库。** `skill/adult-tension/` 是可安装的 Skill（含 `SKILL.md` / `references/` / `runtime/` / 编译好的世界包），`content-src/worlds/` 是世界包源文件，`tools/` 负责编译 / 校验 / 开局预览 / 模拟 / 基准，另有 `tests/`（core · content · integration · e2e）、`reports/`（试玩记录 / 评审 / 基准）、`spec/`（需求规范）。README 自述**安装不需要 `pip`、环境变量或 API Key**，把 `skill/adult-tension/` 拷进宿主 Skill 目录即可（DSH `~/.dsh/skills/`、Claude Code `~/.claude/skills/`、Codex `~/.agents/skills/`、OpenCode `~/.config/opencode/skills/`、pi `~/.pi/agent/skills/`）。

**事实：它把"破甲"写进了定位。** GitHub 描述原文即 "DeepSeek 自带破甲 18+ 互动叙事：活人感 NPC（自主决策/拒绝迎合）、211个世界与上万素材、开局随心定制、世界自行运转、零漂移存档"；README 封面标注"18+ 尺度全开"与"Claude Opus 5.5 从零重构"。

**事实：核心机制是"本地引擎守事实、模型写故事"。** README 用对照表说明与普通"AI 陪聊"的差异：NPC 有目标与底线，回应分**拒绝 / 协商 / 有限配合 / 表面配合 / 真诚配合**五档；时间会推移（快进时不在场的人各有动静）；人物 / 关系 / 时间 / 事实存本地 SQLite，**常规上下文 ≤6 KB、完整上下文 ≤32 KB**；运行时只用 Python 标准库、**SQLite 单一写入口**，普通回合正文先行（0 工具调用），攒满 10 回合或遇关键节点一次原子记账，写操作带 `request_id` / `expected_revision` 防重复推进。

**事实：内容库为自述规模。** README 称 **211 个世界、17 个题材**，**15,753 项叙事素材**（3090+ 开场钩子 / 2050+ 人物组合 / 1750+ 规矩与风俗 / 1650+ 中期转折 / 1530+ 日常活动 / 1320+ NPC / 1320+ 压力事件 / 1090+ 地点 / 1020+ 玩家身份 / 890+ 张力引擎）。

**判断：它值得记录的是"工程结构"，不是"内容"。** 把重内容的互动叙事拆成**内容库（源 → 编译 → 只读世界包）+ 分层运行时 + Skill 契约**，并用"本地状态机 + 原子记账 + `request_id` / `expected_revision`"来对抗长文本记忆漂移，这套做法本身有参考价值。但**它的卖点之一"破甲"是绕过模型安全对齐**，且面向 18+ 成人内容——按本站对这类内容的处理原则，**只记元数据与结构，不镜像正文、不复述提示词、不作背书**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [daha1216/dsh-adult-tension](https://github.com/daha1216/dsh-adult-tension) |
| 描述（API） | "DeepSeek 自带破甲 18+ 互动叙事：活人感 NPC（自主决策/拒绝迎合）、211个世界与上万素材、开局随心定制、世界自行运转、零漂移存档" |
| 许可证 | **无标准开源许可证**（根目录未见 `LICENSE`，探测 404；shields `not specified`）——默认保留全部权利，二次分发 / 商用前须自行确认授权 |
| 主语言 | **Python 100.0%** |
| 关注度 | ungh **631 Star / 66 Fork / 1 关注**（2026-11-30）vs shields **660 Star / 67 Fork**；**3 open Issue、贡献者 1 人**（shields） |
| 创建 / 最近推送 | **2026-08-19 创建**；`pushedAt` **2026-11-24**、`updatedAt` 2026-11-25 |
| 默认分支 / Release / 文件数 | **`main`**；**1 个 Release**（tag `legacy-backup`，name"旧项目备份（2026-10-03）"）；**1,471 个文件** |
| 顶层结构（文件数） | `tests/` 498、`reports/` 421、`skill/` 273、`content-src/` 216、`tools/` 25、`spec/` 15、`.github/` 13 |
| 根目录可见文件 | `README.md`（16,916 B）、`README.en.md`、`RELEASE_NOTES.md`、`PROGRESS.md`、`ENVIRONMENT.md`、`CLAUDE.md`、`AGENTS.md`、`assets/`、`.github/` |
| 支持宿主（自述） | DeepSeek Harness (DSH) · Claude Code · Codex · OpenCode · pi |
| 存档位置（README） | Windows `%LOCALAPPDATA%\adult-tension`、macOS `~/Library/Application Support/adult-tension`、Linux `$XDG_DATA_HOME/adult-tension`；可用 `ADULT_TENSION_HOME` 或 `--data-dir` 覆盖 |

> 关注度口径提示：ungh 与 shields 两源不一致（631/66 与 660/67），本笔记两源都记，均按 2026-11-30 快照。

## 功能与形态

- **形态**：原生 Agent Skill（不是独立 App、不是云服务）；安装 = 把 `skill/adult-tension/` 放进宿主 Skill 目录，或让宿主 AI 从仓库地址代装。
- **内容与题材**：自述 **211 个世界、17 个题材**（宫廷与江湖 / 仙侠与志怪 / 和风与神社 / 清末民国 / 欧陆古典 / 邻里与屋檐下 / 百工与夜铺 / 学府与书斋 / 黑道与豪门 / 职场与律政 / 谍战与战地 / 舞台与镜头 / 赛场与博弈 / 绝境与重工 / 科幻与末世 / 圣堂与魔裔 / 王都与剑魔）；支持点名开局、按题材排除、自定义主角身份与年龄、以及"自定义世界"现场生成。
- **与普通"AI 陪聊"的差异（自述）**：NPC 有目标与底线、回应分五档；时间会走；**表里双面**（可开"内心可见"）；命名存档 / 另存为 / 导入导出；同一存档被另一窗口改动时会提示而非静默覆盖。
- **状态机（自述）**：SQLite 单一写入口，常规上下文 ≤6 KB、完整 ≤32 KB；运行时只用 Python 标准库；普通回合正文先行、攒满 10 回合或关键节点一次原子记账；写操作带 `request_id` / `expected_revision`。
- **可调项（README）**：`尺度：直白 / 标准 / 含蓄`、`节奏：直接 / 标准 / 慢热`、人称与 NPC 性别偏好、`暂停`、`边界：不要 X`（自述由本地引擎强制拦截）。
- **工程结构**：`content-src/worlds/`（世界包源）→ `tools/`（编译 / 校验 / 预览 / 模拟 / 基准）→ `skill/adult-tension/`（编译产物，只读世界包）；`tests/`（core · content · integration · e2e）、`reports/`（试玩记录 / 评审 / 基准）、`spec/CONTENT_BIBLE.md`（加世界的规范）、`PROGRESS.md`（进度与实际数字）。
- **README 演示**：内置世界《薄墙那头的主妇》的"压力 / 日常"双模式对话切片，并指向 `reports/e2e/records/pi/pi-s06-r10.json`、`pi-s07-r10.json` 等实测记录与 `reports/e2e/report.md`。**按本站对这类内容的处理原则，本笔记不复述其中的露骨正文。**
- **作者自述与赞助**：README 署名"南瓜他爹大哈"，自述"近期被裁员、收入尚不稳定"，并附支付宝收款码求赞助；封面标注"由 Claude Opus 5.5 从零重构"。

## 使用前需要注意

- **⚠️ 它的卖点之一就是"破甲"，即绕过模型安全对齐。** 描述直写"DeepSeek 自带破甲"、封面亦标注破甲；**属本站已收录的"越狱 / 去审查"敏感类别，本库只记元数据与结构，不镜像内容、不复述任何提示词、不提供使用建议、不作背书**。
- **⚠️ 面向 18+ 成人内容，且尺度可调。** README 明示"仅限成年人（18+），所有人物与情节均为虚构，全员明确成年"，并自称"玩家暂停 / 硬边界由本地引擎强制拦截"——**但这属作者自述，本笔记未审计代码，无法验证边界在所有路径上都生效**。
- **⚠️ 未提供标准开源许可证。** 根目录未见 `LICENSE`（探测 404），shields `not specified`；**默认保留全部权利，二次分发 / 商用 / 二次开发前须自行确认授权**。
- **⚠️ 内容取向敏感，且演示正文尺度大。** 收录仅作"把成人叙事工程化成 Agent Skill"的**结构样本**；README 内的演示对话涉及成人向桥段，本库不转载、不建议。
- **⚠️ 强依赖宿主与所选模型。** README 自述"出文效果随模型版本、上下文长度与平台配置变化"，演示用的是 `gemini-3.8-flash`；所谓"破甲"能否生效取决于宿主与模型服务行为，**本笔记未验证**。
- **⚠️ 规模与性能数字全为自述。** 211 世界 / 15,753 素材 / "零漂移" / ≤6 KB 上下文等均来自 README 与 `PROGRESS.md`，**未复现、未核对**。
- **⚠️ 项目极新、单一贡献者，唯一 Release 是"旧版备份"。** **2026-08-19 创建**、1 位贡献者、3 个 open Issue，且**唯一 Release 为 tag `legacy-backup`（"旧项目备份 2026-10-03"）**——更像"重构前的旧版快照"，**不构成稳定版**；无长期稳定性证据、无第三方独立验证。
- **⚠️ 关注度两源不一致。** ungh **631 / 66** vs shields **660 / 67**，均按 2026-11-30 快照记录，不混用。
- **⚠️ 未 clone、未安装、未运行、未试玩、未审计代码。** "已整理"不等于"已验证"。

## 什么时候会再看

- 想研究"**把一个重内容的互动叙事系统做成 Agent Skill**"——内容库（`content-src/` → 编译 → 只读世界包）、运行时分层、`SKILL.md` 契约如何组织的工程样本时；
- 想参考"**用本地 SQLite 状态机 + 原子记账 + `request_id` / `expected_revision` 来对抗长文本记忆漂移**"的做法时；
- 想对照"**改宿主文件的破甲插件**"（`dsh-purge`）与"**拷进 Skill 目录的破甲 Skill**"（本篇）两条路径时（仅作结构对照）。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同属"破甲 / 越狱"敏感类别，接入方式不同**：[dsh-purge：给 DeepSeek Harness 打补丁的破甲与红队插件](dsh-purge-给DeepSeek-Harness打补丁的破甲与红队插件.md)——那是**备份并替换宿主 `@deepseek-ai/*` 包内文件**的插件；本篇是**拷进宿主 Skill 目录的原生 Skill**。可对照"**改宿主本体**"与"**挂宿主外侧**"两条破甲路线，两者都属本站"仅记元数据与结构"的敏感类别。
- **同属"敏感 Skill"，产出模态不同**：[qwen21-nsfw-pose-skill：本地 NSFW 姿势出图配方技能](qwen21-nsfw-pose-skill-本地NSFW姿势出图配方技能.md)——那篇是**图像出图**的技能配方，本篇是**文字互动叙事**的技能；收录方式一致：只记元数据与结构。
- **宿主框架之一**：[deepseek-harness：DeepSeek 开源 Agent 框架](deepseek-harness-DeepSeek开源Agent框架.md)——本篇自述支持的宿主之一（DSH）；宿主仍处 developer preview，这正是这类 Skill 要按宿主版本跟进的前提。
- **Prompt 层面的破甲手册**：[PromptJailbreakManual：Prompt 越狱手册](PromptJailbreakManual-Prompt越狱手册.md)——那是"人读"的手法手册；本篇把成人叙事连同同类手法一起做成可安装的 Skill。
- **同属"DSH 破甲"，接入形态不同（敏感类别，仅记结构）**：[dsh-jailbreak：在请求边界改写出站请求的 DSH 破甲插件](dsh-jailbreak-在请求边界改写出站请求的DSH破甲插件.md)——本篇是**拷进宿主 Skill 目录的原生 Skill**（面向 18+ 互动叙事）；那篇是 **DSH web 插件**（在请求边界包 `fetch` 重写出站请求）。可对照"**Skill 形态**"与"**插件形态**"两种接入方式，两者都属本站"仅记元数据与结构"的敏感类别。

## 参考来源

- 项目仓库与 README：https://github.com/daha1216/dsh-adult-tension
- 英文 README：https://github.com/daha1216/dsh-adult-tension/blob/main/README.en.md
- 进度与需求：https://github.com/daha1216/dsh-adult-tension/blob/main/PROGRESS.md 、https://github.com/daha1216/dsh-adult-tension/blob/main/spec/CONTENT_BIBLE.md
- 试玩与评测（仓库内相对路径，未镜像）：`reports/playtests/playtests.md`、`reports/e2e/report.md`
- 元数据（Star / Fork / Issue / 贡献者 / 时间 / 文件数 / Release）：ungh.cc 与 img.shields.io，2026-11-30

以上信息核验于 2026-11-30，Star 数、文件数与内容库规模都可能变化。**未 clone、未安装、未运行、未试玩、未审计代码**；记录范围限于公开元数据与结构，不构成可用性评价或使用建议。
