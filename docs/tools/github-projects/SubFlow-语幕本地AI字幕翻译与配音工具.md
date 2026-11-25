# SubFlow：语幕，本地 AI 字幕翻译与配音工具

> 记录这个"**本地做语音识别、字幕翻译、视频烧录与多语种配音**"的桌面/CLI 工具（SubFlow 语幕）；也记下三个使用前要点：**MIT 授权**、**翻译需自备 API 令牌（要联网）**、以及它**体量很小（61★）、Mac 包未做 Apple 公证**。

- 状态：草稿
- 最近核验：2026-11-24（阅读 `main` 分支 `README.md` 与文件清单（606 项）、根 `LICENSE`（MIT）与 `LICENSE-fonts.txt` 文件名、ungh.cc / shields.io 元数据、Release 列表；**未下载分卷、未安装、未运行、未处理任何视频**）
- 适用范围：**Windows 10/11 x64 / Apple M 系列 macOS 14+ / Intel Mac macOS 15+ / Linux·NAS·Docker**（README 自述）；源码运行需 **Python 3.11+ 与支持字幕滤镜的 FFmpeg**

## 核心结论

**项目自述（事实）**：描述为 `SubFlow 语幕 — 新一代 AI 视频语音识别、AI 配音、自动翻译、字幕生成工具`；README 一句话——**采用本地语音识别、字幕翻译、视频烧录与多语种配音**，支持 Windows、M 系列 / Intel Mac 以及 Docker 等多端。当前自述版本 **1.3.60**。

**五个最该记住的点：**

1. **本地为主的处理链**：**识别与内置配音在本机执行**；完整客户端**内置三种配音模式的模型，以及 Whisper、WhisperX、Qwen、GPT-SoVITS 四套 Python 运行环境**（用户无需自行装 Python / PyTorch / CUDA Toolkit；**NVIDIA GPU 仍需系统显卡驱动**）。
2. **字幕 + 配音能力**：**23 个可选音色**（9 官方预设 + 14 设计音色，标明男声/女声），覆盖简中、繁中、英、日、西、俄、法、德；三种配音模式（Qwen 标准音色无需参考录音；Qwen 原声克隆与 GPT-SoVITS 可用参考人声）；字幕每种语言最多一行、长句按词语边界分页。
3. **"中文→中文字幕"的特殊处理**：**中文源视频 → 简体/繁体中文目标时保留原声、不合成配音**（简繁只改字幕文字）；但**中英/英中双语字幕仍需翻译英文行，因此仍需 API 令牌**。
4. **多端分发**：分**完整桌面客户端**（Windows / macOS，Release 分卷 `.7z.*` + `SHA256SUMS`）与 **Docker 镜像**（`crazymsn/subflow:latest`，提供 CLI）；另有源码运行路径（`pip install -e ".[gui,dev]"` 后 `subflow gui`）。
5. **可恢复的工作流**：翻译中途失败或缺句时，**修正令牌/网络/模型后可点"继续"，在缓存有效时从翻译阶段恢复**；配音显示片段数、当前步骤与计时，支持暂停/继续/停止。

