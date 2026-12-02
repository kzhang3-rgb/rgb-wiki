# awesome-reverse-engineering：逆向工程工具与学习资源清单

> 记录它是一份"**按你要做的活去找工具**"的逆向工程索引（CC0 公有领域），以及它和作者另一项目 REA 的关系、十几类工具的收纳方式、和"**清单里商业/双刃工具一大堆、授权与法律要自己扛**"的边界。最值得记的一点：**它只是清单，不含工具本体，也不含任何操作配方**。

- 状态：草稿
- 最近核验：2026-11-24（阅读 `main` 分支 **README 全文（约 400 行 / 50,258 字节）**、根 `LICENSE`（CC0 1.0 Universal 全文，7,048 字节）、完整文件清单（**47 个文件**）与 ungh.cc / shields.io 元数据；**未 clone、未安装、未运行**，也未逐条清点条目总数）
- 适用范围：一份跨平台的**逆向工程工具与学习资源索引**（原生二进制 / 移动端 / 固件 / 文件格式 / 网络协议 / 游戏等），开源与 **commercial（商业）** 工具混排；它本身没有可执行工具，只有 Markdown 清单 + 少量审查文档与示例脚本

## 核心结论

**项目自述（事实）**：README 的第一句定位是——

> A curated starting point for understanding binaries, applications, firmware, file formats, and protocols.

它的组织方式也写在 README 里：

> Find a tool by the work you need to do. Each entry describes its purpose; commercial tools are marked **commercial**. This is an initial selection, open to additions and corrections.

也就是说：**入口是"任务"而非"工具"**——README 顶部有一张 **Start here** 表，把"我要学汇编 / 我要认出这个可执行文件 / 我要读原生代码 / 我要抓运行时 / 我要过反调试 / 我要看可疑文件 / 我要看 APK / 我要看 iOS / 我要拆 Python·Go·Flutter·Hermes / 我要看协议 / 我要提固件 / 我要重建游戏内存 / 我要比对构建 / 我要做符号执行 / 我要用 AI Agent 加速"逐条映射到下面的小节。每条资源后面带一句用途说明，**商业工具标注 commercial**。

**三条最值得记的点：**

1. **它是 `morluto` 的"姊妹项目"**：README 顶部有 `Featured: [REA]` 一节，把作者的另一项目 **REA**（`morluto/rea`，面向 Agent 的逆向工具）置顶，并写明 REA 由 "the creators of awesome-reverse-engineering" 出品——**本仓库是那份清单，REA 是清单作者做的工具**。
2. **收录面很宽，且按"活"分节**（见下"它收录了什么"）：从学习资料、文件识别、原生分析、调试器、动态插桩、反混淆/反分析、恶意软件分析，到 Android/.NET/Java、iOS/macOS、语言运行时与打包器、Web 与协议、固件与硬件、文件格式、游戏逆向、二进制比对、符号执行、指令提升，最后到 **AI-assisted analysis**（把 REA / GhidraMCP / IDA MCP / radare2 MCP 等"给反向工具接 AI"的条目单列一节）。
3. **作者把"维护"做成了可见的产物**：链接在 **PR / 推送主分支 / 每周**由 GitHub Actions 检查（`.github/workflows/links.yml`）；`docs/` 下有三组**带日期的审查文档**（`list-review.md` 比较 **21 个**同类集合；`catalog-expansion-review.md` 记录 **2026-10-25** 的目录扩展源审查；`priority-candidates.md` 记录候选来源），并配 **4 个可复现实例**（`examples/resource-intake/README.md`）。README 自己强调：**"A passing link check confirms availability, not tool quality or maintenance."**（链接能通 ≠ 工具还在维护）。

