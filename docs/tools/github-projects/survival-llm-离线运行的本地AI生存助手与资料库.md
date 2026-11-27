# survival-llm：离线运行的本地 AI 生存助手与资料库

> 一句话记住它：把**在本机离线运行的本地大模型**和一份**约 150 万篇的生存 / 医疗 / 应急资料库**拼在一起，让每个答案都**标出引用段落与许可**。用之前先记四件事：**本地模型很吃硬件**（最大 80 GB、安装期占盘约 27 GB）、**"生存 / 应急"答案不能替代专业救援与医疗建议**、**许可要据实看（shields 显示不可识别，但 `LICENSE` 文件实为 MIT）**、**项目很新**（2026-10-24 创建）。

- 状态：草稿
- 最近核验：2026-11-27（阅读 `main` 分支 `README.md`（15,896 B）与根 `LICENSE`（1,182 B）、文件清单（97 项）、仓库元数据（ungh.cc：创建 / 推送 / 更新时间与 Star / Fork / 关注数）、shields.io 徽章（Star / Fork / 开放 Issue / 贡献者 / 许可证 / 语言 / 最近提交）；**未 clone、未下载安装包、未安装、未下载模型或资料库、未运行、未做任何问答实测**）
- 适用范围：桌面端 **macOS 14 Sonoma 或更新（Apple 硅）** 与 **Windows 10 / 11（64 位）**；面向"离线、答案可溯源"的生存 / 医疗 / 应急问答与自建资料库用途；模型与资料库均需在本机自备算力与磁盘

## 核心结论

**项目自述（事实）**：仓库描述为 `A free AI assistant and survival library that runs on your own computer, with no internet needed. Shows the source of every answer.` README 首屏写：它在你自己的电脑上完全运行、无需联网；可以问它停电时如何让食物保持安全、如何处理烧伤或净化水——它会检索一个离线的医疗 / 应急 / 操作 / 百科文章库，从检索到的内容作答，并**显示每段答案出自哪一段原文**。README 列出多条特性：离线且私密（问题不出本机）、显示来源（答案列出读过的文章、可点开、引用段落高亮并附许可）、显示推理（Reasoning 预算可选 Off / 1,000 / 4,000 / 16,000 tokens 或不限）、可调整（Instructions 与 Length limit）、可加自己的文件（PDF / Word / EPUB / 网页 / 文本）、记忆（Memory）、自我更新、面向应急（约 150 万篇文章）。

**我的判断（未经实测）**：定位很清楚——**"离线本地大模型 + 离线资料库 + 引用溯源"三件套**，最贴近的其实是"本地跑开源模型的桌面助手"与"本地知识库 / RAG"那一类（见文末互链）。它真正较真的地方是**引用溯源**：README 承认"模型会给出它从未看过的来源"，所以应用会把模型自报的 `Sources:` 行**替换成它实际打开或检索到的文章列表**——这个"不信任模型自报、以实际工具调用为准"的取舍值得记。但**取舍全在本地侧**：得按内存选型、下几十 GB 的模型与资料库、备够磁盘，而"8 GB 内存的机器只能检索库、跑不了模型"。另有两点必须自己核对：README 的评测表**是在旧构建库上做的、且含公开下载里没有的材料**，README 自己说"应把它当作模型间的对比，而非你下载版本的保证"；项目**2026-10-24 才创建、`pushedAt` 停在 2026-10-29**，非常新。所有功能、数字与评测**均照录 README 或据文件清单，我未 clone、未安装、未运行**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | `anonnerdfrenzy/survival-llm` |
| 描述 | `A free AI assistant and survival library that runs on your own computer, with no internet needed. Shows the source of every answer.` |
| 许可证 | 代码 **MIT**（根 `LICENSE`，1,182 B，`Copyright (c) 2026 Ronny Fernandez`）；**库内容按各自来源许可**（README 与 `LICENSE` 均指向 `SOURCES.md`）。**两源不一致并存**：shields.io 徽章显示 `not identifiable by github`，与根 `LICENSE` 实为 MIT 全文不符，据实记录 |
| 主语言 | top 语言 **78.0%**（shields.io `languages/top`，2026-11-27；该徽章未给出语言名） |
| 技术栈 | 本地推理 **Ollama**；桌面窗口 **pywebview**；PDF 读取 **pypdf**；证书校验 **truststore**；其余为 **Python 标准库**（README 自述）；检索用 **SQLite FTS5 + BM25**（`index.sqlite`，约 1,500 字符 / 段落） |
| 关注度 | **1,722 Star / 169 Fork / 10 关注**（ungh.cc，2026-11-27）/ **1.7k Star / 169 Fork**（shields.io） |
| 开放 Issue / 贡献者 | **10 开放 Issue**、**2 贡献者**（shields.io，2026-11-27） |
| 维护状态 | **2026-10-24 创建**、`pushedAt` **2026-10-29**、`updatedAt` 2026-11-23（ungh）；shields `last-commit`=`october` |
| 默认分支 | `main` |
| 发行版 | **11 Release**（最新 `v0.4.1`） |
| 体积 | **97 文件**（ungh 文件清单，属下界） |

