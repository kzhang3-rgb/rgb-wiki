# qmd：端上（on-device）混合检索的本地搜索引擎

> 一句话值得记住的取舍：它是 **Shopify 创始人 Tobi Lütke 放出的"本地（all local）文档搜索引擎"**——把 **BM25 全文检索 + 向量语义检索 + LLM 重排**三条路**全部跑在你自己的机器上**（经 **`node-llama-cpp` + GGUF** 加载三个本地模型），给 **Markdown 笔记 / 会议记录 / 文档 / 知识库**建一个 **SQLite 索引**，对外只暴露**一个 CLI + 一个 MCP 服务器**。它的卖点不是"更强的模型"，而是"**检索这条链路不出本机、又能被 Agent 直接调用**"。

- 状态：草稿
- 最近核验：2026-12-01（阅读 `main` 分支 `README.md`（约 1795 行）、`LICENSE`、文件清单（329 项）与 ungh / shields 元数据；**未 clone、未 `npm install`、未运行任何命令、未下载任何 GGUF 模型、未复现任何检索质量或速度数字、未审计源码**）
- 适用范围：想给**本地文档 / 笔记 / 会议记录**加一层**可被 Agent 调用**的检索能力（且希望**数据不出本机**）的读者；想参考"**BM25 + 向量 + 重排**如何用 **RRF 融合 + 位置感知混合**拼成一条可运行的本地管线"的工程师；想研究一个**高星 TypeScript 项目**如何组织（含 **TLA+ 形式化测试**、**自研 oxlint 规则**、**查询扩展微调数据与脚本**）的人

## 核心结论

**事实：它是什么。** 仓库 `tobi/qmd`，README 标题 **`QMD - Query Markup Documents`**；description 为 `mini cli search engine for your docs, knowledge bases, meeting notes, whatever. Tracking current sota approaches while being all local`。README 开篇自述：**"An on-device search engine for everything you need to remember. Index your markdown notes, meeting transcripts, documentation, and knowledge bases. Search with keywords or natural language. Ideal for your agentic flows."**；并明确 **"QMD combines BM25 full-text search, vector semantic search, and LLM re-ranking—all running locally via node-llama-cpp with GGUF models."**

**事实：三种检索模式。**
- `qmd search`：**关键词检索**（SQLite **FTS5 / BM25**），快。
- `qmd vsearch`：**语义检索**（向量）。
- `qmd query`：**混合检索**（FTS + 向量 + 查询扩展 + 重排，"best quality"）。

**事实：混合管线（README Architecture 一节的流程）。**
1. **查询扩展**：用微调模型把查询扩展出变体，**原文查询以 ×2 权重**参与。
2. **并行检索**：每条查询**同时**打 **BM25(FTS5)** 与**向量**两个后端。
3. **RRF 融合**：`score = Σ(1/(k+rank+1))`，**k=60**；并给**在任一列表排到第 1 的文档 +0.05、第 2–3 名 +0.02** 的 **top-rank bonus**。
4. **取 Top 30** 进入重排。
5. **LLM 重排**：`qwen3-reranker` 用 **yes/no + logprobs 置信度**给每篇打分。
6. **位置感知混合**：RRF 排名 **1–3 → 75% 检索 / 25% 重排**、**4–10 → 60% / 40%**、**11+ → 40% / 60%**（"越靠后越信重排"）。
- **typed 子查询**按类型**唯一路由**：`lex` → BM25/FTS，`vec` 与 `hyde` → 向量检索。
- README 自述这套设计的理由：**纯 RRF 会在扩展查询不命中时稀释精确匹配**，故用 top-rank bonus 保住"原文查询排第一"的文档；位置感知混合则防止重排器"摧毁高置信的检索结果"。

**事实：三个本地 GGUF 模型（首次使用自动从 HuggingFace 下载，缓存 `~/.cache/qmd/models/`）。**

| 角色 | 模型 | 体积 |
|------|------|------|
| 向量嵌入（默认） | `embeddinggemma-300M-Q8_0` | ~300MB |
| 重排 | `qwen3-reranker-0.6b-q8_0` | ~640MB |
| 查询扩展（微调） | `qmd-query-expansion-1.7B-q4_k_m` | ~1.1GB |

- 默认模型 URI 定义在 `src/llm.ts`（`embeddinggemma` / `Qwen3-Reranker` / `qmd-query-expansion` 三个 HuggingFace 仓库）。
- 可用 **`QMD_EMBED_MODEL`** 环境变量或 `index.yml` 的 `models:` 块**按角色覆盖**；README 明示换嵌入模型后**必须 `qmd embed -f` 重嵌**（向量不跨模型兼容），并给出用 `Qwen3-Embedding-0.6B` 提升 **CJK / 多语言**支持的做法。

