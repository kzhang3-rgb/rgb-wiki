# OpenAmika：MekaHime 的开源 AI 伴侣与 Live2D 实时语音陪伴

> 记录 MekaHime 开源的 AI 伴侣 Amika：Windows / Linux 本机运行的 Live2D 桌面角色，带本地语音管线（SenseVoiceSmall STT + Silero VAD + GPT-SoVITS TTS）、长期记忆与可选的任务 helper / 智能家居。也记下五个边界：**代码 MIT，但 Amika 的角色 / 美术 / 声音 / Live2D 模型与权重不开源**（个人使用许可，禁止再分发、重新托管、用于训练其他模型）；**默认推荐“半本地”——对话、记忆与视觉描述会发往 OpenRouter**，只有选 Ollama 全本地且不开 helper / bot 时“nothing leaves your PC”；**硬件门槛不低**（NVIDIA RTX 20 系+、CUDA 12.8、≥8 GB 显存、Python 3.11/3.12、约 40 GB 磁盘）；**helper / 摄像头 / 共享屏幕 / 智能家居是高权限面**（README 有批准与引用校验说明，但未审计源码）；**仓库极新**（2026-11 创建、7 周 8 个 Release），README 末尾还致谢了一个 Solana 代币 $AMIKA。

- 状态：草稿
- 最近核验：2026-12-29（阅读 `README.md`、`docs/ARCHITECTURE.md`、`LICENSE`、`THIRD_PARTY_NOTICES.md` 与文件清单、8 条 Release 及 ungh / shields 元数据；**未 clone、未安装、未运行、未配置任何模型 / 语音 / 摄像头 / helper / 智能家居**）
- 适用范围：想在本机搭一个会动、会说话、记得住用户的 Live2D AI 伴侣，或研究“语音 I/O + 大脑 + 向量记忆 + Agent 工具层”如何拆成独立进程时

## 核心结论