## 功能与形态

**它由两个环节拼成**：

1. **本地模型（按内存选型）**——README 的对照表（"内存越大，模型越聪明"）：

| 你的电脑 | 模型 | 下载体积 |
| --- | --- | --- |
| Mac ≥ 128 GB | NVIDIA Nemotron 3.5 Super（`nemotron-3.5-super:120b-a12b-nvfp4`） | 80 GB |
| Mac 32–96 GB | Qwen3.8 27B（`qwen3.8:27b-mlx`） | 18 GB |
| Windows PC ≥ 32 GB | NVIDIA Nemotron 3.5 Lightning（`nemotron-3.5-lightning:30b-a3b`） | 25 GB |
| Mac / PC 16–31 GB | IBM Granite 4.2 8B（`granite4.2:8b`） | 6 GB |

 - Gemma 4 E4B（`gemma4`，10 GB）作为 16 GB 机器的"更快选项"；**8 GB 机器只能检索库、不能跑模型**（README 称：没有既够小又够安全、可推荐的模型）。

2. **离线资料库**——约 **150 万篇文章**（较小下载 **50 万**）：含约 **93 万篇**维基百科最热门文章、WikiMed、MedlinePlus、一份英国药品指南、WikEM、Ready.gov、CDC、美军与 FEMA 的生存 / 急救手册、USDA 罐头指南、用于估算 micromort 的风险参考（寿命表、美国死亡率）、wikiHow、iFixit、Appropedia、Energypedia 与实用问答。下载分两档：**"Everything" 8.8 GB** 或 **"Essentials" 1.3 GB**（不含维基百科与 iFixit）。

**其余功能与形态（均据 README）**：

- **界面**：`app/server.py` 只在 `127.0.0.1` 上提供聊天页，每轮对话经 `core.py` 流式输出；模型侧工具为 `search_library` / `read_article` / `show_article`。
- **引用溯源**：答案列出读过的文章、高亮引用段落并附许可；应用会校验模型自报的 `Sources:` 行，把未实际打开或检索到的来源**替换为真实清单**。
- **可加自己的文件**：支持 PDF / Word / EPUB / 网页 / 文本，存在本机的 `Survival LLM Files` 文件夹；**目前读不了扫描件或照片页**。
- **记忆**：把关于你或家人（如"女儿对青霉素过敏""有一台 Honda 发电机"）的短备注存成本机一个纯文本文件，可编辑、可撤销、可关闭保存。
- **自我更新**：底部 Check for updates，运行时每日拉一个小文件检查；更新会保留下载的模型、资料库、文件与设置。
- **架构（README 所给流程图）**：

```
your question ─► local model (Ollama) ─► search_library ─► SQLite full-text index ─► passages
                        ▲                read_article  ─► plain-text library files
                        └──── answer with "Sources:" ◄──┘   show_article ─► opens it on screen
```

- **运行方式**：从源码可 `python3 app/server.py`（自带窗口；否则退化到浏览器）、`python3 app/server.py --browser` 或命令行 `python3 chat.py "…"`；构建资料库用 `library/` 与 `evals/` 下的脚本。

