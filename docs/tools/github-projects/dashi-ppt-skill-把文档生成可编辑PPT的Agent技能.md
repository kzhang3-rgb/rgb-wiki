# dashi-ppt-skill：把文档生成可编辑 PPT 的 Agent 技能

> 记录这个"把文档丢给 AI Agent，生成**浏览器里可继续编辑、还能一键导出可编辑 PPTX**"的演示文稿技能；也记下三个使用前要点：**AGPL-3.0 + 导出引擎是专有子包**、**GitHub 上只有 1 个 Release 且只是素材包（无版本化产品发布）**、以及它**靠 `npx dashi-ppt-skill@latest` 安装、依赖本机 Chrome/Chromium/Edge**。

- 状态：草稿
- 最近核验：2026-11-24（阅读 `main` 分支 `README.md` 与文件清单（383 项）、根 `LICENSE`（AGPL-3.0 全文）、ungh.cc / shields.io 元数据、Release 列表；**未 `npx` 安装、未运行、未生成任何 PPT、未接任何模型**）
- 适用范围：**AI Agent 技能**（Claude Code / Codex / 豆包 / Marvis 等本地 Agent）；需 **Node.js 20+**；导出 PPTX / PDF 还需本机装有 **Chrome / Chromium / Edge**（可用 `CHROME_PATH` 指定）

## 核心结论

**项目自述（事实）**：描述为 `An AI-agent skill that generates browser-editable presentations from multiple visual themes, exportable to HTML, PDF, and PPTX.` 一句话——**面向职场汇报的"文档→可编辑 PPT"Agent 技能**，产物既是可在浏览器直接改的网页版 PPT，也能导出成真实可编辑的 PPTX。

**五个最该记住的点：**

1. **产物即编辑器**：生成的每页由"版式 + 文案字段"构成，页面自带控制台（滑杆、开关、下拉）可调**布局、模块数量、配色、页面重点、翻页动画**；点击任意文字就地修改、点击或拖拽替换图片/视频槽。
2. **规模化的版式库**：自述 **12 套视觉主题、1020 个版式页面、8576 个可调控件**，含雷达图 / 瀑布图 / 桑基图 / 甘特图等图表，以及 SWOT、波特五力、PEST、商业模式画布等分析模型版式。
3. **一键导出与"直出 PPTX"**：可导出 **HTML 离线包 / PDF / 可编辑 PPTX**；也能跳过 HTML 中间态，直接让 Agent 从提示词生成 PPTX。
4. **安装方式与依赖**：`npx dashi-ppt-skill@latest`（国内可加 `--registry=https://registry.npmmirror.com`）；**导出 PPTX / PDF 依赖本机 Chrome / Chromium / Edge**，本地预览服务默认**在局域网内可访问**（导出接口仅对本机开放）。
5. **授权有两层**：主体为 **AGPL-3.0**，但**子包 `project/packages/html-deck-to-pptx`（导出引擎）是专有组件**，仅授权作为本技能组成部分使用，不得单独提取/再分发。

