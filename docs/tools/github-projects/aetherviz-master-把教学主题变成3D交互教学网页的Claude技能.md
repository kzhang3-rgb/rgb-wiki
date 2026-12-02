# aetherviz-master：把任意教学主题变成 3D 交互教学网页的 Claude 技能

> 记录一个中文 **Claude 技能**（`andyhuo520/aetherviz-master`，自述为"互动教育可视化建筑师"）：你输入一个教学主题（如"牛顿第二定律""勾股定理"），它**生成一个单文件 HTML**——内含 Three.js 3D 场景 + SVG 图表 + 玻璃拟态 UI + 可折叠小测验，可直接存成 `lesson.html` 用浏览器打开。三件先记住的事：**它只是一个技能定义（3 个文件：`README.md` / `SKILL.md` / `LICENSE`），没有任何可运行代码、没有示例产物**；**运行时靠 CDN 拉 Three.js / Tailwind / KaTeX / D3，README 说的"零依赖"指的是"不需要本地文件"而不是"可离线"**；**关注度很高（ungh 报 1,680 Star / 275 Fork）但与维护现状反差大（1 位贡献者、`pushed` 停在 2026-04-20、0 Release）**。未安装、未载入技能、未生成任何网页。

- 状态：草稿
- 最近核验：2026-11-27（阅读 `master` 分支 `README.md`（4,506 字符）、`SKILL.md`（8,174 字符）、`LICENSE`（1,063 B）与 ungh / shields 元数据；**未 clone、未把技能装进任何 Agent、未生成任何 HTML、未审计输出质量**）
- 适用范围：给（类）Claude Code 的编码助手用的**技能包**（README 称"直接输入主题即可"）；产出为**单文件 HTML**，运行需现代浏览器 + WebGL + 联网（CDN）

## 核心结论

**项目自述（事实）**：

- 定位是"**互动教育可视化建筑师**"，把任意教学主题瞬间转成**沉浸式 3D 交互教学网页**；README / `SKILL.md` 给出的使用方式是通过 Claude Code：输入 `/aetherviz-master`，或直接输入主题（如"牛顿第二定律""匀速运动""光合作用"）。
- 输出规则写得很硬：**只能输出一个完整 HTML 文件**（从 `<!DOCTYPE html>` 到 `</html>`），**不加任何解释 / markdown / 代码块**；HTML 要求"零依赖外部文件"、可存成 `lesson.html` 直接打开、支持手机触控。
- 自动识别三件事：**学科**（物理 / 化学 / 生物 / 数学 / 天文 / 编程，切换配色主题）、**渲染方案**（Three.js 纯 3D / SVG 2D / 两者混合，按关键词判断）、**语言**（自动检测中英文并用对应语言输出）。
- 技术栈（`SKILL.md` 指定，均通过 CDN 引入）：**Three.js r134**（含内联简化版 OrbitControls）、**Tailwind CSS v3.4+**（`cdn.tailwindcss.com`）、**KaTeX 0.16.11**（公式）、**D3.js v7**（可选，数据驱动 SVG）。
- 页面结构固定为：顶部导航（重置 / 随机实验 / 全屏 / 关于）→ 左侧边栏（学习目标复选框、KaTeX 公式、原理讲解、为什么重要 / 现实应用）→ 中央 3D 画布 → 底部或右侧控制面板（实时滑块、播放 / 暂停 / 单步 / 速度）→ **可折叠小测验面板**（隐藏后收成右下角圆形悬浮按钮）。
- 版本自述 **5.0（SVG + Three.js 融合版）**，创建日期 2026-02-22，与仓库 `createdAt` 同日；README 更新日志只列了 v5.0 与 v4.0，两条都标 2026-02-22。

**我的判断（未经实测）**：

