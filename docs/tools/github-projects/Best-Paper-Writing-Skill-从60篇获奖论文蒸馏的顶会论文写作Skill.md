# Best-Paper-Writing-Skill：从 60 篇获奖论文蒸馏的顶会论文写作 Skill

> 把 CVPR/ICCV/NeurIPS 60 篇获奖论文的摘要/引言/方法/实验写法拆成 Agent Skill，给要点就起草标题、摘要、引言、方法、实验与示意图规划；未提供的数字与引用一律留 `[TODO]`，不编造。2.2k★、1 贡献者、CC BY 4.0；但风格模板与启发式检查器不能保证科学正确、查重/引用真实或期刊 AI 政策合规。

- 状态：草稿
- 最近核验：2026-12-29（读 `main` 分支 `README.md` 前段（16,174 字符）、`README_zh.md` 文件信息、ungh 文件清单（155 项）、元数据；**未安装 Skill、未运行任何检查器或生成草稿、未打开项目页排行榜、未验证语料与实验结果**）
- 适用范围：README 称适用于 Claude、Codex、Gemini 等 Agent；面向 CVPR/ICCV/NeurIPS 风格计算机视觉论文；README 中文版 9,958 字符；项目版本徽章 v1.2

## 核心结论

- **它是什么**：`gulucaptain/Best-Paper-Writing-Skill` 是一个论文写作 Agent Skill，作者把 **60 篇 CVPR/ICCV/NeurIPS award papers** 的摘要与引言逐句拆解，归纳“顶会论文如何讲清贡献”的写作方式；支持从标题、摘要、引言到方法、实验与示意图规划（schematic figures），并按论文类型路由。
- **核心承诺**：用户提供研究要点后产出草稿；**未提供的数字/引用保留 `[TODO]`，作者称“never invents them”**；带检查器（checkers）、作者报告与两种使用模式：填 intake form 或粘贴已有摘要。功能包括摘要/引言、方法/实验、图表规划、按论文类型路由、语料对照检查、author report。
- **效果自述（未独立验证）**：README 给出 held-out 案例的“实测结果”，称直接让 AI 写的摘要被检查器判 1 error + 1 warning、67% 句子以 “, making …” 从句结尾；项目页有 4 个模型的 blind-judged leaderboard 与句级 before/after。这些是作者自测/展示，非独立同行评审，不能外推真实录用率或科学质量。
- **热度与工程**：ungh **2,172 Star / 127 Fork / 7 关注**；shields **2.2k Star / 128 Fork / 4 open Issue / 1 contributor / `license not identifiable by github` / 顶层语言 37.1% / last_commit=november / created=october**；创建 2026-10-28，2026-12-29 元数据更新、最后推送 2026-11-26；**155 项文件**（`.md` 97、`.tex` 13、`.py` 8、`.sh` 6、`.yaml` 6、`.bib` 6、无扩展名 3、`.svg` 3），`skills/` 125、`template/` 14、根 7、`assets/` 5、`data/` 3、`tools/` 1；**0 Release**；有 `LICENSE`（README 徽章 **CC BY 4.0**）。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [gulucaptain/Best-Paper-Writing-Skill](https://github.com/gulucaptain/Best-Paper-Writing-Skill) |
| GitHub 描述 | [Writing] Claude / Codex skill for drafting abstracts, introductions, methods and experiments in the style of CVPR/ICCV/NeurIPS best papers, distilled from 60 award-winning papers. |
| 许可 | 根 `LICENSE`；README 徽章 **CC BY 4.0**；shields 报 `not identifiable by github`（使用前读 LICENSE 原文并保留署名） |
| 主语言 | 以 Markdown（`.md` 97）与 LaTeX（`.tex` 13）为主；shields 顶层语言 37.1%；有 Python 8、Shell 6、YAML 6、BibTeX 6 |
| 统计（ungh） | **2,172 Star / 127 Fork / 7 关注**；shields：**2.2k Star / 128 Fork / 4 open Issue / 1 contributor** |
| 创建 / 更新 / 推送 | **2026-10-28T02:18:51Z / 2026-12-29T01:33:41Z / 2026-11-26T10:43:05Z** |
| 默认分支 / Release | `main`；**0 Release**；版本徽章 v1.2 |
| 文件清单 | **155 项（ungh 下界）**：`skills/`（125）、`template/`（14）、根 7、`assets/`（5）、`data/`（3）、`tools/`（1）；`.md` 97、`.tex` 13、`.py` 8、`.sh` 6、`.yaml` 6、`.bib` 6、`.svg` 3 |
| 文档/清单 | `README.md` 16,174 字符、`README_zh.md` 9,958 字符；`CHANGELOG.md`、`LICENSE`；项目页 gulucaptain.github.io/Best-Paper-Writing-Skill；无根 manifest（无 pyproject/package.json） |

## 功能与形态

**（一）论文写作 Skill 集。** `skills/` 125 项多为 Markdown 指令/参考：摘要与引言、方法与实验、示意图规划、按论文类型路由、检查器规则、作者报告；`template/` 14 项（LaTeX 模板/示例）；`assets/` logo 与项目页图；`data/` 语料/统计；`tools/` 1 项。

**（二）两种输入模式。** Mode A 填 intake form（研究要点/贡献/实验数字）；Mode B 粘贴已有摘要改写；缺数据处留 `[TODO]` 而非编造，作者报告列出待补证据/引用/图；适合早期草稿结构补齐，而非代替实验。

**（三）检查器 + 排行榜。** Python 检查器（`checkers`）对生成文本做规则/语料统计检查；README 称可单独运行检查器；项目页展示 4 模型盲评判排行榜与句级前后对照，并称“checked against the corpus”。检查器基于语料统计/规则，能抓“句式/结构”问题，不能验证事实、引用真伪或实验可复现。

**（四）传播形态。** README 含安装/快速开始、FAQ、版本徽章、项目页、演示视频与排行榜链接；GitHub 0 Release、1 贡献者、4 open Issue；10 月创建、11 月后未推送，处于作者个人维护的早期状态。

## 使用前需要注意

- **⚠️ 写作风格 ≠ 科研质量/录用**：从 60 篇获奖论文学的是表述结构，不会产生新方法、实验或真实结果；按顶会腔调包装薄弱贡献也可能造成夸大、审稿反感或学术不端。作者展示的 held-out 指标与 4 模型排行榜是自测/项目页材料，未见独立复现，不能当录用率保证。
- **⚠️ `[TODO]` 依从性需人工检查**：LLM 可能忽略“勿编造”指令、补出看似合理的数字/引用/对比；缩写、术语、方法名与“novel/effective”等措辞可能被套成空泛模板；所有数字、引用、定理、实验结论与图表必须由作者核验。
- **⚠️ 语料版权/许可证**：60 篇获奖论文原文各有版权与许可，仓库的 `LICENSE`（CC BY 4.0 徽章）可能只覆盖作者原创的 Skill 文本/模板，不自动覆盖论文语料、图表、LaTeX 模板或第三方数据集；分发/商用前核对 LICENSE 与各来源许可（shields 未能识别，阅读原文）。
- **⚠️ 学术诚信与期刊/会议 AI 政策**：CVPR/ICCV/NeurIPS 等对生成式 AI 写作、引用、作者责任与披露有明确规定且会变化；用 AI 起草/改写摘要/引言可能触发政策、查重或作者责任问题；不得把 AI 列为作者、伪造引用或规避检测。此项目不是任何会议官方工具。
- **⚠️ 维护与可复现性**：1 贡献者、0 Release、最后推送 2026-11-26、4 open Issue；规则/语料/检查器未经本笔记运行，README 中的工作量/指标、Skill 路由与检查器行为未验证；安装可能改写 Agent 配置/技能目录，需注意供应链。
- **⚠️ 未实测**：未安装 Skill、未调用任何模型生成摘要、未运行 `.py` 检查器、未访问项目页排行榜/视频，所有效果仅依据 README 前段。

## 什么时候会再看

- 准备计算机视觉顶会论文，需要把“贡献—方法—实验—图表”的叙事结构做成可复用写作清单时（只当结构辅助）。
- 研究论文写作 Agent Skill 如何拆分模块、加检查器与作者报告时。
- 对比“顶会风格写作 Skill”与“全流程科研工作台”（research-workbench）、“审稿/回复 Skill”（nature-review-studio）时。

## 相关笔记

- [返回 GitHub 项目收藏索引](README.md)
- [research-workbench：本地离线的 AI 论文写作工作台](research-workbench-本地离线的AI论文写作工作台.md)
- [nature-review-studio：蒸馏 1278 份 Nature 审稿意见的审稿与回复 Skill](nature-review-studio-蒸馏1278份Nature审稿意见的审稿与回复Skill.md)

## 参考来源

- [gulucaptain/Best-Paper-Writing-Skill（GitHub）](https://github.com/gulucaptain/Best-Paper-Writing-Skill)
- [项目 README](https://github.com/gulucaptain/Best-Paper-Writing-Skill/blob/main/README.md)
- [项目 README（中文）](https://github.com/gulucaptain/Best-Paper-Writing-Skill/blob/main/README_zh.md)
- [项目页](https://gulucaptain.github.io/Best-Paper-Writing-Skill/)
- [ungh.cc 仓库元数据](https://ungh.cc/repos/gulucaptain/Best-Paper-Writing-Skill)

> 核验说明：以上基于 2026-12-29 的 README 前段、文件清单、Release 与 ungh / shields 快照；未安装、未运行检查器、未生成论文或验证任何指标，学术诚信与会议 AI 政策责任在使用者。
