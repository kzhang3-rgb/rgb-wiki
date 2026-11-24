# modern-web-guidance-src：把「现代 Web 最佳实践」装进编码 Agent 的源仓库

> 这是 Google Chrome 团队的**源仓库**：它不直接给你用，而是生产一份「让编码 Agent 少写旧模式、多用现代 Web 平台能力」的技能（skill）与配套 CLI，发布到 `GoogleChrome/modern-web-guidance` 与 npm 包 `modern-web-guidance`。真正装进 Agent 的是**发布产物**，这里是**内容 + 工具链 + 评估套件的源码**。

- 状态：草稿
- 最近核验：2026-11-24（阅读 README、`package.json`、`CONTRIBUTING.md`、主技能 `guides/modern-web-guidance/SKILL.md`、`LICENSE` 头部，以及 ungh.cc 元数据 / Release / 完整文件清单、shields.io 徽章；**未 clone / 未构建 / 未在 Agent 里接入 / 未验证任何建议时效性**）
- 适用范围：想知道「怎么给编码 Agent 灌入最新的 Web 平台最佳实践」、或想评估这类「提示词 / 技能包」工程化做法是否值得借鉴时。源仓库主语言为 **TypeScript**。

## 核心结论

**一句话定位（README 自述）**：本仓库是 `GoogleChrome/modern-web-guidance` 的**源仓库**，包含用于**撰写（authoring）、校准（calibrating）、评估（evaluating）**这份内容的代码与文档；而 `Modern Web Guidance` 本身是「一组把 Web 平台专长、最佳实践与浏览器兼容数据**直接嵌入你的编码 Agent** 的技能」，用来把 Agent 从遗留写法引向现代 Web 平台方案。

**三个最值得记的点：**

1. **它解决的是「模型默认写旧代码」这个具体问题，且交付形态是「Agent 技能 + 本地 CLI」**。README 的 Why 写得很直白：编码 Agent 常默认用旧模式，因为训练数据里海量是遗留代码，于是「用一堆 JS 去干平台原生就能干的事」。做法是：Agent 先用 `npx modern-web-guidance@latest search "<query>"` 在**本地**（离线、零依赖的嵌入模型 + BM25 检索，无需任何 API Key / 联网搜索）找到最相关的 guide，再 `retrieve <guide-id>` 把「针对性代码模式、坑、回退方案」塞进自己的上下文。**关键点是检索完全在本地/离线完成**，联网时只在后台发匿名遥测。
2. **内容是一份规模化的结构化「指南库」，不是一篇 Markdown**。`guides/` 下按类别分目录，**每个指南是一个独立目录**，内含 `guide.md`（正文）、`demo.html`（可运行示例）、`expectations.md`（验收期望），外加 `targets/` 评估资产（任务、Playwright grader、各模型的 golden 补丁）。仓库里 `guides/*/guide.md` 共 **252** 个，README 自述覆盖「约 250 个现代 Web 特性」，另有 `features/` 目录（按特性拆的 MD + `origin-trials.json` / `volatile-features.json` 等门控清单）。主题横跨 CSS 布局与颜色、查看其 API 的现代用法、性能（INP、`scheduler.yield`）、表单/原生组件（Popover、dialog、锚点定位）、无障碍、内置 AI（本地翻译/摘要）等。
3. **它自称「有评估证明有效」，并把这套评估也开源在仓库里**。README 展示了一条闭环流水线：先用**资深工程师写的指南 + 真实示例**，生成「模拟开发者任务 → 各模型 golden 解 → Playwright 评分器 → 校准（golden 必须 100% 过、原始基线必须 0% 过）→ 有/无指导的端到端对比」。README 附的近期快照（2026-11-20）称：`codex_cli` 通过率 **49% → 85%（+36pp）**、`claude_code` **54% → 94%（+40pp）**、`antigravity_cli` **56% → 97%（+41pp）**。**这些是仓库自述数据，本笔记未复跑评估**。

