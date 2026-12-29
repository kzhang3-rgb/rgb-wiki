# AIRI：自托管的 AI 虚拟角色与实时语音陪伴

> 记录 Moeru AI 的开源虚拟角色 / 数字伴侣 Project AIRI：一个 pnpm monorepo，把浏览器、桌面（Electron）和实验性移动端三种 Stage 接到同一套 Vue 界面、角色运行时、实时语音管线、Live2D / VRM 表现与游戏 / 聊天集成上。也记下四个边界：**“自托管 / you-owned”不等于全本地或零外发**（模型、TTS、分析都可能是外部服务）；**MIT 只覆盖根仓库**；**最新 0.17.1 是 prerelease，README 下载按钮仍指 0.16.2**；**仓库是 7,000+ 文件、跨多端的活跃大工程，README 自述仍在早期开发**。

- 状态：草稿
- 最近核验：2026-12-29（阅读 `README.md`、`docs/README.zh-CN.md`、`.github/CONTRIBUTING.md`、`.github/SECURITY.md`、`LICENSE`、`package.json`，文件树 7,190 项（ungh 下界），Release 列表 30 条及 ungh / shields 元数据；**未 clone、未安装、未构建、未运行、未接入任何模型 / 语音 / 游戏 / MCP 服务**）
- 适用范围：想自托管一个会聊天、能发声、带 Live2D / VRM 形象并存长期记忆的虚拟角色，或研究把实时语音、角色运行时、聊天 / 游戏集成放进一个跨端 monorepo 时

## 核心结论

