# LinearAbiltyCastingThreeJS：用 Three.js + 手写 GLSL 搭的技能施法 VFX 沙盒

> 一个"只看效果、不改资产"的实时特效沙盒：仓库名 `LinearAbiltyCastingThreeJS`（README 标题 **Elemental Sandbox**），用 **Three.js + Vite + 手写 GLSL** 做 **6 个技能**的施法特效（冰棱 / 雷矛 / 陨石 / 光柱 / 电笼 / 冰环），**不依赖任何贴图与精灵图**——晶体、闪电、光柱、粒子全部由几何与着色器实时生成，并把 **938 个参数**做成可实时拖动的滑块（**暂停中也能改**）。

- 状态：草稿
- 最近核验：2026-12-01（阅读 `main` 分支 `README.md`（约 37.8 KB）、`LICENSE`、文件清单（113 项）、Release 列表与 ungh / shields 元数据；**未 clone、未 `npm install`、未运行、未在浏览器里看过任何效果、未复现任何性能数字**）
- 适用范围：前端 / 图形方向（Node + npm + Vite；现代浏览器 + WebGL）；想研究"**实时技能特效如何用程序化几何 + 着色器实现，并把参数做成实时编辑器**"时参考

## 核心结论

**事实：**

- 仓库 `achrefelouafi/LinearAbiltyCastingThreeJS`；README 标题为 **Elemental Sandbox**，自述 "A skillshot VFX sandbox built with Three.js, Vite and hand-written GLSL"。仓库**未填 description**。
- 许可 **MIT**（`LICENSE`，Copyright (c) 2026 mohamedachrefelouafi）。
- 主语言 **JavaScript**（shields `languages/top` 98.0%）；工程用 **Vite** 构建。
- 含 **6 个技能**：**Q 冰棱（Frost Lance）· E 雷矛（Storm Lance）· R 陨石（Cinder Fall）· F 光柱（Nova Beam）· V 电笼（Voltaic Snare）· X 冰环（Glacial Crown）**；其中 V / X 为**"远施法"（far cast）**——用**圆形**瞄准（回答"这一发要占多大地方"），其余 4 个为**线施法**（LoL 式地面箭头）。
- **全程程序化**：晶体是程序化几何、闪电是顶点着色器摆位的 ribbon、陨石是 CPU 用断裂面切出的 icosphere、光柱是三条半径的参数化 tube、电笼是同一 ribbon 沿四类参数路径编织；箭头 / 瞄准圈 / 霜痕 / 灼痕 / 熔岩裂纹是 SDF 与噪声着色器，雾 / 火花 / 碎屑 / 闪烁是 GPU 粒子。**除角色 FBX / HDR / 一张角色贴图外无任何图像资产**。
- README 自述 **938 个实时参数**（lil-gui 编辑器），**暂停（`P`）时仍可实时改**；粒子为 **GPU 模拟的实例化四边形**，运动 / 尺寸 / 渐变全在着色器里算。
- 角色为 **4 个 Mixamo FBX**（1 个 Idle + 3 个施法动作，同一骨架、按骨骼名绑定，无需重定向）；HDR 仅作 IBL 与冰面反射、不显示为天空。
- 关注度 ungh **1241 Star / 6 关注 / 238 Fork** vs shields **1.3k / 243**、**4 open Issue、2 贡献者**；**2026-08-06 创建**、`pushedAt` **2026-09-23**（元数据 `updatedAt` 2026-11-23）；默认分支 **`main`**；**0 Release**；**113 文件**。
- 仓库 `src/archive/` 保留旧版"四元素（火 / 水 / 土 / 气）自由笔画沙盒"，**未被主应用引用、Vite 不会打包**。

**判断：**

- 这更像一份"**实时特效的实现笔记 + 参数试验台**"，而不是可直接用于生产的特效库：它是**单个演示场景**，不含可安装的包 / 组件导出接口。
- 它的核心价值在**方法**：把"特效 = 维度留在 GPU、CPU 只记随机种子与时间戳"这条规则贯彻到底，并用"**设置即 API**"（`src/config/settings.js` 为唯一真源）换来"**暂停中也能改参数**"。
- **维护状态偏"一次性投放"**：`pushedAt` 停在 **2026-09-23**（约 2 个月前），0 Release、2 贡献者，README 也列出若干"已知粗糙处"（晶体半透明排序、地面为单一平面、畸变 pass 空跑等）。

## 项目信息

| 项 | 值（2026-12-01 核验） |
| --- | --- |
| 仓库 | `achrefelouafi/LinearAbiltyCastingThreeJS`（README 标题 Elemental Sandbox） |
| 用途自述 | A skillshot VFX sandbox built with Three.js, Vite and hand-written GLSL |
| 许可 | **MIT**（`LICENSE`，Copyright (c) 2026 mohamedachrefelouafi） |
| 主语言 | **JavaScript**（shields 98.0%） |
| 技术栈 | Three.js · Vite · 手写 GLSL |
| 关注度 | ungh **1241 Star / 6 关注 / 238 Fork** vs shields **1.3k / 243**、**4 open Issue、2 贡献者** |
| 时间 | 创建 **2026-08-06**；`pushedAt` **2026-09-23**；`updatedAt` 2026-11-23 |
| 默认分支 / Release / 文件 | `main` / **0 Release** / **113 文件** |

## 功能与形态

