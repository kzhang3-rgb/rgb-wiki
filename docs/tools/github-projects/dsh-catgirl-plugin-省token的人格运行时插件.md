# dsh-catgirl-plugin：省 token 的人格运行时插件

> 记录一个把"猫娘人格"从 system prompt 挪到本地渲染层、再靠裁剪工具 schema 省 token 的 DSH 插件：**人格留在界面，智能留给模型**。未安装、未运行。

- 状态：草稿
- 最近核验：2026-12-01（阅读 `main` 分支 `README.md`、`LICENSE`、文件清单（42 项）、ungh.cc / shields.io 元数据；**未 clone、未安装、未运行**）
- 适用范围：DSH（DeepSeek Harness）插件；经 npm 包 `dsh-catgirl-plugin` 装入 profile（`dsh plugin --profile <name> add`），可选叠加 Web UI 客户端 `dsh-catgirl-plugin-client`；项目自带 Node.js 开发脚本

## 核心结论

**事实：**
- 仓库 `Freakz2z/dsh-catgirl-plugin`，README 自述为"**一个为 DeepSeek Harness 打造的 token 高效人格运行时**"，核心主张是 **Persona Virtualization**：传统做法让 LLM 自己"演猫娘"（几百 token 长 persona 注入 system prompt、每请求重复付费），本插件反其道——**会话日志保存原文、模型上下文零污染**，猫娘风味**全部本地渲染、0 LLM Token**。
- README 给出三条实现支点：① 会话日志保存原文；② 猫娘风味 0 LLM Token、全部本地渲染；③ **工具 schema 裁剪**（`25 → 8` 个，省下每请求数千 token）。
- README 自述"真实 DeepSeek API 实测（2026-08-14）：**首个请求新输入 -67%，稳态缓存命中 -66%，质量无退化**"，并附冷启动 / 稳态对比表；其汇总结论第 3 条写明"**工具 schema 裁剪才是省 token 引擎**——`ctx.tools.restrict()` 在 agent 作用域裁剪，模型看到的与可执行的保持一致"。
- 插件家族（README 表）：`catgirl-lite.js`（极短 persona，6 token，每请求 +6）· `neko-renderer.js`（headless 显示层喵化，0）· `catgirl-economy.js`（工具裁剪 + `enable_tool` 按需解锁，自述每请求 -8,491 / -69%）· `client/`（Web UI 渲染，0）· `index.js`（传统长 persona，对比用）· `usage-meter.js`（开发工具）。
- 工具档位（README 表）：`coding`（编辑 / 文件 / 搜索 / todo，默认）· `normal`（读取 / 搜索 / Web）· `chat`（无全局工具，按需 `enable_tool` 解锁）；`allow` 覆盖档位、`escalatable` 自定义可解锁工具，插件会过滤当前 profile 中未安装的初始工具。
- README 列出**已知限制**：`headless 一次性进程不等待后台 subagent`（`run_in_background: true` 的子代理在父进程退出时被终止，Web UI 无此问题）；`nya` 工具输出随机（`Math.random()`），不适合快照测试；人设文案为中文单语（`INTENSITY_TEXT` 在 `index.js`）。
- README 自述 `overlays/` 使用 npm 包路径、不含个人机器绝对路径；根包与客户端保持同版本；显式推送 `v*` tag 时 Release workflow 才发布 npm 包并创建 GitHub Release。

