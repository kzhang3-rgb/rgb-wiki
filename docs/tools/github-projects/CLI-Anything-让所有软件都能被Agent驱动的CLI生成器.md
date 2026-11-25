# CLI-Anything：让所有软件都能被 Agent 驱动的 CLI 生成器

> 记录它"一行命令把任意有源码的软件变成 Agent 可用 CLI"的主张，也记下三条 README 自述的硬限制（依赖前沿模型、依赖源码、常需多次 refine）、多语言 README 里测试数与软件数口径不一，以及 Release 远落后于代码这几个需要留意的地方。

- 状态：草稿
- 最近核验：2026-11-24（阅读 `main` 分支 `README.md`（约 82 KB）与 `README_CN.md` 全文、根 `LICENSE`（Apache-2.0 全文）、ungh.cc / shields.io 元数据、Release 列表与完整文件清单；**未 clone、未安装插件、未在任何宿主 Agent 中接入、未运行 `/cli-anything`、未复跑任何测试**）
- 适用范围：**Python 3.10+**；目标软件**需已安装**（如 GIMP / Blender / LibreOffice 或你自己的应用）；需一个受支持的 AI 编程宿主：Claude Code / Cursor / OpenClaw / OpenCode / Codex / Qodercli / GitHub Copilot CLI

## 核心结论

**项目自述（事实）**：CLI-Anything 的描述是 `"CLI-Anything: Making ALL Software Agent-Native" -- CLI-Hub: https://clianything.cc/`。定位一句话——**"今天的软件为人而生👨‍💻，明天的用户是 Agent🤖"**：为任意**有源码**的软件**自动生成一套结构化 CLI**，从而把 GUI 软件变成 Agent 可直接调用的工具。同时运营一个 **CLI-Hub**（社区已建 CLI 的安装入口）。

**四个最该记住的点：**

1. **它是一套"方法论 + 插件"，而不是一个能直接下载的软件**。核心是 **7 阶段全自动流水线**（分析 → 设计 → 实现（Click CLI + REPL + JSON + 撤销/重做）→ 规划测试 → 编写测试 → 文档 → 发布），把源码扫描、命令分组设计、Click CLI 生成、测试套件、`setup.py` 装到 PATH 一条龙做完。产物是 **`cli-anything-<软件名>`** 命令，统一在 `cli_anything.*` 命名空间下。
2. **多宿主接入，且分"生成器"与"消费端"两条轨**。Claude Code（插件市场 `/plugin marketplace add HKUDS/CLI-Anything`）是第一公民；另有 OpenCode（实验）、Qodercli（社区）、OpenClaw（原生 `SKILL.md`）、Cursor（生成器插件 + 消费端 `npx skills add`）、Codex（实验 / 社区，`codex-skill/scripts/install.sh`）、GitHub Copilot CLI（社区）。主命令 `/cli-anything <软件路径或仓库>`，辅助命令 `:refine` / `:test` / `:validate` / `:list`。
3. **它的"真实性"主张是硬门禁**。README 反复强调：**必须调用真实软件渲染**（不能用 Pillow 替代 GIMP、不能自写渲染器替代 Blender）、**零兜底、零降级**——**后端缺失时测试直接失败而非跳过**；每个命令内置 `--json`、Agent 靠标准 `--help` 与 `which` 发现能力；产物经过"单元测试 + 原生 e2e + 真实后端 e2e + CLI 子进程测试"多层验证。
4. **口径不一致，需按"自述"读**。同一份仓库的多语言 README 里**测试数与软件数说法不一**（正文表格合计 **1,955** 且给出 1,318 单元 + 487 e2e + 19 Node.js 的拆分，但文中另有 **1,774+**、页面徽章写 **1,741**；软件数一处写 **13 款实测**、项目结构里却列出约 **20 个 `agent-harness/`**）。这些数字**未复跑验证**。

