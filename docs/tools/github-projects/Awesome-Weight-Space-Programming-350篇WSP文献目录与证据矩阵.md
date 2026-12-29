# Awesome-Weight-Space-Programming：350+ 篇 WSP 文献、证据矩阵与“MIT + NO CLAUDE”许可

> 这是 weight-space programming（WSP）方向目前较系统的双语文献目录：把 2026 年涌现的 350+ 条记录分成直接 WSP、以权重为中心的研究、相关工作、报告与资源，并用七组研究问题、证据 JSON 与静态检索页组织。它值得收藏作为**找论文和识别研究空白的入口**，但要注意两条：**精选≠同行评审/复现**；它的 `MITNC-1.0` 许可名为 MIT、实为带 Anthropic 排除条款的自定义许可，不能当标准 MIT 或 OSI 开源内容使用。

- 状态：草稿
- 最近核验：2026-12-29（读 `main` 分支 `README.md` 开头、`README_zh.md`、`LICENSE`、`CONTRIBUTING.md`、`data/` 与 `docs/` 结构、ungh 文件清单（39 项）、Release 与 ungh / shields 元数据；**未 clone、未运行构建脚本、未打开交互页、未逐条核验论文**）
- 适用范围：README 是阅读入口；交付形态包括双语文档、`entries.json` 数据快照、静态检索页 `index.html` 与交互研究地图 `landscape.html`；无运行时/模型依赖

## 核心结论

- **它是什么**：`Boom5426/Awesome-Weight-Space-Programming` 把自己定位为 **Weight-Space Programming 的 curated 文献/资源目录**，关注“智能体/程序直接读取、生成、编辑、组合神经网络权重”以及模型合并、权重空间学习、权重可解释性等 weight-centric 研究。GitHub 描述称 350+ papers / reports / tools、双语、带 evidence matrix 与研究地图。
- **数量与快照**：GitHub Release `v2026.12.22`（tag，2026-12-23T02:42:16Z）唯一资产 `entries.json`；Release 说明写 **353 条 = 134 direct WSP + 97 weight-centric + 67 related works + 49 reports + 6 resources**。README 仍在更新，所以 SDK/网页看到的计数与 Release 快照可能不同；引用总数时应带快照日期与 release 版本。
- **七组问题/主题（README_zh 自述）**：
  1. 智能体在权重空间能做什么 → `WSP-Scope`（2611.09382）、`iWSP`（2611.18114）；
  2. 安装新能力并保持旧能力 → `WeightCode`（2611.25476）；
  3. 权重程序跨模型迁移 → `TowerBridge`（2611.31233）；
  4. 实验反馈改进编辑 → `HypoLoop`（2611.23718）、`WeightLoop`（2611.07319）；
  5. 修复真实部署系统 → `Weight Coding`（2611.29613）、机器人基础模型修复（2611.31715）；
  6. 基座模型能否表征权重 → `Theta`；
  7. 基准 → `WeightBench`（2611.18553）、`WEBench`（2611.37841）、`OpenWSP`（2611.36676）。