**我的判断（未经实测）**：这是"**Agent 技能**"路线在"演示文稿"场景里做得比较完整的一个——**把"生成后还要继续改"当作第一性问题**（就地编辑 + 控制台 + 直出可编辑 PPTX），方向对。但要留意：**GitHub 上只有 1 个 Release，且 tag 是 `readme-assets-v1`（README 素材包，日期 2026-07-07），并非产品版本发布**，分发实际走 npm；**关注度约 1.1 万★但仅 2 位贡献者**；**授权是 AGPL-3.0（含专有导出子包）**，且**一套 10 页 PPT 自述约消耗 10 万 token**。所有功能与描述**均照录 README，我未安装、未运行、未生成任何 PPT**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [chuspeeism/dashi-ppt-skill](https://github.com/chuspeeism/dashi-ppt-skill) |
| 描述 | `An AI-agent skill that generates browser-editable presentations from multiple visual themes, exportable to HTML, PDF, and PPTX.` |
| 许可证 | **AGPL-3.0**（根 `LICENSE`，AGPLv3 全文 34,523 字节）；**导出引擎子包 `html-deck-to-pptx` 为专有组件**（README 自述） |
| 主语言 | **JavaScript 92.7%**（shields.io `languages/top`，2026-11-24）；文件构成 383 项中 `.woff2` 186、`.mjs` 74、`.js` 44、`.jsx` 15、`.md` 9 |
| 技术栈 | **Agent Skill**（`SKILL.md` 驱动）；产物为 **HTML 网页演示**；导出 **HTML / PDF / 可编辑 PPTX**（PPTX/PDF 依赖本机 Chrome/Chromium/Edge） |
| 关注度 | **10,951 Star / 928 Fork / 34 关注**（ungh.cc，2026-11-24）；shields 报 11k Star / 931 Fork |
| 开放 Issue / 贡献者 | **15 开放 Issue**、**2 贡献者**（shields.io，2026-11-24） |
| 维护状态 | **2026-06-10 创建**；`pushedAt` 2026-11-06、`updatedAt` 2026-11-22（ungh）；`last-commit` 徽章 "november" |
| 默认分支 | `main` |
| 发行版 | **1 Release**（`readme-assets-v1`，2026-07-07，为 README 素材包，**非产品版本**）；产品分发走 npm `dashi-ppt-skill` |
| 体积 | **383 文件**（ungh 文件清单，属下界）。顶层仅 `LICENSE` / `README.md` / `README.en.md`（其余集中在版式库子目录） |

## 使用前需要注意

- **⚠️ 授权是 AGPL-3.0（强 copyleft）+ 专有导出子包**：分发修改版，或**基于它通过网络对外提供服务（如 SaaS）须以 AGPL-3.0 公开完整对应源代码**；同时**导出引擎 `html-deck-to-pptx` 为专有组件**，不得单独提取或再分发（其 v0.2.7 及之前历史版本曾以 MIT 发布，**该授权仅对历史版本有效**）。
- **⚠️ GitHub 无产品版本发布**：仓库仅 **1 个 Release 且是 `readme-assets-v1` 素材包**（2026-07-07）；实际安装/更新走 **npm**（`npx dashi-ppt-skill@latest`），版本与可追溯性依赖 npm 而非 GitHub Release。
- **⚠️ 安装会执行 npm 脚本 + 依赖本机浏览器**：`npx ...@latest` 会**首次自动安装依赖**、并做一次**静默版本检查（只拉取版本号）**；导出 PPTX/PDF **必须有本机 Chrome / Chromium / Edge**，否则无法导出。
- **⚠️ 本地预览服务默认在局域网可访问**：README 自述"本地预览服务默认在同一局域网内可访问，仅供浏览，导出接口只对本机开放"——**局域网内其他设备可浏览你的 PPT 预览**，涉密内容需自行评估。
- **⚠️ 消耗 token 不低**：README FAQ 自述"一套 10 页 PPT 实测约 **10 万 token**（随文档长度与往返修改浮动）"，且需要能读写文件并执行 shell 的本地 Agent；**普通网页 Chatbot 不推荐**（生成器需本地 Node.js 环境）。
- **⚠️ 关注度与贡献者不匹配**：约 **1.1 万★却仅 2 位贡献者**，社区兜底与长期维护承诺有限；功能与版式库未来可能变动。

## 什么时候会再看

- 需要"**把已有文档快速变成一份结构完整、视觉统一、还能继续改**"的汇报/路演材料时
- 想参考"**生成产物即编辑器**"（控制台调参 + 就地编辑 + 直出可编辑 PPTX）这类做法的实现思路时
- 想对照其他"Agent 技能 / 演示文稿生成"类项目时（见"相关笔记"）

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [scientific-agent-skills](scientific-agent-skills-面向科研的177个Agent技能库.md)：同属 **Agent 技能库**（都遵循 Agent Skills 约定、都提醒"技能可执行代码需自行审阅"），可对照"**专用单技能**"与"**大规模技能集合**"两种组织方式。
- [free-claude-code](free-claude-code-把编码Agent路由到免费模型的工具.md)：那是**把编码 Agent 接到多模型/多服务商的本地路由**，本篇是**跑在这些 Agent 上的技能**——可对照"**Agent 宿主**"与"**Agent 技能**"的分工。
- [agent-skills](agent-skills-给AI编码Agent的生产级工程技能集.md)：同为面向编码 Agent 的技能集，可对照两者在技能数量、覆盖领域与安装方式上的差异。

## 参考来源

- GitHub 仓库：<https://github.com/chuspeeism/dashi-ppt-skill>
- npm 包入口（README 自述）：<https://www.npmjs.com/package/dashi-ppt-skill>
- 元数据来源：ungh.cc（`repos` / `releases` / `files`）与 shields.io 徽章，均于 2026-11-24 核验
