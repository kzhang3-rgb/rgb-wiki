# anhao/ai-pose-gallery-zh：中文版 AI 姿势·服装·人像三合一参考图库与合成工作台

> 记录的是 ギア（@giaaibusi）三大 AI 参考图库（姿势 / 服装 / 人像）的**中文本地化镜像**，并在此基础上叠加 **React 19 合成工作台**、**5 大 AI 图像协议直连**与一个**即插即用的 ComfyUI 自定义节点插件**。先记住三件事：**① 它不止是"静态画廊"**——GitHub API 描述仍写"零依赖静态画廊 · 1439 组 / 2878 张图片"，但 README（v2.0）实际是 6,162 条 / 12,022 张本地图 + pnpm/React 构建栈 + ComfyUI 插件；**② 许可证只护代码**——`LICENSE` 是 MIT，却明文限定**不覆盖** `img/`、`thumbs/`、`data/` 的图片与原始数据，shields 同期也报 not identifiable；**③ 含 18+ 内容**——README 自述有成人向素体姿势与性感/内衣穿搭，默认安全模式隐藏。另需注意它**与既有笔记 `paipiange/ai-pose-gallery-zh` 同名异主**，并非同一仓库。仅阅读仓库文件与元数据，**未 clone、未安装、未构建、未运行、未部署、未下载图片**。

- 状态：草稿
- 最近核验：2026-11-27（完整阅读 `README.md`（294 行）、`LICENSE`（1,615 字节）、`package.json`（1,167 字节）与文件清单前 80 行（全清单共 12,194 行，未整读）；采用已核实的 ungh 元数据与 shields 同期值；**未 clone、未安装、未构建、未运行、未部署、未下载图片、未调用任何 AI 模型**）
- 适用范围：前端工作台可**浏览器直接访问**在线演示，或本地 `pnpm dev` / `pnpm build` 构建；**ComfyUI 插件**需 ComfyUI 环境（复用其自带 `torch` / `numpy` / `Pillow` / `aiohttp`）；云端生图需自备 Gemini / OpenAI / 百炼 / 方舟的 API Key，或改接本地 ComfyUI。图库含 **18+ 内容**，不适宜者勿浏览

## 核心结论

**事实：** 本仓库（`anhao/ai-pose-gallery-zh`，README 自述为 v2.0）是 ギア（@giaaibusi）三大参考图库（姿势 / 服装 / 人像）的**中文本地化镜像 + React 合成工作台 + ComfyUI 原生节点插件**。README 自述规模为 **6,162 条中文参考数据 / 12,022 张本地高清图**（姿势 1,439 + 深度图 1,439 + 服装 ギア写实 1,407 + Shisei 中国历代 57 + 人像 1,499），另有 ギア动漫 1,320 + CharaDB 二次元服装 440 走**原站热链、仓库不存图**。GitHub API 描述仍是"中文版 AI 姿势参考图库 · 1439 组 / 2878 张图片 / 完整汉化 · **零依赖静态画廊**"，与 README 描述的 React 19 + TanStack Router + ComfyUI + 5 大 AI 协议**不一致**。`LICENSE` 为 MIT（Copyright (c) 2026 Anhao），但明文限定**仅覆盖源代码**（`index.html`、`scripts/` 的 Python、`_headers` 等），`img/`、`thumbs/` 图片与 `data/` 原始数据归原作者、不适用 MIT。README 自述含 **18+ 成人向内容**（全身单人・性感系、双人缠绵、内衣/性感穿搭），默认开启安全模式（SFW）隐藏。

