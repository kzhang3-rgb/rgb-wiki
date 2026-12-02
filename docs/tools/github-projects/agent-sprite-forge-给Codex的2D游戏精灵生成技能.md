# agent-sprite-forge：给 Codex 的 2D 游戏精灵与地图生成技能

> 记录它为什么不是"一堆提示词模板"，以及它把哪些环节交给模型、哪些环节交给确定性脚本。未安装技能、未在 Codex 里跑过生成。

- 状态：草稿
- 最近核验：2026-11-03（阅读仓库 README、简体中文 README、`skills/generate2dsprite/SKILL.md` 与 GitHub API 元数据；未安装、未生成任何素材）
- 适用范围：Codex（依赖其**内置图像生成** `image_gen`）；本地后处理需 Python 与 `requirements.txt`；导出面向 Godot / Unity / 普通 2D 工作流

## 核心结论

它不是提示词合集，而是一条**给 Codex 的 2D 游戏资产流水线**：用自然语言说需求，**由 Agent 自己判断**要什么资产、什么动作、几帧、怎么排版，用 Codex 内置图像生成产出原始图，再用本地 Python 脚本做确定性的去背、切格、对齐、校验与导出。

**它最值得借鉴的设计是分工边界**：SKILL.md 里写得很直白——"**脚本不是创意大脑**"，Agent 负责视觉与流程决策，Python 工具只做可重复的像素处理。原始图一律要求**纯洋红 `#FF00FF` 背景**，这样去背就退化成一次颜色判定，而不是让模型直接产出透明通道。

## 项目信息