- **收录规则**：优先一手来源（论文/预印本/项目页/官方代码）并区分同行评审、预印本、未发表稿、博客；直接 WSP 是主体；相关方法（神经程序编译、学习权重生成器、模型编辑、合并、权重表征）只在与解释/对照相关时收；通常不收与权重可编程性无明确关系的通用 PEFT 或纯梯度适应；缺完成实验的纯猜想不入主体。README 也提醒：`HypoLoop` 部分用梯度、`Theta` 是权重相关研究并非直接 WSP，且“从这里开始”只是编辑判断。
- **最重要的使用限制**：目录是**导航与分类**，不是同行评审、系统综述、复现报告或质量排名；“350+ 收录”不证明其中每项都有效/能复现；README 里的 survey 数字（如“70 份报告、54 项研究中 34 项被更简单方法追平、仅 13 项测试不改权重修复”）只是转述，本笔记未核对。部分条目包含博客、未发表或很新的工作。
- **许可要特别小心**：LICENSE 不是标准 MIT，而是自制的 **`MITNC-1.0`（MIT + NO CLAUDE）**，SPDX 风格标识 `LicenseRef-MITNC-1.0`，© 2026 Bo Li。它仅覆盖 Bo Li 拥有版权的 taxonomy、annotations、analysis、docs、site code 等原创部分，不覆盖被引论文、第三方代码/文本/图/数据/模型权重/商标或社区贡献；授予类似 MIT 的广泛权利，但 **Excluded Parties**（Anthropic PBC、其控制超 50% 的关联方、代表其行事的人员，以及由 Anthropic 或其关联方拥有/控制的爬虫、抓取器、训练流水线、评测 harness、模型、产品、服务，例如 Claude、Claude Code）**不获任何许可**；作者保留权利并对 TDM 明确 opt-out（包括 EU DSM 指令 Article 4(3)）。shields 报 `not identifiable by github` 与此一致。**不能称它为 OSI 开源或普通 MIT。**

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [Boom5426/Awesome-Weight-Space-Programming](https://github.com/Boom5426/Awesome-Weight-Space-Programming) |
| GitHub 描述 | “350+ curated papers/reports/tools on inspecting/generating/editing/merging NN weights + weight-centric research (weight-space learning, model merging). Bilingual EN/中文 + searchable catalog & evidence matrix + interactive research map.” |
| 许可 | **自定义 `MITNC-1.0` / `LicenseRef-MITNC-1.0`**，不是标准 MIT 或 OSI 许可；见 `LICENSE` 第 1–96 行（2026 Bo Li） |
| 主语言（shields） | 87.9%（HTML/JS 数据页面与 Python 脚本混合，shields 未细分） |
| 统计（ungh） | **56 Star / 10 Fork / 1 关注**；shields **56 Star / 10 Fork、1 open Issue / 12 contributors** |
| 创建 / 更新 / 推送 | **2026-11-11T12:20:43Z / 2026-12-29T00:28:14Z / 2026-12-23T02:42:16Z** |
| 默认分支 / Release | `main`；**1 Release** `v2026.12.22`（2026-12-23T02:42:16Z，非 prerelease）；资产：`entries.json`（大小未核验） |
| 文件清单 | **39 项**（ungh）：`README.md`（113,440 B）、`README_zh.md`（111,994 B / 679 行）、`LICENSE`、`CONTRIBUTING.md`、`index.html`、`landscape.html`；`data/`（entries、navigation、sections、updates JSON）；`docs/`（wsp-evidence.md、wsp-research-opportunities.md、weight-centric-research(_zh).md、literature-update-*.md、site 模板/静态页）；`scripts/`（build.py、build_site.py、validate.py、watch.py）；`tests/` 4；`config/` watch.json、watch_reviewed.json |

## 结构与使用方式

**（一）入口。** 英文 `README.md` 与中文 `README_zh.md` 提供主要索引、主题分组与条目表；`index.html` 是静态可搜索目录，`landscape.html` 是交互研究地图；`data/entries.json` 是机器可读条目；`docs/` 给出证据矩阵、研究机会说明、weight-centric 方向综述与按周更新记录（含 2026-11-26、12-01、12-08、12-15、12-22 等）。

**（二）证据组织。** 每条 paper 记录通常带方法/问题标签、直接/相关权重研究分类、发表状态与证据链接；`docs/wsp-evidence.md` 把论文按研究问题与证据类型矩阵化；`scripts/validate.py` 校验数据一致性（README 称 CI 会跑）；`scripts/watch.py` 负责抓取新论文/更新。**本笔记未运行这些脚本，未验证 JSON 中每条的链接或分类是否正确。**

**（三）适合怎么用。** 作为文献 scouting 的起点：先看主题分组/研究地图确定关键词与代表工作，再打开 `entries.json` 按标签筛选，最后按条目的 DOI/arXiv/代码链接核对原文；不要用它替代对论文的一手阅读。它也对本库新收藏的 7 个仓库做了很好的上下文定位：effl-lab（架构选择）、LoopedWSP（循环 WSP 长算法推理）、NormalTechGuy（Agent 工具化）、AuremHQ/Iyadh（工程编辑/负面复现）都是该目录近期分支的不同落点。

**（四）维护与热度。** 创建于 2026-11-11，最后一次 push 2026-12-23，README 在 2026-12-29 仍更新；12 位贡献者（shields）、1 open Issue、56 Star。目录类项目热度不算高，但更新快、双语与数据快照比纯 README 列表更便于引用。

## 使用前需要注意

- **⚠️ 许可不是 MIT**：`MITNC-1.0` 禁止 “Excluded Parties”（Anthropic 相关主体、Claude/Claude Code、由其控制的爬虫/模型/评测/服务等）使用；范围仅覆盖 Bo Li 原创内容，不含第三方论文/数据/代码。不要把仓库内容直接标成 MIT 再分发；使用前读 `LICENSE` 全文并确认自身是否 Excluded Party。
- **⚠️ 精选不是同行评审或复现**：README 自己说 “being in the catalog does not imply endorsement”；有些条目是预印本、博客、未发表工作；`Theta` 不是 direct WSP，`HypoLoop` 部分拟合用梯度。引用某篇论文时应回到原文核对，并注意本库已有笔记对“无第三方复现”的警告。
- **⚠️ 数量/分类会漂移**：353 条只对应 Release `v2026.12.22`；README 与实时数据可能已多出条目；不要跨天硬引“350+”。
- **⚠️ 无本地验证**：未 clone、未跑 `validate.py` / `watch.py` / `build_site.py`、未打开静态页、未逐条审计；本笔记只读 README、LICENSE 与目录结构。
- **⚠️ 自动更新/第三方链接**：watch 脚本与链接指向外部站点，内容与可达性不受本仓库控制；引用链接前自行核验。

## 什么时候会再看

- 想快速进入 WSP 文献、按“能做什么/保持能力/迁移/反馈/修复/表征/基准”七类找代表工作时。
- 想找 evidence matrix、目录 JSON 或双周更新日志做自己的综述/选题时。
- 想提醒自己某个新仓库在 WSP 生态中的位置（官方研究、工具化、第三方复现、独立实验）时。
- 需要示范“目录类资源也可以有自定义 AI 使用许可”的案例时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)
- **本批收藏的其他 WSP 项目**：[Weight-Space-Programming：effl-lab 官方代码与文本权重模型](Weight-Space-Programming-effl-lab官方代码与文本权重模型.md)；[LoopedWSP：MBZUAI-ORYX 的循环权重空间编程官方仓库](LoopedWSP-MBZUAI的循环权重空间编程官方仓库.md)；[Looped-Weight-Space-image-vid-repro：迷宫动画复现](Looped-Weight-Space-image-vid-repro-LoopedWSP迷宫动画复现.md)；[weight-space-programming（NormalTechGuy）：Agent 技能与 MCP 工具包](weight-space-programming-NormalTechGuy的Agent技能与MCP工具包.md)；[weight-space-programming（AuremHQ）：wsp-kit](weight-space-programming-Aurem的wsp-kit小模型权重修复工具.md)；[weight-space-programming（IyadhKhalfallah）：无梯度模型编辑实验集](weight-space-programming-Iyadh的无梯度模型编辑实验集.md)
- **经典理论背景**：[权重空间编程不需要 Transformer](../../papers/权重空间编程不需要Transformer-LLM手写权重时选了稀疏表而非注意力.md)；[语言模型能改写自己的权重](../../papers/语言模型能改写自己的权重-无需梯度与训练靠自身推理自我改进与修复.md)；[qwenputer：把一台 32 位 RISC-V 计算机编译进语言模型权重](qwenputer-把一台32位RISC-V计算机编译进语言模型权重.md)

## 参考来源

- 仓库主页：https://github.com/Boom5426/Awesome-Weight-Space-Programming
- 读取内容：`README.md`、`README_zh.md`、`LICENSE`、`CONTRIBUTING.md`、`data/` / `docs/` / `scripts/` 目录结构、Release `v2026.12.22` 与 ungh / shields 元数据，2026-12-29
- 数据快照资产：Release `v2026.12.22` 的 `entries.json`（本笔记未下载/逐条验证）

以上信息核验于 2026-12-29：**未 clone、未运行任何脚本、未打开静态目录页、未逐条核验 353 条记录或其中任何论文**；目录计数、研究分类与 survey 数字均为 README / Release notes 自述。
