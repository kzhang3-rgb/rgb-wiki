# article2media：把一篇文章或一条视频一键做成小红书图文、长图、公众号排版与口播视频的 Agent 技能

> 记录它到底是什么：一组**开源的 Claude Code / Codex Skill（同时是一个 Claude Code 插件）**，把"一个链接或一条视频"变成"能直接发的中文视觉内容"——但真正值得记的是它的三条设计主张：**能力拆成 11 个 skill、靠文件交接自由组合**；**"零 npm 依赖"，只靠 Node 22 + 一个 Chrome**；**每种产出都自动验收，不合格非零退出**。以及必须先看清的边界：仓库是 **MIT**，但**插画/漫画依赖付费 API 或 GPU、本地配音要 Apple Silicon**，示例内容版权归原作者。

- 状态：草稿
- 最近核验：2026-11-24（阅读 `main` 分支 README 全文约 33.6 KB、根目录 `LICENSE`、`main` 完整文件清单与 ungh.cc / shields.io 元数据、Release 列表；**未 clone、未安装、未运行任何 skill、未渲染任何产出**）
- 适用范围：**编码 Agent 的技能包**，宿主为 **Claude Code 与 Codex**（也打包为 Claude Code 插件）；运行环境为 **Node.js 22+ 与任意 Chrome/Chromium**（口播视频另需 ffmpeg）。产出面向**中文内容分发**：小红书图文、手机长图、公众号排版、竖屏口播短视频等

## 核心结论

**项目自述（事实）**：article2media 是一组"**开源 Claude Code / Codex Skill**"，同时也是一个 **Claude Code 插件**（README：`claude plugin marketplace add threerocks/article2media` + `claude plugin install article2media@article2media`）。一句话定位是"**把一篇文章或一条视频，做成能直接发的小红书图文、长图、公众号排版和口播短视频，并且知道哪一版效果更好**"。

**三条最值得记的点：**

1. **它确实是一个 Agent Skill，而且是"一拆十一"的复合技能包。** 由 **10 个独立能力**组成——文章抓取、视频转文字、改写（总结）、全文翻译、长图、卡片、公众号排版、口播视频、白板论证、漫画；再加一个总入口 `/article2media`（"11 个 skill 要装在同一个 skills 目录里"）。每个能力是一个独立 skill，**只靠工作目录里的文件交接**，可单独用、也可自由组合。仓库文件清单里 11 个 `skills/*/SKILL.md` 与共享引擎 `skills/article2media/engine/` 都在。
2. **"零 npm 依赖" = 根目录没有 `package.json`，只用 Node 内置能力 + 本地 Chrome。** README 徽章直接标 `npm dependencies 0`，原则栏写"**零依赖，本地优先**——只需要 Node 22 和一个 Chrome"；出图走 **CDP 驱动本地 Chrome**（`engine/scripts/lib/chrome.mjs`），不是 Puppeteer/Playwright。缺依赖（ffmpeg / 本地字体 / Whisper / VoxCPM2）时**降级或明确提示，不自动下载**。
3. **"自动验收"写进了每条产出路径。** 版面检查溢出/截断/重叠；**原文长图、原文卡片、公众号排版逐块读回比对——"改一个字就失败"**；翻译查块数与漏译；改写稿和原文逐项比对（数字有无出处、别人的文章有没有写成"我"、原文配图有没有用上）；视频审片查首句时长、画面静止、语速、字幕闪断与响度。**"不合格就以非零码退出。"**

