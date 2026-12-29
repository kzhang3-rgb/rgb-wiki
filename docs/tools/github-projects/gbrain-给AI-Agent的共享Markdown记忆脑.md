# gbrain：给 AI Agent 的共享、可引用 Markdown 记忆脑（Garry Tan）

> Garry Tan（Y Combinator 负责人）开源的「opinionated」Agent 记忆层：笔记留在磁盘上为纯 Markdown，`[[wikilinks]]` 与 frontmatter 变成带类型的知识图谱边，再建 PGLite / Postgres+pgvector 索引；Claude Code、Codex、Cursor、ChatGPT、OpenClaw、Hermes 等经 MCP 或 CLI 读写同一份带引用的记忆。默认本地零 Key 关键字检索，可自托管可托管（gbrain.io 付费）。

- 状态：草稿
- 最近核验：2026-12-29（读 `master` 分支 README（251 行 / 30,275 字节）、LICENSE、文件清单（20,180 项）、Release 列表、ungh 与 shields 元数据）
- 适用范围：想让多个编码 Agent 共享一份可引用的长期记忆、或想参考「Markdown 为真相 + 可重建索引 + 类型化图谱 + MCP/CLI 双入口」的记忆层设计。**未安装、未运行、未接入任何 Agent、未复现任何基准**。

## 核心结论

- **一句话定位**：README 原话「GBrain gives your AI agents shared, cited memory over plain Markdown.」——在 Claude Code 里记下的决策，可以在 Codex / Cursor / ChatGPT 里经 MCP 或 CLI 取回，回答带引用。
- **三层结构**：磁盘上的 **Markdown 笔记**（真相）→ 同步解析成**带类型的知识图谱**（`[[wikilinks]]` 与 `type:` 等 frontmatter）→ 可重建索引（默认本地 PGLite）。数据库只是索引，不是真相；「Git-backed writes 写回磁盘」，只有 db-only 页面需要靠数据库备份。
- **两条运行路径**：**自托管**（默认本地 PGLite、零 API Key、keyword + typed graph；可选 Postgres + pgvector 加 embedding 做 hybrid，或配 chat key 给 `gbrain think`）；**托管**（gbrain.io，付费，托管 Postgres+pgvector，hybrid + typed graph，原生 HTTPS OAuth）。
- **接入方式**：MCP（`gbrain setup claude-code` / `codex` 一行接好；也支持 Hermes、Cursor 等 stdio 客户端）或 CLI（`gbrain search` / `backlinks` / `get`，以及需要模型的 `gbrain think`）。
- **基准要看清楚**：README 头部最亮眼的 **94.4%（34/36）来自一个尚未发布的检索 harness 原型**；作者自报的**已发布版 v0.60.844.0 在 Postgres 上为 69.4%（25/36）**，无 embedding 的 `query` 66.7%（24/36），关键字 50.0%（18/36）。这是作者自己的合成基准，不是独立评测，也不要把它读成「装上就有 94%」。
- **作者自己说什么时候别用**：笔记或聊天便宜地塞进一个 prompt 窗口、或只需要时间顺序 / 摘要时，直接 grep+read 更合适——gbrain 在事件排序（−12.86 pp）与摘要（−14.60 pp）上不如 grep+read，在 gpt-6.2-sol 的个人笔记召回上也输（67.3% vs 74.5%）。
- **与 ai-memory / claude-mem 的区别**：gbrain 是**被动、带引用的 Markdown 记忆 + 类型化图谱**，由 Agent 主动查；ai-memory 是 git-backed wiki + 单二进制、强调 handoff；claude-mem 走 hooks + observer 的**自动会话压缩**。

## 项目信息

| 项 | 值 |
|---|---|
| 仓库 | `garrytan/gbrain`（<https://github.com/garrytan/gbrain>），描述「Garry's Opinionated OpenClaw/Hermes Agent Brain」 |
| 官网 | <https://gbrain.io>（托管版，付费） |
| 作者 | Garry Tan（README 披露：其运营 Y Combinator；YC 投资了 Particle〔particle-1〕；OpenAI 源自 Sam Altman 曾领导的 YC Research） |
| 许可 | MIT（`LICENSE` 1,066 字节，Copyright (c) 2026 Garry Tan） |
| 主语言 | TypeScript 96.1%（shields），另有约 200 个 `.rs` 文件（`rust-next/` 活跃开发中） |
| 关注度 | ungh：**34,940★ / 5,154 Fork / 136 watchers**；shields：**35k★ / 5.2k Fork / 1.1k 开放 Issue / 138 贡献者**（两源取整口径不同） |
| 活跃 | 创建 2026-04-05，推送 2026-12-28，默认分支 **`master`**（`main` 不存在）；README 称基准取于 12 月 23–24 日 |
| 版本 | `0.x` 频繁发版；ungh 返回 30 条 Release（疑似封顶），最新 **v0.60.890.0**（2026-12-26）；`#stable` 轨道为「经足够时间沉淀（soak）的构建」，文档化 CLI/MCP/page 契约有 **14 天 / 2 个 release** 的废弃窗口 |
| 规模 | ungh 文件清单 **20,180 项**：test 10,320、src 5,210、internal 1,193、behavior-changes.d 711、scripts 533、evals 519、docs 419、skills 257、rust-next 240；`.ts` 15,010、`.md` 2,389、`.json` 1,306、`.rs` 200 |

