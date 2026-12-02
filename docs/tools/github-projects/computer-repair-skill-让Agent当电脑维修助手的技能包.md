# computer-repair-skill：让 AI Agent 当电脑维修助手的技能包

> 记录这个可装到 **Codex / Claude Code / OpenClaw** 等 Agent 的**跨平台电脑诊断与维修 Skill**——64 个"按需加载"的 Playbook 覆盖诊断、清理、性能、网络与安全维护；也记下三个使用前要点：**AGPL-3.0**、**它只提供流程与安全边界，能否真正读写系统取决于宿主 Agent 的终端/文件/网络能力**、以及**状态变更（删除/提权/分区/服务修改）自述一律"先计划、经确认再执行"**。

- 状态：草稿
- 最近核验：2026-11-24（阅读 `main` 分支 `README.md`（约 27 KB）、根 `LICENSE`（AGPL-3.0 全文 34,523 字节）与 `NOTICE` 存在性、文件清单（124 项）、Release 列表（3 条）、ungh.cc / shields.io 元数据；**未 clone、未安装到任何 Agent、未执行任何 Playbook、未对任何电脑做过诊断或修改**）
- 适用范围：**面向 Agent 的技能包**（Markdown / YAML 资源为主）；目标平台 **Windows / macOS / Linux**；可选脚本需宿主已有 **Python 3.10+** 与 **Git**

## 核心结论

**项目自述（事实）**：仓库描述为 `让 Codex、Claude Code 等 AI Agent 成为你的跨平台电脑维修助手：64 个按需加载的 Playbook，覆盖诊断、清理、性能、网络与安全维护——C 盘爆满、电脑卡顿、流氓软件、应用迁移、数据恢复都能直接问；先取证、再计划，确认后修改。`。README 的核心口号是"**让 Agent 像一名谨慎的电脑维修工程师：先取证，再判断；先计划，再修改**"。

**四个最该记住的点：**

1. **"证据优先 + 只读优先"的工作流**：诊断阶段先读系统状态/日志/配置/硬件事实再建候选原因；**只读检查可先做**，而删除、安装、提权、重启、分区、服务/启动项修改等"状态变更"必须先展示**影响、回滚与验证方案**、得到本次动作确认后才执行。
2. **64 个专项 Playbook 按问题路由加载**：README 给出分类数量（健康/性能/存储与备份 20；网络/DNS/VPN/身份与邮件 9；应用/系统更新/打印 8；Windows 维修/启动/硬件 7；Windows 数据恢复 1；安全与凭据 5；开发环境 3；OpenClaw 11），并强调数量与仓库内的路由索引一致。
3. **形态是"Skill 包"而非桌面软件**：以 `SKILL.md` + `references/`（Playbook）+ `agents/openai.yaml` 为主，**不绑定桌面程序、额外模型或专用云 API**；安装支持"把仓库链接丢给 Agent 让它自己装"、`npx skills add`、仓库自带安装器（PowerShell / Bash）与手动复制目录四种方式。
4. **不假设离线阶段有 AI**：README 明确"进入 PE / WinRE / 安装介质后**不假设有网络或可调用 AI**"，要求在此之前先完成 BitLocker 分诊、备份与命令清单，离线阶段由人按清单操作，回到可用系统后**再让 Agent 复核**。

