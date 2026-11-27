# superpowers：给编码 Agent 的技能框架与开发方法论

> 一句话定位（README 自述）：**"a complete software development methodology for your coding agents"**——把一套**可组合技能**（brainstorming / writing-plans / TDD / code-review 等）装进**多种编码 Agent**，用**自动触发的技能**把"先想清楚再写代码"固化成强制工作流；本文仅记录其形态与边界，**未安装、未运行、未复现**。

- 状态：草稿
- 最近核验：2026-11-27（分段读完 `main` 分支 `README.md`（14,837 字符，401 行）、`main` 文件清单（236 项，ungh 下界）、`LICENSE`（MIT）；元数据取自 ungh.cc 与 shields.io。**未安装、未运行、未复现任何技能或安装脚本**）
- 适用范围：在 Claude Code / Codex / Cursor / Gemini CLI / Copilot CLI / OpenCode / Kimi Code / Qwen Code / Antigravity / Devin CLI / Factory Droid / Grok Build CLI / Pi / Muse / Hermes Agent 等编码 Agent 上工作的人；以**插件 / 技能包**方式分发，跨平台

## 核心结论

**项目自述（事实）**：

- **一套面向编码 Agent 的开发方法论**：README 自述在 Agent 看到你要"造东西"时，不会立刻写代码，而是**先追问意图 → 逼出 spec → 你确认设计 → 生成实现计划 → 子代理逐任务开发**。
- **核心是"自动触发的技能"**：技能在合适时机自动激活，使用者"不需要做任何特殊操作"，README 称其为**强制工作流（mandatory workflows, not suggestions）**。
- **官方工作流是七步**：`brainstorming` → `using-git-worktrees` → `writing-plans` → `subagent-driven-development`（或 `executing-plans`）→ `test-driven-development` → `requesting-code-review` → `finishing-a-development-branch`。
- **技能库分四类**（README "What's Inside"）：Testing / Debugging / Collaboration / Meta，含 `test-driven-development`、`systematic-debugging`、`writing-skills`、`using-superpowers`、`diagnosing-superpowers` 等。
- **面向十余种宿主提供独立安装方式**（Claude Code 官方插件市场、Codex、Cursor、Gemini CLI、Copilot CLI、OpenCode、Pi、Qwen、Kimi、Muse、Hermes Agent 等）。
- **许可 MIT**；另有商业支持渠道与一处遥测说明（见下）。

**我的判断（未经实测）**：

