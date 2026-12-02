# Claude-Code-Game-Studios：把 Claude Code 变成游戏工作室的模板

> 记录这个把 **Claude Code** 变成"**一整套游戏开发工作室**"的模板（**49 个 Agent + 75 个 Skill + 15 个 Hook + 14 条规则 + 62 个模板**）；也记下三个使用前要点：**MIT**、**它是让你 clone 的模板而非现成软件（不装依赖，靠已有的 Claude Code + Python 3 + Bash + Chrome）**、以及**作者自测发现"文档更多 ≠ 游戏更好"，因此默认走最轻路径**。

- 状态：草稿
- 最近核验：2026-11-24（阅读 `main` 分支 `README.md`（约 30 KB）、根 `LICENSE`（MIT 全文 1,066 字节）、文件清单（794 项）与顶层目录、Release 列表（11 条）、ungh.cc / shields.io 元数据；**未 clone、未安装、未在 Claude Code 中运行任何 skill/hook、未生成任何游戏**）
- 适用范围：**Claude Code 模板**（在项目根目录启动 `claude` 会话）；主要开发在 **Windows 10 + Git Bash**，hooks/脚本亦在 **macOS（stock bash 3.2 / BSD 工具）与 Linux** 上测试；游戏默认产出为**浏览器游戏**

## 核心结论

**项目自述（事实）**：仓库描述为 `Turn Claude Code into a full game dev studio — 49 AI agents, 75 workflow skills, and a complete coordination system mirroring real studio hierarchy.`。README 的一句话是——"描述一个游戏，Claude Code 问几个问题、写一份单页 brief，并据此构建一个可玩的浏览器游戏；之后你一步步改它、养它、收尾它"。

**四个最该记住的点：**

1. **两条路径：轻路径与 Studio 模式**：默认是轻路径——`/prototype`（问几个问题 → `design/game-brief.md` 单页 brief → 产出 `prototypes/<name>/` 里的可玩浏览器游戏）→ 玩与改（改动作为可回退的检查点）→ 成长（变成正式的 **Vite + TypeScript** Web 工程，一次加一个特性）→ `/cut` 收尾。重型 **Studio 模式**（49 个 Agent 的三级组织、GDD、Architecture、Epics/Sprints、Phase gate、`team-*` 协作流水线）在项目长大后由 `/next-step` 建议开启。
2. **`project.yaml` 是唯一配置源**：`modes.rigor` 是关键开关（`minimal` 默认 / `standard` / `full`），它下面聚合了六个细分旋钮（workflow、docs.density、qa.level、story_granularity、review_mode、team.size）；还有 `system_overrides`、`testing.strict` 两个"逃生口"，且 `review_mode`、`team.size`、`modes.automation` 可**按开发者个人**在 `project.local.yaml` 覆盖。
3. **"看着它跑起来"的验证观**：README 强调"通过的测试说明不了菜单被画到屏幕外"——**凡是改变玩家可见内容的故事，在游戏被启动、被观察、截图存进 `production/qa/evidence/` 之前不算完成**；这一条在**每个 rigor 级别都成立**（包括 `minimal`，只是自动化测试可豁免）。
4. **作者自曝的对照实验**：作者用同一份 brief 在不同 `modes.rigor` 下做游戏并统计"第一行游戏代码之前写了多少文档"——`minimal` 是 **1 份**（单页 brief，0 分钟），`standard` 是 **30 份**（58 分钟）；结果两名盲评 + 一名真人试玩把 `standard` 排**最后**，"多出的 29 份文档买到的是可追溯性，不是更好的游戏"。这是它把轻路径设为默认的依据。