## 它怎么工作

- **Markdown 为真相**：笔记是磁盘上的 `.md`，`[[wikilinks]]` 与 frontmatter 被解析成类型化图谱边（README 例：`type: person`、`company: "[[companies/acme]]"`）。索引在 PGLite / Postgres 中，可重建；db-only 页面例外，需靠数据库备份。
- **检索**：默认 keyless 本地检索是**关键字检索 + 类型化图谱**；加 embedding Key 走 hybrid（keyword + vector）；README 称图谱、链接、摘要与随附文档都能被纳入检索。
- **综合**：由接入的 Agent 经 MCP 读检索结果自己综合，或在 CLI 用 `gbrain think`（需 `ANTHROPIC_API_KEY` 或 `OPENAI_API_KEY`）。
- **安装（自托管）**：前置 **macOS 或 Linux + Bun 1.4.4+**；`bun install -g github:garrytan/gbrain#stable`；`gbrain setup claude-code`（或 `codex`）会初始化 `~/.gbrain`（PGLite）、接 MCP、加 agent hooks，且可逆。Hermes 见 `docs/mcp/HERMES.md`；Cursor / 其他 stdio 客户端可用 release binary 后手写 MCP 配置（`gbrain init --pglite --no-embedding`、`gbrain serve --surface starter --advertise verbs`）。
- **试用命令**：`gbrain sources demo company-brain`（15 页离线样本脑，不动个人文件）、`gbrain import <md-folder> --no-embed`、`gbrain search "pricing"`、`gbrain backlinks <slug>`、`gbrain get`。
- **托管接入**：`claude mcp add --transport http --scope user gbrain https://gbrain.io/mcp`（或 codex `mcp add --url`）；验证方式是新会话说「Remember…」，再开新会话问。
- **对话存档**：README 提到默认的本地 conversation archive，可用 `gbrain transcripts archive off` 关闭。

## 基准（README 自报，作者在 `garrytan/gbrain-evals` 自测，未独立复现）

- **2,160-trial 合成基准（100,000 条合成记录、36 个任务）**：三个模型各 18/36（50.0%）仅关键字；给旧记录打标 + 沿引用追到纠正的**隔离检索 harness 原型（非已发布版本）**升到 34/36（94.4%，+44.4 pp）。
- **已发布版 v0.60.844.0（Postgres）**：25/36（69.4%）/模型（版本依赖题 7/18 = 38.9%）；付费 Voyage `query` 与 keyless `query` 均 24/36（66.7%，p = 1.000）；关键字检索与无记忆拒答均 18/36（50.0%）。100% 错答源于检索未召回证据。
- **事件 / 摘要**：BEAM-10M 10M token 聊天日志 68.14% vs grep+read 66.78%，但事件排序 −12.86 pp、摘要 −14.60 pp（v0.60.810.0，带付费 embeddings+reranker）。
- **植入假声明（v0.60.883.0，50 条假声明、4 模型）**：gbrain 22/200（11.0%）vs plain Postgres 39/200（19.5%）；Opus 5.6 无差（6 vs 6）；每正确答成本贵 **2.2–4.2×**。
- **Standing questions（240 题、3 模型、v0.60.884.0）**：改动后刷新 pinned 答案，Opus / Gemini 150/150，particle-1 149/150；标出全部 150 条失效句、未误标 810 条。
- **Dedupe（v0.60.883.0）**：77/77 自动链接正确、0/676 lookalike 合并、0/2,106 文件改动（`--db-only`）；但只自动找出 77/436 植入重复（17.7%）；`--apply` 在 Git 仓库会提交 frontmatter 改动，同名且同组织 GitHub 登录的人可能被合并（需先预览）。
- **Startup memory**：90 天列表只装了 2/10 条旧偏好（此前 README 说 5，已更正为漏 8）。
- **仍输的地方**：改名实体 / 变更事实（默认 −7.7 pp；`GBRAIN_F6=1` 仍 −6.2 pp；S3 35.7% vs 55.5%、S4 29.7% vs 53.6%）；聊天能塞进一个 prompt 时无优势；gpt-6.2-sol 个人笔记召回 67.3% vs 74.5%；多步事实历史落后 memory-bank −7.4 pp；两来源冲突时 −16.25 pp。
- **旧结果的口径**：上述旧数字多带**付费 embeddings + reranker**，而新装 `gbrain setup claude-code` 默认**无 embeddings / reranker、工具面更少**，不能直接横比。

## 使用前需要注意

