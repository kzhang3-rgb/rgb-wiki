# dsh-imagegen：DSH Web GUI 的 AI 生图插件

> 记住三点：它是 **DeepSeek Harness（DSH）Web GUI** 里的一枚**生图插件**（文生图 / 图生图 / 无限画布 / 电商套图 / 提示词反推 / 画廊）；接 **OpenAI 兼容**的 Images API 与 Chat Completions（示例提到 `gpt-image-2`）；历史与画廊数据存在**宿主侧**并支持**跨设备接续**。

- 状态：草稿
- 最近核验：2026-12-01（阅读 `main` 分支 `README.md`、`LICENSE`、文件清单（284 项）、ungh.cc / shields.io 元数据；**未 clone、未安装、未运行**）
- 适用范围：**DeepSeek Harness（dsh）** 的 Web GUI 插件，需已安装 DSH 与 **Node.js 20+**；用 `dsh plugin --profile web add @dickpy/dsh-imagegen` 装入；生图能力取决于所配置的上游渠道

## 核心结论

**事实：**
- 仓库 `dickpy/dsh-imagegen`；description 为 `DSH (DeepSeek Harness) Web GUI AI image generation plugin: text-to-image & image-to-image via OpenAI-compatible endpoints (gpt-image-2), with shared cross-device history.`
- README 自述：**"在 DeepSeek Harness 里，生成、编辑、管理，一站完成。"**；安装需 **DeepSeek Harness + Node.js 20+**，命令为 `dsh plugin --profile web add @dickpy/dsh-imagegen`，装后重启 `dsh web`，侧边栏出现「生图」入口。
- **核心功能**（README 表）：**无限画布**（把提示词、参考图与生成节点连成流程）· **提示词反推**（图 → 可生图提示词）· **电商套图**（商品参考图 → 主图 / 卖点图 / 场景图）· **文生图 / 图生图** · **对话与 Agent**（在 DSH 对话里调用生图、继续编辑）· **画廊与历史**（管理结果、模板、标签，跨设备接续）。
- **模型配置**：在「设置 → 生图配置」添加渠道，填 API 地址与密钥、检测并选择生图模型；README 列出支持 **OpenAI 兼容 Images API / Chat Completions**，以及 **xAI Grok、Google Nano Banana、Seedream、Qwen-Image、GLM-Image、MiniMax、Cloudflare Workers AI（实验）** 等预置渠道，也可手动添加兼容模型。
- **尺寸语义**：GPT Image 2 及以上按「比例 + 清晰度」发送实际像素（如 16:9 的 2K 为 2560×1440、4K 为 3840×2160；方图 4K 受上限约束为 2880×2880）；超过 2K 的输出 README 标注为**上游实验能力**。
- **遮罩局部编辑**：把遮罩导出为透明 PNG 发给支持原生遮罩的 OpenAI 兼容 `images/edits`；**不支持该字段的模型会明确报错，不会静默忽略**。
- **数据与安全**：API 请求经 **DSH 宿主转发**，密钥保存在本机设置中、不暴露给浏览器；历史 / 画廊 / 画布 / 图片保存在 **`~/.dsh/dsh-imagegen/`**；另有**可选**的「可信远程 WebUI」（默认远程浏览器只能看脱敏设置，开启 `remoteAccess: trusted-host` + `--trusted-host <域名>` 才放开管理）。
- README 提到**内置技能**（文本润色、图片描述、内容抽取、提示词反推）与**可安装外部技能**：外部"重任务技能"会启动**具有本机文件读写与命令执行能力的无头 Agent**，README 提示运行前先核对来源与权限。
- 许可 **Apache-2.0**；主语言 **TypeScript 68.0%**。

