# posewear（衣姿 PoseWear）：12 个视觉参考图库 + 浏览器无限画布 AI 创作台

> 给绘画、摄影与 AI 生图准备的视觉参考库与浏览器创作台：**12 个精选图库 · 5,700+ 条参考素材 · 中英双语提示词 · 打开即用、零账号、零订阅**。纯静态（原生 JS + Python 构建 + Cloudflare Pages），静态图库之上叠了 PureRef 风格无限画布、2–4 图同屏对比、画师级大图检视、Gesture 速写计时器、BYO-Key 云端生图 / 本机 ComfyUI / 只读 stdio MCP 三条生图路径。

- 状态：草稿
- 最近核验：2026-12-29（读 `main` 分支 `README.md`（13,188 B）、`LICENSE`、`package.json`、`mcp/README.md`、`docs/image-relays.md`、文件清单（约 139 项）、ungh 与 shields 元数据）
- 适用范围：想找服饰 / 姿势 / 人像 / 场景参考，或想参考「静态图库 → 无限画布创作台 → 多协议 BYO-Key 生图 + MCP 只读选图」这一整套前端形态时。**未 clone、未安装、未运行、未浏览图片、未调用任何 AI 协议**。

## 核心结论

- **一句话定位**：**衣姿 PoseWear**（`atuizz/posewear`，<https://posewear.pages.dev/>）——把 12 个上游图库（ギア @giaaibusi 的姿势 / 深度 / 服装 / 动画服装、@agi_aibusi 人像、CharaDB 发型、WaveSpeed 表情、Shisei 历代服饰 / 场景 / 光影 / 道具 / 家具）整理成一个有中英提示词、视角切换、色卡快筛与收藏的图库前端，再加一层**浏览器创作台**。
- **创作台是重点**：无限画布（参考卡 + 导演便签 + 语义贝塞尔连线 + 输出预览节点，成品回钉画布可当原图迭代）；造型方案保存（可保留姿势一键换角、JSON 备份）；2–4 图同屏对比（同步镜像 / 三分线 / Notan 三阶明度 / 剪影 / 线稿×深度卷帘）；全屏速写计时；生成记录存 IndexedDB（上限 200、ZIP 打包、参考溯源）。
- **三条生图路径**：① 浏览器 BYO API Key 直连 OpenAI（默认 `gpt-image-2.5-sunburst`）/ Gemini（nano-banana 2.1 / 3.1）/ 豆包 Seedream 5.5 / 5.0，6 组中转预设 + Web Worker 队列（每批最多并发 2 张）；② 本机引擎直连 ComfyUI 或 stable-diffusion.cpp（`sd-server`），随仓附 img2img / 深度 ControlNet / 三参考 Qwen-Image-Edit 工作流模板；③ 只读 stdio MCP 服务 + 选图 Skill，让 Codex / Claude 等 Agent 自己检索图库、挑机位、拼带图链的提示词。
- **授权分层**：代码 / 界面文案 / 构建脚本 MIT，但 README 额外写「不要使用 PoseWear 名称、不要冒充官方项目并注明来源」；**图片素材版权与代码许可完全独立**——姿势 / 深度 / 服装 / 动画服装归 ギア @giaaibusi，商用与转载前须联系原作者；人像是 CC0 虚构 AI 人像但原作者希望避免原样批量转载；历代服饰 / 场景 / 光影 / 道具 / 家具为 Shisei CC0。**仓库不含图片**（v1.0.0 声明），素材走 R2 或原站热链。
- **⚠️ 谨防冒充**：README 顶部 CAUTION 明确官方入口只有 `posewear.pages.dev` 与本仓库，**没有 Windows / Android 客户端、不在网盘分发安装包**；`posewear.cn`、`posewear.art` 等域名冒充官网、提供 exe / apk 或要求登录付费的均为假冒，勿下载、登录、付款、填 API Key。

## 项目信息