| 项 | 内容 |
| --- | --- |
| 仓库 | [0x0funky/agent-sprite-forge](https://github.com/0x0funky/agent-sprite-forge) |
| 归属 | 个人开发者 0x0funky |
| 许可证 | MIT（根目录 `LICENSE`） |
| 主语言 | Python（技能脚本；图像本身由 Codex 内置生成） |
| 关注度 | 4,897 Star、482 Fork、**16 订阅者**（`subscribers_count`） |
| 活跃度 | 2026-04-23 创建，最近一次推送 **2026-10-06**（距核验日约一个月），默认分支 `main`；不算日更型项目，但也不是停更 |
| 待办积压 | 14 个开放 Issue |
| 仓库体积 | 约 88,022 KB ≈ **86 MB**——主要来自 `src/` 下的示例动图、预览图与 banner，不是代码体量 |
| 其他 | 4 个 topics（`agent-skills`、`codex`、`pixel-art`、`sprite-generator`）；无 Wiki / Pages / Discussions |

## 它给出什么

仓库 README 只列了两个技能，SKILL.md 里还提到一个 `generate2dgamepack`（我未核对目录，**两处口径略有出入**）：

| 技能 | 用途 | 典型输出 |
| --- | --- | --- |
| `generate2dsprite` | 角色 / 怪物 / NPC / 道具 / 攻击 / 法术 / 投射物 / 命中特效 / 参考图驱动的变体 | 原始 sheet、去背后的透明 sheet、单帧 PNG、GIF、QA metadata |
| `generate2dmap` | 烘焙地图、分层栅格地图、高清 RPG 地图、prop pack、碰撞与触发区、**可编辑的 Godot 场景**、横版 / 视差关卡 | base map、dressed reference、prop pack、提取出的透明 props、预览图、场景元数据 |

脚本侧支持的具体动作：洋红去背（chroma-key）、frame extraction、对齐、prop pack 切割（`2x2` / `3x3` / `4x4`）、透明 PNG / GIF 导出、QC metadata。

## 安装（README 原文要点）

本质是"克隆 → 装 Python 依赖 → 把技能目录拷进 Codex 的 skills 目录"：

```powershell
git clone https://github.com/0x0funky/agent-sprite-forge.git
cd .\agent-sprite-forge
python -m pip install -r .\requirements.txt
New-Item -ItemType Directory -Force -Path "$env:USERPROFILE\.codex\skills" | Out-Null
Copy-Item -Recurse -Force ".\skills\*" "$env:USERPROFILE\.codex\skills\"
```

macOS / Linux 用 `cp -R ./skills/* ~/.codex/skills/`。README 提醒**装完要重开 Codex session** 才会干净载入。

使用方式是自然语言加技能名，例如 `Use $generate2dsprite to create a 3x3 idle for an ultimate earth titan.` 或 `Use $generate2dmap to create a Godot-editable RPG map with ...`。

## 使用前需要注意

- **硬绑定 Codex**：README 与 SKILL.md 都要求用**内置 `image_gen`** 出原始图。这意味着它不是一个可以塞进任何 Agent 的通用技能——换成别的宿主，核心那步就没有对应能力。
- **示例素材里有知名 IP 角色**：仓库演示图包含悟空、鸣人等动画角色的精灵与 GIF。README 自己在 Notes 里提醒"**商业项目请优先使用原创角色或你拥有权利的 IP**"。这些示例**不能当作可商用素材**使用，它们只是效果演示。
- **装的是可执行脚本，不是纯文本**：`pip install -r requirements.txt` 会引入 Python 依赖，脚本会读写你指定的输出目录。**我未审计代码、未安装、未运行**，脚本行为与 README 描述是否一致未验证。
- **86 MB 的仓库体积**：克隆与拉取会明显慢于普通技能仓库，主要成本在示例素材。
- **不是"一键出成品游戏"**：它产出的是**资产与场景数据**（sheet、GIF、Godot 场景 / TileMap 层、碰撞与触发区），可玩原型仍需 Agent 继续组装代码；README 的 Unity / Godot 演示是"用这套工作流组装出来的"，不等于克隆完就有游戏。
- **地图产物有两种形态**：简单地图是单张烘焙图（不可再编辑），复杂地图才走"分层 + prop pack + 提取透明 props"的管线——想要可编辑就得接受更长的流程。

## 什么时候会再看

- 想给 Codex 加"从一句话到可玩 2D 原型"的资产生产能力时。
- 想参考**"LLM 负责决策、脚本负责像素"这条分工边界怎么在技能里写清楚**时（`SKILL.md` 里的 Agent Rules / Defaults 是很好的范本）。
- 需要给 Godot / Unity 批量准备 sprite sheet、TileMap 与碰撞数据时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同属"给 Codex / Claude Code 装能力"的插件与技能**：[vibe-wise：边写边学的 Claude Code 与 Codex 插件](vibe-wise-边写边学的Claude-Code与Codex插件.md)（在设计 / 实现间加检查点）· [svg-diagram：手写 SVG 图表的 Agent 技能与 linter](svg-diagram-手写SVG图表的Agent技能与linter.md)（house style + 零依赖 linter）。几篇都是"**把一类产出 / 流程固化进 Agent 技能**"，可对照它们的**规则组织与验收方式**。
- **同为"AI 生成游戏素材"的另一条路**：[universal-modder：把改任何 PC 游戏做成一整套 Agent 技能](universal-modder-把改任何PC游戏做成一整套Agent技能.md)——本篇专做 **2D 精灵 / 地图**；那篇的素材面更宽（图 / 3D / 音频，走 fal / ComfyUI / Sprixen / Voidless），可对照"**素材生成该自建还是借服务**"。
- **同样"AI 生成 3D / 视觉资产"的对岸**：[dioramas：用 AI 生成素材做电影感 3D 网站](dioramas-用AI生成素材做电影感3D网站.md)——那篇用 **Nano Banana + Meshy** 做 **3D 网页资产**；本篇是 **2D 精灵**。可对照"**生成素材**"在 2D 与 3D 两条路上的工具链差异。
- **同为"用 AI 生图产出可复用视觉资产"**：[nvzhuang：拍片哥女装 AI 服装参考图集](nvzhuang-拍片哥女装AI服装参考图集.md)——那边是服装参考图集 + 虚拟试穿（资产是成品图库，靠多模型后端生成）；本篇是游戏精灵与地图（资产由 Agent 按管线现场生成，再交给引擎）。两者正好是"图库型"与"流水线型"两种 AI 生图用法。
- **同为"用工具生成视觉产物"**：[manim：数学动画引擎](manim-数学动画引擎.md)——那是代码驱动、帧帧确定性渲染的动画引擎；本篇是模型生成 + 脚本清理的非确定性路径，对照起来能看清"确定性渲染"与"生成后处理"两种产线。
- **同为"给编码助手（Codex）用的生图技能"**：[srt-whiteboard-animation：把 SRT 字幕做成白板手绘动画的技能](srt-whiteboard-animation-把SRT字幕做成白板手绘动画的技能.md)——一个产游戏精灵与地图，一个产白板手绘动画；两者都是"技能定义（`SKILL.md`）+ 脚本后处理"的形态，可对照技能该怎么写。
- **同属"AI Agent 参与游戏制作"**：[screenplink](screenplink-把显示器当靶子的激光干射射击游戏.md)——那是用 Claude Code 写出整个激光干射射击游戏并现场调参，本篇是生成 2D 游戏精灵；可对照 Agent 在游戏项目里的分工与可信度边界。
- **同属"让编码助手产出可被其它引擎消费的资产包"**：[jumper：22 自由度螃蟹机器人的 AI 设计与动作工具包](jumper-22自由度螃蟹机器人的AI设计与动作工具包.md)——那篇让 AI 助手产出机器人**外观 `.skin` / 动作 `.app` / 场景 `.map`**（训练栈为 `mjlab + rsl_rl + MuJoCo`，**产物不自动继承仓库许可**）；本篇产出 **2D 精灵与地图**。可对照"**AI 生成资产 + 确定性脚本兜底**"在游戏与机器人两个领域的落法。
- **同为"给编码助手装生图能力的技能"，取向不同**：[ip-as-logo-skill：把 IP 吉祥物做成极简圆润 Logo 的 Agent 技能](ip-as-logo-skill-把IP吉祥物做成极简圆润logo的Agent技能.md)——那篇产**极简品牌吉祥物形象**（4–7 个大基本形、三种语义色、左下探出），本篇产**2D 游戏精灵与地图**。可对照"**品牌形象向**"与"**游戏资产向**"两类图像技能的约束写法。
- **都是"图像生成能力"，接入方式不同**：[qwen-image-local：在 8 GB 显卡上本地跑 Qwen-Image 的桌面工具](qwen-image-local-在8GB显卡上本地跑Qwen-Image的桌面工具.md)——本篇是**面向 Codex 的生成技能**（调其内置图像生成、出 2D 精灵与地图）；qwen-image-local 是**本地桌面工具 + `qil` CLI**（跑本地 Qwen-Image 权重），可对照"**云模型技能**"与"**本地权重应用**"。
- **都用 Node 脚本 / 代码产出视觉资产，产物不同**：[anatomy：做机器等距解剖插图的 Agent 技能](anatomy-做机器等距解剖插图的Agent技能.md)——本篇生成**2D 游戏精灵与地图**（Agent 决策 + Python 脚本做去背 / 切格 / 对齐）；anatomy 生成**等距机械解剖插图**（自带 `kit/` 绘图库 + 几何审计，产出 SVG / WebGL / 3D），可对照"**精灵 / 地图**"与"**机制插图**"两种视觉产物。
- **同为"给编码助手装图像能力的技能"，方向相反**：[image-prompt-reverse：给 Codex 用的"图片反推提示词"技能](image-prompt-reverse-Codex图片反推提示词技能.md)——本篇是**从提示词生成 2D 精灵与地图**（产出图像资产）；那篇是**从参考图反推出提示词**（产出文本、不产图）。一"生成"一"反推"，可对照两者对"看不清的细节"的处理（本篇以管线兜底，那篇明确不编造）。

- **同为"2D 游戏素材"产线，一条生成一条几何**：[parametric-topdown-pixel-architecture：把参数化 3D 建筑渲成 2D 俯视像素图的网页工具](parametric-topdown-pixel-architecture-把参数化3D建筑渲成2D俯视像素图的网页工具.md)——本篇走**生成式**（模型出精灵与地图、再脚本清理），那篇走**参数化几何 + 光栅化**（同参数逐字节相同、可导出 Godot `.tscn`）；可对照"生成后处理"与"确定性绘制"两种 2D 素材做法。
- **同为"2D 游戏素材产线"，一条靠生成一条靠写代码**：[pixelfx：244 个"每个都是一小段代码"的像素特效与配套 Claude Code 技能](pixelfx-244个像素特效与ClaudeCode技能.md)——本篇用 **Codex 内置图像生成**出精灵 / 地图、Python 脚本做后处理；那篇**不用任何模型**、244 个像素特效全是手写代码，两篇**都对接 Godot**。可对照"**生成式生图**"与"**代码即素材**"两条路线。

## 参考来源

- 项目仓库与 README：https://github.com/0x0funky/agent-sprite-forge
- 简体中文 README：`README.zh-CN.md`（另有 zh-TW / ja / ko 版本）
- 技能定义：`skills/generate2dsprite/SKILL.md`（含参数表、Agent Rules、Defaults 与后处理流程）
- 元数据（Star / Fork / 订阅数 / 体积 / 分支 / 许可证 / topics）：GitHub REST API，2026-11-03

以上信息核验于 2026-11-03。Star 数、技能清单与产出格式都可能变动；我未安装技能、未在 Codex 中生成任何素材，全部能力描述来自 README 与 SKILL.md，实际效果未验证。