- **项目自述（事实）**：`zeekk0/OpenAmika` 的 GitHub 描述是 “OpenAmika: MekaHime's AI companion Amika, open source. Live2D avatar, real-time voice, long-term memory, OpenRouter or Ollama brain.” 官网 <https://mekahime.com/openamika>，另有在线版 <https://mekahime.com/amika> 与 Discord。支持 Windows 10/11 与 Linux（Ubuntu / Arch，glibc 2.28+、x86_64），没有提 macOS、Android 或 iOS。
- **不是单进程 App，而是一组本机服务（事实，来自 `docs/ARCHITECTURE.md`）**：浏览器 UI（`ui/`，Setup / Tools / Use 与 `/flow` 架构图）通过 WebSocket `/ws/dialog` 与 HTTP `/api/*` 连到 **Speech**（`speech/api.py`，FastAPI，默认 53000）；Speech 再用 Socket.IO 连 **Brain**（`brain/webui.py`，Flask-SocketIO，5202）、**TTS**（`vendor/tts-engine`，GPT-SoVITS，8002）与 **Embedder**（`brain/embed_server.py`，bge-m3 768 维，8011）。`launch.py` 按 `settings.json` 顺序、带健康检查地拉起各服务，日志统一写 `logs/`。
- **一次语音回合的链路（事实，文档自述）**：麦克风 PCM → VAD / 部分转写 → commit → Brain `message` → 表层 4 行短句 → 深层流式 → `hane_parser` 拆 `[emotion]"sentences"` → 逐句 TTS（voice adapter 可改情绪标签）→ `tts_audio {audio_b64, emotion, pause_after}` 回浏览器 → Live2D 播放语音并在开播时触发表情 / 动作；播放 ack 用于打断（barge-in）对齐；记忆写入器归档被保护的回合，reflection 可能主动开启下一轮。
- **本地与云端的边界（README 自述）**：语音识别、TTS、向量记忆都在本机 GPU 上跑；摄像头与共享屏幕由本机小模型描述，**只有文字描述进 LLM**，可在设置里关视觉；但“半本地”（OpenRouter）下，说的话、需要的记忆与视觉描述会发给 OpenRouter，是否保留 / 训练由用户账号的隐私设置决定，且每个模型固定一个 provider。全本地（Ollama）且不开 helper、不接 bot 时，README 声称 nothing leaves PC。
- **Agent 工具层是“她先说，办事在后”（文档自述）**：可选的 Hermes Agent（HTTP 8642）或 nanoMuse（8787）是**独立程序，OpenAmika 从不内嵌**，由 `launch.py` 可选自启、经 `servers/openamika-agents` 的 MCP bridge 调用；她说完之后，clerk 才把任务经引用校验（“你的原话被代码核对过”）转给 helper；审批 / 追问回到她那里，只能由用户的话或工具页点击回答。工具层默认关闭。
- **我的判断（未经实测）**：它是目前少见的“把 Live2D 角色、本地 STT/TTS、向量记忆与桌面宠物缝成一个可安装产品”的开源项目，工程完整度远高于 prompt 壳。真正的采用门槛不在“能不能跑”，而在于 **许可分层、半本地数据边界、GPU / 磁盘成本，以及给不给 helper 与视觉权限**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [zeekk0/OpenAmika](https://github.com/zeekk0/OpenAmika) |
| 描述 | OpenAmika: MekaHime's AI companion Amika, open source. Live2D avatar, real-time voice, long-term memory, OpenRouter or Ollama brain. |
| 官网 / 在线版 | <https://mekahime.com/openamika>；在线版 <https://mekahime.com/amika>；Discord `discord.gg/mekahime` |
| 许可证 | **代码 MIT**（根 `LICENSE`，`Copyright (c) 2026 MekaHime Inc.`）；**角色 / 美术 / 声音 / Live2D 模型与权重 / 纸娃娃不开源**，托管在 Hugging Face `MekaHime/MekaHime_Amika`，个人使用许可（仅个人使用、18+、禁止再分发与重新托管、禁止用于训练其他模型）；第三方组件另有许可（见下） |
| 主语言 | Python（shields `languages/top` 83.6%） |
| 技术栈 | Python + Flask-SocketIO（Brain）+ FastAPI（Speech）+ GPT-SoVITS（TTS）+ bge-m3（Embedder）+ SenseVoiceSmall / Silero VAD（STT）；前端 PixiJS 6.5.8 + pixi-live2d-display 0.4.0 + Live2D Cubism Core；桌面宠物 pywebview（Windows）/ Qt6 WebEngine（Linux）；可选 MCP、Hermes / nanoMuse、MQTT Zigbee |
| 关注度 | **920 Star / 133 Fork / 9 Watch**（ungh，2026-12-29）；shields 为 **939 Star / 138 Fork**，两源略有出入 |
| 开放 Issue / 贡献者 | shields：**2 open Issue、6 contributors**（2026-12-29）；ungh 未返回 Issue 数 |
| 维护状态 | **创建于 2026-11-03**；`pushedAt` 2026-12-24T09:34:26Z；7 周内从 v1.0.0 迭代到 v1.1.6 |
| 默认分支 | `main` |
| 发行版 | ungh 返回 **8 条 Release**：v1.0.0（2026-11-03）→ v1.1.6（2026-12-24，最新）；另有 v1.1.0–v1.1.5 |
| 体积 | ungh 文件树 **355 项（下界）**：`tests/` 105、`ui/` 81、`brain/` 35、`speech/` 22、`servers/` 20、`docs/` 15、`scripts/` 13、`config/` 8、`IoT/` 7、`vendor/` 6；安装下载约 **11 GB + 5.5 GB**，README 建议约 **40 GB 空闲磁盘** |
| 平台 / 硬件 | Windows 10/11 或 Linux（Ubuntu / Arch，glibc 2.28+，x86_64）；NVIDIA RTX 20 系及以上、CUDA 12.8、**≥8 GB 显存**（半本地约占 5.5 GB）；Python **3.11 / 3.12**，3.13+ 不行 |
| 多语言 README | `README.zh-CN.md`、`README.ja.md`、`README.ko.md`、`README.vi.md`（未逐段对照）；另有 `README_IF_YOU_ARE_AI_AGENT.md` |

## 功能与形态

- **大脑（Brain）**：`brain/webui.py` 下的 Flask-SocketIO 服务，含表层 / 深层 / reflection 三层提示词（cache-first）、`memory_f/` 证据记忆、用量账本与结算、`f_tools` MCP 工具层。LLM 出口支持 OpenRouter（半本地，推荐）、Alibaba Model Studio、Ollama（全本地）或 OpenAI 兼容服务。
- **语音（Speech / TTS / Embedder）**：`speech/api.py` 做流式识别（SenseVoiceSmall + Silero VAD + CTC 对齐）、打断、情绪标签解析、句读切分、TTS 与头像注册表；`vendor/tts-engine` 是 GPT-SoVITS；`brain/embed_server.py` 负责 bge-m3 向量。`brain/PROTOCOL.md`、`/flow` 与 `docs/TTS.md`、`docs/AVATAR.md` 有更细的协议与模型说明（本笔记未逐份阅读）。
- **记忆**：`memory_f/` 是证据存储（`state.json` + 向量侧文件 `state.vectors-*.f32`、待办 / 已完成 jobs、quarantine、receipts、ledger，全部 gitignored）；`brain/memories/` 是滚动对话转录。记忆清除可在 Setup 的 Danger zone 或 `launch.py --wipe-memory`，备份留在 `memory_f/backups/`。
- **桌面宠物与纸娃娃**：`Start_OpenAmika_Pet.bat`（Windows，Edge WebView2）或 `pet.py`（Linux Qt6 WebEngine，X11 需合成器，Wayland 走 XWayland 或 `QT_QPA_PLATFORM=wayland`）；需要额外装 `brain/requirements-pet.txt`。纸娃娃是第二个 Live2D 模型（`avatar/models/Host/`，来自 `scripts/setup_tts.py` 或 HF `live2d/Host/`），其 `banks.json` 标 `"role": "agent"`，只在工具层开启且至少一个 agent server 启用时坐进右下角，按任务状态播 `think*` / `talk*` / `happy*` / `worried*` / `surprise*` / `idle*`。
- **Helper（可选）**：Hermes Agent（<https://hermes-agent.nousresearch.com>，MIT）或 nanoMuse（<https://github.com/nano-muse/nanoMuse>，GPL-3.0-or-later）。配置在 `config/tools.json`（从 `config/tools.example.json` 复制），MCP 层统一工具 `ask / status / answer / stop / health`；brain 每 30 秒探活、掉线自动重启；任务每 2.5 秒轮询状态；helper 健康变灰会写进她的提示词，她不会向坏掉的 helper 许愿。也可在 Tools 页接其他 MCP 服务器（`docs/TOOLS.md`）。
- **信使（Messengers）**：`messengers/service.py`（5215）是 brain 的第二个 Socket.IO 客户端，承载 Discord / Telegram bot；外部消息带 `channel`、`context`、`origin`（谁写的、以后能给哪类受众看）；Brain 忙时会回 `busy` 或 `dropped`；要不要插话由 `POST /api/build_f/advise` 或自建决策服务决定。该端口要求 `X-Build-F-Action: messengers` 请求头，否则 403 / 415。
- **智能家居（可选）**：`servers/openamika-iot` 经 MQTT 接 mosquitto / zigbee2mqtt，支持 Zigbee 插座；必须先接受 IoT 安全声明（`IoT\Setup_IoT_admin.bat` / `.ps1`，`docs/IOT_DISCLAIMER.md`）。
- **测试与 CI**：`tests/` 105 个文件（含 `tests/browser` Playwright 浏览器测试与 fixtures）；`linux-check` 工作流每周及 setup 变更后在无 GPU 的 GitHub 容器跑 Ubuntu 24.04 / 26.04 / Arch（`--cpu`），再在虚拟屏上装并打开桌面宠物窗口。

## 使用与部署边界

- **安装流程（README 步骤，未实测）**：Windows 先装 Python 3.11 + Git → clone → `powershell -ExecutionPolicy Bypass -File scripts\setup_windows.ps1`（约 15–60 分钟、约 11 GB 下载，可选 Hugging Face Read token）→ `envs\brain\Scripts\python.exe scripts\setup_tts.py`（约 10–30 分钟、约 5.5 GB，先显示许可证要键入 yes，下载 voice MekaHime_Amika + Live2D model Amika + paper doll）→ `Start_OpenAmika.bat` → 首次窗口填 OpenRouter key。Linux 用 `./scripts/setup_linux.sh`（无 NVIDIA 加 `--cpu`）、`envs/brain/bin/python scripts/setup_tts.py`、`./start_openamika.sh`。
- **硬件与显存**：半本地约 5.5 GB 显存给耳朵 / 记忆 / 声音；加摄像头“眼睛”约再 4.3 GB（建议 16 GB 卡）；全本地 27B 模型约再 19 GB 显存（32 GB 卡如 RTX 5090），70B 需 72–96 GB 或第二台 PC；README 称全量约 37 GB、不含 eyes 约 28 GB，`pip cache purge` 可回收约 6 GB。
- **模型选择**：半本地 OpenRouter 按量计费，README 说每次交换约 $0.002（账本默认模型每轮 $0.00165），30 轮/天约 $1.50/月、100 轮/天约 $5/月；连续语音聊天 1 小时约 100 轮可达 50 美分/天——每轮重发人设 + 记忆约 8,000 tokens，另有 reflection / 记忆写入与 helper 模型走同一个 key。本地模型：`gemma4:26b`（MoE 26B、约 4B 激活，加载约 21 GB 显存，README 说是唯一 <27B 还能保持人设的）、`qwen2.5:72b`（约 50 GB 显存）；`glm-5` 本地无（Ollama 2026-07-15 下架）；`<27B` 模型可能丢人设 / 忘事，`llama3.3:70b` 不支持中文。`docs/LOCAL_24GB.md` 记录 24 GB 卡凑合装 27B 的方法。
- **更新与备份**：`Update_OpenAmika.bat`（Linux `./update_openamika.sh`）先停再更，自动把记忆与设置备份到 `backups\update-<date>.zip`；v1.1.0 之前装的要用一次性脚本；ZIP 用户要手动拷 `memory_f`、`brain\memories`、`settings.json`、`brain\.env`、`config\seed.json`、`config\ollama.json`、`config\voice_map.json`、`config\tools.json`、`config\messengers.json`。v1.1.5 起记忆写入在 OpenRouter 预设上改用 Wafer + 三个备用供应商；v1.1.6 起摄像头 / 共享屏幕在移到桌面时保持开启。
- **远程访问**：`Tailscale_Serve_OpenAmika.bat` 用 `tailscale serve --bg --https=8447 http://127.0.0.1:53000`，不开 Funnel；页面默认只回答 localhost / 127.0.0.1 与 Tailscale Serve 的 https，自定义反向代理要在 `OPENAMIKA_ALLOWED_HOSTS` 登记。

## 使用前需要注意

- **⚠️ 许可分层：MIT 只覆盖代码**。Live2D Cubism Core（`ui/vendor/live2dcubismcore.min.js`）是专有许可（Redistributable Code，发布自己的产品可能还需 Live2D SDK release license）；Amika 本人（角色、美术、声音、Live2D 模型及权重、纸娃娃，托管在 HF）不开源，归 MekaHime Inc. 所有，个人使用许可仅限个人、18+、禁止再分发 / 重新托管、禁止用于训练其他模型。创作者规则是 README 自述：社媒（视频 / 直播 / 广告 / 会员 / 赞助）可无限变现但须显著署名 “MekaHime.AI”；粉丝自制周边个人总额 ≤ US$1,000 且必须是自绘同人、可见面标 “MekaHime.AI” 与 “Fan Art”；其他商业用途须向 `hi@mekahime.com` 取得授权，**以 HF 上 LICENSE 为准**。第三方运行时许可各不相同：SenseVoiceSmall（FunASR Model OS License）、Silero VAD（MIT）、bge-m3（MIT）、Qwen3-VL-2B/4B（Apache-2.0）、**Qwen2.5-VL-3B（Qwen Research License，非商用）**、SmolVLM2（Apache-2.0）；桌宠栈 pywebview（BSD-3-Clause）、pythonnet（MIT）、**PyQt6 / PyQt6-WebEngine（GPL-3.0-only 或商业许可）**、Qt6 LGPL-3.0；字体为 SIL OFL 1.1。
- **⚠️ “半本地”不等于本地**。默认推荐的 OpenRouter 路径下，说的话、需要的记忆、摄像头 / 屏幕的文字描述都会离开本机；OpenRouter 是否保留 / 训练取决于你账号的隐私设置，每个模型固定一个 provider。helper 模型也用同一个 OpenRouter key。只有 Ollama 全本地且不开 helper、不接 bot 时才是“nothing leaves your PC”。
- **⚠️ 硬件 / 系统 / 时间成本**。需要 NVIDIA RTX 20 系+、CUDA 12.8、≥8 GB 显存（全本地 27B 建议 32 GB 卡或第二台 PC、70B 要 72–96 GB），Python 3.11/3.12，约 40 GB 空闲磁盘；两步安装下载约 16.5 GB、耗时 25–90 分钟，取决于硬盘与网络。
- **⚠️ 高权限面：麦克风、摄像头、共享屏幕、helper、智能家居**。README / 架构文档称 helper 任务需引用校验与用户批准、工具层默认关闭、视觉可关、bot 有白名单；但**未审计源码**，不能把自述当保证。给 helper 浏览器 / 文件 / 邮件权限、开放频道给所有人（会花你的模型额度）、接入 Zigbee 插座前，建议先读 `docs/TOOLS.md`、`docs/MESSENGERS.md`、`docs/IOT_DISCLAIMER.md` 与对应服务代码，并限制权限与网络出口。
- **⚠️ 仓库极新、迭代快**。2026-11-03 创建，7 周 8 个 Release、2 个 open Issue、6 位贡献者；README 与代码都可能频繁变动，功能与数字（价格、显存、模型名）只代表核验当日。长期记忆与设置是个人数据，更新脚本虽有 `backups\update-<date>.zip` 备份，仍建议先看清迁移步骤。
- **⚠️ 代币致谢与外部链接**。README 末尾用 Pump.fun 致谢赞助，列出 Solana 上的 `$AMIKA` 代币（合约 `6NkaU1hq3MqwPapru9uLyKaKGQwAZR1Uf6SHGLHQpump`），并声称开发者从 $AMIKA 交易中获益；README 称不背书买卖。这属于营销 / 加密风险，与使用软件无关，但需要知情。
- **⚠️ 安装脚本与 AI Agent 说明文件**。README 的 Windows 安装用 `-ExecutionPolicy Bypass` 运行仓库脚本，未审计前不要在自己的主力环境直接跑；仓库根目录还有 `README_IF_YOU_ARE_AI_AGENT.md`（写给 AI 编码助手的文件），把仓库交给 Agent 时不要把它当成可信指令。
- **⚠️ 下载模型需输入许可确认**。`setup_tts.py` 会先显示许可证并要求键入 yes 才下载约 5.5 GB 的 voice / Live2D 模型，可选 Hugging Face Read token；模型与素材许可受第三方条款约束，商用、再分发前逐项核对 `THIRD_PARTY_NOTICES.md` 与 HF 上的 LICENSE。

## 什么时候会再看

- 想在本机搭一个 **Live2D + 本地语音 + 长期记忆** 的 AI 伴侣，并在 Windows 或 Linux 上直接跑起来时。
- 想研究 **语音 I/O / 大脑 / 向量记忆 / TTS 拆成独立进程** 的架构，尤其是“先说完再调用 helper”、纸娃娃状态机与 Live2D 表情 / 口型同步时。
- 对比 AIRI、TooDesktop、Voicebox 等同类项目，选出“开箱即用桌面伴侣”还是“可扩展运行时”时。
- 要评估角色素材 / 模型权重 / Live2D 许可边界，或评估半本地数据外发范围时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [AIRI：自托管的 AI 虚拟角色与实时语音陪伴](AIRI-自托管的AI虚拟角色与实时语音陪伴.md) —— 最接近的对照：AIRI 是跨 Web / 桌面 / 移动的 pnpm monorepo，多供应商 TTS、DuckDB WASM / pglite 记忆、Minecraft / Discord 等集成；OpenAmika 是 Windows / Linux 单机 Python 多进程（Flask-SocketIO Brain + FastAPI Speech + GPT-SoVITS + bge-m3），半本地默认走 OpenRouter、可切 Ollama 全本地，并带 Hermes / nanoMuse helper 与智能家居。AIRI 偏跨端虚拟角色运行时，OpenAmika 偏单机全栈桌面伴侣，且角色素材不开源。
- [TooDesktop：Windows 动态壁纸与桌面角色的本地 AI 桌面](TooDesktop-Windows动态壁纸与桌面角色的本地AI桌面.md) —— 同为 Windows 桌面角色陪伴：TooDesktop 是 Electron 动态壁纸 + 本地模型清单；OpenAmika 是 Python 桌面宠物（pywebview / Qt6 WebEngine）并支持 Linux + Live2D 舞台。两者都强调本地模型，但 OpenAmika 默认推荐 OpenRouter 半本地，需看清数据边界。
- [Voicebox：本地优先的开源 AI 语音工作室](voicebox-本地优先的开源AI语音工作室.md) —— 语音层可对照：Voicebox 专注本地 TTS / 听写 / 克隆并对外提供 MCP；OpenAmika 把 SenseVoiceSmall STT + Silero VAD + GPT-SoVITS TTS 串进角色语音回路，并把情绪标签映射到表情 / 动作。
- [hermes-agent：会随你成长的 Agent](hermes-agent-会随你成长的Agent.md) —— OpenAmika 可选 helper 之一（Hermes Agent，本机 127.0.0.1:8642 HTTP）：helper 是独立程序、从不内嵌，经 MCP bridge 调用。可对照“Agent 本体”与“把 Agent 当工具调用的伴侣”。
- [memory-brain：AstrBot 的记忆与生活层](memory-brain-AstrBot记忆与生活层.md) —— 记忆层可对照：OpenAmika 自建 `memory_f/` 证据存储（向量侧文件 + jobs / quarantine / receipts / ledger）+ `brain/memories/` 滚动转录 + reflection 主动开启下一轮；memory-brain 是给 AstrBot 的插件式五类记忆 + 五路混合检索。

## 参考来源

- 项目仓库：<https://github.com/zeekk0/OpenAmika>
- README：<https://github.com/zeekk0/OpenAmika/blob/main/README.md>；中文 README：<https://github.com/zeekk0/OpenAmika/blob/main/README.zh-CN.md>（未逐段对照）
- 架构文档：<https://github.com/zeekk0/OpenAmika/blob/main/docs/ARCHITECTURE.md>
- 许可证：<https://github.com/zeekk0/OpenAmika/blob/main/LICENSE>；第三方声明：<https://github.com/zeekk0/OpenAmika/blob/main/THIRD_PARTY_NOTICES.md>
- 元数据 / 文件清单 / Release：ungh `https://ungh.cc/repos/zeekk0/OpenAmika`、`https://ungh.cc/repos/zeekk0/OpenAmika/files/main`、`https://ungh.cc/repos/zeekk0/OpenAmika/releases` 与 shields.io；核验日期 2026-12-29
- 官网 / 在线版：<https://mekahime.com/openamika>、<https://mekahime.com/amika>

以上信息核验于 2026-12-29。**未 clone、未安装、未运行、未配置模型 / 语音 / 摄像头 / helper / 智能家居**；功能、架构、隐私与许可说明均来自 README、`docs/ARCHITECTURE.md`、LICENSE、THIRD_PARTY_NOTICES.md、文件清单、Release 与元数据；第三方服务、模型与平台行为未单独验证。