| 项 | 值 |
|---|---|
| 仓库 | `atuizz/posewear`（<https://github.com/atuizz/posewear>） |
| 在线体验 | <https://posewear.pages.dev/> |
| 描述 | 12 个视觉参考图库与浏览器无限画布 AI 创作台（5,700+ 素材、中英提示词、多图对比、ComfyUI & MCP） |
| 许可 | 代码 MIT（`LICENSE` 1,078 B，Copyright (c) 2026 PoseWear contributors）；素材见上，不随代码授权 |
| 技术栈 | 原生 JavaScript + Python 构建 + Cloudflare Pages（无框架、无前端打包器）；Node.js ≥ 22.12；shields 主语言 javascript 63.9%；`@modelcontextprotocol/server ^2.4.0`、`zod ^4.6.7`，dev 依赖 MCP client、playwright、wrangler |
| 关注度 | ungh：**2,815★ / 623 Fork / 9 watchers**；shields：**2.9k★ / 630 Fork / 1 open issue / 8 contributors** |
| 活跃 | 创建 2026-10-30（shields：october），推送 2026-12-22；默认分支 `main`；ungh 返回 **12 条 Release**（最新 v1.6.0，2026-12-03；疑封顶）；文件约 139 项 |
| 规模 | `src/app.js` 89 KB、`src/studio.js` 144 KB、`src/i18n.js` 163 KB、`src/canvas.js` 45 KB、`src/style.css` 178 KB、`build.py` 21 KB、`tests/` 有 v12–v18 及 studio / mcp / relay 回归 |

## 12 个素材库（README 表）

| 分组 | 素材库 | 规模 | 特点 |
|---|---|---|---|
| 姿态 | 姿势 · 深度姿势 | `288` × 2 | 同动作同机位成对联动，多拍摄角度，卡片翻面、同屏对比、卷帘叠加 |
| 人物造型 | 人像 · 表情 · 发型 | `1,499` / `95` / `122` | CC0 虚构人像脸模、ICT-FaceKit 情绪强度分级、多发色热链参考 |
| 服饰 | 服装 · 动画服装 · 历代服饰 | `1,407` / `1,760` / `57` | 真实色卡与单品筛选，日常穿搭 / 动画造型 / 历代传统服饰 |
| 环境与物件 | 场景 · 光影 · 道具 · 家具 | `64` / `50` / `32` / `41` | 机位 / 视角可选，补全构图背景、布光氛围、手持与陈设 |

表中数字相加为 5,703，与「5,700+」一致（README 自述口径，未逐项核实）。

## 创作台与浏览功能

- **无限空间画布**：滚轮居中缩放 35%–240%、拖拽平移、`0` 适配视野、一键整理、全屏专注；参考卡（人物 / 服装 / 姿势 / 独立发型 / 场景，支持本地上传与拖拽）标注发送序号与视角，可拖拽缩放、替换、切视角、镜像；双击空白加**导演便签**，开 `↳ 提示词` 实时注入；语义贝塞尔连线汇聚到随画幅变化的**输出预览节点**，成品回钉画布、多轮对比、一键当原图。
- **造型方案与导出**：保存命名方案（保留当前姿势一键换角、JSON 备份）；12 种画风、9 档镜头景别、负向避坑词；拼图直拷剪贴板 Copy PNG；Midjourney / SD·NovelAI / 结构化 JSON 导出。
- **大图检视与同屏对比**：`Z`/双击 2× 缩放、`H` 镜像、`G` 三分线与中心红轴 / 四分线、`B` 灰度与 Notan 三阶明度块面 + 5 枚 `#HEX` 自动取色板、`U` 纯 SVG 剪影轮廓（外链图零 CORS）、`V` 线稿×深度图卷帘；2–4 图同屏对比（全卡同步镜像 / 参考线）。
- **Gesture Studio**：基于当前筛选结果进全屏限时速写，`30s / 60s / 2m / 5m` 计时、`5 / 10 / 20 / 无限` 张、提示音、镜像 / 参考线 / 三阶明度 / 剪影 / 线稿深度切换，结束生成可点击回溯的练习回顾接触表。
- **生成记录**：成图存本机 IndexedDB（上限 200，侧栏最近 30），按试穿 / 生图筛选、按提示词 / 模型搜索、参考图溯源、单张下载与批量 ZIP（附提示词与参数）、重新生成、前后对比。
- **其它**：五语界面（简中 / EN / 日本語 / Tiếng Việt / Türkçe，独立于提示词语言）；`⌘K` 全局命令面板；`/` 搜索、`R` 随机、`T` 深浅、`L` 语言、`1–9` 切栏目；移动端 320px 适配；收藏 / 方案 / 画布布局 / 设置 / API Key 存 `localStorage`，清除站点数据即清空。

## 三种生图方式

