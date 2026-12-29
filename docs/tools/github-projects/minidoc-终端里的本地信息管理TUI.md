# minidoc：终端里的本地信息管理 TUI

> 一句话：一个 2020 年的 Go + tview 终端小工具，在 `~/.minidoc` 里管理 URL / Note / TODO / Shortcut 四类碎片信息，Bleve 全文搜索、批量打标签、可导出 Markdown / JSON Lines、调 Vim 编辑、可选 Pandoc 生成 PDF；单用户、无同步、代码停更于 2020-03。本笔记未 clone、未构建、未运行。

- 状态：草稿
- 最近核验：2026-12-29（阅读 `master` 分支 `README.md`、`LICENSE`、`go.mod`、`.minidoc.yml`，以及 `command.go` / `indexer.go` / `model_custom.go` / `model_base.go` / `simpleapp.go` / `tree.go` / `edit.go` / `search.go` / `db.go` / `config/config.go` / `pages.go` / `minidoc/cmd/root.go` 等源码，与 ungh / shields 元数据、Release 列表；**未 clone、未 build、未运行 minidoc、未调用 Bleve / Bolt / Vim / Pandoc**）
- 适用范围：想找纯终端、单机、本地存储的碎片信息（书签 / 片段 / 待办）管理工具的人，或想读一个小型 Go TUI 应用（tview + Bleve + Bolt）源码的人；代码明显偏向 macOS（`open`、Homebrew tap）。

## 核心结论

**事实：**

- README 自述解决“存在电脑各处的小块信息的存储与检索”：目前可管理 **URL、TODO 与 Note**，full-text search 已启用；支持**批量打标签**（先搜索、筛选，再对多个 minidoc 打标签）；选中的 minidoc 可生成 markdown 或（装了 pandoc 时）pdf。代码里的 `doctypes` 已列出四类：**`url`、`note`、`todo`、`shortcut`**。
- **界面**：入口命令 `minidoc` 启动 tcell/tview 全屏终端界面；`minidoc/cmd/root.go` 注册三个页面 `Search`、`Tree`、`Help`，flag 有 `--dev`（用当前目录 `.minidoc` 而非 `~/.minidoc`）和 `--reindex`（启动时重建索引）。
- **存储**：本地 Bolt 系 KV 库（`github.com/joyrexus/buckets`，DB 文件 `~/.minidoc/store.db`），按 doctype 分 bucket，文档 ID 为 `type:id`；Bleve 索引默认在 `.minidoc/index`；配置在 `~/.minidoc.yml`（Viper，env 前缀 `MINIDOC`），键含 `json_logs`、`loglevel`、`log_filename`、`generated_doc_path`（默认 `/Documents/minidocs`）。
- **搜索**：Bleve `MatchQuery`，Size 100、按 score 降序、ANSI 高亮（`indexer.go`）；按类型设定索引字段：`url` 索引 title/description/tags（排除 url），`note` 索引 title/note/tags，`todo` 索引 task/done/tags（排除 detail）；`shortcut` 未出现在 `indexedFields` / `excludedFields` 两张表里。搜索输入以 `@` 开头走命令分支，`type:` 前缀按类型列出。
- **命令**（`search.go` 的补全列表为 `@new`、`@generate`、`@tag`、`@untag`、`@export`、`@import`；`command.go` 另有 `@list`）：
  - `@new <doctype>` 新建文档流程；
  - `@generate <name>.<md|pdf>` 把选中（勾选）的文档转成 Markdown 聚合写入 generated 目录并打开 Vim；`.pdf` 先写 `/tmp/<uuid>` 再 `pandoc -s <md> -o <pdf>`、`open` 打开并删临时文件，未装 pandoc 时状态栏提示；
  - `@list <doctype>` 按类型列出全部文档；
  - `@tag` / `@untag <tags>` 对选中项批量挂/摘标签；
  - `@export <name>.<ext>` 把选中项按 **JSON Lines** 写入 generated 目录并用 `open` 打开；
  - `@import <url|file>` 逐行读 JSON 并重新入库（`doc.SetID(0)` 重新分配 ID）：本地文件从 generated 目录读，http 开头则 HTTP GET 整页后按行解析。
