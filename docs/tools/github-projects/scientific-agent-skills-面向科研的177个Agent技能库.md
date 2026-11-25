# scientific-agent-skills：面向科研的 177 个 Agent 技能库

> 记录这个"**把 177 个科研技能 + 100+ 科学数据库装进任意 AI Agent**"的技能库（原 Claude Scientific Skills，现支持开放 Agent Skills 标准）；也记下三个使用前要点：**技能可执行代码/联网/改文件，需自行审阅**、**MIT 授权**、以及**文档类 4 个技能已不再内置**。

- 状态：草稿
- 最近核验：2026-11-24（阅读 `main` 分支 `README.md`（含 Security Disclaimer）与文件清单（2780 项）、`LICENSE.md`（MIT）、ungh.cc / shields.io 元数据、Release 列表；**未安装任何技能、未运行、未调用任何数据库/API**）
- 适用范围：**AI Agent 技能库**（遵循开放 Agent Skills 标准，兼容 Cursor / Claude Code / Codex / Gemini CLI / Google Antigravity 等）；以 `npx skills add` 或 `gh skill install` 安装；配套 Python 依赖按各技能自述

## 核心结论

**项目自述（事实）**：描述自述为"把任意 AI Agent 变成 AI Scientist……**面向科学的头号 Agent Skills 库**，全球 25 万+ 科学家使用……**177 个现成可用且经校验的技能，外加 100+ 科学数据库**，覆盖生物、化学、医学与药物发现……兼容 Cursor、Claude Code、Codex、Pi、Antigravity 及开放 Agent Skills 标准"。一句话——**面向科研的规模化 Agent 技能集合**。

**五个最该记住的点：**

1. **规模与领域**：**177 个科研技能**，覆盖生物信息/基因组、化学信息/药物发现、蛋白质组/质谱、临床研究、医疗 AI、显微与医学影像、神经科学、机器学习、材料、物理天文、工程仿真、地理空间/遥感、实验室自动化、科学写作等；每技能含 `SKILL.md`（用途、工作流、版本元数据），部分带代码示例、参考文档或可执行辅助脚本。
2. **100+ 数据库 + 70+ Python 包技能**：`Database Lookup` 一个技能就记录 **80 个数据库**（PubChem、ChEMBL、UniProt、COSMIC、ClinicalTrials.gov、FRED、USPTO 等）；另有 RDKit、Scanpy、PyTorch Lightning、scikit-learn、pydicom、Qiskit 等**版本感知**的包技能。
3. **标准化的可移植包**：遵循开放 **Agent Skills** 标准，同时是可移植的 **Agent Plugins** 包（`plugin.json` + `skills/`）；可用 `npx skills add` 或 **`gh skill install`** 安装，并支持**按 tag/commit 版本锁定**。
4. **有论文与安全流程**：对应论文 **arXiv:2609.00065**；仓库跑 **LLM 安全扫描**（Cisco AI Defense Skill Scanner），每周增量扫描、每 30 天全量重扫，结果发布到 `docs/security-report.md`。
5. **明显的"边界声明"文化**：README 反复强调"**草稿/供合格人员复核，不做诊断、认证或放行决策**"（如临床、法规、动物实验相关技能）——**强调不做医疗诊断/认证决策**。

