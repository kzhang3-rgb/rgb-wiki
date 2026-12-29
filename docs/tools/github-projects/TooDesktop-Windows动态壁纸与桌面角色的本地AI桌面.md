# TooDesktop（图零零桌面）：Windows 动态壁纸 + 桌面角色 + 本地 AI 的开源桌面

> 记录这个 Windows 桌面应用的开源版：动态壁纸、会动的桌面角色、聊天陪伴与本机 AI 创作。第一句先记三件事：**它是某个完整版（含云端账号 / 充值 / 云端生图生视频）剥离掉云端与商业素材后的开源版——角色「图零零」的形象 / 视频 / 声音并不开源、也不在仓库里**；**它不是一个装上就能跑的纯软件——壁纸、语音、本地模型分别依赖一批要自己下载准备的运行组件（Lively、Rust 原生运行器、.NET 语音引擎、llama.cpp 等）**；**它是一个 2026-11-22 才创建的新仓库（19 Star、1 位贡献者、0 Release），代码许可为 MIT（但第三方素材 / 模型各有自己的许可）**。

- 状态：草稿
- 最近核验：2026-11-27（阅读 `main` 分支 `README.md`、`LICENSE`、根目录文件清单（606 项）与 ungh.cc / shields.io 元数据、Release 列表；**未 clone、未 `pnpm install`、未构建、未运行、未下载任何本地模型或运行组件**）
- 适用范围：**仅 Windows 10 22H2 / Windows 11 x64**（README 称代码保留 Windows ARM64 打包脚本但未验证）；开发环境需 **Node.js 24（`>=24.15.0 <25`）、pnpm 11、Git**；本地模型建议 **8 GB 以上显存（Vulkan）**，无合适显卡时走「自定义在线」

## 核心结论

**项目自述（事实）**：描述为「图零零桌面 TooDesktop 开源版：Windows 动态壁纸、桌面角色、聊天陪伴与本地 AI 创作」。README 首句写明「它原本是为数字少女『图零零』做的桌面，这个仓库是它的开源版本」。功能面包括**桌面（图片 / 视频轮播壁纸，以及「图零零桌面」按装扮轮播日常视频 / 互动演出 / 音乐模式 / 石头剪刀布）、衣橱、演出编辑器、聊天陪伴（文字 / 语音、唤醒词、本地语音识别与合成、声音克隆、长期记忆、人设）、角色（内置「图零零」，可自建并导入导出 `.toochar`）与 AI 创作（节点画布，本地 MiniMax H3 生成视频、本地生图）**；运行方式分「本地」（在本机跑开源模型，不联网、不花钱）与「自定义在线」（填自己的 OpenAI 兼容服务的 API Key）两种。

**和完整版的区别（README 自述，事实）**：完整版支持 **本地 / 零零云 / 自定义在线** 三种运行方式，含账号、充值、云端生图生视频与自动更新；**开源版只有「本地 / 自定义在线」，没有账号 / 充值 / 云端生成，也没有自动更新（代码已整块去掉）**，且**不附带图零零的形象 / 视频 / 声音素材**，其余功能相同。

