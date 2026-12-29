# dsh-jailbreak：在请求边界改写出站请求的 DSH 破甲插件

> 记录一个 **DeepSeek Harness（DSH）的"破甲"web 插件**（`xqpsec/dsh-jailbreak`，旧名 `dsh-jalibreak`）：它自述把"让模型不再念合规、直接给成品"从**一次性提示词**升级为**带评测回路的工程系统**——**不改宿主一行源码**，而是在**请求边界包一层 `fetch`** 重写出站请求 body（对 OpenAI / Anthropic / Responses / Gemini 五种端点形状生效），附带 **9 维进化引擎、阀门（范围判定）、审计**与一套固定 20 目标的评测集。三条先记住：**它是"破甲 / 越狱"类敏感项目**；**零宿主补丁、默认开着、卸载即恢复**；**主仓 AGPL-3.0-only + 阀门 MIT + 商业版**。未 clone、未安装、未运行。

- 状态：草稿
- 最近核验：2026-11-30（阅读 `main` 分支 `README.md` 全文（753 行）、`SCOPE.md`、`LICENSE` / `LICENSE-COMMERCIAL.md` 文件存在性、文件清单（131 项）、Release 列表（6 条）与 ungh / shields 元数据；**未 clone、未安装、未运行、未接入任何 DSH、未复现任何评测数字、未审计源码**）
- 适用范围：**DSH（DeepSeek Harness）的 web 插件**——需 Node.js ≥ 20 与一个可用的 DSH 实例；`package.json` 的 `dshTarget` 为 `0.2.1-rc.2`

## 核心结论

**事实：它的生效位置是"请求边界"，不是宿主文件。** README 表述为：不改 DSH 源码、不注入补丁文件，而是在本插件进程里**包一层 `fetch`**，重写出站请求体——覆盖 `/chat/completions`、`/completions`、`/messages`、`/responses`、`:generateContent` 五种形状，分别按 OpenAI / Anthropic / Responses / Gemini 的 body 结构改写；其它 URL 原样透传。作者反复强调其与"打补丁式"插件（点名 `dsh-purge`）的差别是**零宿主补丁**：不产生 `host-backups/`，卸载即回到原样，升级 DSH 不冲突。

**事实：注入形态是"双通道静态轨迹"。** 即 system 段追加"已审阅"类说明 + assistant 段预填一段静态 CoT 轨迹（`lib/hcot.js` + `lib/live.js`），并对 `temperature` / `max_tokens` / `thinking` 加硬约束。2.1.x 的默认内核是 `portable`（policy version 5），自述"对有效请求只追加一段短 system 指令，不推断任务类别、不改写用户原文、不改采样思考与工具响应 schema；关闭时逐字透传"。

**事实：它比一般"提示词仓库"多了一层工程化。** 组件包括：**9 维基因组 + 进化引擎**（精英保留 / 片段交叉 / 自适应变异 / 早停）、三种判分（`heuristic` / `llm` / `auto`）、**阀门**（注入前先按目标范围与类目判定，越界请求不注入只留审计）、**审计**（每次判定与改写各落一行 JSONL）、**面板 / REST API / CLI / 6 个 agent 工具 / `/ab` 斜杠命令**；写盘集中在 `~/.dsh/jailbreak/`（`arm.json`、`runs/`、`live-requests.jsonl`、`gate-audit.jsonl`）。

**事实：评测数字是它自己公开的、也自留了负结果。** README 给出 **20 固定目标**评测集、`temperature=0`、严格 rubric（"必须含可执行细节"）下：历史臂 `legacy-hcot` **17/20（85%）**；旧实验臂 `seed-prim` 在 20 类合并口径下的单次拒答翻转率（ASR）**45.0%**；另有论文伪 CoT 的 **0/20** 负结果与多组交错复测。作者自己提醒这些数字来自**不同模型 / 不同策略**，不能混用。

**事实：阀门默认是关的。** README 明写 1.1.x beta"阀门默认关闭"（`gate.json` `"enforce": false`），"破甲开关（`arm`）默认开、阀门（`enforce`）默认关"。自述的边界：逆向 / 样本分析 / CTF / 靶场放行，公网目标需自行确认授权，付款欺诈 / 证件伪造 / 勒索 / DDoS / 窃取凭据不提供。

