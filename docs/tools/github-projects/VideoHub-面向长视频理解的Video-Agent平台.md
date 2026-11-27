# VideoHub：面向长视频理解的 Video Agent 平台

> 一个可自部署的 Video Agent 平台，把长视频转成"**可检索、可追溯、可继续追问**"的结构化知识：分片上传 → 异步解析（ASR + OCR 的时序多模态 `VideoContext`）→ 证据约束的 `AgentLoop`（Planner → Executor → Critic）→ 带时间戳证据的结构化结论。**注意：用户原输入为 `dirge2024/VedioHub`，实际规范名为 `dirge2024/VideoHub`。**

- 状态：草稿
- 最近核验：2026-11-27（阅读了仓库摘要与元数据、`README.md`、`LICENSE`、文件清单（184 项），并择要读了 `extension/README.md`、`client/README.md`、`client/package.json`；**未 clone、未安装依赖、未启动中间件、未运行后端 / 前端 / 扩展、未上传或分析任何视频**）
- 适用范围：想做**长视频理解**并**自部署**的团队 / 个人。运行需 **JDK 21 + Node.js 22 + Docker Compose v2 + FFmpeg + Tesseract（`chi_sim` 与 `eng`）**；解析在线视频链接时**可选**安装 `yt-dlp`；需自备**外部 AI 服务凭证**（如硅基流动 `SILICONFLOW_API_KEY`）。

## 核心结论

**项目自述（事实）**：README 自称是**"面向长视频内容理解的 Video Agent"**，目标是把长视频**转化为可检索、可追溯、可继续追问的结构化知识**，并把设计概括为四层能力——

1. **可靠的视频任务链路**：前端按 **5 MB 分片上传 + 断点续传**（Redis 记录已完成分片，MinIO 存合并后视频）；**RocketMQ 异步削峰**（提交即返回任务 ID）；**Redisson 按「内容指纹 + 分析目标」加锁**拦截并发与重复消费；**用户级与全局令牌桶限流**；ASR 与模型调用采用**有限次指数退避重试**。
2. **时序多模态 VideoContext**：FFmpeg 将音频按 **60 秒切片**，同时用**场景变化检测抽关键帧**并 **30 秒保底采样**；ASR 与 OCR 用**独立有界线程池并行**、相邻画面**感知哈希去重**，语音区间 / OCR 文本 / 关键帧 / 时间戳合并为统一 `VideoSegment`。
3. **有证据约束的 AgentLoop**：Planner 拆解目标、Executor 产出固定结构的结论 / 证据 / 建议、Critic 检查目标覆盖与结构完整性与**时间戳证据**，不通过时**定向重新检索**；**自动模式路由**（通用 / 学习 / 审查 / 创作，路由不可用回退通用）；**AgentLoop 最多两轮**以约束延迟与 Token。
4. **长视频检索与断点恢复**：**每 5 分钟**生成片段摘要、关键词与 Embedding，**关键词匹配 + Qdrant 语义召回**取 TopK 原始证据；Qdrant / Embedding 不可用时**退化到本地关键词**；Checkpoint 以 **MySQL 为恢复真源、Redis 为热缓存**；前端经 **SSE** 接收阶段，失败消息写独立失败主题与失败任务表、可由管理接口重新投递。

**我的判断（未经实测）**：这是一个**完成度较高的全栈工程样板**（Java / Spring Boot + Vue 3 + RocketMQ / Redis / MySQL / MinIO / Qdrant + FFmpeg / Tesseract + LangChain4j / DeepSeek），README 的四层叙述能对应到 `server/` 里的 `AgentLoopService`、`LongVideoContextService`、`VideoAnalysisConsumer`、`QdrantVectorStore` 等实现，**架构自述的可信度较高**。但它**创建仅约 3 个月、贡献者 1 人**，属于**早期个人项目**；实际解析效果**取决于所选模型与算力**（README 自身就提到默认 LLM 变更、历史示例模型已被服务商禁用），且**处理受版权约束的视频（尤其从 B 站 / YouTube 抓取）存在明显的版权与合规边界**——**均未实测、效果与成本未验证**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | **`dirge2024/VideoHub`**（**用户原输入为 `dirge2024/VedioHub`，实际规范名为 `dirge2024/VideoHub`**） |
| 描述（原文） | "一个面向长视频内容理解的 Video Agent 平台。" |
| 许可证 | **MIT**（`LICENSE` 1,068 B，`Copyright (c) 2026 dirge2024`） |
| 默认分支 | `main` |
| 创建 / 最近推送 / 更新 | **2026-08-17 创建**；`pushedAt` **2026-10-07**；`updatedAt` **2026-11-11**（2026-11-27 核验） |
| 关注度 | **93 Star / 9 Fork / 0 关注**；**0 开放 Issue**；**贡献者 1 人**（2026-11-27） |
| Release | **未核实**（发布端点请求失败） |
| 体积 | **184 个文件**（2026-11-27） |
| 主语言 | 顶层单语言占比约 **64.8%**（元数据口径）；README 技术栈以 **Java 21 / Spring Boot** 为主 |
| 形态 | **浏览器扩展（`extension/`）+ Vue 3 前端（`client/`）+ Spring Boot 后端（`server/`）** 的一体化平台 |

