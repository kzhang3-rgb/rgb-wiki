# deepcode-cli：为 DeepSeek 优化的终端 AI 编码助手

> 记录这个"专为 `deepseek-v4` 模型优化的终端 AI 编码助手"：`npm install -g @vegamo/deepcode-cli` 后运行 `deepcode`，配置 `~/.deepcode/settings.json`（`BASE_URL` / `API_KEY` / `MODEL`），支持深度思考、推理强度控制、Agent Skills 与 MCP。第一句先记三件事：**它把自己定位成"只为 DeepSeek 调优的 harness"（用上下文缓存与思考模式降本增效）**；**它绑定一个可选的商业订阅（DeepCode Plus），并同源提供 VSCode 插件**；**MIT、TypeScript 88.4%、2026-04 创建、2.2k★，迭代很快（最新 `v0.7.0`）**。

- 状态：草稿
- 最近核验：2026-11-24（阅读 `main` 分支 `README.md`、`README-zh_CN.md`、`README-en.md`、`LICENSE`（1,064 字节）、`RELEASE.md`、文件清单（400 项）、ungh.cc / shields.io 元数据与 Release 列表；**未 clone、未 `npm install`、未运行、未接任何模型或 MCP**）
- 适用范围：**Node.js**（npm 全局安装）；需自备 **DeepSeek（或任何 OpenAI 兼容）API Key**；VSCode 插件与 CLI **共享同一配置文件** `~/.deepcode/settings.json`

## 核心结论

**项目自述（事实）**：描述为 `Deep Code 是专为 deepseek-v4 模型优化的终端 AI 编码助手，支持深度思考、推理强度控制以及 Agent Skills。` 一句话——**一个把"某个模型家族（DeepSeek）"调优到极致的终端编码 Agent**：安装为 npm 全局包，在任意项目目录运行 `deepcode` 即可启动。

**四个最该记住的点：**

1. **"只为 DeepSeek 调优"是它的核心论点，而非单纯营销。** README 引用 Armin Ronacher 的《Better Models: Worse Tools》，主张**工具 schema 并不中立**——模型会继承训练 / 强化学习里形成的工具使用习惯，可能在某个 harness 里很强、换一套工具形态就不稳；因此 Deep Code 选择**只为 DeepSeek 量身调优**。它借 **上下文缓存（KV cache）**降成本、**原生支持思考模式与推理强度**（`thinkingEnabled`、`reasoningEffort`）。
2. **配置与接入很"轻"。** 只需 `~/.deepcode/settings.json`，`env.MODEL` / `env.BASE_URL` / `env.API_KEY` 三项起步；配置支持**多层级优先级与环境变量**。**任何 OpenAI 兼容接口都能接**（README 的 FAQ："是否支持 Coding Plan？只要把 `BASE_URL` 配成 OpenAI 兼容地址"）。支持的模型点名列了 `deepseek-flash`（即 V4.1 Flash）、`deepseek-v4-pro`、`deepseek-v4-flash`、`deepseek-v4-flash-vision-exp`。
3. **它有一套完整的 CLI 交互面。** 斜杠命令包括 `/new`、`/resume`、`/fork`、`/continue`、`/compact`、`/copy`、`/model`、`/experimental`、`/permissions`、`/raw`、`/init`（生成 `AGENTS.md`）、`/skills`、`/mcp`、`/undo`、`/exit`；**Skills 按优先级扫描** `./.deepcode/skills/`、`./.agents/skills/`、`~/.deepcode/skills/`、`~/.agents/skills/`（含**跨客户端互操作**路径）；**MCP** 在 `settings.json` 配 `mcpServers`、用 `/mcp` 查看；**权限**为细粒度策略（Shell / 读写文件 / 访问网络前可设"始终允许 / 始终询问 / 拒绝"，**不是只有 YOLO**）；图片方面 `deepseek-flash` 可直接读图或粘贴，非多模态模型走 `UnderstandImage` 工具，另有 `filesApiEnabled` 改走 **DeepSeek Files API**。
4. **有商业侧，但本体是 MIT。** 可选的 **DeepCode Plus 订阅**提供模型套餐与"图片理解 / 联网搜索 / 图片生成 / 视频生成"等增强（中文站与国际站各一），README 强调"**完全可选**，不订阅也能用"。另有功能完整的 **VSCode 插件**（Marketplace 上 `vegamo.deepcode-vscode`），与 CLI 共享配置文件。

