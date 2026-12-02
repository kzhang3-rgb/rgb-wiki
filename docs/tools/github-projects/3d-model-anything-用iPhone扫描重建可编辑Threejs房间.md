# 3d-model-anything：用 iPhone 扫描房间、重建可编辑的 Three.js 场景

> 一句话值得记住的取舍：它不是"一键扫描出完美模型"，而是一套"**iPhone App 记录证据 → `scan-to-threejs` Agent 技能引导重建 → Three.js 浏览器里查看可编辑场景**"的**迭代式三维重建流程**；最需要先分清的是**分发与许可的边界**——**代码与技能是 MIT，但仓库只分发了"办公室"这一个示例房间**，示例的图片 / 贴图另有[资产条款](https://github.com/wesbos/3d-model-anything/blob/main/ASSETS-LICENSE.md)，原始扫描件不公开、**App Store 尚未发布**。

- 状态：草稿
- 最近核验：2026-12-01（阅读 `main` 分支 `README.md`（约 58 行）、`LICENSE`（MIT 头部）、文件清单（374 项）与 Release 列表（0 条），以及 ungh.cc / shields.io 元数据；**未 clone、未 `npm install`、未运行 viewer、未用 iPhone 扫描任何房间、未载入 `scan-to-threejs` 技能、未复现任何重建效果**）
- 适用范围：带 **LiDAR** 的 iPhone / iPad（扫描；非 LiDAR 设备只能导入与查看）；查看 / 开发需 **Node.js 22.12+**；想研究"**把 Agent 技能接到一个具体三维重建工程上**"这条做法的读者

## 核心结论

**事实：它是什么。** 仓库 `wesbos/3d-model-anything`，README 标题 **`3D Model Anything`**；description 为 `Capture iPhone LiDAR and photos, reconstruct editable Three.js rooms, and explore them in a browser.`。README 自述一句话："**Capture a room on an iPhone, then use its geometry and photographs to build an editable Three.js scene with an AI coding agent.**"（在 iPhone 上采一个房间，再用它的几何与照片、借助 AI 编码 Agent 搭出一个可编辑的 Three.js 场景）。仓库包含四件东西：**3D Model Anything iPhone App** · **Three.js viewer** · **`scan-to-threejs` Agent 技能** · **Wes Bos 的办公室示例**。可在线看办公室示例：<https://wesbos.github.io/3d-model-anything/>。

**事实：它把"流程"摆在定位正中央。** README 明确："**The app records the evidence. The skill guides an agent through measurement, modeling and matched-camera visual comparisons. This is an iterative reconstruction workflow, not a one-click scan-to-perfect-model converter. The current workflow focuses on rooms and interiors.**"——即 **App 负责取证、技能负责引导测量 / 建模 / 对齐相机的视觉比对**，且**这是迭代式流程、不是一键成模型**，当前聚焦**房间与室内**。

**事实：三块东西怎么用。**
- **Viewer**：用 **Node.js 22.12+**，`npm ci` 然后 `npm run dev`，开 <http://localhost:5188>；提供 **dollhouse / 行走 / 俯视 / 线框 / knolling** 五种视角，playground 在 `/play.html?room=office-v4&mode=fpv`。
- **iPhone App**：见 `apps/house-capture/README.md`（Xcode 构建、设备要求、扫描与分享）；**扫描需带 LiDAR 的 iPhone / iPad**，非 LiDAR 设备可导入与查看。房间 / 会话经系统分享面板导出，解包到被忽略的 `data/captures-in/<room>/` 目录；导出沿用既有的 **`house-capture/5` 契约**（改 App 名不会改文件）。
- **技能**：位于 **`.agents/skills/scan-to-threejs/SKILL.md`**；在支持本地技能的 Agent 里打开本仓库，让它用 **scan-to-threejs** 处理你导出的包。示例请求："Use scan-to-threejs to rebuild the room in data/captures-in/my-room. Inspect the measurements and photos, create an editable scene, and compare rendered views with the original photographs." 先读 **格式指南** `references/house-capture.md` 与 **工程布局** `references/project-layout.md`；**辅助脚本需 Python 3**，照片比对需 **Pillow**，可选深度重建需 **NumPy / Open3D / Pillow**；采集脚本用 **`agent-browser` CLI**。新房间放 `demos/<id>/` 并注册进 `demos/index.ts`。

**事实：分发与许可的边界（最该先记的一条）。**
- 许可：根 `LICENSE` 为 **MIT License**（`Copyright (c) 2026 Wes Bos`），但 **`LICENSE` 末行明确"Files under `data/` and `docs/images/thumb-1.png` are excluded; see `ASSETS-LICENSE.md`"**——即 **`data/` 与示例缩略图不在 MIT 覆盖内**，走单独的资产条款。shields 徽章对许可的判定是 **"not identifiable by github"**（侧写：仓库把资产单列，GitHub 未能识别出单一许可）。
- README 的 "Privacy and licensing" 一节：**只分发了办公室这一个示例**，**不包含**其他房间、连通户型布局、原始扫描包与开发版 Git 历史；"**Keep your captures private; inspect assets before publishing your own demo.**"；**可复用的源码与技能按 MIT**，**随附的办公室图片 / 贴图另有资产条款**，**第三方商标、艺术品与所描绘的产品不在代码许可内**。

**事实：元数据快照。** 主语言 **Swift 60.4%**（shields `languages/top`，与"iPhone App 占比较大"一致）。关注度 ungh **3192 Star / 26 关注 / 478 Fork**、shields **3.2k Star / 478 Fork**（**两源一致**）；**8 个 open Issue、1 位贡献者**。**2026-10-21 创建**、`pushedAt` **2026-10-27**（`updatedAt` **2026-11-30**）；默认分支 **`main`**；**0 个 Release**；**374 个文件**（`data` 213 · `apps` 59 · `demos` 50 · `.agents` 22 · `packages` 17 · `docs` 3 · `.github` 2）。

**判断：**

- **它的价值是"把 Agent 技能接到一个真三维工程上"的样板，而不是"又一个扫描 App"。** README 的定位很克制：**App 只负责记录证据**，**技能负责测量 / 建模 / 对齐相机比对**，并**明说这是迭代流程、不是一键转换**。对想研究"**让编码 Agent 在真实几何 + 照片的约束下做三维重建**"的人来说，`.agents/skills/scan-to-threejs/` 的组织方式（技能 + `references/` 格式与布局 + Python 辅助 + `agent-browser` 采集）比"能扫多大房间"更值得读。
- **真正要先看清的是"许可分层 + 只发一个示例"。** 这类项目最容易踩的坑是：看到 MIT 就以为整仓随便用。实际是 **代码与技能 MIT、`data/` 与示例图另计、第三方商标 / 艺术品不在内**；而且**仓库只带办公室一个示例，原始扫描与照片采集不发布**——**"能跑起来看"与"能拿到它那套数据"是两回事**。
- **热度和"完成度"要分开看。** **3192 Star / 478 Fork** 很高（作者 Wes Bos 本身有影响力），但 **1 位贡献者、8 个 open Issue、0 Release、`pushedAt` 停在 2026-10-27**（`updatedAt` 2026-11-30 多半是 star 刷新）。**高 Star 不代表它已经是一个可长期依赖的工具链**；README 也自述 App 是 **source-available**、**App Store 尚未发布**（"Do not assume an App Store download is available yet."）。
- **门槛是硬件 + 流程，不是装个 App。** **扫描需带 LiDAR 的 iPhone / iPad**；要用技能重建还需 **Node 22.12+、Python 3（照片比对加 Pillow、可选深度重建加 NumPy / Open3D）、`agent-browser` CLI**，并理解"导出 → 解包到 `data/captures-in/` → 让 Agent 重建"这条链路。
- **可信度：** README 短小、边界写得清楚（迭代流程、只发办公室示例、App Store 未发布、资产另计）；但**本文未 clone、未运行、未扫描、未载入技能、未复现任何重建效果**，所有描述均来自 README 与 ungh / shields 元数据。

## 项目信息

| 项 | 值 |
|----|----|
| 仓库 | `wesbos/3d-model-anything` |
| README 标题 | `3D Model Anything` |
| 定位 | iPhone LiDAR 采集 + 照片 → 可编辑 Three.js 房间，浏览器查看；配套 `scan-to-threejs` Agent 技能 |
| 许可 | **源码与技能 MIT**（`Copyright (c) 2026 Wes Bos`）；但 **`data/` 与 `docs/images/thumb-1.png` 除外**（见 `ASSETS-LICENSE.md`）；**第三方商标 / 艺术品 / 所描绘产品不在代码许可内**；shields 判为 "not identifiable by github" |
| 主语言 | **Swift**（shields 60.4%） |
| 关注度 | ungh **3192 Star / 26 关注 / 478 Fork** vs shields **3.2k / 478**（**两源一致**） |
| 社区 | **8 open Issue、1 贡献者** |
| 创建 / 推送 | **2026-10-21 创建**、`pushedAt` **2026-10-27**（`updatedAt` 2026-11-30） |
| 默认分支 | **`main`** |
| Release | **0** |
| 文件数 | **374**（`data` 213 · `apps` 59 · `demos` 50 · `.agents` 22 · `packages` 17 · `docs` 3 · `.github` 2） |
| 运行前提 | Viewer：**Node.js 22.12+**（`npm ci` / `npm run dev`，端口 5188）；扫描：**带 LiDAR 的 iPhone / iPad**；技能：**Python 3**（+ Pillow / 可选 NumPy、Open3D）、**`agent-browser` CLI** |
| 在线示例 | <https://wesbos.github.io/3d-model-anything/> |

## 功能与形态

- **iPhone App（`apps/house-capture/`）**：用 LiDAR + 照片采集房间，经系统分享面板导出；导出沿用 **`house-capture/5` 契约**；App 为 source-available，**App Store 尚未发布**。
- **Three.js Viewer**：`npm run dev` 后开 `http://localhost:5188`；**dollhouse / 行走 / 俯视 / 线框 / knolling** 五种视角；playground `/play.html?room=office-v4&mode=fpv`；`npm run build` / `npm run preview`。
- **`scan-to-threejs` 技能（`.agents/skills/scan-to-threejs/`）**：引导 Agent 走"测量 → 建模 → 对齐相机视觉比对"；先读 `references/house-capture.md`（格式）与 `references/project-layout.md`（布局）；辅助脚本需 Python 3。
- **工程约定**：新房间放 `demos/<id>/` 并注册在 `demos/index.ts`；办公室示例保留 `office-v2` / `office-latest` / `office-v4` 等重建层以保住最终几何。

## 使用前需要注意

- **⚠️ 不是"一键扫描成模型"。** README 自述这是"**迭代式重建流程（iterative reconstruction workflow），不是一键出完美模型的转换器**"，当前聚焦**房间与室内**；期望"扫一下就拿到成品"会失望。
- **⚠️ 许可分层：MIT 有例外。** 根 `LICENSE` 的 MIT **不覆盖 `data/` 与 `docs/images/thumb-1.png`**（走 `ASSETS-LICENSE.md`）；**随附办公室图片 / 贴图另有资产条款**，**第三方商标、艺术品与所描绘产品不在代码许可内**。**"代码可自由使用"不等于"仓库里的资产可自由使用"，再分发 / 商用前请逐个回源核对。**
- **⚠️ 仓库只分发了"办公室"一个示例。** **其他房间、连通户型、原始扫描包与开发版 Git 历史均不包含**；**Scan 与 Overlay 模式在该示例中被禁用**（对自己的房间仍需参考资产才可用）。README 提醒"**保持你的采集私有、发布自己的 demo 前先检查资产**"。
- **⚠️ App 未上架 App Store。** 仓库为 source-available，**上架是另外一步**，README 明确"**不要假设目前能从 App Store 下载**"。
- **⚠️ 硬件与工具链门槛具体。** **扫描需带 LiDAR 的 iPhone / iPad**（非 LiDAR 只能导入 / 查看）；Viewer 需 **Node.js 22.12+**；技能辅助脚本需 **Python 3**、照片比对需 **Pillow**、可选深度重建需 **NumPy / Open3D / Pillow**；采集脚本用 **`agent-browser` CLI**。**不是"clone 就能扫"。**
- **⚠️ 项目较新、单人主导、无发行版。** **2026-10-21 创建、0 Release、1 贡献者、8 个 open Issue、`pushedAt` 停在 2026-10-27**；`updatedAt` 2026-11-30 可能仅 star 刷新。**接口与目录结构可能变动**，依赖前建议锁版本 / 锁 commit。
- **⚠️ 本文未做任何实测。** **未 clone、未 `npm install`、未运行 viewer、未用 iPhone 扫描任何房间、未载入 `scan-to-threejs` 技能、未复现任何重建效果**；上述行为均来自 `README` 与 ungh / shields 元数据，引用前请自行核对当前版本。
- **⚠️ README 中图示、视频与相对链接已改写为纯文本或 https 绝对链接**；关注度数据为 **2026-12-01 快照**。

## 什么时候会再看

- 想研究"**把 Agent 技能接到一个真实三维重建工程上**"（技能 + `references/` 格式与布局 + Python 辅助 + `agent-browser` 采集）时。
- 想参考"**iPhone LiDAR 取证 → 几何 + 照片重建 → 浏览器里查看可编辑 Three.js 场景**"这条端到端链路时。
- 想对照"**iPhone 端侧传感器用于三维重建**"的不同做法时（见下"相关笔记"）。
- 想参考"**代码 MIT、示例资产另计、只发一个示例**"这类**分层许可 + 小范围分发**的写法时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同为"用 iPhone 的传感器把现实扫进三维"，产物不同**：[FaceFrame：用 iPhone 扫头设计可 3D 打印眼镜（TrueDepth + 端侧 GNM 拟合）](FaceFrame-用iPhone扫头设计可3D打印眼镜.md)——那是**扫头 → 端侧重建 → 导出可 3D 打印眼镜**（TrueDepth + TSDF + GNM，全在设备上）；本篇是**扫房间 → 借助 Agent 技能重建 → 浏览器里查看可编辑 Three.js 场景**（LiDAR + 照片 + 编码 Agent）。可对照"**端侧一键出成品**"与"**迭代式 + Agent 参与**"两条重建路线。
- **同为"Three.js + Agent 技能产出三维内容"，形态不同**：[director-desk：面向 AI 视频的三维预演工具](director-desk-面向AI视频的三维预演工具.md)——那是 **Electron + three.js 的桌面三维预演工具**，用 **MCP / Skill 让 Agent 直接编辑工程**（产出参考视频与提示词）；本篇是**用 `scan-to-threejs` 技能把采集数据重建为可编辑 Three.js 工程**（Web viewer 里查看）。可对照"**预演生成三维**"与"**采集重建三维**"，以及两者"Agent 编辑三维工程"的共同做法。
- **同为"Three.js 生成 / 呈现三维"，入口不同**：[aetherviz-master：把任意教学主题变成 3D 交互教学网页的 Claude 技能](aetherviz-master-把教学主题变成3D交互教学网页的Claude技能.md)——那是一个**把教学主题变成单文件 3D 交互网页的 Claude 技能**（CDN 拉 Three.js、无真实几何）；本篇是**基于真实采集的几何 + 照片重建场景**（本地 viewer、可编辑工程）。可对照"**凭主题生成**"与"**据采集重建**"两种 Three.js 三维来源。
- **相关对照**：[Kornia：给 PyTorch 补上可微几何与可微图像处理的计算机视觉库](kornia-用于空间AI的几何计算机视觉库.md)——一句话概括：它是**构建在 PyTorch 之上的可微计算机视觉库**，把 1,200+ 个图像处理、几何视觉、特征匹配与相机模型算子做成**可在 GPU 上批处理、可反向传播**的 `nn.Module` / 函数，卖…。

## 参考来源

- 仓库主页：<https://github.com/wesbos/3d-model-anything>
- README（`main` 分支）：<https://raw.githubusercontent.com/wesbos/3d-model-anything/main/README.md>
- LICENSE（`main` 分支，MIT，含 `data/` 与 `docs/images/thumb-1.png` 除外声明）：<https://raw.githubusercontent.com/wesbos/3d-model-anything/main/LICENSE>
- 资产条款：<https://github.com/wesbos/3d-model-anything/blob/main/ASSETS-LICENSE.md>
- 在线办公室示例：<https://wesbos.github.io/3d-model-anything/>
- 元数据来源：ungh.cc（`repos` / `releases` / `files`）与 shields.io 徽章，均于 2026-12-01 核验

以上信息核验于 2026-12-01。