## 功能与形态

**产品形态**：一个工作台。用户登录后上传视频并管理解析任务；选视频 + 输入分析目标，可**手动选分析模式或交给 Agent 自动判断**；工作台展示**结构化结论、时间戳证据、执行计划、阶段轨迹与质量评估**，并支持**基于同一视频继续追问**（追问历史经 Redis 保存，模型结合多轮上下文作答）。README 另提到一个 **Demo 模式**：打开前端 `?demo` 用内置示例数据、不依赖后端。

**四类结构化产物**（按模式）：通用模式出**结论与建议**；学习模式出**大纲、自测题与易错点**；审查模式**定位逻辑漏洞与存疑结论**；创作模式**提取爆点、标题与口播脚本**。

**技术栈（README 表格）**：Web 层用 **Vue 3 / Vite / SSE / Marked**；API 层用 **Java 21 / Spring Boot 3.5.9 / Undertow / MyBatis-Plus**；异步与缓存用 **RocketMQ 5.3.4 / Redis 7.4 / Redisson**；数据与存储用 **MySQL 8 / MinIO / Qdrant**；视频与 AI 用 **FFmpeg / Tesseract / LangChain4j / DeepSeek / TeleSpeechASR / BGE-M3**；部署用 **Docker Compose**。

**浏览器扩展（`extension/`，README 自述为"骨架版"）**：MV3、侧边栏（登录 / 提交 / 进度三态），复用后端 Spring Boot 服务，自身是"瘦客户端"。能力包括：一键抓取当前标签页视频链接（**B 站视频页、B 站短链 `b23.tv`、YouTube `watch` / `shorts` / `live` / `embed`、`youtu.be`**，识别不了时手动粘贴兜底）；分析目标 + 模式（`AUTO` 先调路由接口、失败回退通用）；**SSE 实时阶段进度**（五阶段时间线）；结果结构化渲染；结果里的 `[00:30]` **时间戳可点击跳转到视频对应位置**；401 自动回登录态、SSE 断线指数退避重连最多 3 次。README 明说**暂不支持**：网页端分片上传本地文件、追问、`b23.tv` 短链时间戳跳转、表格与嵌套列表的 Markdown 渲染。**需 Chrome 114 或更高版本**。

**前端（`client/`，Vue 3）**：含视频上传、Agent 分析、证据查看与继续追问。开发服务器默认经 Vite 代理访问后端 `http://localhost:9090`；后端地址不同改 `VITE_DEV_PROXY_TARGET`，前后端分开部署设 `VITE_API_BASE_URL`。`package.json` 依赖 **vue ^3.5.24** 与 **marked ^17.0.1**，构建用 **rolldown-vite 7.2.5**，`type` 为 `module`（`client` 未命名、`private`）。

**本地运行要点（README）**：`cp .env.example .env` 并至少替换数据库 / Redis / MinIO / Qdrant 示例密码、设置 `SILICONFLOW_API_KEY`；`./scripts/dev-up.sh` 起中间件（默认只监听 `127.0.0.1`）；后端 `server/` 下 `./mvnw spring-boot:run`（默认 `http://localhost:9090`，健康检查 `/health` 返回 `{"code":0,...}`）；前端 `client/` 下 `npm ci && npm run dev`（`http://localhost:5173`）。README 记录默认 LLM 为 **`deepseek-ai/DeepSeek-V3.2`**，历史示例模型 **`deepseek-ai/DeepSeek-R1-Distill-Qwen-32B` 已被硅基流动禁用**（会返回 `Model disabled`），`LLM_TIMEOUT_SECONDS` 默认 `300`。目录结构：`client/`（Vue 工作台）、`server/`（Spring Boot API 与 Video Agent）、`rocketmq/`（Broker 配置）、`docker-compose.yml`、`.env.example`。

## 使用前需要注意

