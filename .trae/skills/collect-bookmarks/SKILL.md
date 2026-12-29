---
name: collect-bookmarks
description: Turn a 收藏 URL list into rgb-wiki notes with index rows, backlinks, and validation. Use when the user posts 收藏 with GitHub or paper URLs. Do not use for other repos or general Q&A.
---

# collect-bookmarks

把用户 `收藏：<URL 列表>`（兼容中英文冒号或空格分隔；可多条、可能缺 `https://` 或连写）落成 `rgb-wiki` 知识库中的单篇笔记、索引行与反向互链，并通过全库校验。**本技能为 `rgb-wiki` 仓库专用**，下文路径一律相对**仓库根目录**，不改变既有目录结构或模板。

> 本技能只覆盖「收藏」流程的特有规则。未在此列出的通用编写、命名、链接、附件、隐私与维护细则，一律以仓库根目录 `CONTRIBUTING.md` 为准；遇到本技能未覆盖的边界情况先查阅 `CONTRIBUTING.md`，两者冲突时以 `CONTRIBUTING.md` 为准。

## 固定七步（按顺序执行，不跳步）

### 1. 规范化与本地预查重（先查重、再抓取）
- **分类与主键提取**：
  - GitHub 项目：提取完整 `owner/repo`（忽略大小写、`.git` 后缀、尾斜杠、query 与 fragment）。
  - 论文：分开保存不带末尾 `v<n>` 的基础 `arXiv ID` 和输入指定的版本号。例如 `2611.22055v2` 用 `2611.22055` 查重，保留 `v2` 供核验。下文 `<id>` 均指基础 ID；无 arXiv 记录时按 DOI 或规范出版方 URL 查重。
  - 非 GitHub / 非论文 URL（如博客、GitLab、Hugging Face 等）：不强套项目或论文模板，标记跳过并在第 7 步说明（必要时建议改录 `inbox/`）。
- **大索引查重策略**：`docs/tools/github-projects/README.md` 体积远超单次 64 KB 读取上限，**禁止整文件读取**；一律用 `Grep`（不区分大小写）按 `owner/repo` 或 `arXiv ID` 检索索引页与正文。
- **跳过判定**：
  - GitHub：只有候选笔记的**主项目**与该 `owner/repo` 一致才直接跳过（仅 owner 相同、同名异主、被其他笔记引用均不算已收录）。
  - 论文：用基础 ID 检索索引与正文，确认候选笔记的主论文一致（仅引用不算）。记下已收录版本，在第 2 步核对指定版本或当前最新版；同版跳过，不同版更新原笔记与原索引项。

### 2. 按来源核验（含改名 / 版本二次查重）
**论文**：先读 `docs/papers/README.md` 的收录标准。
- 官方入口：抓取 `https://arxiv.org/abs/<id>` 核对提交历史与当前版本（输入带版本核验指定版本，不带则取最新）、首次提交与所读版本日期、作者与机构、发表状态、官方代码与数据；正文/图表优先读 `https://arxiv.org/html/<id>v<n>`。
- 引用量：用 OpenAlex `https://api.openalex.org/works/https://doi.org/10.48550/arxiv.<id>` 核对，注明来源与核验日期（arXiv 本身无引用数）。
- 版本与代码联动：同 ID 不同版本时，在原笔记注明版本差异并更新原索引项，不重复建文、不把旧版结论套到新版；会议版与预印本结论不同时分别注明出处；无 arXiv 记录时用出版方页面或 DOI，不编造字段。若官方代码仓库已收录在 `docs/tools/github-projects/`，直接相对路径链到 `../tools/github-projects/<笔记>.md`，不重复写代码说明。

