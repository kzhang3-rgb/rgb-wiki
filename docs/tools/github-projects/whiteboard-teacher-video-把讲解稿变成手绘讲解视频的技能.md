# whiteboard-teacher-video：把讲解稿变成「手绘会动」讲解视频的技能

> 记录一个**把讲解稿变成「手绘会动的画面」讲解视频**的中文技能包（`liangdabiao/whiteboard-teacher-video`）：和普通 AI 生视频工具最大的差别是**画面不是模型生成像素，而是代码逐笔绘出**（rough.js 手绘线条）——所以**零生图 API 成本、改一句只重渲受影响片段、成片确定性可校验**。三条先记住：**引擎不在仓库里**（`setup` 时从上游 `sitor-ai/frametell` 拉 `packages/engine`，约 16MB，**AGPL-3.0-only**）；**依赖真实安装约 130MB / 10 个 npm 包**，前置要 Node ≥ 22.19 + Git + 本机 Chrome/Edge + Python；**核心纪律是页面代码必须是「时间的纯函数」**。未安装、未运行、未生成任何视频。

- 状态：草稿
- 最近核验：2026-11-27（阅读 `main` 分支 README 全文（414 行）、`SKILL.md`（7,090 字符）、`LICENSE`、`package.json`、文件清单（60 项）与 ungh / shields 元数据；**未 clone、未安装引擎与依赖、未跑 `setup`、未生成任何视频、未审计脚本**）
- 适用范围：**给 AI 编码 / 工作台助手用的技能包**（README 称"直接给链接给你的 AI 即可"）；前置 **Node.js ≥ 22.19 · Git · Chrome 或 Edge · Python 3.9+**；全程本地渲染，不依赖生图 API

## 核心结论

**一句话定位（README）**：**"图文讲解视频 skill —— 把讲解稿变成「手绘会动的画面」讲解视频。图形由代码逐笔绘出、文字逐字写出、讲到哪画到哪。五套风格可选，本地 Chrome 渲染，零生图 API 成本，任何改动秒级重渲。"**

**① 它和 AI 生视频工具的根本差别：画面来自「代码逐笔绘制」，不是模型生成像素。** README 用一张对照表给出：

| | AI 生视频工具 | 本 skill |
| --- | --- | --- |
| 画面怎么来 | 模型生成像素 | **代码逐笔绘制**（rough.js） |
| 改一句话 | 整段重生成 | 只重渲受影响片段（**几秒**） |
| 画面质量 | 随机、有抖动 | **确定性**（同一时刻渲染两次像素一致） |
| API 成本 | 按次付费 | **零**（只付 TTS 的钱） |
| 能嵌真实数据 | 难 | 任意数字 / 图表 / 代码 / 真实网页截图 |

**② 核心原理是「整片 = 时间的纯函数」。** `ENGINE.renderAt(t)` 渲染第 `t` 秒的画面，与之前播放过什么无关。由此得到四个能力：**分段缓存（key = sha1(引擎 + 该页代码)）→ 改一页只重渲受影响片段**；**12 个浏览器并行渲染**；**预览可瞬移到任意时刻**；**确定性校验（两次渲染比对像素）**。`SKILL.md` 把配套纪律写成红线：**页面代码禁止 `Math.random()` / `Date.now()` / CSS transition / rAF**，随机必须走 `PV.rng(seed)`、时间一律用 `P.c(i)` / `P.cw(i,'词')`。

**③ 引擎不在 skill 包里，是运行 setup 时从上游 sparse checkout 取的。** 引擎有 **16MB / 38 万个文件**（主要是展开的 three.js），打进来会让分发变重，因此 setup 用 `git clone --filter=blob:none --no-checkout --depth 1` + `sparse-checkout set packages/engine` 只取引擎那一个目录（不下载上游几百 MB 的 electron 与桌面端）。**上游是 `sitor-ai/frametell`（Sitor Team，AGPL-3.0-only）**；README 强调引擎作为**独立进程**被调用，**用本 skill 产出的视频不构成衍生作品**，但**不要把引擎源码复制进闭源项目**（会让项目整体变 AGPL）。

**④ 依赖真实安装、约 130MB / 10 个 npm 包。** `npm install` 自动获取：`ffmpeg-static`（80MB，音视频编码）、`lxgw-wenkai-webfont`（30MB，中文霞鹜文楷字体）、`playwright-core`（13MB，**只驱动本机已装 Chrome/Edge，不含浏览器**）、`katex`（公式）、`roughjs`（手绘线条引擎）、`simple-icons` / `@iconify-json/logos`（品牌 logo）、三个字体包。README 说明**一律真实安装到 `<skill>/node_modules`、不做复用链接**（复用要建 junction，会形成目录环）。对照上游 frametell 原版：**590 个包 / 1.3GB / 24 分钟 → 本 skill 10 个包 / 约 130MB / 1–3 分钟**。

