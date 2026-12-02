# parametric-topdown-pixel-architecture：把参数化 3D 建筑渲成 2D 俯视像素图的本地网页工具

> 作者自述是 **Godot 插件 `hd2d_scene_tools` 的网页移植版**：把**参数化 3D 建筑**（风格 / 建筑类型 / 宽深楼层 / 屋顶等参数）一键**渲染成 2D 俯视像素图**。先记住三条：① **纯前端、零依赖、不联网**——双击 `index.html`（或 `启动工具.bat`）即用，不需要 Godot、不需要服务器、不需要 `npm install`；另带一套**零依赖的 Node 命令行版**（Node 18+）给 agent / 脚本批量出图。② 产线是"**参数 → 几何 + 材质 + 光栅化（JS）→ 像素图**"，内置 **10 种风格、46 种建筑类型**，支持正交 / 透视、1/2/4/8 方向、精灵表与 ZIP 导出；v1.1 起**每张 PNG 内嵌完整配方**，v1.2 起可**导出 Godot 预制体**（`.tscn`）。③ 维护状况偏"**一次性投放**"：250 Star / 38 Fork，创建 **2026-10-26**、最近推送停在 **2026-10-31**，shields 同期贡献者 **0**、开放 Issue **0**。**未 clone、未安装、未运行**，以下全部来自 README、`LICENSE`、仓库文件清单与元数据。

- 状态：草稿
- 最近核验：2026-11-27（完整阅读 README（约 280 行）、根目录 `LICENSE` 原文，并查看仓库文件清单与 ungh / shields 元数据；**未 clone、未安装、未运行、未构建，未在浏览器里打开工具，未导出任何图片**）
- 适用范围：想批量 / 参数化产出 **2D 俯视建筑像素图**（城镇、房屋、塔楼等）的 2D 或 HD-2D 游戏；或想参考"**Godot 插件如何移植成纯网页工具且保持几何 / 参数一致**"的做法。普通出图**零环境依赖**（双击即用）；命令行版需 Node 18+；开发者改源码 / 跑自测需 Python 3.10+（含 Pillow）和 / 或 Node 18+。

## 核心结论

**事实：它是一个把"参数化 3D 建筑"确定性渲染成"2D 俯视像素图"的本地网页工具，且是 Godot 插件 `hd2d_scene_tools` 的网页移植版。**

- README 自述与 `LICENSE` 附注都写明：本项目是 Godot 插件 `addons/hd2d_scene_tools` 的**网页移植版**，**引用其几何与参数规范**，需同时遵守该插件的许可（上游插件许可本笔记未核实）。
- 普通出图**纯前端、零依赖、不联网**：README 明确"不依赖 Godot，不需要启动服务器，双击即可用"，并专门说明 `js/atlases.js` 体积大（约 7.6 MB）是因为**内嵌了 10 套图集**，目的是让 `file://` 下双击也能读到像素数据。
- 产线是"参数 → 几何 + 材质 + 光栅化 → 像素图"，全部逻辑在 `js/`（几何 / 材质 / 光栅化 / 界面）。上游 Godot 与网页版**几何参数完全一致**，但**随机序列实现不同**（PCG32 播种细节），要完全复现需以本工具导出的 `recipe.json` 为准。
- 除网页外还有一套**零依赖的命令行版** `cli/`（`render / batch / list / schema / rec / styles / atlas / preset`），与网页的配方 / 预设 / 风格包互通，`batch` 单进程批量、图集只解析一次。

**判断：它更像"**参数化资产的确定性出图器**"，而不是"AI 生图"或"素材库"。**

