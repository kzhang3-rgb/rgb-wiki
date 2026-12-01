# Weix：让 AI 接入微信回复流程的本地自动化机器人

> 想了解"**把本机微信的收 / 发消息接给大模型自动回复**"这类工具**是怎么搭起来的**、以及它天然带着哪些合规与安全风险时，看这篇。**属敏感类别（账号自动化 + 本地数据 / 进程内存读取 + 反检测 + 冒充本人）**，本站只记元数据与结构，不写安装 / 使用步骤、不作背书。

- 状态：草稿
- 最近核验：2026-11-30（阅读 `master` 分支 `README.md`（249 行）、`DISCLAIMER.md`、文件清单（149 项）、Release 列表与 ungh / shields 元数据；**未 clone、未安装、未编译、未运行、未在任何真实账号 / 设备上验证**）
- 适用范围：**Windows / macOS 桌面微信**的自动化收发（**非**公众号 / 企业微信官方 API 路线）；README 声明仅限**非商业**个人学习与研究

## 核心结论

**事实：** Weix 是一个**本地运行**的微信自动回复机器人（`zqaini002/weix`，中文名"Weix"，README 副标题"**让 AI 接入你的微信回复流程**"）。它把一条链路拼成闭环（README「核心原理」原文）：

- **收消息**：**直接读取微信本地 SQLite 数据库**（README 自称"纯文件 I/O，微信进程无感知"）——微信本地库是 **SQLCipher 加密**的，因此它需要先**恢复数据库密钥**（Windows 用 Win32 `ReadProcessMemory`，macOS 用 Mach `mach_vm_read_overwrite` **读取微信进程内存**取得密钥；README 称 Windows 微信 4.1.15.13 走 `Config.Cipher` 内存缓存、逐库恢复并做 SQLCipher 页校验）。
- **AI 回复**：**LangChain / LangGraph** 编排大模型（DeepSeek / OpenAI / 硅基流动等），支持多轮记忆、工具调用、意图识别、人设 Prompt。
- **发消息**：**GUI 模拟操作**（Windows `pyautogui` 点击 + 右键粘贴；macOS `AppleScript` 键盘输入），README 自称"不注入、不 Hook"。

**判断：** 这是把**本地数据读取（含进程内存取密钥）+ 大模型 + 桌面 GUI 自动化**三件事，打包成一个"开箱即用"产品的工具。它的**成熟度描述得相当具体**（作者给出本机实测：Windows 微信 4.1.15.13 已跑通密钥恢复 / 数据库监听 / 视觉定位 / 发送回读；两个私聊交替三轮 6 条消息回读正确；后端测试 220 通过 / 4 跳过；macOS 待实机验收），但**这些均为作者自述，未经我方独立验证**。