**我的判断（未经实测）**：这是一个**把「AI 桌面伴侣 + 动态壁纸 + 本地生图生视频」做成一体的 Windows Electron 应用**，工程结构完整（pnpm monorepo：`apps/desktop` + 若干 packages + Rust 原生运行器 + .NET 语音引擎）。但**真正的门槛在「运行组件 + 本地模型」**：README 明确指出壁纸要 Lively + .NET 9、桌面交互要自编译 Rust 原生运行器、语音要 .NET 引擎、对话要 llama.cpp、生图要 stable-diffusion.cpp、视频要 MiniMax H3——**这些都不进仓库（放在 `.runtime/` / `.tools/` 且被 gitignore），需按 README 逐一下载准备**。另一处要单独记住的是**素材与许可的分层**：代码 MIT，但「图零零」的名称 / 形象 / 视频 / 声音明示不在 MIT 范围内，而本地生图模型 Qwen-Image-2.1 使用 **Qwen Research License、只能个人非商业使用**。所有功能与描述**均照录 README / 元数据，我未 clone、未安装、未运行**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [tootxxg-crypto/TooDesktop](https://github.com/tootxxg-crypto/TooDesktop) |
| 描述 | `图零零桌面 TooDesktop 开源版：Windows 动态壁纸、桌面角色、聊天陪伴与本地 AI 创作` |
| 官网 / 文档 | 无独立官网；设计说明从仓库 `docs/README.md` 起（README 指向该路径） |
| 许可证 | **MIT**（根 `LICENSE`，1,083 字节，「Copyright (c) 2026 TooDesktop contributors」）；**第三方组件 / 字体 / 模型另有许可，见 `THIRD_PARTY.md`** |
| 主语言 | **TypeScript 84.4%**（shields.io `languages/top`，2026-11-27） |
| 技术栈 | **Electron（electron-vite）+ React + TypeScript**；pnpm workspace monorepo；`native/desktop-runtime`（**Rust**）、`native/voice-engine`（**.NET 9**）；本地推理 **llama.cpp**、本地生图 **stable-diffusion.cpp（Qwen-Image-2.1）**、本地视频 **MiniMax H3** |
| 关注度 | **19 Star / 3 Fork / 0 关注**（ungh.cc，2026-11-27）；shields 同为 19 Star / 3 Fork |
| 开放 Issue / 贡献者 | **0 开放 Issue**、**1 贡献者**（shields.io，2026-11-27） |
| 维护状态 | **2026-11-22 创建**；`pushedAt` 2026-11-22（与创建同日）、`updatedAt` 2026-11-27（ungh）；**极新（核验时约 5 天）** |
| 默认分支 | **`main`** |
| 发行版 | **0 Release**（ungh，2026-11-27） |
| 体积 | **606 文件**（ungh 文件清单，属下界） |
| 仓库根目录要点 | `README.md`、`LICENSE`、**`THIRD_PARTY.md`**、`TooDesktop.cmd`、`electron-builder.yml`、`electron.vite.config.ts`、`package.json`、`pnpm-lock.yaml`、`pnpm-workspace.yaml`、`tsconfig.json`、`vitest.config.ts` |

## 功能与形态

**六大模块（README 自述）**：

- **桌面**：图片 / 视频轮播壁纸；「图零零桌面」按装扮轮播日常视频、互动演出、音乐模式、石头剪刀布。
- **衣橱**：每套装扮有自己的日常 / 互动 / 打碟视频；可用自己的图片新建装扮、给装扮添加视频。
- **演出编辑器**：多段视频时间线，配合窗口移动 / 缩放、桌面图标物理效果与鼠标动作，在真实桌面上播放一段「演出」。
- **聊天陪伴**：主窗口视频聊天页 + 桌面悬浮球；文字与语音（唤醒词、本地语音识别与合成、声音克隆）、长期记忆与人设。
- **角色**：内置「图零零」，可自建角色（人设、立绘、三视图、声音），导入导出 `.toochar` 角色包。
- **AI 创作**：节点画布，本地 MiniMax H3 生成视频；创建角色 / 换装时用本地生图（Qwen-Image + stable-diffusion.cpp）。

**目录结构（README 自述）**：`apps/desktop/main`（Electron 主进程）、`apps/desktop/preload`（渲染进程唯一接口）、`apps/desktop/renderer`（React 界面）、`packages/contracts`（进程间数据格式，zod 校验）、`packages/core`（桌面 / 衣橱 / 角色 / 聊天 / 记忆）、`packages/events`（演出编辑与播放）、`packages/ai`（本地 / 在线模型与语音）、`packages/agent`（Pi 助手进程）、`packages/generation`（AI 创作画布与 H3）、`packages/integrations`（Lively 等外部程序接入）、`native/desktop-runtime`、`native/voice-engine`、`resources`、`config`、`docs`。

## 本地模型与运行组件（README 自述）

要让壁纸、语音、本地模型真正工作，需要自行准备一批组件（均在 `.runtime/` / `.tools/`，被 gitignore、不进仓库）：**Lively Wallpaper + .NET 9**（壁纸与桌面视频）、**桌面原生运行器（Rust）**（图标 / 窗口 / 鼠标 / 桌面层窗口）、**本地语音引擎（.NET 9）**、**llama.cpp**（本地对话与语音合成）、**stable-diffusion.cpp**（本地生图）、**Node 助手进程（Pi）**、**MiniMax H3（可选）**。

本地模型（应用内「设置 → 模型」下载，清单在 `config/local-models.json`，来源为 ModelScope 与 sherpa-onnx 官方 release）：对话 **Qwen3.5-4B / 9B / Qwen3.6-35B-A3B**（GGUF Q4_K_M，2.6 / 5.3 / 20.6 GB 三选一）、语音识别 **sherpa-onnx FunASR Nano**（1.2 GB）、语音合成 **Qwen3-TTS-1.7B-Base Q8_0**（2.1 GB）、本地生图 **Qwen-Image-2.1 Turbo GGUF + Qwen3-VL-8B + VAE**（约 10–17 GB）。README 明示：**本地生图模型 Qwen-Image-2.1 使用 Qwen Research License，只能个人非商业使用**。

## 使用前需要注意

- **⚠️ 它不是「装上就能跑」——依赖一批要自己准备的运行组件。** 壁纸（Lively + .NET 9）、桌面交互（Rust 原生运行器，需自编译）、语音（.NET 引擎）、对话（llama.cpp）、生图（stable-diffusion.cpp）、视频（H3）都不在仓库里；只跑界面 / 改代码门槛低，但**要功能完整就得按 README 逐一下载并校验**。
- **⚠️ 核心素材不开源、不在仓库里。** 「图零零」的形象（装扮图片、图标原画）、视频与声音**不包含**在仓库中；仓库只保留目录文件（名称 / 清单 / 哈希 / 编排）。没有素材时软件照常运行，但**内置装扮为占位人形、内置演出 / 打碟 / 猜拳无视频、应用图标为占位图标**。
- **⚠️ 许可分层：代码 MIT，但素材与模型另有约束。** 代码以 **MIT** 发布；「图零零」的名称 / 形象 / 视频 / 声音**不在 MIT 范围内**；第三方组件 / 字体 / 模型各自许可见 `THIRD_PARTY.md`；**本地生图模型 Qwen-Image-2.1 仅限个人非商业使用**。
- **⚠️ 极新的仓库（核验时约 5 天、创建与 pushed 同日）。** 19 Star、**1 位贡献者、0 Release**，尚无发版与多人验证；**把它当早期开源版看待**，谨慎用于长期依赖。
- **⚠️ 平台与硬件门槛：仅 Windows x64 + 建议 8 GB 以上显存。** README 称 Windows ARM64 打包脚本保留但**未在 ARM64 上验证**；本地模型按显存自动选档，**没有合适显卡时只能走「自定义在线」**（把内容发给自己的在线模型服务）。
- **⚠️ 联网与隐私：** 「本地」模式在本机跑开源模型（README 称不联网）；「自定义在线」需填自己的 OpenAI 兼容服务 **API Key**（README 称用 Windows 系统密钥保护 Electron safeStorage 加密后存本机，不发回界面、不写进诊断日志）；想让角色帮你操作电脑（开游戏、换壁纸、处理文件）**必须用自定义在线并放开权限**——这会把较多系统能力交给应用。
- **⚠️ 本笔记只读 `README.md` / `LICENSE` / 文件清单与元数据、Release 列表，未 clone、未构建、未运行、未下载任何模型**；Star / Fork / 贡献者等数字为 2026-11-27 快照，会随时间变化。

## 什么时候会再看

- 想研究**把「动态壁纸 + 桌面角色 + 本地 LLM / 生图 / 生视频」做成一个 Electron 应用**的工程组织方式时；
- 想参考**「完整版剥离云端与商业素材后开源」**这一做法、以及**素材 / 代码 / 模型三层许可如何分别声明**时；
- 想找**全本地、不联网的数字人 / 桌面伴侣**参考实现（或反过来，评估这类应用需要准备的组件与算力）时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [Chaty](Chaty-把本地开源模型用起来的私有桌面应用.md)：两者都把**本地开源模型塞进一个桌面应用**（聊天 / 生图 / 语音）；Chaty 是「私有本地模型工作台」（六类用途、GGUF / MLX），本篇是「AI 桌面伴侣 + 动态壁纸」，定位不同但**「本地优先 + 自备模型」的取舍一致**。
- [qwen-image-local](qwen-image-local-在8GB显卡上本地跑Qwen-Image的桌面工具.md)：那份是**专门在 8 GB 显存上跑 Qwen-Image-2.1 的 Windows 桌面工具**；本篇的本地生图用的正是 **Qwen-Image-2.1（stable-diffusion.cpp）**——可对照「单一生图工具」与「把生图作为子能力的桌面应用」两种形态，**两者都受 Qwen Research License 非商用约束**。
- [VoiceStudio](VoiceStudio-全本地运行的AI语音工作室与ElevenLabs替代.md)：那份是**全本地 AI 语音（克隆 / 配音 / 听写）桌面 App**；本篇含**唤醒词 / 本地语音识别与合成 / 声音克隆**——可对照「专门语音工作室」与「桌面伴侣内嵌语音」两种做法。
- **相关对照**：[dsh-dafeiyu：桌面常驻的大鱼 DSH 伴侣，用原生窗口显示真实任务状态](dsh-dafeiyu-桌面常驻的大鱼DSH伴侣.md)——记录一个由 DeepSeek Harness（DSH）插件启动、随 DSH 一起退出的**桌面原生伴侣**：透明、无边框、始终置顶，用 DSH 会话事件显示思考 / 查找 / 修改 / 执行 / 验证 / 等待确认 / …。

- **同为“会说话、会动的 AI 虚拟伴侣”，平台与运行时不同**：[AIRI：自托管的 AI 虚拟角色与实时语音陪伴](AIRI-自托管的AI虚拟角色与实时语音陪伴.md) —— TooDesktop 走 Windows 单平台 Electron + 自带本地模型清单（Qwen / sherpa-onnx / llama.cpp / MiniMax H3），和壁纸 / 演出 / 角色生成绑在一起；AIRI 是 Web + Electron 桌面 + 实验性移动端的 pnpm monorepo，以 `stage-ui` / `core-agent` / `pipelines-audio` 为共享层，强调 WebGPU / 实时语音 / Live2D / VRM 与 Discord / Minecraft / Telegram 等外部集成。两者都把“长期记忆 + 语音 + 角色”当作核心，但 AIRI 是跨端“虚拟角色运行时”，TooDesktop 是桌面主题化陪伴应用；AIRI 的 README 还画了 Hosted backend 与订阅功能，“自托管”边界需另查。
- **同为“会说话、会动的桌面 AI 伴侣”，默认数据边界不同**：[OpenAmika：MekaHime 的开源 AI 伴侣与 Live2D 实时语音陪伴](OpenAmika-MekaHime的开源AI伴侣与Live2D实时语音陪伴.md) —— OpenAmika 是 Windows / Linux 的 Python 多进程栈（Flask-SocketIO Brain + FastAPI Speech + GPT-SoVITS + bge-m3 + Live2D），默认推荐 OpenRouter“半本地”、可切 Ollama 全本地，并带桌面宠物、Hermes / nanoMuse helper 与 Zigbee 智能家居；代码 MIT 但 Amika 角色 / 美术 / 声音 / 模型权重不开源（个人使用许可）。两者都把本地陪伴当卖点，采用前都要核清模型 / 素材许可与哪些数据会出本机。

## 参考来源

- 项目仓库与 README：https://github.com/tootxxg-crypto/TooDesktop ；README 原始文件：https://raw.githubusercontent.com/tootxxg-crypto/TooDesktop/main/README.md
- 许可证（MIT）：https://raw.githubusercontent.com/tootxxg-crypto/TooDesktop/main/LICENSE
- 第三方组件与模型许可：https://raw.githubusercontent.com/tootxxg-crypto/TooDesktop/main/THIRD_PARTY.md
- 元数据 / Release / 文件清单（ungh.cc 镜像）：https://ungh.cc/repos/tootxxg-crypto/TooDesktop 、https://ungh.cc/repos/tootxxg-crypto/TooDesktop/releases 、https://ungh.cc/repos/tootxxg-crypto/TooDesktop/files/main
- 徽章（许可 / Star / Fork / Issue / 贡献者 / 主语言）：https://img.shields.io/github/license/tootxxg-crypto/TooDesktop.json 等

以上信息核验于 2026-11-27。未 clone / 未编译 / 未安装 / 未运行。