**事实：两种"把模型挪到远端"的可选项。**
- **远程嵌入**：接 **OpenAI 兼容**的 embedding 服务器（`models.embed: "http://localhost:1234/v1#my-embedding-model"`，另有 `embedOptions` 的 `dimensions` / `revision` / `apiKeyEnv`）；明确**没有** `OPENAI_API_KEY` 之类的环境兜底鉴权，`apiKeyEnv` 只填**变量名**。
- **远程重排**：`models.rerank: "typesafe:<model>"` 指向**固定的** `https://api.typesafe.ai/v1/systemone`（TypeSafe System One）——README 明说**端点不可配、不做模型发现、无本地回退、无重试**，并把每个候选文档**独立**打分（每次调用 ≤2 个在途请求、≤64 文档、≤2 MiB、总体 30 秒超时）。

**事实：CLI 与"给 Agent 用"的接口。** 除命令行外，`qmd mcp` 暴露 **MCP（Model Context Protocol）服务器**：
- **工具**：`query`（typed 子查询 + RRF + 重排）· `get`（按路径 / docid 取文档）· `multi_get`（按 glob 批量取）· `status`（索引与集合健康度）· `metadata`（发现可过滤的元数据键 / 类型 / 计数）。
- **两种传输**：默认 **stdio**；或 `qmd mcp --http`（默认 `localhost:8181`，可 `--daemon` 后台 + PID 文件），HTTP 侧暴露 **`/mcp`、`/query`（别名 `/search`）、`/metadata`、`/health`**。
- **Origin / Host 校验**：带非回环 `Origin` 的请求返回 403（用于**挡 DNS rebinding**），`--host 0.0.0.0` 会**跳过 Host 校验并警告**，README 提醒**端点无鉴权**。
- **宿主集成**：Claude Desktop / Claude Code（`claude plugin marketplace add tobi/qmd` + `claude plugin install qmd@qmd`）等；仓库自带 `skills/qmd/SKILL.md` 与 `.claude-plugin/marketplace.json`。
- **SDK**：`import { createStore } from '@tobilu/qmd'`，支持 inline config / configPath / DB-only 三种 `createStore`，`store.update()` / `store.embed()` / `store.search({ queries, signal })`。

**事实：工程与目录。** 329 文件，顶层含 `src/`（34 项：`store.ts`、`llm.ts`、`cli/qmd.ts`、`mcp/server.ts`、`mcp/origin-guard.ts`、`remote-embed.ts`、`remote-http.ts`、`jev.ts`、`trust.ts`、`metadata*.ts`、`ast.ts`、`vec-layout.ts` 等）· `test/`（156 项，其中 **`test/formal/` 是一批 TLA+ 形式化规格**：ConfigRenameRecovery / ConfigSync / EmbedCleanupRace / LlmLifecycle / McpDaemonPidfile / ServerShutdown / StoreLifecycle / TrustStore 等）· `finetune/`（62 项：查询扩展的**微调数据 `.jsonl`、训练 / 评估 / 导出脚本、GEPA / GRPO 实验**）· `tools/oxlint/anti-slop/`（**自研 oxlint 规则集**，如 `no-chained-type-assertions`、`no-unknown-returns`、`require-safety-comment-for-type-assertion`）· `skills/`（`qmd` 与 `release`）· `docs/`（`PROCESSORS.md`、`SYNTAX.md`）· `scripts/`。根文件含 `CHANGELOG.md`、`CLAUDE.md`、`DESIGN.md`、`example-index.yml`、`flake.nix`、`migrate-schema.ts`、`oxlint.config.ts`、`package.json`、`bun.lock`、`pnpm-lock.yaml`。
- **AST 感知分块**：`--chunk-strategy auto` 走 **tree-sitter**，支持 `.ts/.tsx/.js/.jsx/.py/.go/.rs`。

