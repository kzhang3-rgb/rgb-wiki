# Talvio：本地优先的语音助手与听写桌面应用

> 记录这个"对电脑说话"的开源项目：任意应用听写、会出声回答并能替你操作电脑的语音助手、会议纪要，以及把手机变成无线麦克风与遥控器的手机 App；默认本机转写、local-first，但功能很宽、项目很新。

- 状态：草稿
- 最近核验：2026-11-27（阅读 `main` 分支 `README.md`（英文，34,336 B）、根 `LICENSE`（MIT 全文，1,131 B）、`README.zh-CN.md`（18,137 B）、`mobile/README.md`（7,568 B）、仓库文件清单（1,268 项）与目录结构，以及 ungh.cc / shields.io 元数据；**未 clone、未安装、未运行、未录音、未下载任何模型、未配置任何 API Key、未实测任何功能**）
- 适用范围：桌面端 **Windows / macOS / Linux**（README 给出 `.exe` / `.msi`、`.dmg`、`.AppImage` / `.deb`）+ **Android 手机 App**（`mobile/`，Flutter，iOS 亦可从源码构建）；开发态需 **Rust（stable）+ Bun**（桌面 / 前端）、**Flutter 3.44+**（手机端）

## 核心结论

**项目自述（事实）**：仓库描述为 `Talk to your computer: dictation into any app, a voice assistant that answers out loud and gets things done, meeting notes, and a phone app to control your PC. Local-first, open source.` README 首屏一句话——**"对电脑说话，它替你打字、回答并完成任务"**，并写明"除非你选择云服务，语音都在你自己的电脑上转写"。

**四个最该记住的点（据 README）：**

1. **任意应用听写**：按住快捷键（Windows 默认 `Left Ctrl + Left Win`）说话、松开，文字落在光标处；转写默认在本机用 **transcribe.cpp** 完成（README 点名 Parakeet、Nemotron、Whisper，称模型目录共 69 个，可筛选语言）。
2. **会出声的语音助手 + 语音命令**：可对选中文字或屏幕提问并**朗读答案**；开启语音命令后能"播放某首歌""调低音量""发邮件""加日历"等，在你自己的应用里执行——屏幕视觉与记忆均默认关闭。
3. **会议纪要 + 手机遥控 PC**：会议把**麦克风与电脑声音分两路**录制、实时转写并会后成稿（macOS 录制对方声音需 BlackHole 等虚拟音频设备）；手机 App 有 **Ask / Do / Dictate / Screen** 四个页签，把手机变成无线麦克风与遥控器，需登入同一账号服务器。
4. **local-first 但可扩展云端**：语音转文字、AI 清理、助手、语音回答各可"在本机"或"在云端"运行，云端用**你自己的 API Key**（存系统钥匙串）；README 强调默认无遥测、无数据分析、桌面端无需账号。

**我的判断（未经实测）**：功能面很宽（听写 + 助手 + 命令 + 会议 + 手机遥控几条线压进一个应用），"本地优先"是它最想强调的卖点，也是同类闭源工具（如 Wispr Flow、superwhisper）里较少的"开源 + 支持 Linux"路线。但要清醒看待：**这是一条"功能极多、仍在早期"的路线**——项目 **2026-10-22 才创建、`pushedAt` 停在 2026-10-27**、仅 **2 个 Release（最新 `v2.2.1`）**、5 位贡献者，桌面安装包**未签名**，且文档里仍残留旧名 `zynveliq` 与占位域名 `talvio.invalid` 的链接；功能广度与成熟度需要分开看。所有功能与描述**均照录 README / 文件清单**，我未 clone、未安装、未运行、未审计源码。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | `ishangautam7/Talvio` |
| 描述 | `Talk to your computer: dictation into any app, a voice assistant that answers out loud and gets things done, meeting notes, and a phone app to control your PC. Local-first, open source.` |
| 许可证 | **MIT**（根 `LICENSE`，1,131 B；版权署名为 Ishan Gautam、Abhishek Barali、CJ Pais） |
| 主语言 | 主语言占比 **58.5%**（shields.io `languages/top`，2026-11-27；素材未标明具体是哪门语言） |
| 技术栈 | 桌面 **Tauri 2（Rust 后端）+ React + TypeScript 前端**；语音 **transcribe.cpp**（独立 worker 进程）、VAD **Silero VAD**、助手 / 清理为**内置 llama.cpp 引擎或任何 OpenAI 兼容 API**；手机端 **Flutter**（`mobile/`）；账号服务器 **Bun + SQLite**（`server/`，可自托管）；仓库另含 `src-tauri/`、`src/`、`docs-site/`、`feedback-worker/`、`nix/`、`packaging/` 等 |
| 关注度 | **60 Star / 6 Fork / 0 关注**（ungh.cc，2026-11-27）/ **60 Star / 6 Fork**（shields.io） |
| 开放 Issue / 贡献者 | **0 开放 Issue**、**5 贡献者**（shields.io，2026-11-27） |
| 维护状态 | **2026-10-22 创建**；`pushedAt` **2026-10-27**；`updatedAt` 2026-11-14（ungh）；shields last-commit = october |
| 默认分支 | `main` |
| 发行版 | **2 Release**（最新 `v2.2.1`） |
| 体积 | **1,268 文件**（ungh 文件清单，属下界） |