**我的判断（未经实测）**：这是"**把语音识别→翻译→配音→烧录串成一条本地流水线**"的实用工具，**"完整客户端内置模型与运行环境、Docker 提供 CLI"**降低了环境配置门槛，方向清楚。但要留意：**体量很小——仅 61★、2 贡献者**，且 `pushedAt` 为 2026-09-07（比 `updatedAt` 2026-11-03 早，**近月无代码推送**，维护节奏偏缓）；**Mac 包未做 Apple 开发者公证**（README 自述）；**翻译 API 与视频链接下载需联网、需自备令牌**；下载采用**多分卷 7z**（需下全同平台全部分卷并校验 `SHA256SUMS`，且下载包与解压目录会同时占空间）。**声纹克隆涉及参考音频**，请确保已获得相应授权。所有功能与描述**均照录 README，我未下载、未安装、未运行**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [crazymsn/SubFlow](https://github.com/crazymsn/SubFlow) |
| 描述 | `SubFlow 语幕 — 新一代 AI 视频语音识别、AI 配音、自动翻译、字幕生成工具` |
| 下载 / 镜像 | GitHub Release（多分卷 + `SHA256SUMS`）；Docker Hub `crazymsn/subflow`（README 自述） |
| 许可证 | **MIT**（根 `LICENSE`，1,066 字节；另有 `LICENSE-fonts.txt`（字体许可）） |
| 主语言 | **Python 98.3%**（shields.io `languages/top`，2026-11-24）；文件构成 606 项中 `.py` 402、`.md` 56、`.json` 27、`.png` 15、`.txt` 14、`.wav` 14 |
| 技术栈 | **Python 3.11+**（GUI + CLI）；模型 **Whisper / WhisperX / Qwen / GPT-SoVITS**；**FFmpeg**（需支持字幕滤镜）；分发含 **Docker**（docker-compose）与桌面打包（PyInstaller/7z 分卷） |
| 关注度 | **61 Star / 5 Fork / 0 关注**（ungh.cc，2026-11-24）；shields 报 61 Star / 5 Fork |
| 开放 Issue / 贡献者 | **0 开放 Issue**、**2 贡献者**（shields.io，2026-11-24） |
| 维护状态 | **2026-09-04 创建**；`pushedAt` 2026-09-07、`updatedAt` 2026-11-24（ungh）；`last-commit` 徽章 "september" |
| 默认分支 | `main` |
| 发行版 | **2 Release**（`mac-v1.3.60` 2026-09-07、`v1.3.60` 2026-09-06；README 亦标 1.3.60） |
| 体积 | **606 文件**（ungh 文件清单，属下界）。顶层含 `README.md` / `LICENSE` / `LICENSE-fonts.txt` / `NOTICE` / `pyproject.toml` / `Dockerfile` / `docker-compose.yml` / `docker-compose.build.yml` / `CHANGELOG.md` / `CONTRIBUTING.md` / `.env.example` |

## 使用前需要注意

- **⚠️ 体量小、维护偏缓**：**61★ / 2 贡献者 / 0 开放 Issue**；`pushedAt` 2026-09-07，**近月无代码推送**（`updatedAt` 2026-11-24 可能来自仓库元数据/其他更新），**长期维护无承诺**。
- **⚠️ macOS 包未做 Apple 公证**：README 自述"Mac 包**未做 Apple 开发者公证**，安装说明见桌面指南"——安装前请自行确认来源与完整性。
- **⚠️ 翻译与链接下载需联网 + 自备令牌**："**翻译 API 和视频链接下载仍需联网**"、需填写自己的 **API 令牌**；**“本地”并不等于“全程离线”**，涉密素材需评估内容外发。
- **⚠️ 下载为多分卷 7z + 哈希校验**：需**从 Release 下载同平台全部分卷及 `SHA256SUMS`**，校验后从 `.7z.001` 解压；**不要单独打开后续分卷**；**下载包与解压目录会同时占空间**，还需为识别模型、原片、输出与工作文件预留空间。
- **⚠️ 资源占用与设备差异**：**完整客户端**内含多套模型与运行环境（**包体较大**）；**CPU / 8 GB 内存设备建议先用短片与 Whisper tiny / base** 逐项确认速度与内存；Linux/Mac Docker **不支持 MPS**。
- **⚠️ 声纹/原声克隆需授权**：Qwen 原声克隆与 GPT-SoVITS 需**清晰的参考人声**；README 提示"不要提交 API 令牌或私人媒体"，**克隆他人声音请确保获得授权**。
- **⚠️ 平台验收存在缺口**：README 自述 **Windows 已完成本地自检与真实 CUDA 验证**，但"**CI 上的 CPU 合成通过不能替代真实 Apple GPU 验收**”，M1 实机完整视频与听感仍需按 Mac 实机手册测试。

## 什么时候会再看

- 需要给视频**做本地语音识别 + 字幕翻译 + 多语种配音 + 烧录**一条龙处理时
- 想参考"**完整客户端内置模型运行环境 + Docker 提供 CLI**"这种"降低配置门槛"的分发方式时
- 想对照其他"**视频/字幕/配音处理**"类项目时（见"相关笔记"）

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [wechat-local-viewer](wechat-local-viewer-本地查看微信聊天记录的工具.md)：两者都是**本地优先的 Python 桌面工具**（一个处理音视频字幕/配音，一个处理聊天数据），可对照各自"本地运行 + 可选联网"的边界设定。
- [light-c](light-c-Windows磁盘清理与系统瘦身工具.md)：两者都是**本地优先的桌面工具**（一个是音视频处理，一个是 Windows 系统清理），可对照各自对"本机资源/隐私"的处理方式。
- [jzsub](jzsub-一条视频链接交付最高画质与双语字幕MP4的Codex技能.md)：那是**面向编码 Agent 的"视频+双语字幕 MP4"技能**，本篇是**带 GUI/Docker 的字幕配音本地工具**，可对照"**Agent 技能**"与"**桌面/CLI 工具**"两条落地路径。
- [videdown](videdown-开源视频下载工具.md)：同为**视频处理相关工具**（那是下载），可与本篇的"字幕/配音处理"环节互补。

## 参考来源

- GitHub 仓库：<https://github.com/crazymsn/SubFlow>
- 使用文档（README 自述）：<https://github.com/crazymsn/SubFlow/blob/main/docs/README.md>
- Docker 镜像（README 自述）：<https://hub.docker.com/r/crazymsn/subflow>
- 元数据来源：ungh.cc（`repos` / `releases` / `files`）与 shields.io 徽章，均于 2026-11-24 核验
