# linger：把 Claude 级大脑本地跑在消费级 PC 上的开源个人 Agent

> 一句话值得记住的取舍：**Linger 是一个"完全跑在你 PC 上"的开源个人 Agent**——用自研 MoE 推理引擎 **PolyStrata** 把 **125B 的 Qwen3.8-Flash-Next 塞进一张 12 GB 显卡（配 64 GB 内存）**，并在此之上叠一套"**个人助理**"能力：**夜间把你邮箱 / 日历 / Slack / 会议归档成可检索的"个人 wiki"（自称 LoCoMo 记忆基准 95%）**、一个会**主动开口**的"Another Me"（每晚"Dreaming"重写自己的判断规则、无重训）、以及**桌面 / 浏览器操作**与**语音**。它同时是一份 **TS + Go 的全栈 monorepo**（桌面端 + 服务端 + 本地运行时 + 大量 OpenAPI 契约），**⚠️ 但许可不是标准开源许可**（见"使用前需要注意"①）。

- 状态：草稿
- 最近核验：2026-11-30（阅读 `main` 分支 `README.md`（302 行）、`LICENSE`、文件清单（5,924 项）、Release 列表（14 条）与 ungh / shields 元数据；**未 clone、未安装桌面端、未跑 Docker Compose、未下载任何本地模型、未启动任何 Agent、未复现任何性能 / 记忆数字**）
- 适用范围：想在**消费级 Mac / PC（含 12 GB 级显卡）上本地运行个人 Agent**的人；想参考"**模型-宿主协同设计（model–harness co-design）**"如何把大模型落到小显存的人；想研究"**主动型个人 Agent**（记忆 + 主动 + 桌面 / 浏览器操作）"产品形态与**"开源 + 商业双轨"许可写法**的人。**不适用于**想直接用云 API / 不想把邮箱日历授权给本地程序、或需要成熟稳定产品的场景。

## 核心结论

**事实：它是什么（README 自述）。** 仓库描述与 README 首句一致：**"Linger is an open-source personal agent with a Claude-class brain running locally on your PC."**，并自陈目标——"**we aim to break Big Tech's grip on AI by bringing powerful local AI to everyday computers through efficient model–harness co-design, so everyone can run their own**"。README 给出三条卖点：（1）**A Claude-class brain, running locally**——"A 125B model on a 12 GB GPU, on everyday Macs and PCs"；（2）**The Grok Bot experience on your PC**——本地推理**零 token 费用**；（3）**A loyal AI sidekick**——记住重要的事、**主动把事办掉**、**数据留在你的设备上**。

**事实：本地大脑靠 MoE 专家分层放置实现。** 这是全篇的技术核心，来自 README 与图示：自研推理引擎 **PolyStrata**（构建在 **Strata** 之上，`Niko1221/Strata`）**把模型用得最频繁的专家留在 GPU、偶尔用的放 64 GB 内存、极少用的放 SSD**；每个 token 由 router 选几个专家并"顺线送到它们所在处"；**内存里被反复选中的专家会上移到 GPU、SSD 上的被选中则读入内存**。README 称 **125B 的 Qwen3.8-Flash-Next（2-bit 文件 39 GB）在 12 GB 的 RTX 3060 上跑出 45.5 tokens/s**，并给出一张"**七个 MoE 模型在 8 / 12 / 32 GB 显卡上的写入速度**"表（如 Qwen3.8-Flash-Next：12 GB→45.5、32 GB→179；LFM2.5-24B-A2B：8 GB→70–73、32 GB→480–485）。

