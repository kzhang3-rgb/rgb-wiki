# shiyu：离线本地的 AI 字幕助手

> 记录它用 **Tauri + Vue 3 + SenseVoice-Small** 把"语音识别 → 字幕"做成本地离线桌面应用的做法；也记下三个使用前要点：**MIT 许可**、**模型需首次联网下载（约 230 MB）且 README 口径前后不一致**、以及它是**单人维护的早期项目（3 个 Release）**。

- 状态：草稿
- 最近核验：2026-11-24（阅读 `main` 分支 `README.md`、根 `LICENSE`（MIT 全文 1,068 字节）、文件清单（92 项）与顶层文档、ungh.cc / shields.io 元数据、Release 列表；**未 clone、未安装、未下载模型、未运行、未转写任何音视频**）
- 适用范围：**桌面端 Windows（`.exe`）/ macOS（`.dmg`）**（README 自述 CI 产出）；开发态需 **Node.js ≥ 18 + Rust（stable）+ Python 3.10.x**

## 核心结论

**项目自述（事实）**：描述为 `时语 Shiyu Subtitle - 基于 Tauri + Vue 3 + SenseVoice-Small 的极速、轻量级 100% 离线本地 AI 字幕助手。支持高精度断句与 -150ms 智能时值对齐。` 一句话——**面向创作者 / 开发者的本地离线 AI 字幕生成与编辑桌面应用**。

**四个最该记住的点：**

1. **100% 本地离线**：README 强调无云端 API Key、无需联网，音频 / 视频 / 转写文本**不离开本机**；语音识别用 **SenseVoice-Small**（经优化 ONNX Runtime），宣称"1 小时音频转写 < 1 分钟"。
2. **两条"对齐"处理是它的特色**：**Smart Speech Segmentation**（面向双语的分句算法，做自然换行）与 **Temporal Offset Compensation**（集成 **-150ms** 时值补偿，修正 SenseVoice CTC 峰值延迟）。
3. **架构是"Web 前端 + 本地后端进程 + Rust 壳"**：前端 **Vue 3 / Vite / Naive UI**；**Tauri（Rust）**负责窗口与后端进程的静默拉起 / 终止；后端 **FastAPI + Uvicorn** 打包为 **PyInstaller onefile** 可执行文件（无需预装 Python、无终端窗口）。
4. **模型路径与体积**：模型存放于 `~/.shiyu/models/sensevoice-small/`（顶层另有 `models/` 目录）。