## 功能与形态

- **听写（Dictation）**：按住默认快捷键说话、松开即在光标处打字；支持"免持"（按住时再按空格）、静音自动结束、撤销 / 重试、智能空格；流式模型可边说话边显示文字。
- **AI 清理（AI cleanup）**：默认关闭，可选之，做去口头禅 / 修标点 / 执行口头修改；内置清理模型 **SpeakoFlow Mini**（据 `README.zh-CN.md` 为 **795 MB、仅支持英语**，本机运行），也可换本地 llama.cpp 模型或云端模型；可叠加写作风格（专业 / 友好 / 简洁等）。
- **助手（Assistant）**：对选中文字或屏幕提问并**朗读答案**，可在原应用 **Insert / Replace**；可"在电脑上执行操作"、看屏幕（默认关闭，按每条消息判断）、联网搜索（Serper / Brave / Tavily / Exa 等，自备 Key）、设提醒、记忆（默认关闭、保存在本机且可编辑）。
- **通话（Calls）**：免手动的连续语音对话，可在它说话时随时打断；回答可用本地语音（Kokoro、Kitten、Pocket TTS、Supertonic）或云端语音。
- **语音命令（Voice commands）**：播放 / 暂停 / 续播音乐、调音量、开站点 / 应用 / 文件、发邮件（可带附件）、建日历事件；默认"说了就做"，可开"发送 / 删除前询问"与"Dry run"（只演示不执行）。
- **会议（Meetings）**：麦克风与电脑声音**分两路**录制、实时转写、会后生成摘要 / 决定 / 待办；说话人标注用 WeSpeaker；macOS 需虚拟音频设备（BlackHole）。
- **历史与统计（History / Insights）**：按天的听写 / 提问 / 对话记录，可回放与恢复；统计口述字数、语速、节省时间、连续天数。
- **词典（Dictionary）**：自定义人名术语与文本替换；Windows 上可"学习我纠正的词"。
- **模型（Models）**：按任务分"语音转文字 / AI 清理 / 助手 / 语音"四类，各选"在本机"或"在云端"；API Key 存操作系统钥匙串。
- **中文支持**（据 `README.zh-CN.md`）：内置简体 / 繁体中文界面（共约 20 种界面语言），中文语音可在本机识别（Nemotron / SenseVoice / Breeze ASR / Whisper 等），输出可用 OpenCC 统一简繁；但内置清理模型 SpeakoFlow Mini 仅支持英语。
- **手机 App**：Android / iOS（`mobile/`，Flutter）；Ask / Do / Dictate / Screen 四页签，可遥控电脑甚至**实时看屏 / 控制**（默认关闭，需先在电脑端允许该手机）。
- **账号服务器**：仅手机 App 需要；`server/` 为 Bun + SQLite 的小服务，可自托管（含 Docker），桌面端无需账号。
- **命令行**：`--toggle-transcription`、`--toggle-assistant`、`--toggle-call`、`--run-command <TEXT>`、`--start-hidden` 等运行期开关。

## 使用前需要注意