**我的判断（未经实测）**：这是"**大规模技能库**"路线的代表案例——**广度足够大、且把"来源与校验"写进了每个技能**，可作为"科研 Agent 技能"的入门清单。但要留意：它**自带明确的安全免责**（技能**能执行代码、装包、发网络请求、改本地文件**，且社区贡献未必被穷尽审阅，README 明确"是否信任由你决定"）；**2.72.0 起 `docx`/`pdf`/`pptx`/`xlsx` 四个文档技能已不再内置**（需去 Anthropic 仓库自行获取），**技能数从 181 降到 177**；此外"**25 万+ 科学家使用**"等表述是**项目自述**，我**无法核实**。所有功能与描述**均照录 README，我未安装、未运行**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [K-Dense-AI/scientific-agent-skills](https://github.com/K-Dense-AI/scientific-agent-skills) |
| 描述 | `Turn any AI agent into an AI Scientist. The #1 Agent Skills library for science… 177 ready-to-use validated skills plus 100+ scientific databases…` |
| 论文 | arXiv:2609.00065（README 自述，**我未阅读该论文全文**） |
| 许可证 | **MIT**（根 `LICENSE.md`，1,068 字节） |
| 主语言 | **Python 97.1%**（shields.io `languages/top`，2026-11-24）；文件构成 2780 项中 `.md` 1538、`.py` 771、`.png` 177、`.json` 113、`.csv` 42 |
| 技术栈 | **Agent Skills / Agent Plugins**（`plugin.json` + `skills/`，每技能一个 `SKILL.md`）；配套脚本为 **Python**；兼容 Cursor / Claude Code / Codex / Gemini CLI / Google Antigravity 等 |
| 关注度 | **58,262 Star / 5,104 Fork / 217 关注**（ungh.cc，2026-11-24）；shields 报 58k Star / 5.1k Fork |
| 开放 Issue / 贡献者 | **15 开放 Issue**、**54 贡献者**（shields.io，2026-11-24） |
| 维护状态 | **2025-10-19 创建**；`pushedAt` 2026-11-23、`updatedAt` 2026-11-24（ungh）；`last-commit` 徽章 "yesterday" |
| 默认分支 | `main` |
| 发行版 | **≥30 Release**（ungh 上限，属下界；最新 **`v2.72.0`**，2026-10-01；`v2.71.0` 2026-10-01 …；README 亦标 Version 2.72.0） |
| 体积 | **2,780 文件**（ungh 文件清单，属下界）。顶层含 `README.md` / `LICENSE.md` / `SECURITY.md` / `CONTRIBUTING.md` / `CODE_OF_CONDUCT.md` / `CITATION.cff` / `plugin.json` / `pyproject.toml` / `scan_skills.py` / `scan_pr_skills.py` |

## 使用前需要注意

- **⚠️ 技能能执行代码、装包、联网、改文件**（README 安全免责原文）："**Skills can execute code and influence your coding agent's behavior. Review what you install.**"；**恶意或写得不慎的技能可能引导 Agent 做出有害行为**。
- **⚠️ 社区贡献未被穷尽审阅**：团队自述"规模小、社区贡献增长"，**不保证每个技能都被彻底审查**；建议**别一次装全部**、**安装前读 `SKILL.md`**、**查看贡献历史**（`K-Dense-AI` 作者技能经内部评审），并用 `cisco-ai-skill-scanner` 自行扫描。
- **⚠️ 涉及医疗/临床/法规的技能有明确边界**：README 强调相关技能**只生成供"合格人员复核"的草稿结构，不做诊断、不做认证/放行决策**；**不可用于患者个体诊疗或合规认证**。
- **⚠️ 文档类 4 个技能已移除（2.72.0 起）**：`docx` / `pdf` / `pptx` / `xlsx` 不再内置（原由 Anthropic 仓库以 Anthropic 自身许可 vendored），**如需须去 [anthropics/skills](https://github.com/anthropics/skills) 单独安装**；技能数由 181 降为 177。
- **⚠️ 自述"免费"但含商业支持**：仓库为 MIT，但 README 提到 "**Commercial support available**"；"25 万+ 科学家使用"等数字为**项目自述，我未核实**。
- **⚠️ 联网/依赖需预览**：许多技能会 `uv` 装包或调用外部服务（Exa、Benchling、NCBI、Materials Project 等）；在**默认拒绝外联**的环境（如 NVIDIA OpenShell）中**需先按域白名单放行**才能用。

## 什么时候会再看

- 需要给 AI Agent **加装"科研工作流"能力**（序列分析、分子对接、临床证据、科研写作等）时
- 想参考"**大规模 Agent 技能库如何做版本元数据、安全扫描与可移植插件包**"的组织方式时
- 想对照其他"**科研 / Agent 技能**"类项目时（见"相关笔记"）

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [dashi-ppt-skill](dashi-ppt-skill-把文档生成可编辑PPT的Agent技能.md)：同属 **Agent 技能**（都遵循 Agent Skills 约定、都提醒"技能可执行代码需自行审阅"），可对照"**大规模技能集合**"与"**专用单技能**"两种组织与安装方式。
- [ai-memory](ai-memory-跨厂商编码Agent的长期记忆服务器.md)：那是给 Agent 装"**长期记忆与交接**"，本篇是给 Agent 装"**科研技能**"——两者都通过 MCP / 技能约定接入多种宿主。
- [nature-skills](nature-skills-面向科研的Nature技能库.md)：同为"**面向科研的技能库**"，可对照两者的领域覆盖、技能规模与来源（机构 vs 社区）。

## 参考来源

- GitHub 仓库：<https://github.com/K-Dense-AI/scientific-agent-skills>
- 论文（README 自述）：<https://arxiv.org/abs/2609.00065>
- 安全报告（README 自述）：<https://github.com/K-Dense-AI/scientific-agent-skills/blob/main/docs/security-report.md>
- 元数据来源：ungh.cc（`repos` / `releases` / `files`）与 shields.io 徽章，均于 2026-11-24 核验