- **四类文档字段**（`model_custom.go`）：公共字段来自 `BaseDoc`——`created_date`、`id`、`type`、`title`、`description`、`tags`；`url` 多 `url`、`watch_later`；`note` 多 `note`；`todo` 多 `task`、`detail`、`done`；`shortcut` 多 `shortcut`。
- **快捷键**（源码）：预览面板里 `n` 跳到下一条引用、`e` 用 Vim 编辑 `viEditFields` 字段（note 的 `note`、todo 的 `detail`，临时文件写 `/tmp/<uuid>`）、`i` 打开编辑表单；URL 文档上 `o` 用 `open <url>` 打开浏览器，`t` 切换 watch later / todo 的 done；结果列表带剪贴板复制（`atotto/clipboard`），生成完成时有桌面通知（`0xAX/notificator`）。
- **许可与依赖**：**MIT**（`LICENSE`，Copyright (c) 2019 7onetella）。`go.mod`：module `github.com/7onetella/minidoc`，`go 1.13`；主要依赖 `blevesearch/bleve v0.8.1`、`rivo/tview`（2020-02-04 伪版本）、`tcell v1.3.0`、`cobra v0.0.5`、`viper v1.3.2`、`joyrexus/buckets`、`logrus v1.4.2`、`atotto/clipboard v1.0.2`、`0xAX/notificator`、`mitchellh/go-homedir`、`uuid v1.1.1`、`golang.org/x/net`、`gopkg.in/xmlpath.v2` 等。
- **元数据（2026-12-29）**：ungh **2★ / 0 watchers / 0 forks**，`pushedAt 2020-03-09T10:35:26Z`，`createdAt 2020-02-13T20:21:40Z`，`updatedAt 2025-11-11T20:21:19Z`，默认分支 **`master`**；shields 同口径 **2★ / 0 fork / 0 open / 1 contributor / MIT / Go 100%**，`last commit march 2020`、`created at february 2020`。
- **Release**：ungh 返回 **7 个**，全部由 `7onetella` 发布：v0.1.6（2020-02-25）→ **最新 v0.1.12**（createdAt 2020-03-08T22:19:27Z，publishedAt 2020-03-09T10:35:26Z）；changelog 提到 growl 通知、URL 文档快捷方式、搜索栏占位、markdown 生成后刷新树、生成文件重命名、todo 快捷方式、预览增强等。
- **文件清单 38 项**：根目录 29 项（Go 源码、`go.mod`/`go.sum`、`README.md`、`LICENSE`、`.minidoc.yml`、`CONTRIBUTING.md`、`AUTHORS.md` 等）、`minidoc/` 6 项（`main.go`、`cmd/root.go`、`cmd/version.go`、`version/version.go`、`.goreleaser.yml`、`.gitignore`）、`config/` 1 项、`doc/` 1 项（`demo.cast`）、`log/` 1 项。
- **归属线索**：仓库位于 `scottseotech/minidoc`，但 `go.mod` module、`CONTRIBUTING.md` 的 issue 链接、Release 作者、`LICENSE` 版权与 `AUTHORS.md`（Seven Tella / 7onetella）全部指向 `7onetella/minidoc`。

**判断（未实测，基于源码阅读）：**

