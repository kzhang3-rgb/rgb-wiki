# leanrea：用一份 8 KB 技能替代 REA 的"逆向方法论"

> 一句话值得记住的取舍：**它不装任何工具、不跑 MCP，只交付一份 8 KB 的 `SKILL.md`**——教 Agent「哪类目标该用哪条最快的命令、现成可以粘的侦察命令、以及 REA 那套代码替你兜住的坑」，然后**让 Agent 自己去跑那些真实 CLI 工具**（asar / otool / nm / `go version -m` / jadx / apktool / Ghidra / tshark / binwalk / sqlite3）。作者用 Claude Code headless + Sonnet 5.5 做了对照基准，**自述**相对 REA **墙钟时间 -38%、成本 -35%、轮次 -56%、token -60%，准确率相当**（74/75 vs 75/75）。

- 状态：草稿
- 最近核验：2026-11-27（阅读 `main` 分支 `README.md`（113 行）、`LICENSE`、文件清单（12 项）与 ungh / shields 元数据；**未 clone、未安装该技能、未跑 `npx skills add`、未复现基准、未运行 `bench/` 中任何脚本**）
- 适用范围：想给编码 Agent 加"**看软件怎么工作 / 逆向行为**"能力、但不想引入 MCP 与上百个工具定义的人；以及想比较"**MCP vs 纯 CLI + 短技能**"这条 token / 成本取舍的人。本笔记只记元数据与结构，**不写安装 / 使用步骤**。

## 核心结论

**事实：它是什么。** README 第一句：**"One 8 KB skill file that does what REA does: no MCP server, no 207 tools, no setup."** 它的做法是**去掉 REA 在 Agent 与工具之间的 MCP 层**：**告诉 Agent 每类目标最快的命令是哪条、给出可直接粘贴的侦察命令、并列出 REA 代码原先替用户兜住的那些坑**，然后**由 Agent 自己运行真实工具**。

**事实：核心是一张"REA vs leanrea"对照表。** 安装物 **REA 25 MB npm 包 + MCP 服务器** vs **leanrea 一个 `SKILL.md`**；说明体量 **REA 23.5 KB 技能 + 48.8 KB 参考** vs **8 KB**；加进 Agent 的工具数 **REA 207 个（3.35 MB 定义）** vs **0（用 Bash）**；一次"Reply OK"、全工具已载入的上下文 **REA 400.7k token / $1.60** vs **34.5k token / $0.09**。

**事实：作者公开了基准与算法。** 环境：Claude Code headless（`claude -p`）、Sonnet 5.5、macOS arm64；**4 个逆向任务 × 3 次 × 3 组**并排跑，答案对照人工答案键评分。结果：**leanrea 388 s / $2.17 / 55 轮 / 2.40 M token / 74 分（满分 75）**；**无技能 479 s / $2.21 / 81 轮 / 3.11 M / 67 分（含一次拒答）**；**REA（MCP + 其技能）627 s / $3.36 / 124 轮 / 5.93 M / 75 分**。相对 REA：**墙钟 -38%、成本 -35%、轮次 -56%、token -60%，准确率相当**；唯一一处部分失分是"把那个锁说成了较早的 IPC 通道"（两个通道都存在）。四个任务为：**electron**（在真实 Electron 应用的 `app.asar` 里追一条功能：原生函数 → 主进程类 → IPC 通道）、**native**（盘点该应用原生插件 `.node` 的导出、一次 TCC 权限检查与单实例锁）、**go**（一个被 strip 的 `gh` 二进制的工具链与依赖版本）、**deep**（仅凭反汇编还原那把锁的确切 socket 路径格式、线协议与对端认证）。

**事实：作者自己给了四条 caveats。** ① 每个格子只有 **3 次重复**、**单模型、单机器**；② **REA 是在其"最佳情况"下被测的**（Claude Code 的延迟工具搜索按需加载 MCP 工具），**逐工具全载入的 Agent 才会吃到 400k token 那一行**；③ **Ghidra、Hopper、jadx 未安装**，原生任务两组都跑在 Xcode 工具上；④ **模型本身已很擅长这件事**，leanrea 相对"无技能"的增益（约 **快 19%、少 32% 轮次**）小于它相对 REA 的增益。

