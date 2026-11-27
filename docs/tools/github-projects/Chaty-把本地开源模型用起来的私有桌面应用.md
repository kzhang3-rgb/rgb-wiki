# Chaty：把本地开源模型用起来的私有桌面应用

> 记录这个"本地优先、无账号 / 无云 / 无遥测"的桌面应用：把本地开源模型同时用于**聊天、编码 Agent、文生图、文生音乐、文档问答与语音**，本地推理走 **GGUF（llama.cpp）**，Apple 硅另有 **MLX** 路径。第一句先记三件事：**它的卖点是"私有的本地模型工作台"（不注册、不上传、无遥测）**；**模型、算力与磁盘都由你自己准备**；**它是 2026-06 才创建的新项目（58★、5 贡献者）**。

- 状态：草稿
- 最近核验：2026-11-24（阅读 `main` 分支 `README.md`、`README.zh-CN.md`、`LICENSE`（1,069 字节）、文件清单（615 项）、ungh.cc / shields.io 元数据与 Release 列表；**未 clone、未安装、未运行、未下载任何模型**）
- 适用范围：桌面端 **macOS / Windows / Linux**（README 提到 macOS 上其 shell 运行在系统沙箱内）；本地模型以 **GGUF（llama.cpp）** 为主，Apple 硅另有 **MLX**（README 提到 `mxfp8` 量化）

## 核心结论

**项目自述（事实）**：描述为 `The models on your disk, put to work. A private desktop app for open models — chat, a coding agent built for small models, text-to-image, text-to-music, answers from your own documents, and voice. GGUF on llama.cpp, MLX on Apple Silicon. macOS, Windows, Linux. No account, no cloud, no telemetry.` 一句话——**把"你硬盘上的开源模型"用一个私有桌面应用跑起来**，同时覆盖聊天、编码 Agent、文生图、文生音乐、文档问答与语音六类用途。

**四个最该记住的点：**

1. **它的差异化是"多合一 + 本地私密"。** 一个应用里同时有 **Chat / Code / Image / Music / 文档问答 / Voice** 几个面板，模型全部**本地运行**（GGUF / llama.cpp 或 MLX），**README 明确"无账号、无云、无遥测"**。
2. **编码 Agent 是"专为小模型设计"的。** README 说这个 coding agent 面向**你能真正本地跑起来的模型**：能读、搜、改、跑命令，工具调用折叠成一行、可展开看每一步与每个 diff，回合结束给一张"改了哪些文件"的卡片且**每项可撤销**；有**实时任务计划**与**五种权限模式**（默认放行常规操作，删除/推送/发布等"难以撤销"的操作要你确认）。
3. **它给了一份自评基准（并附了限定条件）。** README 列出在 **SWE-bench Verified 的"45 题 macOS 实测子集"**上、同一本地模型（Qwen3.5-35B-A3B，MoE 约 3B 激活，MLX `mxfp8`，关思考）的对比：**Chaty agent（v1.9，16K 上下文）15/45（33%）**，对比 qwen-code 0.20（12/45）、pi 0.81（10/45）、opencode 1.18（7/45）、裸 bash agent（6/45）。**README 自己声明这是 macOS harness 上的子集、"不能与排行榜数字直接比较"**，方法与 caveats 在 `docs/BENCHMARKS.md`。
4. **它是新项目、单人色彩浓。** **2026-06-04 创建**，4 个月左右就迭代到 `v2.4.3`，但 **58★、10 Fork、5 贡献者、1 开放 Issue**——热度与"迭代速度"不匹配，需自己判断稳定性。