**我的判断（未经实测）**：这是"**Agent 原生软件生态**"这条路线里声量最大的项目之一（**6.4 万 Star**），主张也确实切中痛点（GUI 自动化脆弱、裸 API 覆盖有限）。但**三条 README 自述的已知局限决定了它的适用边界**：**依赖前沿模型**（Claude Opus 4.6 / Sonnet 4.6 / GPT-5.4 级别，弱模型产出不完整）、**依赖可用源码**（只有二进制需反编译、质量显著下降）、**单次运行常覆盖不全、需要多次 `/refine`**。另外**Release 最新仅 `v0.4.0`（2026-06-25）而代码已推到 2026-11**，说明它**主要靠仓库与插件分发，而非版本化产物**。所有数字、功能与主张**均照录 README，我未 clone、未接入、未运行**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [HKUDS/CLI-Anything](https://github.com/HKUDS/CLI-Anything) |
| 描述 | `"CLI-Anything: Making ALL Software Agent-Native" -- CLI-Hub: https://clianything.cc/` |
| CLI-Hub | <https://hkuds.github.io/CLI-Anything/> 与 <https://clianything.cc/>（社区已建 CLI 的安装入口） |
| 归属 | 组织 `HKUDS`（港大数据智能实验室）；有飞书 / 微信交流群（指向 `HKUDS/.github`） |
| 许可证 | **Apache-2.0**（根 `LICENSE`，11,357 字节，标准全文） |
| 主语言 | **Python 97.0%**（shields.io `languages/top`，2026-11-24） |
| 技术栈 | 生成物为 **Click CLI + REPL**（统一皮肤 `repl_skin.py`）+ **`--json` 输出** + 撤销/重做；方法论权威文件为 `cli-anything-plugin/HARNESS.md` |
| 关注度 | **63,372 Star / 5,756 Fork / 233 关注**（ungh.cc，2026-11-24）；shields 报 64k Star / 5.8k Fork |
| 开放 Issue / 贡献者 | **105 开放 Issue**、**120 贡献者**（shields.io，2026-11-24） |
| 维护状态 | **2026-03-08 创建**；`pushedAt` 2026-11-20、`updatedAt` 2026-11-23（ungh）；**但 `last-commit` 徽章报 "september"、`created-at` 徽章报 "march"，与 ungh 口径不一致** |
| 默认分支 | `main` |
| 发行版 | **3 Release**（最新 `v0.4.0`，2026-06-25；另 `v0.3.0` 2026-04-24、`v0.2.0` 2026-03-30）——**发行明显落后于代码**，分发以仓库 / 插件为主 |
| 体积 | **1,872 文件**（ungh 文件清单，属下界）。顶层文档含 `README.md`(82 KB) / `README_CN.md` / `README_DE.md` / `README_JA.md` / `CONTRIBUTING.md` / `SECURITY.md` |

## 已实测接入的软件（照录 README，数字为自述测试数）

README 表格称在 **13 款**复杂应用上实测，但项目结构里列出了约 **20 个 `agent-harness/`**：GIMP（107）/ Blender（208）/ Inkscape（202）/ Audacity（161）/ WaveTone（30，opt-in 32）/ LibreOffice（158）/ Zotero（新增）/ OBS Studio（153）/ Kdenlive（155）/ Shotcut（154）/ Openscreen（101）/ Zoom（22）/ Draw.io（138）/ AnyGen（50）/ LLDB（27）/ Nsight Graphics（51）/ Unreal Insights（50）/ s&box（244）/ Sketch（19）/ 3MF（50+）/ Joplin（134）。README 合计 **1,955** 项测试，另文有 **1,774+** / 徽章 **1,741** 的说法。

## 使用前需要注意

- **⚠️ 依赖前沿模型才能可靠工作**（README 自述）：CLI-Anything 依赖**前沿级别模型**（如 Claude Opus 4.6 / Sonnet 4.6 / GPT-5.4）才能可靠生成 harness，**较弱或较小的模型可能产出不完整或有误的 CLI，需要大量人工修正**。
- **⚠️ 依赖可用源码**（README 自述）：`/cli-anything` 基于源码分析生成；**目标软件只提供编译后二进制时需反编译，harness 质量与覆盖率会显著下降**。
- **⚠️ 单次运行通常覆盖不全**（README 自述）：一次 `/cli-anything` **不一定能完整覆盖所有功能**，通常要执行一次或多次 **`/refine`** 才能推到生产级。
- **⚠️ 多语言 README 口径不一**：测试数（1,955 / 1,774 / 1,741）与软件数（13 vs 约 20）在不同段落与徽章中不一致，**"100% 通过"是自述且未复跑**；请按"自述"而非"已独立验证"对待。
- **⚠️ Release 远落后于代码**：最新 Release 仍是 **`v0.4.0`（2026-06-25）**，而仓库推到 2026-11；`last-commit` / `created-at` 徽章与 ungh 口径也互相矛盾——**不要以 Release 版本作为功能边界的依据**。
- **⚠️ 它装的是"命令"、用的是"真实软件"**：生成的 CLI 会**调用你本机真实安装的软件**（Blender / LibreOffice / FFmpeg 等）并生成合法项目文件，**运行环境与依赖需自行满足**；这是它的设计取向（零兜底、零降级），也意味着**任何后端缺失都会直接失败**。
- **⚠️ 需要在你自己的编码 Agent 里执行安装脚本**：多个宿主走 `install.sh` / `install.ps1`（如 `codex-skill/scripts/install.sh`、`cursor-plugin/scripts/install.sh`），**我未审计这些脚本、未运行**。
- **⚠️ 生态运营与引流**：有飞书 / 微信交流群、CLI-Hub 站点与 arXiv 技术报告（**arXiv:2606.03854**，`CLI-Anything: Towards Agent-Native Computer Use`，作者 Yuhao Yang / Tianyu Fan / Chao Huang，2026，cs.HC）——**本库只记录论文元数据与链接，不镜像 PDF**。

## 什么时候会再看

- 想让某个**有源码的桌面软件 / 开源项目**变成 Agent 可调用的 CLI 时
- 想参考"**把领域方法论（SOP）沉淀成插件命令**"与"**零兜底、后端缺失即测试失败**"的工程取向时
- 想对照其他"让软件 / 网站被 Agent 驱动"的项目时（见"相关笔记"）

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [cli-anything-tdx-tq](cli-anything-tdx-tq-通达信TQ命令行工具.md)：**同名 "cli-anything" 但是完全不同的项目**（通达信 TQ SDK 的命令行封装），切勿混淆。
- [bb-sites](bb-sites-把网站变成命令行指令的适配器集.md)：把网站封装成命令行指令，与"把软件封装成 CLI"同一思路的 Web 侧版本。
- [everything-ai-coding](everything-ai-coding-聚合编程AI扩展资源的索引与一键安装库.md)：聚合 AI 编程扩展与资源，可对照其"插件 / 技能分发"形态。
- [github-skill-forge](github-skill-forge-把GitHub仓库转成Trae技能.md)：把 GitHub 仓库转成 Agent 技能，与"把软件转成 CLI"是近邻取向。
- [bb-browser](bb-browser-把真实浏览器登录态给Agent当API的CLI与MCP.md)：把浏览器能力暴露成 CLI / MCP 给 Agent，对照"能力如何被 Agent 发现与调用"。
- [craft-anything](craft-anything-看清软件如何工作再用AI重建自己的版本.md)：先看清软件如何工作再用 AI 重建，与 CLI-Anything 的"接入真实软件"形成对照。

## 参考来源

- GitHub 仓库：<https://github.com/HKUDS/CLI-Anything>
- CLI-Hub：<https://hkuds.github.io/CLI-Anything/> · <https://clianything.cc/>
- 技术报告（仅元数据）：<https://arxiv.org/abs/2606.03854>
- 元数据来源：ungh.cc（`repos` / `releases` / `files`）与 shields.io 徽章，均于 2026-11-24 核验