**GitHub 项目**（禁止 `api.github.com`，会限流）：对通过预查重的仓库并行抓取免鉴权入口：
- 元数据：`https://ungh.cc/repos/<o>/<r>` → `repo` 对象（`repo` 规范名、`stars`/`forks`/`watchers`/`description`/`createdAt`/`updatedAt`/`pushedAt`/`defaultBranch`）。若返回的规范 `owner/repo` 与输入 URL 不同（仓库已改名或转移），**立即用规范名再做一次本地查重**。
- 文件清单：`https://ungh.cc/repos/<o>/<r>/files/<defaultBranch>` → `files[].path`（**可能不全，只当下界**）。
- Release：`https://ungh.cc/repos/<o>/<r>/releases`（**上限约 30 条**，超出只当下界）。
- 徽章兜底：`https://img.shields.io/github/<k>/<o>/<r>.json`，`<k>` ∈ `stars`/`forks`/`issues`/`contributors`/`license`/`languages/top`/`last-commit`/`created-at`（`languages/top` 取 `name` 才是语言名）。
- 原文：`https://raw.githubusercontent.com/<o>/<r>/<branch>/<file>`，**优先用 `defaultBranch`**，仅在 `ungh` 失败时回退试 `main` 与 `master`；许可文件逐一试探 `LICENSE`/`LICENSE.md`/`LICENSE.txt`/`LICENCE`/`COPYING`/`NOTICE`/`LICENSE.IOS`/`licenses/`/`LICENSES/`。
- 口径与降级：`tags` 端点常 404 → tag 总数写“未核实”，只确认 Release 数；ungh 与 shields 的 stars/forks 不一致时两源都记或注明来源；`ungh.cc` 故障/超时时用 `shields.io` + `raw.githubusercontent.com` 兜底并标注缺失字段；404 或私有仓库无法核验时不建笔记，记入第 7 步汇报。

### 3. 按类型写单篇笔记
- **存放与命名**（遵守 `CONTRIBUTING.md` 命名规范，禁空格、Windows 保留名及 `<>:"/\|?*`）：
  - GitHub 项目 → `docs/tools/github-projects/<repo名>-<中文短说明>.md`。
  - 论文 → `docs/papers/<中文短标题>-<一句话贡献>.md`（**不把 arXiv ID 写进文件名**，**不镜像 PDF**）。
- **论文结构**：依 `templates/paper.md` 记录元信息、核心结论（区分论文自述与我的判断）、方法与关键设计、是否仍然成立、使用前需要注意、相关笔记、参考来源与末尾核验声明；不套项目信息表或关注度快照。
- **GitHub 项目结构**：遵循 `templates/note.md` 的摘要与结论原则，并按本库既有项目笔记事实标准组织章节：`# 标题` → `>` 一句话 → 状态/最近核验/适用范围 → `## 核心结论`（`**事实：…**` 段 + `**判断：…**` 段）→ `## 项目信息`（元数据表）→ `## 功能与形态` → `## 使用前需要注意`（每条 `- **⚠️ …**` 起头）→ `## 什么时候会再看` → `## 相关笔记` → `## 参考来源` → 末尾“以上信息核验于 …”。
- **硬规则**：
  - 仓库内部一律用相对路径，禁止本地绝对路径（`/`、`~`、`C:\`、`file:`）或本仓库 GitHub 域名。
  - 照录 README 的徽章/相对链接会被判为断链 → 改写成**纯文本引述**或 https 绝对链接。
  - 不写 `\( … \)` 行内 LaTeX → 改写为反引号代码。
  - 未 clone/未运行/未复现 → 在“最近核验”与结尾明确注明；区分事实、个人判断与未验证内容；易变信息逐条标核验日期；“已整理”不等于“已验证”。

### 4. 更新索引页
- **GitHub 项目**：`docs/tools/github-projects/README.md`，四列表 `| 项目 | 用途 | 何时会再看 | 核实程度 |`。仅读取表尾最后若干行参照现有高密度字段格式（定位、`owner/repo`、许可、主语言、关注度、创建/推送日期、默认分支、Release 与文件数），在表末单独的 `>` 之前插入行，保留其后的空行与提示行；末列写实际核实范围、⚠️ 风险与关注度快照日期。
- **论文**：在 `docs/papers/README.md` 四个方向中只选一个，用现有无序列表格式写一项（笔记链接、版本标识、一句话摘要与核验日期）；该方向首次收录时替换“暂无收录。”；不插表格或 `>`。

### 5. 建反向互链
- 用 `Grep` 按关键词检索已有笔记，优先选“结构最像 / 同类别 / 上下游”的既有笔记，用一句话写清对照点。
- 插入位置：目标笔记 `## 相关笔记` **段末、`## 参考来源` 之前**。
- 新笔记 `## 相关笔记` 首行链回所属索引（论文用 `[论文收藏](README.md)`，项目用 `[GitHub 项目收藏](README.md)`）：

