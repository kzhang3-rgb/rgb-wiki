# z-skills：一组可复用的中文 Agent 技能库

> 记录它把"网页采集 / 视频下载 / 文档解析 / 排版成书 / 手写风 PPT / 会动的 SVG 解析图"等中文工作流沉淀成 **23 个可安装 Agent Skills** 的做法，也记下三个使用前要点：**仓库没有统一的根许可证**、**部分技能用 Anthropic 专有条款**、以及**技能里保留了作者本机路径、依赖需自备**。

- 状态：草稿
- 最近核验：2026-11-24（阅读 `main` 分支 `README.md`、文件清单（570 项）与顶层文件、各子目录 `SKILL.md` 路径清单、`z-excel-editor` / `z-md-to-pdf` / `z-poetry-book` / `z-xiaohongshu-cards` 的许可证原文、ungh.cc / shields.io 元数据；**未 clone、未安装任何 Skill、未运行任何脚本**）
- 适用范围：支持 **Agent Skills** 的编码 / 桌面 Agent（README 以 `npx skills add` 与手动拷贝到 Agent 的 `skills` 目录为主）；多数技能依赖 **Python 3** 与额外系统工具 / 模型 API

## 核心结论

**项目自述（事实）**：描述为 `A collection of reusable skills`，README 自述 `z-skills 是一组可复用的本地 Agent Skills，用来把常见工作流沉淀成稳定能力`。一句话——**一批面向中文创作、知识管理与自动化的可安装 Agent 技能合集**。

**四个最该记住的点：**

1. **它是"合集"而非单一工具**：README 列出自述 **23 个 Skill**，另有 `z-life-hub` 家庭生活管理技能组；覆盖 **网页素材采集（`z-web-pack`）、视频下载（`z-video-downloader`）、文档解析（`z-smart-xparse`）、Markdown 转 Word/PDF、诗词与技术文章成书（`z-poetry-book`）、文凭格式刷（`z-docx-format-brush`）、手写风 PPT / 动画、会动的解析图（`z-dongxi`）、小红书卡片、手写字体、人生轨迹长图、夯到拉排行榜** 等。
2. **安装走"按需 + 拷贝目录"**：可用 `npx skills add tjxj/z-skills --skill <name>` 单装，或 clone 后把整个技能目录 `cp -R` 到宿主 Agent 的 skills 目录；**目录名与 Skill 的 `name` 不一定相同**（例：`z-poetry-book` 的 Skill 名为 `poetry-book`）。
3. **每个技能自带 `SKILL.md` 与脚本**：目录结构统一为 `SKILL.md` + `scripts/` + `assets/` +（多数含）`evals/`、`tests/`；README 强调"**每个 skill 都以自己的 `SKILL.md` 为准**"。
4. **仓库没有统一的根许可证**：根目录**没有 `LICENSE`**（shields 报 "not specified"），许可证**散落在个别技能目录**，且条款不一——见下表。