**我的判断（未经实测）**：这是一个**单人主导的"能力密集型"技能包**（仓库归属个人账号 `threerocks`，许可证署名 `Copyright (c) 2026 LeiLiu`，贡献者 **1**），把"内容改写 + 多平台排版 + 配音成片 + 质量验收"整条流水线做进了 11 个 skill。它的卖点不在模型，而在**把能写成规则的校验都下沉到脚本**（自称小模型 Haiku 在规则层可追平 Opus，读者层约 Opus 的 88%）。**注意它是"编排层 + 渲染层"，不是"多模态大模型"**：文章抓取用 `r.jina.ai` / FxTwitter 等，视频字幕优先平台字幕、否则本地 Whisper，配音优先本地 VoxCPM2、否则 edge-tts/系统语音，插画/漫画**必须**外接 Codex CLI 或付费 OpenAI/Gemini key。**上述所有能力与基准均为 README 自述，我没有安装、没有渲染、没有复现任何一项。**

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [threerocks/article2media](https://github.com/threerocks/article2media) |
| 描述 | "把一篇文章或一条视频（抖音、B 站、YouTube，先转逐字稿）一键做成小红书图文、杂志长图、公众号排版和 AI 配音口播短视频的开源 Claude Code / Codex Skill。21 套主题，自动验收，零 npm 依赖。"（仓库 description） |
| 归属 | 个人账号 `threerocks`（非组织）；README 标注 formerly **article2img**；许可证署名 `Copyright (c) 2026 LeiLiu` |
| 许可证 | **MIT**（根目录 `LICENSE`，约 1 KB，`Copyright (c) 2026 LeiLiu`）。注：随包 6 款音色可随项目分发；**示例内容版权归原作者**、仅用于测试与演示（见"使用前需要注意"③） |
| 主语言 | **JavaScript 81.0%**（shields.io `languages/top`，2026-11-24；其余为 CSS / Python 等，未逐项核实） |
| 技术栈 / 内容形态 | Claude Code / Codex **Skill 包**（11 个 `SKILL.md`）· 共享引擎为 Node `.mjs` 脚本 + CSS 版式/主题 · **CDP 驱动本地 Chrome 出图** · 口播视频用 Python 脚本（`lib/video/py/*.py`）调 VoxCPM2/Whisper · 另有 `tests/` 自测矩阵与视觉回归基线、`.claude-plugin/` 市场清单 |
| 关注度 | **552 Star / 86 Fork / 1 Watcher**（ungh.cc，2026-11-24）；开放 Issue **2**、贡献者 **1**（shields.io，2026-11-24） |
| 维护状态 | **2026-11-08 创建**；ungh 报 `pushedAt` 2026-11-23、`updatedAt` 2026-11-23，`last-commit` 徽章 "yesterday"、`created-at` "november"（**非常活跃**） |
| 默认分支 | `main` |
| 发行版 | **5 个 Release**（ungh.cc，2026-11-24；未触上限 30，为准确值）：`v2.3.1`（最新，2026-11-11）· `v2.3.0` · `v2.2.0` · `v2.0.1` · `v2.0.0`。README 徽章与 CHANGELOG 亦标 `version 2.3.1` |
| 体积 / 目录 | `main` 分支 **219 个文件**；顶层：`skills`(166) · `tests`(22) · `.claude`(11) · `docs`(11) · `.claude-plugin`(3) · `scripts`(1)；根目录仅 **`.gitignore` / `CHANGELOG.md`(约 41.5 KB) / `CLAUDE.md`(约 13.8 KB) / `LICENSE` / `README.md`(约 33.6 KB)**——**没有 `package.json`**（零依赖的直接证据） |
| 官网 / 文档 | 无独立文档站；README 即主文档，另有 `docs/introducing-article2media.md` 与 `CLAUDE.md` |

## 它是不是一个 Agent Skill？目录结构与"11 个能力"

**是。** 它同时以三种形态分发：**Claude Code 插件**（`claude plugin marketplace add` + `install`）、**skills CLI**（`npx skills add threerocks/article2media -g -a claude-code -a codex -y`，支持 Claude Code 与 Codex）、**手动**（`git clone` 后把 `skills/` 同步到 `~/.claude/skills/` 或 `~/.agents/skills/`）。README 强调"**仓库根目录不是 skill 目录，需要同步整个 `skills/`**"，且"各能力的脚本都在 `article2media/engine/`，**至少装 `article2media` 加上你要用的能力**"。

**11 个 skill（10 个能力 + 1 个总入口）：**

| skill | 作用（README 口径） |
| --- | --- |
| `article2media` | 总入口：常用一键组合 + 共享引擎 `engine/` |
| `article-fetch` | 文章抓取（X 长文 / 网页 / 微信公众号 / 本地 Markdown） |
| `video-transcript` | 视频转逐字稿（抖音 / YouTube / B 站 / 本地音视频 / `.srt` / `.vtt`） |
| `article-rewrite` | 改写与总结（另含 `examples/content.json` 示例） |
| `article-translate` | 全文翻译（脚本逐块查漏译） |
| `long-image` | 手机长图（`--wide` 出 1200 宽双栏杂志版） |
| `image-cards` | 小红书 3:4 卡片（另有 4:5 / 1:1 / 9:16、一页看完 / 金句图 / 问答卡等轻形态） |
| `wechat-layout` | 公众号排版（可直接粘贴） |
| `explainer-video` | 竖屏口播视频（本地配音 + 逐字字幕 + 质检） |
| `logic-whiteboard` | 白板论证图 |
| `article-comic` | 黑白漫画 |

**目录形态**（每个能力 `skills/<名>/` 下含 `SKILL.md` + `agents/openai.yaml`（Codex 接入）+ `references/` + `scripts/`，脚本是"指向引擎的入口"）：

```
skills/
├── article2media/           # 总入口：SKILL.md、scripts/（batch / stats / fonts）、references/、engine/
│   └── engine/
│       ├── scripts/         # fetch / render / export / translate / illustrate / video / comic / doctor / batch / stats / fonts
│       │   ├── lib/         # chrome（CDP 驱动）、各版式、校验、media/（视频转逐字稿）、video/（配音、对齐、镜头、渲染、字幕）
│       │   └── py 或 lib/video/py/  # transcribe.py、asr_words.py、voxcpm_batch.py
│       ├── layouts/         # 各版式结构 CSS（card / long / wechat / video / comic / whiteboard…）
│       ├── themes/          # 主题 CSS + catalog.json + illustration-styles.json + caption-styles.json
│       └── assets/voices/   # 6 款随包音色（.wav + .txt）
├── article-fetch / video-transcript / article-rewrite / article-translate /
│   long-image / image-cards / wechat-layout / explainer-video / logic-whiteboard / article-comic
tests/                       # run-all.mjs、unit.mjs、visual.mjs + baseline/（视觉回归）、eval-score.mjs + model-eval.md（换模型回归）
docs/                        # README 用图、示例视频与音色试听、介绍文章
scripts/install.sh           # 依赖检查（只提示，不下载）
.claude-plugin/              # plugin.json、marketplace.json
```

**主题与音色**：`engine/themes/` 下为 **21 个主题 `.css`**（bento、brutal、cloud、collage、dopamine、earth、editorial、film、glass、guochao、memo、midnight、notebook、pixel、pop、prosperity、quiet、riso、shanshui、swiss、y2k），与仓库 description 的"**21 套主题**"一致；而 README 正文另称 `catalog.json` 列出"**13 套主推和 9 套经典**"（合计 22，**两处口径略有出入**）。随包**6 款音色**（`assets/voices/`，如 `news-man`、`northeast-guy`、`sweet-woman`）。

## "零 npm 依赖" 是怎么实现的

- **根目录没有 `package.json`、没有 `node_modules` 约定**（文件清单已核实），徽章与原则栏都宣称 `npm dependencies 0`。
- **出图不引第三方渲染库**：自己写 `lib/chrome.mjs`（约 12 KB）通过 **CDP（Chrome DevTools Protocol）驱动本机 Chrome** 渲染 HTML→图片，依赖的是浏览器本身而非 npm 包。找不到 Chrome 时可装 Google Chrome、`npx playwright install chromium`，或用环境变量 `ARTICLE2MEDIA_CHROME` 指定。
- **只靠 Node 内置能力 + 外部可选 CLI**：口播视频会调 `ffmpeg`；YouTube / B 站字幕与音频走 `yt-dlp`；本地识别/对齐走 `mlx-whisper`；本地配音走 `mlx-audio` + VoxCPM2。**这些是"可选、自动探测"的外部程序，不是 npm 依赖**，"缺了就降级或明确提示，不会自动下载或安装任何东西"。
- **字体本地化**：主题字体（约 **65 MB**）需**主动**运行 `scripts/fonts.mjs`（可加 `--mirror`）下载到本地缓存，之后出图不再联网；没装时版面检查会点名缺哪个字体。

## "自动验收"机制

README 对每种产出都给了一条验收线，**验收不通过以非零码退出**：

- **版面**：检查溢出、截断、重叠；每次渲染 **0 个版面错误**才算通过。
- **原文路径（一字不改）**：原文长图、原文卡片、公众号排版**逐块读回比对**，"改一个字就失败"。
- **翻译**：查块数、结构、漏译、数字是否逐块对应。
- **改写稿比对原文**：数字有没有出处、别人的文章有没有写成"我"、原文配图有没有用上、正文够不够厚、有没有重复。
- **视频审片**：首句时长、画面静止、语速（自称约 4.5 字/秒）、字幕闪断、成片逐帧的字幕丢帧与响度。
- **字体**：按家族检查，未加载的点名。

**回归测试体系**（`tests/`）：`run-all.mjs`（自测矩阵：11 个 skill 结构 + CLI 行为 + 各能力检查 + 示例 × 版式）、`unit.mjs`（离线单元）、`visual.mjs` + `baseline/`（**逐像素视觉回归**，需本地字体）、`eval-score.mjs` + `model-eval.md`（**换模型回归**：同一改写任务给不同模型打分）。README 称小模型 Haiku 在规则层可追平 Opus。

## 依赖哪些外部服务 / 可选外部程序

| 类别 | 具体 | 是否必需 |
| --- | --- | --- |
| 运行时 | **Node.js 22+、任意 Chrome/Chromium** | **必需** |
| 口播视频 | `ffmpeg` | 口播视频必需 |
| 抓取文章 | **`r.jina.ai`**、**FxTwitter**、**defuddle**（X 长文 / 网页 / 公众号正文提取） | 抓取能力用 |
| 视频字幕/音频 | **`yt-dlp`**（YouTube / B 站字幕与音频；抖音兜底） | 可选，缺则改用本地识别 |
| 语音识别 / 对齐 | **`mlx-whisper`**（本地 Whisper，Apple Silicon） | 可选，缺则用平台字幕或估算 |
| 本地配音 | **`mlx-audio` + VoxCPM2**（最自然，需 Apple Silicon）；降级为 **edge-tts** 或系统语音 | 可选 |
| 插画 / 封面插画 / 漫画 | **Codex CLI（`codex login`，用 ChatGPT 账号）** 或 **OpenAI / Gemini 付费 key**（一个用不了自动换下一个） | **插画/漫画必需**，图文产出不需要 |
| 繁简转换 | 字表取自 **OpenCC**（Apache-2.0） | 内置 |

> README 明确："**图文产出不需要付费 API**，只要 Node.js 22 和 Chrome"；**插画和漫画需要出图能力**；**本地配音最好的效果需要 Apple Silicon**。

## 使用前需要注意

**① 别把"零依赖"误读成"什么都不要"。** "零 npm 依赖"只保证**不用装 npm 包**；真正跑起来仍需要 **Node 22 + 一个 Chrome**，口播视频还要 **ffmpeg**；插画/漫画**必须**外接 Codex CLI 或付费 OpenAI/Gemini key；本地配音"最好的效果需要 Apple Silicon"。缺项时它**只提示不自动安装**，"缺了就降级或明确提示"——即**功能会静默降级**（例如没 Whisper 就按字数估算对齐、没本地配音就用 edge-tts）。我未安装，降级后的实际观感**未核实**。

**② 在 Codex 里用可能因沙箱失败。** README 明写："在 Codex 里用时，它默认的沙箱不允许启动 Chrome，出图命令会报'Chrome 意外退出'并说明原因"，需要**给出图步骤放行**（允许启动浏览器、写缓存目录）或在沙箱外运行。也就是说它需要**启动本地浏览器进程**——注意这会与机器上的 Chrome、你的浏览数据处同一台机器上（它用 CDP 起自己的实例）。

**③ 仓库 MIT，但"示例内容"版权不随 MIT。** 根 `LICENSE` 是标准 **MIT**（`Copyright (c) 2026 LeiLiu`），但 README 声明：`skills/article-rewrite/examples/` 与 `docs/` 里的**示例整理自公开文章，版权归原作者**，仅用于测试与演示；示例图与示例视频来自 **Dan Koe 的 X 长文**。**随包 6 款音色可随项目分发**（由 VoxCPM2 凭文字描述生成、不模仿真人）；**用户自己克隆/导入的音色只留本机、不随项目分发**。做分发前先分清"代码 / 示例 / 音色"三类授权。

**④ 生成内容合规与版权由使用者负责。** 它会把"版权与合规写进流程"（成片首帧与 MP4 元数据带 **AI 生成标识**、产出署原文出处、克隆音色使用时审片会提醒确认授权），但**"把别人的文章改成'我'的图文/视频再发布"的合规责任仍在使用者**；抓取第三方内容（X / 公众号 / 抖音 / B 站）也各自受平台条款约束。

**⑤ 模型相关的口径都是作者自测，且声明不保证读者效果。** "Haiku 规则层追平 Opus、读者层约 88%"、"14 分钟视频 29 秒转完"等**均为 README 自述，我未复现**；作者自己也承认"差距主要在理解……**这部分靠规则补不上**"，并建议重要内容用更强模型。

**⑥ 未安装、未运行、未审计。** 以上目录、参数、流程、基准全部来自 README / 文件清单 / 元数据；我**没有 clone、没有安装 skill、没有渲染任何产出、没有跑测试**，不保证在特定环境可用或效果一致。

## 什么时候会再看

- 想给 **Claude Code / Codex** 装一套"输入一个链接或视频，输出小红书图文 / 长图 / 公众号 / 口播视频"的**内容生产流水线**时，先来查它的 11 个能力划分与 `engine/` 交接方式。
- 想参考"**把'质检'写成脚本、不合格非零退出**"这条工程做法（原文逐块读回、翻译查漏译、视觉回归基线、换模型打分）时——这是它相对同类工具最硬的部分。
- 想对比"**内容改写类 Agent 技能**"的不同路线：[podcast-to-article](podcast-to-article-把播客逐字稿整理成可发长文的技能.md)（播客逐字稿→长文）、[autoclip](autoclip-把一个链接剪成多平台短视频的桌面工具.md)（链接→多平台短视频）、[lanshu-create-ai-presenter-video](lanshu-create-ai-presenter-video-从脚本到可验证AI数字人播报视频的技能.md)（脚本→可验证 AI 数字人播报视频）。
- 想给"**内容发出去之后**"接发布与数据闭环时，对照 [social-auto-upload](social-auto-upload-多平台视频自动发布CLI与Agent技能.md)（多平台自动发布）。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同属"多平台内容产出"、且上游是同一类"一篇文章/一个链接"**：[autoclip：把一个链接剪成多平台短视频的桌面工具](autoclip-把一个链接剪成多平台短视频的桌面工具.md)——那是**桌面工具**做短视频；本篇是**Agent 技能**，一次改写同时出长图 / 卡片 / 公众号 / 口播视频，并有自动验收。可对照"**桌面应用**"与"**宿主内技能**"两种形态。
- **同属"把逐字稿/文章重排成可发布内容"的技能**：[podcast-to-article：把播客逐字稿整理成可发长文的技能](podcast-to-article-把播客逐字稿整理成可发长文的技能.md)——聚焦**音频→长文**；本篇的 `video-transcript` 是**视频/字幕→逐字稿文章**，并继续往下排成图文与视频。
- **同属"脚本→可验证视频"的技能**：[lanshu-create-ai-presenter-video：从脚本到可验证 AI 数字人播报视频的技能](lanshu-create-ai-presenter-video-从脚本到可验证AI数字人播报视频的技能.md)——两者都把"**可验证**"写进流程；可对照"口播视频的质检项"与"验收如何落地为脚本"。
- **同为"发出去之后"的环节**：[social-auto-upload：多平台视频自动发布 CLI 与 Agent 技能](social-auto-upload-多平台视频自动发布CLI与Agent技能.md)——那是**发布**到多平台；本篇管到**发布清单 + 发布数据记录与报告**为止，二者在"**生产→发布**"链上正好接续。
- **同属"面向 Agent 的能力分发"**：[agent-skills：给 AI 编码 Agent 的生产级工程技能集](agent-skills-给AI编码Agent的生产级工程技能集.md)——本篇的 11 个 skill、`SKILL.md` + `agents/openai.yaml` + `references/` + `scripts/` 布局，可对照"**技能如何注入 Claude Code 与 Codex**"这一层的通用约定。

## 参考来源

- 仓库主页与 README 全文（约 33.6 KB，核验日期 2026-11-24）：https://github.com/threerocks/article2media
- 许可证：https://raw.githubusercontent.com/threerocks/article2media/main/LICENSE（MIT，`Copyright (c) 2026 LeiLiu`）
- 元数据（Star / Fork / Watcher / 创建与推送时间 / 默认分支 / Release 列表 / 文件清单）：ungh.cc `repos`、`releases`、`files` 接口，2026-11-24
- 徽章值（license / stars / forks / issues / contributors / languages·top / last-commit / created-at）：shields.io，2026-11-24
- 目录结构、能力清单、依赖与验收说明：README 正文与 `main` 分支文件清单（`skills/`、`engine/`、`themes/`、`tests/`、`scripts/install.sh`）