**我的判断（未经实测）**：定位清晰——**"本地、私密、多合一"的模型工作台**，把"聊天 + 编码 + 生成 + 文档 + 语音"收在一个壳里，最像它的是**桌面多模型工作台**那一类（见"相关笔记"）。真正的门槛与取舍都在**本地侧**：得自己下模型、备算力、管磁盘（文生图/文生音乐尤其吃显存与时间——README 截图里一张 1024² 图就要数分钟）。所有功能与基准数字**均照录 README，我未 clone、未安装、未运行**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [Fangyuan025/Chaty](https://github.com/Fangyuan025/Chaty) |
| 描述 | `The models on your disk, put to work. A private desktop app for open models … No account, no cloud, no telemetry.` |
| 许可证 | **MIT**（根 `LICENSE`，1,069 字节，`Copyright (c) 2026 Fangyuan Lin`） |
| 主语言 | **TypeScript 44.9%**（shields.io `languages/top`，2026-11-24） |
| 技术栈 | 前端 **Vite + TypeScript**（`vite.config.ts`、`tsconfig`）；本地推理 **GGUF / llama.cpp** 与 **MLX**（Apple 硅） |
| 关注度 | **58 Star / 10 Fork / 0 关注**（ungh.cc，2026-11-24）；shields 同为 58 / 10 |
| 开放 Issue / 贡献者 | **1 开放 Issue**、**5 贡献者**（shields.io，2026-11-24） |
| 维护状态 | **2026-06-04 创建**；`pushedAt` 2026-11-22、`updatedAt` 2026-11-14（ungh）；`last-commit` 徽章 "last saturday"；**活跃但很年轻** |
| 默认分支 | `main` |
| 发行版 | **≥30 Release**（达 ungh 30 条上限，按下界看待；更新密集，最新 `v2.4.3` 2026-11-16；前序 `v2.4.2` 2026-11-14、`v2.4.1` 2026-11-13、`v2.4.0` 2026-11-05 …） |
| 体积 | **615 文件**（ungh 文件清单，属下界） |
| 仓库根目录要点 | `README.md`（19 KB）/ `README.zh-CN.md` / `README.pt-BR.md`、`LICENSE`、`BUILD.md`(12 KB)、`CHANGELOG.md`(312 KB)、`package.json`、`package-lock.json`、`vite.config.ts`、`index.html`、`dev.ps1`、`icon.png`；另有 `docs/`（含 `BENCHMARKS.md`、`screenshots/`） |

## 主要功能（据 README）

- **Chat**：本地模型的对话界面。
- **Code**：面向小模型的编码 Agent（读 / 搜 / 改 / 跑命令；工具调用可展开看步骤与 diff；回合末列改动文件、可撤销；实时任务计划 + 五种权限模式；文件访问限定在工作区，macOS 上 shell 走系统沙箱）。
- **Image**：接入文生图模型后整个应用变成图像工作室（会话式、实时预览、按模型填推荐参数）。
- **Music**：文生音乐。
- **文档问答**：从你自己的文档得到答案。
- **Voice**：语音。
- 其他：项目记忆存**纯 Markdown**、可检索历史会话、可 `@` 引用某次会话；可加 **MCP 服务器 / Markdown 写的 skill / 可驱动的浏览器**；"Nothing done on red"——回合结束在"验证门"前，改动需先通过验证。

## 使用前需要注意

- **⚠️ "本地"意味着资源与模型都要你自己准备。** 这是它的卖点，也是它的门槛：**模型文件、算力（尤其文生图 / 文生音乐）、磁盘空间**都由你负责；README 里的图像示例显示单张 1024² 图可能耗时数分钟（取决于模型与硬件）。
- **⚠️ 项目很年轻（2026-06 创建）、体量小。** 58★ / 5 贡献者 / 1 开放 Issue，但 4 个月迭代到 `v2.4.x`——**迭代快**不等于**稳定**，数据格式与行为仍可能变动，长期可用性无承诺。
- **⚠️ 自评基准有条件，别当结论用。** SWE-bench 那组数字是**"45 题 macOS 实测子集"**，README 已声明"**不能与排行榜直接比较**"；且为**项目自评**，我未复现。
- **⚠️ 编码 Agent 会真实改你的文件 / 跑命令。** README 说默认放行常规操作、只有"难以撤销"的操作才等待确认；文件访问限定在工作区、macOS 上 shell 走系统沙箱——**跨平台下的隔离强度是否一致，README 未逐平台说明，需自行验证**；重要目录请先备份、并按需收紧权限模式。
- **⚠️ 下载渠道与安装包签名 / 公证我未核验。** 发行走 GitHub Release（另有 `runtimes` 一类非版本化条目）；macOS / Windows 上的签名与公证情况请自行确认来源与完整性。
- **⚠️ 本笔记只读 README / LICENSE / 元数据，未 clone、未安装、未运行、未下载任何模型**；Star / Fork / Issue / 贡献者等数字为 2026-11-24 快照。

## 什么时候会再看

- 想找**"本地优先、无需注册"的桌面模型工作台**，且希望聊天 / 编码 / 生成 / 文档 / 语音尽量收在一个应用里时；
- 想参考"**面向小模型的编码 Agent**"如何做权限模式、可撤销改动与"验证门"时；
- 想对照同类桌面多模型客户端（见"相关笔记"）在"本地化程度"与"功能覆盖面"上的差异时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [cherry-studio](cherry-studio-多模型Agent与知识库的桌面工作台.md)：同为**桌面端多模型工作台**（多模型 + Agent + 知识库）；本篇更强调**"本地开源模型全本地跑"与多合一（含文生图 / 文生音乐 / 语音）**，可对照两者在"云 / 本地"与"覆盖面"上的取舍。
- [chatbox](chatbox-桌面AI客户端社区版.md)：同为**桌面 AI 客户端**；本篇在"本地推理 + 多模态生成"上更重，chatbox 更偏通用对话客户端。
- [voicebox](voicebox-本地优先的开源AI语音工作室.md)：本篇的 **Voice** 面板与它同属"本地语音"方向；需要专门的语音工作室时看它。
- [TooDesktop](TooDesktop-Windows动态壁纸与桌面角色的本地AI桌面.md)：同为**把本地开源模型用起来的 Windows 桌面应用**——本篇偏多模态工作台（对话 / 文生图 / 语音），那是动态壁纸 + 桌面角色 + 本地 AI 创作与聊天陪伴；可对照"工具型工作台"与"拟人化桌面陪伴"两种本地 AI 桌面形态。

- **同为"在本地把开源模型用起来的桌面应用"**：[hob：在自己电脑上本地跑开源模型的桌面 AI 助手](hob-在自己电脑上本地跑开源模型的桌面AI助手.md)——那是**本地跑 Gemma / gpt-oss、免账号可离线**的桌面助手（MIT，Windows / macOS / Linux）；本篇是**用本机 GGUF（llama.cpp）/ MLX 模型**的私有桌面应用。可对照两者在"本地模型来源与运行方式"上的取舍。

## 参考来源

- 项目仓库与 README：https://github.com/Fangyuan025/Chaty ；README 原始文件：https://raw.githubusercontent.com/Fangyuan025/Chaty/main/README.md
- 中文 README：https://raw.githubusercontent.com/Fangyuan025/Chaty/main/README.zh-CN.md
- 许可证（MIT，Copyright (c) 2026 Fangyuan Lin）：https://raw.githubusercontent.com/Fangyuan025/Chaty/main/LICENSE
- 构建说明（`BUILD.md`）与自评基准（`docs/BENCHMARKS.md`）：见仓库文件清单
- 元数据 / Release / 文件清单（ungh.cc 镜像）：https://ungh.cc/repos/Fangyuan025/Chaty 、https://ungh.cc/repos/Fangyuan025/Chaty/releases 、https://ungh.cc/repos/Fangyuan025/Chaty/files/main
- 徽章（许可 / Star / Fork / Issue / 贡献者 / 主语言 / 创建时间）：https://img.shields.io/github/license/Fangyuan025/Chaty.json 等

以上信息核验于 2026-11-24。未 clone / 未安装 / 未运行 / 未下载任何模型。
