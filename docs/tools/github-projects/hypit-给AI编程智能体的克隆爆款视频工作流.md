# hypit：给 AI 编程智能体的"克隆爆款视频"工作流

> 记录这个把"**视频制作变成给编码 Agent（Claude Code / Codex…）用的技能**"的项目（`npx skills add` 安装、`/hypit` 调用、用 SVML 源码描述视频并由 Agent 重编译出成品），也记下三个使用前要点：**自定义许可证（Apache-2.0 改版 + 附加条件，禁多租户 SaaS 与商业再分发）**、**模型服务费用自付（本体免费≠零成本）**、以及**"克隆他人视频"的版权 / 肖像 / 平台合规风险**。

- 状态：草稿
- 最近核验：2026-11-24（阅读 `main` 分支 `README.md`、`README.zh-CN.md`、根 `LICENSE`（"Hypit Open Source License" 全文 3,299 字节）、根 `package.json`、文件清单（1,723 项）与顶层结构、ungh.cc / shields.io 元数据、Release 列表；**未 clone、未 `pnpm install`、未安装 Skill、未接入任何模型服务、未生成任何视频**）
- 适用范围：**面向编码 Agent 的技能包（Skill）**（Claude Code、Codex 等）；运行需 **Node.js 22.15+ / pnpm 10.33**；生成视频需另接模型服务（自带 API 或本地模型）

## 核心结论

**项目自述（事实）**：描述为 `Clone any viral video with AI agents. Not just a script, the whole workflow: swap the face, the words, the B-roll, ship 100 variants in one command, and get your 100M views.` 一句话——**把"克隆/量产短视频"做成一套交给编码 Agent 执行的完整工作流**。

**五个最该记住的点：**

1. **它是"给 Agent 的技能"，不是独立 App**：安装即 `npx skills add hypit-ai/hypit -g`，在任意项目目录里用 `/hypit` 调用；由 Claude Code / Codex 等编码 Agent 来驱动。
2. **核心是"编排层 + SVML 源"**：README 强调"不只是脚本拆解，而是整条工作流"——**画面、字幕、B-roll、特效**都锚定到**词**（而非秒），产出可**重新运行、可编辑**的合成（composition）；含 `compiler` / `executor` / `kernel` / `runtime` 等包的 monorepo。
3. **一版工作流 → 上百变体**：复用已有合成与素材，只重生成变化的部分（换主持人、换文案、换语言、换画幅）；官方示例为 UGC、播客、街头采访等类型，并注明单条成本约 **$1.07–$1.15**。
4. **模型服务可选、可换**：生成模型**非必需**——工作流也可只编译字幕、动态图形与"代码渲染视觉"，不调用生成模型、不产生其服务费；要用模型时推荐其托管服务 **HypiHub**，也支持自备 API / 本地模型。
5. **许可证不是标准开源协议**：根 `LICENSE` 为 **"Hypit Open Source License"**（**修改版 Apache-2.0 + 附加条件**）：允许自用与组织内部（含商业）使用，但**未经书面授权不得经营多租户 / 托管 / SaaS 形态**、**不得商业再分发**，且**不得移除 CLI 与产物中的名称 / LOGO / 版权信息**；**产出内容归你**。