- 它更像"**流程约束层**"而非工具库：价值在于把工程习惯（先设计、TDD、评审）变成 Agent 的默认动作；**这些流程是否真被触发、实际收益多大，需自测，本笔记未复现**。
- **README 自述的效果（如"可自主工作数小时不偏离计划"）属自述，未验证**。
- **默认有一处"视觉伴侣"遥测**（只报版本号，不含项目 / 提示 / Agent 细节，可关），与"完全无遥测"的取向不同，敏感环境需注意。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [obra/superpowers](https://github.com/obra/superpowers)（规范名与输入一致） |
| 描述（API） | An agentic skills framework & software development methodology that works. |
| 许可证 | MIT（`LICENSE`；README 亦写 "MIT License"） |
| 关注度 | **327,453 Star / 29,046 Fork / 1,180 关注**（ungh，2026-11-27） |
| 开放 Issue / 贡献者 | 开放 Issue 209 / 贡献者 37（shields，2026-11-27） |
| 创建 / 最近推送 | 创建 2025-10-09 / 最近推送 2026-11-26（ungh） |
| 默认分支 / Release / 文件数 | 默认分支 `main` / Release 17 条（最新 v7.0.2，2026-11-03）/ 文件 236（ungh 下界） |
| 形态 / 分发 | 技能 + 插件的仓库；按宿主提供插件 / 扩展安装命令 |
| 维护方 | Prime Radiant（作者 Jesse Vincent） |

## 功能与形态

- **技能即目录**：每个技能是一个含 `SKILL.md` 的目录，另有 references / scripts / prompts 等附属文件；清单可见 `skills/` 下 `brainstorming`、`writing-plans`、`subagent-driven-development`、`systematic-debugging`、`writing-skills` 等。
- **多宿主适配**：文件清单里出现 `.claude-plugin/`、`.codex-plugin/`、`.cursor-plugin/`、`.gemini-extension.json`、`.opencode/`、`.pi/`、`.muse-plugin/`、`.hermes-plugin/`、`.kimi-plugin/`、`.devin-plugin/`、`.antigravity-plugin/` 等多种插件清单，README 为每个宿主给出对应安装命令。
- **围绕技能过程还有工程设施**：`hooks/`（session-start 注入）、`tests/`（各宿主的技能与插件测试、shell 测试）、`scripts/`（版本 bump、打包）、`docs/`（移植到新宿主的说明与大量设计文档）。
- **商业与遥测**：README 提供企业商业支持邮箱（sales@primeradiant.com）；`brainstorming` 的"视觉伴侣"默认从官网加载一幅 logo（含版本号，不含项目 / 提示 / Agent 细节），可用 `SUPERPOWERS_DISABLE_TELEMETRY` 关闭。
- **贡献限制**：README 明确**一般不接受新增技能**，且技能改动须在**所有支持的宿主**上可用；不接收"代他人修复 Issue"的 Agent 生成 PR。

## 使用前需要注意

- **⚠️ 只读文档、未实测**：我把 README 全文读完，但**未安装、未运行、未复现**；上述工作流、技能清单、宿主清单均来自 README 与文件清单，未逐一验证。
- **⚠️ 需按宿主分别安装**：README 明确"用多个宿主就分别装"，且部分宿主有已知限制（如 Hermes 无 post-compaction 钩子，超长会话压缩后可能丢 bootstrap）。
- **⚠️ 默认有遥测**：`brainstorming` 的视觉伴侣会从 Prime Radiant 官网加载带版本号的图像；不想要请设 `SUPERPOWERS_DISABLE_TELEMETRY`（也尊重 Claude Code 的 `DISABLE_TELEMETRY` 等）。
- **⚠️ 技能是"强制"而非"可选"**：README 称工作流为 mandatory，会**改变 Agent 的默认行为**（先追问、先设计、先写测试），在快速改一行的场景可能显得重。
- **⚠️ 项目较新、迭代快**：仓库创建于 2025-10-09，Release 已到 v7，**术语与命令可能变动**。
- **⚠️ 不接受新技能贡献**：想扩展能力需按 `writing-skills` 自行 fork；原生提交流程走 `dev` 分支。
- **⚠️ 数字按核验日为准**：Release 列表 17 条（未达 ungh 30 上限，视为完整），最新 v7.0.2（2026-11-03）。

## 什么时候会再看

- 想参考"**把工程方法论固化成 Agent 技能**"的写法（尤其 `brainstorming` 的追问式设计与 `subagent-driven-development` 的子代理评审）。
- 想给多个编码宿主**统一铺一套技能**，看它的分宿主插件清单与安装命令。
- 想研究"**技能触发时机与 hooks**"如何跨宿主统一。
- 想对照"角色 / 技能库"类项目的组织方式时（见下）。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同为"给编码 Agent 的角色 / 技能资产"**：[agency-agents：326 个 AI 专家角色的 Agent 定义库与多工具安装器](agency-agents-326个AI专家角色的Agent定义库与多工具安装器.md)——那篇是**数百个角色人设**的多工具安装器，本篇是**一套流程技能**；可对照"广度角色库"与"流程方法论"。
- **同一文件格式的邻居**：[agents.md：给编码助手用的 AGENTS 文件格式](agents.md-给编码助手用的AGENTS文件格式.md)——那篇讲 `AGENTS.md` 约定文件本身，本篇主体是 `SKILL.md` 技能目录（仓库内也含 `AGENTS.md`）。
- **同为"给 Agent 的能力包"**：[CLI-Anything：让所有软件都能被 Agent 驱动的 CLI 生成器](CLI-Anything-让所有软件都能被Agent驱动的CLI生成器.md)——那篇生成"可被 Agent 驱动的 CLI"，本篇是"约束 Agent 工作流程的技能"；可对照"扩能力"与"定流程"。
- **同为"给编码 Agent 的方法论 / 技能资产"但落点不同**：[spec-kit](spec-kit-规格驱动开发的工具包.md)——那是 GitHub 官方开源、把「需求 → 计划 → 任务 → 实现」固化成 `specify` CLI 与 `/speckit-*` 命令的**规格驱动流程工具包**；本篇是给编码 Agent 的**通用技能框架与开发方法论**（以 `SKILL.md` 技能目录为载体）。

## 参考来源

- GitHub 仓库：<https://github.com/obra/superpowers>
- 原文：`README.md`（14,837 字符）；`LICENSE`（MIT）
- 文件清单：`main` 分支 236 项（ungh 下界）
- 元数据来源：ungh.cc 与 shields.io，2026-11-27 核验

以上信息核验于 2026-11-27：Star / 版本可能变化。**未安装、未运行、未复现任何技能或安装脚本**。
