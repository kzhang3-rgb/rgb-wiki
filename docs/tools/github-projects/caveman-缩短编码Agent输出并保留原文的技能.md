# caveman：让编码 Agent 少说少读、原文可还原的 Skill 与本地代理

> 一句话概括它的取舍：**让编码 Agent"说少、读少"，但代码保持精确、被压缩的原文随时可还原**（描述原文：shorter answers, smaller tool output, every original recoverable）。它由**一个 Skill（改 Agent 的说话方式）+ 一个本地代理（缩减 Agent 读到的工具输出）**组成，装一次即对 30+ 个 Agent 生效。**本笔记未安装、未运行、未复现任何一组基准。**

- 状态：草稿
- 最近核验：2026-11-27（阅读 `main` 分支 `README.md`（24,104 字符）、文件清单（1,885 项，ungh 下界）、许可信息（README 声明整仓库 Apache-2.0，旧版本与第三方声明见 `LICENSING.md`）、ungh.cc / shields.io 元数据；**未安装、未运行 `npx @caveman-ai/cli`、未接入任何 Agent、未复现任何基准**）
- 适用范围：日常用 Claude Code / Codex / Gemini CLI / OpenCode 等编码 Agent、**想省 token 与成本**的开发者；需 **Node.js 22.13+**（仅装 Skill 则 Node 18+）

## 核心结论

**项目自述（事实）**：

- 官方描述（API 原文）：**"why use many token when few token do trick. Skill + local proxy for coding agents: shorter answers, smaller tool output, every original recoverable."**
- 一键安装：**`npx @caveman-ai/cli@latest`**，需 **Node.js 22.13+**，支持 **Mac / Linux / Windows**，装后本机 **30+ 个 Agent**（Claude Code、Codex、Gemini CLI、OpenCode 等）都被"caveman 化"。
- 4.0 起把能力拆成**"六块石头"，默认全开、各带开关**：**Say less**（回答更短）、**Read less**（压缩日志/JSON/CSV/测试输出等工具输出）、**Auto**（按问题选模型与 effort）、**Blocks**（code mode，把脚本留在仓库复用）、**Waste fixes**（`caveman learn` 找浪费并修）、**Browse**（网页压缩）。
- README 自述的量化结果：**Read less 每会话输入 token 减少 33.2%**、**Auto 成本为 Opus 在 xhigh 下的 0.46×（interim）**、**Blocks 让一次测试运行从 397 token 降到 76** 等。
- README 引述第三方：**Adobe Research 论文（CAVEWOMAN）、JetBrains 的 A/B 测试、Elasticsearch Labs 的改造**。
- 许可：**整仓库 Apache-2.0**；**"Caveman"与石头 logo 是商标**。

**我的判断（未经实测）**：