**我的判断（未经实测）**：它踩中了"**Agent 原生内容生产**"这条线——把视频生产抽象成 Agent 可读写的源码（SVML），再把生成模型当作可插拔后端，方向清晰、热度极高（31k★）。但三处要自己把关：**许可证的"多租户 / SaaS / 商业再分发"限制**对想产品化的团队是关键约束；**"本体免费"但模型调用与渲染仍会产生你自付的费用**；**"克隆爆款视频"本身涉及他人视频的画面 / 声音 / 肖像与平台规则**，合规责任在使用者。所有功能与描述**均照录 README，我未 clone、未安装、未运行、未生成任何视频**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [hypit-ai/hypit](https://github.com/hypit-ai/hypit) |
| 描述 | `Clone any viral video with AI agents. Not just a script, the whole workflow: swap the face, the words, the B-roll, ship 100 variants in one command, and get your 100M views.` |
| 官网 / 文档 | <https://hypit.ai>（含 `quickstart` / `guide/develop` 文档）；Discord / Telegram / X：`hypitai` |
| 许可证 | **Hypit Open Source License**（根 `LICENSE`，3,299 字节）= **修改版 Apache-2.0 + 附加条件**；`package.json` 标 `SEE LICENSE IN LICENSE` |
| 主语言 | **TypeScript**（shields.io `languages/top`，2026-11-24）；文件构成 1,723 项中 `.ts` 969、`.md` 251、`.json` 134、`.js` 56；含 `.svs`/`.svml`/`.svrun` 等自定义源文件 |
| 技术栈 | **Node.js 22.15+ / pnpm 10.33 / TypeScript 5.9**；pnpm monorepo（`packages/` = 1,177 文件，含 `cli` / `compiler` / `executor` / `kernel` / `project` / `runtime` / `source` / `workspace`）；渲染侧用**多个无头 Chromium 并发**（示例称 64 进程）；源格式 **SVML** |
| 关注度 | **31,147 Star / 3,685 Fork / 65 关注**（ungh.cc，2026-11-24）；shields 报 31k Star / 3.7k Fork |
| 开放 Issue / 贡献者 | **48 开放 Issue**、**23 贡献者**（shields.io，2026-11-24） |
| 维护状态 | **2026-07-29 创建**；`pushedAt` / `updatedAt` 2026-11-23（ungh）；`last-commit` 徽章 "november" |
| 默认分支 | `main` |
| 发行版 | **29 Release**（未达 ungh 30 条上限，视为较完整；最新 **`v0.3.3`**，2026-11-16；另有 `v0.3.2` 2026-11-11、`v0.3.1` 2026-10-09、`v0.3.0` 2026-10-08 …） |
| 体积 | **1,723 文件**（ungh 文件清单，属下界）；顶层含 `README.md` / `README.zh-CN.md` / `CONTRIBUTING.md` / `CONTRIBUTING.zh-CN.md` / `LICENSE` / `package.json` / `pnpm-workspace.yaml`，主体在 `packages/` 与 `examples/`（335 文件） |

## 使用前需要注意

- **⚠️ 许可证是"改版 Apache-2.0 + 附加条件"，不是标准宽松协议**：允许自用与组织内部商业使用，但**未经书面授权不得做多租户 / 托管 / SaaS**，**不得商业再分发**，且**不得移除 CLI 与产物中的名称 / LOGO / 版权信息**；若要产品化或对外提供服务，**先逐条确认**（详见根 `LICENSE`）。
- **⚠️ "免费"≠"零成本"**：README 自述本体免费（无席位费 / 无单次渲染费 / 无水印），但**生成与渲染依赖的模型服务按各自平台另行计费**（示例单条约 $1.07–$1.15）；额度随所接服务而定。
- **⚠️ "克隆爆款视频"的合规风险**：以他人视频为模板涉及**画面 / 声音 / 肖像 / 音乐与平台规则**，**产出与使用的合规责任在使用者**；本篇不涉及任何具体克隆操作步骤，仅记项目定位与结构。
- **⚠️ 依赖编码 Agent 与外部服务**：它以 **Skill** 形式安装（`npx skills add … -g`），实际执行依赖 Claude Code / Codex 等 Agent，并需你**自备模型凭据**；README 推荐其托管服务 HypiHub，**是否绑定其服务链条我未核验**。
- **⚠️ 生态文档与仓库口径可能在变**：官方安装方式是 `npx skills add`（npm / registry 渠道），与仓库内 `packages/*` 源码构建路径**是否等价我未核验**；README 另引用了 `docs/guide/agents.md`、`migrations/0.3.md` 等文档。
- **⚠️ 功能描述未实测**：README、`package.json` 与 Release 说明里的能力**均照录，我未 clone、未安装、未运行、未生成任何视频**。

## 什么时候会再看

- 想让编码 Agent（Claude Code / Codex 等）**直接产出可复用的短视频工作流**（而非一次性渲染）时
- 想参考"**用自定义源格式（SVML）把视频抽象成 Agent 可读写的源码 + 可插拔生成后端**"这种设计时
- 想对照其他"AI 视频 / 内容生产"项目时（见"相关笔记"）

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [oh-my-coder](oh-my-coder-多智能体协作的国产大模型编程助手.md)：同为"**围绕编码 Agent / 技能**"的项目——hypit 是**装给 Agent 的视频技能**，oh-my-coder 是**自带多 Agent 与技能沉淀（SKILL.md）的编程框架**，可对照"**给 Agent 加技能**"与"**自建 Agent 框架**"两条路径。
- [OpenBitFun](OpenBitFun-Rust运行时与桌面端的智能体工作台.md)：同为"**Agent 驱动的通用工作台**"思路（不止写代码），可对照两者的运行时与扩展方式。
- [autoclip](autoclip-把一个链接剪成多平台短视频的桌面工具.md)：同为"**把内容快速变成短视频**"，那是**桌面端自动剪辑工具**，本篇是**交给编码 Agent 的工作流**——可对照"工具驱动"与"Agent 驱动"。
- [baocut](baocut-带可编辑时间轴的AI视频Agent.md)：同为"**AI 视频 Agent**"，可对照两者对"可编辑 / 可重跑"的理解。
- **同为"复刻参考片的 agent-first 视频工作台"，形态更重**：[openmotion](openmotion-复刻参考视频的开源动效视频工作室.md)——本篇是**装给编码 Agent 的克隆工作流**（以 Skill 为主），那篇是**Studio 前端 + 后端 + 队列 + MCP + 素材库的全栈工作台**（默认走云端 MCP、另有自托管）。可对照"**轻量技能**"与"**整栈工作台**"两种"复刻视频"的落地形态。

## 参考来源

- GitHub 仓库：<https://github.com/hypit-ai/hypit>
- README：<https://github.com/hypit-ai/hypit/blob/main/README.md>（中文版 `README.zh-CN.md`）
- 许可证：<https://github.com/hypit-ai/hypit/blob/main/LICENSE>
- Releases：<https://github.com/hypit-ai/hypit/releases>
- 元数据来源：ungh.cc（`repos` / `releases` / `files`）与 shields.io 徽章，均于 2026-11-24 核验