**⑤ 工作流是五步，产物是「一个文件夹 + 纯文本代码」。** `ftnew.py` 建项目 → 编辑 `script.js`（口播）+ `pages/pNN.js`（每页画面）→ `ftvoice.py` 配音（→ `audio/` + `voice.js` + `字幕.srt`）→ `ftcheck.py` 质检（lint + 每页拼图，**必须用 Read 打开 `out/snap/pNN.jpg` 逐页看**）→ `ftrender.py` 渲染（产物：成片 mp4 有 / 无字幕两版 + `字幕.srt` + 每页拼图）。**配音后端**：`edge`（默认，免费；README 称 2026-10-22 已把 helper 从旧域名 `speech.platform.bing.com` 改走 `api.msedgeservices.com`）、`apiz`（apiz.ai 付费备选）、`user`（自备音频）。

**⑥ 五套风格 + 29 个组件 + 竖屏 / 字幕。** 在 `script.js` 的 `META.style` 改一个词即换风格，页面代码不动：`study`（默认，安静书卷）、`whiteboard`（白板马克笔逐笔画出）、`chalkboard`（深绿板岩粉笔）、`warm-story`（暖色扁平插画）、`tech-dark`（石墨深色青色强调）——**换的不只是配色，构图节奏与动画语法一起换**，每个风格包带一份 `GRAMMAR.md`。内置 **29 个可复用组件**（柱 / 线 / 雷达 / 仪表 / 矩阵图表、流程图、终端、卡片、对话框、3D 点云）、KaTeX 公式、品牌 logo、真实网页截图窗口、`--portrait` 竖屏（1080×1920）、自动 SRT 字幕、`P.cw(i,'词')` 音画对齐。

**⑦ 性能与节奏建议：「先出粗片，再打磨」。** README 本机实测（8 页 / 87 秒片）：首次安装约 2–4 分钟、配音 26 句约 1.5 分钟、质检约 1 分钟、首次渲染（12 worker）约 2 分 45 秒、**改单页后缓存命中约 1 分钟**、`--fps 24 --skip-subs` 快版约 1 分 40 秒；**从建项目到第一条成片约 15 分钟**（大头是写页面代码的人力）。因缓存机制，改一页只重渲约 1 分钟，所以"**粗片先交付 → 收反馈 → 再迭代**"几乎零成本。仓库另附一条真实成品源码 `assets/example-relativity/`（87.6 秒 / 8 页 / 1920×1080）。

