# mythpen：本地优先的 AI 小说创作桌面应用

> 记录它把"角色 / 世界观 / 伏笔 / 大纲 / 时间线 + AI 写作助手"收进一个本地桌面 App 的做法，也记下三个使用前要点：**GPLv3**、**数据存在 `~/.mythpen/` 的 SQLite**、以及它是个**版本仍停在 0.1.x 的单人项目**。

- 状态：草稿
- 最近核验：2026-11-24（阅读 `main` 分支 `README.md`、根 `LICENSE`（GPL-3.0 全文）、文件清单（170 项）与顶层文档、ungh.cc / shields.io 元数据、Release 列表；**未 clone、未 `pnpm install`、未运行、未导入任何书稿、未接入任何模型 API**）
- 适用范围：**桌面端**（Tauri v2：`.dmg` / `.msi` / `.AppImage`）；开发态可在**浏览器**运行（前端 + Express 后端）；需 **Node.js ≥ 20 + pnpm ≥ 9**

## 核心结论

**项目自述（事实）**：描述为 `📝角色/关系/伏笔/大纲/世界观/时间线，多语言支持，自动化小说创作驾驶舱。Local-first AI assistant for novel writing, character management, worldbuilding and story timeline tracking.` 一句话——**面向小说创作者的本地优先 AI 创作驾驶舱**，把设定管理与 AI 写作放在同一个 App 里。

**四个最该记住的点：**

1. **它的"设定管理"是核心资产**：角色、人物关系、**伏笔**、大纲、**世界观**、**时间线**统一在一个地方管理。README 里最有辨识度的是 **Payoff Board（"打脸 / 揭秘 / 回归"看板的爽点排期）**——为爽文项目在看板上规划"face-slap / reveal / comeback"节拍，并由 AI 设计排期。
2. **两种 AI 写作模式 + 整本书导入**：**Writing**（引导式 6 步工作流）与 **Collab**（AI 共同作者），支持 **OpenAI 与 Claude**；**AI Book Import** 可导入已有 **TXT / EPUB**，由模型识别**分卷与章节**，再自动构建角色、世界观、时间线、伏笔与**叙事记忆**。
3. **本地优先**：数据存在 **`~/.mythpen/` 下的 SQLite**（后端 Express 5 + `sql.js`），**无需云**；编辑器支持加粗 / 斜体 / 下划线快捷键，章节本地自动保存。
4. **国际化覆盖 11 种语言**（简繁中文、英、日、韩、法、西、俄、德、意、葡），且是 **Tauri v2 跨平台桌面**、也能在浏览器里开发运行。

