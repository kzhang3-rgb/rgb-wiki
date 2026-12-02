# Awesome-AI-Pedia：把 AI 工具与 Agent 经验收进一座 VitePress 知识库

> 记录它到底是一个"链接清单"还是一座真正的知识库：**仓库本质是一个用 VitePress 搭建的中文 AI 知识站**——内容不是一段段外链堆砌，而是仓库里 300 多篇自写 Markdown 正文（按 `claudeCode/`、`mcp/`、`skills/`、`cursor/` 等分类目录组织）；同时它必须先看清的两条边界：**MIT 只覆盖这份内容，正文质量与"收录标准"没有对外承诺**；**首页把流量导向一个微信社群**。

- 状态：草稿
- 最近核验：2026-11-24（阅读 `master` 分支 README 全文与根目录 `LICENSE`、完整文件清单（365 个文件）、ungh.cc / shields.io 元数据；**未 clone、未构建、未运行 VitePress、未逐个阅读各分类正文**）
- 适用范围：一个**中文 AI 知识与工具经验的文档站**（VitePress + GitHub Pages 在线访问）；面向想系统了解 Claude Code / Cursor / MCP / Skills / Prompt / RAG 等主流 AI 方向的中文开发者；**不是可安装的软件，也不是某个具体工具的源码**

## 核心结论

**项目自述（事实）**：README 开篇自述 "**Awesome AI Pedia** 是一个全面的 AI 知识库与博客平台"，官方一句话落在 "为开发者提供全面的 AI 工具使用指南、最佳实践和实战经验分享"。它把定位写成"**一个现代化 AI 知识库**"，核心特性列了五条：**全方位覆盖**（从 Claude Code、Cursor、MCP 到 Agent / Skills / Prompt 工程）、**实战导向**（从真实项目出发给可落地方案）、**本地搜索**（内置全文搜索）、**暗黑主题**、**自动部署**（推送到 `master` 即自动构建发布到 GitHub Pages）。

README 里有一句关键界定，直接回答了"这是不是链接堆砌"：

> 以下分类均对应仓库根目录的实际目录，可直接进入查看原始 Markdown。

也就是说，**它把内容真身放在仓库目录里**：`claudeCode/`、`cursor/`、`codex/`、`antigravity/`、`openclaw/`、`mcp/`、`Agent/`、`Harness Engineering/`、`prompt/`、`rules/`、`好的rules/`、`skills/`、`常用skills/`、`工具/`、`不可不知的Ai知识/`、`使用ai技巧/`、`开发ai应用相关问题/`、`部署ai/`、`vibe coding/`、`vibe design/`、`全栈/`、`Ai面试类/`、`其他/` 等。项目结构自述为：`docs/`（VitePress 站点入口），其余分类目录被 VitePress 以 `srcDir: '../'` 整体作为文档源，侧边栏由 `docs/.vitepress/utils/sidebar.ts` **自动扫描生成**。

**三条最值得记的点：**

1. **它是"自写正文 + 站内搜索"的知识站，而非纯外链清单。** 实抓 `master` 分支共 **365 个文件，其中 `.md` 有 316 个**。光看 README 的"收录"语气容易误判为导航库，但真身是**分类目录下的一篇篇中文 Markdown 文章**（例如 `不可不知的Ai知识/` 下有《AI 幻觉》《RAG（检索增强生成）》《什么是模型温度》《Chain-of-Thought（思维链）》等；`skills/` 下有 `MCP与skills的区别.md`、`什么是skills.md`、`如何编写自己的skills.md` 等；`好的rules/` 下有 `编码标准与实践.md` 等）。所以它更接近"**一个人的 AI 知识笔记 + 站点**"。
2. **覆盖面的确广，但"收录标准"没有对外写明。** 目录横跨 AI 编码助手（Claude Code / Cursor / Codex / Antigravity / OpenClaw）、MCP 生态、Prompt 与 Rules、Skills、部署与全栈、Vibe Coding/Design、AI 面试、"不可不知的 AI 知识"等。README 用"全方位覆盖"概括，但**我没有在仓库里找到一份明确的"收录门槛 / 审核流程 / 贡献规范说明正文"**——只有根目录一个 `CONTRIBUTING.md`（标题存在，正文未读），**是否有筛选标准：未核实**。贡献者徽章显示**仅 2 人**，作者自述署名 `AI-leader`，**内容更像单人主导**。
3. **存在明确的运营 / 引流语境。** README 正文有"**微信搜索 硬核 AI 社 回复「加群」，加入 AI 交流群**"的招揽，结尾附 Star History 图，并引导"如果这个项目对你有帮助，请给一个 ⭐ Star"。**未见赞助商段落**（这点与同类清单仓库不同），但**微信社群引流是实打实的商业/运营动作**。此外描述里点名的 "DSH 插件"确实对应仓库里的 `deepseek harness plugins/`（20 个文件）与 `deepseek harness/`（3 个文件）两个目录。

