# astryx：Meta 内部长出的可定制设计系统，主张"人和 Agent 用同一套工具建界面"

> 一句话定位（README 自述）："**An open source design system that's fully customizable and built for how we build now: by people and the agents working alongside them.**"——**在 Meta 内部成长八年的设计系统开源化**（README 自述"公司内使用最多、规模最大，支撑 13,000+ 应用"），**当前 Beta**，基于 **React 19+ 与 StyleX**，**MIT 许可**。**最值得记的三点**：① **"agent ready" 不是口号而是可核对的工程装置**——仓库根有 `AGENTS.md`（自述为"canonical、工具无关的指令面"）与 `CLAUDE.md`，CLI 内置 `astryx mcp`（把每条命令作为 **MCP 工具**经 stdio 暴露给"不能跑命令的 AI 工具"），另有 `agent-docs` 子系统向编码 Agent 安装 **Astryx skill**（`plugins/astryx/skills/astryx/SKILL.md`），组件文档是机器可读的 `{Name}.doc.mjs`；② **主题 = 一组 CSS 自定义属性覆盖**（不是 fork、不是 wrapper），内置 **7 套现成主题**（neutral / butter / chocolate / matcha / stone / gothic / y2k），并已发布**官方 Figma 库**（由"Night Watch"在每个 dot 版本与代码同步）；③ **高度活跃但仍是 0.x Beta**——**2026-01-09 建仓**、**2026-11-24 仍在推送**（同日核验），ungh 返回 **30 条 release**（最新 **v0.7.17**），**148 名贡献者**，但同时 **356 个开放 Issue、426 个开放 PR**。

- 状态：草稿
- 最近核验：2026-11-24（读 **README 全文**、根 **`LICENSE`**、**`AGENTS.md`**、**`CLAUDE.md`**、**`plugins/astryx/skills/astryx/SKILL.md`**、**`packages/cli/clients/cli/commands/mcp.doc.mjs`**、**`docs/specs/AST-121-mcp-server/spec.md`** 开头、**`apps/docsite/src/content/blog/posts/who-needs-a-figma-library.md`** 开头、完整文件树（ungh files API，**13,019 条目**）、releases 列表与 shields 徽章 JSON；**未 clone / 未安装 / 未在项目里接入 / 未渲染任何组件**）
- 适用范围：前端项目（**React 19+** 运行时；`react`、`react-dom` 是 `@astryxdesign/core` 的 peer 依赖）。最简安装：`npm install @astryxdesign/core @astryxdesign/theme-neutral @stylexjs/stylex` + `npm install -D @astryxdesign/cli`，**导入预构建 CSS + 一个 theme provider**，无需 build 插件 / PostCSS / Babel。参与贡献需 **Node 22+**、**pnpm 11**（仓库是 pnpm monorepo）。

## 核心结论

**一句话定位（README 自述）**：**开源、可定制、为"人和 AI Agent 一起构建"而设计的设计系统**；**150+ 无障碍组件 + 品牌级主题 + 暗色模式 + 现成模板 + CLI，作为一个整体系统交付**（README 自述）。

**它从哪里来（README 自述 + 仓库证据）**：README 首页写：**"Astryx is an open source design system that grew inside Meta over the last eight years, where it became the most-used and largest design system in the company — powering 13,000+ apps."** 佐证：文档站托管在 **`astryx.atmeta.com`**（Meta 域名）、`LICENSE` 署名为 **"Copyright (c) 2026 Meta Platforms, Inc."**、源码文件头为 **"Copyright (c) Meta Platforms, Inc. and affiliates."**、README 横幅图取自 **`lookaside.facebook.com`**、release changelog 的 compare 链接指向 **`github.com/facebook/astryx`**（同一组织的旧名）。**判断**：从这些自有证据看，它**是 Meta 自家设计系统的开源版**（GitHub 组织确实为 `meta`）。**但**：**本笔记未核验该 GitHub 组织是否带官方认证徽章**；"开源"也**不等于 Meta 为使用者提供任何 SLA 或支持承诺**。