**个人判断（未验证）**：这是一个「**由浏览器厂商牵头、工程化程度很高**」的项目——它把「给 Agent 的现代 Web 知识」当成一份**带评估流水线与门控机制的内容产品**来做（`-src` 只放源码，产物另有发布仓库），思路值得借鉴；同时要清醒地看到：**指南会随平台演进过期**、**内容天然偏 Chrome 视角**、**「装了技能」也不等于「Agent 一定会遵守」**（SKILL.md 用 MANDATORY 措辞，但触发与否仍在 Agent）。它很活跃（核验当日仍在推送），但也意味着**开放 Issue / PR 积压较大**（314 / 85）。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [GoogleChrome/modern-web-guidance-src](https://github.com/GoogleChrome/modern-web-guidance-src) |
| 描述 | "Keep your coding agent up to date with the latest web best practices" |
| 归属 | 组织账号 `GoogleChrome`（Google Chrome 团队）。README 注明：项目由 **Google Chrome、Microsoft Edge、Mozilla Firefox 和 MDN 团队**与 Web 开发社区共同 stewardship；内容贡献者 **81** 人 |
| 文档 / 面板 | 文档 <https://developer.chrome.com/docs/modern-web-guidance>；Eval Dashboard <https://googlechrome.github.io/modern-web-guidance-src/> |
| 发布产物 | 本仓库是**源仓库**，产物发布到 **`GoogleChrome/modern-web-guidance`**（可安装的技能 / 插件）与 **npm 包 `modern-web-guidance`**（`npx modern-web-guidance@latest …`） |
| 许可证 | **Apache-2.0**（软件代码；`LICENSE` 11,358 字符，标准 Apache-2.0 全文；`package.json` 声明 `"license": "Apache-2.0"`）。**`guides/` 下的文档与指南内容为 CC-BY 4.0**；部分文档派生自 **MDN Web Docs、W3C、WHATWG、IETF**。README 未单独填写版权署名行，署名主体为该组织的团队 |
| 主语言 | **TypeScript 78.5%**（shields.io `languages/top`，2026-11-24）；共 **6** 种语言 |
| 技术栈 | pnpm（`pnpm@10.30.3`）· Node **≥22.18** · TypeScript 5.9 · oxlint · **Playwright**（评估）· esbuild · `@huggingface/transformers`（本地嵌入）· `web-features` / `@mdn/browser-compat-data` / `caniuse-lite`（Baseline 兼容数据）· `omelette`（CLI 补全）· `marked` / `gray-matter`；见 `package.json` |
| 关注度 | **10,570 Star / 814 Fork / 60 Watcher**（ungh.cc，2026-11-24；shields 同项显示 11k / 815）；开放 Issue **314**、开放 PR **85**、贡献者 **81**（shields.io，2026-11-24） |
| 维护状态 | **2026-01-27 创建**；`pushedAt` **2026-11-24**、`updatedAt` **2026-11-24**（核验当日仍在活跃更新） |
| 默认分支 | `main` |
| 版本 / Release | **1 个 Release**：tag `audit-data`（prerelease，2026-10-14，仅含审计快照 JSON）；**git tag 总数未核实**（ungh `tags` 端点返回 404） |
| 体积 | `main` 分支 **2,419 个条目**（ungh files API），其中 `guides/` **1,678**、`src/` **618** |

## 它解决什么问题（README 自述）

- **Why**：编码 Agent 常默认用旧模式，因为 LLM 训练数据含大量遗留代码，于是为「平台已原生、高性能」的任务生成臃肿 JS；即便模型知道某 API 存在，也常缺少生产就绪所需的现代实现模式密度。本项目把**定向、人工策展的指南**直接送进 Agent 的上下文，聚焦三点：
  1. **现代浏览器 API**——帮模型正确组织那些它经常用错的 API；
  2. **性能与无障碍**——优先用可被浏览器优化、且自带无障碍能力的平台级 API；
  3. **负责任的回退**——引导轻量、针对性回退，而非重型 polyfill 或遗留库。

## 内容组织与使用方式

**内容组织**（`guides/<category>/<slug>/` 每个目录一套）：

```
guides/<category>/<slug>/
  guide.md          # 指南正文（会被收进 Agent 上下文）
  demo.html         # 可运行示例
  expectations.md   # 验收期望
  targets/daily-grind/
    task.md         # 模拟开发者任务
    grader.ts       # Playwright 评分器
    patches/*.patch # 各模型（claude / codex / antigravity / zero-passrate）golden 解
```

- `guides/` 分类与文件量（ungh files API，2026-11-24）：`ui-behaviors` 302、`ui-components` 197、`performance` 189、`visual-design` 159、`security` 157、`css` 139、`forms` 139、`ui-atoms` 88、`html` 79、`js` 38、`webmcp` 35、`pwa` 34、`built-in-ai` 33、`accessibility` 31、`user-experience` 26、`wasm` 14、`privacy` 14。
- **门控机制**：覆盖 **Origin Trial** 实验 API 或 **volatile 特性**（近 3 个月才在单引擎出现 / 仍在稳定化）的指南，`search` 能搜到、但 `retrieve` 会**被门控**，需开发者显式同意（可通过项目根 `~/.mwgrc` 或 `.mwgrc` 的 `allowOriginTrials` / `allowVolatileFeatures` 解锁）。

**使用方式**：

| 场景 | 命令 / 入口 |
| --- | --- |
| 安装（交互向导） | `npx modern-web-guidance@latest install`（另有 `--choose` 选装技能包） |
| 试用（免安装） | `npx modern-web-guidance@latest search "<query>"` · `retrieve "<guide-id>"` · `legacy-scan .` |
| 更新 | `npx modern-web-guidance@latest update` |
| 其它安装渠道 | Vercel `npx skills add …` · `gh skill install …` · Google Antigravity（`agy plugin install`）· GitHub Copilot CLI · **Claude Code Plugin**（`/plugin marketplace add GoogleChrome/modern-web-guidance` …）· Grok Build CLI · Kimi Code · Pi · OpenAI Codex |
| 技能包 | `modern-web-guidance`（约 205 tokens，现代浏览器 API / 布局 / 性能）· `chrome-extensions`（约 175 tokens，Manifest V3、扩展 API、商店发布） |

**How It Works（README 自述三步）**：① 相关任务触发 Agent 激活 `modern-web-guidance` 技能；② Agent 跑 `search`，**本地**用离线、零依赖嵌入模型 + BM25 匹配；③ `retrieve <id>` 把该指南塞进上下文。CLI 一旦缓存即可离线运行（`npx --offline`）。

## 校准与评估（README 自述）

- 闭环流水线：**资深工程师写的指南 + 真实示例 → 目标生成（真实 Web 应用上的任务、golden 解、Playwright grader）→ 校准（grader 对 golden 必须 100% 过、对未改动的基线应用必须 100% 失败）→ 端到端 Agent 评估（有 / 无指导对比通过率与无障碍）**。
- README 称关键指标是 **opportunity**（100% − 无指导通过率）与 **uplift**（有指导 − 无指导）：模型本就会做的就裁掉冗余建议，Agent 挣扎的地方就加厚指南。
- **近期快照（2026-11-20，仓库自述，未复跑）**：`codex_cli` 49%→85%（+36pp）、`claude_code` 54%→94%（+40pp）、`antigravity_cli` 56%→97%（+41pp）；逐 guide / 逐 agent 明细见 Eval Dashboard。

## 使用前需要注意

- ⚠️ **Web「最佳实践」本身会过时**。指南描述的是某一时点的现代用法，而平台（Baseline 状态、浏览器支持）持续演进。仓库用 `web-features` / `@mdn/browser-compat-data` / `caniuse-lite` 做 Baseline 感知，但**具体每条建议的时效性，本笔记未验证**，采纳前请对照你目标浏览器的当前支持情况。
- ⚠️ **内容天然偏 Chrome 视角**。虽由 Chrome、Edge、Firefox、MDN 团队共同 stewardship，但工程与发布由 Google Chrome 主导，指南也常以 Chromium 特性为先。它**提供回退与门控**（Origin Trial / volatile 特性需显式解锁、强调轻量 fallback），但**不等于在所有引擎上都等价可用**——跨浏览器场景请自行核验。
- ⚠️ **`-src` 是源仓库，不是你要装的东西**。你 `npx` 装进 Agent 的是**发布产物**（`GoogleChrome/modern-web-guidance` / npm 包 `modern-web-guidance`）；本仓库是**内容 + 构建 + 评估**的源码。README 的更新章节还提到：**Claude Code 内置的 `claude-plugins-official` marketplace 自 10 月 12 日起停止更新第三方插件，安装会卡在 `v0.0.194`**，需切到 `googlechrome` marketplace——**源仓库与已装产物的版本会漂移**，注意对齐。
- ⚠️ **「给 Agent 的指南」≠ Agent 会遵守**。主技能 `SKILL.md` 对适用场景用了 `MANDATORY: Execute FIRST …` 的强制措辞，**但触发与否取决于具体 Agent / harness 是否加载并遵循该技能**；README 的 uplift 数据也只在**特定 harness 与模型**上测得，**换 Agent 不一定复现**。
- ⚠️ **默认开启匿名遥测**。README 称会收集**安装次数、调用方 Agent 名、guide 检索 ID、以及 Agent 生成的搜索 query**（如 "dark mode scrollbar color-scheme"），**不收集原始用户提示**；可用环境变量 `DISABLE_TELEMETRY=1` 关闭。在意者请先关。
- ⚠️ **许可为混合授权**。**软件代码 Apache-2.0，`guides/` 内容 CC-BY 4.0，且部分文档派生自 MDN / W3C / WHATWG / IETF**——再分发或商用时应分别遵守，并保留相应归属。
- ⚠️ **很活跃，但积压也大、贡献门槛高**。核验当日仍在推送，同时有 **314 个开放 Issue、85 个开放 PR**。贡献要求：**先签 Google CLA**、**先开 Issue 且被指派/打 `pr-welcome` 才可提 PR**（拒绝「issue 狙击」与重复 PR）、外部贡献者**同时只开 1 个 PR、1 PR 只改 1 个 guide 目录**，且**从零撰写新指南保留给已 onboard 的 Peer / ATL / Owner**。
- ⚠️ **我只读了文本与元数据，没有跑起来**。**未 clone、未构建、未安装、未在 Agent 里接入、未运行 CLI、未复跑任何评估、未验证任何建议的时效性**；上文评估数字、门控行为与版本漂移均来自 README 自述与文件清单。

## 什么时候会再看

- 想把**「给编码 Agent 灌现代 Web 知识」**做成一份**可评估、可门控**的内容产品，需要参考「指南 + demo + 验收期望 + Playwright grader + 端到端 uplift」的目录与流水线设计时。
- 想借鉴**离线、零依赖的本地检索**（嵌入 + BM25）如何嵌进 Agent 技能、且不泄露查询到外部服务时。
- 想对比「**技能 / 提示词包**」这种交付形态时（谁在维护、覆盖哪些 Agent、如何更新、遥测与门控怎么设计）。
- 想评估「**浏览器厂商牵头的 Web 最佳实践**是否适合自己项目」、以及它的**跨浏览器公平性与时效性风险**时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。

## 参考来源

- 仓库主页与 README（111,961 字符，核验日期 2026-11-24）：https://github.com/GoogleChrome/modern-web-guidance-src
- 文档：https://developer.chrome.com/docs/modern-web-guidance
- Eval Dashboard：https://googlechrome.github.io/modern-web-guidance-src/
- 发布产物仓库：https://github.com/GoogleChrome/modern-web-guidance
- 许可证：`LICENSE`（Apache-2.0 标准全文，11,358 字符）；指南内容 CC-BY 4.0（见 README「License」节）；https://raw.githubusercontent.com/GoogleChrome/modern-web-guidance-src/main/LICENSE
- 依赖与脚本：`package.json`（pnpm@10.30.3 / Node ≥22.18 / TypeScript 5.9 / Playwright / oxlint / `@huggingface/transformers` / `web-features` 等）
- 主技能定义：`guides/modern-web-guidance/SKILL.md`（`MANDATORY: Execute FIRST` 等）
- 贡献与治理：`CONTRIBUTING.md`（CLA、issue-first、1 PR / 1 guide 等）
- 文件清单与分类计数（`main`，2,419 条目；`guides/*/guide.md` 252）：ungh.cc files API（2026-11-24）
- 元数据（Star / Fork / Watcher / 创建与推送时间 / 默认分支）：ungh.cc（2026-11-24）
- Release：ungh.cc releases API（1 个，tag `audit-data`，2026-10-14）
- 徽章（许可证 / Star / Fork / Issue / PR / 贡献者 / 语言占比）：shields.io（2026-11-24）

以上信息核验于 2026-11-24。未 clone / 未构建 / 未在 Agent 里接入 / 未验证任何建议时效性。