- **6 个技能**：4 个线施法（冰棱 / 雷矛 / 陨石 / 光柱）+ 2 个远施法（电笼 / 冰环，圆形瞄准、厚边界表示"占地范围"）。
- **两种瞄准几何**：`AimIndicator`（单张地面 quad，SDF 画箭头，按"米"而非 UV 量测）与 `ZoneIndicator`（远施法圆 + 施法者脚下的 reach ring）。
- **编辑器**：`G` 开 lil-gui 面板，文件夹含 Presets / Global / Aim indicator / Far-cast circle / 各技能 / Environment / Post processing / Camera / Character；Preset 存 `localStorage`，可导入导出 JSON。
- **渲染管线**：深度 prepass（半分辨率）→ 畸变 pass（当前空跑，留作折射钩子）→ Composer（折射 → bloom → ACES tonemap → grade）。
- **工程结构**：`src/abilities`（技能基类与 6 个实现）· `animation` · `assets`（程序化几何）· `config/settings.js` · `core` · `effects` · `input` · `materials` · `particles` · `postprocessing` · `shaders/lib` · `ui` · `world` · `archive`（旧版）。
- **常用操作**：Q / E / R / F / V / X（或 1–6）选技能，左键施法，右键拖拽转相机、滚轮缩放，`P` 暂停（编辑器仍生效），`C` 清空特效，`G` 开编辑器，`H` 隐藏操作面板。

## 使用前需要注意

- **⚠️ 这是"沙盒 / 演示"，不是可安装的特效库**（无包导出、无 API 文档），拿去复用需要自己读源码抽方法。
- **⚠️ 未运行、未复现**：本篇所有效果描述与性能数字（如"一轮 32 draw calls"）均来自 README 自述，未在浏览器里验证。
- **⚠️ 二进制资产另带许可**：README 末段写明**内含的 HDR 探针与角色 FBX 保留各自原始许可**，只有代码按本仓 MIT；商用前需逐个确认。
- **⚠️ 仍属早期**（2026-08 创建、0 Release、2 贡献者、`pushedAt` 停在 2026-09-23），README 自列"已知粗糙处"（半透明晶体排序、地面为单一平面、畸变 pass 空跑、远施法继承平面假设等）。
- **⚠️ 平台门槛**：需 Node + npm + Vite 与支持 WebGL 的现代浏览器；README 建议有桌面 GPU（按 60 fps 调优）。
- **⚠️ 仓库名有拼写**：`LinearAbiltyCastingThreeJS`（Abilty 缺 t），核验与引用时注意原样保留。
- **⚠️ README 徽章与相对链接**：本笔记已按本库规则改写成纯文本或 https 绝对链接。

## 什么时候会再看

- 想研究"**把实时技能特效的维度全部留在 GPU、CPU 只存随机种子与时间戳**"这条规则时。
- 想做"**设置即 API + 暂停中也能实时改参数**"的特效编辑器时。
- 想在"**SDF 画地面指示器 / ribbon 画闪电 / tube 画光柱**"这几类程序化特效做法里找参照时。
- 想对照"**纯 Web（Three.js + GLSL）特效 vs Unity / Unreal 特效**"两条技术路线时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同为"Three.js 前端 3D"，一个是要点开跑的 VFX 沙盒、一个是产出网页的技能**：[aetherviz-master：把任意教学主题变成 3D 交互教学网页的 Claude 技能](aetherviz-master-把教学主题变成3D交互教学网页的Claude技能.md)——那篇是**技能定义**（生成单文件 HTML、CDN 拉 Three.js）；本篇是**可直接 `npm run dev` 跑起来的实时特效场景**。可对照"**生成 3D 网页**"与"**手写实时 VFX**"两种 Three.js 用法。
- **同为"Three.js 做 3D 网页 / 场景"，驱动方式不同**：[dioramas：用 AI 生成素材做电影感 3D 网站](dioramas-用AI生成素材做电影感3D网站.md)——那篇靠 **AI 生成 3D 资产**做电影感站点（观感驱动、素材重）；本篇**零图像资产**、全靠几何 + 着色器实时生成（结构 / 算法驱动）。可对照"**素材组装**"与"**程序化实时**"两条路线。
- **同为"前端 3D 渲染"，产物形态不同**：[parametric-topdown-pixel-architecture：把参数化 3D 建筑渲成 2D 俯视像素图的本地网页工具](parametric-topdown-pixel-architecture-把参数化3D建筑渲成2D俯视像素图的网页工具.md)——那篇把 **3D 投影成 2D 像素图**（离线出图 / 精灵表）；本篇是**实时 3D 特效**。可对照"**3D → 2D 静态像素**"与"**实时 3D 渲染**"。
- **同为"用代码把视觉画出来"，渲染时机不同**：[manim：数学动画引擎](manim-数学动画引擎.md)——那是 Python 定义场景、**帧帧确定性渲染**成视频；本篇是**浏览器里的实时渲染**。可对照"**离线渲染视频**"与"**实时 GPU 渲染**"。

## 参考来源

- 项目仓库与 README：https://github.com/achrefelouafi/LinearAbiltyCastingThreeJS
- 许可证：https://raw.githubusercontent.com/achrefelouafi/LinearAbiltyCastingThreeJS/main/LICENSE（MIT，Copyright (c) 2026 mohamedachrefelouafi）
- 元数据（Star / Fork / 关注 / 创建与推送时间 / 默认分支 / Release / 文件清单）：ungh.cc `repos`、`releases`、`files` 接口，2026-12-01
- shields 徽章（`stars` / `forks` / `issues` / `contributors` / `license` / `languages/top` / `last-commit` / `created-at`），2026-12-01

以上信息核验于 2026-12-01。