**它的分层（README 自述）：**

| 层 | 内容 |
| --- | --- |
| **Foundations（基础）** | 排印、颜色、布局、无障碍——做视觉一致、可访问界面的积木 |
| **Components（组件）** | **150+ 可复用 UI 积木**，完整 TypeScript 支持（README）；文件树中 `docs/specs/components/*` 有 **117 个组件 spec 目录**（2026-11-24） |
| **Patterns（模式）** | 表格页、详情页布局、表单向导、导航、录入流程等"打过仗"的方案 |

**三条它强调的差异（README 自述）：**

1. **Open internals**：组件可**任意层级组合**，构建块直接导出；需要更深控制时 **`swizzle` 把组件完整源码 eject 到你的项目**里归你所有（CLI 有 `swizzle` 命令）。
2. **No styling lock-in**：内部用 **StyleX** 写样式，但对使用者**不可见**；用 `className` 即可用 **Tailwind / CSS Modules / 纯 CSS** 覆盖。
3. **Customize without wrapping**：**主题就是一组 CSS 自定义属性（CSS 变量）覆盖**，设计师**不必 fork 或包裹组件源码**就能把它做成自己的样子。

**"agent ready" 具体指什么（核到的事实）：**

- **根 `AGENTS.md`**：自述为"**仓库的 canonical、工具无关的指令面**"；**`CLAUDE.md`** 只写一句"读并遵循 `AGENTS.md`"，不重复共享指引。
- **CLI 内置 MCP 服务器**：`packages/cli/clients/cli/commands/mcp.mjs` + `lib/mcp-server.mjs` + `lib/mcp-tools.mjs`；命令文档写明 **`astryx mcp` 把 CLI 自己的命令作为 MCP 工具（stdio）暴露**给"只能通过 MCP 拿工具、不能跑命令的 AI 工具"，每个工具调用等价于把该命令以 `--json` 运行；`--docs-only` 供文档站运行（`apps/docsite/src/app/mcp/route.ts`）。有系统级规格 **`docs/specs/AST-121-mcp-server/spec.md`**。
- **向编码 Agent 安装 skill**：`packages/cli/foundation/agent-docs/`（含 `managed-skill-file.mjs`、`skill-places.mjs`、`skill-place-files.mjs`、`computer-agent-text.mjs`）负责把 **Astryx skill** 写入各类 Agent；成品见 **`plugins/astryx/skills/astryx/SKILL.md`**（自述"用 `astryx search`/`astryx component <Name>`/`astryx docs <topic>` 取权威信息，**从模板起页面、不白手起家**"）。
- **机器可读的文档与知识**：组件带 `{Name}.doc.mjs`；`packages/cli/assets/docs/` 为随 CLI 分发的文档；`docs/schemas/knowledge/v1..v4.json` 是知识 schema；仓库还有 `internal/` 下的"**vibe tests**"。
- README 的原则之一即 **"One system for humans and AI"**（"让 Astryx 对 AI 更容易的每一次改动，对人也都更容易"）。