- **云端 API Key（BYO）**：OpenAI（默认 `gpt-image-2.5-sunburst`，可选 `gpt-image-2.5-flare` / `gpt-image-2`）、Gemini（`gemini-nano-banana-2.1` / `3.1`）、豆包 Seedream `5.5 / 5.0`；6 组预设（OpenAI Images / xAI Grok / FLUX.2 / Qwen-Image / Gemini 中转 / 本机网关）；Web Worker 后台队列 FIFO、每批最多同时 2 张。
- **本机引擎**：直连本机 **ComfyUI** 或 **stable-diffusion.cpp（`sd-server`）**，图片不出本机；随仓附三种 API 工作流模板：`docs/comfyui/img2img-api.json`、`depth-controlnet-api.json`、`multi-ref-qwen-edit-api.json`。
- **AI 智能体（MCP）**：仓库内置只读 stdio MCP 服务与选图 Skill；README 示例 `codex mcp add posewear -- node "$PWD/mcp/server.mjs"`，之后可直接问「找一个侧面的坐姿，配一套春装，给我提示词和参考图链接。」四个工具：`posewear_list_collections`（12 库 ID / 三语名 / 可见条数）、`posewear_search_references`（按库与关键词，返回 ID、角度数、nextOffset）、`posewear_get_reference`（返回直链、提示词、详情页）、`posewear_compose_brief`（按传入顺序生成提示词与参考图清单）。默认读已发布公开目录，可用 `POSEWEAR_CATALOG_URL` 指向本地 / 自托管；**默认隐藏成人向素材**，部署者可设 `POSEWEAR_ALLOW_ADULT=1` 包含；密钥、上传照片、生成记录不进 MCP，CharaDB 走原站热链。

## 代理与中转协议（`docs/image-relays.md`）

- 本机预览与 Cloudflare Pages 部署自带转发代理 `functions/api/proxy.js`；只托管纯静态文件时，需选允许浏览器跨域直连的服务商。
- 协议差异：OpenAI Images 走 `/images/edits`（multipart，`image[]` 或 `image`；无参考图时自动改走 `/images/generations`）；JSON 模式走 `/images/generations`（`image` / `images` / `image_urls`）；Chat 模式走 `/chat/completions` 多模态（**须关闭本站代理**且服务商允许 CORS）；Gemini 走 `/models/<模型>:generateContent`；xAI Grok Imagine 为 JSON（最多前 5 张参考图）。OpenAI Images / JSON 可配像素尺寸或宽高比。
- 异步：服务商兼容 `/tasks/{id}` 时自动轮询，绝不重复提交。
- 页面提示「请勿将密钥填入网址」；刷新 / 关闭页面会中断本地任务，但服务商已受理的请求可能继续执行计费。

## 本地运行与开发

- 需要 **Node.js 22.12+**，无打包器与数据库：`git clone https://github.com/atuizz/posewear.git` → `cd posewear` → `npm ci` → `npm start` → <http://127.0.0.1:8787/>；浏览、收藏、复制无需账号与密钥。
- 测试：`npm run test:offline`（README：14 项套件，无需素材档案与外网）；`npm test`（完整全站回归）；`deps` 里还有 `python3 build.py` 构建、`wrangler` 部署脚本（需 staging 与 CSP 检查）。
- 当前发布版本 **v1.6.0（2026-12-03）**；v1.6.0 Release 自述 23/23 套件通过，与 README 的「离线 14 项」计数不同（仅记录，未核实）。

## 版本史要点（CHANGELOG / Release）

- v1.0.0（10-30）首个版本，声明仓库不含图片素材；v1.1.0（11-23）全站图片改 Cloudflare R2 分发、深度姿势改自存、生成记录支持 ZIP、代理放行自定义中转任意端口（内网地址仍拒）；v1.2.0 校正动画服装 1,320 → 1,760；v1.3.0→v1.3.1 回退代理「登记制」（此前未登记的自定义中转被 403）、图片缓存恢复一年 immutable、移除多层静默降级；v1.3.2 声明新增 `posewear.art` 克隆站冒充；v1.4.0 / v1.5.x / v1.6.0 持续迭代。

## 使用前需要注意

