# pixelfx：244 个"每个都是一小段代码"的像素特效与配套 Claude Code 技能

> 一个把 **244 个像素风特效 / 动画**做成"每个就是一个小文件、纯代码画出来"的库：火、爆炸、魔法、天气、UI、拾取、小生物等 21 类，可**直接在浏览器游戏里用**、可**导出精灵表**给任意引擎（Godot / Unity / GameMaker / Defold / LÖVE / Bevy），另附一个 **Claude Code 技能**用来"像挑剔的像素画师那样"继续做新特效。

- 状态：草稿
- 最近核验：2026-12-01（阅读 `main` 分支 `README.md`（约 12.1 KB）、`LICENSE`、`NOTICE.md`、文件清单（313 项）、`docs/CATALOG.md` 与 `src/fx/**` 目录名、Release 列表与 ungh / shields 元数据；**未 clone、未 `npm install`、未运行、未导出任何精灵表、未在引擎里使用、未安装其 Claude Code 技能**）
- 适用范围：**前端 / 游戏开发**（Node ≥ 18 环境下的 `tools/*.mjs` 脚本；运行库零依赖，面向 canvas / Phaser / PixiJS / Kaplay / three.js 或任意支持精灵表的引擎）；想找"**纯代码、可改色的像素特效库**"或想参考"**把特效做成 Agent 技能 + 精灵表导出**"的做法时有用

## 核心结论

**事实：**

- 仓库 `patch-gg/pixelfx`；description 为 `244 pixel art effects, every one a small piece of code. Plus a Claude Code skill to make your own.`；README 标题即 **pixelfx.**。
- 许可 **MIT，含代码与特效**（`LICENSE`，Copyright (c) 2026 Patch + Copyright (c) 2026 Hugo Duprez）；**但 `NOTICE.md` 有边界**——`src/core/sim.js` 及部分特效改编自 Hugo Duprez 的 Sprite Fusion 开源像素 VFX（MIT）、`src/core/act.js` 改编自 Hollow Crown（rehan-remade，MIT）、`gallery/fonts` 下的 **Patch Pixel 字体不在本仓 MIT 覆盖范围**。
- 主语言 **JavaScript**（shields `languages/top` 99.5%）；运行库**无依赖**，工具脚本用 Node。
- **244 个特效分 21 类**（moves 12 / fire 12 / explosions 12 / water 12 / ice 10 / lightning 11 / sci-fi 12 / melee 12 / impacts 11 / projectiles 13 / spawn & death 10 / arcane 12 / holy 10 / shadow 12 / status 13 / nature 13 / weather 12 / ui 12 / pickups 11 / transitions 10 / critters 12）；**每个特效就是一个文件** `src/fx/<category>/<name>.js`。
- **两种特效实现**：**纯特效**导出 `draw(p, t, o)`——只凭时间 `t` 算出那一帧，所以循环**首尾无接缝**；**模拟特效**导出 `create(o)`——以 **120 Hz** 步进真实粒子 / 碎屑 / 光，任意帧率下表现一致。
- **两个缓冲区**：`color`（不透明 / 抖动 / 真半透明）与 `light`（加色辉光，叠在最上层，"热的东西看起来才热"）。
- **一切随机都来自特效自己的种子**（第 40 帧每次都一样）；特效在**自身原点**周围绘制，由画师负责摆放 / 镜像 / 旋转；有方向的特效默认朝右。
- **带角色的特效是"演"出来的**：**61 个含角色的特效**与 **12 个 moves** 用 `act` 描述身体动作——起手（wind-up）→ 接触定格（freeze）→ 目标后仰（recoil）→ 收招（recovery）；把 `createFx` 换成 `createAct` 就能连角色与目标一起播；时间线是**纯数据**（`act` 或精灵表 JSON 里的 `meta.pixelfx.act`），可接到自己的起手动画上。
- **导出**：`node tools/render.mjs <id> --sheet` 出透明 PNG 网格 + **Aseprite 风格 JSON**（帧矩形、时长、`meta.pixelfx`：fps / loop / columns / pivot）；Phaser 图集加载器与 Godot / Unity 的 Aseprite 导入器可读；`node tools/sheets.mjs` 可整库导出。
- **可换色**：任意特效接收 `palette`（由暗到亮的十六进制色阶），不改代码就能把火变蓝、把治疗变粉。
- **Claude Code 技能** `pixelfx`：`/plugin marketplace add patch-gg/pixelfx` + `/plugin install pixelfx@pixelfx`，或把 `skills/pixelfx` 拷进 `~/.claude/skills/`；用于找 / 用 / 导出 / 制作特效。
- **与 Patch 平台打通**：在线画廊 https://patch-gg.github.io/pixelfx/ ；作为 Patch 上的一个块（https://patch.gg/patch/pixel-effects ）；发布用 `pch` CLI（`npm i -g @patchgg/cli`，需 **Patch Desktop** 在 Windows 上打开先试玩）。
- **帧结构与 Sprite Fusion 的 VFX 一致**（`{ w, h, ox, oy, color, light }`），两个库可画进同一帧。
- 关注度 ungh **10182 Star / 28 关注 / 1288 Fork** vs shields **10k / 1.3k**、**8 open Issue、2 贡献者**；**2026-10-30 创建**、`pushedAt` **2026-11-13**（元数据 `updatedAt` 2026-11-30）；默认分支 **`main`**；**0 Release**；**313 文件**。