**我的判断（未经实测）**：这是"**AI 辅助 + 本地优先**"在**长篇网文创作**场景的一个较完整实现——**把"设定一致性"当一等公民**（伏笔板、时间线、叙事记忆），这正是长篇容易崩的地方，方向是对的。但要留意两点：**它还是 `0.1.x` 早期版本**（17 个 Release 但最新仅 `v0.1.3`），**且是单人项目**（110★、1 贡献者）；授权是 **GPLv3（强 copyleft）**，二次分发 / 商用需遵守其条款。所有功能与描述**均照录 README，我未 clone、未安装、未运行**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [niyongsheng/mythpen](https://github.com/niyongsheng/mythpen) |
| 描述 | `📝角色/关系/伏笔/大纲/世界观/时间线，多语言支持，自动化小说创作驾驶舱。Local-first AI assistant for novel writing, character management, worldbuilding and story timeline tracking.` |
| 官网 / 下载 | <https://mythpen.looplooptech.com>（含 `#download` 下载入口） |
| 许可证 | **GPL-3.0**（根 `LICENSE`，GPLv3 全文 35,149 字节） |
| 主语言 | **TypeScript 54.5%**（shields.io `languages/top`，2026-11-24）；文件构成 170 项中 `.ts` 48、`.tsx` 38、`.js` 28、`.rs` 3 |
| 技术栈 | 前端 **React 19 + TypeScript 5 + Zustand** · 后端 **Express 5 + sql.js** · 桌面 **Tauri v2** · AI **OpenAI 兼容**（支持 OpenAI 与 Claude） |
| 关注度 | **110 Star / 20 Fork / 0 关注**（ungh.cc，2026-11-24）；shields 报 110 Star |
| 开放 Issue / 贡献者 | **2 开放 Issue**、**1 贡献者**（shields.io，2026-11-24） |
| 维护状态 | **2026-07-04 创建**；`pushedAt` 2026-11-20、`updatedAt` 2026-11-20（ungh）；`last-commit` 徽章 "last friday" |
| 默认分支 | `main` |
| 发行版 | **17 Release**（未达 ungh 30 条上限，视为较完整；最新 `v0.1.3`，2026-11-19；`v0.1.2` 2026-11-12、`v0.1.1` 2026-11-11、`v0.0.21` 2026-11-06 …） |
| 体积 | **170 文件**（ungh 文件清单，属下界）。顶层含 `README.md` / `README.zh.md` / **`CLAUDE.md`**(6 KB) / `package.json` / `pnpm-lock.yaml` / `biome.json` |

## 使用前需要注意

- **⚠️ 授权是 GPLv3（强 copyleft）**：可自由使用与修改，但**分发衍生作品时须同样以 GPLv3 开源**；若要闭源商用需另做评估。与 MIT / Apache 系不同，这点先看清楚。
- **⚠️ 单人项目、版本仍早期**：**110★、1 贡献者、2 开放 Issue**；虽有 17 个 Release，但版本号仍停在 **`0.1.x`**，说明功能与数据格式可能仍会变动，**长期可用性无承诺**。
- **⚠️ 本地优先 ≠ 无外部依赖**：数据确实在你本机（`~/.mythpen/` 的 SQLite），但**AI 写作与整本书导入需你自备模型 API Key（OpenAI / Claude）**，届时你的书稿内容会**发送给所选模型服务**；离线 / 合规要求高时需自行评估。
- **⚠️ 仓库含 `CLAUDE.md`**：该项目**承认使用 AI 编码工具辅助开发**（`CLAUDE.md` 6 KB 为 Claude Code 的工程约定），阅读源码时需把"AI 生成代码"与"人工设计"分开看。
- **⚠️ 下载渠道不唯一**：除 GitHub Release 外，官网 <https://mythpen.looplooptech.com/#download> 也提供下载；**安装包的签名 / 公证情况我未核验**，macOS / Windows 上请自行确认来源与完整性。
- **⚠️ 创作内容版权归你，但工具的"AI 辅助"性质需自判**：它提供 AI 共同写作与整本书结构抽取，**产出内容的版权与平台规则由使用者自行负责**。

## 什么时候会再看

- 想写长篇（网文 / 连载）并需要一个"**设定一致性 + AI 辅助**"都在一起的本地工具时
- 想参考"**伏笔 / 爽点排期看板**"与"**导入已有书稿反向建设定**"这两种做法的实现思路时
- 想对照其他"AI 写小说"工具时（见"相关笔记"）

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [easy-writing](easy-writing-易创网文写作软件.md)：同为"**网文写作 + AI 辅助**"的桌面软件，也是本地优先 + BYOK；可对照两者在"设定管理"与"写作工作流"上的取舍。
- [chinese-novelist-skill](chinese-novelist-skill-从零生成10到50章中文小说的技能.md)：那是**面向 Coding Agent 的"从零写完整小说"技能包**（四阶段流水线 + 逐章校验），本篇是**带 GUI 的创作驾驶舱**——可对照"**Agent 技能**"与"**桌面应用**"两条落地路径。

- **同为 Tauri 桌面应用**：[Markpad](Markpad-轻量跨平台Markdown查看与编辑器.md)：本篇是垂类 AI 创作应用，Markpad 是通用 Markdown 编辑器，可对照桌面壳的不同用法。

## 参考来源

- GitHub 仓库：<https://github.com/niyongsheng/mythpen>
- 官网 / 下载：<https://mythpen.looplooptech.com>
- 元数据来源：ungh.cc（`repos` / `releases` / `files`）与 shields.io 徽章，均于 2026-11-24 核验