- 这是一个 **2020 年初的个人自用项目**：README 的 “Design decision” 直说主要为作者自己解决问题、不打算做成在线应用、面向喜欢文本界面的单用户，要共享就导出再导入。README “Testing” 一节只写着 “boltdb is used so testing seems to block”。
- **作为工具已无维护性**：停更在 2020-03，2★、1 contributor、0 fork、0 open issue；**作为阅读样本**才有趣——一个把 tview 界面、Bleve 索引、Bolt 存储、Vim/Pandoc 外部进程串起来的小型单二进制定位应用。
- **偏 macOS**：`open` 打开 URL / 导出文件 / PDF，临时文件写 `/tmp`，README 只给 Homebrew tap 安装；Windows / Linux 未承诺，行为未验证。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [scottseotech/minidoc](https://github.com/scottseotech/minidoc)（上游归属指向 `7onetella/minidoc`） |
| 描述（API） | `mini document manager on your terminal` |
| 许可 | **MIT**（`LICENSE`，Copyright (c) 2019 7onetella） |
| 主语言 | **Go**（shields `languages/top`：go 100.0%）；`go.mod` `go 1.13` |
| 关注度 | ungh **2★ / 0 watchers / 0 forks**；shields **2★ / 0 fork / 0 open issues / 1 contributor**（2026-12-29） |
| 创建 / 更新 / 推送 | **2020-02-13T20:21:40Z / 2025-11-11T20:21:19Z / 2020-03-09T10:35:26Z** |
| 默认分支 / Release | `master`；**7 个 Release**（v0.1.6 → **v0.1.12**，2020-02-25 → 2020-03-09，全部作者 7onetella） |
| 文件清单 | **38 项**：根 29、`minidoc/` 6、`config/` 1、`doc/` 1（`demo.cast`）、`log/` 1 |
| 技术栈 | tcell + [rivo/tview](https://github.com/rivo/tview)（TUI）、[blevesearch/bleve](https://github.com/blevesearch/bleve)（全文索引）、[joyrexus/buckets](https://github.com/joyrexus/buckets)（Bolt KV）、Cobra / Viper、外部 `vim` / `pandoc` / `open` |
| 文档/入口 | `README.md`、ASCII cast 演示（asciinema.org/a/305646）、`doc/demo.cast`、`minidoc/cmd/root.go` |

## 功能与形态

**（一）四类文档 + 标签 + 全文搜索。** `url`（含 watch_later）、`note`、`todo`（task / detail / done）、`shortcut`（shortcut）；公共字段 title / description / tags / created_date。Bleve 索引按类型映射，搜索栏输入即查 Bleve，结果显示在列表区，预览面板显示高亮片段与引用文档之间可跳转的关联。

**（二）TUI 页面与命令。** 三个页面：`Search`、`Tree`（generated 目录的文件树，可浏览生成的 `.md` / `.pdf`、重命名文件、对 `.md` 调 `pandoc` 生成 PDF）、`Help`。`@` 命令：`@new`、`@list`、`@generate`、`@tag` / `@untag`、`@export`、`@import`。

**（三）本地存储与配置。** KV 数据 `~/.minidoc/store.db`（`--dev` 时改为当前目录 `.minidoc`）；Bleve 索引 `.minidoc/index`；`~/.minidoc.yml` 可配 `generated_doc_path`（默认 `/Documents/minidocs`，拼接在 home 下）、日志级别与日志文件名；`--reindex` 从 KV 重建索引。

**（四）导出、导入与外部编辑器。** `@generate` 把选中文档转成 Markdown 聚合写入 generated 目录，随后调 Vim 打开；`@export` 落盘 JSON Lines；`@import` 从 generated 目录读回 JSON Lines（或对 URL 下载后逐行解析），ID 归零重新入库。Vim 编辑字段：临时写 `/tmp/<uuid>`，读回后删除。PDF 需系统有 `pandoc`。

**（五）安装方式（照录 README，仅说明、未执行）。** `brew tap 7onetella/minidoc` + `brew install minidoc`；或装 Go 后 `go build && ./minidoc`。

## 使用前需要注意

- **⚠️ 已停更**：最后推送 2020-03-09，最后 Release v0.1.12（2020-03-09），7 个 Release 全在 2020 年 2–3 月；2★、1 contributor、0 fork。
- **⚠️ 2020 年的依赖**：`go 1.13`，bleve 0.8.1、tcell 1.3.0、cobra 0.0.5、viper 1.3.2、logrus 1.4.2；在现代 Go 工具链下能否直接构建未验证（本笔记未尝试）。
- **⚠️ 偏 macOS**：`open` 打开 URL / 导出文件 / PDF；临时文件写死 `/tmp/<uuid>`；README 只给 Homebrew tap；Windows / Linux 下的路径与外部命令行为未验证。
- **⚠️ 外部进程依赖**：`vim`（`e` 与 `@generate`）、`pandoc`（仅 PDF）、`open`；三者不在 PATH 或行为不同会失败，仅在状态栏提示。
- **⚠️ 数据边界与隐私**：单用户本地 KV + 本地 Bleve 索引，无同步、无加密、无账号；`@import <http URL>` 会把下载的整页内容按行当作 JSON 解析，失败只写状态栏/日志；生成文件默认写到 home 下的 `Documents/minidocs`。
- **⚠️ 归属**：仓库在 `scottseotech` 名下，但 module、CONTRIBUTING、Release 作者、LICENSE、AUTHORS 都指向 `7onetella/minidoc`；引用时以上游署名为准。
- **⚠️ 未实测**：未 clone、未构建、未运行，未复现任何 TUI 操作或导出/导入流程；源码结论未经执行验证。

## 什么时候会再看

- 想快速看一个完整的 **Go tview + Bleve + Bolt** 本地 TUI 小应用时。
- 想找“终端里的书签 / 片段 / 待办”工具、比较旧式本地工具与现代混合检索（qmd）或自托管知识库（nowen-note）时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [qmd：端上混合检索的本地搜索引擎](qmd-端上混合检索的本地搜索引擎.md)——同为面向本地笔记/文档的全文检索，但路线不同：qmd 是 SQLite + BM25 + 向量 + 重排的 CLI/MCP 检索基础设施；minidoc 是 2020 年把 Bleve MatchQuery 塞进 TUI 的单机小工具。
- [nowen-note：开源自托管的笔记与知识库](nowen-note-开源自托管的笔记与知识库.md)——同为笔记管理但形态相反：nowen-note 是 Web / Docker 自托管、多端同步的知识库；minidoc 是单用户、终端内、数据只在本机 `~/.minidoc` 的 TUI。

## 参考来源

- 仓库：<https://github.com/scottseotech/minidoc>
- README：<https://github.com/scottseotech/minidoc/blob/master/README.md>
- LICENSE：<https://github.com/scottseotech/minidoc/blob/master/LICENSE>
- go.mod：<https://github.com/scottseotech/minidoc/blob/master/go.mod>
- 源码：<https://github.com/scottseotech/minidoc/blob/master/command.go>、<https://github.com/scottseotech/minidoc/blob/master/indexer.go>、<https://github.com/scottseotech/minidoc/blob/master/model_custom.go>、<https://github.com/scottseotech/minidoc/blob/master/simpleapp.go>、<https://github.com/scottseotech/minidoc/blob/master/tree.go>
- Releases：<https://github.com/scottseotech/minidoc/releases>
- ungh 元数据：<https://ungh.cc/repos/scottseotech/minidoc>

> 核验说明：以上信息核验于 2026-12-29，来源为 `scottseotech/minidoc` 的 `master` 分支 README、LICENSE、go.mod、源码文件、ungh 文件清单 / Release 与 shields 徽章；未 clone、未构建、未运行，源码阅读结论未经执行验证。
