# areweosc7501yet：追踪终端与程序对 OSC 7501 支持度的「Are we X yet?」站点

> 记录这个追踪「哪些终端与程序支持 OSC 7501（Program Status Protocol）」的静态网站：用徽章 / 表格 / 搜索对比各类实现的协议支持度，数据以 JSON 形式公开。第一句先记三件事：**代码许可为 MIT、数据许可为 CC0（两处分开授权）**；**项目极新极小——2026-10-22 创建、5 Star / 1 Fork / 5 贡献者（shields 另报 7 Star / 2 Fork）**；**OSC 7501 是很新的协议，本站只做「支持度追踪」，不提供任何实现**。本笔记仅基于仓库文件与公开元数据整理，**未 clone、未部署、未运行**。

- 状态：草稿
- 最近核验：2026-11-27（阅读 `main` 分支 `README.md`（2,955 B）、`LICENSE`（MIT，1,070 B）、`data/LICENSE`（CC0，7,049 B）、`package.json`、文件清单（352 项）与 ungh.cc / shields.io 元数据；**未 clone、未构建、未部署、未访问站点**）
- 适用范围：想了解 OSC 7501（Program Status Protocol）在各类终端 / 程序里支持现状的人；以及想参考「Are we X yet?」这类站点如何用 SvelteKit + JSON 数据呈现「支持度追踪」的开发者。

## 核心结论

**项目自述（事实）**：仓库名为 `areweosc7501yet`，README 主标题为 `Are we OSC 7501 yet?`，副标题为 `Which terminals and programs support OSC 7501, the Program Status Protocol.`。README 要点逐条照录如下：