**判断：**
- **描述 ≠ 实际，以 README 为准。** GitHub 描述是旧版 / 窄口径，把项目说成"零依赖静态画廊"已经不再成立——v2.0 是 pnpm + Vite + React 的构建栈，还带 Python 的 ComfyUI 插件。真正决定它能不能用的信息在 README，不在仓库描述。
- **图片版权是最大的不确定性。** 作者只对**代码**主张 MIT；图片与数据的权利取决于上游原创方（ギア @giaaibusi、CharaDB たき AI），README / `LICENSE` 都未给图片本身一个明确的开放许可，只声明"版权归原作者、禁商用、权利人异议即删"。商用或再分发前须自行核实。
- **热度高但成熟度低。** 近 9.4k Star，却 2026-10-27 才创建、**0 Release**；Star 数与生产可用性不是一回事。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [anhao/ai-pose-gallery-zh](https://github.com/anhao/ai-pose-gallery-zh) |
| 描述（API） | 中文版 AI 姿势参考图库 · 1439 组 / 2878 张图片 / 完整汉化 · 零依赖静态画廊 |
| 许可证 | **MIT**（`LICENSE` 1,615 字节，Copyright (c) 2026 Anhao）——但同一 `LICENSE` 明文限定**仅覆盖源代码**（`index.html`、`scripts/` 下 Python、`_headers` 等），`img/`、`thumbs/` 图片与 `data/` 原始数据（`pose.json`、`meta.json`）归原作者、**不适用 MIT、不得商用**；shields 同期报 **not identifiable by github**（因 `LICENSE` 带自定义前言），两源口径并列 |
| 主语言 | **TypeScript**（shields 顶层语言 **typescript 83.2%**）；另有 Python（`scripts/`、`comfyui_plugin/`）与少量 HTML |
| 关注度 | **9,372 Star / 2,397 Fork / 21 关注**（ungh，2026-11-27；shields 同期 stars 9.4k / forks 2.4k）；**15 开放 Issue、贡献者 8 人**（shields） |
| 创建 / 最近推送 | 创建 **2026-10-27**（12:24 UTC）；最近推送 **2026-11-25**（09:31 UTC；updated 2026-11-27） |
| 默认分支 / Release / 文件数 | `main` / **0 Release**（ungh releases 接口返回空；tag 总数未核实）/ **12,194 个文件**（ungh） |
| 根目录可见文件 | `LICENSE`、`README.md`、`__init__.py`、`components.json`、`_headers`、`.oxlintrc.json`、`.gitattributes`、`.gitignore`、`.assetsignore`、`comfyui_plugin/`、`data/`、`docs/`、`functions/`、`img/`（`img/` 下为大量图片文件）等；README 另列 `src/`、`scripts/`、`skills/`、`thumbs/`、`worker.ts`、`wrangler.jsonc`（未逐一在清单前 80 行中确认） |

## 功能与形态

- **三大参考图库**（前端页面 `/poses` `/costumes` `/portraits`）：姿势库含 4 大体系（全身标准 / 全身性感 / 上半身 / 双人缠绵）、26 动作分类、288 组、5 视角，支持 `[ 素体白模 | 深度图 (Depth) ]` 一键切换；服装库含 8 大类 + 86 个中文细节标签；人像库分正脸参考 893 / 造型氛围 606，4 种发长、51 种发型，含精选题集与热门榜单。
- **数据规模（README 自述）**：姿势 1,439（白模 2,878 张）+ 姿势深度图 1,439（2,878 张）+ 服装 ギア写实 1,407（2,814 张）+ Shisei 中国历代 57（227 视角，454 张）+ 人像 1,499（2,998 张）= **合计 6,162 条 / 12,022 张本地图**；另 ギア动漫 1,320 + CharaDB 二次元 440 共 1,760 条**只在原站在线加载，仓库与发布包不存图**。
- **三合一合成台（`src/`）**：React 19.3 + TypeScript 7 + Vite 8 (Rolldown) + TanStack Router/Query + Tailwind CSS 4 + shadcn/ui 构建；人像 + 服装 + 姿势组合配方、`1800×1200` Canvas 拼图导出、12 种画风预设、生图历史存 **IndexedDB**。
- **5 大 AI 协议直连**：Google Gemini、OpenAI GPT Image、阿里云百炼 Qwen、火山方舟 Doubao、**本地 ComfyUI**（`/upload/image` 上传 + 工作流占位符注入或节点自动识别 + `/prompt` 队列轮询）；README 强调生图请求由使用者自配的云 API 或本机 ComfyUI 执行。
- **ComfyUI 原生插件**（根 `__init__.py` + `comfyui_plugin/`）：提供姿势 / 服装 / 人像 / 三合一配方共 4 个节点（姿势与配方节点带 `use_depth` 开关），内置可视化弹窗选图器——README **一处写"6,162 条"、另一处写"4,785 张"**，两处口径不一致。
- **多语言界面**：中文（默认）/ English / ไทย，界面文案在 `src/i18n/locales/`，数据标签在 `data/i18n/<lang>/`，未翻译项回退为中文。
- **部署**：自带 `worker.ts` + `wrangler.jsonc` + `functions/api/proxy.ts`（同源 CORS 代理 `/api/proxy`），支持 **Cloudflare Workers / Pages**；README 自述仓库**约 1.1 GB、约 11,600 个文件、单文件 < 2 MB**（ungh 文件数为 **12,194**）。
- **Agent 技能**：`skills/` 下 9 个 `SKILL.md`（姿势 / 服装 / 人像检索技能，`references/catalog.csv` 用相对路径指向 `img/`）。

## 使用前需要注意

- **⚠️ 图片版权 / 授权不明，是本项目最大的不确定项。** `LICENSE` 只对源代码给 MIT，明确把 `img/`、`thumbs/`、`data/` 排除在外；README 声明原有姿势 / 服装 / 人像版权归原作者 **ギア（@giaaibusi）**、440 套二次元服装来源于 **たき AI（@taki_auto）的 CharaDB**（其标签为 CC0，但**图片禁止再分发、禁止用于真人或未成年人用途**）。README / `LICENSE` **未给图片本身一个明确的开放许可**，只写"禁止打包倒卖""有异议即删"。**商用或再分发前必须自行核实授权**，不能把"仓库公开"当作"可自由使用"。
- **⚠️ 含成人向（18+）内容。** README 自述图库包含 18+ 素体姿势（全身单人・性感系、双人缠绵）与内衣 / 性感穿搭参考，站点与插件**默认开启安全模式（SFW）屏蔽**，并写明"未成年人严禁解锁或访问"。在受限环境（学校 / 公司）打开仓库页或演示站前请自行评估。
- **⚠️ 仓库体积大、以图片为主。** README 自述约 1.1 GB、约 11,600 个文件（ungh 文件数 12,194），绝大部分是 `img/` 与 `thumbs/` 下的图片。**只想看图的话，用在线演示比 `git clone` 划算得多。**
- **⚠️ 极新 + 0 Release。** 2026-10-27 创建，核验当天（2026-11-27）仍有更新；ungh releases 接口返回空 → **0 Release**（tag 总数未核实）。近 9.4k Star 说明热度高，但**热度 ≠ 成熟**，接口、数据与目录结构都可能快速变化。
- **⚠️ 描述与 README 两套口径，别只看描述。** API 描述停留在"零依赖静态画廊 · 1439 组 / 2878 张"，而 README v2.0 已是 React 19 + ComfyUI + 5 大协议的大工程；"零依赖"与实际 pnpm/React 构建栈**不符**。
- **⚠️ 同名异主，勿混为一谈。** 存在另一个 `paipiange/ai-pose-gallery-zh`（既有笔记 `nvzhuang-拍片哥女装AI服装参考图集.md` 第 85 行引用，约 140 Star，自称"拍片哥 · AI 姿势参考库与生图工坊"）。二者 **owner 不同、不是同一仓库**，只是都建立在 ギア 的图库素材之上。
- **⚠️ 拿它出图 = 用你自己的凭证 / 算力。** 合成台要生图需自备各云厂商 API Key 或本地 ComfyUI，提示词与参考图会发往你配置的服务；README 声称平台不收集、不存储任何用户素材与结果，**但这是文档自述，我未审计代码验证**。

## 什么时候会再看

- 需要一批**中文标注的姿势 / 服装 / 人像参考图**做 AI 生图、绘画动作或穿搭参考时（尤其"白模 + 深度图"双视图适合接 ControlNet Depth）。
- 想参考**"图库本地镜像 + React 合成台 + ComfyUI 原生节点 + 多协议直连 + Cloudflare 静态托管"**这套组合如何组织成一个可复用工作台时。
- 想研究 **ギア（@giaaibusi）三大图库在中文圈的镜像 / 二次分发生态**，或核对"同名异主"仓库之间的关系时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同名异主对照**：[nvzhuang：拍片哥女装 AI 服装参考图集与虚拟试穿](nvzhuang-拍片哥女装AI服装参考图集.md)——那篇引用的是 `paipiange/ai-pose-gallery-zh`（另一个同名仓库，约 140 Star），与本篇 `anhao/ai-pose-gallery-zh`（9,372 Star）**owner 不同、不是同一仓库**；两库都以 ギア（@giaaibusi）的 1439 姿势 / 服装素材为上游，但一个是"服装图集 + 自建换装后端"，另一个是"三库镜像 + 生图工作台 + ComfyUI 插件"。
- **姿势控制对照**：[qwen21-nsfw-pose-skill：Qwen-Image 2.1 的本地姿势出图配方技能](qwen21-nsfw-pose-skill-本地NSFW姿势出图配方技能.md)——那边是"用 3D 人偶 + 姿势库脚本控制本地出图"的配方化技能，本篇是"提供姿势参考图、并可选接本地 ComfyUI 出图"的图库，可对照"姿势控制"的两种组织方式。
- **本地生图工具对照**：[qwen-image-local：在 8 GB 显卡上本地跑 Qwen-Image 的桌面工具](qwen-image-local-在8GB显卡上本地跑Qwen-Image的桌面工具.md)——本篇合成台可接"本地 ComfyUI"路线，那篇是能在小显存显卡上跑通这类开源图像模型的本地工具，"图库前端"与"本地引擎"互为上下游。
- **同为"参考图鉴 + 生图工作台"，授权与主题不同**：[hanfu-pose：形与衣 · 汉服人物参考图库](hanfu-pose-汉服人物参考图库.md)——本篇是 ギア三库的中文本地化镜像，**MIT 只护代码、图片与数据归原作者**；hanfu-pose 是汉服主题的原创素材（**CC BY 4.0**）+ 服装 / 发型头饰 / 姿势三库 + 浏览器直连自填 API 的组合工作台。hanfu-pose 的 README 致谢了 `ban-ge/ai-pose-gallery-zh` 与 Shisei，与本篇 `anhao/ai-pose-gallery-zh` 同名不同主，勿混。

- **同为 ギア图库系 + 生图工作台，镜像 vs 创作台**：[posewear：衣姿 PoseWear 视觉参考库与浏览器 AI 创作台](posewear-衣姿PoseWear-视觉参考库与浏览器AI创作台.md)——那篇是 `atuizz/posewear`：原生 JS 纯静态 + 无限画布 + 2–4 图对比 + BYO-Key 三协议 / 本机 ComfyUI / 只读 MCP，多上游图库聚合（同样 MIT 仅护代码、素材归原作者）；本篇是 `anhao/ai-pose-gallery-zh` 中文本地化镜像 + React 19 工作台 + ComfyUI 节点。两篇均以 ギア @giaaibusi 为上游，勿与 `paipiange/ai-pose-gallery-zh` 混淆。

## 参考来源

- 项目仓库与 README（v2.0）：https://github.com/anhao/ai-pose-gallery-zh
- 在线演示：https://ai-pose-gallery.anhao.app/
- 原始图库站点（README 列出）：https://ai-pose-gallery.pages.dev/ 、https://ai-pose-depth-gallery.pages.dev/ 、https://ai-costume-gallery.pages.dev/ 、https://ai-portrait-gallery.pages.dev/
- 上游素材来源：原作者 ギア（@giaaibusi）；二次元服装 CharaDB / たき AI（@taki_auto）
- 许可证：`LICENSE`（1,615 字节，MIT + 适用范围说明）
- 依赖与构建脚本：`package.json`（1,167 字节，v2.0.0）
- 元数据（Star / Fork / 关注 / 创建 / 推送 / 默认分支 / 文件数）：ungh，2026-11-27
- 补充指标（开放 Issue / 贡献者 / license / 顶层语言 / 最近提交 / 创建月份）：shields，同期

以上信息核验于 2026-11-27。本笔记仅阅读了 `README.md`、`LICENSE`、`package.json`、文件清单前 80 行与元数据；**未 clone、未安装、未构建、未运行、未部署、未下载图片、未调用任何模型**，功能、体积、版权与隐私表现均来自文档自述，实际行为未验证。