- **⚠️ 语音 / 会议数据与是否上云**：README 称默认语音在本机转写、无遥测、桌面端无需账号；但**只要把语音转文字、助手 / 清理 / 命令、语音回答或会议纪要切到云端（用你自己的 API Key），对应录音、选中文字、屏幕截图与会议文字记录就会发往你选定的服务商**——是否上云完全取决于你的配置，选用前要逐项确认"某一任务跑在本机还是云端"。
- **⚠️ local-first 的实际边界**：本地优先指"默认本机处理"，**并非全流程离线**。助手 / 命令 / 会议纪要通常需要一个**你自行配置的模型**（本机 llama.cpp / Ollama / LM Studio，或云端），默认状态下未必开箱即用；**手机遥控与看屏必须依赖账号服务器**（自建或连官方），应用内反馈也会发往 Talvio 的账号服务器。
- **⚠️ 系统权限较重**：为了"听到你、并能往别的应用里打字 / 操作"，Windows / macOS / Linux 需要**麦克风**与**辅助功能（可访问性）/ 输入监控**权限；会议录制本机声音、屏幕视觉，以及手机端的**看屏 / 控制**还会触及**屏幕录制 / 远程控制**类权限——等于把键盘、屏幕与音频的强权限交给一个应用，须按需开启、最小授权。
- **⚠️ 项目很新、成熟度未定**：仓库 **2026-10-22 创建、最近推送 2026-10-27**、仅 **2 个 Release（最新 `v2.2.1`）**、**5 位贡献者**、**0 开放 Issue**；功能面很宽但发布历史很短，稳定性、更新节奏与长期维护都还是未知数（2026-11-27 观察）。
- **⚠️ 安装包未签名**：README 自述 Windows 安装程序与 macOS 应用**均未签名**——Windows 会弹 SmartScreen（需"更多信息 → 仍要运行"），macOS 需手动在"终端"执行一次 `xattr -dr com.apple.quarantine /Applications/Talvio.app` 才能打开；是否信任未签名二进制需自行判断。
- **⚠️ 文档仍有旧名残留**：英文 README 的故障排查链接与实际域名仍指向旧仓库名 `zynveliq` 与占位域名 `talvio.invalid`，说明项目经历过改名（`zynveliq` → `Talvio`），部分外链 / 文档可能已失效或指向旧地址。
- **⚠️ 自更新在此构建被关闭**：英文 README 明确写 "self-update is switched off in this build (no updater key is configured)"，即当前构建不会应用内自动更新（与中文 README 描述的"应用内更新 + 签名校验"口径不一致）。

## 什么时候会再看

- 项目**发布节奏明显加快**（例如一段稳定期内持续推送 / 出新版本、贡献者明显增加）时，重看它的成熟度。
- 想评估**"全本地语音助手 + 听写 + 手机遥控 PC"这条路线**能否日常使用，或需要与 Handy / Wispr Flow / superwhisper 之类做选型对照时。
- 需要弄清**某一具体任务的"本地 / 云端"边界**，或要**自托管账号服务器**把手机遥控跑在自己网络里时。
- 对照本库的**语音 / 听写 / 本地模型桌面助手**类笔记做横向比较时（见"相关笔记"）。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [shiyu](shiyu-离线本地的AI字幕助手.md)：同为 **Tauri + 本地 ASR 的桌面工具**——那边专注"语音 → 字幕"的**100% 离线**路线，这边是"语音 → 任意应用输入 + 助手 + 会议 + 手机遥控"的**功能聚合**路线，可对照"单一离线工具"与"本地优先全家桶"两种取舍。
- [hob](hob-在自己电脑上本地跑开源模型的桌面AI助手.md)：同为 **本地优先的桌面 AI 助手**——那边在**本机跑开源权重大模型**做通用助手，这边把助手叠加在**系统级听写 / 操作电脑**之上，可对照"本地模型客户端"与"系统级语音助手"两种形态。
- [Mimi](Mimi-给电脑与麦克风声音加实时翻译字幕.md)：都**同时取用麦克风与电脑声音**——那边做实时翻译字幕、默认走云服务，这边做会议双路录制与转写、强调默认本机处理，可对照"字幕"与"会议纪要"两个方向。

## 参考来源

- 仓库 `main` 分支 `README.md`（英文，34,336 B，含 Highlights / Install / 使用说明 / Privacy / Command line / Troubleshooting / Development 等章节），2026-11-27 阅读。
- 根 `LICENSE`（MIT 全文，1,131 B）；`README.zh-CN.md`（18,137 B）；`mobile/README.md`（7,568 B）。
- 仓库文件清单（1,268 项）与目录结构（`src-tauri/`、`src/`、`mobile/`、`server/`、`docs-site/`、`feedback-worker/` 等）。
- 仓库元数据（Star / Fork / 关注 / 贡献者 / 开放 Issue / 创建与推送时间 / 默认分支 / Release 数 / 文件数 / 主语言）：ungh.cc（`repos` / `releases` / `files`）与 shields.io 徽章，均于 2026-11-27 核验。
- 未核实：README / 官网可访问性、各 Release 具体内容、安装包签名与公证情况、中文识别与 AI 清理的实际效果、语音 / 会议数据的真实流向。

以上信息核验于 2026-11-27。
