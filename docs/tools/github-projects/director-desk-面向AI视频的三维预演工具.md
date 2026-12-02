# director-desk：面向 AI 视频的三维预演工具

> 记录这个叫"导演台 / DirectorDesk"的工具——用三维场景搭景、编排人物动作走位与摄影机调度，导出参考视频（普通 + 深度）与配套提示词供 AI 视频生成使用；也记下三个使用前要点：**自有代码 MIT 但含第三方非商业模型**、**是 Electron 桌面应用（Windows / Linux）**、以及它从视频"反推"动作依赖 MediaPipe / Human3R / FlowHMR。

- 状态：草稿
- 最近核验：2026-11-24（阅读 `main` 分支 `README.md`、`README.en.md`、`package.json`（2.1 KB）、根 `LICENSE`（MIT，1,103 字节）、`docs/` 下部分文档名、文件清单（940 项）、ungh.cc / shields.io 元数据、Release 列表；**未 clone、未 `npm install`、未运行、未导入任何 Blender 工程 / 视频 / 模型**）
- 适用范围：**桌面 Windows / Linux x64**（README 称已在 Ubuntu 24.04 / WSL 2 验证）；开发态 **Vite 8 + TypeScript 5.9 + Electron 44**；Blender 工程导入需本机安装 Blender

## 核心结论

**项目自述（事实）**：描述为 `AI 短剧白模预演与摄影机调度工具`，README 定位——"面向 AI 视频创作的三维预演工具。搭建场景、编排人物动作与走位、设计运镜，导出参考视频和配套提示词。支持手动编辑，也支持 AI 直接操作工程。"

**四个最该记住的点：**

1. **定位是"AI 视频上游的白模预演"**：先出参考视频（普通视频 + **灰度深度视频**）与三类提示词（参考视频提示词、纯文字提示词、每场戏分别保存），再交给视频生成模型。
2. **三维能力齐**：内置人物 / 道具 / 场景模板；支持 GLB / glTF、FBX、OBJ 导入；可直选 `.blend` 借助本机 Blender 导入布景 / 摄影机 / 灯光 / 动画（无需装插件）；动作库 + 手绘走位 + 键盘操控录制；多机位切镜、变焦、希区柯克效果、手持晃动、景深；时间轴拖放 / 吸附 / 分割 / 速度曲线；粒子 / 镜面 / 形变 / 关键帧。
3. **AI 接入走 MCP / Skill**：内置助手（配置模型渠道后用自然语言搭景 / 调镜头，可指定范围并撤销）；**外部 Agent 通过 MCP 接 Codex / Claude Code 等直接编辑工程**；内置 Skill（`skills/director-desk/`）可独立更新或导入自己的 Skill。
4. **视频反推动作**："简易识别"基于 **MediaPipe Pose Landmarker Lite**（随软件内置、本机运行、无需独立显卡）提取人物动作与近似位置；另有 Human3R、FlowHMR（均为非商业 / 自带许可）。