**判断：**（我的评估，未实测）
- **它真正省 token 的点，README 自己承认不是 persona，而是工具裁剪。** README 的结论第 3 条明说"工具 schema 裁剪才是省 token 引擎"；persona 那一层（6 token）更多是"让模型输出正常文本、把风味让给本地渲染"——这条自我定位比较诚实，读的时候不要把 -67%/-66% 全部归功于"猫娘人格"。
- **它的思路值得记：把"展示"与"智能"分层。** 让模型上下文保持干净（保存原文），把外观 / 人格放到模型看不到的本地渲染层——这一分层对"既要个性、又不想为个性付 token"的场景有参考价值，但其效果依赖插件对工具链的实际裁剪，**本笔记未验证**。
- **它是小众项目，工程信号偏弱。** 7 Star、1 Fork、1 贡献者、`pushedAt` 2026-09-06 之后无新推送；所有省 token / "质量无退化"数字均来自作者自述，未复现。
- **可信度：** README 写得较细（含对比表、退化边界、已知限制），但**未 clone、未安装、未运行**，功能与技术栈除 README 明确表述外均为文件清单推断或元数据。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [Freakz2z/dsh-catgirl-plugin](https://github.com/Freakz2z/dsh-catgirl-plugin) |
| 描述 | `A token-efficient persona runtime for DeepSeek Harness. 把人格留在界面，把智能留给模型。Measured: -67% input tokens, -66% cache reads, 0-token catgirl rendering.` |
| 许可证 | MIT（`Copyright (c) 2026 Freakz2z`） |
| 主语言 | JavaScript 85.6% |
| 技术栈 | DSH 插件（读 README 与清单推断为 npm 包 + profile patch 形态）、可选 Web UI 客户端 `dsh-catgirl-plugin-client`、`overlays/` 覆盖层、Node.js（`npm ci` / `npm test` / `npm run pack:check`） |
| 关注度 | 7 Star / 1 Fork / 0 关注（ungh.cc）；shields 报 7 / 1 |
| 开放 Issue / 贡献者 | shields 报 0 open Issue、1 贡献者 |
| 维护状态 | 2026-08-14 创建；`pushedAt` 2026-09-06 |
| 默认分支 | main |
| 发行版 | 1（最新 v0.2.0，2026-09-06） |
| 体积 | 42 文件（client:11、overlays:4、assets:4、.github:2 及若干根文件，ungh 文件清单，属下界） |

## 功能与形态

- **Persona Virtualization**：persona 压到 6 token 级，猫娘风味由本地渲染层（`neko-renderer.js` / `client/`）添加，模型上下文保存原文。
- **工具裁剪 + 按需解锁**：`catgirl-economy.js` 裁剪工具 schema，`enable_tool` 渐进式披露；三种档位 `coding` / `normal` / `chat`。
- **插件家族六件**：`catgirl-lite` / `neko-renderer` / `catgirl-economy` / `client/` / `index.js`（对比用）/ `usage-meter.js`（开发工具）。
- **Web UI 渲染（可选）**：装 `dsh-catgirl-plugin-client` 后在 profile patch 里加 `neko-renderer-client` 一项。
- **overlays 覆盖层**：用 npm 包路径组织，README 明示不含个人机器绝对路径。
- **工程质量脚本**：`npm test`、`pack:check`、客户端 `typecheck` / `build`、`test:composition`（需 `DSH_HARNESS_PATH` 指向已构建 Harness）、`test:quality`（Benchmark 输出到 `BENCHMARK_OUTPUT_DIR`）。

## 使用前需要注意

- **⚠️ 本文未做任何实测**：**未 clone、未安装、未运行、未审计源码**；省 token 数据与"质量无退化"结论均来自 README 与作者自述，未经复现。
- **⚠️ 省 token 的主因是工具裁剪，不是人格层**：README 自己的结论写明"工具 schema 裁剪才是省 token 引擎"；把 -67% / -66% 全部归因于"猫娘人格"会误读。
- **⚠️ headless 模式有已知限制**：headless 一次性进程不等待后台 subagent——`run_in_background: true` 的子代理会在父进程退出时被终止（Web UI 无此问题）。
- **⚠️ 需要 DSH 环境并手动改 profile patch**：插件以 npm 包 + `insert:` 条目方式挂载，需自行拼装 `catgirl-lite` / `neko-renderer` / `catgirl-economy` 等条目；插件会过滤未安装的初始工具以避免启动失败。
- **⚠️ 人设文案中文单语、`nya` 工具输出随机**：`INTENSITY_TEXT` 固定在 `index.js`；`nya` 用 `Math.random()`，不适合快照测试。
- **⚠️ 关注度低、维护静默**：7 Star / 1 Fork / 1 贡献者，`pushedAt` 2026-09-06 之后无新推送——依赖前建议先看上游是否仍在推进。
- **⚠️ README 中的徽章、相对图片链接已改写为纯文本或 https 绝对链接**；关注度数据为 2026-12-01 快照。

## 什么时候会再看

- 想研究"**把人格 / 展示层从模型上下文里拆出去、改由本地渲染**"这一分层思路时。
- 想参考"**用工具 schema 裁剪 + 按需解锁（`enable_tool`）省 token**"的做法时。
- 想对照 DSH 生态里"**加能力 / 改外观 / 换人格**"三类插件的落点差异时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **宿主框架**：[deepseek-harness：DeepSeek 开源 Agent 框架](deepseek-harness-DeepSeek开源Agent框架.md)——本篇是它的第三方插件；宿主仍处 developer preview，插件需按版本适配。
- **同属"只动界面 / 展示层"的 DSH 插件**：[dsh-client-ui-skin-claude：给 DSH Web 界面换上 Claude 风格皮肤](dsh-client-ui-skin-claude-给DSH-Web界面换上Claude风格皮肤.md)——那篇**重映射设计 token 换配色**；本篇**把人格展示挪到本地渲染层**。两者都尽量不因外观需求污染模型上下文，可对照两种"界面层"做法。
- **同属"给宿主加能力"的插件**：[dsh-pixluna：把 PixLuna 图片能力移植成 DSH 插件的图像工具](dsh-pixluna-把PixLuna图片能力移植成DSH插件的图像工具.md)——可对照"给宿主加一枚工具能力"与"给宿主换一层人格 / 省 token"两种落点。
- **相关对照**：[dsh-context-doctor：只读量化 DSH 每个请求背着的上下文注入物](dsh-context-doctor-DSH上下文注入审计插件.md)——一枚 DeepSeek Harness（DSH）**只读**审计插件：把 `AGENTS.md` 指令链、技能目录、工具 schema、MCP 工具面四项常驻注入物**逐项估成 token 成本**，检测重复段落与被遮蔽…。

## 参考来源

- 仓库主页与 README（核验日期 2026-12-01）：https://github.com/Freakz2z/dsh-catgirl-plugin
- 许可证文件：`LICENSE`（MIT，`Copyright (c) 2026 Freakz2z`）
- 元数据：ungh.cc（repos / files / releases）与 shields.io 徽章，2026-12-01

以上信息核验于 2026-12-01：阅读 `main` 分支 `README.md`、`LICENSE`、文件清单（42 项）与 ungh / shields 元数据。**未 clone、未安装、未运行、未审计源码**，文中功能与技术栈除 README 明确表述外均为文件清单推断或元数据，未经实测。