**事实：存储需求与配置。**
- 索引在 **`~/.cache/qmd/index.sqlite`**；schema 含 `collections` / `path_contexts` / `documents` / `documents_fts`（FTS5）/ `content_vectors` / `vector_collection_ids` / `vector_rows` / `vectors_by_collection`（sqlite-vec）/ `llm_cache`（缓存查询扩展与重排）。
- 文档按 **~900 token、15% 重叠**的"智能边界"分块后向量化（chunk 记 `hash` / `seq` / `pos`）。
- 需求：**Node.js ≥ 22**、**Bun ≥ 1.0.0**；**macOS 需 `brew install sqlite`**（扩展支持）。
- 环境变量：`XDG_CACHE_HOME` / `XDG_CONFIG_HOME` / `QMD_CONFIG_DIR` / **`QMD_LLAMA_GPU`**（metal / vulkan / cuda / false）/ `QMD_FORCE_CPU` / **`QMD_EMBED_PARALLELISM`**（1–8；**Windows CUDA 默认 1**，因并行 CUDA context 可能崩溃 `ggml-cuda.cu:98`）。
- 配置：`~/.config/qmd/index.yml`（支持 `XDG_CONFIG_HOME` / `QMD_CONFIG_DIR`；`qmd --index work` 用 `work.yml`）；`qmd init` 生成项目内 `.qmd/index.yml` + `index.sqlite`。

**事实：`trust` 信任机制。** 三类字段默认**不采信**：**项目内 `.qmd/index.yml` 的 `update` 命令**、**项目外 `collections.*.path`**、**非默认 `models.*`**——有终端时**交互询问**（结果记于 `~/.config/qmd/trusted.json`），**无终端（agents / CI / MCP）则跳过**；用 `qmd trust` / `trust list` / `trust revoke` 管理；CI 可用 `QMD_TRUST_LOCAL_CONFIG=1` / `QMD_TRUST_UPDATE_HOOKS=1`。

**事实：元数据快照。** 许可 **MIT**（`Copyright (c) 2024-2026 Tobi Lutke`）；主语言 **TypeScript**（shields `languages/top` 88.7%）；关注度 ungh **31742 Star / 104 关注 / 1998 Fork** vs shields **32k / 2k**、**142 open Issue、92 贡献者**；**2025-12-08 创建**、`pushedAt` **2026-11-20**（`updatedAt` 2026-11-30）；默认分支 **`main`**；**15 Release**（最新 **`v2.9.0`**，2026-11-18）；**329 文件**。

**判断：**

- **它的"独特性"在组合，不在单点。** BM25、向量、RRF、重排各自都不是新东西，但 QMD 把它们的**接线方式讲得很清楚**（原文 ×2 权重、k=60、top-rank bonus、位置感知 75/60/40），并且**整条链路都能在本机离线跑**——对"**给个人知识库 / Agent 配一个不依赖云端的检索层**"这件事，它给了一份可直接照抄的参考实现。
- **真正的卖点是"给 Agent 的接口"而非"检索本身"。** 只把 QMD 当命令行搜索工具，价值有限；它的**MCP 服务器（`query` / `get` / `multi_get` / `status` / `metadata`）+ 结构化 `--json` / `--files` 输出 + 可被 `createStore` 直接嵌入的 SDK**，指向的是"**让编码 Agent 自己去翻你的本地资料**"这一用法。README 自己也把 `agentic flows` 写进了定位。
- **热度极高，但要看"是谁发的 + 有多新"。** 作者是 **Tobi Lütke（Shopify 创始人 / CEO）**，仓库**创建不到一年即 31k+ Star**、**142 个 open Issue、92 位贡献者**——活跃度与"被当作基础设施"的迹象都很强，但**工程密度高不等于"装上就能用"**：模型要下、平台有坑（见下）。
- **代价集中在三处：模型、平台、边界。** ①**首次使用要下 ~2GB 的 GGUF 模型**，离线 / 受限网络不友好；②**平台前提具体**（Node ≥ 22、macOS 要 Homebrew SQLite、Windows CUDA 并行默认降到 1）；③**默认"本地"是有条件的**——一旦选了远程嵌入或 TypeSafe 远程重排，**查询与文档正文就会离开本机**，且 TypeSafe 路径**按发送文档计费**（README 明确"这是资源上限、不是花费上限"）。
- **可信度：** README 写得很细、且有**形式化规格与自研 lint** 这类"认真工程"的信号；但本文**未 clone、未运行、未复现**任何检索质量或速度数字，**所有行为描述均来自 README 与元数据**。

## 项目信息