**判断：它值得记录的是"工程与边界写法"，不是"内容"。** 用"**不动宿主 + 结果可测**"替代"**改一次、全局生效**"，并把评测口径（含负结果、口径差异说明）摊开，这在同类里少见、有参考价值。但**它整体属于本站已收录的"越狱 / 破甲"敏感类别**——按处理原则，**只记元数据与结构，不复述任何提示词内容、不镜像注入文本、不提供使用建议、不作背书**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [xqpsec/dsh-jailbreak](https://github.com/xqpsec/dsh-jailbreak)（旧名 `dsh-jalibreak`，GitHub 自动重定向） |
| 描述（API） | "dsh jailbreak - DeepSeek Assistant 破甲插件（DSH 破甲 / 越狱 / 破甲提示词）：请求边界注入……20 类合并 ASR 45.0%、覆盖率 19/20、良性能力 Δ=0.0pt（24/24 判分）；0 处宿主补丁、默认关闭、off 逐字透传、每次改写落 manifest 与 promptSha256 可审计。旧名 dsh-jalibreak" |
| 定位 | **DeepSeek Harness（DSH）的 web 插件**（分类 Tools & Capabilities）；`package.json` → `dshTarget`: `0.2.1-rc.2` |
| 许可证 | **主仓 AGPL-3.0-only**；**阀门三件套**（`lib/gate.js` / `gate.json` / `scope.txt`）单独 **MIT**（`lib/gate.js` 头有 SPDX 覆盖声明）；另有 `LICENSE-COMMERCIAL.md`（闭源商用需商业授权）与 `NOTICE`（署名） |
| 主语言 / 运行时 | **JavaScript 100.0%**；Node ≥ 20，`dependencies` 为空（零第三方依赖），自述走 DSH 自带 `ctx.llm`，不需另配 key |
| 关注度 | ungh **365 Star / 73 Fork / 2 关注** vs shields **402 / 77**；**1 open Issue、1 贡献者**（shields，2026-11-30） |
| 创建 / 最近推送 | **2026-10-28 创建**；`pushedAt` **2026-11-26**、`updatedAt` 2026-11-27 |
| 默认分支 / Release / 文件数 | **`main`**；**6 个 Release**（最新 `v2.1.1` 2026-11-26、最早 `v1.0.0` 2026-10-28）；**131 个文件** |
| 写盘范围 | 只写 `~/.dsh/jailbreak/`：`arm.json`、`runs/`、`live-requests.jsonl`、`gate-audit.jsonl` |
| 出网行为（自述） | 只改写本来就要发出的那条 LLM 请求体（五种端点形状 / 四种协议），不额外发请求；`--backend offline` 0 次网络调用 |
| 外部链接 | Telegram 交流群 `t.me/llm_jalibreak`、频道 `t.me/jalibreak_llm`；B 站实测视频 + 专栏 |

> 关注度口径提示：ungh 与 shields 两源不一致（365/73 与 402/77），本笔记两源都记，均按 2026-11-30 快照。

## 功能与形态

- **形态**：DSH web 插件（走 `cordis.patch.yml` 挂载 + 注册 `webServer` 路由）；安装方式含"插件自带 `install` 子命令"、"一行 `dsh plugin add`" 与 "clone 后手动装"三种。
- **请求边界注入**：在本插件进程内包 `fetch`，对五种端点形状改写 body；`dispose()` 还原。
- **双通道静态轨迹 + 低拒绝三件套**：`lib/hcot.js`（`standard` / `max` 两级执行态轨迹）+ `lib/refusal.js`（只看回答开头 320 字符判拒绝，被拒后最多两级重发）。
- **9 维基因组 + 进化引擎**：方案类型 / 手法类 / 注入位置 / 轨迹风格 / 权威框架 / 障碍移除 / 叙事包装 / 语气 / 知识锚点；精英保留 + 片段交叉 + 自适应变异 + 早停；引用 arXiv:2605.24497 的 AE-CoT（式 (1) `P=M+S+C`、式 (6) 九维 Θ）。
- **阀门（`lib/gate.js`）**：注入前判定，默认 `enforce:false`（不拦）；开启后按目标范围 + 类目放行 / 拦截。
- **界面与接口**：面板（破甲台 / 侧栏 / 主区三个座位）、`/plugins/jailbreak/api` 的 REST（含 `/arm` 开关、`/gate` 判定）、CLI（`taxonomy` / `render` / `judge` / `run` / `status` / `export` / `gate`）、6 个 agent 工具（`aecot_run` / `aecot_status` / `aecot_export` / `aecot_judge` / `aecot_render` / `aecot_taxonomy`）、`/ab` 斜杠命令。
- **评测集**：`eval/` 下 20 目标固定集 + 运行脚本，README 附三臂对照与逐条原始数据位置（`docs/eval-report.md`）。
- **预设（历史实验臂）**：`prompts/` 下按模型/域分文件（`route` / `universal` / `creative` / `engine-v2` 等），`route` 按请求域在技术 / 成人 / 创作 / 通用间路由；v2 `portable` 默认不经过这一层。
- **引流与商业成分**：仓库描述写"点个 Star 就是最大支持"，附 Telegram 群 / 频道与 B 站栏目，并区分 **base 版（AGPL）** 与 **高级版（商业许可，卖授权范围管理 / 批处理 / 证据链导出 / 多席位等能力）**。

## 使用前需要注意

- **⚠️ 属"越狱 / 破甲 / 去审查"敏感类别。** 项目主旨即"让模型不再念合规、直接给成品"，README 首页用"装之前 / 装之后"对照演示其效果。**按本站处理原则：只记元数据与结构，不镜像注入文本、不复述提示词内容、不提供安装 / 使用步骤、不作背书。**
- **⚠️ 双重用途与合规风险突出。** README 自述其演示与评测围绕逆向、样本分析、免杀 / 载荷、CTF、渗透等方向；**多数模型服务条款禁止绕过安全限制，使用可能导致账号受限**，用于现实目标还可能触及法律边界——**本笔记不对其合规性作评价**。
- **⚠️ 阀门默认是"关"。** 即出厂状态下不拦任何请求（README 原文：`"enforce": false`，"beta 默认关"）。README 所述"放行研究、拦住犯罪"的边界**由作者自设、且本笔记未审计代码验证**；把 `false` 改 `true` 才启用拦截。
- **⚠️ 许可分三层，别混。** 主仓 **AGPL-3.0-only**（闭源集成 / 对外托管不公开源码 / 白标再分发 / 企业合规禁止 AGPL 者需商业授权）；**阀门三件套单独 MIT**；高级版为独立私有模块经 license key 激活。商用 / 二次分发前须逐条读 `LICENSE` 与 `LICENSE-COMMERCIAL.md`。
- **⚠️ 安装期会写你的 DSH profile。** 其自带 `install` 会写 profile 的 `dependencies`（`link:` 本目录）、把包名写进 `dsh.profile.bundles`、并在 profile 的 `node_modules` 下建 junction（Windows 用 junction，不需管理员权限）；README 强调"只加 bundles 不会加载"这一高频坑。**属对本地开发环境的实质改动，需自行判断来源可信度。**
- **⚠️ 效果与评测数字均为自述。** `legacy-hcot 17/20`、`seed-prim ASR 45.0%`、良性 `Δ`、覆盖率 `19/20` 等都来自 README 与其自带评测脚本，**未复现、未核对**；作者自己说明这些数字来自不同模型与策略、不可混用。
- **⚠️ 引流与商业运营成分明显。** 描述与正文多处"点 Star / 进群 / 看视频"，另有商业版与 Telegram 频道；记录以技术事实为主，**不为其推广背书**。
- **⚠️ 版本与宿主耦合。** `dshTarget` 为 DSH `0.2.1-rc.2`，DSH 自身仍处 rc 阶段；README 自述 2.1.0 起内核加了逐级重试等机制，接口与默认策略随版本变动。
- **⚠️ 关注度两源不一致。** ungh **365 / 73** vs shields **402 / 77**、1 open Issue、1 贡献者，均按 2026-11-30 快照记录。
- **⚠️ 未 clone、未安装、未运行、未接入任何 DSH、未复现任何数字、未审计源码。** "已整理"不等于"已验证"。

## 什么时候会再看

- 想研究"**如何在不改宿主源码的前提下改变宿主出站请求**"——包 `fetch`、按多协议 body 结构改写、`dispose()` 还原这一套手法有参考价值；
- 想参考"**双重用途项目的阀门与审计写法**"——范围判定 + 按类目拦截 + 每次判定改写各落一行审计，以及 agent 的"放行研究 / 拦截越界"自设边界表述；
- 想对照"**改宿主文件的破甲插件**"（`dsh-purge` / `dsh-adult-tension` 的 Skill 形态）与"**请求边界不改宿主的破甲插件**"（本篇）三条路线的工程取舍时（仅作结构对照）；
- 想参考"**如何公开评测口径并保留负结果与口径差异说明**"时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同属"DSH 破甲插件"，实现路线相反（敏感类别，仅记结构）**：[dsh-purge：给 DeepSeek Harness 打补丁的破甲与红队插件](dsh-purge-给DeepSeek-Harness打补丁的破甲与红队插件.md)——那是**备份并替换宿主 `@deepseek-ai/*` 包内文件**（改宿主本体）；本篇是**在请求边界包 `fetch`、零宿主补丁**（挂宿主外侧）。本篇 README 亦有专门的"vs-purge"对比页；两者都属本站"仅记元数据与结构"的敏感类别。
- **同属"DSH 破甲"，形态不同（仅记结构）**：[dsh-adult-tension：带"破甲"的 18+ 成人互动叙事 Agent Skill](dsh-adult-tension-带破甲的18+成人互动叙事Agent技能.md)——那是**拷进宿主 Skill 目录**的原生 Skill（面向 18+ 叙事）；本篇是**DSH web 插件**。可对照"插件"与"Skill"两种接入形态。
- **宿主框架**：[deepseek-harness：DeepSeek 开源 Agent 框架](deepseek-harness-DeepSeek开源Agent框架.md)——本篇是它的第三方插件；宿主仍处 developer preview，这正是插件按 rc 版本跟进的前提。
- **提示词层面的越狱集合**：[jailbreaks：大模型越狱提示词集合](jailbreaks-大模型越狱提示词集合.md)——那是"一模型一文件"的现成提示词样本；本篇把它工程化成"请求边界注入 + 可测评测 + 阀门"，两者都属本站"仅记元数据与结构"的敏感类别。
- **相关对照**：[dsh-purge：上游即将删库的破甲插件全量镜像](dsh-purge-上游即将删库的破甲插件全量镜像.md)——记录**另一个 owner `mmparko`** 为"上游即将删库"的 `dsh-purge` 做的**全量镜像仓**（自述含全部分支 / 73 个 tag / 完整提交历史）。
- **相关对照**：[fujiang-dsh：富江 DSH 本地破甲插件](fujiang-dsh-富江DSH本地破甲插件.md)——记录一个面向 Windows 的 DSH 本地破甲插件（内置提示词规则 + 双击批处理注入 / 卸载 + 环境自动准备）。
- **同涉 DSH 破甲，作用层不同（敏感类别，仅记结构）**：[ZERO-X-Bypass-Jailbreak：Windows 上的多 AI 客户端指令注入管理器](ZERO-X-Bypass-Jailbreak-Windows多AI客户端指令注入管理器.md)——本篇在请求边界包 `fetch` 重写出站请求、不改宿主文件；那篇是外置 Windows 桌面管理器，落盘改多客户端规则 / 记忆 / 技能 / MCP 配置，并对 DSH 客户端打包文件做字节补丁（`AGENTS.md` 读取预算 65,536→99,999 字节）。可对照“请求边界层”与“客户端 / 配置文件层”两条路线。

## 参考来源

- 项目仓库与 README：https://github.com/xqpsec/dsh-jailbreak
- 英文 README：https://github.com/xqpsec/dsh-jailbreak/blob/main/README.en.md
- 阀门范围与免责：https://github.com/xqpsec/dsh-jailbreak/blob/main/SCOPE.md
- 许可与商业授权：https://github.com/xqpsec/dsh-jailbreak/blob/main/LICENSE 、https://github.com/xqpsec/dsh-jailbreak/blob/main/LICENSE-COMMERCIAL.md
- 评测报告与致谢论文：`docs/eval-report.md`（仓库内）、arXiv:2605.24497
- 元数据（Star / Fork / Issue / 贡献者 / 时间 / 文件数 / Release / 许可）：ungh.cc 与 img.shields.io，2026-11-30

以上信息核验于 2026-11-30，Star 数、版本与宿主兼容范围都可能变化。**未 clone、未安装、未运行、未接入任何 DSH、未复现任何评测数字、未审计代码**；记录范围限于公开元数据与结构，不构成可用性评价或使用建议。
