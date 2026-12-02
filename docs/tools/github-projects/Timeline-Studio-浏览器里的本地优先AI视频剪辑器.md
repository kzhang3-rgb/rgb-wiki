# Timeline Studio：跑在浏览器里的本地优先 AI 视频剪辑器

> 记录这个"**把剪辑时间线搬进浏览器**"的项目：它把 CapCut 式多轨时间线、WebGPU 本地 AI（配音 / 配乐 / 字幕 / 修复 / 数字人）和 Agent Skill 拼在一起；仓库名是 `ai-video-editor`，项目自称 **Timeline Studio**。也记下三个使用前要点：**MIT 不覆盖第三方模型**、**含去水印与数字人（deep synthesis）能力**、以及**它是近月高速迭代的新项目**。

- 状态：草稿
- 最近核验：2026-11-24（阅读 `main` 分支 `README.md` 英文全文 + 文件清单（953 项）与顶层文档、根 `LICENSE`、ungh.cc / shields.io 元数据、Release 列表；**未 clone、未 `npm install`、未运行、未上传任何素材、未调用任何 AI 功能**）
- 适用范围：**浏览器**（现代 Chromium；重 AI 功能建议 WebGPU；PWA 可安装）；开发态需 **Node.js 20+**；另有**云端 Anna edition**（工程自动存 Anna 云存储）

## 核心结论

**项目自述（事实）**：描述为 `Open-source, local-first video editor where creators and AI agents edit the same real timeline.`——**创作者与 AI Agent 在"同一条真实时间线"上剪辑的本地优先视频编辑器**；README 标题为 **"Timeline Studio — Browser AI Video Editor"**（即项目名 Timeline Studio，仓库名 `ai-video-editor`）。

**五个最该记住的点：**

1. **本地优先、跑在浏览器里**：CapCut 风格多轨时间线（连续主 Visuals 轨 + 定时画中画 Overlay 轨），**AI 推理在本地浏览器**（WebGPU / WASM / ONNX），支持**确定性离线导出**（WebCodecs MP4/WebM，预览与导出共用几何），有 MediaRecorder 兜底。
2. **AI 能力覆盖剪辑全链**：多语 TTS 配音（中英 Hojo TTS Light 80M / 英 Kokoro 82M / 浏览器 Piper 多语）、本地 AI 音乐（Stable Audio 3 Small Q4 ONNX）、自动字幕（Whisper small q8 ONNX）、智能取景（YOLOS tiny + MODNet）、**AI 修复（MI-GAN 去水印 / 去物 + NanoVSR 4× 修复）**、人声分离、**数字人（JoyVASA + LivePortrait）**。
3. **模型双源分发**：浏览器 AI 模型在 **Hugging Face 与 ModelScope 双镜像**，中文界面 / 境内会话优先 ModelScope、其余优先 Hugging Face，首个可用源会被记住并可自动回退；缓存身份跨源共享。
4. **内置 Agent Skill**：`skills/edit-timeline-studio/`，面向 **Codex / Claude Code / Copilot / Gemini CLI**；提供 **headless 命令运行器**（`npm run agent -- project.inspect / project.run / project.render` 等，事务化、支持 dry-run 与幂等 ID）与**浏览器 WebMCP 集成 21 个工具**；强调**保留可编辑的 `.timeline` 工程作为真相源**，而非只返回一段不可编辑的渲染成品。
5. **明确的技术与研究取向 + 免责声明**：README 单列 **"Responsible use of deep synthesis"**——只能用自己或已获授权的人脸、不得伪造 / 冒充；且**明确声明 MIT 不自动覆盖第三方模型 / 权重 / 数据集 / 字体 / 素材**（另见 `MODEL_LICENSES.md`）。

