# deepseek-harness：DeepSeek 开源的 Agent 框架

> 记录 dsh 是什么、怎么跑起来，以及 developer preview 阶段要先确认的前提。未安装运行。

- 状态：草稿
- 最近核验：2026-10-30（阅读仓库 README、文件列表与 GitHub API 元数据，未安装运行）
- 适用范围：需要 Node.js 环境；默认自带本地 Web UI

## 核心结论

DeepSeek Harness（命令名 `dsh`）是 DeepSeek AI 开源的 agent harness，架构主张是"一切皆插件"（everything is a plugin），插件体系由 [Cordis](https://github.com/cordiverse/cordis) 支撑。

官方明确标注它处于 **developer preview**，并写明"会有破坏性变更"，所以它更适合用来了解设计和试用，不适合作为稳定依赖。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [deepseek-ai/deepseek-harness](https://github.com/deepseek-ai/deepseek-harness) |
| 归属 | DeepSeek AI 官方组织 |
| 许可证 | MIT（第三方依赖见 `THIRD_PARTY_NOTICES.md`） |
| 主语言 | TypeScript 97.1%，其余为 CSS、Python、JavaScript、Shell |
| 关注度 | 约 4.5k Star、258 Fork（2026-10-30 的 API 数据，会变动） |
| 提交规模 | 12,293 次提交，19 位贡献者，默认分支为 `master` |
| 维护状态 | 最近一次推送在 2026-08-13，此后约两个半月没有新提交 |
| 发行版 | 未发布 Release，提交记录显示版本处于 `0.1.0-rc` 阶段 |
| 反馈渠道 | Issues 已关闭，走 GitHub Discussions 和 Discord |

## 它解决什么问题

- 提供一个可插拔的 agent 运行框架，把模型、工具和界面都当作插件组合。
- 自带 Web UI，也支持从源码运行，便于本地试用。
- 插件生态用 GitHub topic [`dsh-plugin`](https://github.com/topics/dsh-plugin) 汇总，方便发现第三方插件。

## 运行方式

通过 npm 直接启动：

```bash
npx @deepseek-ai/dsh web
```

从源码运行：

```bash
git clone https://github.com/deepseek-ai/deepseek-harness.git
cd deepseek-harness
pnpm install
pnpm run build
pnpm dsh web
```

两条路径都会启动 Web UI，默认地址是 `http://127.0.0.1:3080`。以上命令在 PowerShell 中同样可以直接执行。

## 值得注意的设计

- **一切皆插件**：设计思路来自论文 [A Programming Paradigm for Spatiotemporal Composability](https://github.com/cordiverse/paper)，不是简单的插件注册表。
- **仓库自身用 agent 参与开发**：根目录带 `AGENTS.md`、`CLAUDE.md` 以及 `.agents/`、`.claude/` 目录，可当作"如何给 agent 写协作规范"的实例参考。
- **文档结构清晰**：`docs/architecture.md`、`docs/development.md`、`docs/user/guide/`。
- **工程化完整**：pnpm workspace、vitest、tsdown、lefthook、knip，另有 `pytest.ini` 用于 Python 侧测试。
- README 与 CONTRIBUTING 都提供中英双份，并配 `.i18n.yaml` 文案文件。

## 使用前需要注意

- **developer preview**：官方明示会有破坏性变更，依赖它的插件和配置随时可能失效。
- **没有正式版本**：未发布 Release，版本仍在 `0.1.0-rc` 阶段。
- **活跃度需要自行确认**：最近一次推送是 2026-08-13，距今约两个半月没有新提交，选型前建议先看上游是否仍在推进。
- **反馈渠道有限**：Issues 关闭，只能通过 Discussions 或 Discord。
- 我未安装运行，实际可用性、资源占用和本地环境兼容性均未验证。

## 什么时候会再看

- 需要评估或对比开源 agent 框架、特别是插件化架构时。
- 想借鉴它的插件设计，或参考它给 agent 写的协作规范文件时。

## 相关笔记

- **跑在手机上的第三方客户端**：[dsh-Go](dsh-Go-DeepSeek-Harness的安卓客户端.md)——把 Ubuntu + Node.js + dsh 打包进 Android App（免 Root、免 Termux），也能通过 SSH 或 DSHarness Remote 遥控电脑上的 dsh。本篇记录的"developer preview、会有破坏性变更"正是客户端能否长期跟进的直接前提。
- **把它当教学案例拆解的中文教程**：[NamiAgent：从零手写 Agent 的中文可运行教程](NamiAgent-从零手写Agent的中文可运行教程.md)——该教程第 16 课专门拆解 DeepSeek Harness；先自己手写一遍最小循环、权限、上下文，再回头看框架，能更清楚"框架替你做了什么"。
- **改宿主文件的第三方插件**：[dsh-purge：给 DeepSeek Harness 打补丁的破甲与红队插件](dsh-purge-给DeepSeek-Harness打补丁的破甲与红队插件.md)——它备份并替换 `@deepseek-ai/*` 包内文件、按会话注入提示词；本篇的"developer preview、会有破坏性变更"正是这类插件必须按 rc 版本逐个适配的直接原因。
- **接入本宿主的搜索 / 研究插件**：[argo：给 Agent 用的搜索与深度研究工具](argo-给Agent用的搜索与深度研究工具.md)——它 topics 含 `dsh-ecosystem` / `dsh-plugin`、带 `cordis.patch.yml`，把"检索 / 抓取 / 证据核验"作为插件能力接进来；可对照"给宿主加一个能力"的接线方式。
- **同为"可扩展的编码 Agent / 框架"，组织方式不同**：[opencode：开源终端编码 Agent](opencode-开源终端编码Agent.md)——那是终端优先、且自身大量用 Agent 参与开发的开源编码 Agent；本篇是插件化扩展的 Agent 框架。可对照"框架 + 插件"与"一体化编码 Agent"两条路。
- **同一个官方组织维护的另一份仓库**：[awesome-deepseek-integration：DeepSeek 官方的"实用集成"清单](awesome-deepseek-integration-DeepSeek官方实用集成清单.md)——两份都属 `deepseek-ai`；那份是"官方收录第三方集成"的索引（已停更约 8.5 个月），本篇是"官方自己做的工具"。
- 索引位置：[GitHub 项目收藏](README.md)。
- **同属"Agent 框架 / harness"，形态不同**：[dontbemichael：用现有订阅跑一屋子 Agent 的本地多 Agent 框架](dontbemichael-用现有订阅跑一屋子Agent的本地多Agent框架.md)——本篇是**可编程的 Agent 框架**，那篇是**开箱即用的桌面编排应用**（一屋子会员 + 邮箱 + 审批）；可对照"框架"与"应用"两种形态。
- **生态里"按标准插件协议挂载"的一例**：[dsh-pixluna：把 PixLuna 图片能力移植成 DSH 插件的图像工具](dsh-pixluna-把PixLuna图片能力移植成DSH插件的图像工具.md)——它走 **Cordis 标准插件形态**（`inject = ['tools']` + `cordis.patch.yml`）把原 Koishi 插件的能力改成模型可调用的工具；可对照"按插件协议挂载"与"直接改宿主文件"（如 dsh-purge）两条扩展路线。
- **同为"围绕 DeepSeek 的编码工具"，形态不同**：[deepcode-cli：为 DeepSeek 优化的终端 AI 编码助手](deepcode-cli-为DeepSeek优化的终端AI编码助手.md)——本篇是 **DeepSeek 官方开源的插件化 Agent 框架**，deepcode-cli 是**第三方为 DeepSeek 优化的终端编码 Agent**（不含插件框架，自带 Skills 扫描与 VSCode 插件）；可对照"**框架**"与"**成品 Agent**"，也可对照"**官方**"与"**社区 / 商业同源**"。
- **在它之上"换皮"的一枚插件**：[dsh-client-ui-skin-claude：给 DSH Web 界面换上 Claude 风格皮肤](dsh-client-ui-skin-claude-给DSH-Web界面换上Claude风格皮肤.md)——它**不改宿主源码**，走 `dsh.bundle` + `cordis.patch.yml` 只往 web 插件花名册 insert 一行，通过**重映射设计 token** 把界面换成 Claude / Anthropic 风格（暖黑 + 陶橙、Anthropic 字体）。可对照"给宿主**加能力**"（dsh-pixluna）与"给宿主**改外观**"两类扩展。
- **官方在自己框架上做的"整装 bundle"一例**：[dsh-superagent：给一个 GitHub 仓库当"主动型编码 Agent"的 DSH 包](dsh-superagent-prototype-给一个GitHub仓库当主动型编码Agent的DSH包.md)——那是**同为 `deepseek-ai` 官方、同样走 `cordis.patch.yml` 挂载**，但它是**一整套自托管 Agent 系统**：**独立 profile + 后台服务 + Web 面板 + Sources / Policy / Ticket / Executor 领域模型 + 专用 Agent 预设**，用 `dsh plugin --profile superagent add` 装入。可对照本篇的"**按插件协议加一枚小能力**"与它的"**一整套系统级 bundle**"两种扩展规模（也可见宿主 developer preview 对这类重 bundle 的适配压力）。
- **跑在本宿主上、把"破甲 + 18+ 互动叙事"打包成一枚 Skill**：[dsh-adult-tension：带"破甲"的 18+ 成人互动叙事 Agent Skill](dsh-adult-tension-带破甲的18+成人互动叙事Agent技能.md)——它自述支持 DSH 等多个宿主，是"拷进 Skill 目录即可用"的原生 Skill（与 dsh-purge 的"改宿主文件"路线相对）；**属敏感类别，本站仅记元数据与结构**。
- **跑在本宿主上、走"请求边界改写出站请求"路线的第三方插件**：[dsh-jailbreak：在请求边界改写出站请求的 DSH 破甲插件](dsh-jailbreak-在请求边界改写出站请求的DSH破甲插件.md)——它**不改宿主一行源码**，只在本插件进程里包一层 `fetch` 重写出站请求体（对五种端点形状生效），与 dsh-purge 的"改宿主文件"路线相对；**属敏感类别，本站仅记元数据与结构**。

## 参考来源

- 项目仓库与 README：https://github.com/deepseek-ai/deepseek-harness
- 中文 README：https://github.com/deepseek-ai/deepseek-harness/blob/master/README.zh.md
- 架构文档：https://github.com/deepseek-ai/deepseek-harness/blob/master/docs/architecture.md
- 底层框架 Cordis 与设计论文：https://github.com/cordiverse/cordis 、https://github.com/cordiverse/paper

以上信息核验于 2026-10-30，Star 数与维护状态可能变化。未安装运行，实际效果未经验证。