- 它本质是**一个提示词 / 规范文件**，不是软件。仓库里没有可执行代码、没有构建产物、没有示例 HTML；能不能出好页面，取决于承载它的模型是否遵守 `SKILL.md` 里那一长串规范（配色变量、组件布局、渲染模式识别逻辑），**这一点本笔记无法验证**。
- "**零依赖**"是就"不需要本地文件、单文件可分发"而言；**页面真跑起来仍要联网拉 CDN**（Three.js、Tailwind、KaTeX、D3），断网或 CDN 被墙时页面开不了。其中 `cdn.tailwindcss.com` 是 Tailwind 的**浏览器即时编译版**，官方定位是开发 / 试用，**不是生产分发方案**（未经实测）。
- 关注度（1,680 Star）与维护现状（**1 位贡献者、4 个开放 Issue、`pushed` 停在 2026-04-20、0 Release**）不匹配，更像"被大量收藏的技能模板"，**热度不等于成熟度或活跃度**（未经实测）。
- 支持的学科清单是**按关键词 + 内置模板**覆盖的（力学、光学、化学、生物、数学、天文、编程等），落到冷门主题时效果如何、会不会退化为泛泛的示意图，无法从文件层面判断（未经实测）。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [andyhuo520/aetherviz-master](https://github.com/andyhuo520/aetherviz-master)（规范名与输入一致） |
| 描述（API） | "AetherViz Master - 互动教育可视化建筑师，将任意教学主题转化为沉浸式3D交互网页" |
| 许可证 | **MIT**（`LICENSE`，1,063 B，Copyright (c) 2026 andyhu）；shields 亦报 MIT |
| 主语言 | shields `languages/top` **未取到有效值（返回 none）** → 主语言未核实；从文件看仓库几乎全是 Markdown，无代码 |
| 关注度 | **1,680 Star / 275 Fork / 11 关注**（ungh，2026-11-27）/ **1.7k Star / 285 Fork**（shields 同期）；两个口径并存 |
| 开放 Issue / 贡献者 | **4 开放 Issue / 1 贡献者**（shields）；贡献者仅 1 人（README 底部挂 contrib.rocks 头像墙） |
| 创建 / 最近推送 | **2026-02-22 创建**；`pushedAt` **2026-04-20**、`updatedAt` 2026-11-12 |
| 默认分支 / Release / 文件数 | `master`；**0 Release**（ungh `/releases` 返回空数组；tags 未取 → tag 总数**未核实**）；**3 个文件**（`LICENSE`、`README.md`、`SKILL.md`，ungh 清单） |
| 运行时依赖 | 生成页靠 CDN：Three.js r134（cdnjs）、Tailwind v3.4+（`cdn.tailwindcss.com`）、KaTeX 0.16.11（jsDelivr）、D3.js v7（可选，d3js.org） |
| 承载方式 | 作为 Claude Code（或同类）技能：`SKILL.md` 含 frontmatter `name: aetherviz-master` 与 description；README 称输入 `/aetherviz-master` 或直接输入主题 |
| 产出物 | 一个自包含 HTML 文件（README 建议存为 `lesson.html`），浏览器打开即用；**仓库内无任何示例产物** |

## 功能与形态

README 与 `SKILL.md` 描述的形态是"**输入主题 → 输出单页 3D 教学网页**"。它把一套固定的教学设计固化成规范：

- **3D 可视化引擎**：Three.js 场景 + HemisphereLight / DirectionalLight、MeshStandard / Phong 材质、ArrowHelper 矢量（力红 / 速度蓝 / 加速度绿）、Points 粒子系统、轨迹线（固定长度缓冲每帧 shift + push）、内联 Verlet / Euler 物理积分、Raycaster 点击高亮、Sprite 标签。
- **SVG 增强层**：在 3D 画布上叠一层透明 SVG（`pointer-events:none`），用 D3 画函数曲线、坐标系、柱状 / 散点图、流程图、图例；并用 `Vector3.project(camera)` 做 **3D→2D 坐标同步**（相机移动时标注实时跟随）。
- **渲染方案自动识别**：一个 `detectRenderMode(topic)` 函数按关键词分流——含"运动 / 粒子 / 分子 / 天体…"走**纯 3D**；含"函数 / 图像 / 曲线 / 几何…"走**SVG**；含"牛顿 / 波动 / 能量 / 电磁…"或两者兼有走**混合模式**。
- **学科自动配色**：物理蓝、化学橙红、生物翠绿、数学金黄、天文深蓝、编程青，各一套渐变 + 玻璃拟态变量（`--glass-bg` 等）。
- **教学功能**：可勾选的学习目标、KaTeX 多行公式、生动比喻式原理讲解、"为什么重要 + 现实应用 + 扩展阅读"、可折叠小测验面板、播放 / 暂停 / 单步 / 速度倍率、重置与"随机实验"按钮。

## 使用前需要注意

- **⚠️ 它只是技能定义，没有任何可运行代码或示例。** 仓库仅 3 个文件（`README.md`、`SKILL.md`、`LICENSE`），**无源码、无构建产物、无示例 HTML**；本笔记**未安装、未载入技能、未生成任何网页**，页面质量、是否真能达到 README 说的"60fps / 专业品质"**无法验证**。
- **⚠️ README 的"项目结构"与实际不符。** README 列出 `├── README.md / LICENSE / SKILL.md / docs/skill.md`，但 `docs/skill.md` 实测 **404**（ungh 文件清单也只有 3 项）——**该结构段是过期或设想中的**，别按它找文件。
- **⚠️"零依赖"不等于"可离线"。** README 的"零依赖"指的是不依赖本地文件、单文件可分发；**页面运行时仍要联网拉 CDN**（Three.js、Tailwind、KaTeX、D3）。断网或 CDN 不可达时页面打不开。其中 `cdn.tailwindcss.com` 是 **Tailwind 浏览器即时编译版**（官方定位为开发 / 试用），用于生产分发并不合适。
- **⚠️ 关注度与维护现状不匹配。** 1,680 Star 很高，但 **1 位贡献者、4 个开放 Issue、`pushed` 停在 2026-04-20、0 Release**（核验于 2026-11-27）。**高 Star ≠ 高活跃**，用热度判断可持续性会失真。
- **⚠️ 效果取决于承载模型是否遵守规范，而非代码。** 项目把"教学设计 + 渲染规范"写死在 `SKILL.md` 里（含配色变量、页面结构、禁用项），实际产出质量由执行它的 Agent / 模型决定；**规范写得很细，但没有任何自动化测试或质量校验**（未实测）。
- **⚠️ 主语言未核实。** shields `languages/top` 未返回有效值；从文件构成看仓库基本只有 Markdown，**不存在可编译的"主语言"**，凡引用语言比例的来源需自行确认。
- **⚠️ 许可为 MIT 但"按其现状提供"。** 可自由使用 / 修改 / 分发，但**不含任何担保**；生成内容再分发给他人时，请自行确认所用 CDN 资源与教学素材的合规性。

## 什么时候会再看

- 想参考"**把一类教学内容的生成规范完整写进一个 Skill 文件**"时（学科识别、渲染模式分流、页面结构、配色变量、红线都集中在一个 `SKILL.md`）。
- 需要一个"**输入主题 → 输出单页 3D 教学网页**"的现成提示词模板，或想改造它的配色 / 组件规范时。
- 想对比"**用 Three.js + SVG 混合渲染做教学可视化**"这条技术路线时（见下"相关笔记"）。
- 想核实它是否真的活跃（例如出现新 Release、贡献者变多、`pushed` 更新）时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同属"给编码助手的中文教学内容生成技能"，产物形态不同**：[whiteboard-teacher-video：把讲解稿变成手绘讲解视频的技能](whiteboard-teacher-video-把讲解稿变成手绘讲解视频的技能.md)——那篇是把讲解稿变成**手绘动画视频**（rough.js 代码逐笔绘制 + 配音 + 字幕，产出 mp4）；本篇是把教学主题变成**单页 3D 交互网页**（Three.js + SVG，产出 HTML）。可对照"**做成视频**"与"**做成可交互网页**"两条教学产物路线，且两者都是"技能定义 + 代码确定性绘制"。
- **同属"教学 / 学习用途的可视化"，侧重不同**：[algorithm-visualizer：交互式在线算法可视化平台](algorithm-visualizer-交互式算法可视化平台.md)——那是**跑代码、逐步骤可视化算法执行**的在线平台（面向算法过程）；本篇是**输入主题即生成 3D 教学网页**的技能（面向学科概念讲解）。可对照"**看算法怎么跑**"与"**把概念画成可交互页面**"。
- **同属"用代码把数学 / 概念画出来"**：[manim：数学动画引擎](manim-数学动画引擎.md)——那是 Python 定义场景、**帧帧确定性渲染**数学动画的引擎；本篇是**一次性生成交互网页**的技能。一个产出视频、一个产出可交互 HTML。
- **同为"Three.js 前端 3D"，形态不同**：[LinearAbiltyCastingThreeJS：用 Three.js + 手写 GLSL 搭的技能施法 VFX 沙盒](LinearAbiltyCastingThreeJS-Threejs与手写GLSL的技能施法VFX沙盒.md)——本篇是**一次性生成 3D 教学网页的 Claude 技能**（输出单文件 HTML、CDN 拉 Three.js）；那篇是**可直接 `npm run dev` 跑起来的实时特效沙盒**（手写 GLSL、938 个实时参数）。可对照"**生成 3D 网页**"与"**手写实时 VFX**"两种 Three.js 用法。
- **同为"Three.js 三维场景"，来源与形态不同**：[3d-model-anything：用 iPhone 扫描房间、重建可编辑的 Three.js 场景](3d-model-anything-用iPhone扫描重建可编辑Threejs房间.md)——那是**用 iPhone 扫描重建、可在 Three.js 里编辑的房间场景**（App + 技能链）；本篇是**一次性生成 3D 教学网页的 Claude 技能**。可对照"**重建真实三维场景**"与"**生成教学三维网页**"两种 Three.js 用途。

## 参考来源

- GitHub 仓库：<https://github.com/andyhuo520/aetherviz-master>
- 原文：`README.md`（4,506 字符，含能力清单、主题领域、技术栈、示例与更新日志）、`SKILL.md`（8,174 字符，含配色变量、渲染方案、输出规则与 Three.js 模块要求）、`LICENSE`（1,063 B，MIT，Copyright (c) 2026 andyhu）
- 元数据来源：ungh.cc（`repos` / `files`（3 项）/ `releases`（空））与 shields.io 徽章（`stars` / `forks` / `issues` / `contributors` / `license` / `last-commit` / `created-at`），均于 2026-11-27 核验；`languages/top` 未取到有效值
- CDN 依赖（README / `SKILL.md` 列）：Three.js r134（cdnjs）、Tailwind v3.4+（`cdn.tailwindcss.com`）、KaTeX 0.16.11（jsDelivr）、D3.js v7（d3js.org）

以上信息核验于 2026-11-27：Star / 版本可能变化。**未 clone、未安装技能、未生成任何 HTML、未审计输出质量**；仓库内**无源码与示例产物**，功能、性能与技术栈均为 `README.md` / `SKILL.md` 自述，本笔记未独立验证；`docs/skill.md` 实测缺失，README 的"项目结构"段与实际不符。