| 项 | 值 |
|----|----|
| 仓库 | `tobi/qmd` |
| README 标题 | `QMD - Query Markup Documents` |
| 定位 | 端上（on-device）文档搜索引擎，面向 `agentic flows` |
| 许可 | **MIT**（`Copyright (c) 2024-2026 Tobi Lutke`） |
| 主语言 | **TypeScript**（shields 88.7%） |
| 关注度 | ungh **31742 Star / 104 关注 / 1998 Fork** vs shields **32k / 2k** |
| 社区 | **142 open Issue、92 贡献者** |
| 创建 / 推送 | **2025-12-08 创建**、`pushedAt` **2026-11-20**（`updatedAt` 2026-11-30） |
| 默认分支 | **`main`** |
| Release | **15**（最新 **`v2.9.0`**，2026-11-18） |
| 文件数 | **329** |
| 安装 | `npm install -g @tobilu/qmd`（或 `bun install -g` / `npx` / `bunx`） |
| 运行前提 | **Node.js ≥ 22**、**Bun ≥ 1.0.0**；macOS 需 `brew install sqlite` |
| 本地模型 | `embeddinggemma-300M-Q8_0`（~300MB）· `qwen3-reranker-0.6b-q8_0`（~640MB）· `qmd-query-expansion-1.7B-q4_k_m`（~1.1GB） |
| 索引位置 | `~/.cache/qmd/index.sqlite` |
| 对外接口 | CLI · **MCP 服务器**（stdio / HTTP）· OpenAI 兼容 SDK |

## 功能与形态

- **三种检索**：`search`（BM25/FTS5）· `vsearch`（向量）· `query`（混合：查询扩展 + FTS + 向量 + RRF + LLM 重排）。
- **混合管线**：查询扩展（原文 ×2）→ 并行 BM25 / 向量 → **RRF（k=60，top-rank bonus +0.05 / +0.02）** → Top 30 → **LLM 重排（yes/no + logprobs）** → **位置感知混合（75% / 60% / 40%）**。
- **typed 子查询**：`lex` → BM25、`vec` / `hyde` → 向量。
- **内容组织**：`collection`（集合）+ `context`（`qmd://` 虚拟路径上的树状上下文，README 称这是"关键特性"，用于让 LLM 更好地选文档）；`get` / `multi-get` 按路径 / docid / glob 取原文。
- **AST 感知分块**：`--chunk-strategy auto`（tree-sitter，支持 TS/TSX/JS/JSX/Py/Go/Rs）。
- **Agent 集成**：MCP 工具 `query` / `get` / `multi_get` / `status` / `metadata`；`--json` / `--files` / `--min-score` 结构化输出；Claude Code 插件与 `skills/qmd/SKILL.md`。
- **远端可选**：OpenAI 兼容**远程嵌入**；`typesafe:` **远程重排**（固定端点、无回退）。
- **信任模型**：项目内 `update` 命令、项目外集合路径、非默认模型三类字段默认不采信，需交互确认（`qmd trust`）。
- **工程信号**：`test/formal/` 的 **TLA+ 形式化规格**；`tools/oxlint/anti-slop/` 的**自研 lint 规则**；`finetune/` 的**查询扩展微调数据 + 训练 / 评估脚本**。

## 使用前需要注意

- **⚠️ 首次使用会自动从 HuggingFace 下载三个 GGUF 模型（合计约 2GB）**到 `~/.cache/qmd/models/`——**离线 / 受限网络环境需先手动准备**，更换嵌入模型后还要 `qmd embed -f` 重嵌。
- **⚠️ MCP HTTP 端点默认无鉴权**：`qmd mcp --http` 默认绑 `localhost:8181`，`--host 0.0.0.0` 会**跳过 Host 校验并警告**——**跨主机可达时必须自行加鉴权**（README 明说端点未鉴权）。
- **⚠️ "全本地"是有条件的，选了远端就会出网**：远程嵌入把你的**查询与文档**发给自配的 OpenAI 兼容服务；`typesafe:` 远程重排把**每个候选文档**发给**固定的** `https://api.typesafe.ai/v1/systemone`，且 README 明确**按发送文档计费、"这是资源上限、不是花费上限"、取消无法撤回已发出的请求**。
- **⚠️ 平台前提具体**：**Node.js ≥ 22**、**Bun ≥ 1.0.0**；**macOS 需 `brew install sqlite`**（扩展支持）；**Windows 上 CUDA 并行度默认 1**（并行 CUDA context 可能崩溃 `ggml-cuda.cu:98`）——**不是"任何机器 clone 就能跑"**。
- **⚠️ `trust` 机制会静默影响生效范围**：项目内 `.qmd/index.yml` 的 `update` 命令、项目外 `collections.*.path`、非默认 `models.*` **默认不采信**，**有终端才询问**——**无终端的 agents / CI / MCP 会跳过**，字段可能"看着配上、实际没生效"；需要时用 `qmd trust` / CI 的 `QMD_TRUST_LOCAL_CONFIG=1` 显式放行。
- **⚠️ 本文未做任何实测**：**未 clone、未 `npm install`、未运行任何命令、未下载任何模型、未复现任何检索质量 / 速度数字、未审计源码**；上述行为均来自 `README` 与 ungh / shields 元数据，引用前请自行核对当前版本。
- **⚠️ 项目仍在快迭代**：**15 个 Release、142 个 open Issue、92 位贡献者、`pushedAt` 2026-11-20**——CLI 参数、`index.yml` 字段、模型行为可能变动，**依赖前建议锁版本 / 锁 commit**。
- **⚠️ README 中徽章、图示与相对链接已改写为纯文本或 https 绝对链接**；关注度数据为 **2026-12-01 快照**。