**我的判断（未经实测）**：这是"**AI 视频上游的预演 / 分镜**"环节的工具——把"运镜、走位、时间轴"这类难以用文字描述的东西先做成**可控的三维参考视频与深度图**，再喂给视频模型。技术上是 **Electron + three.js** 的桌面 3D 应用（`three@0.185`、`cannon-es` 物理、`mediabunny` 视频编码），并把 **MCP / Skill** 作为 AI 操作入口，方向与"Agent 驱动创作软件"一致。许可要分清：**自有代码 MIT**，但**第三方动作 / 人体模型另有非商业许可**（Human3R 非商业、FlowHMR 模型许可、SMPL+H 官方许可、MediaPipe Apache-2.0）——**商业项目使用前需逐项核对**。仓库较活跃（542★ / 121 fork / 3 贡献者、25 个 Release，最新 `v0.5.5.1`）。所有功能与描述**均照录 README，我未 clone、未运行、未导入任何工程**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [mangfufu/director-desk](https://github.com/mangfufu/director-desk) |
| 描述 | `AI 短剧白模预演与摄影机调度工具` |
| 许可证 | **自有代码 MIT**（根 `LICENSE`，1,103 字节；Copyright (c) 2026 DirectorDesk contributors）；第三方组件 / 模型 / 素材遵循各自许可（如 MediaPipe Apache-2.0、Human3R 非商业、FlowHMR 模型许可） |
| 主语言 | **JavaScript 61.5%**（shields.io `languages/top`，2026-11-24）；文件构成 940 项中 `.ts` 598、`.mjs` 102、`.cjs` 88、`.css` 50、`.md` 25、`.py` 17 |
| 技术栈 | **Electron 44 + Vite 8 + TypeScript 5.9** · 3D **three.js 0.185** + `cannon-es`（物理）· 视频编码 `mediabunny` · **MCP**（`@modelcontextprotocol/sdk`）· `playwright-core`；Python 视频反推脚本（MediaPipe / Human3R / FlowHMR） |
| 关注度 | **542 Star / 121 Fork / 0 关注**（ungh.cc，2026-11-24）；shields 报 551 Star / 123 Fork |
| 开放 Issue / 贡献者 | **0 开放 Issue**、**3 贡献者**（shields.io，2026-11-24） |
| 维护状态 | **2026-09-06 创建**；`pushedAt` 2026-11-12、`updatedAt` 2026-11-20（ungh）；`last-commit` 徽章 "november" |
| 默认分支 | `main` |
| 发行版 | **25 Release**（未达 ungh 30 条上限；最新 `v0.5.5.1` 2026-11-12，`v0.5.5` 2026-11-12、`v0.5.4` 2026-11-10 …） |
| 体积 | **940 文件**（ungh 文件清单，属下界）。顶层含 `README.md` / `README.en.md` / `LICENSE` / `package.json` / `index.html` / `vite.config.mjs`；另有 `docs/` 下 `blender-import.md`、`flowhmr-integration.md`、`plugins.md` 等 |

## 使用前需要注意

- **⚠️ 第三方模型 / 素材有各自许可**：自有代码 MIT，但 Human3R 为**非商业许可**、FlowHMR / SMPL+H 另有官方许可、动作素材见 `NOTICE.txt`——**商业用途前必须逐项核对**，MIT 只覆盖自有代码。
- **⚠️ 视频反推依赖上游模型**：默认"简易识别"内置 MediaPipe Pose Landmarker；更高精度或特定能力可能走 Human3R / FlowHMR（README 提及 Windows 适配的第三方 fork），**上游可用性与许可会变**。
- **⚠️ Blender 导入是"辅助"而非"等价"**：README 明示只导入模型、基础颜色贴图、摄影机、灯光与动画，**复杂程序材质不会按原渲染器效果完整复现**；且需本机安装 Blender。
- **⚠️ 平台限 Windows / Linux x64**：README 未列 macOS 使用说明（尽管 `package.json` 保留了 `desktop:pack:mac` 脚本）。Windows 安装版 / Linux AppImage 支持自更新，便携版需手动替换。
- **⚠️ AI 操作 = 让模型 / Agent 改动你的工程**：内置助手与 MCP 都允许直接编辑当前工程（README 称可指定范围并撤销），请留意对工程文件的写入边界与版本保存。
- **⚠️ 分发渠道与"内置 Skill 独立更新"的来源未核验**：下载入口指向 GitHub Releases，另有自更新机制；**安装包签名 / 完整性、以及"Skill 独立更新"的更新源我未核验**，请自行确认。

## 什么时候会再看

- 要给 AI 视频生成做**可控的运镜 / 走位 / 深度参考**，或需要"白模预演 + 提示词"一体化时
- 想参考"**Electron + three.js 桌面 3D 工具 + MCP / Skill 让 Agent 编辑工程**"的做法时
- 想对照其他"AI 视频 / 分镜 / 剪辑"类项目时（见"相关笔记"）

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [travel-planning](travel-planning-面向Codex的旅行研究与行程交付插件.md)：同为"**面向 Codex / Claude Code 的 Skill + MCP 插件**"形态（一个驱动三维预演工程，一个编排旅行研究），可对照两者如何把能力打包成 Skill 与 MCP。
- [cua](cua-面向计算机操作Agent的驱动与沙箱.md)：两者都为 AI Agent 提供"与图形 / 视觉世界交互"的接口（本篇用 MCP / Skill 编辑三维工程，cua 用 Driver 操作真实桌面），可对照"专用工程"与"真实系统"两种接入面。
- [seedance-storyboard-generator-realman](seedance-storyboard-generator-realman-真人实拍质感AI短剧分镜技能.md)：同为"**AI 短剧的分镜 / 预演**"环节，但那是**生成分镜的 Agent 技能**，本篇是**生成三维参考视频的桌面工具**——可对照"直接生成"与"先预演再生成"两条路径。

- **同为“AI 视频制作链上的三维环节”，但方向相反**：[toyxyz_RGBMocap](toyxyz_RGBMocap-Windows上的视频动作捕捉工具.md)——那是把已有视频反向重建为可编辑人体骨骼动画（FBX / BVH / VMD，串流 Blender / Unreal）的 Windows 动作捕捉工具；本篇是把设想预演成三维参考视频的桌面工具。可对照“从视频提取动作”与“用三维预演生成参考”两条反向路径。
- **同为“手机扫描 → 可编辑三维场景”但方向不同**：[3d-model-anything：用 iPhone 扫描房间、重建可编辑的 Three.js 场景](3d-model-anything-用iPhone扫描重建可编辑Threejs房间.md)——那是**把真实房间扫描重建为可编辑 Three.js 场景**（LiDAR iPhone）；本篇是**把设想预演成三维参考视频**的桌面工具。可对照“**从现实重建三维**”与“**用三维预演生成参考**”两条方向。

## 参考来源

- GitHub 仓库：<https://github.com/mangfufu/director-desk>
- README / Release：仓库 `main` 分支 `README.md` / `README.en.md` 与 Releases 页
- 元数据来源：ungh.cc（`repos` / `releases` / `files`）与 shields.io 徽章，均于 2026-11-24 核验