- **项目自述（事实）**：`moeru-ai/airi` 自述为 heavily inspired by Neuro-sama 的 re-creation，目标是自托管、属于用户自己的 AI 虚拟角色 / waifu / 数字伴侣；GitHub 描述还点名 realtime voice chat、Minecraft、Factorio。中文 README 的主句是“复刻 Neuro-sama，让 AI waifu / 虚拟角色也能来到我们的世界”；定位不只是聊天，而是让角色看见、听见、说话、动起来，并在聊天软件和游戏里活动。
- **三种交付形态，共用一套领域层（事实）**：`stage-web`（浏览器 / PWA）、`stage-tamagotchi`（Electron 桌面应用）、`stage-pocket`（实验性移动端，含 iOS / Android 目录）。README 架构图把 `stage-ui`、`core-agent` / `core-character`、`pipelines-audio`、Live2D / Three 渲染器、`server-sdk` 作为共享包；desktop 另有 `server-runtime` server channel，集成通过 `discord-bot`、`minecraft-bot` 及 Telegram / Factorio / MCP 接入。
- **角色与实时语音是主卖点（README 自述）**：Live2D / VRM 控制与自动眨眼 / 自动注视 / 空闲眼部运动；浏览器与 Discord 音频输入、客户端 ASR、talking detection；多供应商 TTS（ElevenLabs、Microsoft / Azure Speech、OpenAI 兼容 TTS、阿里云百炼、本地 Kokoro）；桌面版默认支持 CUDA / Apple Metal，浏览器版以 WebGPU / WebAudio / WebAssembly 等 Web 技术展示能力。v0.15.0 起内置角色改名 Iru，并加入触摸反应与手机友好的 Live2D 编辑器。
- **记忆与导入是产品内建层（README 自述，细节未实测）**：DuckDB WASM / pglite 的浏览器内数据库；每角色长期记忆与跨角色共享记忆；可在设置里查看、分享、删除；角色分享或修改共享记忆前出示 approval card；可从 ChatGPT / Claude / DeepSeek / Grok / SillyTavern 导入聊天和记忆、可在设备间同步，后两者是 staged rollout 且默认关闭。**跨角色共享 + 从其他 AI 导入意味着对话与记忆会集中到一个应用内，权限与删除行为应按源码核实。**
- **游戏 / 渠道集成是“能力 + 边界”双刃剑（README 路线图）**：Minecraft / Factorio 标已能做（Factorio 仍是 WIP，PoC 在 `airi-factorio`），Kerbal Space Program 标“公告待定”，Helldivers 2 标 WIP；Telegram、Discord 已支持，iMessage 经 Photon API。**这些是 README 勾选项而非本笔记实测；让角色操作游戏或连接 IM 时，要给它单独的账号、凭据边界与人工确认。**
- **我的判断（未经实测）**：它更像一个“虚拟角色的完整运行时”，而不是单纯的 prompt 壳：前端舞台、语音 I/O、角色渲染、记忆、导入、渠道和游戏 Agent 都在一个 monorepo 中。也正因为铺得很开，**采用时真正要读的是部署与数据边界**——哪些模型跑本地、哪些走云端、哪些集成需要常驻进程和权限。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [moeru-ai/airi](https://github.com/moeru-ai/airi) |
| 描述 | Self hosted, you-owned Grok Companion, a container of souls of waifu, cyber livings... Capable of realtime voice chat, Minecraft, Factorio playing. Web / macOS / Windows supported. |
| 官网 / 文档 | <https://airi.moeru.ai>；文档站源码另仓 [`moeru-ai/airi-docs`](https://github.com/moeru-ai/airi-docs)；中文 README 在仓库 `docs/README.zh-CN.md`，不是根 `README.zh-CN.md` |
| 许可证 | **MIT**（根 `LICENSE`，1,075 B，`Copyright (c) 2024-PRESENT Neko Ayaka`）；第三方模型 / 依赖 / 字体 / 素材未逐一核对，不能假定全部 MIT |
| 主语言 | **TypeScript 76.9%**（shields `languages/top`，另有 Vue、CSS 等；文件数 `.ts` 4,182、`.vue` 1,048） |
| 技术栈 | **pnpm workspace monorepo + Vue + TypeScript + Vite**；桌面 **Electron**（CONTRIBUTING 提到 Electron 42），移动端 **Capacitor**；工具版本用 mise 固定、任务用 Turbo；存储含 DuckDB WASM / pglite；桌面原生推理经 HuggingFace candle / CUDA / Metal；`services/computer-use-mcp` 为独立服务目录 |
| 关注度 | **52,663 Star / 5,336 Fork / 192 关注**（ungh，2026-12-29）；shields 为 **53k Star / 5.3k Fork**，两源略有出入 |
| 开放 Issue / 贡献者 | **130 open Issue、238 contributors**（shields，2026-12-29） |
| 维护状态 | **2024-12-01 创建**；`pushedAt` **2026-12-29T01:17:50Z**（核验当日仍在推送）；近月从 0.15 迭代到 0.17 |
| 默认分支 | `main` |
| 发行版 | ungh 返回 **30 条 Release（可能为封顶）**，最旧返回 `v0.9.0-beta.7`（2026-04-07）；最新 **`v0.17.1`（2026-12-24，prerelease）**，最新稳定 **`v0.16.2`（2026-12-15）**；v0.17.1 资产 7 个、v0.16.2 资产 22 个 |
| 体积 | ungh 文件树 **7,190 项（下界）**：`packages/` 3,670、`apps/` 1,332、`server/` 572、`.agents/` 493、`integrations/` 327、`services/` 247、`engines/` 173、`docs/` 100、`.github/` 82、`evals/` 78、`plugins/` 56；安装包约 **180–630 MB**（按所核 Release 资产） |

## 架构与组成

- **三个 Stage（应用层）**：`apps/stage-web`（浏览器版与 PWA）、`apps/stage-tamagotchi`（桌面主应用）、`apps/stage-pocket`（移动版，README 标 experimental）。文件树上还有 `apps/stage-tamagotchi-kirie` 等目录；未读其专属文档，不展开定位。
- **共享领域与表现层**：`stage-ui`（文件数最多的包）、`core-agent` / `core-character`、`pipelines-audio`、`stage-ui-live2d` / `stage-ui-three` 等渲染器，以及 `provider-inference`、`plugin-sdk`、`plugin-protocol`、`i18n`、`chat-importers` 等包。
- **桌面 server channel 与集成**：README 架构图标出桌面端 `server-runtime`，通过 `server-sdk` / `server-shared` 与渠道集成对接；集成目录以 `minecraft`、`telegram-bot`、`discord-bot`、`satori-bot`、`photon-bot`、`vscode` 为主，另有 `services/computer-use-mcp` 与 `engines/stage-tamagotchi-godot`。
- **README 架构图中的 Hosted backend**：`Caddy → api-server / auth-server → PostgreSQL / Redis`。**这点和“self-hosted, you-owned”的口号要一起看**：架构图确实画了托管后端，v0.15.4 起桌面端也支持订阅和 Flux 包；自托管部署到底哪些功能必须连托管控制面，README 没有在这张图里说明，需查 `server/`、`apps/ui-server-auth/` 与发布说明。

## 使用与部署边界

- **先选 Stage 再谈模型**：README 给出 `pnpm dev`（网页）、`pnpm dev:tamagotchi`（桌面）、`pnpm dev:pocket:ios --target "<DEVICE_ID_OR_SIMULATOR_NAME>"`（移动）；要求用 mise 固定 Node / pnpm 版本（`packageManager` 为 `pnpm@12.30.1`）。CONTRIBUTING 还提醒 Electron 42 去掉了 postinstall，脚本里要先运行 `install-electron`，否则会报 `Error: Electron uninstall`。
- **模型可以换，但不会因此变本地**：README 列了二十多家 LLM 入口（AIHubMix、OpenRouter、vLLM、SGLang、Ollama、OpenAI / Azure、Anthropic、DeepSeek、Qwen、Gemini、xAI、Groq、Mistral、Cloudflare Workers AI、Zhipu、SiliconFlow、Moonshot、ModelScope、Player2、腾讯混元、小米 Mimo 等），讯飞星火与火山引擎（豆包）标未支持。可在本机跑 Ollama / vLLM / SGLang，也可填云端 API Key；**只要选了云端，对话、记忆或语音数据就会发给对应供应商**。
- **版本与下载资产**：README 顶部 Windows 与 macOS 下载按钮指向 `v0.16.2`（`AIRI-0.16.2-windows-x64-setup.exe`、`AIRI-0.16.2-darwin-arm64.dmg`），Linux 按钮指向 `/releases/latest`；而根 `package.json` 版本与最新 Release 已是 `0.17.1`（且 prerelease）。v0.17.1 只有 Android APK、macOS arm64 zip / dmg、Windows x64 setup、iOS ipa 与更新 yml（7 个资产，无 Linux 包）；v0.16.2 的 22 个资产覆盖 Linux deb / rpm / pacman / AppImage / flatpak。**装之前先区分“最新 prerelease”与“最新稳定版”，别把 README 的按钮当成最新版。**
- **上游明确警告**：README 写“我们没有发行任何与本项目关联的加密货币或代币，请注意判断资讯”。项目有 OpenCollective / Patreon / Ko-fi 支持者区，也有 Product Hunt / Trendshift 徽章；**这类捐赠与曝光入口不是技术背书。**

## 使用前需要注意

- **⚠️ “自托管”不等于“全部本地”**：模型可走云 API，TTS 可走 ElevenLabs / Azure / 阿里云等，iMessage 依赖 Photon API，MCP / 游戏集成可能另起进程；v0.15.5 的发布说明还写明产品分析会同时发 PostHog 和作者自家分析服务器（设置的数据收集开关可一起关掉分析 + 错误报告）。**隐私评估要按“数据发给哪家 provider、哪些分析开着、托管后端是否必须登录”逐项看。**
- **⚠️ 自托管与订阅 / 托管控制面并存**：README 架构图有 `api-server` / `auth-server` / `PostgreSQL` / `Redis` 的 Hosted backend，v0.15.4 起又加入了桌面端订阅和 Flux 包；仓库里也有 `apps/ui-server-auth`。**产品是否能在完全不接官方后端的情况下使用全部功能，本笔记没有验证**；介意账号或付费能力时先读部署文档和源码。
- **⚠️ 版本迭代快、稳定版与预发布差异大**：最新 `v0.17.1` 与 `v0.17.0` 都标 prerelease，`v0.17.1` 就是修 `v0.17.0` 桌面 / 移动端设置页空白的补丁；README 下载按钮却还停在 `v0.16.2`，根 package 已是 `0.17.1`。**锁版本、读 release notes、保留回退包**，不要把 `main` 或 prerelease 当稳定基础设施。
- **⚠️ 仓库规模与多端复杂度都高**：7,190+ 文件、pnpm workspace 中 `packages/` 3,670 项，桌面 Electron + 移动 Capacitor + Web + Godot 引擎目录 + 其他服务目录并存；130 个开放 Issue、238 位贡献者。**它不是小脚本，排查、打包、升级都要按 monorepo 产品来对待**；本笔记未构建，不能保证任一平台一次跑通。
- **⚠️ 安全政策文件仍是模板**：`.github/SECURITY.md` 只有 18 行，把支持版本写成 **0.8.5**，并保留 “Use this section to tell people…” 的占位文案，没有真实漏洞上报渠道或响应时限。**不是说不安全，而是说明漏洞披露流程看起来未维护；生产使用前要自行确认安全响应路径。**
- **⚠️ “早期开发”是作者自述**：README 在路线图与贡献者招募处都称 still in early development；Helldivers 2、WebGPU 本地推理、Alaya 记忆层等标 WIP / 未完成。**把 README 的 `[x]` 与 Release 亮点当自述功能表，不当验收结论。**
- **⚠️ 许可与模型 / 素材分层**：根 `LICENSE` 是 MIT，但外部 LLM 提供商、语音服务、本地模型、字体与 Live2D / VRM 模型各有条款；README 没有在这页集中列第三方许可。**复制或二次分发前逐项核对；本笔记只核对根 LICENSE 与 package.json 的 MIT 字段。**
- **⚠️ README 含商业链接**：AIHubMix 标 recommended 且 URL 带 `?aff=`；302.AI 标 sponsored 并带分享链接；SiliconFlow 带推荐码。**这些是 README 作者的推荐 / 赞助位，不代表中立选型结论。**
- **⚠️ 笔记的核验边界**：仅阅读 README、中文 README、CONTRIBUTING、SECURITY、LICENSE、package.json、文件清单、Release 列表与 ungh / shields 元数据；**未 clone、未安装依赖、未运行应用、未连接任何设备、未配置任何 LLM / TTS、未实测语音 / Live2D / VRM / 游戏 / MCP / 导入 / 同步功能**；功能与数据流描述均来自这些一手文件自述，未审计全源码。

## 什么时候会再看

- 想自托管一个“会聊天 + 能听能说 + 有 Live2D / VRM 形象 + 有长期记忆”的虚拟伴侣，并接受多端 monorepo 的部署复杂度时。
- 想研究**实时语音管线（VAD / ASR / LLM / TTS / 唇形 / 动作）如何与角色运行时和桌面应用结合**时。
- 想参考**把聊天渠道、游戏 Agent、记忆、导入与渲染统一进一个角色产品**的模块划分，或研究它的 **approval card / 共享记忆 / 多 profiles** 等边界设计时。
- 想对照其他“桌面 AI 伴侣 / 语音工作室 / 自托管助手”时（见下）。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [TooDesktop：Windows 动态壁纸与桌面角色的本地 AI 桌面](TooDesktop-Windows动态壁纸与桌面角色的本地AI桌面.md) —— 最接近的“桌面数字角色 + 聊天陪伴”对照：它是 Windows 单平台 Electron + 本地模型 / 在线模型，自带角色、语音、长期记忆和本地生图 / 生视频；AIRI 是跨 Web / 桌面 / 移动的 pnpm monorepo，强调的是实时语音、Live2D / VRM 与多渠道 / 游戏 Agent。一家把“桌面伴侣”做到壁纸和演出里，一家把“虚拟角色”做成通用舞台和运行时。
- [openclaw：自托管的个人 AI 助手](openclaw-自托管个人AI助手.md) —— 同属“自托管、数据与自己走”的个人 AI 项目，但 openclaw 是本地 Gateway + 20 多个聊天渠道的通用助手，AIRI 是虚拟角色舞台 + 语音 / 身体 + 游戏 / 聊天集成；都需注意“自托管”不等于模型推理本地化。
- [memory-brain：AstrBot 的记忆与生活层](memory-brain-AstrBot记忆与生活层.md) —— 如果重点在“伴侣怎么记得住”，可对照它给 AstrBot 做的插件式五类记忆、五路混合检索、遗忘与冲突治理；AIRI 是产品内建的 DuckDB WASM / pglite 记忆、跨角色共享 + approval card、导入与同步（README 未展开检索 / 遗忘细节，未审计源码）。一个偏外挂增强，一个偏内建产品层。
- [Voicebox：本地优先的开源 AI 语音工作室](voicebox-本地优先的开源AI语音工作室.md) —— 两者都把语音 I/O 视为核心：Voicebox 专注本地 TTS / 听写 / 克隆并通过 MCP 给 Agent 发声；AIRI 把多供应商 TTS、浏览器 / Discord 音频输入、ASR、聊天与角色动作串成陪伴体验。可对照“专门语音工作室”和“语音作为虚拟角色的一部分”。
- [cyber-xiaoya-live：Vidu 组件版数字人直播舞台与本地桥](cyber-xiaoya-live-免费开源的Vidu组件版数字人直播舞台与本地桥.md) —— 都涉及虚拟角色/数字人形象与音视频，但 AIRI 偏自托管陪伴与 Live2D/VRM，cyber-xiaoya-live 偏弹幕驱动直播与 Vidu 云端渲染，并强依赖第三方付费服务。
- [OpenAmika：MekaHime 的开源 AI 伴侣与 Live2D 实时语音陪伴](OpenAmika-MekaHime的开源AI伴侣与Live2D实时语音陪伴.md) —— 同为“Live2D + 实时语音 + 长期记忆”的 AI 伴侣，但 AIRI 是跨 Web / 桌面 / 移动的 pnpm monorepo + 多供应商 TTS；OpenAmika 是 Windows / Linux 单机 Python 多进程（Flask-SocketIO Brain + FastAPI Speech + GPT-SoVITS + bge-m3），大脑默认 OpenRouter 半本地、可切 Ollama 全本地，并带 Hermes / nanoMuse helper 与智能家居。两者都有“模型 / 语音可走云端”的路径，也都需核对角色素材与依赖许可；OpenAmika 的代码 MIT 但角色 / 美术 / 声音 / 模型权重明确不开源（个人使用许可）。

## 参考来源

- 项目仓库：<https://github.com/moeru-ai/airi>
- 英文 README：<https://github.com/moeru-ai/airi/blob/main/README.md>；中文 README：<https://github.com/moeru-ai/airi/blob/main/docs/README.zh-CN.md>
- 贡献指南：<https://github.com/moeru-ai/airi/blob/main/.github/CONTRIBUTING.md>；安全政策：<https://github.com/moeru-ai/airi/blob/main/.github/SECURITY.md>
- 许可证：<https://github.com/moeru-ai/airi/blob/main/LICENSE>；`package.json`：<https://github.com/moeru-ai/airi/blob/main/package.json>
- 元数据 / 文件清单 / Release：ungh `https://ungh.cc/repos/moeru-ai/airi`、`/files/main`、`/releases` 与 shields.io；核验日期 2026-12-29
- 文档站：<https://airi.moeru.ai>

以上信息核验于 2026-12-29。**未 clone、未安装、未构建、未运行、未配置模型或语音服务**；功能、架构、隐私与状态说明均来自 README、中文 README、贡献 / 安全政策、LICENSE、package.json、文件清单与 Release 元数据；第三方服务、模型与平台行为未单独验证。
