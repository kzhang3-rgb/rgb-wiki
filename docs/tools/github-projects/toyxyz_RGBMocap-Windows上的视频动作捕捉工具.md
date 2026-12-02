# toyxyz_RGBMocap：Windows 上把视频转成可编辑人体动画的本地动作捕捉工具

> 记录一个叫 "RGB MoCap" 的原生 Windows 应用——用 7 种人体动作 AI 模型（ExMR / FlowHMR / GVHMR / MAMMA / PromptHMR / GEM-X / ViDiHand2）把视频在本地重建为可编辑的骨骼动画，做接触校正与人类角色重定向，导出 FBX / BVH / VMD 或串流到 Blender 与 Unreal；先记住四个使用前要点：**Windows 专属**、**需较强 NVIDIA GPU**、**模型权重与运行时体积很大（自述六个全身工作流约 77.8 GB）**、**内嵌第三方运行时许可需随分发保留且项目本身极新**。

- 状态：草稿
- 最近核验：2026-11-27（阅读 `main` 分支 `README.md`（17,607 B 全文）、根 `LICENSE`（1,753 B 全文）、`docs/models/README.md`（7,323 B）、`developer-build/motion-correction/README.md`（1,917 B）、文件清单前 60 行（ungh 共 2,698 项）、素材摘要与要点中的 ungh.cc / shields.io 元数据；**未 clone、未运行 `install.cmd` / `RGBMoCap.cmd`、未下载任何模型权重、未导入视频、未做任何重建或导出**）
- 适用范围：**64 位 Windows**（自述另有一个实验性 x86-64 Linux AppImage，在 WSL 2 上测试过，`main` 未含其内容）；需**兼容的 NVIDIA GPU / 驱动**与 **OpenGL 4.3**；应用主体为私有 Python 运行时（自述二进制经 CPython 3.10 x64 / Windows 构建），可选模型（MAMMA / PromptHMR 等）需 **Visual Studio 2022 C++ Build Tools + Windows SDK + CUDA Toolkit 12.8** 本地编译

## 核心结论

**项目自述（事实）**：GitHub 描述为 `Native Windows video motion capture with ExMR, FlowHMR and GVHMR, contact correction, humanoid retargeting, and FBX/VMD export.`；README 开篇定位——"一个原生 Windows 应用，把视频变成可编辑的人体动画，AI 处理在本地运行"。它内置 7 套动作模型：**ExMR**（SMPL-X，含手指）、**FlowHMR**（SMPL-H，含手指）、**GVHMR**（SMPL-X，手指为可选 HandFlow 插件）、**MAMMA**（两路及以上同步固定机位的多视角，SMPL-X）、**PromptHMR**（SMPL-X，不生成手指）、**GEM-X**（SOMA Native77 骨架）、**ViDiHand2**（第一人称，手部与相机驱动的头部，实验性）。核心能力包括：脚 / 掌**接触校正**（可编辑接触时刻、不重跑推理即可重算）、**人类角色重定向**（Mixamo FBX / VRM / PMX）、导出 **FBX / BVH / VMD（MMD）**、导出可移植 Blender 工程、导出 UE5 Manny / Quinn 骨骼、以及把骨骼**串流到 Blender 与 Unreal Live Link**（MetaHuman 亦支持表情）。安装走 `install.cmd` 准备运行时、`RGBMoCap.cmd` 启动，AI 权重与注册身体文件在 **Model Manager** 中**另行获取**（部分需注册账号并接受许可）。