**我的判断（未经实测）**：这是一个把它"**用多 Agent + 强流程做一个创意生产场景**"的野心之作，而且**难得地给了自己的对照测量结果**（且结论对"重型流程"不利）——比同类"堆 Agent 数量"的模板更诚实。要留意三点：**它是模板不是产品**，一切依赖你机器上已有的 Claude Code、Python 3、Bash、Chrome 与网络（README 也说明缺工具时 hook "优雅失败"）；**热度极高但贡献者极少**（约 4 万★、shields 记 **1 贡献者**），社区兜底要靠 fork 与 Discussions；**它不随附任何成品游戏**（作者刻意不发布别人的游戏）。所有功能与描述**均照录 README，我未安装、未运行**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [Donchitos/Claude-Code-Game-Studios](https://github.com/Donchitos/Claude-Code-Game-Studios) |
| 描述 | `Turn Claude Code into a full game dev studio — 49 AI agents, 75 workflow skills, and a complete coordination system mirroring real studio hierarchy.` |
| 许可证 | **MIT**（根 `LICENSE`，MIT 全文 1,066 字节） |
| 主语言 | **Shell 91.2%**（shields.io `languages/top`，2026-11-24）；文件构成 794 项中 `.md` 674、`.sh` 68、`.json` 11、`.ts` 9、`.yaml` 9、`.js` 4、`.awk` 3、`.html` 2、`.tmpl` 2 |
| 技术栈 | **Claude Code 模板**：`.claude/agents/`（49）、`.claude/skills/`（75）、`.claude/hooks/`（18 个 bash 脚本）、`.claude/rules/`（14 条路径规则）、`docs/templates/`（62）；配置 `project.yaml` + `CLAUDE.md`；游戏引擎支持 **Web（默认，Vite + TypeScript）/ Godot 4 / Unity / Unreal Engine 5**；推荐 Node.js、jq |
| 关注度 | **40,697 Star / 5,339 Fork / 273 关注**（ungh.cc，2026-11-24）；shields 报 41k Star / 5.3k Fork |
| 开放 Issue / 贡献者 | **49 开放 Issue**、**1 贡献者**（shields.io，2026-11-24） |
| 维护状态 | **2026-02-12 创建**；`pushedAt` 2026-11-09、`updatedAt` 2026-11-23（ungh）；`last-commit` 徽章 "november" |
| 默认分支 | `main` |
| 发行版 | **11 Release**（未达 ungh 30 条上限，视为较完整；最新 `v1.3.0`，2026-11-09；另有 `v1.2.0` 2026-10-19、`v1.1.3` 2026-10-08 …） |
| 体积 | **794 文件**（ungh 文件清单）。顶层含 `CLAUDE.md` / `README.md` / `LICENSE` / `CHANGELOG.md` / `CONTRIBUTING.md` / `SECURITY.md` / `UPGRADING.md` / `project.yaml` 与 `.claude/`、`production/`、`studio-tests/` 等目录 |

## 使用前需要注意

- **⚠️ 这是"模板"，不是能直接跑的软件**：设计上要 **clone（或用模板）后在你自己的项目里编辑**；运行时依赖你已有的 **Claude Code**（建议原生安装器，或 Node.js 22+ 的 npm 安装）、**Python 3**（读 `project.yaml`）、**Bash**（跑 hooks）、**Chrome/Edge/Chromium**（`/prototype` 在无头浏览器里跑与截图）。缺工具时 hook 会"优雅失败"，**只是丢失校验**。
- **⚠️ 必须在项目根目录启动会话**：README 提醒，**在 `src/` 之类的子目录里启动 `claude` 会跳过本项目的 hooks、deny 规则与"先问后做"权限模式**。
- **⚠️ 它会产生大量文件与改动**：Studio 模式会生成 GDD、Architecture、Epics/Sprints 等文档并配合 git 提交；hooks 在提交/推送/读取/写入时会做校验，**其中"提交包含数据 JSON 但无 Python 校验"会被直接阻断**。
- **⚠️ 热度与贡献者严重不匹配**：约 **4 万★**却记 **1 贡献者、49 开放 Issue**；社区支持主要靠 GitHub Discussions，**长期维护与合并节奏由单人决定**。
- **⚠️ 作者自述部分能力"尚未被测"**：README 明确说**引擎路线（Godot / Unity / Unreal）与"用设计文档深化单一系统"两项虽已实现并通过框架自检，但还没有做过与前面同等的测试**。
- **⚠️ 引擎与平台细节多，需自行核对**：路径规则、引擎目录映射（`.claude/engines/engines.tsv`）、`modes.rigor` 的细分旋钮等都可能有版本差异；升级前应按 `UPGRADING.md` 区分"可覆盖"与"需手动合并"的文件。

## 什么时候会再看

- 想让 **Claude Code 具备一整套"多角色 + 分阶段"的游戏开发流程**，或想做"只用一次对话就出一个可玩原型"的尝试时
- 想参考"**把多 Agent 组织成工作室层级（Director / Lead / Specialist）+ 路径作用域规则 + Hook 校验**"的工程做法时
- 想参考"**如何用对照实验评估'更多流程/文档是否带来更好结果'**"这种务实的自评方式时（见"相关笔记"）

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [computer-repair-skill](computer-repair-skill-让Agent当电脑维修助手的技能包.md)：两者都是"**面向 Claude Code / 编码 Agent 的可安装内容包**"——本篇是**多 Agent 工作室模板**（游戏开发），那是**单领域 Skill 集**（电脑维修），可对照"整套多 Agent 体系"与"聚焦单一垂直技能的技能包"两种规模。
- [codex-chatgpt-web](codex-chatgpt-web-在Codex里用ChatGPT网页模型.md)：本篇面向 **Claude Code**，那是面向 **Codex** 的模型接入工具——可对照两家编码 Agent 的扩展生态与"换模型来源"的不同思路。
- [agency-agents](agency-agents-326个AI专家角色的Agent定义库与多工具安装器.md)：同为"**用大量预定义 Agent 角色扩展编码助手**"的思路，可对照两者在"角色数量、组织层级与安装方式"上的取舍。
- [pixelfx](pixelfx-244个像素特效与ClaudeCode技能.md)：同属"**用 Claude Code 做游戏**"的工具链——本篇是**一整套游戏开发流程模板**（Agent / Skill / Hook）；那是**一个专做像素特效的库 + 单个 Claude Code 技能**，可对照"**大而全流程**"与"**小而专资产**"两种游戏向技能形态。

## 参考来源

- GitHub 仓库：<https://github.com/Donchitos/Claude-Code-Game-Studios>
- Discussions：<https://github.com/Donchitos/Claude-Code-Game-Studios/discussions>
- 元数据来源：ungh.cc（`repos` / `releases` / `files`）与 shields.io（`stars` / `forks` / `issues` / `contributors` / `license` / `languages/top` / `last-commit`）徽章，均于 2026-11-24 核验
- README 与 `LICENSE` 原文：`raw.githubusercontent.com/Donchitos/Claude-Code-Game-Studios/main/`（2026-11-24 读取）