**我的判断（未经实测）**：这是一座**内容量明确、组织方式清晰、但质量与权威性需要自己逐篇判断**的中文 AI 知识站。它的价值取决于**具体某篇文章写得怎么样**，而不是它"收了多少条"——因为它是自写正文而非外链清单，无法用"收录量级"衡量价值。**我没有 clone、没有构建站点、没有逐篇阅读正文**，所以对正文质量、时效性、召回准确度**一律不下结论**；README 自述的"实战导向""可从真实项目出发"**均属自述，我未验证**。**轻量使用建议：把它当"某个 AI 方向要入门时，先来这里翻有没有对应主题的中文整理"，而不是权威一手资料。** 尤其涉及**安装命令、版本号、价格、配置项**的段落，请回到对应工具的官方文档核对。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [Awesome-AI-Pedia/Awesome-AI-Pedia](https://github.com/Awesome-AI-Pedia/Awesome-AI-Pedia) |
| 描述 | "🔥🔥🔥AI skills大全 mcp ai知识库 Agent 全维度 AI 资源百科，DSH插件 收录大模型、智能 Agent、RAG 检索增强、多模态、MLOps、AI 应用工具、AI面试集、Vibe coding 大全、零基础学习路线，持续更新前沿 AI 开源项目，开发者一站式 AI 导航库" |
| 归属 | 组织 `Awesome-AI-Pedia`（个人/小团队主导，README 署名 `AI-leader`；首页带微信社群"硬核 AI 社"引流） |
| 许可证 | **MIT**（根目录 `LICENSE`，篇幅约 1 KB，署名 **`Copyright (c) 2024 Awesome AI Pedia`**；注意 LICENSE 年份写 2024，而仓库创建于 2026-08，**年份与仓库时间线不一致**） |
| 主语言 | **TypeScript 48.2%**（shields.io `languages/top`，2026-11-24；主要是 VitePress 配置/脚本部分，正文为 Markdown） |
| 技术栈 / 内容形态 | **VitePress 文档站**（`docs/.vitepress/`：配置、主题、侧边栏生成器 `sidebar.ts`；`srcDir: '../'` 把仓库根当文档源）+ **GitHub Pages 自动部署**（`.github/workflows/`）+ Node/TS 构建脚本（`scripts/generate-index.ts` / `generate-indexes.cjs`）+ `start.sh` 一键启动；内容形态为**按分类目录组织的中文 Markdown 正文** |
| 关注度 | **769 Star / 71 Fork / 3 Watcher**（ungh.cc，2026-11-24）；开放 Issue **6**、贡献者 **2**（shields.io，2026-11-24）。**注：任务下发时给的 737 Star / 69 Fork 与本次实抓的 769 / 71 存在差异，以核验日抓取值为准** |
| 维护状态 | **2026-08-03 创建**；ungh 报 `pushedAt` 2026-11-12、`updatedAt` 2026-11-24，`last-commit` 徽章 "november"（**近期活跃，但贡献者仅 2 人**） |
| 默认分支 | `master`（README 明确"推送到 `master` 自动构建并发布"） |
| 发行版 | **0 个 Release**（ungh.cc，2026-11-24；README 未提供任何版本化下载，站点即为 GitHub Pages）。ungh 的 Release 上限约 30，**本仓库为 0，无需下界说明** |
| 体积 / 目录 | `master` 分支 **365 个文件**（其中 `.md` 316）；顶层以 `skills`（54）、`openclaw`（30）、`claudeCode`（30）、`prompt`（29）、`常用skills`（27）、`docs`（23）、`deepseek harness plugins`（20）、`不可不知的Ai知识`（19）、`rules`（14）、`mcp`（13）、`工具`（12）、`vibe coding 必知的常见知识`（11）为主；根目录含 `README.md`、`LICENSE`、`CONTRIBUTING.md`、`package.json`、`netlify.toml`、`start.sh`、`.env.example` 等 |
| 官网 / 文档 | 在线站：<https://awesome-ai-pedia.github.io/Awesome-AI-Pedia/>（README 指向的唯一"在线访问"入口） |

## 它包含什么（按目录实测）

- **AI 编码助手**：`claudeCode/`（自述含安装配置、常用命令、Browser 工具、Settings.json 详解）、`cursor/`、`codex/`、`antigravity/`、`openclaw/`。
- **生态与协议**：`mcp/`（自述含 Figma / 蓝湖 / 飞书 / Playwright / Context7 / Chrome DevTools 等 MCP 实战）、`Agent/`、`Harness Engineering/`。
- **提示词与规则**：`prompt/`、`rules/`（自述含 Next.js / Vue / NuxtJS / Flutter / Expo / Spring Boot / HTML & CSS 等 AI 编码规则）、`好的rules/`。
- **技能与工具**：`skills/`（Skills 概念、与 MCP 的区别、安装、自定义开发）、`常用skills/`（含 Superpowers、claude-mem、skill-creator 等条目）、`工具/`。
- **学习与实战**：`不可不知的Ai知识/`、`使用ai技巧/`、`开发ai应用相关问题/`、`部署ai/`、`vibe coding/`、`vibe design/`、`全栈/`、`Ai面试类/`、`其他/`；另有 `deepseek harness plugins/`（对应描述里的 "DSH 插件"）与 `AI视频/`、`subagents/` 等。
- **站点与构建**：`docs/` + `scripts/` + `start.sh` + `package.json`；`skills/release-skills` 在文件清单里是一个**符号链接**（mode `120000`，指向外部，未解析）。

## 怎么用

README 只给了**一种**上手方式（方法一，标注"推荐"）：

```bash
git clone https://github.com/Awesome-AI-Pedia/Awesome-AI-Pedia.git
cd Awesome-AI-Pedia

# 首次运行需要授予执行权限
chmod +x start.sh

# 一键启动：自动检查 Node 版本、安装依赖、启动 dev server
./start.sh
```

即：**clone → 跑 `start.sh`（自述会检查 Node 版本、装依赖、起 dev server）**，随后本地预览；线上则直接访问 GitHub Pages 站点。若只想看内容，**不必本地构建**——直接在网页端读 Markdown 或访问在线站即可。**我没有执行上述任何命令**，`start.sh` 的实际行为、依赖是否齐全**均未验证**。

## 使用前需要注意

**⚠️ ① "AI 资源百科/导航库"容易被误读成"链接清单"，它其实是自写正文站。** 判断它的价值时，别用"收录了多少条外链"这把尺子——真身是 **316 篇中文 Markdown 正文**。请按**具体主题的一篇篇内容**评估质量，而非按"条目量级"。

**⚠️ ② 内容质量、时效性与"收录标准"都没有对外保证。** 这是一个**贡献者仅 2 人**的仓库，README 未给出明确的收录门槛/审核流程；**是否有筛选标准：未核实**。AI 工具类话题**时效性极强**（安装命令、版本号、配置项、价格都可能过时），**凡涉及这些细节，请回到对应工具的官方文档核对**，不要直接照搬正文命令。

**⚠️ ③ 存在社群引流，注意区分"内容"与"运营"。** 首页有"**微信搜索 硬核 AI 社 回复「加群」**"的招揽与 Star 引导。**本仓库未见赞助商段落**（与很多同类清单不同），但**社群引流是明确的运营动作**，阅读与跟随时留意其立场。

**⚠️ ④ 许可证是 MIT，但 LICENSE 年份与仓库时间线对不上。** 根 `LICENSE` 为 MIT，署名 `Copyright (c) 2024 Awesome AI Pedia`，而仓库 `createdAt` 为 2026-08、`updatedAt` 为 2026-11。**这只是一个格式上的小信号**（年份疑似沿用模板未更新），**不影响 MIT 本身的效力**，但提示使用前对项目信息多留一分核对习惯。**MIT 只覆盖本仓库内容**，不涉及其中引用的任何第三方工具/素材的权利。

**⚠️ ⑤ 未 clone、未构建、未运行、未逐篇核验。** 以上"包含什么/怎么用"来自 README 与文件清单；**我没有 clone、没有跑 `start.sh`、没有构建站点、没有逐篇阅读正文**，不保证内容准确、链接有效或站点在本地可正常构建。

## 什么时候会再看

- 想为**某个主流 AI 方向（Claude Code / Cursor / MCP / Skills / Prompt / RAG / Vibe Coding）**快速找一份"中文整理"时，先来这里看有没有对应分类目录。
- 想对比"**同一个 AI 话题，不同中文整理**"的覆盖与写法的差异时（可对照 [everything-ai-coding](everything-ai-coding-聚合编程AI扩展资源的索引与一键安装库.md) 与 [agent-skills](agent-skills-给AI编码Agent的生产级工程技能集.md)）。
- 想研究"**用 VitePress + GitHub Pages 把一堆 Markdown 笔记做成可搜索知识站**"这套**低成本个人站点**模板时（`sidebar.ts` 自动扫描生成侧边栏是它的关键做法）。
- 想复盘"**README 自称『导航库/资源百科』、真身却是自写正文站**"这类定位与实质的偏差该怎么标注时（本篇即一例）。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同为"聚合类索引"，但对象与形态不同**：[everything-ai-coding：聚合编程 AI 扩展资源的周更索引与一键安装库](everything-ai-coding-聚合编程AI扩展资源的索引与一键安装库.md)——那是以**扩展/插件清单 + 一键安装**为主；本篇是**自写正文构成的知识站**。可对照"**清单式索引**"与"**内容式知识库**"两种聚合形态。
- **同覆盖 AI 编码助手生态**：[agent-skills：给 AI 编码 Agent 的生产级工程技能集](agent-skills-给AI编码Agent的生产级工程技能集.md)——那聚焦"技能集/注入 Agent"；本篇把 Claude Code / Cursor / MCP / Skills / Rules 一并收纳，可对照"**专而深**"与"**广而杂**"。
- **同为"官方/半官方清单"的可信度参照**：[awesome-deepseek-integration：DeepSeek 官方的"实用集成"清单](awesome-deepseek-integration-DeepSeek官方实用集成清单.md) 与 [public-apis：人工策展的免费 API 清单](public-apis-人工策展的免费API清单.md)——这两者的**收录标准与来源**更清晰，可用来对比本仓库"**收录标准未核实**"这点。
- **同为"持续更新的中文开源资源集锦"**：[HelloGitHub：每月一期的开源项目月刊](HelloGitHub-每月一期的开源项目月刊.md) 与 [free-voice-clone：本地免费语音克隆与音乐生成模型清单](free-voice-clone-本地免费语音克隆与音乐生成模型清单.md)——可对照"**由团队/社区持续维护**"与"**由 2 人主导**"在时效性和覆盖上的差别。
- **同为"资源聚合"但落点不同**：[system-prompts-and-models-of-ai-tools](system-prompts-and-models-of-ai-tools-收集各家AI工具系统提示词的仓库.md)——那是把各家 AI 工具的**系统提示词正文横向归档**的收录型仓库（个人作者、GPL-3.0、无版本化、源与授权存疑）；本篇是**自写正文构成的 AI 资源百科导航库**。
- **同为"资源聚合"，但主题更专、形态更单一**：[Awesome-LLMs-Datasets：大模型文本数据集汇总清单](Awesome-LLMs-Datasets-大模型文本数据集汇总清单.md)——那是**单一主题（大模型文本数据集）的分类清单**（单份大 `README` + 配套综述论文）；本篇是**多主题的 AI 资源百科导航库**（自写正文）。可对照"**专而深**"与"**广而杂**"两种聚合形态。
- **同为"中文 AI 资源 / 知识聚合"，形态不同**：[ai-guide：程序员鱼皮的 AI 资源大全与 Vibe Coding 零基础教程](ai-guide-程序员鱼皮的AI资源大全与Vibe-Coding教程.md)——本篇是**自写正文构成的知识站**；那篇是**一套系统教程（Vibe Coding）+ 导航索引 + 建站代码**（文档 CC BY-NC-SA 4.0 禁商用、`.vuepress` 代码 MIT）。可对照"**导航库**"与"**教程体系**"，以及各自的许可与收录标准。

## 参考来源

- 仓库主页与 README 全文（约 4.3 KB，核验日期 2026-11-24）：https://github.com/Awesome-AI-Pedia/Awesome-AI-Pedia
- 许可证：https://raw.githubusercontent.com/Awesome-AI-Pedia/Awesome-AI-Pedia/master/LICENSE（MIT，`Copyright (c) 2024 Awesome AI Pedia`）
- 元数据（Star / Fork / Watcher / 创建与推送时间 / 默认分支 / Release 列表 / 完整文件清单）：ungh.cc `repos`、`releases`、`files` 接口，2026-11-24
- 徽章值（license / stars / forks / issues / contributors / languages·top / last-commit / created-at）：shields.io，2026-11-24
- 在线站（README 指向）：https://awesome-ai-pedia.github.io/Awesome-AI-Pedia/
