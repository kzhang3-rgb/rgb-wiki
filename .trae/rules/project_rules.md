# rgb-wiki 项目规则

本文件是 `rgb-wiki` 知识库的项目级硬约束，适用于本仓库内的所有任务（不限「收藏」流程）。
通用编写细则以仓库根目录 [CONTRIBUTING.md](../../CONTRIBUTING.md) 为准；以下为跨任务必须遵守的红线，冲突时以 `CONTRIBUTING.md` 为准。

## 1. 编写规范

- 所有笔记遵循 [CONTRIBUTING.md](../../CONTRIBUTING.md)：按主题组织、一篇一个主题、每篇一个一级标题、正文从 `##` 起、内部链接用相对路径。
- 新增正式文章时同步更新所属主题目录的 `README.md`；跨主题内容只保留一份正文并互链。
- 区分事实、个人判断与未验证内容；未 clone / 未运行 / 未复现时须在笔记中如实标注，“已整理”不等于“已验证”。

## 2. 临时文件

- 临时脚本、代码、抓取缓存和中间文件统一放在仓库根目录下的 `.tmp/`，不使用系统默认 `%TEMP%` / `$env:TEMP`。
- `.tmp/` 已由 `.gitignore` 忽略，不纳入版本控制；任务结束后及时清理。

## 3. 安全边界

- **禁止运行收藏目标项目的代码和程序**：核验与整理外部项目时，严禁执行其源码、脚本、构建 / 安装命令或可执行程序，只通过公开文档、源码与元数据核验。
- 不提交密钥、密码、访问令牌、真实个人数据与未授权的内部信息。
- 敏感类别（DRM 规避、漏洞利用、逆向工程、代理 / 机场、账号自动化等）只记元数据与结构，不写安装 / 使用步骤。

## 4. Git 规范

- 仅在用户明确要求时提交；默认不主动 commit / push。
- 提交作者必须为 `kzhang3-rgb <kzhang3@my.hpu.edu>`，**不得出现任何 AI / Agent 署名**（含 Co-authored-by 等 trailer）。
- 提交信息沿用仓库既有风格，例如 `collect: add N GitHub project notes and M paper note(s), cross-link related entries`。

## 5. 校验

- 改动笔记后运行全库校验脚本 `.trae/skills/collect-bookmarks/scripts/validate-notes.ps1`，四项错误计数（`H1_ERRORS` / `FENCE_ERRORS` / `LINK_ERRORS` / `LATEX_ERRORS`）须全为零。