- 它的核心主张（"缩短不丢语义、原文可还原"）**方向可信、边界诚实**——README 自己单列了 "Honest numbers"、把多项结果标为 **interim / 区间跨越零 / 未测量**，甚至保留"`grep-defs` 反而不如裸 grep"这类对自己不利的行；**但这些数字本笔记均未复现**（自述 / 未复现）。
- **最大成本是"它会改写你本机多个 Agent 的配置"**：装完 `claude`、Codex、Gemini CLI 等都变成"caveman 的"，这既是省 token 的前提，也是最需要事先知情的一点。
- **Auto 把部分上下文发往 Caveman Cloud**，与"纯本地"不是一回事；README 对"发什么"列得较细，但**需登录才启用**。
- 项目**很新**（2026-04-04 创建）、**迭代极快**（核验日 Release 已达 30 条上限），README 与行为可能快速变动。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [JuliusBrussee/caveman](https://github.com/JuliusBrussee/caveman)（规范名与输入一致） |
| 描述（API） | why use many token when few token do trick. Skill + local proxy for coding agents: shorter answers, smaller tool output, every original recoverable. |
| 许可证 | **Apache-2.0**（整仓库；旧版本与第三方声明见 `LICENSING.md`） |
| 关注度 | **122,972 Star / 7,192 Fork / 263 关注**（ungh，2026-11-27） |
| 开放 Issue / 贡献者 | 58 开放 Issue / 111 贡献者（shields.io，2026-11-27） |
| 创建 / 最近推送 | **2026-04-04 创建（较新）** / 2026-11-26 推送 |
| 默认分支 / Release / 文件数 | `main` / 30 Release（**达 ungh 30 条上限，视为"至少 30"**），最新 v4.2.0（2026-11-22）/ 文件清单 1,885 项（ungh 下界） |
| 形态 / 分发方式 | Skill（技能文件）+ 本地代理（`npx @caveman-ai/cli` / npm 包 `@caveman-ai/cli`）；另有独立的 Caveman Cloud 产品 |
| 安装要求 | **Node.js 22.13+**（运行时）；仅装 Skill 需 Node 18+ |
| 语言 | 顶层语言占比 49.7%（shields.io，**未核实语言名**） |

## 功能与形态

**两根支柱**：README 把工具拆成 **Skill（"voice"，改 Agent 的回答方式）** 与 **本地代理（"read less"，缩减 Agent 读到的工具输出）**。前者说"少说"，后者说"少读"，两者都对**代码/命令/路径/报错保持原样**，且**被压缩的原始文件留在你磁盘上、Agent 可随时取回**。

**"六块石头"（4.0 起，默认全开、各带开关）**（README 自述）：

- **Say less**：Agent 回答更短（caveman voice），代码保持精确。
- **Read less**：在模型读到之前，压缩日志、JSON、CSV、测试输出等工具输出；README 称每会话输入 token 减少 **33.2%**。
- **Auto**（新）：按每个问题选择模型与 effort；README 的 interim 测试称成本为 Opus 在 xhigh 下的 **0.46×**。
- **Blocks**（新）：code mode——把 Agent 写的脚本留在仓库里复用；示例里一次测试运行 token 从 **397 降到 76**。
- **Waste fixes**：`caveman learn` 找出 token 去向并逐个修；新增"暂停时保持 prompt cache 热"。
- **Browse**：把网页压成给 Agent 看的精简版。

**"voice"的回答规则**（README 自述）：先给结论；一句一个意思（基于 ASD-STE100 受控英语）；不丢语义（否定词不能删）；payload 原样；不演"me think"；遇到安全警告 / 不可逆操作 / 困惑用户时改用完整句子；**从不改写你的 prompt**（README 引研究称改写 prompt 会适得其反）。

**命令与入口**：终端命令 `caveman claude / status / on / login / learn / trial / shrink / convert / stats / doctor` 等；Agent 内 slash 命令（`/caveman`、`/ultracave`、`/megacave`、`/caveman-review`、`/caveman-compress` 等）；**只要 Skill 可单独装**（`npx skills add JuliusBrussee/caveman -g`）。另有面向"你自己要发布的 Agent"的 **Caveman Cloud**（可观测 / 评测 / 自动优化）。

**仓库结构**：文件清单顶层含 `packages/`（464 项）、`proxy/`（458 项）、`engine/`（282 项）、`tests/`、`skills/`、`docs/`、`extension/`、`mcp/`、`browse/`、`integrations/`、`evals/` 等——**印证"Skill + 代理 + 引擎 + 评测"的多部件结构**。

## 使用前需要注意

- **⚠️ 性能数字几乎全是自测或转引**：README 自己标注 interim、区间跨越零、`grep-defs` 反而更差、"harness 未公开"等；**本笔记未复现任何一项**，引用时请保留这些限定。
- **⚠️ 安装会改你本机多个 Agent 的配置**：`npx @caveman-ai/cli@latest` 会"找到你的 Agent 与登录、展示它改了什么"，之后 `claude`、Codex、Gemini CLI 等都成"caveman 的"——**会改变你日常工具的行为**；README 给了卸载方式。
- **⚠️ Auto 需登录，且会把内容发往 Caveman Cloud**：README 明确列出 Auto 会发送当前提问（含 CLAUDE.md / memory / @ 附带的文件）、上一问、上次回复结尾、工具名、effort 等；可用 `caveman off routing` 停。
- **⚠️ CLI 默认发送遥测**：README 称发送命令、token 数、随机安装 ID、OS、IP 等（**声明不含 prompt / 代码 / 路径 / 脚本**）；用 `caveman telemetry off` 或 `DO_NOT_TRACK=1` 关闭。
- **⚠️ 版本与依赖**：需 **Node.js 22.13+**；npm 12+ 会拦 git 安装，旧一行命令可能失败；**Blocks 仍是预发布**（README 标 v0.1.0-rc.5，仅 Python、无沙箱）。
- **⚠️ 许可与商标**：整仓库 **Apache-2.0**，旧版本与第三方声明见 `LICENSING.md`；**"Caveman"与石头 logo 是商标**，fork / 发布时注意归属。
- **⚠️ 项目很新且迭代快**：2026-04-04 创建，README 自述"始于 2026 年 4 月的玩笑"；核验日已 30 Release，**行为与文档可能快速变动**。
- **⚠️ 未安装、未运行、未复现**：上述能力、命令、隐私与基准**均来自 README、`LICENSING.md` 引用与元数据**；语言占比仅百分比，**语言名未核实**。

## 什么时候会再看

- 觉得编码 Agent 的**回答啰嗦、工具输出（日志 / JSON / 测试结果）过长**，想在不改代码的前提下省 token 时。
- 想参考"**Skill（voice）+ 本地代理（压缩输入）+ 模型/effort 路由（Auto）**"这种"不用换 Agent、只加一层"的省 token 组合时。
- 想评估"**让 Agent 说话更短会否伤质量**"这一命题时——README 收了 Adobe / JetBrains / Elastic 的第三方结果，可作争论素材（**但需自行核实原论文 / 博客**）。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **都在"管编码 Agent 的 Token 与成本"，落点相反**：[codeburn：本地追踪 AI 编码 Token 用量与成本](codeburn-本地追踪AI编码Token用量与成本.md)——那边是**事后计量**你已消耗的 Token 与成本（看清花了多少），本篇是**事前压缩**（让 Agent 少说少读）来省 Token（从一开始就少花）；两篇正好是成本控制的两端。
- **都涉及"改变编码 Agent 的请求走向"**：[free-claude-code：把编码 Agent 路由到免费模型的工具](free-claude-code-把编码Agent路由到免费模型的工具.md)——那边的省钱靠**换到免费模型**，本篇的 Auto 靠**按任务难度选模型与 effort**；可对照"换供应商"与"调配用量"两种省法。
- **都是"给编码 Agent 加一层本地增强"**：[mnemos-mcp：让 AI 拥有自己长期记忆的 MCP 服务器](mnemos-mcp-让AI拥有自己长期记忆的MCP服务器.md)——那篇给 Agent 补**记忆**（记住做过什么），本篇给 Agent **减输出与输入**（说少、读少）；可对照"给 Agent 补一块能力"的两种方向。

## 参考来源

- GitHub 仓库：<https://github.com/JuliusBrussee/caveman>
- 官网：<https://caveman.so/>
- 原文：`README.md`（24,104 字符）；`LICENSING.md`（许可与第三方声明，README 引用）
- 元数据来源：ungh.cc 与 shields.io，2026-11-27 核验

以上信息核验于 2026-11-27：Star / 版本可能变化。**未安装、未运行 `npx @caveman-ai/cli`、未接入任何 Agent、未复现任何基准**；所有功能、命令、隐私边界与量化结果均来自 README、`LICENSING.md` 引用与元数据。