**我的判断（未经实测）**：这是一个**面向中文场景、覆盖面很宽的个人技能库**，把"**能渲染 / 能校验的一步步脚本**"当成技能的核心，方向与"Agent Skills 可复用化"一致。但必须留意三点：**它没有统一的根许可证**，各技能授权**各自为政**（其中 `z-excel-editor` 用的是 **Anthropic 专有条款**，明确禁止提取 / 复制 / 改作 / 分发）；README 自己说明**部分技能保留了作者本机路径（如 `/Users/zz/...`）与外部能力约定，需自行替换**；且**没有统一的一键依赖安装脚本**。所有功能描述**均照录 README，我未 clone、未安装、未运行**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [tjxj/z-skills](https://github.com/tjxj/z-skills) |
| 描述 | `A collection of reusable skills`（README 自述：一组可复用的本地 Agent Skills，当前共 23 个 Skill） |
| 许可证 | **无根许可证**（根目录无 `LICENSE`，shields 报 "not specified"）；许可证散落于个别技能：`z-md-to-pdf/LICENSE`、`z-poetry-book/LICENSE`、`z-xiaohongshu-cards/LICENSE` 均为 **MIT**；`z-excel-editor/LICENSE.txt` 为 **Anthropic 专有条款**（© 2025 Anthropic, PBC，禁止提取 / 复制 / 改作 / 分发 / 逆向） |
| 主语言 | **Python 57.8%**（shields.io `languages/top`，2026-11-24）；文件构成 570 项中 `.md` 111、`.svg` 79、`.py` 75、`.json` 69、`.png` 63、`.jpg` 59、`.xsd` 39 |
| 技术栈 | **Python 3** 脚本为主，辅以 **Node.js**（`npx skills`、部分渲染脚本 `.cjs`）与 **系统工具**：`ffmpeg` / `ffprobe`、`yt-dlp`、**XeLaTeX / latexmk / Ghostscript**（成书与 PDF）、部分技能依赖 **模型 API**（如阿里云百炼 `qwen-audio-3.1-tts-next`） |
| 关注度 | **675 Star / 116 Fork / 7 关注**（ungh.cc，2026-11-24）；shields 报 682 Star、117 Fork |
| 开放 Issue / 贡献者 | **2 开放 Issue**、**1 贡献者**（shields.io，2026-11-24） |
| 维护状态 | **2026-06-06 创建**；`pushedAt` 2026-11-21、`updatedAt` 2026-11-22（ungh）；`last-commit` 徽章 "last saturday" |
| 默认分支 | `main` |
| 发行版 | **0 Release**（ungh 返回空）；技能通过 `npx skills` 或目录拷贝分发 |
| 体积 | **570 文件**（ungh 文件清单，属下界；一次抓取为 547，接口可能分页，取较大值 570） |

## 使用前需要注意

- **⚠️ 没有统一的根许可证，授权各自为政**：根目录**没有 `LICENSE`**；只用个别技能目录里的许可证，且条款不同。**再分发 / 商用前必须逐个技能核对**，不能假设整套都是宽松许可。
- **⚠️ 至少一个技能是 Anthropic 专有条款**：`z-excel-editor/LICENSE.txt` 采用 © 2025 Anthropic, PBC 的条款，**明确禁止提取 / 复制 / 改作 / 分发 / 逆向**——该技能**不可按 MIT 类思路再分发**。
- **⚠️ 技能保留了作者本机路径与外部约定**：README 自己说明**部分 Skill 保留了作者本机路径（如 `/Users/zz/...`）和外部能力约定，首次使用需替换为自己的工作区 / 环境**，并把被引用的外部 Skill / 服务另行准备。
- **⚠️ 没有统一依赖安装脚本**：多数技能需要 **Python 3 + 额外包 / 系统工具**（`ffmpeg`、`yt-dlp`、LaTeX 工具链等），甚至**额外的模型 API Key**（如百炼）；连不上或缺少依赖会直接失败，需按各 `SKILL.md` 自行配置。
- **⚠️ 视频下载类技能受平台条款与风控约束**：`z-video-downloader` 覆盖 YouTube / B 站 / 视频号等，README 亦提示"**平台可用性受登录态、风控和解析服务状态影响**"；使用须遵守各平台条款，**本篇只记元数据与结构**。
- **⚠️ 单人项目**：**1 贡献者、2 开放 Issue**，无正式 Release，**长期维护与质量一致性无承诺**。

## 什么时候会再看

- 要给中文创作 / 知识管理流程找"**现成可装的 Agent 技能**"时
- 想参考"**技能内含脚本 + 资源 + 评测，逐步可校验**"的组织方式时
- 想对照其它技能库（K12 教师技能、科研技能等）时（见"相关笔记"）

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [k12-teacher-skills](k12-teacher-skills-面向K12教师的Claude技能与评测.md)：同为"**面向 Agent Skills 的技能合集 + 内置评测**"，那条是**教育垂类的官方技能包（Apache-2.0）**，本篇是**中文通用工作流合集（无根许可证）**，可对照两种技能库在"授权与垂类"上的差别。
- [svg-diagram](svg-diagram-手写SVG图表的Agent技能与linter.md)：其 `z-dongxi` / `z-life-trajectory` 同样走"**生成 SVG 图表 + 自检**"的路子，可对照两套 SVG 生成技能的实现取舍。
- [Supervisor-Skills](Supervisor-Skills-把博导经验炼化成AI科研副导师技能.md)：同为"把一套经验沉淀成可按需安装的 Agent 技能"的案例，可对照"通用工作流"与"科研垂类"两种技能化思路。
- **同为"中文 Agent 技能清单"**：[muse-skills：300 条中文 Muse 技能合集](muse-skills-300条中文Muse技能合集.md)——本篇是面向编码 / 通用 Agent 的**可复用技能库**（有 SKILL 结构）；那篇是面向普通人的**生活琐事指令合集**（纯文本）。可对照"**工程化技能包**"与"**生活化玩法清单**"两种组织方式。

## 参考来源

- GitHub 仓库：<https://github.com/tjxj/z-skills>
- README：<https://github.com/tjxj/z-skills/blob/main/README.md>
- 元数据来源：ungh.cc（`repos` / `files`）与 shields.io 徽章，均于 2026-11-24 核验；许可证原文取自 `raw.githubusercontent.com`（`z-excel-editor/LICENSE.txt`、`z-md-to-pdf/LICENSE`、`z-poetry-book/LICENSE`、`z-xiaohongshu-cards/LICENSE`）