**个人判断（未验证）**：它的**定位很清楚**——不是又一个"把组件做全"的组件库，而是把 **"人和 Agent 共用同一套 API / 文档 / CLI"** 当第一性目标（`AGENTS.md` + MCP + skill + 机器可读 doc 是成体系的证据），并把**主题做成 CSS 变量覆盖**以规避设计系统最常见的"锁死"。**但要注意三件事**：① **它是 Beta、0.x 版本**（README 明写 "Currently in Beta"），**高频率发版 + 存在 `experimental-*` 与 `@canary`**，**API 仍可能变**；② **"agent ready" 是能力，不是结果保证**——装置齐备，**但生成的界面是否真的合规、好不好看，取决于具体 Agent 与模型，本笔记未做任何验证**；③ **它是 Meta 的"开源"，不是"社区治理的项目"**——**社区 PR 积压明显（426 个开放 PR）**，方向与节奏更可能由维护方主导。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [meta/astryx](https://github.com/meta/astryx) |
| 描述 | "An open source design system that's fully customizable and agent ready" |
| 归属 | GitHub 组织 **`meta`**；README / LICENSE / 源码头 / 文档域名（`astryx.atmeta.com`）均指向 **Meta Platforms, Inc.**；**是否带官方认证徽章未核验**，release compare 链接指向 **`facebook/astryx`**（同组织旧名） |
| 许可证 | **MIT**（`LICENSE`，根目录）；署名 **"Copyright (c) 2026 Meta Platforms, Inc."**；`LICENSE` 内容为**标准 MIT 全文**，**未见附加条款或分许可**（本笔记仅读了 `LICENSE`，未逐项审计依赖的第三方许可） |
| 主语言 | **TypeScript 59.2%**（shields `languages/top`，2026-11-24） |
| 技术栈 | **React 19+**（peer 依赖）· **StyleX**（内部样式方案，消费者不感知）· **TypeScript** · **CSS 自定义属性 / design tokens**（semantic、syntax、categorical 三类 token，主题用 **OKLCH** 调色板，见 release 说明与 `scripts/lib/theme-*.mjs`）· **CLI**（`@astryxdesign/cli`，含组件文档 / 模板 / 脚手架 / 主题 / codemod / **MCP**）· pnpm monorepo（Node 22+、pnpm 11） |
| 关注度 | **32,280 Star / 2,535 Fork / 106 Watcher**（**页面值**，2026-11-24）；**开放 Issue 356**、**开放 PR 426**、**贡献者 148**（shields.io，2026-11-24）。**ungh 镜像同日为 32,646 / 2,564 / 108（略有差异，以页面值记录）** |
| 维护状态 | **2026-01-09 创建**；`pushedAt` **2026-11-24**（**与核验同日，维护非常活跃**）；`updatedAt` 2026-11-24 |
| 默认分支 | `main` |
| 版本 | ungh 返回 **30 条 release**（最新 **v0.7.17**，2026-11-20；shields `v/release` 亦为 v0.7.17）；**是否为全部 release 数未核实（ungh 可能截断）**；README 标注项目状态 **Beta** |
| 话题/文档 | Docs `https://astryx.atmeta.com` · Storybook `https://astryx.atmeta.com/storybook/` · Sandbox `https://astryx.atmeta.com/sandbox/` · Discord（README 链接） |
| 体积 | `main` 分支 **13,019 个条目**（ungh.cc files API，2026-11-24）；顶层以 **`packages/`（8,968）**、**`apps/`（1,404）**、**`.github/`（871）**、**`internal/`（809）**、**`docs/`（381）**、**`.changeset/`（304）**、**`scripts/`（244）** 为主 |

## 组成与包（README 自述的 Packages 表 + 文件树核对）

| 包 / 目录 | 作用 |
| --- | --- |
| `@astryxdesign/core` | 组件、主题系统与工具；`react` / `react-dom` 19+ 为其 peer 依赖 |
| `@astryxdesign/cli` | CLI 工具链：组件文档、模板、脚手架、主题、codemod，**以及 `astryx mcp`（MCP 服务器）** |
| `@astryxdesign/build` | **StyleX 源码构建**的构建插件（`withAstryx()` 等，供 webpack/Next 集成） |
| `@astryxdesign/theme-*` | **7 套现成主题**：`neutral` / `butter` / `chocolate` / `matcha` / `stone` / `gothic` / `y2k`，均可完全自定义 |
| `@astryxdesign/lab` | 实验组件，**仅内部**（Storybook / sandbox）使用，**不发 npm**（README） |
| `@astryxdesign/vega` / `@astryxdesign/charts` | Vega / Vega-Lite 图表封装与图表组件，**仅以 `@canary` dist-tag 发布，尚无稳定版**（README） |

仓库结构（README 自述）：`apps/`（示例应用、docsite、Storybook、sandbox、template-viewer、多个 example-*）· `packages/`（core、cli、build、themes，另有 native、richtext、template-icons 等目录）· `internal/`（测试工具、eslint 插件、vibe tests）。

## 使用前需要注意

- **⚠️ 一旦采用，不是"引一个组件库"，而是接入整套系统**：需要 **React 19+**、导入预构建 CSS、配置 theme provider，并接受它的 **组件 API / 命名 / 组合约定（conventions）**。README 说**样式不锁定**（可用 Tailwind / CSS Modules / 纯 CSS 覆盖）、**主题只是 CSS 变量覆盖**、**`swizzle` 可把源码 eject 归你所有**——**这些确实降低了"锁死"风险**，但**组件语义、token 体系与文档约定仍是迁移成本的主体**；**换出这套设计系统的实际代价，本笔记未做评估**。
- **⚠️ 它是 Beta、且是 0.x 版本，API 仍可能变**：README 首页明确标注 **"Currently in Beta"**；版本号停在 **0.x**（最新 v0.7.17），**2026-01-09 建仓至今 11 个月内已发到 0.7.x**，`pushedAt` 与核验同日——**迭代极快**。仓库中存在 **`experimental-*` 命令族**（主题编辑器、图标、导入导出等）与 **`@canary` 专用发布（vega / charts）**，release 里出现"重命名 component category / token / syntax theme identifier"等**破坏性改动**，也正因为此才配了 `astryx upgrade` 与 codemod。**把它用于长期生产项目前，应把"版本固定 + 关注 CHANGELOG / changeset"当作前提**。
- **⚠️ "agent ready" 是"能力"，不是"保证"**：`AGENTS.md` / `CLAUDE.md` / Astryx skill / `astryx mcp` / `{Name}.doc.mjs` / knowledge schema 确实**为 Agent 准备了成体系的输入**，README 也自述"人和 AI 从同一份参考、用同一套工具构建"。**但**：**AI Agent 能否据此产出符合该设计系统、且质量达标的界面，取决于你用的 Agent 与模型、以及项目文档是否被正确加载**——**本笔记未运行任何 CLI、未让任何 Agent 生成过界面，因此不做效果背书**。
- **⚠️ "Meta 开源" ≠ "社区共治 / 有 SLA"**：README、LICENSE、源码头与 `atmeta.com` 域名都指向 Meta，**但（1）本笔记未核验该 GitHub 组织是否带官方认证徽章；（2）MIT 只授予版权许可，不含任何支持、兼容性或安全承诺**。**方向与发布节奏更可能由维护方主导**（也印证在社区侧：**426 个开放 PR 积压**）。
- **⚠️ 议题与 PR 积压明显**：shields 显示 **356 个开放 Issue、426 个开放 PR**（2026-11-24）。**这既是"活跃"的信号，也意味着"提了不一定被及时处理"**；把关键问题寄望于上游迅速修复，风险由使用者承担。
- **⚠️ Figma 是"有"，但要留意它的定位**：Astryx **有官方 Figma 库**（Figma Community，博客《Who needs a Figma Library?》2026-08-05 自述：由一条 **"Night Watch" 流水线在每个 dot 版本与代码同步**）。**但该文也直言团队内部 Figma"周插入率下降 95%"、多数人"在代码里设计而非画布"**，**它把 Figma 定位为"草稿纸 / 快速探索与出视觉素材"，而不再是 spec 或交付工具**。**若你的团队流程高度依赖 Figma 作为唯一事实源，需评估这一点**；**本笔记未打开该 Figma 文件，无法核验其与代码的同步质量**。
- **⚠️ 我只读了文档与元数据**：**未 clone、未 `npm install`、未在项目里接入、未渲染任何组件**。上文的包清单、"agent ready" 装置、主题机制、Figma 库与所有数字**均来自 README、`LICENSE`、若干仓库文件与 ungh / shields 接口**。

## 什么时候会再看

- 要做**由"人 + 编码 Agent"共同搭建的企业级后台 / 中台 UI**，想找一套**成体系的 Agent 接入装置**（`AGENTS.md` + skill + `astryx mcp` + 机器可读 doc）作参考时。
- 想借鉴 **"把主题做成一小组 CSS 变量覆盖"** 这种**不 fork、不 wrapper 的定制机制**时。
- 想要**开箱可用的 150+ 组件 + 7 套主题 + 暗色模式 + 模板**，且接受 **React 19 + StyleX 生态**时。
- 想对照 **"设计系统的 Agent 化"** 这条路线，与其它"给 Agent 用的前端基础设施"比较时。
- 想复刻 **"自维护的 Figma 库与代码 dot 版本同步"** 这一做法时（参见其博客与 `scripts/` 中的相关脚本）。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。

- **同为“面向 Agent 的设计类工具”，但落点不同**：[doop](doop-Paper-design的开源替代与AI协作设计画布.md)——那是 Paper.design 的开源替代、人与 AI Agent 实时同台编辑的多人设计画布（内置 MCP、AGPL-3.0）；本篇是 Meta 开源、给 Agent 用的可定制设计系统。可对照“Agent 参与画布协作”与“Agent 消费设计系统”两种接入方式。
- **同为"可定制开源 UI / 组件体系"但落点不同**：[ui](ui-shadcn可复制粘贴的组件库.md)——那是把组件源码交到开发者手里、整份拷进自己仓库随改随用；本篇是 Meta 开源、给 Agent 消费的可定制设计系统。

## 参考来源

- 仓库主页与 README 全文（核验日期 2026-11-24）：https://github.com/meta/astryx · https://raw.githubusercontent.com/meta/astryx/main/README.md
- 许可证：`LICENSE`（MIT，署名 "Copyright (c) 2026 Meta Platforms, Inc."）——https://raw.githubusercontent.com/meta/astryx/main/LICENSE
- Agent 指令面与 skill：`AGENTS.md` · `CLAUDE.md` · `plugins/astryx/skills/astryx/SKILL.md`（仓库内）
- MCP：`packages/cli/clients/cli/commands/mcp.doc.mjs` · `packages/cli/clients/cli/lib/mcp-server.mjs` · `docs/specs/AST-121-mcp-server/spec.md`（仓库内）
- Figma 立场与官方库：博客《Who needs a Figma Library?》(2026-08-05) —— https://raw.githubusercontent.com/meta/astryx/main/apps/docsite/src/content/blog/posts/who-needs-a-figma-library.md · Figma Community：https://www.figma.com/community/file/1659998707120781098
- 元数据（创建 / 更新 / 推送时间、Star / Fork / Watcher / 默认分支）：GitHub 页面内嵌数据（2026-11-24）；镜像对照取自 ungh.cc（同日，**与页面略有差异**）——https://ungh.cc/repos/meta/astryx
- Release 列表（30 条，最新 v0.7.17）：ungh.cc —— https://ungh.cc/repos/meta/astryx/releases
- 完整文件树（13,019 条目）与包 / 目录结构：ungh.cc files API（2026-11-24）—— https://ungh.cc/repos/meta/astryx/files/main
- 许可证 / Star / Fork / 开放 Issue / 开放 PR / 贡献者 / 主语言 / 最近提交 / 版本徽章：shields.io JSON（2026-11-24）—— https://img.shields.io/github/{license,stars,forks,issues,issues-pr,contributors,languages/top,last-commit,v/release}/meta/astryx.json

以上信息核验于 2026-11-24。**未 clone / 未安装 / 未在项目里接入 / 未渲染任何组件**。