- ⚠️ **基准全是自报，且最容易传播的数字来自未发布原型**：94.4% 是隔离检索 harness，发布版自报 69.4%；本笔记未复现任何一项。
- ⚠️ **`gbrain` 不在 npm**：npm 上的 `gbrain` 包与本项目无关，装错要先卸载；只走 `bun install -g github:garrytan/gbrain#stable` 或 release binary（macOS Apple Silicon / Linux x86-64 glibc，安装前对照 GitHub build provenance 校验 SHA-256）。
- ⚠️ **平台前置**：自托管只列了 **macOS / Linux + Bun 1.4.4+**；Windows 未在 README 前提中列出。
- ⚠️ **隐私与数据外发（README Privacy 要点）**：新装会发**匿名使用计数**（不含姓名 / ID），先通知、最早一天后；欧洲先问；可 `gbrain telemetry off`、`GBRAIN_TELEMETRY=off`、`DO_NOT_TRACK=1` 关闭；后台 release check 为 notify 模式。**keyless 本地检索零模型调用，但接入 Agent 后检索到的段落会经 MCP 交给该 Agent 的模型**；加 embedding 或 chat Key 后会把被索引 / 源文本（含默认本地对话存档）发给所配提供商。托管版笔记存放在 gbrain.io。
- ⚠️ **高频 0.x**：Release 30+，`#stable` 轨道有 14 天 / 2-release 废弃窗口；第一代 Rust engine 已退役归档，`rust-next/` 活跃但无 cutover 日期。
- ⚠️ **并发与备份**：本地 PGLite 单写者，多客户端并发需 Postgres 或 HTTP server；db-only 页面只能靠数据库备份。
- ⚠️ **作者披露**：Garry Tan 个人项目；其运营 Y Combinator，YC 投资 Particle（其基准中出现的 particle-1 模型），OpenAI 与 YC 有历史渊源。读基准时把这层关系纳入考量。

## 什么时候会再看

- 想给多个编码 Agent（Claude Code / Codex / Cursor / ChatGPT / OpenClaw / Hermes）共享一份**可引用、基于纯 Markdown** 的长期记忆。
- 想参考「Markdown 为真相 + 可重建索引 + 类型化知识图谱 + MCP / CLI 双入口」的记忆层设计。
- 对比 Agent 记忆类项目（ai-memory / claude-mem / mnemos-mcp / graph-memory）的取舍时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [ai-memory：跨厂商编码 Agent 的长期记忆服务器](ai-memory-跨厂商编码Agent的长期记忆服务器.md)——同样是「**Markdown 为真相 + 跨厂商 / 多 harness 共享**」的路线：那篇是 git-backed `.md` wiki + 单二进制、默认零 LLM 调用、强调 handoff 与衰减；本篇是 PGLite / Postgres 索引 + 类型化图谱 + MCP/CLI 带引用段落。可对照「Agent 间共享笔记」与「Agent 间交接状态」。
- [claude-mem：给 Agent 跨会话持久记忆的插件](claude-mem-给Agent跨会话持久记忆的插件.md)——同为「给 Agent 跨会话记忆」但机制相反：那篇靠 hooks + observer **自动压缩会话**并注入索引；本篇是**被动的、由 Agent 主动查**的带引用 Markdown 记忆。
- [openclaw：自托管个人 AI 助手](openclaw-自托管个人AI助手.md)——gbrain 自述就是「Garry's Opinionated **OpenClaw / Hermes** Agent Brain」，是本篇宿主助手之一；可对照「助手本体」与「给助手用的记忆层」。
- [hermes-agent：会随你成长的 Agent](hermes-agent-会随你成长的Agent.md)——Hermes 同样在支持名单里，gbrain 可作它的共享记忆外挂。
- [mnemos-mcp：让 AI 拥有自己长期记忆的 MCP 服务器](mnemos-mcp-让AI拥有自己长期记忆的MCP服务器.md) 与 [graph-memory：给 Agent 的知识图谱记忆插件](graph-memory-给Agent的知识图谱记忆插件.md)——前者主打「记 Agent 自己」、后者是 OpenClaw / DSH 的 SPO 摘要记忆插件；可对照「记用户 / 组织知识」与「记 Agent 自己 / 接管上下文」。

## 参考来源

- GitHub 仓库与 README：<https://github.com/garrytan/gbrain>（`master` 分支，251 行 / 30,275 字节）
- 评测仓库（README 引用）：<https://github.com/garrytan/gbrain-evals>
- `LICENSE`：MIT，Copyright (c) 2026 Garry Tan（1,066 字节）
- `docs/ENGINES.md`、`docs/INSTALL.md`、`docs/mcp/HERMES.md`（README 引用，未逐一读取）
- 元数据来源：ungh.cc（`repos` / `releases` / `files`）与 shields.io，2026-12-29 核验

以上信息核验于 2026-12-29：Star / 版本可能变化；**未安装、未运行、未接入任何 Agent、未复现基准、未访问 gbrain.io**。所有功能、命令、默认值与数字均来自 README 与元数据，且基准为作者自报。