**判断：** 从文件结构看，它的能力面**远不止"自动回复"**——`core/anti_detect.py`（反检测）、`ai/style_distiller.py`（风格蒸馏 / "本人 Skill"：分析你的历史聊天记录、学习你的语气"**以假乱真**"地替你回复）、`workflow/order_intake.py` + `workflow/forward_engine.py`（点单 / 转发到群）等模块，说明它被做成了一个**面向"代聊 / 点单派单 / 群转发"场景的运营系统**。这也正是它**合规与伦理风险最高**的部分。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [zqaini002/weix](https://github.com/zqaini002/weix) |
| 描述定位 | "微信自动回复机器人接入大模型，让 AI 替你自动回微信……可根据自己的所有聊天历史创建出本人的 Skills" |
| 许可证 | **未提供标准开源许可证**（根目录无 `LICENSE`，shields 显示 `not specified`）；`README` / `DISCLAIMER.md`（更新日期 2026-10-09）声明**仅限非商业**个人学习 / 研究 / 娱乐，**禁止商业使用**；`third_party/wechatauto-replica/` 另带第三方 `LICENSE` 与 `NOTICE` |
| 主语言 | Python（shields `languages/top` ≈ 88.4%）；技术栈 FastAPI + SQLAlchemy(async) + aiosqlite、LangChain 0.3+ / LangGraph、Vue 3 + Element Plus + ECharts、APScheduler、pycryptodome（SQLCipher 4） |
| 关注度 | ungh **51 Star / 27 Fork / 1 关注（`watchers`）** vs shields **61 Star / 29 Fork**、**2 open Issue**、**1 贡献者** |
| 维护状态 | **2026-05-21 创建**；`pushedAt` **2026-10-22**、`updatedAt` 2026-11-11 |
| 默认分支 | **`master`** |
| 发行版 | **1 Release**：tag `nightly`（"Weix · 最新测试版"）；README 描述 `master` 构建成功会自动更新该测试版 |
| 文件数 | **149**（`backend/` 后端、`frontend/` Vue3 前端、`config/`、`scripts/`、`third_party/`） |
| 平台 | Windows（PC 微信 4.1.15.13 已自述验证）/ macOS（代码同步、界面待实机验收）；两者均**需管理员权限**，macOS 另需"辅助功能 / 屏幕录制"权限 |

（Star / Fork 等为易变信息，取 2026-11-30 快照；ungh 与 shields 计数略有差异，两源并列。）

## 功能与形态

均来自 README「功能」与「系统架构」章节：

- **全 AI 自动回复**：接 DeepSeek / OpenAI / 硅基流动等；多轮记忆（自述长期记忆支持 90 天回溯）、工具调用（天气 / 地图 / 搜索 / 计算）、意图识别、人设 System Prompt。
- **本人 Skill**：AI 分析你的历史聊天记录，自动生成"你的语气人设 / 自我记忆 / 私聊与群聊 Prompt"，README 明述目标是"**以假乱真**地替你回复"。
- **增强功能**：关键词 / 正则规则兜底、工作流引擎（示例为"陪玩点单"：填单 → 确认 → 转发接单群 → 分配）、消息模板（文本 / 卡片 / 表单 / 列表）、转发规则、统计分析（发言排行 / 热力图 / TF-IDF / AI 摘要）、定时任务、防封号策略。
- **管理后台**：Vue3 Web 后台，含仪表盘 / 统计报告 / 消息日志 / 聊天配置 / 自动回复规则 / 消息模板 / 工作流配置 / 转发规则 / AI 配置 / 本人 Skill / 定时任务 / 系统配置。
- **工程形态**：`backend/app/` 分层为 `core/`（平台自适应：密钥提取 / DB 读取 / 消息发送 / 监听 / 防检测）、`ai/`、`workflow/`、`api/`、`services/`、`models/`、`utils/`；`frontend/` 为 Vue3 SPA；`third_party/wechatauto-replica/` 为 vendored 第三方代码。

## 使用前需要注意

- **⚠️ 属"账号自动化 + 非官方接入"敏感类别，本站只记元数据与结构、不写安装 / 使用步骤、不作背书。** 它不代表腾讯 / 微信官方，README 与 `DISCLAIMER.md` 均明示第三方自动化**可能违反平台协议**，且**不承诺"不封号 / 零风险 / 规避检测"**。
- **⚠️ 采用"读进程内存取数据库密钥"的机制。** 数据库是 SQLCipher 加密的，工具靠 `ReadProcessMemory`（Windows）/ `mach_vm_read_overwrite`（macOS）从微信进程内存里恢复密钥，再做本地页校验。这类**内存读取 / 密钥提取**行为本身即高敏感，且需**管理员权限**；密钥与缓存（如 `data/all_keys.json`）落在本机。
- **⚠️ 带"反检测 / 防封号"设计。** 配置里有 `anti_detect`（发送间隔 / 频率 / 熔断），README 单列「防封号策略」（频率控制、行为随机化、熔断）。**这类"规避平台检测"的取向本身有合规与账号风险**，作者亦声明不构成合规保证。
- **⚠️ "本人 Skill / 以假乱真"涉冒充与隐私。** 目标是**用你的语气冒充你**自动回复他人；同时会把**你的历史聊天记录、联系人、截图**交给第三方大模型服务处理。涉及**他人隐私与个人信息**，须自行确认授权与合法性。
- **⚠️ 无标准开源许可证。** 根目录无 `LICENSE`，仅 `DISCLAIMER.md` 声明"**仅限非商业**、禁止商用"。**默认保留全部权利**，"非商业"亦非免责；另含 vendored 第三方代码（`third_party/wechatauto-replica/`），其许可与版权归各自所有。
- **⚠️ 仓库内含"会真的发消息"的实机测试脚本。** 带 `backend/live_reply_probe_windows.py` 等（README 提示需先取得测试对象授权）；README 亦提醒若密钥 / 凭据曾泄露，**仅删文件或加 `.gitignore` 不能清除 Git 历史**。
- **⚠️ 单人项目、关注度低、跨平台未验收。** 仅 **1 贡献者**、`pushedAt` 停在 2026-10-22；README 自述"macOS 界面流程待实机验证"，**长期维护与 Mac 侧成熟度无独立证据**。
- **⚠️ 未 clone、未安装、未编译、未运行、未复现。** README 所述能力与实测数字（密钥恢复 / 220 项测试 / 双私聊回读）**均为作者自述**，本笔记**不验证其真实性**。

## 什么时候会再看

- 想研究"**把本机 IM 的收 / 发接给 Agent 自动回复**"这类系统的**分层结构**（数据层读库 → AI 编排 → GUI 回写 → 管理后台）时。
- 想对比"**读内存取密钥**"与"**官方 API / 协议库**"两条接微信路线的风险面时。
- 想评估"**会冒充本人说话 + 自带反检测**"这类工具在合规 / 隐私 / 平台规则上的边界时（仅作风险样本，不作为可用推荐）。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同为"把微信交给 Agent 操作"，形态相反**：[wechat-use：把 Linux 微信打包成给 Agent 用的 MCP 容器](wechat-use-把Linux微信打包成给Agent用的MCP容器.md)——那篇把**真实 Linux 微信桌面封进容器 + 带 token 的 MCP 端点**、Agent 与人类共用同一会话；本篇是**本地运行的全栈"微信运营机器人"**（读本机数据库 + 大模型 + GUI 自动化 + Web 管理后台）。可对照两条把 Agent 接进微信的边界。
- **同为"微信 AI"，架构取向不同**：[WeClaws：多用户微信 AI 智能体控制台](weclaws-多用户微信AI智能体控制台.md)——那篇是**自托管服务端 + 多用户控制台**、默认按用户开远程沙盒；本篇是**单机本地机器人**、直接读本人数据库并冒充本人回复。可对照"**多用户托管平台**"与"**跑在自己电脑上的个人机器人**"两种隔离与风险模型。
- **同涉"读取微信本地数据"，一个只读、一个读写**：[wechat-local-viewer：本地查看微信聊天记录的工具](wechat-local-viewer-本地查看微信聊天记录的工具.md)——那篇是**只读查看**解密后的本地记录；本篇在**读库之外还要取进程密钥并自动发送**。可对照"**查看数据**"与"**自动化操作 + 冒充本人**"两条截然不同的边界。

## 参考来源

- 项目仓库与 README：https://github.com/zqaini002/weix/blob/master/README.md
- 使用限制与免责声明：https://github.com/zqaini002/weix/blob/master/DISCLAIMER.md
- 仓库元数据（Star / Fork / 创建与推送时间 / 默认分支）：https://ungh.cc/repos/zqaini002/weix
- 文件清单与 Release：https://ungh.cc/repos/zqaini002/weix/files/master · https://ungh.cc/repos/zqaini002/weix/releases
- 徽章兜底：https://img.shields.io/github/stars/zqaini002/weix（相同口径的 `forks` / `issues` / `contributors` / `license` / `languages/top`）

以上信息核验于 2026-11-30。
