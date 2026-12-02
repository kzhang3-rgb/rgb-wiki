# chinese-poetry-api：支持语义搜索的中国古诗词 API 服务

> 一句话值得记住的取舍：它用 Go 把近 40 万首诗词（唐诗宋词元曲等）装进一个 SQLite，对外**同时开 REST、GraphQL 与 MCP 三个入口**，简繁同库一键切换，并可选接一层向量库做"按意思检索"——卖点是"**一个自托管的诗词后端，接口齐整且能被 Agent 直接调用**"，代价是启用语义检索要自备约 200MB 向量文件与一个嵌入服务。

- 状态：草稿
- 最近核验：2026-12-01（阅读 `main` 分支 `README.md`、`LICENSE`、文件清单（176 项）、ungh.cc / shields.io 元数据；**未 clone、未安装、未运行**）
- 适用范围：想给"诗词 / 中文短文本"场景找现成数据服务或 API 参考实现的开发者；想在 Claude Code 等 MCP 客户端里直接查诗词的人；想参考"**Go + SQLite FTS5 + 可选向量检索 + 三入口 API**"如何拼装成一个自托管服务的人

## 核心结论

**事实：**

- 仓库 `palemoky/chinese-poetry-api`，README 标题 **`中国古诗词 API 服务`**，自述为"**基于 Go 语言的高性能中国古诗词 API 服务，支持 REST、GraphQL 和 MCP 接口，提供简体/繁体中文、爬虫练习场等功能**"，并提供在线版 `https://poetry.palemoky.com`。
- **形态**：Go 编写（shields `languages/top` 约 **89.4%**），Docker 镜像开箱即用——`docker run -d -p 1279:1279 palemoky/chinese-poetry-api:latest`，服务默认端口 **1279**，另有 `docker-compose.yml` 完整配置。
- **数据规模**（README 自述）：基于 [chinese-poetry](https://github.com/chinese-poetry/chinese-poetry) 数据集，并使用修正了错字 / 朝代 / 作者的 `palemoky/chinese-poetry`（`fix-typo` 分支），含"唐诗、宋词、元曲等近 40 万首诗词"；简繁转换致谢 [gocc](https://github.com/liuzl/gocc)。
- **三个入口**：
  - **REST**：`/api/v1/health`、`/stats`、`/poems`、`/poems/search`、`/poems/semantic`、`/poems/random`、`/authors`、`/dynasties`、`/types`，并附 **OpenAPI 3.2** 文档 `/api/v1/openapi.yaml`（可导入 Swagger UI / Postman / Apifox，或用 openapi-generator 生成客户端）。
  - **GraphQL**：端点 `/graphql`（`poems` / `searchPoems` / `semanticSearchPoems` / `statistics`）。
  - **MCP**：端点 `/mcp`（**Streamable HTTP、无状态**），工具 `search_poems` / `list_poems` / `random_poem` / `get_author` / `get_statistics` / `search_poems_by_meaning`——README 明确**全部只读、共用服务的 IP 限流、结果不含 ID**（因 ID 随数据更新变动）。
- **简繁双语**：同一数据库同时存简繁，用 `?lang=`（`zh-Hans` 默认 / `zh-Hant`）切换。
- **搜索（REST）**：`type=all|title|content|author`，按子串匹配并按相关度排序（标题全等优先、名篇加分；`content` 类型结果全部按 ID 排序）。
- **语义检索（可选，默认关闭）**——README 写得最细的一块：
  - 需要①**向量文件** `poetry-vectors.db`（随数据发布为 `poetry-vectors.db.zst`，约 **200MB**），**必须与主库来自同一次发布**，否则服务拒绝加载；②任一 **OpenAI 兼容 `/embeddings`** 接口（示例用本地 Ollama 的 `bge-m3`，或硅基流动 `BAAI/bge-m3`）。
  - 启用后"**启动时多花约 2 秒载入向量、常驻内存增加约 350MB、每次检索约 30ms 另加一次嵌入请求**"；未启用时 REST 返回 **503**、GraphQL 返回错误；嵌入接口出错时 REST 返回 **502**。
  - 服务端把"查询向量 + 关键词搜索"结果融合，并给名篇加分；效果与取舍另见仓库内的 `eval/semantic/README.md`。
- **构建依赖**：搜索依赖 SQLite 的 **FTS5** 扩展，需带 `sqlite_fts5` 构建标签编译（`Makefile` 已带；直接用 `go` 命令须自行添加，如 `go test -tags sqlite_fts5 ./...`，否则报 `no such module: fts5`）。
- **数据管理**：诗词数据用 **Git Submodules**，推荐 `git clone --recurse-submodules --depth=1`，或在已克隆仓库中 `git submodule update --init --depth 1`。
- **元数据快照**：许可 **GPL-3.0**（GNU GPL v3 全文）；主语言 **Go**；关注度 ungh **3788 Star / 15 关注 / 502 Fork** vs shields **3.8k / 502**、**7 open Issue、3 贡献者**；**2025-12-08 创建**、`pushedAt` **2026-12-01**（与核验同日）；默认分支 **`main`**；**7 Release**（最新 **`v0.8.0`**，2026-11-02）；**176 文件**（`internal` 122、`eval` 9、`cmd` 7、`.github` 7、`tests` 6、`docs` 3、`scripts` 2、`tools` 1）。

**判断：**（我的评估，未实测）

- **形态完整、上手轻**：三入口（REST / GraphQL / MCP）+ Docker 一键起 + OpenAPI 文档，覆盖了"**给人用 / 给前端用 / 给 Agent 用**"三类消费方式；在"某垂直领域 API 服务"这一类里，它的接口齐整度偏高。
- **"语义搜索"是可选增强，不是开箱能力**：默认只有字面搜索；要点"按意思检索"，得自备约 200MB 向量文件 + 一个 OpenAI 兼容嵌入服务，且**向量文件与主库强绑定**（跨发布不兼容）。README 把代价讲得很清楚（内存 +350MB、每次约 30ms），适合"愿意多花内存换召回"的场景。
- **许可要留意**：**GPL-3.0 是强传染许可**——若把它作为库 / 服务嵌进闭源产品，需先评估合规。这是项目许可本身决定的边界，不是质量问题。
- **热度高但贡献面窄**：近 4000 Star、不到一年 7 个 Release、开发活跃（`pushedAt` 与核验同日），但 **contributors 仅 3、open Issue 仅 7**——更像"作者驱动的单人项目"，长期维护依赖作者本人。
- **可信度**：README 与 API 说明很细，并明确区分"默认 / 可选"两类能力；但本文**未 clone、未运行、未复现**任何性能或检索质量数字，所有行为描述均来自 README 与元数据。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [palemoky/chinese-poetry-api](https://github.com/palemoky/chinese-poetry-api) |
| 描述 | `📜 诗泉：支持语义搜索的高性能中国古诗词 API 服务` |
| 许可证 | **GPL-3.0**（GNU GPL v3 全文） |
| 主语言 | **Go**（shields `languages/top` 约 89.4%） |
| 技术栈 | Go · SQLite（**FTS5**）· REST/OpenAPI 3.2 · GraphQL · **MCP（Streamable HTTP）** · Docker（多架构 amd64/arm64）· 可选向量检索（`bge-m3` + OpenAI 兼容 `/embeddings`） |
| 关注度 | ungh **3788 Star / 15 关注 / 502 Fork**；shields 报 **3.8k / 502** |
| 开放 Issue / 贡献者 | **7 open Issue / 3 贡献者** |
| 维护状态 | **2025-12-08 创建**；`pushedAt` **2026-12-01**（与核验同日） |
| 默认分支 | **`main`** |
| 发行版 | **7 Release**（最新 **`v0.8.0`**，2026-11-02） |
| 体积 | **176 文件**（ungh 文件清单，属下界） |

## 功能与形态

- **三入口 API**：REST（含 OpenAPI 3.2 文档）· GraphQL（`/graphql`）· MCP（`/mcp`）。
- **简繁双语**：同库同存，`?lang=zh-Hans|zh-Hant` 切换。
- **搜索**：字面搜索（`all` / `title` / `content` / `author`）+ 相关度排序；可选**语义搜索**（`/poems/semantic`、GraphQL `semanticSearchPoems`，不分页，`limit` 默认 20、最多 50）。
- **MCP 工具**：`search_poems` · `list_poems` · `random_poem` · `get_author` · `get_statistics` · `search_poems_by_meaning`（仅启用语义检索时提供）；只读、共用 IP 限流。
- **数据服务**：`authors` / `dynasties` / `types` 列表与详情；`poems` 支持朝代 / 作者 / 体裁过滤与游标翻页（`after`）；`poems/random` 支持 `author` / `type` / `dynasty` / `char`（飞花令单字）过滤。
- **部署**：Docker 镜像（多架构）+ `docker-compose.yml` + `Makefile`；服务默认端口 **1279**。
- **数据来源**：基于 `chinese-poetry`，采用 `palemoky/chinese-poetry` 的 `fix-typo` 分支；数据以 Git Submodules 管理。

## 使用前需要注意

- **⚠️ 许可为 GPL-3.0（强传染）**：把它作为库 / 服务嵌入闭源产品或分发衍生作品前，须先评估 GPL 合规（需保留版权与许可、公开相应源码）。这是本项目许可本身的边界，不是可选项。
- **⚠️ "语义检索"默认关闭、且与主库强绑定**：开箱只有字面搜索；要用按意思检索，需自备约 **200MB** 向量文件 + 一个 **OpenAI 兼容 `/embeddings`** 服务；向量文件**必须与主库同一次发布**，否则服务**拒绝加载**。用云嵌入（如硅基流动）时，**查询会发给第三方**。
- **⚠️ 搜索依赖 SQLite FTS5 构建标签**：直接用 `go` 命令时须带 `sqlite_fts5`（如 `go test -tags sqlite_fts5 ./...`），否则报 `no such module: fts5`；`Makefile` 已内置该标签。
- **⚠️ 数据以 Git Submodules 管理**：普通 `git clone` 拿不到诗词数据，需 `--recurse-submodules` 或后续 `git submodule update --init --depth 1`。
- **⚠️ MCP 端点无状态、无鉴权、共用 IP 限流**：`/mcp` 为 Streamable HTTP、无状态；README 明示工具"只读并共用服务的 IP 限流"，**跨主机暴露时鉴权需自行解决**。
- **⚠️ 本文未做任何实测**：**未 clone、未安装、未运行**，未复现任何性能 / 检索质量数字，未审计源码；所有功能描述均来自 `README` 与 ungh / shields 元数据。
- **⚠️ 项目仍在快速迭代**：**7 个 Release、`pushedAt` 与核验同日**，接口 / 参数 / 数据格式可能变动，依赖前建议锁版本（含 submodule 与向量文件版本）。
- **⚠️ README 中徽章与相对图片链接已改写为纯文本或 https 绝对链接**；关注度数据为 **2026-12-01 快照**。

## 什么时候会再看

- 想给"**诗词 / 中文短文本**"场景找一个**现成、可自托管**的 API 服务或参考实现时。
- 想在 **Claude Code 等 MCP 客户端**里直接查诗词（`claude mcp add --transport http poetry http://localhost:1279/mcp`）时。
- 想参考"**Go + SQLite FTS5 + 可选向量检索 + REST/GraphQL/MCP 三入口**"如何拼成一个服务时。
- 需要给"**诗词数据服务**"和"**中文语料 / 词库**"划清边界时（见下"相关笔记"）。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同为"暴露 MCP 服务器、供 Agent 直接调用"，领域相反**：[qmd：端上混合检索的本地搜索引擎](qmd-端上混合检索的本地搜索引擎.md)——那篇是**面向个人文档的本地检索引擎**（BM25 + 向量 + 重排，全本机）；本篇是**面向古诗词的垂直数据服务**（自带数据集 + REST/GraphQL/MCP）。可对照"**给已有文档建索引**"与"**自带领域数据直接对外服务**"两种分工，以及两者都走 MCP 的接入方式。
- **同为"给中文内容做检索 / 生成的工具"，落点不同**：[chinese-novelist-skill：从零生成 10 到 50 章中文小说的技能](chinese-novelist-skill-从零生成10到50章中文小说的技能.md)——那篇让 Agent **生成**中文长文；本篇让 Agent / 应用**检索**中文古诗。可对照"**生成**"与"**检索**"两端。
- **同为"把中文素材收进一个可复用资产"**：[English：把 960 多份英语词库收进一个仓库](English-把960多份英语词库收进一个仓库.md)——那篇是**英语词库合集**（数据资产）；本篇是**古诗数据 + 服务化封装**（资产 + API）。可对照"**语料仓库**"与"**语料即服务**"两种形态。
- **相关对照**：[Chinese-Names-Corpus：把中文人名、姓氏与称呼拆成可直接使用的语料文件](Chinese-Names-Corpus-中文人名语料库与生成器.md)——一句话概括：它是一个**纯语料仓库而非软件**，把中文常见人名（120 万）、古代人名（25 万）、姓氏（1 千）、称呼（18 万）、翻译人名（48 万）、日文人名（18 万）与成语（5 万）以文件形式提供，并附带一个人…。

## 参考来源

- 仓库主页与 README（核验日期 2026-12-01）：https://github.com/palemoky/chinese-poetry-api
- 许可证文件：`LICENSE`（GNU GPL v3 全文）
- 元数据：ungh.cc（repos / files / releases）与 shields.io 徽章，2026-12-01

以上信息核验于 2026-12-01：以上内容基于该仓库 `main` 分支的 `README.md`、`LICENSE`、ungh.cc 文件清单与 shields.io 徽章整理。**未 clone、未安装、未运行、未审计源码**，文中功能与技术栈除 README 明确表述外均为文件清单推断或元数据，未经实测。