- 没有模型、没有联网、没有随机生成——给同一组参数就得到逐字节相同的 PNG（v1.1 起每张图内嵌配方，且**内嵌数据不含时间戳**）。它解决的是"**同一类建筑要出很多方向 / 很多参数变体**"这种批量化、可复现的像素图需求，而不是"凭空生成一张图"。
- 网页端与命令行端写的是**同一套 PNG 文本块和结构**，互相能读：网页的"导入图片配方"等价于命令行的 `inspect` + `rec apply`。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [Zengkailin/parametric-topdown-pixel-architecture](https://github.com/Zengkailin/parametric-topdown-pixel-architecture) |
| 描述（API） | 参数化2D topdown像素建筑 - 把参数化 3D 建筑渲染成 2D 俯视像素图的本地网页工具（Godot hd2d_scene_tools 网页移植版） |
| 许可证 | **MIT**（根目录 `LICENSE`，1,367 字节，`Copyright (c) 2026 Zengkailin`）。同一文件附注：本项目为 Godot 插件 `addons/hd2d_scene_tools` 的网页移植版，**请同时遵守该插件许可**；图集 / 美术素材如涉第三方版权，使用或分发前请自行确认授权。**shields 同期报 "not identifiable by github"**——两源口径不一致，均记录（以 `LICENSE` 文件为准，MIT） |
| 主语言 | JavaScript（shields `languages/top` 报 **javascript 87.9%**）；其余为 `index.html` / `css/app.css` 与 `cli/`、`tools/` 下的 Node 脚本 |
| 关注度 | **250 Star / 38 Fork / 0 关注**（ungh，2026-11-27；shields 同期亦为 **250 / 38**）；**0 开放 Issue、贡献者 0**（shields） |
| 创建 / 最近推送 | 创建 **2026-10-26**；最近推送 **2026-10-31**（ungh `pushedAt`，shields 同期 last-commit october）；`updatedAt` 为 2026-11-27（可能含非代码活动，非推送） |
| 默认分支 / Release / 文件数 | 默认分支 **master**；**0 Release**（ungh releases 接口返回空）；文件数 **66**（仓库文件清单，可能不全，仅作下界）；tag 总数 **未核实** |
| 根目录可见文件 | `.gitignore`、`AGENTS.md`、`LICENSE`、`README.md`、`README_en.md`、`index.html`、`启动工具.bat`、`tb.cmd`、`css/`、`js/`、`cli/`、`samples/`、`tools/`（来自文件清单） |

## 功能与形态

**形态：一套本地网页工具 + 一套命令行版，共用同一套几何 / 材质 / 光栅化。**

工作流（README 自述）：

1. **选风格 / 建筑**：左侧下拉选 10 种内置风格（江南古镇、欧式、日式町屋、中式宫阙、哥特、蒸汽工业……），再选建筑类型与参数（宽 / 深 / 楼层 / 坡度 / 窗列 / 屋顶形态等），或点"随机建筑"。内置 **10 种风格、46 种建筑类型**。
2. **调视角**：投影（正交 / 透视 + FOV）、俯角、方向数（1/2/4/8）、画面尺寸、留白、描边、背景等。
3. **导出**：
   - 单张 PNG（当前方向）；"导出全部方向"打包 ZIP，内含 `dir_0.png … dir_N.png` + `sheet.png`（精灵表）+ `recipe.json`（配方）。
   - **v1.1 起每张 PNG 内嵌生成参数**：三个 PNG 文本块 `Software` / `topdown:version` / `topdown:recipe`（iTXt，deflate 压缩），**不改动任何像素字节**；网页端"导入图片配方"可把当时配置恢复成界面状态；命令行对应 `inspect` / `rec apply`。
   - **v1.2 起可导出 Godot 预制体**：网页"导出 Godot 预制体"或 CLI `--godot-prefab`，额外产出裁剪 PNG + 纯内置节点的 `.tscn`（`StaticBody2D` + `CollisionPolygon2D` + `Sprite2D` + `Area2D`，碰撞层 = 地基投影、遮挡层 = 每块外轮廓），不挂脚本。
4. **自定义风格（风格工坊）**：上传自己的 4×4 图集（或逐角色单图 / 调色板）另存为新风格；点预览画面任意部位可查看部件纹理并单独染色 / 换图 / 描边 / 重置，写进配方。参数自动存浏览器 `localStorage`。

**代码 / 素材分布（来自文件清单，66 项，仅作下界）：**

- `js/`：网页核心逻辑——`app.js` / `catalog.js` / `geometry.js` / `materials.js` / `renderer.js` / `view.js` / `util.js` / `pngmeta.js` / `godot.js`，以及体积最大的 `js/atlases.js`（约 7.6 MB，内嵌 10 套图集）。
- `cli/`：命令行版——`tb.js` 入口 + `lib/`（`args / assets / config / embedded / env / json / png / render / spec / styles`）+ `selftest.js`。
- `css/app.css`、`index.html`：界面。
- `samples/`：示例输出与界面截图（约 20 余张 PNG）。
- `tools/`：开发者自测与资产生成脚本（`selftest.js`、`test_*.js`、`ui_test.js`、`build_assets.py` 等，**不参与出图，删掉也不影响普通用户**）。
- 顶层：`AGENTS.md`（给 AI agent 的精简起始指引）、`README.md` / `README_en.md`、`LICENSE`、`启动工具.bat`（用默认浏览器打开 `index.html`）、`tb.cmd`（命令行版快捷入口）。
- shields 报主语言 JavaScript 87.9%，与"核心逻辑集中在 `js/` + `cli/` Node 脚本"一致；无后端语言占比。

**版本节奏**：v1.0（网页首版：10 风格、46 建筑类型）→ v1.1（2026-10-30，新增命令行版 + PNG 内嵌元信息 + 网页导入图片）→ v1.2（2026-10-31，新增 Godot 预制体导出）。**v1.2 与 `pushedAt` 同日（2026-10-31）**，此后未见代码推送。

## 使用前需要注意

- **⚠️ 全部结论来自文档，未经运行验证**：我**未 clone、未安装、未运行、未构建**，未在浏览器里打开工具、未导出任何图片。README 描述的"双击即用""识别的浏览器兼容性""渲染效果"等均**未实测**。
- **⚠️ 上游 Godot 插件许可未核实**：`LICENSE` 明写本项目"引用其几何与参数规范，请遵守其相应许可"，但**上游插件 `hd2d_scene_tools` 的许可我未核实**。若用于分发或商用，需自行确认上游插件许可是否与 MIT 兼容。
- **⚠️ 图集 / 美术素材可能含第三方版权**：README 与 `LICENSE` **都主动提示**——内嵌的 10 套图集如涉第三方版权，使用 / 分发前请自行确认授权。**内嵌图集不等于可商用素材**。
- **⚠️ 许可证两源口径不一致**：`LICENSE` 文件是标准 MIT（`Copyright (c) 2026 Zengkailin`），但 shields 同期报 **not identifiable by github**（GitHub 未自动识别）。记录时以文件为准，并保留两源差异。
- **⚠️ 维护状况偏"一次性投放"**：`createdAt` 与 `pushedAt` 仅相隔 5 天（2026-10-26 → 2026-10-31），此后近一个月无代码推送；**贡献者 0、开放 Issue 0、0 Release**、tag 总数未核实。README 虽写"欢迎 Issue / Pull Request"，但目前没有第三方参与的痕迹——**能否持续维护未知**。
- **⚠️ 不是"零体积"**：纯前端不等于轻，`js/atlases.js` 单文件约 7.6 MB；且 README 提醒少数浏览器在 `file://` 下会限制内嵌数据解码，遇空白页需改用本地服务器（`python -m http.server 8000`）。
- **⚠️ 与 Godot 的随机序列不一致**：几何参数完全一致，但随机（PCG32 播种细节）不同；要"与 Godot 完全一致"须以本工具导出的 `recipe.json` 为准重建，不能指望同种子同结果。
- **⚠️ Godot 预制体的对齐有前提**：`.tscn` 的 `ext_resource` 必须指向**同一张裁剪 PNG**，换成尺寸 / 裁切不同的旧图会整体错位；俯角过低导致地基投影退化为线时会直接报错（README 自述）。
- **⚠️ 描述的"本地网页工具"含可选命令行**：从 README 看，普通出图确实零依赖（无需 Node / Python），但 agent / 批量场景需要 Node 18+。这一"零依赖"承诺我**未实际验证**。

## 什么时候会再看

- 需要**批量 / 参数化**产出 2D 俯视建筑像素图（同一建筑多方向、多参数变体、多风格）时。
- 想参考"**Godot 插件 → 纯前端网页移植版**"如何保持几何 / 参数一致、如何把图集内嵌进 JS 以支持 `file://` 双击的做法时。
- 想参考"**参数写进 PNG 文本块 + `recipe.json` 复现**"这种资产自描述与可复现工作流时。
- 评估"离线、纯前端、可脚本化（CLI）的确定性出图工具"时，作为与 AI 生图路径的对照。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同为"2D 游戏素材生成"，路径相反**：[agent-sprite-forge：给 Codex 的 2D 游戏精灵生成技能](agent-sprite-forge-给Codex的2D游戏精灵生成技能.md)——那篇用 **Codex 内置图像生成**出精灵 / 地图、靠 Python 脚本做确定性后处理；本篇**不用任何模型**，用参数化几何 + 光栅化**确定性地**渲染俯视建筑像素图。两篇都对接 Godot，可对照"**生成式生图**"与"**参数化出图**"两条产线。
- **都从 3D / 素材走向网页或引擎交付**：[dioramas：用 AI 生成素材做电影感 3D 网站](dioramas-用AI生成素材做电影感3D网站.md)——那篇把 AI 生成的 **3D 资产**做成 3D 网站（代码 MIT、生成资产 CC BY 4.0，素材与代码分许可）；本篇把 **3D 建筑"投影"成 2D 像素图**（MIT）。可对照"**3D 资产**"与"**3D 转 2D 像素**"两种交付形态。
- **同为"代码驱动的确定性渲染产线"**：[manim：数学动画引擎](manim-数学动画引擎.md)——两者都是"给参数 / 写代码 → 帧帧确定性渲染 → 文件产出"，可对照"**确定性渲染**"如何与"生成式生图"区分。
- **同为"前端 3D 渲染"，产物形态不同**：[LinearAbiltyCastingThreeJS：用 Three.js + 手写 GLSL 搭的技能施法 VFX 沙盒](LinearAbiltyCastingThreeJS-Threejs与手写GLSL的技能施法VFX沙盒.md)——本篇把 **3D 投影成 2D 像素图**（离线出图 / 精灵表）；那篇是**实时 3D 特效**（Three.js + 手写 GLSL）。可对照"**3D → 2D 静态像素**"与"**实时 3D 渲染**"。
- **同为"代码驱动的确定性像素产出"**：[pixelfx：244 个"每个都是一小段代码"的像素特效与配套 Claude Code 技能](pixelfx-244个像素特效与ClaudeCode技能.md)——本篇把 **3D 建筑确定性投影**成 2D 俯视像素图（同参数逐字节相同）；那篇把**像素特效确定性画成逐帧**（同种子逐帧相同）。可对照"**几何光栅化**"与"**逐帧绘制**"两种像素产线。

## 参考来源

- 项目仓库与 README：https://github.com/Zengkailin/parametric-topdown-pixel-architecture （README 中的徽章与相对链接（如指向 `cli/README.md` 的链接）为纯文本引述，未照抄为可点击相对链接）
- 许可证原文：根目录 `LICENSE`（MIT，1,367 字节，`Copyright (c) 2026 Zengkailin`，附上游 Godot 插件与第三方素材提示）
- 仓库文件清单（66 项，仅作下界）与 ungh 元数据（Star / Fork / 关注 / 创建 / 推送 / 分支 / releases 接口为空即 0 Release）
- shields（同期）：stars 250、forks 38、**0 开放 Issue**、贡献者 0、license **not identifiable by github**、`languages/top` javascript 87.9%、last-commit october、created-at october

以上信息核验于 2026-11-27（仅阅读 README、`LICENSE`、仓库文件清单与 ungh / shields 元数据；**未 clone、未安装、未运行、未构建**，Star / 维护状态与全部功能描述都可能随时间变动，实际效果未验证）。