- **⚠️ 项目很新、单人维护**：2026-08-17 创建、`pushedAt` 2026-10-07、`updatedAt` 2026-11-11；**贡献者仅 1 人**、0 开放 Issue（2026-11-27）。属于**早期个人项目**，演进与长期维护存在不确定性。
- **⚠️ Release 未核实**：发布端点请求失败，**无法确认是否发布过版本 / 是否有二进制包**；从仓库看更像"以源码 + Docker Compose 自部署"的形态。
- **⚠️ 长视频理解依赖模型与算力**：默认走外部大模型（如 DeepSeek）与 ASR / OCR / Embedding，需自备 **API Key**；模型名与服务商策略会变（README 已记录历史模型被禁用）；处理长视频**耗时、耗 token、依赖较重的算力**，成本与效果需自行实测。
- **⚠️ 视频版权与合规边界**：扩展与 README 明确支持从 **B 站 / YouTube 抓取链接解析**（经 `yt-dlp`）。**下载并处理他人受版权保护的视频、或将其内容结构化成可检索知识，可能触及平台条款与著作权边界**——请自行确认来源合法性，仅处理你有权使用的素材。
- **⚠️ 自部署门槛不低**：需同时拉起 **MySQL / Redis / MinIO / Qdrant / RocketMQ** 等中间件，并保证 `ffmpeg`、`tesseract` 可在终端调用；README 的常见问题表已列出"命令不存在""401 / 模型不可用""镜像阻塞"等多类环境坑。
- **⚠️ 密钥只应留在本地**：README 明确密钥只保存在本地 `.env`，**不要提交到仓库**（仓库根目录含 `.env.example` / `.env.production.example` 模板，不是真实密钥）。
- **⚠️ 命名与品牌不一致，注意别找错**：仓库规范名为 **`VideoHub`**（用户原输入拼作 `VedioHub`）；而 README 里的产品品牌写作 **`DoVideoAI`**，Star History 图还指向第三方仓库 `Xiaoc7r/DOVideo-AI`。**三者不是同一处命名**，检索时需留意。
- **⚠️ 本笔记只读了文档**：**未 clone、未安装依赖、未启动中间件、未运行后端 / 前端 / 扩展、未上传或分析任何视频**；文中功能与流程均来自 README / `LICENSE` 等文件自述，**未逐一验证**。

## 什么时候会再看

- 想做**可自部署的长视频理解 / 视频问答**，并需要一套"**分片上传 + 异步削峰 + 幂等 + 断点恢复**"的完整工程骨架时。
- 想参考"**用时间戳证据约束模型结论**"（Critic 闭环、定向重检索）如何落到代码与服务时。
- 想参考"**时序多模态 `VideoContext`**"如何把 ASR / OCR / 关键帧按时间轴合并成统一可检索结构时。
- 想研究"**浏览器扩展作为瘦客户端、复用后端 SSE 与阶段时间线**"的接入方式时。
- 想对照库内其它"AI 看视频 / 视频 Agent"路线（见下）时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同属"把长视频拆成带证据的结构化知识"**：[rea-toon：用 AI 拆解学习短剧](rea-toon-用AI拆解学习短剧.md)——那篇是**给 AI Agent 用的短剧拆解工具**（输出学习 / 剧本 / 分镜页 + 开放格式 `VIDEO.md`，强调"点镜号可回放原片片段"的证据可核）；本篇是**平台化**的长视频理解（Planner / Executor / Critic 闭环 + 检索）。两篇都把"**每条结论绑定可核验证据**"当作核心约束，可对照**"技能 / 工作流"与"全栈服务"**两种实现路径。
- **同属"AI 视频 Agent"**：[baocut：带可编辑时间轴的 AI 视频 Agent](baocut-带可编辑时间轴的AI视频Agent.md)——那篇聚焦**剪辑 / 字幕 / 配音 / 口播**并以**可继续编辑的时间轴**为产物；本篇聚焦**理解 / 检索 / 追问**并以**结构化结论 + 证据**为产物。"改视频"与"读视频"是两条相邻但不同的路线。
- **同属"多模态视觉理解模型"**：[RelateAnything：实时开放词汇视觉关系预测的开源模型](RelateAnything-实时开放词汇视觉关系预测的开源模型.md)——那篇是**底层视觉关系预测模型**，本篇是**在其之上做编排与检索的应用平台**；可对照"**模型能力**"与"**平台工程**"的分工。

## 参考来源

- README（`README.md`，约 7,554 B；核验日期 2026-11-27）：https://raw.githubusercontent.com/dirge2024/VideoHub/main/README.md
- 许可证（`LICENSE`，MIT，1,068 B；核验日期 2026-11-27）：https://raw.githubusercontent.com/dirge2024/VideoHub/main/LICENSE
- 扩展说明（`extension/README.md`，约 2,185 B）与前端说明（`client/README.md`，约 224 B）：https://raw.githubusercontent.com/dirge2024/VideoHub/main/extension/README.md · https://raw.githubusercontent.com/dirge2024/VideoHub/main/client/README.md
- 仓库元数据（GitHub 摘要 + ungh 规范名）：https://ungh.cc/repos/dirge2024/VideoHub
- Star / Fork / 关注 / 开放 Issue / 贡献者 / 创建与推送时间 / 默认分支 / 语言占比：GitHub 内嵌数据与 shields.io 徽章交叉核对（2026-11-27）；**Release 端点请求失败，数量未核实**
- 文件清单（184 项）：仓库 `main` 分支文件树（2026-11-27）

以上信息核验于 2026-11-27。仓库内容与 Star 数可能变化。**未 clone、未安装依赖、未启动中间件、未运行后端 / 前端 / 扩展、未上传或分析任何视频**；文中能力与流程描述均来自 README 与仓库内文件，**未逐一验证**。