**我的判断（未经实测）**：这是"**把重度 AI 工作负载压进浏览器本地**"的一条较激进的路线——用 WebGPU + ONNX + WebCodecs 把配音 / 配乐 / 字幕 / 修复 / 数字人都放进客户端，**对隐私（不上传素材到剪辑后端）与离线能力是加分项**，对机器（WebGPU / 显存 / 浏览器版本）则是硬门槛。**Agent 集成做得比多数同类深**（可编辑工程 + headless 命令契约 + WebMCP），适合"让 Agent 在真实时间线上动手"这一取向。但要留意：**它是 2026-07 才创建、近月高速迭代的新项目**（30 天内发布 30+ Release、1,008★ 但贡献者仅 6）；**含去水印与数字人 / 换脸能力，属 deep synthesis 敏感类**；**MIT 只覆盖其自研源码，第三方模型 / 权重 / 字体 / 素材各自另有许可**。所有功能与描述**均照录 README，我未 clone、未安装、未运行**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [MartinDelophy/ai-video-editor](https://github.com/MartinDelophy/ai-video-editor) |
| 描述 | `Open-source, local-first video editor where creators and AI agents edit the same real timeline.` |
| 项目名 | **Timeline Studio**（README 标题）；另有云端 **Anna edition**（<https://anna.partners/store/@martindelophy/timeline-studio>） |
| 官网 / 在线版 | <https://video-editor.ai-creator.top/>（Live Demo）；Hugging Face Space：<https://huggingface.co/spaces/haixin/timeline-studio> |
| 许可证 | **MIT**（根 `LICENSE`，1,070 字节）；**README 明说 MIT 不自动覆盖第三方模型 / 权重 / 数据集 / 字体 / 素材**，另见 `MODEL_LICENSES.md`（9,059 字节） |
| 主语言 | **JavaScript 77.2%**（shields.io `languages/top`，2026-11-24）；文件构成 953 项中 `.js` 350、`.mp3` 130、`.md` 76、`.ts` 64、`.jsx` 59、`.webp` 59、`.py` 42 |
| 技术栈 | **浏览器前端**（JavaScript / TypeScript / JSX）+ **WebGPU / WASM / ONNX** 本地推理 + **WebCodecs** 合成导出；PWA；`netlify.toml` 部署（含跨源隔离头） |
| 关注度 | **1,008 Star / 138 Fork / 7 关注**（ungh.cc，2026-11-24）；shields 报 1k Star / 138 Fork |
| 开放 Issue / 贡献者 | **3 开放 Issue**、**6 贡献者**（shields.io，2026-11-24） |
| 维护状态 | **2026-07-09 创建**；`pushedAt` 2026-11-22、`updatedAt` 2026-11-24（ungh）——**高频迭代中** |
| 默认分支 | `main` |
| 发行版 | **≥30 Release**（ungh 上限，属下界；最新 **`v1.0.12`**，2026-11-09）——30 天内发布 30+ 版本，节奏很快 |
| 体积 | **953 文件**（ungh 文件清单，属下界）。目录：`src`=422、`public`=290、`apps`=70、`scripts`=59、`skills`=49、`docs`=28；顶层含多语言 `README.md`(19.5 KB) / `README.zh-CN.md`(16.9 KB) / `CONTRIBUTING.md` / `MODEL_LICENSES.md` / `ROADMAP.md` / `netlify.toml` |

## 使用前需要注意

- **⚠️ 敏感类别：含去水印（MI-GAN）与数字人 / 换脸（deep synthesis）能力**：本篇**只记录元数据与结构，不作使用建议**；README 自带的 "Responsible use of deep synthesis" 要求只能用自己或已获授权的人脸、不得伪造 / 冒充，**相关法律与平台规则责任由使用者自负**。
- **⚠️ MIT 不覆盖第三方模型 / 权重 / 数据集 / 字体 / 素材**：README 明确声明这些**始终受各自上游许可约束**，**再分发或商用前须先读 `MODEL_LICENSES.md`**（含 Stable Audio / 各 TTS 声模 / ONNX 模型等）；模型卡还标注"**混合上游许可**"。
- **⚠️ 新项目 + 高频迭代 + 贡献者少**：**2026-07 创建**、30 天 30+ Release、**1,008★ 但仅 6 贡献者**——API、工程格式（`.timeline`）与功能都可能变动，**长期可用性无承诺**。
- **⚠️ 本地优先 ≠ 零门槛**：重 AI 工作流**需要 WebGPU**（显存 / 浏览器版本有要求），首次运行**需下载数十至数百 MB 的模型**；云端 **Anna edition 会把工程与素材存入 Anna 云存储**，"本地优先"只对本地 / 自托管模式成立。
- **⚠️ README 含社群与商业语境**：有微信反馈群、Discord、Trendshift、Star History 与 Tool Index 徽章，另有 Anna 平台入口；**这些是推广语境，不等于功能承诺**。
- **⚠️ 快速迭代期文档与实际可能不同步**：本笔记只读了 `main` 的英文 `README.md` 与文件清单，**未读中文 README 全文、未读 `MODEL_LICENSES.md` / `ROADMAP.md` 细节**。

## 什么时候会再看

- 想找一个"**在浏览器里本地跑 AI、素材不上传**"的视频剪辑器时
- 想参考"**把可编辑工程当真相源、让 Agent 在真实时间线上动手**"（headless 命令契约 + WebMCP）的做法时
- 想对照其他"AI 视频 / 剪辑"类项目时（见"相关笔记"）

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [Concat](Concat-本地优先的开源跨平台视频剪辑器.md)：同为**本地优先的剪辑器**，但 Concat 是**桌面原生（Rust）+ MCP / JSON-RPC 可脚本化**、AGPL-3.0；本篇是**浏览器 + WebGPU 本地 AI**、MIT——可对照"原生桌面"与"浏览器内 AI"两条路线。
- [baocut](baocut-带可编辑时间轴的AI视频Agent.md)：代表作"**带可编辑时间轴的 AI 视频 Agent**"，与本篇"Agent Skill + 可编辑 `.timeline`"取向最接近，可对照两者的 Agent 交互与产物形态。
- [capcut-cli](capcut-cli-直接读写剪映草稿的命令行剪辑工具.md)：走"**直接读写剪映草稿**"的 CLI 路线，与本篇"自建工程格式 + 自建时间线"是两种不同思路。
- [OpenMontage](OpenMontage-把AI编码助手变成视频制作工作室.md)、[adu-motion-video](adu-motion-video-阿杜的AI剪辑模板技能与MotionGit开放格式.md)、[video-shotcraft](video-shotcraft-用Remotion做电影感产品宣传片的视频技能.md)、[autoclip](autoclip-把一个链接剪成多平台短视频的桌面工具.md)：同为"**让 AI / Agent 做视频**"的技能或工具，可放在一起比较各自切入的工作流。
- [openmotion](openmotion-复刻参考视频的开源动效视频工作室.md)：同为"**由 Agent 驱动的视频创作**"，那篇是**以复刻参考片为目标的全栈工作台**（Studio + 后端 + 队列 + 云端 MCP + 素材库），本篇是**浏览器内、以可编辑时间线为中心的剪辑器 + Agent Skill**；可对照"**整栈工作台**"与"**本地优先浏览器剪辑器**"两种落地形态。
- [neonclipping](neonclipping-贴链接本地剪出带字幕竖屏短视频.md)：同为**本地优先、素材不上传的视频工具**，那篇是**自动挑高光 + 竖屏切片的一条龙本机服务**（启发式 + 本地小模型，AGPL-3.0）；本篇是**可反复改的浏览器多轨时间轴**。可对照"**跑完即交付**"与"**人工精修工程**"。

## 参考来源

- GitHub 仓库：<https://github.com/MartinDelophy/ai-video-editor>
- 在线编辑器：<https://video-editor.ai-creator.top/>
- 元数据来源：ungh.cc（`repos` / `releases` / `files`）与 shields.io 徽章，均于 2026-11-24 核验
