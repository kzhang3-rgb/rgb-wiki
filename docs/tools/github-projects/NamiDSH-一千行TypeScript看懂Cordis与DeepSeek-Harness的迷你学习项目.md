# NamiDSH：一千行 TypeScript 看懂 Cordis 与 DeepSeek Harness 的迷你学习项目

> `aa1143/NamiDSH` 用约 680 行迷你 Cordis + 11 个包的迷你 DSH + 网页 Agent，复刻 DSH 的“一切皆插件”骨架：依赖注入、异步加载、错误隔离、热插拔与 5 种事件。MIT、300★、56 文件、零运行时依赖；是学习玩具而非官方 DSH，README 的“与真 Cordis 行为一致”仅指 14 个兼容测试场景。

- 状态：草稿
- 最近核验：2026-12-29（读 `main` 分支 `README.md` 前段（6,424 字符）、`package.json`、ungh 文件清单（56 项）、元数据；**未克隆、未 npm install、未启动网页 Agent、未运行 14 个兼容测试，也未与当前 DSH 源码逐文件比对**）
- 适用范围：Node.js 22.18+ 直接运行 TypeScript 的学习项目；配套文章在 `docs/` 与作者站点 namiai.tech；用 DeepSeek 或离线模拟

## 核心结论

- **它是什么**：`aa1143/NamiDSH` 是“迷你版 DeepSeek Harness（DSH）”：README 称 DSH 有百万行代码，直接读吃力，但骨架是底层 Cordis 插件“主板”+ 模型/工具/会话/提示词/Agent 循环等插件；项目把骨架按原样缩小，适合先理解 DSH 架构再读真源码。
- **迷你 Cordis**：约 **680 行 TypeScript**，文件结构、API、插件写法与真 Cordis 一一对应，保留 DSH 用到的核心功能：依赖注入、异步加载、错误隔离、热插拔、5 种事件；作者称 **14 个测试场景**（`tests/compat.ts`）同时跑迷你版与 DSH 里的真 Cordis，输出逐行一致。
- **迷你 DSH**：**11 个包**，名字与职责对应 DSH 同名包，使用同样的 `class Xxx extends Service` + `static inject` 写法；`pnpm start`（README 写 `npm start`）起网页 Agent 即可对话，可接 DeepSeek，没有 API Key 也能离线跑；**零运行时依赖**，Node.js 22.18+ 直接执行 TS，无编译、无框架。
- **热度与体量**：ungh **300 Star / 41 Fork / 0 关注**；shields **339 Star / 44 Fork / 0 open Issue / 1 contributor / MIT / 顶层语言 93.2% / last_commit=november**；创建 2026-11-05，元数据更新 2026-12-04、最后推送 2026-11-05；**56 项文件**（`.ts` 23、`.json` 16、`.md` 8、`.png` 3、无扩展名 2、`.yml`/`.html`/`.gif` 各 1），`packages/` 32、`docs/` 7、根 6、`assets/` 5、`apps/` 3、`tests/` 2、`.github/` 1；**0 Release**；`package.json`：`nami-dsh` 0.1.0，private，type module，license MIT，devDeps `@types/node`、`typescript`。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [aa1143/NamiDSH](https://github.com/aa1143/NamiDSH) |
| GitHub 描述 | 对照 DeepSeek Harness 的迷你学习项目：迷你版 Cordis + 迷你版 DSH + 网页端 Agent |
| 许可 | **MIT**（根 `LICENSE`、`package.json`、README 徽章一致） |
| 主语言 | TypeScript（`.ts` 23；shields 顶层语言 93.2%） |
| 统计（ungh） | **300 Star / 41 Fork / 0 关注**；shields：**339 Star / 44 Fork / 0 open Issue / 1 contributor** |
| 创建 / 更新 / 推送 | **2026-11-05T06:10:10Z / 2026-12-04T07:31:40Z / 2026-11-05T13:03:00Z** |
| 默认分支 / Release | `main`；**0 Release** |
| 文件清单 | **56 项（ungh 下界）**：`packages/`（32）、`docs/`（7）、根目录 6、`assets/`（5）、`apps/`（3）、`tests/`（2）、`.github/`（1）；`.ts` 23、`.json` 16、`.md` 8、`.png` 3、`.gif` 1、`.html` 1、`.yml` 1 |
| 包信息 | `nami-dsh` 0.1.0，private，ESM，MIT；无 runtime dependencies；devDeps `@types/node`、`typescript`；README 环境徽章 Node.js 22.18+、TS 5.x |

## 功能与形态

**（一）以“拆机”方式理解 DSH。** README 配套文章按主题拆解：01 一切皆插件、02 插件与 Context、03 Fiber 插件的一生、04 服务与依赖注入（`ctx.llm` 从哪来）等；每篇文章对应 `packages/` 里的真实代码文件；配图 GIF 显示“问现在几点”在插件间流转。作者还提供可视化站 namiai.tech/dsh/ 与拆机文章。

**（二）迷你 Cordis 的行为对齐。** 约 680 行实现 DI、异步加载、错误隔离、热插拔、五种事件；`tests/compat.ts` 的 14 个场景在迷你版和 DSH 内真 Cordis 上同时执行并比对输出；这种“可对照测试”比只写博客更有说服力，但只覆盖 14 场景，不等于完整兼容。

**（三）迷你 Agent 包与网页端。** 11 个包对应 DSH 的 `packages/*`，涵盖模型/工具/会话/提示词/循环等职责（README 有“一棵插件树”与对应关系表）；`apps/`（3 项）提供网页端 Agent，`npm start` 后浏览器对话，可用 DeepSeek API（默认 BASE_URL `https://api.deepseek.com`、MODEL `deepseek-v4-flash` 等环境变量），无 key 时离线模式演示。

**（四）零依赖 + 直接运行 TS。** 依赖 Node 22.18+ 的类型剥离能力，无需构建链和框架；仓库有 GitHub Actions 测试徽章、`.github/` 1 项。无 Release、无 DSH 发布物，纯学习源码。

## 使用前需要注意

- **⚠️ 教学玩具 ≠ 官方 DSH**：README 明确是“对照 DeepSeek Harness 的迷你学习项目”，11 个包/约千行代码只保留骨架；工具生态、权限/沙箱、模型供应商、性能与安全边界不可与真实 DSH 等同；“14 个兼容测试一致”仅覆盖那些场景。
- **⚠️ 版本漂移**：项目 2026-11-05 最后推送，DSH 本体迭代很快；README 对照的 DSH 包/API 可能已变化，想“逐文件对应”时应锁定作者当时的 DSH commit/版本，不保证对最新 DSH 开箱可用。
- **⚠️ 单贡献者、无 Release、小生态**：1 位 contributor、0 open Issue、300★、0 Release；遇到问题只能读源码/提 Issue；`package.json` 标 private，不适合直接作为依赖/生产发布。
- **⚠️ 模型与 API Key**：接 DeepSeek 需配置 API Key，可能产生费用并把对话发到云端；离线模式只演示“无 Key 也能跑”，不代表真实模型质量；不要把真实密钥写进仓库/截图。
- **⚠️ 未实测**：未安装依赖、未运行 `npm start`、未跑兼容测试、未验证网页 Agent 或离线模式；Node 22.18+ 的 TS 直跑在用户环境的兼容性未测。

## 什么时候会再看

- 想以最小可读代码理解 DSH/Cordis 的“插件框架 + Agent 循环 + 服务注入”架构时。
- 准备写自己的 Agent/插件框架，需要参考 DI、Fiber 生命周期、事件与迷你测试兼容方案时。
- 需要给团队做“从零读懂工业级 Agent”培训材料时。

## 相关笔记

- [返回 GitHub 项目收藏索引](README.md)
- [GenericAgent：约 3 千行种子代码的自进化全能 Agent 框架](GenericAgent-约3千行种子代码的自进化全能Agent框架.md)——同样以「小内核」为卖点，但 NamiDSH 是还原 DSH 插件/DI 骨架的教学实现，GenericAgent 是自进化、系统控制的自治 Agent；可对照「可读骨架」与「自治能力」。

## 参考来源

- [aa1143/NamiDSH（GitHub）](https://github.com/aa1143/NamiDSH)
- [项目 README](https://github.com/aa1143/NamiDSH/blob/main/README.md)
- [配套文章可视化站](https://namiai.tech/dsh/)
- [ungh.cc 仓库元数据](https://ungh.cc/repos/aa1143/NamiDSH)

> 核验说明：以上基于 2026-12-29 的 README 前段、package.json 与 ungh / shields 快照；未安装、未运行测试或对比最新 DSH 源码，兼容性与行为一致性均未独立验证。