**我的判断（未经实测）**：这是一个**把"资深维修工程师的判断纪律"固化成 Agent 流程与安全边界**的 Skill——真正的价值不在"能执行什么命令"，而在"**什么时候不该动手、动手前要给回滚与验证**"，方向是对的。要留意三点：**它本身不执行任何操作**，一切依赖宿主 Agent 是否有本机终端/文件/网络与确认机制（README 也自问自答"能不能只用聊天窗口"，答"没有本机工具时不能替你读真实系统"）；**它会引导系统级状态变更**（清理、迁移、驱动、分区、更新链路、隐私设置等），风险与责任落在使用者与宿主；授权是 **AGPL-3.0（强 copyleft）**。所有功能与描述**均照录 README，我未安装、未运行**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [88lin/computer-repair-skill](https://github.com/88lin/computer-repair-skill) |
| 描述 | `让 Codex、Claude Code 等 AI Agent 成为你的跨平台电脑维修助手：64 个按需加载的 Playbook，覆盖诊断、清理、性能、网络与安全维护——C 盘爆满、电脑卡顿、流氓软件、应用迁移、数据恢复都能直接问；先取证、再计划，确认后修改。` |
| 官网 | <https://repair.88lin.eu.org/>（GitHub Pages 静态站，可在线浏览 64 个 Playbook） |
| 许可证 | **AGPL-3.0**（根 `LICENSE`，AGPLv3 全文 34,523 字节；另含 `NOTICE` 记录来源与第三方许可） |
| 主语言 | **Python 91.5%**（shields.io `languages/top`，2026-11-24，受验证脚本与官网构建脚本影响）；文件构成 124 项中 `.md` 81、`.py` 11、`.js` 4、`.yml` 3、`.txt` 2、`.svg` 2、`.html` 2、`.json` 2、`.css` 2、`.xml` 1 |
| 技术栈 | 资源主体 **Markdown / YAML**（`SKILL.md` + `references/` 64 个 Playbook + `agents/openai.yaml`）；可选脚本用 **Python 3.10+**（`scripts/git_storage_audit.py`、`tests/validate_skill.py`、`tools/*`）；安装器为 **PowerShell / Bash**；官网为 GitHub Pages 静态站 |
| 关注度 | **677 Star / 70 Fork / 3 关注**（ungh.cc，2026-11-24）；shields 报 677 Star / 70 Fork |
| 开放 Issue / 贡献者 | **0 开放 Issue**、**1 贡献者**（shields.io，2026-11-24） |
| 维护状态 | **2026-07-26 创建**；`pushedAt` 2026-11-23、`updatedAt` 2026-11-23（ungh）；`last-commit` 徽章 "november" |
| 默认分支 | `main` |
| 发行版 | **3 Release**（未达 ungh 30 条上限，视为较完整：`v1.3.0` 2026-09-28、`v1.2.0` 2026-09-08、`v1.1.0` 2026-09-08） |
| 体积 | **124 文件**（ungh 文件清单）。顶层含 `README.md` / `AUDIT.md` / `CHANGELOG.md` / `CONTRIBUTING.md` / `SECURITY.md` / `LICENSE` / `NOTICE` 与 `skills/`、`scripts/`、`tools/`、`docs/`、`tests/` 等目录 |

## 使用前需要注意

- **⚠️ 它只给流程与边界，不会自己动手**：Skill 以 Markdown/YAML 为主，**实际执行取决于你的 Agent 是否有本机终端、文件、网络与确认机制**；只支持聊天的客户端无法替你读真实系统，也不能声称"已修复/已验证"。
- **⚠️ 会引导系统级状态变更，风险高**：清理、应用迁移、驱动重装、分区扩容、更新链路修复、隐私/去臃肿设置等都属**破坏性操作**；README 强调"先计划、经确认再执行并留回滚"，但**最终风险与后果由使用者承担**。
- **⚠️ 数据恢复不承诺成功率**：README 自述"Skill 不等于维修资质或数据恢复承诺"，涉及进液/异响/过热/电池鼓包/原盘物理故障时会要求**立即停工并升级给专业人员**。
- **⚠️ 授权为 AGPL-3.0（强 copyleft）**：分发衍生作品须同样以 AGPL-3.0 开源；若要把其 Playbook 并入闭源产品或服务需另行评估。
- **⚠️ 依赖宿主环境**：README 要求宿主具备 `Python 3.10+`、`Git`、`bash` 等；官网与验证器（`tests/validate_skill.py`）用 Python；`npx skills add` 方式需宿主已装 **Node.js**。
- **⚠️ 单人项目**：约 677★、**1 贡献者、0 开放 Issue**；Playbook 数量多、覆盖面广，长期内容的准确性与时效需自行复核（README 提到每个 Playbook 带"复核日期"）。

## 什么时候会再看

- 想让自己的编码 Agent 具备"**有纪律的电脑诊断/维修流程**"（先取证、后计划、确认再改）时
- 想参考"**如何为一个高风险的垂直领域编写带安全边界与回滚要求的 Agent Skill**"时
- 想对照其它"**Agent 技能/Agent 库**"项目在设计上的取舍时（见"相关笔记"）

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [workbuddy-auto-signin](workbuddy-auto-signin-自动签到领积分的Python脚本.md)：**两个仓库同为作者 [88lin](https://github.com/88lin)**——本篇是面向编码 Agent 的**维修 Skill**，那是依赖本机登录态的**签到自动化脚本**，可对照同一作者在"Agent 技能"与"本机脚本"上的两种产出。
- [Claude-Code-Game-Studios](Claude-Code-Game-Studios-把ClaudeCode变成游戏工作室的模板.md)：两者都是"**面向 Claude Code / 编码 Agent 的可安装内容包**"——本篇是**垂直领域 Skill**（电脑维修），那是**多 Agent 工作室模板**（游戏开发），可对照"单技能"与"整套多 Agent 体系"的差别。
- [help-you-find-job](help-you-find-job-面向中国求职者的AI求职助手.md)：同为"**用 LLM 解决某个垂直场景**"，可对照"**Agent 技能形态**"（本篇）与"**Streamlit 应用形态**"两条落地路径。
- [agent-skills](agent-skills-给AI编码Agent的生产级工程技能集.md)：同为"**给编码 Agent 的技能集**"，可对照两者在技能划分、验证与安全边界上的做法。
- **相关对照**：[dsh-computer-use：文本优先的后台电脑控制插件](dsh-computer-use-文本优先的后台电脑控制插件.md)——一枚给 DeepSeek Harness（DSH）用的**文本优先**电脑控制插件：用 Playwright/CDP 驱动 Chromium、用无障碍树（AX）+ Vision OCR 驱动 macOS，**后台定位到正…。

## 参考来源

- GitHub 仓库：<https://github.com/88lin/computer-repair-skill>
- 官网（在线浏览 Playbook）：<https://repair.88lin.eu.org/>
- 元数据来源：ungh.cc（`repos` / `releases` / `files`）与 shields.io（`stars` / `forks` / `issues` / `contributors` / `license` / `languages/top` / `last-commit`）徽章，均于 2026-11-24 核验
- README 与 `LICENSE` 原文：`raw.githubusercontent.com/88lin/computer-repair-skill/main/`（2026-11-24 读取）
