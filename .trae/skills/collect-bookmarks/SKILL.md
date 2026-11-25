---
name: collect-bookmarks
description: Turn a 收藏 URL list into notes for the rgb-wiki repo only, adding index rows, backlinks and link validation. Use when the user posts 收藏 plus GitHub or paper URLs. Not for other repos or general Q&A.
---

# collect-bookmarks

把用户 `收藏：<URL 列表>` 指令，落成 `rgb-wiki` 知识库中的单篇笔记、索引行、反向互链，并通过结构与链接校验。此技能面向本仓库的既有约定，**不改变目录结构或模板**。

## 触发
- 用户消息形如 `收藏：<URL>`（可一次多个；URL 可能缺 `https://` 前缀或连写）。
- **本技能为本仓库（rgb-wiki）专用**：一个 Markdown 为主、可直接在 GitHub 阅读的知识库。下文提到的路径一律相对**仓库根目录**，不写死绝对路径。

## 固定七步（按顺序执行，不跳步）

### 1. 抓真实信息（禁止 `api.github.com`，会限流）
逐个仓库并行抓取，优先用以下免鉴权入口：
- 元数据：`https://ungh.cc/repos/<o>/<r>` → `repo` 对象（`stars`/`forks`/`watchers`/`description`/`createdAt`/`updatedAt`/`pushedAt`/`defaultBranch`）。
- 文件清单：`https://ungh.cc/repos/<o>/<r>/files/<branch>` → `files[].path`（**可能不全，只当下界**）。
- Release：`https://ungh.cc/repos/<o>/<r>/releases`（**上限约 30 条**，超过只当下界）。
- 徽章兜底：`https://img.shields.io/github/<k>/<o>/<r>.json`，`<k>` ∈ `stars`/`forks`/`issues`/`contributors`/`license`/`languages/top`/`last-commit`/`created-at`（`languages/top` 取返回的 `name` 才是语言名）。
- 原文：`https://raw.githubusercontent.com/<o>/<r>/<branch>/<file>`，同时试 `main` 与 `master`，再试候选 README/LICENSE 文件名。
- `tags` 端点常 404 → tag 总数写"未核实"，只确认 Release 数。
- 许可文件名要逐一试探：`LICENSE`/`LICENSE.md`/`LICENSE.txt`/`LICENCE`/`COPYING`/`NOTICE`/`LICENSE.IOS`/`licenses/`/`LICENSES/`。
- ungh 与 shields 的 stars/forks 常不一致 → 两源都记，或取 shields 的"约"值。

### 2. 查重（先查，命中即跳过）
用**精确仓库名或 owner** 做 Grep（pattern 过宽会触发结果上限）。已收录的 URL 直接跳过，不新增、不重复。

### 3. 写单篇笔记（依 `templates/note.md`）
- 存放：GitHub 项目 → `docs/tools/github-projects/`；论文 → `docs/papers/`（论文**不镜像 PDF**）。
- 结构：`# 标题` → 一句话 → 状态/最近核验/适用范围 → `## 核心结论`（事实段 + 「**判断：**」段）→ 项目信息表 → 功能段 → `## 使用前需要注意`（每条以 `- **⚠️ …**` 起头）→ `## 什么时候会再看` → `## 相关笔记` → `## 参考来源` → 末尾"以上信息核验于 …"。
- **硬规则**：
  - 仓库内部一律用相对路径，不写绝对路径或 GitHub 域名。
  - 照录 README 的徽章/相对链接会被链接校验判为断链 → 改写成**纯文本引述**或 https 绝对链接。
  - 不写 `\( … \)` 行内 LaTeX → 改写为反引号代码。
  - 未 clone/未运行/未复现 → 在"最近核验"与结尾明确注明。
  - 区分事实、个人判断、未验证内容；易变信息逐条标注核验日期；"已整理"不等于"已验证"。

### 4. 更新索引页
- GitHub 项目：`docs/tools/github-projects/README.md`，四列表 `| 项目 | 用途 | 何时会再看 | 核实程度 |`。
- 论文：`docs/papers/README.md`，按四方向归类。
- 表末须保留那条单独的 `>` 终止符，再接空行与提示行。
- 末列写"仅阅读…未 clone / 未安装 / 未运行" + 全部 ⚠️ 风险标注，末尾固定「关注度数据为 <核验日期> 快照」。

### 5. 建反向互链
- 插入位置：目标笔记 `## 相关笔记` **段末、`## 参考来源` 之前**。
- `## 相关笔记` 首行固定写（示例，勿照抄为真实链接）：

```text
- 索引位置：[GitHub 项目收藏](README.md)。
```

- 优先选"结构最像 / 同类别 / 上下游"的既有笔记，用一句话写清对照点。

### 6. 跑校验脚本
执行本技能目录下的 `scripts/validate-notes.ps1`（遍历全库 `.md`，排除 `.git`），要求 `H1_ERRORS=0`、`FENCE_ERRORS=0`、`LINK_ERRORS=0`。有链接错误先修，再复跑。

### 7. 清理并汇报
- 删除临时脚本与落盘文件。
- 汇报：新增/跳过的数量、各仓库元数据与重点、⚠️ 风险标注、改动清单、校验结果，并**询问是否提交**。

## 边界与红线
- **敏感类别只记元数据与结构**，不写安装/使用步骤：DRM 规避、漏洞利用、系统配置改写、黑苹果、解锁显卡、虚拟定位、无许可证闭源二进制分发、越狱提示词、网课刷课脚本、OSINT/侦察、逆向工程、代理/机场/分流/软路由、非官方反代/协议逆向、账号自动化/签到刷量、RFID/NFC 读写克隆、越狱/侧载/JIT、网络扫描与隧道。
- 只收官方一手入口；不提交密钥、密码、个人数据。

## Git 规范
- **仅在用户明确要求时提交**；默认不主动 commit/push。
- 提交时作者必须为 `kzhang3-rgb <kzhang3@my.hpu.edu>`，**不得出现任何 AI/Agent 署名**（含 Co-authored-by 等 trailer）。
- 消息风格沿用仓库既有约定，例如 `collect: add N GitHub project notes and M paper note(s), cross-link related entries`。

## 环境坑（Windows / PowerShell）
- 复杂多行逻辑必须写成 `.ps1` 再 `-File` 执行（`-Command` 不支持 heredoc，`$` 易被吞）。
- 读中文 Markdown 必须 `Get-Content -Encoding UTF8`。
- 请求加 `-Headers @{'User-Agent'='Mozilla/5.0'}` 与 `-TimeoutSec`（文件清单给 60s）。
- `Read` 工具有 64KB 限制 → 大 JSON/HTML 用 PowerShell 打印摘要，或读落盘的命令输出日志。
- 长命令输出被截断 → 用 `CheckCommandStatus` 的分页参数，或直接读 `output.log`。
- 自写 `.ps1` 若含非 ASCII 又无 BOM，Windows PowerShell 5.1 会按本地代码页（GBK）误读并报解析错 → 脚本保持 **ASCII-only**，或存为 **UTF-8 BOM**。
- 并行工具调用上限 16。