**评测（README 自述）**：22 道停电 / 急救题（食物、发电机、水、一氧化碳、低温症、出血、烧伤、胰岛素、断线、落尘、肉毒等），独立 AI 评审盲评（隐去模型名、打乱顺序），对照 USDA / CDC / FEMA / EPA / NHS / WHO / 红十字官方指南打分。README 表格里最高 **86%（Nemotron 3.5 Super）**、最低 **44%（Granite 4.2 3B，且给出 5 个有害答案、其中 2 个可能致命）**——该 3B 模型因此**不提供**，Qwen 3.6 也因重复卡死而不提供。

## 使用前需要注意

- **⚠️ 本地模型很吃硬件，下载与占盘都不小**：模型下载体积从 6 GB 到 80 GB 不等；README 给的磁盘口径是"模型体积 + 5 GB，安装完整资料库时另需约 27 GB（装好后 21 GB）"，Essentials 档约 10 GB（装好后 3 GB）。**8 GB 内存的机器跑不了模型，只能检索库**。安装本身需联网，耗时 20 分钟到约 2.5 小时。
- **⚠️ 本地模型效果有明确边界，别把评测表当保证**：README 自己的数据里，同一批问题上最高也才 86% 准确率、最低 44%；且明确说明这套评测**跑在加维基百科之前的旧构建库上**、**还含公开下载里没有的材料**，提示词此后又加过规则，因此"应把它当作模型之间的对比，而非你下载版本的保证"。
- **⚠️ "生存 / 应急"内容不能替代专业救援与医疗建议**：资料库汇集的是公开指南与手册，模型也自认会出错；涉及中毒、烧伤、用电、用药等能伤人的场景，应以当地专业救援、急救与医疗人员为准。
- **⚠️ 许可证要据实看**：shields.io 徽章显示 `not identifiable by github`，但根 `LICENSE` 实为 **MIT 全文**（`Copyright (c) 2026 Ronny Fernandez`），且明确**只覆盖代码**——**资料库内容各按来源许可**（见 `SOURCES.md`）。两处口径不一致，按文件为准。
- **⚠️ 模型会编造来源**：README 直接承认"模型会列出它从没看过的来源"，应用只能把来源行替换成**它实际打开或检索到的文章**——**这不等于回答正确**，仍需自己点开引用核对。
- **⚠️ 项目很新**：**2026-10-24 创建**、`pushedAt` 停在 **2026-10-29**，即便已发到 `v0.4.1`（11 个 Release），长期维护与稳定性仍无历史可依。

## 什么时候会再看

- 想搭一套**完全离线、答案可溯源**的本地问答 / 资料库（把"引用段落 + 许可"当硬要求）时。
- 关注**"本地模型 + RAG 引用溯源 + 按硬件选型"**的工程做法，或想借鉴"不信任模型自报来源、以实际工具调用为准"的校验思路时。
- 需要评估**本地模型在高风险领域（医疗 / 应急）的可靠性边界**，或引用一份"盲评 + 官方指南对照"的评测方法时。
- 项目走出很新阶段、`pushedAt` 明显更新、或资料库 / 模型清单有较大变化后，复核其稳定性与硬件口径时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [hob](hob-在自己电脑上本地跑开源模型的桌面AI助手.md)：同为"在本地跑开源模型的桌面助手"，可对照两者的**模型选型与硬件预设**做法——hob 的 README 未给最低配置，本项目给出按内存的型号表。
- [Chaty](Chaty-把本地开源模型用起来的私有桌面应用.md)：同为本地优先的私有桌面应用，Chaty 覆盖聊天 / 编码 / 生成 / 文档问答等六类用途，本项目只做**离线资料库 + 引用溯源**一件事。
- [llm_wiki](llm_wiki-会自己长大的个人知识库桌面应用.md)：同为"本地资料 + AI"，但 llm_wiki 把文档**编译成持久 wiki**、本项目走**每次检索资料库并标注来源**的路线，正好是知识组织方式的两种对照。

## 参考来源

- 仓库元数据（ungh.cc：创建 2026-10-24、推送 2026-10-29、更新 2026-11-23；Star / Fork / 关注数）。
- shields.io 徽章数据（2026-11-27：Star / Fork / 开放 Issue / 贡献者 / 许可证 / 语言 / 最近提交）。
- 仓库 `main` 分支 `README.md`（15,896 B）。
- 仓库根 `LICENSE`（1,182 B）。
- 仓库文件清单（97 项）。

以上信息核验于 2026-11-27。