**判断：**

- 核心价值在**"特效即代码 + 确定性输出"**：不用贴图、不用美术管线，靠 `draw(p, t, o)` / `create(o)` 与种子化随机，换来**可版本化、可换色、可无损导出精灵表**；这与"AI 现场生图再后处理"是相反路线。
- 它的**观众不止游戏开发者**：`pixelfx` 技能把"做一个特效"变成"让 Claude Code 起草—渲染—看—改"的循环，实质是**把一套作者规范（`docs/AUTHORING.md`）和质检脚本（`tools/check.mjs`）固化给 Agent**。
- **维护上偏"刚开源即高热度"**：创建仅一个月、0 Release、**2 贡献者**、8 open Issue；高 Star 与"0 Release / 2 贡献者"并置，说明热度可能超前于工程成熟度，**接口与目录仍可能变动**。
- **许可要分层看**：MIT 覆盖代码与特效，但**字体不覆盖**、且 `sim.js` / `act.js` / 部分特效是**改编自两处上游 MIT 代码**——引用与再分发时最好保留 `NOTICE.md`。

## 项目信息

| 项 | 内容 |
| --- | --- |
| 仓库 | [patch-gg/pixelfx](https://github.com/patch-gg/pixelfx) |
| 用途自述 | `244 pixel art effects, every one a small piece of code. Plus a Claude Code skill to make your own.` |
| 许可证 | **MIT，含代码与特效**（`LICENSE`，Copyright (c) 2026 Patch + Copyright (c) 2026 Hugo Duprez）；**`gallery/fonts` 的 Patch Pixel 字体不在覆盖内**（见 `NOTICE.md`） |
| 主语言 | **JavaScript**（shields 99.5%） |
| 形态 | 零依赖 JS 运行库 + Node 工具脚本（`tools/*.mjs`）+ 在线画廊 + Claude Code 技能 + Patch 平台块 |
| 关注度 | ungh **10182 Star / 28 关注 / 1288 Fork** vs shields **10k / 1.3k**、**8 open Issue、2 贡献者** |
| 时间 | 创建 **2026-10-30**；`pushedAt` **2026-11-13**；`updatedAt` 2026-11-30 |
| 默认分支 / Release / 文件 | `main` / **0 Release** / **313 文件** |
| 结构要点 | `src/core/`（fx / act / sim / painter / particles / rig / poses 等）· `src/fx/<category>/<name>.js`（244 个）· `tools/`（render / sheets / new / check / act / serve 等）· `skills/pixelfx/SKILL.md` · `gallery/` · `docs/CATALOG.md`、`docs/AUTHORING.md` |

## 功能与形态

- **21 类特效**：moves、fire、explosions、water、ice、lightning、sci-fi、melee、impacts、projectiles、spawn & death、arcane、holy、shadow、status、nature、weather、ui、pickups、transitions、critters（完整清单见 `docs/CATALOG.md`）。
- **两种绘制模型**：纯特效（`draw(p, t, o)`，循环无接缝）与模拟特效（`create(o)`，120 Hz 步进粒子 / 碎屑 / 光）。
- **双缓冲上色**：`color`（像素：不透明 / 抖动 / 真半透明）+ `light`（加色辉光），靠 `composite()` 合成后再 `putImageData`，以 `image-rendering: pixelated` 放大。
- **角色与动作（acting）**：`act` 用 `poses`（起手 / 收招，按 12 fps 定格）+ `hits`（接触时刻、定格时长 `stop`、震屏 `shake`、推力 `push`）描述；角色被画进受击特效时会跟随移动（每个像素知道它来自站姿的哪一像素）；`skeleton(pose)` 给 3D 关节、`posedParts(pose)` 给分件。
- **导出与工具**：`tools/render.mjs`（单特效渲染，支持 `--sheet` / `--gif` / `--mp4` / `--all` / `--opts`）、`tools/sheets.mjs`（整库导出）、`tools/new.mjs`（生成起点）、`tools/check.mjs`（检查溢出 / 接缝 / 未播种随机 / 慢帧）、`tools/act.mjs`（把整套表演烘成精灵表）、`tools/serve.mjs`（本地画廊）。
- **技能与发布**：`pixelfx` Claude Code 技能（插件安装或拷贝到 `~/.claude/skills/`）；发布游戏到 Patch 用 `pch login` / `pch init` / `pch publish`。

## 使用前需要注意

- **⚠️ 许可要分层**：MIT 覆盖**代码与特效**，但 `gallery/fonts` 的 **Patch Pixel 字体不受 MIT 覆盖**，且 `src/core/sim.js`、`src/core/act.js` 与部分特效**改编自 Hugo Duprez / Hollow Crown 的上游 MIT 代码**——再分发时按要求保留 `NOTICE.md` 与署名。
- **⚠️ 未运行、未导出、未实测**：本篇所有效果、性能与工具行为均来自 README / 目录结构，**未 clone、未 `npm install`、未跑任何 `tools/*.mjs`、未在引擎里用过、未安装其技能**。
- **⚠️ 极新且无发行版**：2026-10-30 创建、**0 Release**、**2 贡献者**、8 open Issue，`pushedAt` 停在 **2026-11-13**；**接口、目录与特效命名都可能变动**，直接依赖前建议锁版本 / 锁 commit。
- **⚠️ 项目自带商业平台绑定**：作者是 **Patch**，README 含推广其平台与 CLI 的内容（发布需 Patch Desktop、Windows；`skills/pixelfx` 会自动安装 Patch 工具）。用它的库本身不依赖 Patch，但请分离"库"与"平台入口"两部分看待。
- **⚠️ 技能会改动你的工程**：`pixelfx` 技能让 Claude Code 找 / 用 / 导出 / **新建**特效（`tools/new.mjs` 会写入 `src/fx/...`），请留意写入范围与版本保存。
- **⚠️ 工具脚本需 Node 环境**：运行库零依赖，但**渲染 / 导出 / 检查 / 本地画廊都走 Node 脚本**，需自备 Node 与相应运行时；README 里的 npm 安装为 `npm i github:patch-gg/pixelfx`（从 GitHub 直接装）。
- **⚠️ 上游方法有出处**：整体方法取自 Hugo Duprez 的《How to make (good) pixel art effects with Claude》，作者自称是本仓"**在库尺度上的再实现**"；对照其 Sprite Fusion 效果时注意两者的**帧结构一致、可互画**。

## 什么时候会再看

- 需要一批**可直接用在浏览器游戏里的像素特效**，或想把它们**导出精灵表**喂给 Godot / Unity / 任意引擎时。
- 想研究"**特效即代码 + 种子化随机 + 双缓冲（color / light）**"如何做到**确定性、无贴图、可换色**时。
- 想参考"**把一套创作规范与质检脚本固化进 Agent 技能**"（`SKILL.md` + `docs/AUTHORING.md` + `tools/check.mjs`）的做法时。
- 想把"命中特效"接上**角色表演（起手 / 定格 / 后仰 / 收招）**，或需要**角色动作的时间线纯数据**时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同为"2D 游戏素材产线"，一条写代码一条靠生成**：[agent-sprite-forge：给 Codex 的 2D 游戏精灵与地图生成技能](agent-sprite-forge-给Codex的2D游戏精灵生成技能.md)——那篇用 **Codex 内置图像生成**出精灵 / 地图、Python 脚本做去背切格；本篇**不用任何模型**、特效全是手写代码，两篇**都对接 Godot**，可对照"**生成式生图**"与"**代码即素材**"两条路线。
- **同为"代码驱动的确定性像素产出"**：[parametric-topdown-pixel-architecture：把参数化 3D 建筑渲成 2D 俯视像素图的本地网页工具](parametric-topdown-pixel-architecture-把参数化3D建筑渲成2D俯视像素图的网页工具.md)——那篇把 3D 建筑**确定性投影**成 2D 像素图（同参数逐字节相同）；本篇把特效**确定性画成逐帧像素**（同种子逐帧相同）。可对照"**几何光栅化**"与"**逐帧绘制**"两种像素产线。
- **同属"用 Claude Code 做游戏"的工具链**：[Claude-Code-Game-Studios：把 Claude Code 变成游戏工作室的模板](Claude-Code-Game-Studios-把ClaudeCode变成游戏工作室的模板.md)——那篇是**一整套游戏开发流程模板**（Agent / Skill / Hook）；本篇是**一个专做像素特效的库 + 单个技能**。可对照"**大而全流程**"与"**小而专资产**"两种游戏向技能形态。
- **同为"实时 / 逐帧的视觉特效"，技术栈不同**：[LinearAbiltyCastingThreeJS：用 Three.js + 手写 GLSL 搭的技能施法 VFX 沙盒](LinearAbiltyCastingThreeJS-Threejs与手写GLSL的技能施法VFX沙盒.md)——那篇是 **Three.js + 手写 GLSL 的实时 3D 施法特效**（单场景、无库接口）；本篇是 **2D 像素特效库**（纯 JS、可导出精灵表、附 Agent 技能）。可对照"**实时 3D 特效**"与"**逐帧 2D 像素特效**"两类做法。

## 参考来源

- 项目仓库与 README：https://github.com/patch-gg/pixelfx
- 许可证：https://raw.githubusercontent.com/patch-gg/pixelfx/main/LICENSE（MIT，Copyright (c) 2026 Patch + Copyright (c) 2026 Hugo Duprez）
- 第三方来源与许可边界：https://raw.githubusercontent.com/patch-gg/pixelfx/main/NOTICE.md
- 特效目录：`docs/CATALOG.md`；创作规范：`docs/AUTHORING.md`；技能定义：`skills/pixelfx/SKILL.md`
- 在线画廊：https://patch-gg.github.io/pixelfx/
- 元数据（Star / Fork / 关注 / 创建与推送时间 / 默认分支 / Release / 文件清单）：ungh.cc `repos`、`releases`、`files` 接口，2026-12-01
- shields 徽章（`stars` / `forks` / `issues` / `contributors` / `license` / `languages/top` / `last-commit` / `created-at`），2026-12-01

以上信息核验于 2026-12-01。