**我的判断（未经实测）**：这是一条"**用轻量 ASR 模型 + 本地桌面壳做离线字幕**"的清晰路线，把"分句"和"时值对齐"当成一等公民，正好是字幕工具最容易翻车的两点，方向对。但需注意：**它是 `34★ / 3 fork / 1 贡献者 / 0 开放 Issue` 的单人早期项目**，仅有 **3 个 Release（最新 `v1.2.0`）**，长期可用性无承诺；**README 关于模型获取方式前后矛盾**（见下方风险）；授权为 **MIT（宽松）**。所有功能与描述**均照录 README，我未 clone、未安装、未运行**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [JochenYang/shiyu](https://github.com/JochenYang/shiyu) |
| 描述 | `时语 Shiyu Subtitle - 基于 Tauri + Vue 3 + SenseVoice-Small 的极速、轻量级 100% 离线本地 AI 字幕助手。支持高精度断句与 -150ms 智能时值对齐。` |
| 许可证 | **MIT**（根 `LICENSE`，MIT 全文 1,068 字节） |
| 主语言 | **Python 79.5%**（shields.io `languages/top`，2026-11-24）；文件构成 92 项中 `.py` 42、`.png` 17、`.vue` 6、`.json` 5、`.js` 3、`.md` 3、`.rs` 2 |
| 技术栈 | 前端 **Vue 3 + Vite + Naive UI** · 桌面 **Tauri（Rust）** · 后端 **FastAPI + Uvicorn + PyInstaller（onefile）** · 推理 **ONNX Runtime + SenseVoice-Small** |
| 关注度 | **34 Star / 3 Fork / 0 关注**（ungh.cc，2026-11-24）；shields 报 34 Star / 3 Fork |
| 开放 Issue / 贡献者 | **0 开放 Issue**、**1 贡献者**（shields.io，2026-11-24） |
| 维护状态 | **2026-05-19 创建**；`pushedAt` 2026-10-09、`updatedAt` 2026-11-08（ungh）；`last-commit` 徽章 "october" |
| 默认分支 | `main` |
| 发行版 | **3 Release**（未达 ungh 30 条上限，视为完整；最新 **`v1.2.0`**，2026-10-23；`v1.1.0` 2026-05-20、`v1.0.0` 2026-05-19） |
| 体积 | **92 文件**（ungh 文件清单，属下界）。顶层含 `README.md`、`README.zh-CN.md`、`AGENTS.md`、`backend/`、`frontend/`、`models/`、`LICENSE` |

## 使用前需要注意

- **⚠️ README 对"模型获取"的口径前后矛盾**：文档前部 Quick Start 写"模型 **~230 MB 首次启动自动下载**"；而 Packaging 章节又写"模型**不随包分发、也不自动下载**，需在「模型」面板手动选择下载，并按固定 SHA-256 校验"。**到底哪种以发布版本实际行为为准，我未核实**——离线 / 内网环境务必先确认。
- **⚠️ 单人早期项目**：**34★ / 1 贡献者 / 3 Release**，版本与数据格式可能仍会变动，**长期可用性无承诺**；**0 开放 Issue** 也意味着历史问题解决情况无公开记录可查。
- **⚠️ 首次使用可能需要联网下载模型（约 230 MB）**：README 明确"100% 离线"是针对**推断阶段**；**首次获取模型**这一环节在至少一种口径下需要网络，纯离线环境需自行准备金模型文件。
- **⚠️ 仓库含 `AGENTS.md`**：该项目**承认使用 AI 编码工具辅助开发**（`AGENTS.md` 为编码助手的工程约定），阅读源码时需把"AI 生成代码"与"人工设计"分开看。
- **⚠️ 平台仅 Windows | macOS**：README 的 CI 只产出 `.exe` 与 `.dmg`，**未承诺 Linux**；开发态需要同时具备 Node、Rust 与 Python 三套工具链。
- **⚠️ 音视频与转写文本敏感性**：虽然设计为本地处理，但如果你自行为它接入任何外部服务或后续被改动，**内容去向需自行把控**；本笔记只记录结构，不背书其默认行为。

## 什么时候会再看

- 想找一个"**完全离线、无 API Key**"的音视频转字幕桌面工具时
- 想参考"**Tauri 壳 + PyInstaller onefile 本地后端**"的桌面打包方式，或"**分句 / 时值对齐**"这两种字幕后处理的实现思路时
- 想对照其他"字幕 / 转写"类工具时（见"相关笔记"）

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [asmr-dubber](asmr-dubber-音声配音与字幕的本地工具.md)：同为"**本地 AI 音视频处理**"工具——它做"**识别 + 翻译 + 配音 + 字幕**"全流程，本篇只做"**识别 → 字幕**"这一段；可对照两者在"纯离线"与"BYOK 混合"上的取舍。
- [1zimu](1zimu-一字幕浏览器扩展.md)：那是**浏览器扩展里的字幕工具**，本篇是**本地桌面应用**——可对照"**网页内**"与"**本地文件**"两条字幕落地路径。
- [jzsub](jzsub-一条视频链接交付最高画质与双语字幕MP4的Codex技能.md)：那是**面向 Coding Agent 的"链接 → 双语字幕 MP4"技能**，侧重自动化交付；本篇侧重**本地交互式编辑**。
- **同为"本地优先地处理语音"，产物不同**：[Talvio：本地优先的语音助手与听写桌面应用](Talvio-本地优先的语音助手与听写桌面应用.md)——那是把语音转成"打字 / 回答 / 会议纪要"的桌面听写与语音助手；本篇把语音转成**字幕**（识别 → 字幕）。可对照"语音 → 文字 / 指令"与"语音 → 字幕"两种落地。

## 参考来源

- GitHub 仓库：<https://github.com/JochenYang/shiyu>
- README：<https://github.com/JochenYang/shiyu/blob/main/README.md>
- 最新 Release：<https://github.com/JochenYang/shiyu/releases/tag/v1.2.0>
- 元数据来源：ungh.cc（`repos` / `releases` / `files`）与 shields.io 徽章，均于 2026-11-24 核验
