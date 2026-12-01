# openmotion：把参考视频复刻成可编辑动效的开源 AI 视频工作室

> 一句话值得记住的取舍：**OpenMotion 想做"Claude Motion 与 CapCut 的开源替代"**——上传 / 粘贴一段参考视频，让 **本地 Agent** 拆解镜头、用 **HTML 重建画面与转场**、再补齐缺失素材，最后在 **Studio** 里调节奏并导出 MP4；它**首次把"@Motion.md"（用 Markdown 记录镜头顺序、时长、转场）当成可随工程分享的开放描述**，并声称支持 **22 个本地 Agent、300+ 份 Motion.md 指南**。**Apache-2.0、BYOA（自带 Agent）+ BYOK（自带密钥）**，但"复刻参考片"本身有**品牌 / 版权**边界。

- 状态：草稿
- 最近核验：2026-11-30（阅读 `main` 分支 `README.zh-CN.md`（约 200+ 行）、`package.json`、`LICENSE`、文件清单（14,777 项，**下界**）与 ungh / shields 元数据；**未 clone、未构建、未运行、未导出任何视频**）
- 适用范围：想让**编码 Agent 直接产出可编辑动效视频**的人；想研究"**agent-first 视频工作台**"的产品与工程架构（Studio 前端 + 后端 + MCP + 队列）的人；想了解"**用 Markdown 描述动效工程**"这一开放格式取向的人。

## 核心结论

**事实：它是什么、想替代谁。** (`nexu-io/openmotion`) README 自述"**由 AI Agent 驱动的全栈视频创作工作台**，也是 **Claude Motion 与 CapCut 的开源替代方案**"：上传参考视频或粘贴社交平台视频链接，就能**用自己的品牌视觉规范和文案复刻原片**。四条主线：**① 全栈视频复刻**（Agent 拆解参考片 → 用 HTML 重建镜头与转场 → 生成缺失素材 → Studio 调节奏 → 导出 MP4）；**② BYOA + BYOK**（开源免费，直接在常用本地 Agent 里复刻、每层可用自己的 API Key）；**③ 定义 `Motion.md`**（用 Markdown 记录镜头顺序 / 时长 / 转场，拆解结果可随工程分享）；**④ 多模态生成**（README 举例 GPT Image 2.6 出画面、Seedance 2.5 补镜头、Suno 配乐、Eleven v4 旁白——**均为自述、未验证**）。

**事实：接入方式以"云端 MCP"为默认，源码自托管为备选。** README 把"在 Agent 中接入"写成**首选路径**：通过 **Streamable HTTP MCP + OAuth 2.1** 连接 OpenMotion 云端（无需本地运行时），并给出一句"把 `docs/install.md` 发给你的 Agent"的安装指令；另有 **ChatGPT 插件市场**一键安装入口。仓库同时提供源码路径（`git clone` → `npm ci` → `npm run build:studio` → `npm start`）与自托管部署（`deploy/` 下有 Dockerfile、docker-compose 与一整套 k8s 清单）。

**事实：工程上是"Studio 前端 + 后端 + 队列 + MCP"的 monorepo。** `package.json` 依赖显示：**TS + Node**（`engines` 要求 `node >=22.18.0`）、`hono`（HTTP）、`drizzle-orm` + `pg`（Postgres）、`ioredis` + `bullmq`（队列）、`@modelcontextprotocol/server`（MCP）、`@hyperframes/*`（动效 / 渲染内核，版本锁定 `0.9.7`）、`puppeteer-core` + `sharp` + `gsap` + `mediabunny` / `pptxgenjs`。文件清单的顶层目录分布印证形态：`library/`（9,038，素材 / 库）、`studio/`（3,264，前端编辑器）、`web/`（610）、`docs/`（352）、`packages/`（311）、`templates/`（223）、`skills/`（88）、`template-library/`（84）、`mcp-ui/`（27）、`gateway/`、`deploy/`、`workers/`、`.agents/`、`.codex-plugin/`。**约 293 个文件命中 `Motion.md` / guides 相关命名**，与"300+ Motion.md 指南"的自述吻合。