**事实：每个操作的"REA vs 原始命令"差距被单独列出。** Go build info：REA 0.56 s vs `go version -m` 0.06 s；Mach-O 概览：REA 3.32 s vs `otool + dyld_info + nm` 0.04 s；**真实桌面应用的 Electron 分析**：REA 先因 asar 完整性失败、加参数后 **47.9 s 且吐出 140 MB JSON**，而 `asar extract + rg -uu` 是 **4.8 s、24 KB**。

**事实：技能里是"规则 + 路由 + 起手式 + 提速模式"。** 规则：**在副本上作业**、**先用 `file` 与 magic bytes 路由**、**压缩/混淆文件切片而非整读**、**把探测批量塞进一次 shell 调用**、**用 `rg -uu` 搜解包树（打包器会把代码藏在 `.webpack/` 这类点目录里）**、**每条结论标注"seen / inferred / unknown"**。路由覆盖：Electron/asar（IPC、preload、`contextBridge`、fuses）、压缩 web bundle 与 source map、Hermes/bytenode、Mach-O（导出 / 导入 / entitlement / ObjC / Swift）、原生反汇编与 ELF/PE、Go buildinfo 与 Rust cargo-auditable、.NET、Android APK、Flutter snapshot hash、WASM、SQLite、plist、pcap/HAR、固件、网站与运行时追踪。另有"**起手式**"（原生二进制与 Electron 各一条"粘贴即跑、一次拿全清单"的命令）与"**提速模式**"。