- 页面顶部放了一排徽章：两枚动态 JSON 徽章分别显示 programs / terminals 的「verdict」（数据取自站点 `data.json` 的 `verdicts.program.word` 与 `verdicts.terminal.word`），另有两枚静态徽章标示许可——代码 `MIT`、数据 `CC0`。
- 主要入口链接：`Website`、`Methodology`、`Contribute`、`Data as JSON`（指向 `https://areweosc7501yet.com/methodology`、`https://areweosc7501yet.com/contribute`、`https://areweosc7501yet.com/data.json`）。
- Development 段：用 `mise install`（配合 [mise](https://mise.jdx.dev)）安装固定版本工具、依赖与 git hooks；一次提交会格式化并 lint 暂存文件；一次 push 会跑除 cf build 外的 CI 检查；若 push 改动了 `schema/` 或 `src/styles/tokens.css`，需提交新文件后再 push；因为 jj 不跑 git hooks，在 `jj git push` 前需先跑 `pnpm lefthook run pre-push --force`；截图仅在 Playwright 的 Docker 镜像（如 CI）中运行才匹配，其它情况跳过，页面变化时需在 Docker 运行时跑 `pnpm screenshots` 并提交变更截图，无 Docker 时从失败 CI 的 `screenshots` 工件中取。
- Editor 段：`.zed/settings.json` 为 Zed 配置了 oxfmt、oxlint 与 Tombi。
- Acknowledgements：种子数据来自 [awesome-osc7501](https://github.com/hyeebeen/awesome-osc7501)（作者 hyeebeen）；版式跟随 [Superlogical](https://www.superlogical.com) 的 [Rex docs](https://www.superlogical.com/rex/docs)，其它设计元素也来自 superlogical.com；创意来自一批「Are we X yet?」站点——[Are we Wayland yet?](https://arewewaylandyet.com)、[Are we anti-cheat yet?](https://areweanticheatyet.com)、[Are we fast yet?](https://arewefastyet.com)、[Are we web yet?](https://www.arewewebyet.org)、[Are we GUI yet?](https://areweguiyet.com)、[Are we game yet?](https://arewegameyet.rs)、[Are we learning yet?](https://www.arewelearningyet.com)。

`package.json` 事实：`name` 为 `areweosc7501yet`、`version` 为 `0.0.1`、`private` 为 `true`、`type` 为 `module`；脚本含 `dev`（`vite dev`）、`build`（`vite build`）、`preview`、`check`（`svelte-check`）、`lint`（`oxlint` + `stylelint`）、`format`（`oxfmt`）、`test`（`vitest run`）、`schema`、`tokens`（`tz build` 生成设计令牌）、`screenshots` 等；devDependencies 含 `@sveltejs/kit` ^3.0.0、`@sveltejs/adapter-static` ^4.0.0、`svelte` ^5.57.1、`vite` ^8.3.0、`typescript` ^6.0.3、`vitest` 5.0.5、`oxlint` 1.89.0、`stylelint` 17.16.0、`oxfmt` 0.74.0、`@terrazzo/cli` 2.10.0、`@cloudflare/*`、`cf` 1.0.0-beta.21、`@playwright/test`、`minisearch`、`shiki`、`feed`、`markdown-table`、`@lhci/cli`、`@axe-core/playwright`、`jscpd`、`knip`、`html-validate`、`lefthook` 等。

**我的判断（未经实测）**：这是一座**非常新、非常小的垂直站点**——2026-10-22 才创建，约两周后（2026-11-07）最后推送。但它的**工程化程度远超其体量**：技术栈用上了 SvelteKit 3、Svelte 5、Vite 8、TypeScript 6 这组偏前沿的组合，外加静态适配器、`vitest`、`oxlint` / `stylelint` / `oxfmt`、Terrazzo 设计令牌、Playwright 截图（限定 Docker 以对齐 CI）、Lighthouse CI、axe-core 无障碍检查、jscpd / knip / html-validate、lefthook 钩子、疑似 Cloudflare 部署，并用 `mise` 固定工具链、给 Zed 配好编辑器。对「Are we X yet?」这类小站来说，这套配置相当克制且完整。其**核心价值**是把一个**很新的协议**（OSC 7501）的支持现状收成一张**可被机器消费的 JSON 数据 + 人可读的对比页**，并借由 `awesome-osc7501` 的种子数据起步。需要提醒的是：**数据准确性取决于社区 / 人工维护的清单**，我**未经实测**、未访问站点，无法验证表中任何一条「支持 / 不支持」结论是否与真实软件行为一致。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [benjuntilla/areweosc7501yet](https://github.com/benjuntilla/areweosc7501yet) |
| 描述 | `Which terminals and programs support OSC 7501, the Program Status Protocol.` |
| 许可证 | 代码 **MIT**（根 `LICENSE`，1,070 B，「Copyright (c) 2026 Ben Juntilla」）+ 数据 **CC0**（`data/LICENSE`，7,049 B，CC0 1.0 Universal）——两者分开授权 |
| 主语言 | **45.3%**（shields.io `languages/top`；**未核实具体语言名**） |
| 技术栈 | **SvelteKit 3 + Vite 8 + Svelte 5 + TypeScript**，静态适配器 `@sveltejs/adapter-static`；测试 `vitest`；lint `oxlint` / `stylelint`；格式化 `oxfmt`；设计令牌 `@terrazzo/cli`；本地开发用 `mise install`；部署疑似 Cloudflare（`@cloudflare/*`、`cf`） |
| 关注度 | **5 Star / 1 Fork / 0 关注**（ungh.cc）；shields 报 **7 Star / 2 Fork**（两源并存） |
| 开放 Issue / 贡献者 | **12 开放 Issue**、**5 贡献者**（shields.io） |
| 维护状态 | **2026-10-22 创建**、**2026-11-07 pushed**；**很新、很小** |
| 默认分支 | main |
| 发行版 | **未核实**（ungh `/releases` 请求失败 `RELEASES_FAIL`） |
| 体积 | **352 文件**（ungh 文件清单，属下界） |

## 功能与形态

据 README 自述与元数据，本项目**是一个静态站点**（`@sveltejs/adapter-static`），形态是「Are we X yet?」风格的**支持度追踪站**，站点地址为 `https://areweosc7501yet.com`：

- **对比终端与程序**：页面锚点覆盖 `programs` 与 `terminals` 两类对象（README 徽章分别指向 `#programs` 与 `#terminals`），呈现各终端 / 程序对 OSC 7501 的支持情况。
- **徽章 / 结论（verdict）**：站点 `data.json` 暴露了 `verdicts.program.word` 与 `verdicts.terminal.word` 等结论字段，README 用 shields 动态 JSON 徽章直接引用这些字段，说明数据是**结构化、可被外部消费**的。
- **数据以 JSON 公开**：提供 `https://areweosc7501yet.com/data.json` 端点，供程序化读取。
- **方法学与贡献页**：提供 `methodology`（方法学）与 `contribute`（贡献）页，说明支持度如何判定、如何提交修正。
- **技术形态**：SvelteKit 3 + Svelte 5 + Vite 8 + TypeScript 构建，静态输出；依赖里出现 `minisearch`（站内搜索）与 `shiki`（代码高亮）等，暗示站点含搜索 / 代码展示能力。

## 使用前需要注意

- **⚠️ 数据准确性依赖人工 / 社区维护的清单，请自行核对。** 站点与 `data.json` 中的「支持 / 不支持」结论源自（起步于 `awesome-osc7501` 的）人工整理清单；我**未经实测**、未访问站点，**无法担保任何一条结论**与真实软件行为一致，使用前请以各终端 / 程序自身的文档或实测为准。
- **⚠️ 项目很新且很小（5–7 Star / 5 贡献者），稳定性与持续维护存疑。** 2026-10-22 创建、2026-11-07 最后推送，开放 12 个 Issue、仅 5 名贡献者；**是否长期维护、数据是否持续更新，均无从保证**。
- **⚠️ OSC 7501 是较新的协议，且标准文档在第三方站点。** README 把 OSC 7501 说明为 Program Status Protocol，并链接到第三方文档 `https://www.superlogical.com/rex/docs/build/program-status`；**协议本身的权威定义不在本仓库内**，理解协议应回到该文档或相关标准来源。
- **⚠️ 本站只是「支持度追踪」，不提供任何实现。** 它**不是一个终端、也不是某个 OSC 7501 的实现或库**；想让自己的程序支持 OSC 7501，需要另找对应实现，不要指望从本站获得代码。
- **⚠️ 两处许可分开，用途不同。** **代码为 MIT**（可较自由使用 / 修改 / 再分发）；**数据为 CC0**（近乎放弃权利，数据可自由使用）；**引用 / 再分发数据时请留意其 CC0 边界**（详见各自许可证原文）。
- **⚠️ 发行版状态未核实、徽章数字会变。** ungh 的 `/releases` 请求失败（`RELEASES_FAIL`），**是否正式发版未能确认**；Star / Fork / Issue / 贡献者等数字均为 2026-11-27 的公开元数据快照，且 ungh 与 shields 两源不一致（5 vs 7 Star），会随时间变化。

## 什么时候会再看

- 想**快速了解 OSC 7501（Program Status Protocol）在终端 / 程序里的支持现状**，需要一张可对比的清单时；
- 想**程序化消费**支持度数据（读取 `data.json`、或用动态徽章嵌入 README）时；
- 想参考**一个「Are we X yet?」风格站点如何用 SvelteKit + JSON 数据把「支持度追踪」做出来**（含方法学 / 贡献页、设计令牌、搜索等工程做法）时；
- 想**用它作为「协议采纳度」的观察样本**（一个新协议从提出到被终端与程序逐步支持的过程）时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同为"围绕终端 / 程序的数据做工具"但落点不同**：[atuin：把终端历史存进 SQLite 并可端到端加密同步的 shell 工具](atuin-给终端与Agent记录可同步历史的shell工具.md)——那是**给 shell 与 Agent 记录并同步终端历史**的记录型工具；本篇是**静态网站**，用徽章 / 表格 / JSON 追踪终端与程序对 **OSC 7501（Program Status Protocol）** 的支持度。可对照"**记录数据**"与"**追踪协议采纳度**"两种用途。

## 参考来源

- GitHub 仓库：<https://github.com/benjuntilla/areweosc7501yet>
- 站点：<https://areweosc7501yet.com>
- 原文：`README.md`（2,955 B）、`LICENSE`（1,070 B，MIT）、`data/LICENSE`（7,049 B，CC0）、`package.json`（2,981 B）
- 元数据来源：ungh.cc（`repos` / `releases` / `files`）与 shields.io 徽章（`stars` / `forks` / `issues` / `contributors` / `license` / `languages/top` / `last-commit` / `created-at`），均于 2026-11-27 核验

以上信息核验于 2026-11-27。