**事实：Agent 集成面很宽。** 仓库内可见 `.agents/skills/`（含 `add-byok-provider` / `desktop-client-dev` / `odui-*` 等 SKILL.md）、`.codex-plugin/`、`.mcp.json`、`AGENTS.md`、`CLAUDE.md` 与 `.github/workflows/dsh-integration.yml`；README 列出 **22 个本地 Agent**（WorkBuddy、Codex CLI、Claude Code、OpenCode、Hermes、Antigravity、Gemini CLI、Grok Build、Kimi CLI、Cursor Agent、Qwen Code、Qoder CLI、GitHub Copilot、Pi、Kiro CLI、Kilo、Mistral Vibe、DeepSeek TUI、Reasonix、Aider、Devin、Trae CLI）与 **300+ Motion.md 指南**。**`nexu-io` 组织、官网品牌为 "OpenDesign"（`open-design.ai`）**。

**判断：它把"视频复刻"当一等公民，这正是它最需要打问号的地方。** 产品口号是"**复刻参考片 / clone 一个视频**"——技术上很吸引人（把竞品 / 爆款广告片拆成可编辑工程再换自家品牌），但**"复刻"与"抄袭 / 侵权"之间的边界取决于素材来源、是否直接搬运他人画面 / 音乐 / 出镜**。README 另有一份 `README.REVERSE-ENGINEERING.md`，进一步说明其工作方式带**逆向解构**色彩。**判断：把它当"高效的动效工程脚手架"用没问题，但对"直接复刻他人成品发布"要保持克制，自行判断素材授权。**