**事实：它不止是"跑模型"，还是一整套个人助理。** README 列出若干功能面：
- **Model Autopilot**：一条命令**探测硬件 → 推荐最聪明的模型 → 安装 → 校验**（"只有真正回答了一个问题才计入已安装"）；自述实验室用**49 个模型 × 两套引擎 × 1-bit~8-bit 量化 × 64K~256K 上下文**做架构搜索，并按**自家 "SimplexAI 评分"**给出各机型"相当于哪个云模型"的对照（如 RTX 12 GB→"≈ Claude Sonnet 4.6"）。
- **Wiki 与记忆**：另一个"我"每晚回读你的收件箱，把邮件 / 聊天 / 会议**归档成 wiki 页**（一个实体一页、构成图），所有 Agent 都能检索；自称 **LoCoMo 记忆基准 95%**（图示与 Zep 94.7% / Mem0 92.5% / Letta 74% 等并列）。
- **主动的 "Another Me"**：盯住收件箱 / 日历 / Slack，**该提醒才开口**；且**不重训**——每晚 **"Dreaming"** 回看它自己发出去的消息"落地如何"、**改写它据以判断的规则**（隐式强化："同一类被劝退两次就成规则"；也可直接说一句"这类以后立刻告诉我"即成一规则）。
- **更多**：**桌面与浏览器**（用你已登录的 Chrome 操作应用）、**Agent 团队**（需要多个 Agent 时由 Another Me 生成一份 `team.md` 让所有 Agent 遵守）、**任务委派**（长任务丢给后台副本、聊天不被打断）、**模型调度**（一个本地模型被所有 Agent / 审批 / 后台任务共享，你等的事优先）、**Bring your own runtime**（Claude Code / Codex / Pi，跑在本地模型或你已有的订阅上）、**语音**（实时转写会议、追问、把后续交给 Another Me）。

**事实：它是一份规模不小的全栈单仓（TS + Go）。** 文件清单实测 **5,924 项**（ungh，下界）、**267 个 `.md`**。主目录：`apps/`（5,188 项，含 `teamhub/` 1,649、`web/` 1,591、`node-services/` 761、`computer/` 696、`teamhub-cli/` 163、`desktop/` 144、`voice-runtime/` 68、`linger-installer/` 58）、`packages/`（189，含 `local-installation/` 126、`document-model/` 27）、`skills/`（175，`builtin/` 172，用 Go `embed.go` 内嵌）、`contracts/`（133，`openapi/` 85 + `generated/` 22 + `tests/` 15 + `codegen/` 5）、`.agents/skills/` 18、`third_party/licenses/` 14、`docs/` 14 篇。技术栈为 **pnpm workspace + TypeScript**（shields `languages/top` 显示 **TypeScript 54.9%**），并含 **Go**（`skills/`、`contracts/generated/go/`、`.golangci.yml`）、`docker-compose.yml`、Vitest、ESLint。`contracts/openapi/components/` 下的一长串组件名（`agent-*`、`room-*`、`team-md`、`personal-wiki`、`user-memory`、`voice-media`、`web-search`…）勾勒出它庞大的内部 API 面。

**事实：两种安装方式，桌面端自述 Beta。** README 给两条路：（**1**）**桌面端（Beta）**——**macOS 14+ Apple silicon / Windows x64 / Linux x64（glibc 2.35+）**，**无 Intel Mac 包**；Windows 安装包**未签名**、会有 SmartScreen 警告。（**2**）**Docker Compose**——需 Docker + Compose 与**至少 5 GiB 内存**给其虚拟机；文档给的建主账号示例为 `owner@linger.local` / 测试密码 `test1234`（明确要求先改）；**模型与 Agent 跑在你连接的那台电脑上**，由引导安装脚本 `scripts/install/install.sh`（或 `.ps1`）检查硬件、装并校验本地模型、把 `linger-computer` 接到你的 Linger 服务端。

