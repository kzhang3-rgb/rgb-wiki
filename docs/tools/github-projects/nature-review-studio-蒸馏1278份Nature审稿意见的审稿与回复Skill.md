# nature-review-studio：蒸馏 1287 份 Nature 审稿意见的审稿与回复 Skill

> 一个面向 Codex 等 Agent 的学术审稿/回复 Skill：README 称基于 1287 份 Nature 审稿意见（2025–2026）归类出 12 个 concern axis、6 种审稿人组合、21 种回复策略和 8 种任务状态，可产出审稿或回复的 DOCX+MD。它把“顶刊审稿套路”做成流程模板，但无 LICENSE、含编译产物，且“蒸馏 1287 份”与生成质量都只是作者自述。

- 状态：草稿
- 最近核验：2026-12-29（读 `main` 分支 `README.md` 前段（6,660 字符）、ungh 文件清单（353 项）、元数据；**未安装 Skill、未在 Codex 调用、未投喂任何稿件/审稿意见、未核对 1287 份数据的来源与许可**）
- 适用范围：README 以 Codex 安装/调用为例；具体兼容的 Agent、Python/编译扩展环境与输入格式未核验

## 核心结论

- **它是什么**：`mumdark/nature-review-studio`（v1.4.1）自称 “Nature 风格多视角审稿与回复 Skill，基于 1287 份 Nature 审稿意见 (2025–2026) 蒸馏”；README 提供 `review`（审稿）、`respond`（回复）、`update`（入库/蒸馏，只跑离线管线、不产 DOCX）三个接口；review/respond 声称“恰好两个文件” `review_<case>_<YYYYMMDD>.docx + .md`（或 `respond_...`）。
- **蒸馏出的分类体系**：12 个 concern axis（experimental-design、figures-and-tables、claim-moderation、novelty-significance、reproducibility 等，附 1287 case 标签命中次数表）、6 种 manuscript→reviewer set 映射（决定派几位/各管什么）、21 种 response strategy、8 种 action status；还给出 severity 的 `{major, minor, minor-major}` 分布示例。
- **热度与工程形态**：ungh **302 Star / 27 Fork / 2 关注**；shields **302 / 27 Fork / 1 open Issue / 2 contributors / license not specified / 顶层语言 39.0%**；创建 2026-07-15，2026-12-20 最后推送；**353 项文件**（`.py` 142、`.h` 83、`.pxi` 26、`.xml` 18、`.pxd` 16、`.md` 14、`.pyd` 7、无扩展名 21），`scripts/` 325、`skill/` 9、根目录 7、`tests/` 5、`knowledge/` 4、`output/` 2、`pdfs/` 1；**0 Release**；README 称总体积约 11 MB，另有 `README_EN.md` 13,519 字符。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [mumdark/nature-review-studio](https://github.com/mumdark/nature-review-studio) |
| GitHub 描述 | （无描述） |
| 许可 | **仓库无 `LICENSE` 文件，shields 显示 `not specified`（默认保留全部权利，不可假定可自由复用）** |
| 主语言 | shields 顶层语言 39.0%（未显示名称）；`.py` 142、`.h` 83、`.pxi` 26、`.pxd` 16，含编译扩展 `.pyd` 7 |
| 统计（ungh） | **302 Star / 27 Fork / 2 关注**；shields：**302 Star / 27 Fork / 1 open Issue / 2 contributors** |
| 创建 / 更新 / 推送 | **2026-07-15T07:12:32Z / 2026-12-28T14:48:42Z / 2026-12-20T04:53:03Z** |
| 默认分支 / Release | `main`；**0 Release** |
| 文件清单 | **353 项（ungh 下界）**：`scripts/`（325）、`skill/`（9）、根目录 7、`tests/`（5）、`knowledge/`（4）、`output/`（2）、`pdfs/`（1）；`.py` 142、`.h` 83、`.pxi` 26、`.xml` 18、`.pxd` 16、`.md` 14、`.pyd` 7 |
| 文档规模 | `README.md` 6,660 字符（简体中文默认）、`README_EN.md` 13,519 字符 |

## 功能与形态

**（一）三种入口。** `review` 用于“审稿/review”，输出 review 的 DOCX+MD；`respond` 用于回复审稿意见，输出 respond 的 DOCX+MD；`update` 用于收录新 case/蒸馏，运行离线管线而不产 DOCX。README 以在 Codex 中 `@`/`$` 唤起 Skill 为例展示用法（本笔记不复述安装/调用步骤）。

**（二）分类与策略资产。** `skill/references/review-axes.md` 保存 12 concern axis + 默认严重度 + manuscript→reviewer set 映射；`response-axes.md` 保存 21 种 response strategy + 8 种 action status。README 报告 1287 份 Nature PRF 标签频次（experimental-design 6776 次、figures-and-tables 6379、claim-moderation 3824、novelty-significance 3185、reproducibility 2751、writing-clarity 2513、data-resource-quality 1153、clinical-validity 1149、mechanism-evidence 875、mechanistic-vs-correlative 516、statistical-rigor 465、ethical-governance 83），并解释 12 类是人工归类后合并同类的结果。

**（三）严重度与审稿人分配。** 每个 axis 有 major / minor / minor-major 三档计数（示例 experimental-design：572 major / 5991 minor / 213 minor-major），README 用基因敲除肿瘤消退等示例把真实审稿问题映射到 axis 与严重度；6 种稿件→审稿人组合决定派出视角数量。以上是项目设计说明，未看 `knowledge/` 全量数据验证。

**（四）交付契约。** `review`/`respond` 号称只产出指定命名的一个 DOCX 和同名 MD，避免多余文件；`update` 才是离线入库管线。`scripts/` 325 项占绝大多数、有 `.py/.pyx/.pxd/.pyd`，说明蒸馏/渲染链包含 Python 原生扩展与编译产物，安装时可能需匹配解释器版本。

## 使用前需要注意

- **⚠️ 无 LICENSE，不可默认复用/分发**：无 `LICENSE` 文件，shields 不识别；仓库公开 ≠ 可商用/改作/再分发。Skill 中的审稿模式、prompt、脚本与任何随附数据都可能受版权/数据库权利约束。使用前向作者确认授权，尤其不要用于商业代写审稿/回复服务。
- **⚠️ 数据来源与合规**：声称蒸馏“1287 份 Nature 审稿意见（2025–2026）”，但审稿意见通常受保密/版权限制；是否获授权、是否匿名化、是否含未公开稿件信息均未说明。上传自己的稿件/审稿意见给 Codex/云模型，也可能违反期刊保密、CRediT/COI/会议双盲规则。
- **⚠️ 学术不端与质量风险**：AI 生成的审稿意见/回复可能虚构文献、误读统计、编造实验细节或过度自信；作者要对提交给期刊/编辑的内容负最终责任。不要让此 Skill 代替真实统计咨询、伦理审查或逐条核对审稿人意见，不要把“Nature 风格”当作录用保证。
- **⚠️ 供应链与编译产物**：`scripts/` 325 项却仅 2 位贡献者、无 Release，并带 `.pyd` 二进制扩展；Codex 安装 Skill 时若自动运行脚本，应先在隔离环境审查其依赖/网络/文件权限，不把未读的二进制纳入可信链。
- **⚠️ 版本与平台假设**：README v1.4.1，未给 Release；仅 1 open Issue、项目创建约 5 个月、语言/平台/依赖与 DOCX 渲染支持未实测；输出“恰好两文件”也是代码行为声明。
- **⚠️ 未实测**：未安装 Skill、未在 Codex 执行、未输入任何论文或审稿意见，分类准确性、DOCX 生成、隐私/合规与 11 MB 体积均未独立验证。

## 什么时候会再看

- 研究“把大量审稿意见蒸馏成领域分类/回复策略 + Agent Skill”的产品与数据设计时。
- 需要给自己的论文做多视角自审/回复草稿（在期刊保密与 AI 政策允许的前提下），并对照自有审稿经验时。
- 评估学术写作 Agent Skill 的无许可、数据来源与编译依赖风险时。

## 相关笔记

- [research-workbench：本地离线的 AI 论文写作工作台](research-workbench-本地离线的AI论文写作工作台.md)
- [deepwrite：本地优先的 AI 写作 Harness 工作台](deepwrite-本地优先的AI写作Harness工作台.md)
- [返回 GitHub 项目收藏索引](README.md)
- [Best-Paper-Writing-Skill：从 60 篇获奖论文蒸馏的顶会论文写作 Skill](Best-Paper-Writing-Skill-从60篇获奖论文蒸馏的顶会论文写作Skill.md)——那篇从获奖论文蒸馏「怎么写」，本篇从 Nature 审稿意见蒸馏「怎么审/怎么回复」；可对照投稿前写作、模拟审稿与回复的完整 Skill 链路（均需注意学术诚信与保密）。

## 参考来源

- [mumdark/nature-review-studio（GitHub）](https://github.com/mumdark/nature-review-studio)
- [项目 README（中文）](https://github.com/mumdark/nature-review-studio/blob/main/README.md)
- [项目 README（English）](https://github.com/mumdark/nature-review-studio/blob/main/README_EN.md)
- [ungh.cc 仓库元数据](https://ungh.cc/repos/mumdark/nature-review-studio)

> 核验说明：以上基于 2026-12-29 的 README 前段、文件清单与 ungh / shields 快照；未安装或运行，数据来源、生成质量、版权与学术合规性均未验证。