```text
- 索引位置：[GitHub 项目收藏](README.md)。
```

### 6. 跑校验脚本
执行本技能目录下的校验脚本（自动排除 `.git`、`.trae`、`.tmp`、`node_modules`）：

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\.trae\skills\collect-bookmarks\scripts\validate-notes.ps1
```

至少扫描到一个 Markdown 文件，且四项错误计数（`H1_ERRORS` / `FENCE_ERRORS` / `LINK_ERRORS` / `LATEX_ERRORS`）全为零才返回退出码 `0`；`FILES=0` 时先检查扫描根目录，其他错误按输出明细修复后复跑。

### 7. 清理并汇报
- 临时抓取脚本、代码与落盘文件统一写入仓库根目录下的 `.tmp/`（本项目约定的临时目录，替代系统默认 `%TEMP%` / `$env:TEMP`，已由 `.gitignore` 忽略），完成后全部清理。
- 汇报：新增 / 跳过 / 无法访问数量、各条目元数据与重点、⚠️ 风险标注、改动清单、校验结果，并**询问是否提交**。

## 边界与红线
- **禁止运行收藏目标项目的代码和程序**：核验与整理仅通过读取公开文档、源码与元数据完成，严禁执行目标项目中的任何源码、脚本、构建/安装命令或可执行程序，并在笔记中如实标注未运行/未实测。
- **敏感类别只记元数据与结构，不写安装 / 使用步骤**：DRM 规避、漏洞利用、系统配置改写、黑苹果、解锁显卡、虚拟定位、无许可证闭源二进制分发、越狱提示词、网课刷课脚本、OSINT/侦察、逆向工程、代理/机场/分流/软路由、非官方反代/协议逆向、账号自动化/签到刷量、RFID/NFC 读写克隆、越狱/侧载/JIT、网络扫描与隧道。
  - 命中时在笔记与索引中采用克制标注，例如：“仅作 XXX 的元数据与结构样本；本库只记元数据与结构、不写安装使用步骤”。
- 只收官方一手入口；不提交密钥、密码、个人数据。

## Git 规范
- **仅在用户明确要求时提交**；默认不主动 commit/push。
- 提交时作者必须为 `kzhang3-rgb <kzhang3@my.hpu.edu>`，**不得出现任何 AI/Agent 署名**（含 Co-authored-by 等 trailer）。
- 消息风格沿用仓库既有约定，例如 `collect: add N GitHub project notes and M paper note(s), cross-link related entries`。

## 环境坑（Windows / PowerShell）
- 复杂多行逻辑写成 `.ps1`（放仓库根目录 `.tmp/`，若脚本或工具读取 `%TEMP%` / `$env:TEMP` 也统一指向 `.tmp/`）再 `-File` 执行（`-Command` 不支持 heredoc，`$` 易被吞）。
- 读中文 Markdown 必须 `Get-Content -Encoding UTF8`。
- 请求加 `-Headers @{'User-Agent'='Mozilla/5.0'}` 与 `-TimeoutSec`（文件清单给 60s）。
- `Read` 工具单次 64 KB 上限 → 大 JSON/HTML 或超长索引（如 `docs/tools/github-projects/README.md`）用 `Grep`、分段 `offset`/`limit` 或 PowerShell 脚本摘要读取。
- 长命令输出被截断 → 分页查看或读落盘日志。
- 自写 `.ps1` 若含非 ASCII 又无 BOM，Windows PowerShell 5.1 会按本地代码页（GBK）误读并报解析错 → 脚本保持 **ASCII-only**，或存为 **UTF-8 BOM**。
- 并行工具调用上限 16。