**判断：它是"本地个人 Agent"这一赛道里把'模型-宿主协同设计'讲得最直白的一份。** 它的关键不是单个模型，而是**把"哪层放在哪块硬件"当作一等设计**（GPU / RAM / SSD 三级 + 专家迁移），再在上面接记忆、主动性、桌面 / 浏览器与语音。**判断：把它当"本地 Agent 的形态参考 + 技术路线参考"，而不是可立即依赖的产品**——它**极新**（2026-11-10 创建，核验时约 20 天）、桌面端自述 Beta、**所有性能与能力数字均为自述**（见"使用前需要注意"③）。**我没有 clone、没有安装、没有下载任何模型、没有运行任何组件**，**对"能否复现 45.5 tok/s""LoCoMo 95% 是否成立""主动性是否好用"一律不下结论**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [simplexai-labs/linger](https://github.com/simplexai-labs/linger) |
| 描述（ungh） | Linger is An Open-Source Personal Agent That Runs Fully on Your PC. We aim to break Big Tech's grip on AI by bringing powerful local AI to everyday computers through efficient model–harness co-design, so everyone can run their own. |
| 归属 | 组织 `simplexai-labs`；`LICENSE` 声明**生产者 / 版权方为 `SIMPLEX AI TECHNOLOGIES PTE. LTD.`**；README 联系邮箱 `tonyzhang@simplexai.com`，另有 Discord / X / YouTube / Reddit 官方号 |
| 许可证 | **"Linger Open Source License"**——**基于 Apache 2.0 并附加条件**（**非标准 OSI 开源许可**）：① 可商用，但**对第三方提供 Linger 的托管 / 管理服务**或**移除 / 修改前端（`apps/web/`）LOGO 与版权信息**须获商业授权；② 贡献者条款允许生产者调整协议并商用其贡献。shields `license` 显示 **"not identifiable by github"**。第三方代码与素材另按 `NOTICE` 所列各自许可 |
| 主语言 | shields `languages/top` 显示 **TypeScript 54.9%**（`label` 即语言名）；另有 **Go**（`skills/`、`contracts/generated/go/`、`.golangci.yml`）；前端 Next 系 / 桌面端 + pnpm workspace |
| 关注度 | **5,384 Star / 498 Fork / 23 关注**（ungh，2026-11-30）；shields 同期 **5.4k Star / 503 Fork**、**40 open Issue、26 贡献者**（两源 Star 取整一致、Fork 略异：498 vs 503） |
| 创建 / 最近推送 | **2026-11-10 创建**；`pushedAt` **2026-11-29**、`updatedAt` 2026-11-29；shields `last-commit` 为 "today"、`created-at` 为 "november"（**更新极频繁、项目极新**） |
| 默认分支 | **`main`** |
| Release | **14 个**（ungh 上限约 30，14 < 30 即全集）：桌面端 `desktop-v0.1.0`～`desktop-v0.1.12` 系列 + `native-deps`（构建输入）；含预发布 `desktop-v0.1.12-intel.1`（Beta）、`desktop-v0.1.12-mobile.3`（Beta）与 `native-deps`，最新稳定为 `desktop-v0.1.11`（Beta）；资产含 `SHA256SUMS.txt` |
| 文件数 | **5,924**（ungh 清单；**下界**），其中 **267 个 `.md`**；`apps/` 5,188、`packages/` 189、`skills/` 175、`contracts/` 133、`scripts/` 116、`assets/` 33、`docs/` 14 |
| 内容形态 | 本地个人 Agent 全栈 monorepo：**桌面端（Beta）+ 服务端 teamhub + 本地运行时 computer / node-services / voice-runtime + OpenAPI 契约 + Go 内嵌 skills**；Docker Compose 自托管；文档站 docs.heylinger.com |
| 上游依赖 | `PolyStrata`（自研 MoE 引擎）、`Strata`（推理引擎基座）、`BlockNote`/`Yjs`/`Hocuspocus`（协同文档）、`Hindsight`（记忆抽取与检索）、**`Cua`**（桌面应用操作）、`LiveKit`（语音）、`River`（后台任务） |

## 功能与形态

- **本地大脑（性能面）**：PolyStrata 按"使用频度"把 MoE 专家放在 **GPU / RAM / SSD** 三级并支持迁移；README 给出 7 个模型 × 8/12/32 GB 三档显卡的 tok/s 表（ts/s 数字全部为自述）。完整结果引向 PolyStrata 仓库。
- **Model Autopilot（选型面）**：探测硬件 → 只保留"能放下且 ≥64K 上下文"的候选 → 按"SimplexAI 评分"选最聪明、再选最快 → 安装 → 用真实提问校验。
- **记忆 / 个人 wiki**：夜间（00:00）把邮箱、日历、Slack、会议、文件、Agent 会话**逐节改写**进"实体一页"的 wiki 图（每一处编辑都对照被替换的页面校验），所有 Agent 可检索。
- **主动 "Another Me"**：按事件逐条决策（该等就等、该说就说、静默时段 22:00–08:00 不打扰），每晚 "Dreaming" 依据"消息落地情况"**重写规则**（无重训）。
- **桌面 / 浏览器 / 团队 / 委派 / 调度 / 语音**：在你自己已登录的 Chrome 里操作；一份 `team.md` 统一多 Agent；长任务后台化；单模型被多 Agent 共享调度；实时转写会议并派活。
- **仓库形态**：`apps/`（`teamhub` 服务端 / `web` 前端 / `node-services` / `computer` / `teamhub-cli` / `desktop` / `voice-runtime` / `linger-installer`）、`packages/`（`local-installation` / `document-*` / `service-kit` / `knowledge-format`）、`skills/builtin`（Go 内嵌技能）、`contracts/`（`openapi` 85 + 生成物 22 + 契约测试 15）、`docs/` 14 篇（含 `architecture.md`、`local-inference.md`、`wiki-and-memory.md`、`proactive.md`、`team-md.md`、`self-hosting.md` 等）。

## 使用前需要注意

- **⚠️ 许可证不是标准开源许可。** 它叫 **"Linger Open Source License"**，**基于 Apache 2.0 但加了条件**：**对第三方提供 Linger 的托管 / 管理服务**（无论共用一份部署还是各用一份）**须获生产者书面商业授权**；使用其前端时**不得移除 / 修改** `apps/web/`（或 Compose 里的 `web` 镜像）**内的 LOGO 与版权信息**；贡献者条款允许生产者**随时收紧或放宽协议并商用贡献代码**。shields 显示 "not identifiable by github"。**商用、二次分发或做托管服务前，请逐条读 `LICENSE`**，不要按宽松许可对待。
- **⚠️ 项目极新、迭代极快。** **2026-11-10 创建**、核验时约 **20 天**，却已有 5.4k Star / 26 贡献者 / 40 open Issue / 14 Release，`pushedAt` 就在核验前一天；**桌面端自述 Beta、可能有安装 / 更新的"毛边"**。**无长期稳定性证据、无第三方独立验证**，引用其结论时须注明核验日期与 commit。
- **⚠️ 所有性能与能力数字均为厂商 / README 自述、本笔记未复现。** 包括 **45.5 tok/s（RTX 3060 12 GB 跑 125B）**、各机型 tok/s 表、**LoCoMo 95%**、**"SimplexAI 评分"**、以及"**各机型 ≈ 哪个云模型**"的对照（RTX 12 GB ≈ Claude Sonnet 4.6 等）。评分体系、测试条件与口径都由同一方定义，**宜当营销口径而非中立基准**；README 引向 `docs.heylinger.com/hardware/benchmarks` 作"完整基准与测试条件"。
- **⚠️ 强隐私 / 强权限面（本地化≠零风险）。** 它的核心功能要求你**把 Gmail / Outlook / Slack / 日历 / 文件 / 会议**授权给它，并归档成"个人 wiki"；**桌面代理在你已登录的 Chrome 里点击输入**、**会用你的账号发邮件（声称发信前会等审批）**。数据"留在本机"是它的卖点，但**前提是你要交出这些权限**；建议**先在隔离账号 / 测试环境评估**连接器、审批与静默时段是否真的可控。
- **⚠️ 硬件与内存门槛不低。** **12 GB 显卡跑 125B 还需配 64 GB 内存**；更小的机型按它的对照表**改选量化模型**；**Docker Compose 路径需给 VM ≥5 GiB**；首次运行要**下载本地模型与运行时**（耗时 / 占盘）。
- **⚠️ 安装面有具体坑。** 桌面端仅 **macOS 14+ Apple silicon / Windows x64 / Linux x64（glibc 2.35+）**，**无 Intel Mac 包**（README 建议改走 Compose）；**Windows 安装包未签名**会有 SmartScreen 警告；Docker 文档示例建的 owner 账号是 `owner@linger.local` + 测试密码 `test1234`，**必须在他人接入前改掉**。
- **⚠️ "Bring your own runtime" 接入的是第三方产品。** 可把 **Claude Code / Codex / Pi** 当运行时，跑在本地模型或**你已有的订阅**上——这些各自受其**自身闭源 / 订阅条款**约束，与本项目的许可无关。
- **⚠️ `Cua` 等上游依赖有各自的许可与风险。** 桌面 / 浏览器操作能力构建在第三方 `Cua` 等之上；`NOTICE` 与 `third_party/licenses/`（14 项）列明所改写的第三方组件及其适用许可，**用前逐项核对**。
- **⚠️ 本笔记的核实边界：** 仅阅读 `main` 分支 `README.md`（302 行）、`LICENSE`、文件清单（5,924 项，**下界**）、14 条 Release 与 ungh / shields 元数据；**未 clone、未安装、未部署、未下载模型、未运行、未复现任何数字**；README 中的徽章与仓库内相对链接已改写为纯文本或 https 绝对链接。

## 什么时候会再看

- 想在**消费级 PC / Mac 上本地跑大模型的个人 Agent**、尤其想理解"**MoE 专家在 GPU / 内存 / SSD 间分层与迁移**"这条路时。
- 想参考"**模型-宿主协同设计（model–harness co-design）**"如何把 **125B 落到 12 GB 显卡**（含探测 → 推荐 → 安装 → 校验的自动选型流程）时。
- 想研究"**主动型个人 Agent**"的产品形态（**夜间归档个人 wiki 记忆 + 每晚重写判断规则 + `team.md` 多 Agent 协作 + 桌面 / 浏览器操作**）时。
- 想对照"**本地桌面 AI 助手**"（产品层）与"**本地 / 分层推理引擎**"（引擎层）两条线时（见下"相关笔记"）。
- 想借鉴"**如何用改造版 Apache 2.0 做'开源 + 商业双轨'**"的许可写法（托管服务授权 + 前端 LOGO 保护 + 贡献者条款）时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同属"在本地把模型跑起来"，层级不同**：[hob：在自己电脑上本地跑开源模型的桌面 AI 助手](hob-在自己电脑上本地跑开源模型的桌面AI助手.md)——那是面向终端用户的**本地模型桌面助手**（自动选模型、免账号）；本篇是**把"本地大脑 + 记忆 + 主动 + 桌面操作"叠成整套个人 Agent** 的产品。可对照"**本地模型助手**"与"**本地个人 Agent**"两层的差别。
- **同属"在普通硬件上把大模型跑起来"，都靠专家 / 层的外置换显存**：[colibri：在普通硬件上跑分层 MoE 推理的 C 引擎](colibri-在普通硬件上跑分层MoE推理的C引擎.md)——那是**精简 C 引擎**（分层放置 + 流式读盘，可暴露 OpenAI 兼容服务）；本篇的 **PolyStrata** 走**同样的"热专家上卡、冷专家放内存 / SSD"**思路，但目标是支撑一整套个人 Agent。可对照"**裸引擎**"与"**引擎 + 产品**"。
- **相关对照**：[FreeToken：把数据中心级 MoE 推理搬到桌面硬件的边缘服务栈](FreeToken-在桌面上跑数据中心级模型服务的推理栈.md)——一句话记住它的取舍：FreeToken 是一个**边缘原生的 MoE 推理引擎**，把 GPU、CPU、主机内存与互联当成一块"可弹性伸缩的统一推理平台"，宣称能在游戏 PC 上跑 **290B+ 的前沿 MoE 模型*…。

## 参考来源

- 仓库主页与 `README.md`（302 行；核验日期 2026-11-30）：https://github.com/simplexai-labs/linger
- 许可全文（Linger Open Source License，基于 Apache 2.0 + 附加条件）：https://github.com/simplexai-labs/linger/blob/main/LICENSE
- 文档站：https://docs.heylinger.com/；基准说明：https://docs.heylinger.com/hardware/benchmarks
- 仓库内文档（清单）：`docs/architecture.md`、`docs/local-inference.md`、`docs/wiki-and-memory.md`、`docs/proactive.md`、`docs/team-md.md`、`docs/desktop-and-browser.md`、`docs/task-delegation.md`、`docs/model-scheduling.md`、`docs/voice.md`、`docs/self-hosting.md` 等 14 篇
- 上游依赖：PolyStrata（https://github.com/simplexai-labs/PolyStrata）、Strata（https://github.com/Niko1221/Strata）、Cua（https://github.com/trycua/cua）、LiveKit（https://github.com/livekit/livekit）
- 元数据与徽章：ungh（<https://ungh.cc/repos/simplexai-labs/linger>）与 shields.io，核验于 2026-11-30

以上信息核验于 2026-11-30（仅阅读仓库 `main` 分支 `README.md`（302 行）、`LICENSE`、文件清单（5,924 项，ungh 下界）、14 条 Release 与 ungh / shields 元数据；**未 clone、未安装桌面端、未跑 Docker Compose、未下载任何本地模型、未启动任何 Agent、未复现任何性能 / 记忆数字、未审计源码**）。