**我的判断（未经实测）**：这是一份**高质量但"只读"的索引**——它的价值在"按任务导航 + 逐条用途说明 + 显式标注商业工具 + 带日期的维护审查"，而不是提供任何能力。**我没有 clone、没有安装其中任何工具、没有运行这些工具、也没有逐条清点条目总数**；文中"收录哪些类别、怎么组织"照录自 README，未做独立验证。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [morluto/awesome-reverse-engineering](https://github.com/morluto/awesome-reverse-engineering) |
| 描述（原文） | "Curated reverse-engineering tools and learning resources for binaries, apps, firmware, formats, and protocols." |
| 归属 | **个人账号 `morluto`**（非组织）；同一作者维护 `morluto/rea`，本仓库 README 将 REA 列为其 Featured 项目，并称 REA 由 "the creators of awesome-reverse-engineering" 出品 |
| 许可证 | **CC0-1.0**（根 `LICENSE` 为 Creative Commons **CC0 1.0 Universal** 全文，7,048 字节）；README 的 License 一节写 "CC0 1.0 (LICENSE). Listed projects retain their own licenses."（**清单本身进入公有领域，被收录项目各自保留许可**） |
| 主语言 | shields.io `languages/top` 报 **Python 100.0%**（2026-11-24）；但仓库主体是 **Markdown 清单**，该 100% 来自少量示例/测试脚本——**此口径与仓库实际形态不符，引用需注明来源** |
| 技术栈 / 内容形态 | **Markdown 清单**（README.md ≈ 50,258 字节）+ `docs/` 三组带日期审查文档（.md/.json）+ `examples/resource-intake/` 可复现示例（.py/.java/.js/.c/.yar/.yaml）+ GitHub Actions 链接检查 |
| 关注度 | **2,306 Star / 507 Fork / 32 Watcher**（ungh.cc，2026-11-24）；开放 Issue **3**、贡献者 **26**（shields.io，2026-11-24） |
| 维护状态 | **2026-10-09 创建**；ungh `pushedAt` **2026-11-15**、`updatedAt` 2026-11-23；`last-commit` 徽章 "november"（**活跃**，但**创建距今仅约 1.5 个月**） |
| 默认分支 | `main` |
| 发行版 | **无 Release**（ungh `releases` 接口返回空数组，2026-11-24；未触及单页 30 条上限，故可确认当前无 Release） |
| 体积 / 目录 | `main` 分支 **47 个文件**：根目录 `README.md`、`CONTRIBUTING.md`、`LICENSE`、`lychee.toml`、`.gitignore`；`.github/`（`CODEOWNERS`、PR 模板、**15 张配图**、2 个 workflow）；`docs/`（`list-review.md` / `catalog-expansion-review.md` / `priority-candidates.md` 及对应 `.json`）；`examples/`（`resource-intake/` 示例 + `browser-tools/`）；`tests/` |
| 官网 / 文档 | 无独立站点；"文档"即 README 与其指向的 `docs/` 审查文档、`CONTRIBUTING.md` |

## 它收录了什么（README 分节）

README 按任务把清单分成约 18 个工具/资源大节（另含 `Start here` / `Contents` / `Practice and communities` / `Related lists` / `Contributing and maintenance` / `License`）：

- **Learning**（含 **Books** 子节）——汇编/逆向入门课程、CTF 训练平台、免费书；
- **File identification and triage**——识别可执行文件类型、能力、加壳、混淆字符串；
- **Native analysis**——交互式反汇编/反编译（含商业与开源）；
- **Debuggers**——原生调试器与调试器增强；
- **Dynamic instrumentation and tracing**——动态插桩与追踪；
- **Deobfuscation and anti-analysis**——去混淆、反-反调试、导入表重建；
- **Malware analysis**——沙箱、内存取证、规则引擎等（README 提示样本只在隔离可弃环境运行）；
- **Android and managed code**——APK、.NET、Java 的分析与反编译；
- **iOS and macOS**——Apple 平台二进制、固件、运行时分析；
- **Language runtimes and packagers**——Python / Go / Flutter / Hermes / EVM 等打包产物的解包与分析；
- **Web and protocols**——抓包代理、协议推断、WebAssembly 工具；
- **Firmware and hardware**——固件提取、硬件接口、SDR、仿真；
- **File formats**——十六进制编辑器、二进制格式描述语言；
- **Game reverse engineering**——Unity / Unreal / Godot 资源与字节码；
- **Binary diffing and patch analysis**——二进制比对与补丁分析；
- **Symbolic execution and formal analysis**——符号执行、SMT 求解；
- **Instruction lifting and semantics**——指令提升到中间表示、反汇编/汇编库；
- **AI-assisted analysis**——**把逆向工具接给 AI Agent** 的条目（MCP 服务器、Agent 集成）单列一节。

此外还有 **Practice and communities**（CTF/练习平台、社区）与 **Related lists**（同类清单对比，README 指向 `docs/list-review.md` 里对 **21 个**集合的带日期比较）。

> 以上分类与条目含义照录自 README；**本笔记不摘录其工具的具体用法、漏洞步骤或可操作配方**，仅记录"收录了哪些类别、如何组织"。

## 怎么用（README 自述）

- **找工具**：先看顶部 **Start here** 表，按"我要做的事"跳到对应小节；每条目后附一句用途，商业工具已标 **commercial**。
- **看维护机制**：`CONTRIBUTING.md` 说明如何提交资源（README 要求"优先用规范项目链接、并写清资源何时有用"）；链接在 PR、推送主分支、每周由 Actions 检查。
- **看审查文档**：`docs/list-review.md`（同类集合对比）、`docs/catalog-expansion-review.md`（目录扩展源审查）、`docs/priority-candidates.md`（候选与 4 个可复现实例）。
- **跟进作者的工具**：README 顶部 Featured 指向 **REA**（`morluto/rea`）。

## 使用前需要注意

- **① CC0 只覆盖"清单本身"，不覆盖被收录项目。** README 明写 "Listed projects retain their own licenses."；而被收录的不少是 **commercial** 工具（README 逐条标注），**授权要你自己解决**——装清单 ≠ 装了这些工具、更 ≠ 获得它们的许可。
- **② 逆向 / 恶意软件分析属双刃工具，法律与授权边界自负。** README 未给出法律指引；在动"非你所有"的软件、固件或样本前，请自行确认当地法律与授权范围。README 在 Malware analysis 一节也提醒：**样本只在隔离、可弃环境里跑**。
- **③ 清单里很多条目"链接能通但已停更"，README 自己点了这一刀。** 原文：**"A passing link check confirms availability, not tool quality or maintenance."**；正文也对多个条目标注了维护状态（如某些项目已归档、某些进入"有限维护/维护模式"、某些自某年起无提交）——**别把"还在清单里"当成"还在维护"**。
- **④ 关注度数字口径与成长速度值得留意。** 仓库 **2026-10-09 才创建**，约 1.5 个月即到 **2,306 Star**（ungh，2026-11-24）；同期 shields 报 fork **508** 而 ungh 报 **507**（相差 1，属镜像/时点差异）。**Star/Fork 等易变，引用务必注明来源与日期。**
- **⑤ 主语言徽章会误导。** shields `languages/top` 报 **Python 100.0%**，但仓库主体是 **Markdown 清单**——**不要据此判断项目性质**。
- **⑥ 未 clone、未安装、未运行、未逐条清点。** 上述"类别、组织、维护机制"全部转述自 README 与元数据，我**没有 clone 仓库、没有安装或运行其中任何工具、没有验证任何条目的可用性，也没有清点条目总数**；与"已独立验证"应严格区分。

## 什么时候会再看

- 需要**按任务找逆向工具**时（学汇编 / 识别文件 / 读原生代码 / 抓运行时 / 过反调试 / 看 APK·.NET·Java / 看 iOS / 拆打包 / 看协议 / 提固件 / 重建游戏内存 / 比对构建 / 符号执行 / 接 AI Agent）。
- 想参考"**一份清单如何做维护与审查**"时（带日期的 `docs/`、CI 链接检查、可复现实例、对商业工具的显式标注）。
- 想对照**同类清单**时（README 的 Related lists 一节汇总了十余个同类集合，`docs/list-review.md` 有 21 个集合的带日期比较）。
- 想搞清它与作者另一项目 **REA** 的分工（清单 ↔ 工具）时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同作者姊妹项目，且被本篇 README 置顶为 "Featured"**：[REA：用 Agent 把软件从行为逆向到原生二进制](rea-用Agent逆向软件行为与原生二进制.md)——本篇 README 明写 REA 由 "the creators of awesome-reverse-engineering" 出品；**本篇是"清单"，REA 是清单作者做的"工具"**。可对照"**索引**"与"**实现**"的分工。
- **被本篇收录、且是本篇 "Native analysis / AI-assisted analysis" 两节的底层引擎/封装**：[Ghidra：NSA 开源的软件逆向工程框架](ghidra-NSA开源的软件逆向工程框架.md)（被列入 Native analysis）与 [ghidra-mcp：把 Ghidra 接给 AI 的 MCP 服务器](ghidra-mcp-把Ghidra接给AI的MCP服务器.md)（对应本篇 AI-assisted analysis 一节的思路）。
- **同类"安全/逆向的技能路由与清单"**：[reverse-skill：逆向与渗透技能路由包](reverse-skill-逆向与渗透技能路由包.md)——那篇按任务路由到工具/技能并设范围闸门；本篇是**按任务导航到资源链接**的清单。可对照"**路由执行**"与"**索引目录**"两种形态。
- **同类"策展式安全清单"**：[the-book-of-secret-knowledge：信息安全与运维清单集](the-book-of-secret-knowledge-信息安全与运维清单集.md)——都是"人工策展、按主题分节、链接一堆工具/资料"的清单型仓库，可对照两者的收录面与维护方式。
- **相关对照**：[dsh-reverse-skill：把逆向与安全技能打包成 DSH 插件](dsh-reverse-skill-把逆向与安全技能打包成DSH插件.md)——把上游 `zhaoxuya520/reverse-skill` 的 **88 个 `SKILL.md`** 原样封装成一枚 DeepSeek Harness（dsh）Cordis 插件，随插件加载即可注册全部技能。

## 参考来源

- 仓库主页与 README 全文（约 400 行 / 50,258 字节；核验日期 2026-11-24）：https://github.com/morluto/awesome-reverse-engineering
- 许可证：根 `LICENSE`（**CC0 1.0 Universal** 全文，7,048 字节）；README "License" 一节（"CC0 1.0 (LICENSE). Listed projects retain their own licenses."）
- 维护与审查文档（README 指向）：`CONTRIBUTING.md`、`docs/list-review.md`、`docs/catalog-expansion-review.md`、`docs/priority-candidates.md`、`examples/resource-intake/README.md`、`.github/workflows/links.yml`
- 元数据（Star / Fork / Watcher / 创建与推送时间 / 默认分支 / Release 列表 / 文件清单）：ungh.cc `repos`、`releases`、`files` 接口，2026-11-24
- 徽章值（license / stars / forks / watchers / issues / contributors / languages·top / last-commit / created-at）：shields.io，2026-11-24

以上信息核验于 2026-11-24。**未 clone、未安装、未运行**，也未逐条清点条目总数；文中分类、组织方式与维护机制均转述自 README 自述，**未做独立验证**。