**我的判断（未经实测）**：这是把"**视频 → 3D 人体动作**"这条研究链路**打包成桌面产品**的项目——它自己不发明模型，而是把 ExMR / FlowHMR / GVHMR 等外部人体动作模型 + Blender + FFmpeg + C++/CUDA 运动校正组装成一个 Windows 应用，价值主要在**工程整合与本地化流程**（模型管理、接触校正、重定向、导出与实时串流）。三点要分清：**① 平台与硬件门槛高**——Windows 专属、要 NVIDIA GPU / OpenGL 4.3，可选模型还要 C++/CUDA 工具链；**② 体积与数据获取成本高**——自述六个全身工作流安装约 77.8 GB（72.5 GiB），权重多需逐个注册 / 手动下载；**③ 许可要分层看**——根 `LICENSE` 是 MIT 文本但**只覆盖自有代码与文档**，内嵌的第三方 Python 运行时（如 `installer/runtime_sources/` 下的 iopath、opencc）各自带许可，需随分发保留。仓库**极新**（2026-10-26 创建，尚不足两月）却已 3,749 Star，热度与实际成熟度要分开看；**以上功能与数字全部照录 README / 素材，我未 clone、未运行、未做任何重建或导出**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [toyxyz/toyxyz_RGBMocap](https://github.com/toyxyz/toyxyz_RGBMocap) |
| 描述 | `Native Windows video motion capture with ExMR, FlowHMR and GVHMR, contact correction, humanoid retargeting, and FBX/VMD export.` |
| 许可证 | 根 `LICENSE` 为 **MIT 文本**（Copyright (c) 2026 RGB MoCap contributors），但另附 "Scope and third-party components" 段落，明示 MIT **不重置**第三方代码 / 依赖 / 模型权重 / 注册身体模型的许可；README 亦称"自有代码与文档用 MIT，第三方组件与模型文件保留各自许可"。**shields.io / GitHub 检测另有"not identifiable by github"的显示**——两源不一致，此处并存（以我实读的文件为准：文件本身是 MIT 文本） |
| 主语言 | **95.9%**（shields.io `languages/top`，2026-11-27）；应用主体为 Python（根 `app.py`） |
| 关注度 | **3,749 Star / 482 Fork / 41 watchers**（ungh.cc，2026-11-27）；shields 报 **3.8k Star / 486 Fork** |
| 开放 Issue / 贡献者 | **47 开放 Issue**、**7 贡献者**（shields.io，2026-11-27） |
| 维护状态 | **2026-10-26 创建**；`pushedAt` 2026-11-26、`updatedAt` 2026-11-27（ungh）；`last-commit` 徽章 "yesterday"、`created-at` 徽章 "october" |
| 默认分支 | `main` |
| 发行版 | **5 Release**，最新 `unreal-live-link-win64-v0.5.0` |
| 体积 / 构成 | **2,698 文件**（ungh 文件清单）。顶层含 `README.md` / `LICENSE` / `app.py` / `RGBMoCap.cmd` / `install.cmd` / `THIRD_PARTY_NOTICES.md` / `AGENTS.md` / `SOURCE_MANIFEST.json` 与多个 `Setup_*.cmd`；`docs/` 下有 `USER_GUIDE.md`、`PERFORMANCE.md`、`models/` 等；`installer/runtime_sources/` 内嵌大量第三方 Python 包（如 iopath、opencc） |
| 技术栈（自述） | 私有 Python 运行时（CPython 3.10 x64）、外部人体动作模型（ExMR / FlowHMR / GVHMR / MAMMA / PromptHMR / GEM-X / ViDiHand2）、Blender 与 FFmpeg、C++/CUDA 原生运动校正模块（Bin）、Unreal Live Link 插件 |

## 功能与形态

- **形态**：原生 Windows 桌面应用。自述流程为——在 **Model Manager** 里选模型并准备文件 → `File > Open Video` 打开视频 →（可选）`Find person` 选人（可选接 SAM 3.1 做文字提示 / 点击选人）→ `Reconstruct 3D` 重建 → 检阅动作、（可选）编辑接触并 `Apply Correction` → `File > Export...` 导出，或导入角色做重定向后再导出。多个模型能并存于一个工程，各自保存结果。
- **输入与人体表示**：ExMR / FlowHMR / GVHMR / PromptHMR 接单视频；MAMMA 接两路及以上同步固定机位多视角；GEM-X 接单固定机位单主体；ViDiHand2 接第一人称视频。人体表示为 SMPL-X / SMPL-H / SOMA Native77 不等。
- **校正与输出**：脚 / 掌接触校正（可编辑接触时刻，无需重跑 AI 推理）；重定向到 Mixamo FBX / VRM / PMX 人类角色；导出 FBX / BVH（Generic、Blender 或 3ds Max Biped）、PMX 动作导出 VMD（MMD）、可移植 Blender 工程、UE5 Manny / Quinn 骨骼。
- **实时串流与其他**：把选定人物骨骼串流到 Blender（播放 / 拖动时），并可烘焙成 Blender Actions；通过 Unreal Live Link 串流到 UE5 Manny / Quinn 或 MetaHuman（含表情）；`Track Face` 做面部追踪，`Export Face` 导出 ARKit 风格系数（TXT 或 Unreal Live Link Face CSV）；`File > Export Preview...` 把输入视频与 3D 视口并排导成 MP4；帧率不足 30 fps 时可选用 **RIFE** 插帧。
- **实时场景另有项目**：README 指向另一个仓库 **RGB MoCap Live**（`https://github.com/toyxyz/rgbmocap_live`）做实时摄像头 / 视频追踪。

## 使用前需要注意

- **⚠️ 平台限 Windows（64 位）**：自述需 64 位 Windows、兼容的 NVIDIA GPU / 驱动与 OpenGL 4.3。另有一个**实验性 x86-64 Linux AppImage**（在 WSL 2 上测试过），但 `main` 分支未含其内容，需去另一分支；README 明确本指南面向 Windows。
- **⚠️ 需较强 GPU**：本地 AI 推理占用可观 VRAM，README 给出多种省显存选项（Resource Mode > Low Memory、FlowHMR 的 query-batched attention / VGGT-Ω OPT 等），并提供实测显存数字（如 ExMR 短测 5.68 → 3.87 GiB、FlowHMR 6.10 → 2.77 GiB）——**这些是实测值而非最低要求**，实际取决于分辨率 / 帧数 / 人数。
- **⚠️ 模型权重与依赖体积大**：README 自述六个全身工作流安装后约 **77.8 GB（72.5 GiB）**（含支持的插件、Blender、FFmpeg；共享文件只计一次），另有源码、C++/CUDA 编译器工具、临时文件与工程数据额外占用；权重多需在 Model Manager 中**另行获取**，部分需注册账号并接受提供方许可、有的需手动导入。
- **⚠️ 第三方运行时许可需随分发保留**：仓库 `installer/runtime_sources/` 内嵌**大量第三方 Python 包及其各自许可**（素材摘要记为 `iopath` 的 LICENSE、`opencc` 的 NOTICE / LICENSE / README 等）。这些是**打包运行时的第三方组件许可，不等于项目本身许可证**；若再分发本应用或其中子集，需**保留对应第三方许可与声明**（另见仓库 `THIRD_PARTY_NOTICES.md`）。
- **⚠️ 项目本身极新**：2026-10-26 创建，核验时尚不足两月，Issue 数已达 47、Release 迭代快（最新 `v0.5.0`）；功能与文档仍在快速变动，**成熟度与长期维护不能只看 Star 数**。
- **⚠️ Windows 11 Smart App Control 可能拦截**：README 明示其使用的**未签名私有 Python 运行时**在 Win11 Smart App Control 为 On 时可能被拦截，导致安装或启动失败；另 `WinError 3` / `WinError 206` 与长路径有关。这些排障我未实测。
- **⚠️ 可选模型需本地编译工具链**：MAMMA / PromptHMR 等需 Visual Studio 2022 C++ Build Tools、Windows SDK 与 CUDA Toolkit 12.8 本地编译，并需先审阅提供方条款；`install.cmd` / `update.cmd` **不会**安装这些可选运行时，需另跑各自的 `Setup_*.cmd`。

## 什么时候会再看

- 需要**把已有视频在本地转成 3D 人体动作**，并导出 FBX / BVH / VMD 或重定向到 Mixamo / VRM / PMX 角色时
- 要把动作**串流到 Blender 或 Unreal（含 MetaHuman）做实时预览 / 烘焙**，或需要面部（ARKit 系数）导出时
- 想参考"**把多个开源人体动作模型 + 引擎工具打包成 Windows 桌面产品**"的整合方式，或对比"**视频 → 骨架**"类项目时（见"相关笔记"）

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [director-desk](director-desk-面向AI视频的三维预演工具.md)：**最该对照的一篇**——两者都是 Windows 桌面 3D 工具且都涉及人体动作，director-desk 是"**AI 视频上游的三维预演**"（可从视频用 FlowHMR / MediaPipe **反推动作**，同样提示人体模型另有非商业许可），本篇则是"**视频 → 3D 动作**"的专业动捕工具，可对照两者对同一批人体模型（含 FlowHMR）的不同用法与许可分层。
- [FaceFrame](FaceFrame-用iPhone扫头设计可3D打印眼镜.md)：同为"**人体 → 3D**"的端侧重建主题（FaceFrame 用 iPhone 扫头做参数化头部 / 人体模型拟合），可对照"扫头建模"与"视频动捕"两条人体数字化路径，以及两者各自的第三方模型许可说明。
- [ai-pose-gallery-zh](ai-pose-gallery-zh-中文AI姿势参考图库.md)：都涉及**人体姿态数据**，但 ai-pose-gallery-zh 是**姿势参考图库 + 合成工作台**（图像侧素材），本篇是**从视频重建可驱动骨骼**（动作侧）；可对照"静态姿势素材"与"动态动作数据"两种用法与各自的内容 / 版权边界。
- **相关对照**：[Kornia：给 PyTorch 补上可微几何与可微图像处理的计算机视觉库](kornia-用于空间AI的几何计算机视觉库.md)——一句话概括：它是**构建在 PyTorch 之上的可微计算机视觉库**，把 1,200+ 个图像处理、几何视觉、特征匹配与相机模型算子做成**可在 GPU 上批处理、可反向传播**的 `nn.Module` / 函数，卖…。

## 参考来源

- GitHub 仓库：<https://github.com/toyxyz/toyxyz_RGBMocap>
- 本轮实读文件：`README.md`（17,607 B）、根 `LICENSE`（1,753 B）、`docs/models/README.md`（7,323 B）、`developer-build/motion-correction/README.md`（1,917 B）、文件清单前 60 行
- 关联项目：RGB MoCap Live <https://github.com/toyxyz/rgbmocap_live>、Toyxyz Blender Retargeter <https://github.com/toyxyz/toyxyz-blender-retargeter>
- 元数据来源：ungh.cc（`repos` / `files` / `releases`）与 shields.io 徽章，均于 2026-11-27 核验

以上信息核验于 2026-11-27。