**事实：安装走 skills CLI。** `npx skills add aicodeking/leanrea`（用 [skills.sh](https://skills.sh) 的 CLI），会自动识别支持的 Agent（Claude Code、Codex、Cursor、Gemini CLI、OpenCode 等）并询问装给谁；变量含 `-g`（用户级 / 每个项目）、`-a`（指定 Agent）、`-y`、以及 `skills update`。**没有 skills 支持的 Agent，可把 `leanrea/SKILL.md` 直接粘进它的规则或系统提示（它是纯文本）**。

**事实：作者自己写清了与 REA 的关系。** Credit 段原文：**"REA 是 morluto 团队一个出色、文档完善的项目。本技能里的多数坑来自读他们的代码与文档。leanrea 与 REA 无隶属关系，它只是测一件事：一个用普通工具 + 一段简短说明的模型，能不能把同样的活做得更快。"**

**判断：它真正的主张不是"REA 不好"，而是"MCP 这层在编码 Agent 场景可能不划算"。** 对照表里最刺眼的不是 207 个工具，而是 **"全工具载入 = 400.7k token / $1.60"**——这与同库 [playwright-mcp](playwright-mcp-给LLM用的浏览器自动化MCP服务器.md) 记录的"编码 Agent 场景下 CLI+SKILLS 更省 token"是**同一个论点的两处证据**。**判断：值得把 leanrea 与 REA 两篇并读**：REA 代表"**编排外部引擎 + 证据链 + 授权红线**"的重方案，leanrea 代表"**只给方法论、把执行交回 Agent**"的极简方案；两者是同一目标的两种成本结构，不是简单的替代关系。

**判断：作为"基准"证据，它的自证强弱要分清。** 它**开源了任务、答案键、逐次原始指标与复现脚本**（`bench/`），这比"只给结论"可信；但**仍只有 3 次重复、单模型、单机器，且作者就是技能作者**。**判断：把"38% 更快 / 35% 更便宜"当作"一次信号"而非"定论"**，尤其在换模型 / 换机器 / 换任务集后增益会变——作者自己的第 4 条 caveat 已承认"相对无技能的增益明显更小"。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [aicodeking/leanrea](https://github.com/aicodeking/leanrea) |
| 描述（ungh） | One 8 KB skill that replaces REA (Reverse Engineer Anything): plain CLI tools, no MCP. Benchmarked: 38% faster, 35% cheaper. |
| 许可证 | **MIT**（`LICENSE`，`Copyright (c) 2026 AICodeKing`；README 结尾亦写 "MIT licensed."） |
| 主语言 | shields `languages/top` 显示 **Python 61.1%**（主要来自 `bench/` 下的 Python 脚本）；**核心产物实为一份 Markdown（`leanrea/SKILL.md`）** |
| 关注度 | **4,476 Star / 687 Fork / 26 关注**（ungh，2026-11-27）；shields 同期 **4.5k Star / 691 Fork / 6 open Issue / 1 贡献者**（两源取整一致、数值略有出入） |
| 创建 / 最近推送 | **2026-10-17 创建**；`pushedAt` **2026-10-19**、`updatedAt` 2026-11-26；shields `last-commit` 与 `created-at` 均为 "october" |
| 默认分支 | **`main`** |
| Release | **0 个**（ungh `releases` 返回空数组；无版本化） |
| 文件数 | **12**（ungh 清单：`.gitignore`、`LICENSE`、`README.md`、`leanrea/SKILL.md`（8,374 B），以及 `bench/` 下 8 项） |
| 协作性质 | **单贡献者**（shields `contributors` = 1）；**创建后两天内即停更**（`pushedAt` 2026-10-19），**高 Star 更像"爆款一次性"而非持续项目** |

## 功能与形态

- **交付物**：一份 8 KB 的 `leanrea/SKILL.md`（README 自述 8 KB；清单里为 8,374 B）。**无 MCP、无 npm 包、无安装脚本。**
- **仓库的另一半是"基准套件"**：`bench/setup.sh`（装 `rea-agents@6.5.0`、把目标应用拷到 `bench/work`）、`bench/run_all.sh`（36 次运行，约 $8）、`bench/run.py`、`bench/ctx.sh`（上下文开销探测）、`bench/mcp_list.py`（数 REA 工具数与体积）、`bench/tasks.json`（题库与答案键）、`bench/results/final.jsonl`（逐次原始指标）、`bench/BENCHMARK.md`。
- **技能内部结构**：Rules（副本作业 / 按 `file` + magic 路由 / 切片读压缩文件 / 批量探测 / `rg -uu` 搜解包树 / 结论标 seen·inferred·unknown）→ Router（按目标类型给最快命令）→ First moves（原生与 Electron 各一条"整清单"命令）→ Speed patterns（从 strings / imports 起步、经 otool literal-pool 注释定位函数、读调用序列而非逐条指令、先比清单再比代码）。
- **覆盖目标类型**：Electron/asar、压缩 web bundle 与 source map、Hermes/bytenode、Mach-O、原生反汇编与 ELF/PE、Go buildinfo、Rust cargo-auditable、.NET、Android APK、Flutter snapshot hash、WASM、SQLite、plist、pcap/HAR、固件、网站与运行时追踪。

## 使用前需要注意

- **⚠️ 它"替代"的是 REA 的"MCP 封装层"，不是 REA 的授权与合规约束。** 它教 Agent 直接跑 asar / otool / jadx / Ghidra 等真实工具，**逆向他人软件在各司法辖区涉及许可与法律边界**；本仓库 README / `LICENSE` 里**没有**像 REA 那样"官方下载只有三处""动商业逆向工具需自行持有合法授权"之类的红线说明。**用前自备授权与合法范围判断**（可对照 [reverse-skill](reverse-skill-逆向与渗透技能路由包.md) 的"动手前先过授权与范围闸门"）。
- **⚠️ 基准是"自证"且规模有限。** **每次只有 3 次重复、单模型（Sonnet 5.5）、单机器（macOS arm64）**，**且做基准的人就是技能作者**；**REA 是在其最佳情况（延迟加载）下、且缺 Ghidra / Hopper / jadx 时被比较**。**"38% 更快 / 35% 更便宜"应视为一次信号而非定论**；作者自己承认"相对无技能的增益小得多（约快 19%、少 32% 轮次）"。
- **⚠️ 收益高度依赖"宿主 Agent 是否已支持 skills"与"模型本身已足够强"。** 无 skills 支持的 Agent 只能把 `SKILL.md` 粘进规则或系统提示（纯文本，可行但无版本管理）；而"模型已擅长此事"时，短技能带来的边际收益有限。
- **⚠️ 原生工具链偏向 macOS。** Mach-O / `otool` / `dyld_info` 是 macOS 专有；**非 macOS 平台（Linux / Windows 目标）未在其基准中出现**，路由里虽列了 ELF/PE、.NET、APK 等，但**均未验证**。
- **⚠️ 高 Star / 单贡献者 / 停更两天。** **2026-10-17 创建、`pushedAt` 2026-10-19**，却有约 4.5k Star、近 690 Fork——**更像一次病毒式传播的"一次性交付"**，**无 Release、无持续维护迹象**；把它当"稳定依赖"前先看这一点。
- **⚠️ 本笔记仅阅读 README、`LICENSE`、文件清单与元数据**；**未 clone、未安装该技能、未跑 `npx skills add`、未复现基准、未运行 `bench/` 中任何脚本**。

## 什么时候会再看

- 想给编码 Agent 加"**看软件怎么工作 / 逆向行为**"能力时，作为 **[REA](rea-用Agent逆向软件行为与原生二进制.md) 的极简对照**：不引 MCP、不装 207 个工具，只给一份方法论、让 Agent 跑真实 CLI。
- 想论证或复现「**MCP vs 纯 CLI + 短技能**」的 token / 成本取舍时——它的对照表（**全工具载入 400.7k token / $1.60 vs 34.5k / $0.09**）与 `bench/` 原始数据可直接引用（并对照 [playwright-mcp](playwright-mcp-给LLM用的浏览器自动化MCP服务器.md) 的同类讨论）。
- 想参考「**把"给别人做基准"这件事也一起开源**」（任务、答案键、逐次原始指标、复现脚本）这种自证方式，并同时学习"**如何识别自证基准的局限**"（3 次重复 / 单模型 / 作者即作者）。
- 想收集「**爆款一次性仓库**」样本（创建两天即停更、却近 4.5k Star、单贡献者、0 Release）时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **它明确针对的替代对象**：[REA：用 Agent 把软件从行为逆向到原生二进制](rea-用Agent逆向软件行为与原生二进制.md)——那篇是 **MCP + CLI 同一套工作流、207 个工具、约四十类目标，并把商业工具授权与滥用红线写死**的"重方案"；本篇是**去掉 MCP 层、只给一份 8 KB 方法论让 Agent 跑真实 CLI** 的"轻方案"。**两篇宜并读**：前者重"编排外部引擎 + 证据 + 授权边界"，后者重"省 token / 省成本 / 少设置"，是同一目标的两种成本结构。
- **同为"给 Agent 的逆向能力包"，一个重路由、一个重替代**：[reverse-skill：逆向 / 渗透 / 安全研究的技能路由包](reverse-skill-逆向与渗透技能路由包.md)——那篇**不自己实现工具，而是把目标路由到方法论与工具链，并先过一道授权与范围闸门**；本篇**不装任何工具、也不设范围闸门**，只优化"哪条命令最快"。可对照"**路由 + 合规前置**"与"**极简方法论 + 交回执行**"两种落法，以及两者同属"**把能力以 Skill 而非 MCP 交付**"。
- **同属"MCP vs CLI+SKILLS"这条争论**：[playwright-mcp：给 LLM 用的浏览器自动化 MCP 服务器](playwright-mcp-给LLM用的浏览器自动化MCP服务器.md)——那篇 README 亲自讨论了"编码 Agent 场景下 CLI+SKILLS 更省 token"；本篇用一份可复现的基准把这件事量化到"**全工具载入 400.7k token**"。可对照"**论点**"与"**论据**"。

## 参考来源

- 项目仓库与 README：<https://github.com/aicodeking/leanrea>
- 基准与原始数据（仓库内）：`bench/BENCHMARK.md`、`bench/results/final.jsonl`、`bench/tasks.json`、`bench/setup.sh`、`bench/run_all.sh`、`bench/ctx.sh`、`bench/run.py`、`bench/mcp_list.py`
- 技能本体（仓库内）：`leanrea/SKILL.md`（8,374 B）
- 替代对象：[REA](rea-用Agent逆向软件行为与原生二进制.md)（<https://github.com/morluto/rea>）
- 安装 CLI：<https://skills.sh>
- 元数据与徽章：ungh（<https://ungh.cc/repos/aicodeking/leanrea>）与 shields.io，核验于 2026-11-27

以上信息核验于 2026-11-27（仅阅读仓库 `main` 分支 `README.md`（113 行）、`LICENSE`、文件清单（12 项）与 ungh / shields 元数据；未 clone、未安装该技能、未跑 `npx skills add`、未复现基准、未运行 `bench/` 中任何脚本）。**基准数字均为作者自述，本笔记未独立验证。**