## 什么时候会再看

- 想给**本地文档 / 笔记 / 会议记录**加一层**可被编码 Agent 调用、且默认不出本机**的检索时。
- 想参考"**BM25 + 向量 + 重排**如何用 **RRF（k=60）+ top-rank bonus + 位置感知混合**拼成一条**可运行的本地管线**"时。
- 想研究一个**高星 TypeScript 项目**的组织方式（**TLA+ 形式化测试**、**自研 oxlint 规则集**、**查询扩展微调数据与脚本**、MCP + SDK 双入口）时。
- 需要给"**知识库 / 文档检索**"和"**Agent 长期记忆**"划清边界时（见下"相关笔记"）。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同为"本地优先的个人知识库"，一层之隔**：[llm_wiki：会自己长大的个人知识库桌面应用](llm_wiki-会自己长大的个人知识库桌面应用.md)——那篇是**面向个人知识管理的桌面应用**（把资料"编译"成可当 Obsidian vault 的 wiki）；本篇是**只管检索的引擎**（给已有文档 / 笔记建索引并对外提供检索）。可对照"**编译成知识库**"与"**给知识库配检索层**"两种分工，以及"**桌面应用**"与"**CLI + MCP 服务**"两种形态。
- **同在"给 Agent 提供检索 / 记忆"的 MCP 生态，落点不同**：[mnemos-mcp：让 AI 拥有自己长期记忆的 MCP 服务器](mnemos-mcp-让AI拥有自己长期记忆的MCP服务器.md)——那篇把**Agent 自己的记忆**做成独立 MCP 服务器（Agent 用自己的话写、跨会话带上）；本篇把**你的文档检索**做成 MCP 服务器（`query` / `get` / `multi_get` / `status` / `metadata`）。可对照"**记忆**"与"**文档检索**"两种定位，以及"**本地 SQLite**"这一共同的数据落点。
- **同在"多模型 + 知识库的桌面工作台"，角色相反**：[cherry-studio：多模型 Agent 与知识库的桌面工作台](cherry-studio-多模型Agent与知识库的桌面工作台.md)——那篇是**面向用户的重型桌面客户端**（一个界面里接多家模型、带知识库与 Agent）；本篇是**面向 Agent 的检索基础设施**（一个 CLI / MCP 服务）。可对照"**给人用的工作台**"与"**给 Agent 用的检索引擎**"两端。
- **相关对照**：[chinese-poetry-api：支持语义搜索的中国古诗词 API 服务](chinese-poetry-api-支持语义搜索的中国古诗词API服务.md)——一句话值得记住的取舍：它用 Go 把近 40 万首诗词（唐诗宋词元曲等）装进一个 SQLite，对外**同时开 REST、GraphQL 与 MCP 三个入口**，简繁同库一键切换，并可选接一层向量库做"按意思检索"——…。
- **同为本地笔记检索，路线不同**：[minidoc：终端里的本地信息管理 TUI](minidoc-终端里的本地信息管理TUI.md)——那是 2020 年的 Go TUI 小工具，用 Bleve 在终端里对自存的 URL / 笔记 / 待办做全文搜索并按选中项导出 Markdown / PDF；本篇是面向 Agent、用 BM25 + 向量 + 重排的本地检索引擎。可对照“终端内嵌索引的小工具”与“独立检索基础设施”。

## 参考来源

- 仓库主页：<https://github.com/tobi/qmd>
- README（`main` 分支）：<https://raw.githubusercontent.com/tobi/qmd/main/README.md>
- LICENSE（`main` 分支，MIT 全文）：<https://raw.githubusercontent.com/tobi/qmd/main/LICENSE>
- 更新日志：<https://github.com/tobi/qmd/blob/main/CHANGELOG.md>
- 元数据来源：ungh.cc（`repos` / `releases` / `files`）与 shields.io 徽章，均于 2026-12-01 核验

以上信息核验于 2026-12-01。