**判断：它和同库几篇"给 Agent 加视频能力"的项目不是同一层。** 多数同类是**一份 Skill / 技能包**（把流程指令交给 Agent），OpenMotion 是**带 Studio 前端、后端、队列、MCP 与素材库的完整工作台**（`library/` 就有 9,038 个文件）。它更像"**平台**"，代价是**体量重、依赖多、部署面广**（Postgres / Redis / S3 兼容存储 / OAuth / k8s 一应俱全）。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [nexu-io/openmotion](https://github.com/nexu-io/openmotion) |
| 描述（ungh） | The open-source Claude Motion & CapCut alternative. Turn a reference video into editable motion graphics with your brand kit. Export MP4s for YouTube / Shorts / Reels / TikTok. A full-stack agentic video studio with 300+ Motion.md guides and support for 22 agents, including Claude Code, Codex, DSH, and WorkBuddy. |
| 归属 | **`nexu-io` 组织**；官网 / 品牌为 **OpenDesign（`open-design.ai`）** |
| 许可证 | **Apache-2.0**（`LICENSE`，Apache License 2.0；未在 README 见到附加条款） |
| 主语言 | shields `languages/top` 显示 **TypeScript**（`name` 即语言名） |
| 关注度 | ungh **17,569 Star / 1,760 Fork / 54 关注**（2026-11-30）；shields 同期 **18k Star / 1.8k Fork**、**41 贡献者、50 open Issue**（两源取整一致、数值略异） |
| 创建 / 最近推送 | **2026-05-11 创建**；`pushedAt` **2026-11-30**、`updatedAt` 2026-11-30；shields `last-commit` "today"、`created-at` "may"（**更新非常频繁**） |
| 默认分支 | **`main`** |
| Release | **4 个**（ungh）：`v0.2.1`（2026-11-21）、`v0.2.0`（2026-11-20）、`v0.1.1`（2026-11-18）、`v0.1.0`（2026-11-17）——**版本号仍处 0.x 早期** |
| 文件数 | **14,777**（ungh 清单，**下界**；`library/` 9,038、`studio/` 3,264、`web/` 610；其中约 **1,864 个 `.md`**） |
| 运行要求 | `package.json` `engines` 为 **`node >=22.18.0`**；README 徽章标 **Node.js 22.18+**，但源码克隆段写 **Node.js 26.11.1**（**两处口径不一致**） |
| 依赖栈 | hono · drizzle-orm + pg · ioredis + bullmq · @modelcontextprotocol/server · @hyperframes/* 0.9.7 · puppeteer-core · sharp · gsap · react 19 + vite（前端） |
| 主要发布形态 | ① 云端 MCP（Streamable HTTP + OAuth 2.1，默认）② ChatGPT 插件市场 ③ 源码自托管 / `deploy/`（Docker + k8s）④ 旧版预构建 npm（已归档） |
| 在线入口 | 官网 <https://open-design.ai/zh/motion/> · 模板库 <https://open-design.ai/templates/> |

## 功能与形态

- **视频复刻主线**：参考视频 / 社交链接入 → Agent 拆镜头 → HTML 重建画面与转场 → 生成缺失素材 → Studio 调节奏 → 导出多平台 MP4（YouTube / Shorts / Reels / TikTok）。
- **Motion.md 开放描述**：用 Markdown 记录镜头顺序、时长与转场，使"参考片拆解"可随工程分享；仓库约有 293 个相关文件，README 称有 300+ 指南。
- **Studio（编辑器）**：`studio/`（3,264 文件）为 Vite + React 前端；README 展示"模板库 / 全部项目 / 导入项目（支持导入 HyperFrames 项目 ZIP）"等界面。
- **多模态生成**：README 举例画面（GPT Image）、补镜头（Seedance）、配乐（Suno）、旁白（Eleven）——**均依赖第三方模型，按 BYOK 自带密钥**。
- **Agent 集成**：`.agents/skills/` + `.codex-plugin/` + `.mcp.json` + `mcp-ui/` + `agents.md`/`CLAUDE.md`，并声称适配 22 个本地 Agent；含 `dsh-integration.yml` 等 CI。
- **自托管与部署**：`deploy/`（Dockerfile、`docker-compose.yml`、`k8s/` 一整套含 HPA / KEDA / Ingress / migrate-job）；依赖 Postgres、Redis 与 S3 兼容存储。

## 使用前需要注意

- **⚠️ "复刻参考片"有品牌 / 版权边界。** 产品核心是"clone 一段视频"，**素材来源、是否直接搬运他人画面 / 音乐 / 出镜、复刻后用于何处**都决定是否合规；README 另备 `README.REVERSE-ENGINEERING.md`，工作方式带**逆向解构**色彩。**本库不作授权判断，使用前自行确认素材与用途的合法性。**
- **⚠️ 默认走"云端 MCP + OAuth"，源码只是备选。** README 把"连接 OpenMotion 云端服务"列为推荐路径（**无需本地安装运行时**）——意味着**工程数据 / 素材可能经由第三方云端**；对数据敏感的场景应改用 `deploy/` 自托管，并核对云端的数据处理方式。
- **⚠️ 版本很新、迭代极快、仍处 0.x。** **2026-05-11 创建**，核验时仅约 6 个月；`pushedAt` 就在核验当天，4 个 Release 最新为 `v0.2.1`。**接口 / 格式 / 存储结构可能变动，无长期稳定性证据，亦未见第三方独立评测。**
- **⚠️ 体量重、依赖面广、部署门槛不低。** 14,777 文件的 monorepo；自托管需 **Postgres + Redis + S3 兼容存储 + OAuth**，k8s 清单一整套；源码克隆命令显式关闭 Git LFS（`filter.lfs.*`），说明**仓库含大体积媒体资源**。个人单机试用成本不低。
- **⚠️ 文档口径不一致。** 源码克隆段写 "Node.js 26.11.1"，而 `package.json` `engines` 与徽章为 **Node.js 22.18+**；以 `engines` 为准并自行核对实际所需版本。
- **⚠️ "300+ 指南 / 22 Agent / 各模型能力"均为项目自述。** 本笔记**未 clone、未构建、未运行、未导出任何视频、未接入任何 Agent**，**不为其实际效果背书**；另有"旧版 npm 安装已归档、可能落后于源码"的提示。
- **⚠️ 未审计源码与依赖供应链。** `@hyperframes/*`、`puppeteer-core`、第三方模型服务等各有许可与条款；BYOK 会把**你自己的 API Key** 交给这些服务，使用前按需评估。

## 什么时候会再看

- 想让**编码 Agent 直接产出可编辑的动效视频**、并希望产物"**是工程而不是一次性成片**"时。
- 想研究「**agent-first 视频工作台**」如何落地（**Studio 前端 + 后端 + 队列 + MCP + 素材库**的多层架构）时。
- 想了解「**用 Markdown（`Motion.md`）描述动效工程**」这一开放格式取向，并与其他项目的同类设计对照时（见下"相关笔记"）。
- 想评估「**BYOA + BYOK + 云端 MCP**」这类"开源客户端 + 托管服务"混合分发模式时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同为"给编码 Agent 加视频能力"，一个平台、一个技能**：[hypit：给 AI 编程智能体的克隆爆款视频工作流](hypit-给AI编程智能体的克隆爆款视频工作流.md)——那篇是**装给 Agent 的工作流 / 技能**（轻、以指令为主）；本篇是**带 Studio、后端、队列与素材库的完整工作台**。可对照"**技能**"与"**平台**"两种交付形态。
- **同为"让编码助手直接产出视频"，组织方式不同**：[OpenMontage：把 AI 编码助手变成视频制作工作室](OpenMontage-把AI编码助手变成视频制作工作室.md)——那是**从研究到成片的完整流水线**（11 条 pipeline、供应商打分、预算控制、强制审批门、**AGPL-3.0**）；本篇是**以"复刻参考片 + Studio 编辑"为中心的 agentic 工作台**（**Apache-2.0**）。可对照"**流水线自治**"与"**复刻 + 可视化编辑**"。
- **同属"把动效工程做成可分发格式"，开放格式的两种落点**：[adu-motion-video：阿杜的 AI 剪辑模板技能与 MotionGit 开放格式](adu-motion-video-阿杜的AI剪辑模板技能与MotionGit开放格式.md)——那篇的模板本体迁到站外 **MotionGit**（`.motion` 开放格式）；本篇把镜头拆解写成仓库内可分享的 **`Motion.md`**。可对照"**站外模板分发**"与"**仓库内 Markdown 描述**"两条路。
- **同属"agent-first 的视频制作"，中心不同**：[Timeline-Studio：浏览器里的本地优先 AI 视频剪辑器](Timeline-Studio-浏览器里的本地优先AI视频剪辑器.md)——那是**以可编辑时间线为中心、跑在浏览器里的剪辑器 + Agent Skill**；本篇是**以参考片复刻为中心的工作台 + MCP 云端服务**。可对照"**时间线为中心**"与"**复刻为中心**"。

## 参考来源

- 项目仓库与 README：<https://github.com/nexu-io/openmotion>（中文版 `README.zh-CN.md`）
- 依赖与技术栈：`package.json`（`main` 分支）
- 许可证：`LICENSE`（Apache License 2.0）
- 部署与接入：`deploy/README.md`、`docs/install.md`、`docs/project-archives.md`、`docs/repository-storage.md`
- 官网：<https://open-design.ai/zh/motion/> · 模板库：<https://open-design.ai/templates/>
- 元数据与徽章：ungh（<https://ungh.cc/repos/nexu-io/openmotion>）与 shields.io，核验于 2026-11-30

以上信息核验于 2026-11-30（仅阅读 `main` 分支 `README.zh-CN.md`、`package.json`、`LICENSE`、文件清单（14,777 项，**下界**）与 ungh / shields 元数据；**未 clone、未构建、未运行、未导出任何视频、未接入任何 Agent、未评审任何模板**）。