**⑧ 已知限制（README 列）。** 不做写实照片 / 三维实拍风格（那是生图工具的领域）；不自动配乐（`page.sfx` 能做但要自备音频）；**逐句合成配音 → 整页语调略不连贯**（要连贯需火山 / ElevenLabs 的字级时间戳方案）；**建议 ≤ 12 页**（每页都要写代码）。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [liangdabiao/whiteboard-teacher-video](https://github.com/liangdabiao/whiteboard-teacher-video) |
| 描述（API） | "MG动画视频skill, 抖音爆款Vibe知识大赏知识短片，自动配音效，一键出片。图文讲解视频 skill —— 把讲解稿变成「手绘会动的画面」讲解视频。图形由代码逐笔绘出、文字逐字写出、讲到哪画到哪。五套风格可选，本地 Chrome 渲染，零生图 API 成本，任何改动秒级重渲。" |
| 许可证 | 仓库自有部分 **MIT**（`LICENSE`，Copyright (c) 2026 liangdabiao；**但 shields / GitHub 报 `not identifiable by github`**，因文件附了第三方组件说明段）；**运行时引擎 `sitor-ai/frametell` 为 AGPL-3.0-only**（不随仓库分发） |
| 主语言 | shields 顶层语言 **Python 66.6%**（`scripts/` 为 Python，画面 / 配置为 JS） |
| 关注度 | **588 Star / 76 Fork / 0 关注**（ungh，2026-11-27）/ **597 Star / 77 Fork**（shields 同期）；**0 开放 Issue、贡献者 1 人**（shields） |
| 创建 / 最近推送 | **2026-10-16 创建**；`pushedAt` **2026-11-08**、`updatedAt` 2026-11-25 |
| 默认分支 / Release / 文件数 | `main`；**0 Release**（tags 端点 404，tag 总数**未核实**）；**≥60 个文件**（ungh 下界） |
| 前置依赖 | **Node.js ≥ 22.19 · Git · Chrome 或 Edge · Python 3.9+** |
| 外部依赖 | 引擎从上游 `sitor-ai/frametell` sparse checkout 取 `packages/engine`（约 16MB，**AGPL-3.0-only**）；npm 10 包约 130MB；TTS 默认 `edge`（免费），可选 `apiz` / 自备音频 |
| 相关仓库（作者自述） | 重大升级版 `liangdabiao/whiteboard-teacher-video-motion`、更简洁版 `liangdabiao/whiteboard-explainer`；上游引擎 `sitor-ai/frametell` |
| 产出物 | 成片 mp4（有 / 无字幕两版）+ `字幕.srt` + 每页拼图；项目是**纯文本代码 + 音频的普通文件夹**，无二进制工程格式 |

## 使用前需要注意

- **① 未 clone / 未安装 / 未生成任何视频。** 本笔记仅阅读 README 全文、`SKILL.md`、`LICENSE`、`package.json`、文件清单与元数据；**未跑 `setup`、未真正安装引擎与 130MB 依赖、未渲染任何片、未审计脚本**；流程、性能数字、成本与案例均来自 **README / `SKILL.md` 自述，本笔记未独立验证**。
- **② 它只是"图纸"，真正干活的是引擎（AGPL-3.0-only）。** 仓库**不含引擎源码**，`setup` 时才从 `sitor-ai/frametell` 拉取。**用本 skill 产出的视频不构成衍生作品**，但**把引擎源码复制进闭源项目会让项目整体变 AGPL**；README 建议需要非 AGPL 方案就另寻引擎或找 Sitor Team 取商业授权。
- **③ 许可证标识不一致。** 仓库自有部分 `LICENSE` 写明 **MIT**，但 **shields / GitHub 报 `not identifiable by github`**（文件里混了第三方组件说明段）。**复用 / 分发自有部分前请自行确认授权范围**；引擎另受 AGPL 约束。
- **④ 前置门槛不低，且必须装真依赖。** 要 **Node ≥ 22.19 + Git + 本机 Chrome/Edge + Python**；`setup` 会真拉 16MB 引擎、真装约 130MB 依赖（其中 ffmpeg 80MB、中文字体 30MB）；README 明确**依赖不共享、必须各项目真装**（否则 junction 成环、产生删不掉的目录）。
- **⑤ 用之前要守「时间纯函数」红线。** 页面代码**禁用 `Math.random()` / `Date.now()` / CSS transition / rAF**——破坏这条，分段缓存、并行渲染、确定性校验会全部失效；随机要走 `PV.rng(seed)`。
- **⑥ lint 全绿 ≠ 画面对，这条最不能省。** README 反复强调：`lint` 只管出界 / 重叠 / 字号 / 密度等硬错误，**构图、文字被色块盖住、图形是否符合本意、NaN 静默消失它都不管**；`ftcheck.py` 出拼图后**必须用 Read 工具逐页打开 `out/snap/pNN.jpg` 看**（README 举例：p07 lint 报 0 错误，但"微秒"被荧光笔完全盖住，只剩一个红色「7」）。
- **⑦ 几个"不报错但画面不对"的高频坑（README 列）。** 文字居中不给 `w` 时 `x` 是左边缘不是中心；`P.check` / `P.cross` 第三参数是**尺寸**不是配置对象（传对象会 `NaN`）；`liveRough` 回调参数别叫 `R`（会被覆盖）且 `R` 只有 `box/circle/line/path`；`lint` 报出界而坐标看着没问题多半是相机 `P.push` 放大造成（换 `P.pan`）；`P.mark()` 荧光笔会盖住文字（高度给字号 0.4 倍、放在基线下方）。
- **⑧ 极新、单一贡献者。** **2026-10-16 创建 + 0 Release + 1 位贡献者 + 588 Star**（核验于 2026-11-27）；README 未列第三方长期使用记录，**"高 Star" 与 "成熟" 不是一回事**。
- **⑨ 产出的可行性仍是"自述"。** 五套风格的观感、性能数字、零成本结论、"音画对齐"效果均来自 README / `SKILL.md`；**本笔记未复现任何一支片子**。

## 什么时候会再看

- 想参考"**把讲解稿 / 脚本变成手绘动画讲解视频**"的完整工程链路（口播 + 逐页画面代码 + 配音 + 质检 + 渲染）时。
- 想抄"**用时间纯函数 + 分段缓存把渲染变快、让'改一页只重渲一页'成立**"这套工程纪律时。
- 想研究"**零生图 API 成本**"的路线——画面全部由代码（rough.js + KaTeX + 截图）确定性绘制，而不是交给生图 / 生视频模型时。
- 想对照"**做讲解 / 科普视频**"这条赛道上的几种形态时（见下"相关笔记"）。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同为"白板 / 手绘动画"，产线完全不同**：[srt-whiteboard-animation：把 SRT 字幕做成白板手绘动画的技能](srt-whiteboard-animation-把SRT字幕做成白板手绘动画的技能.md)——那篇是**字幕驱动的生成式笔迹**（OpenCV + 分区遮罩 + stream 落墨，画面靠渲染像素）；本篇是**代码逐笔绘制 + 确定性渲染**（rough.js，整片是时间的纯函数）。一个"**生成式落墨**"、一个"**代码确定性绘制**"，可对照两种把画面"画出来"的路子。
- **同属"用代码 / 帧帧确定性渲染的动画"，侧重不同**：[manim：数学动画引擎](manim-数学动画引擎.md)——那是通用**数学动画引擎**（Python 定义场景 / 对象 / 动画，逐帧确定性渲染）；本篇是**面向讲解视频的技能包**（JS 写页面 + 内置 29 组件 + 五风格 + 配音 / 字幕全链）。可对照"**编程动画框架**"与"**端到端讲解视频 skill**"。
- **同属"给编码助手一套视频技能 + 代码渲染"**：[video-shotcraft：用 Remotion 做电影感产品宣传片的视频技能](video-shotcraft-用Remotion做电影感产品宣传片的视频技能.md)——那篇用 **Remotion（React）** 做**多风格镜头库**的产品宣传片；本篇用 **frametell / rough.js** 做**单一"手绘讲解"隐喻**。可对照"**镜头配方库**"与"**单一视觉隐喻 + 组件库**"，以及两者都把渲染交给自己可控的代码而非生图 API。
- **同一位作者（`liangdabiao`）的另一种视频技能，路线相反**：[Seedance 真人感分镜生成器：把故事做成"真人实拍质感"AI 短剧的技能包](seedance-storyboard-generator-realman-真人实拍质感AI短剧分镜技能.md)——那篇走**生图 / 生视频模型 API**（依赖即梦 CLI，按积分计费，追求"真人实拍质感"）；本篇走**代码确定性绘制**（零生图成本、可重渲）。同一作者给出的两条对照路线。
- **同属"给编码助手的中文教学内容生成技能"，产物形态不同**：[aetherviz-master：把任意教学主题变成 3D 交互教学网页的 Claude 技能](aetherviz-master-把教学主题变成3D交互教学网页的Claude技能.md)——那篇把教学主题变成**单页 3D 交互网页**（Three.js + SVG，产出 HTML，靠 CDN 运行）；本篇把讲解稿变成**手绘动画讲解视频**（rough.js 代码逐笔绘制 + 配音 + 字幕，产出 mp4）。可对照"**做成可交互网页**"与"**做成视频**"两条教学产物路线，且两者都是"技能定义 + 代码确定性绘制、零生图 API"。

## 参考来源

- 仓库主页与 README（核验日期 2026-11-27）：https://github.com/liangdabiao/whiteboard-teacher-video
- 技能定义：`SKILL.md`（7,090 字符，含 frontmatter、引擎契约与红线）；依赖清单 `package.json`（10 包）；许可证 `LICENSE`（MIT，含第三方组件说明段）
- 上游引擎：https://github.com/sitor-ai/frametell（Sitor Team，AGPL-3.0-only）；作者其他版本：https://github.com/liangdabiao/whiteboard-teacher-video-motion 、 https://github.com/liangdabiao/whiteboard-explainer
- 示例源码：`assets/example-relativity/`（87.6 秒 / 8 页，仓库内）；B 站效果示例（README 列，如《GPS 是怎么工作的》《勾股定理证明》《财务报表解释》）：https://www.bilibili.com/video/BV1yYJ46PE5R/
- 元数据（Star / Fork / 创建与推送时间 / 默认分支 / Release 数 / 文件数；tags 404）：ungh.cc 镜像与 shields.io，2026-11-27

以上信息核验于 2026-11-27：Star / 版本可能变化。**未 clone、未安装引擎与依赖、未跑 setup、未生成任何视频、未审计脚本**；**流程、性能数字、成本与案例均为 README / `SKILL.md` 自述，本笔记未独立验证**；`LICENSE` 为 MIT 但 shields / GitHub 报 `not identifiable`，运行时引擎为 **AGPL-3.0-only**。