**判断：**（我的评估，未实测）
- **它把"生图"做成 dsh 里的一块内置工作台，而不是又一个独立出图 App**：canvas + 画廊 + 历史 + 参数记忆 + 多模型对比都长在宿主 Web GUI 里，且数据落 `~/.dsh/dsh-imagegen/`；对已经在用 dsh 的人，这是"**在同一个界面里出图并接回会话**"的路线。
- **它是"渠道聚合器"而非"模型"**：本身不产图，价值在于把一堆 **OpenAI 兼容 / 预置厂商**渠道统一到一套参数与交互下（连遮罩、分辨率、watermark 这类细节都按模型能力区分）。**实际能力完全取决于你配的渠道**。
- **复杂度偏高、依赖宿主**：README 极长且细节密集（多模型对比、遮罩、海报编辑、远程 WebUI、技能权限等）；同时它对 **DSH 宿主的版本与接口**有依赖（更新、远程信任、profile patch 语义都写得很细）。**README 越长，越提示"给它配错一步就可能对不上"**（个人判断）。
- **可信度：** README 写得很实（明确标注哪些是上游实验能力、哪些会明确报错、哪些数据留在本机）；但本文**未 clone、未安装、未运行、未配任何渠道、未出任何图**，所有功能描述均来自 README 与元数据。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [dickpy/dsh-imagegen](https://github.com/dickpy/dsh-imagegen) |
| 描述 | `DSH (DeepSeek Harness) Web GUI AI image generation plugin: text-to-image & image-to-image via OpenAI-compatible endpoints (gpt-image-2), with shared cross-device history.` |
| 许可证 | **Apache-2.0**（`LICENSE` 为完整 Apache-2.0 文本；README「许可证」指向本文件） |
| 主语言 | **TypeScript 68.0%** |
| 技术栈 | TypeScript / Node.js ≥ 20、pnpm；DSH Web GUI 插件（`dsh plugin --profile web add`）；上游为 **OpenAI 兼容 Images API / Chat Completions**（含多厂商预置渠道）；数据目录 `~/.dsh/dsh-imagegen/` |
| 关注度 | **216 / 24 / 1**（ungh.cc，Star / Fork / Watcher）；shields 报 **Star 216、Fork 24、license Apache-2.0、last-commit last sunday、created-at august** |
| 开放 Issue / 贡献者 | **4 开放 Issue、7 贡献者**（shields） |
| 维护状态 | **2026-08-15 创建**；`pushedAt` **2026-11-29**（`updatedAt` 2026-11-30） |
| 默认分支 | `main` |
| 发行版 | **30**（ungh 快照，最新 **`v1.11.0`**，2026-10-29） |
| 体积 | **284** 文件（ungh 文件清单，属下界；目录分布：`src` 125、`docs` 78、`scripts` 66、`.github` 5） |

## 功能与形态

- **生成**：文生图 / 图生图，支持多张结果、比例与清晰度、任务队列、历史恢复、全屏预览、多模型并列对比；结果卡片可「继续编辑 / 重新生成 / 重试」。
- **无限画布**：图片、文本、生成配置、文件节点可连线；图片节点可标注、移除背景、拆分图层；内置海报编辑（可编辑文字与 Logo，最长边上限 4096 像素，合成在本地完成）。
- **提示词反推**：图 → 具体提示词（镜头 / 光线 / 材质 / 配色 / 风格），三档长度、三种语言，可加约束；需一个**能读图的聊天模型**。
- **电商套图**：从商品参考图生成主图、卖点图、场景图等成套素材，主图可作一致性参考。
- **画廊与历史**：提示词模板库（内置五个来源）+ 标签 / 收藏；历史分组（对比 / 迭代链 / 套图）、分页、搜索筛选、生图统计分享。
- **渠道**：OpenAI 兼容 Images API / Chat Completions + xAI Grok、Google Nano Banana、Seedream、Qwen-Image、GLM-Image、MiniMax、Cloudflare Workers AI（实验）等预置；支持 `modalities.output` 等三种能力标记探测。
- **技能**：内置轻量技能（润色 / 图片描述 / 内容抽取 / 提示词反推）与可安装外部技能（外部"重任务技能"会起无头 Agent）。
- **远程访问（可选）**：默认远程只读脱敏设置；`remoteAccess: trusted-host` + 宿主 `--trusted-host` 才放开整块工作台。

## 使用前需要注意

- **⚠️ 依赖宿主与版本**：要求已装 **DeepSeek Harness** 与 **Node.js 20+**；README 提到更新机制与宿主版本相关（如需 DSH `0.2.2-rc.3` 的 `pnpm.mjs` 修复、桌面端更新接口从 1.8.2 起才有），**DSH 处于 developer preview，宿主接口变动可能影响插件**。
- **⚠️ 实际出图能力取决于你配的渠道**：插件本身不产图，所配上游若能力 / 返回格式不同，图生图、尺寸、遮罩等表现会不同；README 明确"不同服务商的图生图、尺寸与返回格式可能不同，请确认所选模型实际支持的能力"。
- **⚠️ 会把提示词 / 参考图发给上游**：README 明写"生图与图生图会把提示词或参考图发送给所配置的上游服务"，**敏感内容按服务商政策处理**；生图也消耗上游 API 额度。
- **⚠️ 外部技能权限较大**：README 提示外部"重任务技能"会启动**可读写本机文件、执行命令**的无头 Agent，**运行前先确认技能来源与输入可共享**。
- **⚠️ 开启远程管理等于放开整块工作台**：README 明确"开启远程管理会向受信任浏览器开放整个生图工作台，包括配置密钥、生成、上传、技能运行和插件更新"——**只授权可信用户，并保留反向代理认证**。
- **⚠️ 密钥与数据本机化但需自管**：API 密钥存于本机 DSH 设置、请求经宿主转发；历史 / 画廊 / 画布 / 图片在 `~/.dsh/dsh-imagegen/`，**长期保留、不按条数或时间自动清理**，删除需自己动手。
- **⚠️ 本文未做任何实测**：**未 clone、未安装、未运行、未配置任何渠道、未生成任何图片**；渠道清单、交互细节与安全边界均来自 README 与元数据。
- **⚠️ README 中的徽章与相对图片链接均改写成纯文本或 https 绝对链接**，关注度数据为 **2026-12-01 快照**。

## 什么时候会再看

- 已在用 **dsh Web GUI**，想把**文生图 / 图生图 / 画布 / 历史 / 跨设备接续**做进同一个界面、并接回会话时。
- 想接入**多家 OpenAI 兼容或厂商生图渠道**、用一套交互统一管理（含遮罩、分辨率、多模型对比）时。
- 想研究"**一个较重的 DSH Web 插件**"如何组织渠道探测、设置卡、宿主转发与远程信任（含 `cordis.patch.yml` 配置语义）时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **它就是给这个宿主写的插件，宿主见本篇**：[deepseek-harness：DeepSeek 开源的 Agent 框架](deepseek-harness-DeepSeek开源Agent框架.md)——那是官方自己做的插件化 Agent 框架（底层 Cordis）；本篇是跑在它 Web GUI 之上的一枚生图插件。
- **同属"DSH 图像类插件"，定位不同**：[dsh-pixluna：把 PixLuna 图片能力移植成 DSH 插件的图像工具](dsh-pixluna-把PixLuna图片能力移植成DSH插件的图像工具.md)——那是**从图源"取图"**的轻量工具（Koishi 插件移植，命令改造成模型工具）；本篇是**"按提示词生成 / 编辑图"**的重型工作台（画布 + 画廊 + 多渠道 + 宿主转发）。可对照"**取图**"与"**产图**"两类。
- **收录它这类插件的目录**：[dsh-plugins-store：DSH 插件市场](dsh-plugins-store-DSH插件市场.md)——那是"有哪些 DSH 插件"的目录；可对照"**有哪些插件**"与"**这一枚怎么做**"。
- **同一件事（节点式 AI 生图）的两种形态**：[ComfyUI：节点式扩散模型 GUI 与推理后端](ComfyUI-节点式扩散模型GUI与推理后端.md)——ComfyUI 是**面向扩散模型本体的通用节点工作流**；本篇是**长在 DSH 会话里的生图工作台**（对外调 API）。可对照"**跑模型的工作流引擎**"与"**聚合渠道的宿主插件**"。

## 参考来源

- 仓库主页与 README（核验日期 2026-12-01）：https://github.com/dickpy/dsh-imagegen
- 许可证文件：`LICENSE`（Apache-2.0）；第三方模板见 `THIRD_PARTY_NOTICES.md`
- 元数据：ungh.cc（repos / files / releases）与 shields.io 徽章，2026-12-01

以上信息核验于 2026-12-01：上述功能、渠道清单与安全边界均来自 README 自述，Star / Fork / 时间可能变化。**未 clone、未安装、未运行、未审计源码**，文中功能与技术栈除 README 明确表述外均为文件清单推断或元数据，未经实测。