- ⚠️ **图片授权是本项目最大风险点**：MIT 只覆盖代码；姿势 / 深度 / 服装 / 动画服装来自 ギア @giaaibusi，README 明确「商用与转载前请联系原作者」；人像虽 CC0 但原作者希望避免原样批量转载；CharaDB 标签 CC0 但图片走原站热链；表情区头模 ICT-FaceKit 有独立版权。**商用、再分发、批量转载前必须自行核实**，不能把仓库公开当作素材可自由使用。
- ⚠️ **MIT 额外条件**：README 要求二开 / 自部署 / 商业运营时**不要使用 PoseWear 名称、不要冒充官方项目并注明来源**——属于商标 / 署名性质，与标准 MIT 不同，需留意。
- ⚠️ **冒充站点**：README 点名 `posewear.cn`、`posewear.art` 等域名是假冒、提供 exe / apk 或要求登录付费；官方无客户端、无收费套餐。只从 `posewear.pages.dev` 或仓库使用。
- ⚠️ **生成数据外发**：云端 API Key 模式下参考图（含上传照片）会发往所选服务商并按服务商计费；Key 存浏览器 `localStorage`（共享设备注意）；自填中转 / 自定义网关由用户自担信任。本机引擎模式才不出本机（但仍需给 ComfyUI / sd-server 配好模型）。
- ⚠️ **队列与计费**：刷新 / 关闭页面会中断未完成任务，但已提交服务商的请求可能继续计费；队列每批最多并发 2 张。
- ⚠️ **内容分级**：默认目录隐藏成人向素材；部署者可开 `POSEWEAR_ALLOW_ADULT=1`，自托管方需自控合规。
- ⚠️ **未核实项**：README 的 5,700+ / 各库数量、12 条 Release 是否为全部、v1.6.0 的 23/23 套件结果、`docs/image-relays.md` 与 `mcp/README.md` 的部分细节仅从文档读取，未运行验证。

## 什么时候会再看

- 需要服饰 / 姿势 / 人像 / 场景参考图，或想参考一个**把静态图库叠成创作台**的纯静态前端架构（无限画布 + 多图对比 + 生成记录 + 多协议中转）。
- 想对比「ギア 图库」在中文圈的不同二次分发形态（本仓 vs anhao 镜像 vs nvzhuang）。
- 想接入「Agent 自己选参考图并拼提示词」的只读 MCP 服务时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [ai-pose-gallery-zh：中文 AI 姿势参考图库](ai-pose-gallery-zh-中文AI姿势参考图库.md)——同为 ギア图库系 + 生图工作台：那篇是 `anhao/ai-pose-gallery-zh`（中文本地化镜像 + React 19 合成工作台 + 5 大 AI 协议 + ComfyUI 节点，MIT 仅护代码、含成人向素材默认隐藏）；本篇是 `atuizz/posewear`（原生 JS 纯静态、无限画布、BYO-Key 三协议 + 本机引擎 + 只读 MCP）。可对照「镜像工作台」与「无限画布创作台」。
- [nvzhuang：拍片哥女装 AI 服装参考图集与虚拟试穿](nvzhuang-拍片哥女装AI服装参考图集.md)——同属服装参考 + 生图：那篇是 2,727 套纯服装图集 + GoFrame 多模型换装后端；本篇含全品类 12 库并致谢 `paipiange/nvzhuang` 为灵感来源。
- [hanfu-pose：形与衣 · 汉服人物参考图库](hanfu-pose-汉服人物参考图库.md)——同为「参考图库 + 合成 / 创作工作台」，但本篇是多上游图库聚合 + 无限画布 + MCP，hanfu-pose 是汉服原创素材（CC BY 4.0）+ 直连 OpenAI 兼容接口；可对照「聚合图库台」与「单一主题原创库」。
- [agent-sprite-forge：给 Codex 的 2D 游戏精灵生成技能](agent-sprite-forge-给Codex的2D游戏精灵生成技能.md)——同为「用 AI 生图产出可复用视觉资产」：那边是游戏精灵与地图的生成管线（流水线型），本篇是参考图库 + 创作台（图库型）。

## 参考来源

- GitHub 仓库与 README：<https://github.com/atuizz/posewear>（`main` 分支，13,188 B）
- 在线体验：<https://posewear.pages.dev/>
- `LICENSE`（MIT，1,078 B）、`package.json`、`mcp/README.md`、`docs/image-relays.md`、`docs/comfyui/*.json`、Release 列表与 CHANGELOG（仅读部分，未逐一全文读）
- 元数据来源：ungh.cc 与 shields.io，2026-12-29 核验

以上信息核验于 2026-12-29：Star / 版本可能变化；**未 clone、未安装、未运行、未访问在线站、未浏览或下载图片、未调用任何模型或 MCP**。所有功能、命令、默认值与数字均来自 README / 文档与元数据。