**我的判断（未经实测）**：它走的是与"模型中立"相反的路——**把一个模型家族调透**，这在"harness 影响模型表现"被反复讨论的当下是个合理的赌注。工程上它把当下 CLI 该有的东西（Skills / MCP / 权限 / 上下文压缩 / `/undo`）都对齐了，门槛也低。需要注意的两点：**一是它和某个商业订阅（DeepCode Plus）同源**，要有"免费本体 + 付费增强"的心理预期；**二是它仍是 `0.x` 且迭代极快**（2026-04 创建，半年到 `v0.7.0`、84 个开放 Issue）。README 引用的效果对比来自**第三方自评基准**（见下），我未复现。所有功能与描述**均照录 README，我未 clone、未安装、未运行**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [lessweb/deepcode-cli](https://github.com/lessweb/deepcode-cli) |
| 描述 | `Deep Code 是专为 deepseek-v4 模型优化的终端 AI 编码助手，支持深度思考、推理强度控制以及 Agent Skills。` |
| 官网 | <https://deepcode.vegamo.cn/>（另有 DeepCode Plus 订阅页与国际站） |
| 许可证 | **MIT**（根 `LICENSE`，1,064 字节，`Copyright (c) 2026 lessweb`） |
| 分发 | npm 包 **`@vegamo/deepcode-cli`**（`npm install -g`）；VSCode 插件 `vegamo.deepcode-vscode` |
| 主语言 | **TypeScript 88.4%**（shields.io `languages/top`，2026-11-24） |
| 关注度 | **2,187 Star / 228 Fork / 14 关注**（ungh.cc，2026-11-24）；shields 报 2.2k Star / 229 Fork |
| 开放 Issue / 贡献者 | **84 开放 Issue**、**20 贡献者**（shields.io，2026-11-24） |
| 维护状态 | **2026-04-28 创建**；`pushedAt` 2026-11-13、`updatedAt` 2026-11-18（ungh）；`last-commit` 徽章 "today"；**活跃、迭代快** |
| 默认分支 | `main` |
| 发行版 | **27 Release**（未达 ungh 30 条上限；密度高，最新 `v0.7.0` 2026-11-13；前序 `v0.6.0` 2026-11-09、`v0.5.2` 2026-11-05、`v0.5.1` 2026-11-04、`v0.5.0` 2026-11-02 …） |
| 体积 | **400 文件**（ungh 文件清单，属下界） |
| 仓库根目录要点 | `README.md` / `README-zh_CN.md` / `README-en.md`、`LICENSE`、`RELEASE.md` / `RELEASE_en.md`、`package.json`、`package-lock.json`、`tsconfig.json`、`eslint.config.mjs`、`.env.example`；另有 `docs/`（`configuration.md`、`architecture.md`、`mcp.md`、`notify.md`、`permission.md` 等） |

## 使用前需要注意

- **⚠️ API Key 明文存在 `~/.deepcode/settings.json`。** README 的配置示例直接把 `sk-...` 写进 JSON；请按本机文件权限自行保护，并注意该文件会与 VSCode 插件共享。
- **⚠️ 它会真实改文件 / 跑命令，权限需显式配置。** README 说内置细粒度权限，可在 Shell / 读写文件 / 访问网络前确认（"始终允许 / 始终询问 / 拒绝"），并非只有 YOLO；但**默认策略与各范围的具体行为需按 `docs/permission.md` 核对**，重要目录请先备份。
- **⚠️ 存在可选的商业订阅与同源生态。** **DeepCode Plus** 是第三方订阅（提供模型套餐与图片 / 视频等增强），**完全可选**；README 把 "Coding Plan" 解释为"配一个 OpenAI 兼容接口即可"。评估时请把"开源本体"与"商业增强 / 订阅"分开看。
- **⚠️ 联网搜索与图片处理要留意数据去向。** README 说可开启 DeepSeek 官方网页搜索（`deepseekSearchApiEnabled`）或自定义搜索脚本；**图片默认以 base64 内联发送给模型**（启用 `filesApiEnabled` 后改走 DeepSeek Files API）。这些都会**把内容发往所选服务商**。
- **⚠️ 第三方自评基准，我未复现。** README 引用 [deepcode-qrcode-benchmark](https://github.com/qorzj/deepcode-qrcode-benchmark)，称在某真实 Python 需求上"Deep Code + DeepSeek + `/plan`"相较"Claude Code + DeepSeek"有优势——这是**他人项目自评**，不能当独立结论。
- **⚠️ 版本仍 `0.x`、迭代快、开放 Issue 多（84 个）。** 行为与配置项可能变动，**升级前建议先读对应 Release 说明**（仓库有 `RELEASE.md`）。
- **⚠️ README 的 VSCode 插件链接指向本仓库**（README 内的一个笔误 / 占位），实际插件在 Marketplace 的 `vegamo.deepcode-vscode`；抓取时注意。
- **⚠️ 本笔记只读 README / LICENSE / 元数据，未 clone、未安装、未运行、未接任何模型或 MCP**；Star / Fork / Issue / 贡献者等数字为 2026-11-24 快照。

## 什么时候会再看

- 想用 **DeepSeek** 做终端编码，并希望 harness **为 DeepSeek 专门调优**（成本 / 思考模式 / 工具形态）时；
- 想参考"**上下文缓存 + 思考强度控制 + Skills / MCP + 细粒度权限**"这套现代 CLI 编码助手的设计时；
- 想比较"**专精单模型家族**"与"**模型中立多接入**"两条路线（见"相关笔记"）时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [opencode](opencode-开源终端编码Agent.md)：同为**终端编码 Agent**；opencode 更**模型中立**，本篇则**只为 DeepSeek 调优**——可对照"中立"与"专精"两种取向。
- [aimux](aimux-用Rust写的统一LLM接入层.md)：那是**把多个模型统一接入的中间层**；本篇反其道而行，把"某一个模型家族"调透。
- [deepseek-harness](deepseek-harness-DeepSeek开源Agent框架.md)：同为 DeepSeek 相关 Agent 工具；本篇是**第三方终端 CLI**（且绑定可选商业订阅），那是 **DeepSeek 官方开源框架**。

## 参考来源

- 项目仓库与 README：https://github.com/lessweb/deepcode-cli ；README 原始文件：https://raw.githubusercontent.com/lessweb/deepcode-cli/main/README.md
- 英文 / 中文 README：https://raw.githubusercontent.com/lessweb/deepcode-cli/main/README-en.md 、https://raw.githubusercontent.com/lessweb/deepcode-cli/main/README-zh_CN.md
- 许可证（MIT，Copyright (c) 2026 lessweb）：https://raw.githubusercontent.com/lessweb/deepcode-cli/main/LICENSE
- 配置 / 架构 / MCP / 权限 / 通知说明：仓库 `docs/` 下 `configuration.md`、`architecture.md`、`mcp.md`、`permission.md`、`notify.md`
- npm 包：https://www.npmjs.com/package/@vegamo/deepcode-cli ；官网：https://deepcode.vegamo.cn/
- 元数据 / Release / 文件清单（ungh.cc 镜像）：https://ungh.cc/repos/lessweb/deepcode-cli 、https://ungh.cc/repos/lessweb/deepcode-cli/releases 、https://ungh.cc/repos/lessweb/deepcode-cli/files/main
- 徽章（许可 / Star / Fork / Issue / 贡献者 / 主语言 / 创建时间）：https://img.shields.io/github/license/lessweb/deepcode-cli.json 等

以上信息核验于 2026-11-24。未 clone / 未安装 / 未运行 / 未接任何模型或 MCP。
