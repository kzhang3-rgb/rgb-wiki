# Kornia：给 PyTorch 补上可微几何与可微图像处理的计算机视觉库

> 一句话概括：它是**构建在 PyTorch 之上的可微计算机视觉库**，把 1,200+ 个图像处理、几何视觉、特征匹配与相机模型算子做成**可在 GPU 上批处理、可反向传播**的 `nn.Module` / 函数，卖点是"让几何视觉也进梯度图、按样本批量传参"；最该记住的取舍是**性能倍数只在特定 GPU 批处理基线下成立**、**单图 CPU 场景 OpenCV 更快**，以及**它是库不是产品、版本演进快**。本笔记未 clone、未安装、未运行、未复现基准。

- 状态：草稿
- 最近核验：2026-12-02（阅读 `main` 分支 `README.md`（19,828 B）、`LICENSE`（Apache-2.0 全文）、文件清单（1,490 项，ungh 下界）、ungh.cc / shields.io 元数据；**未 clone、未 `pip install`、未运行任何算子、未复现任何性能或精度数字**）
- 适用范围：在 PyTorch 里做几何视觉 / 3D 视觉 / 图像增强的研究与工程人员；需要批量、GPU、可微分的相机模型、单应、本质矩阵、RANSAC、深度到 3D、SIFT / LoFTR / LightGlue 匹配的人。运行时为 **Python + PyTorch 2.5.1+**，支持 CPU / CUDA / MPS。

## 核心结论

**事实：**

- 官方描述（API 原文）：`Geometric Computer Vision Library for Spatial AI`（原文以蛇形 emoji 开头，此处省略）。README 自述它是"**可微计算机视觉库**"，基于 [PyTorch](https://pytorch.org) 提供可微图像处理与几何视觉算法，支持批处理变换、自动微分与 GPU 加速。
- **规模与定位（README 原文）**：**1,200+ 公共算子**；项目自述正成为 PyTorch 生态中**可微计算机视觉与几何的参考实现和可执行规范**——强调"明确约定、一致性测试、诚实基准"，而不是单纯扩 API。
- **与 torchvision 的差异（README 明示）**：torchvision 主要重叠在 resize、crop、flip、color jitter、blur；Kornia 另有相机模型、对极几何、最小求解器与 RANSAC、特征检测/描述/匹配、边缘、形态学、Lab/Bayer 色彩、图像损失与指标。
- **按样本批量传参**：`gaussian_blur2d(x, (9, 9), sigma)` 的 `sigma` 可为 `(B, 2)`；`rotate` 收 `(B,)` 角度；`warp_affine` / `warp_perspective` 收 `(B, 2, 3)` / `(B, 3, 3)`；而 torchvision 的 functional 每次调用只有一个参数。
- **批量几何与鲁棒估计**：`find_fundamental(..., method="7POINT")` 对 `(B, 7, 2)` 求解并返回 `(B, 3, 3, 3)` 的全部实解；另有 8 点法、5 点本质矩阵 `find_essential`、DLT 单应、`solve_pnp_dlt`；`RANSAC` 在设备上采样与打分，默认精化/终选在 host 以 float64 进行，`compile=True`（PyTorch ≥ 2.14，CPU/CUDA）可整图编译。
- **可微几何**：`depth_to_3d_v2`、`unproject_points`、`project_points`、`warp_frame_depth`、`remap`；相机模型支持 Brown–Conrady 与 Kannala–Brandt 畸变；`So3` / `Se3` 李群保留对深度、位姿与相机参数的梯度。
- **带标注增强**：`AugmentationSequential` 对图像、掩码、框、关键点施加同一次采样变换并可逆（2D）；3D 增强变换体数据、不带标注与逆变换；README 称有同步守卫测试避免可避免的 host 同步。
- **GPU 局部特征**：SIFT 与 HardNet、DISK、ALIKED、XFeat、DeDoDe、LoFTR、LightGlue，含互最近邻与比值检验匹配器；形态学支持任意结构元素、批量张量。
- **编译与导出**：README 称几乎所有被探测的算子配置可在 `torch.compile` 下运行并与 eager 一致，**1,000+ 算子可导出 ONNX**，逐算子结果发布在 export support 页。
- **性能主张（README 明示的条件）**：0.9.1 / 0.9.2 旗舰基准（RTX 4090、batch 32）中，许多滤波、warp、匹配步骤与图像指标比逐图 CPU 上的 OpenCV / scikit-image 快约 **10×–70×**，`torch.compile` 可让部分超过 100×；但在与 torchvision 的少量重叠区，**eager 版更慢**，编译后 hue / color jitter / 高斯模糊更快，flip / crop / brightness 仍更慢；**单图 `uint8` CPU 场景 OpenCV 更快**。
- **安装与依赖**：`pip install kornia`；ONNX、Stable Diffusion dissolving 等需额外包；开发用 pixi；`kornia_rs` 负责图像读写与 resize 示例。
- **许可与元数据**：许可 **Apache-2.0**；主语言 **Python 100.0%**；**12,470 Star / 1,560 Fork / 124 关注**（ungh），**66 开放 Issue、447 贡献者**（shields）；**2018-08-22 创建**、`pushedAt` **2026-11-25**；分支 `main`；**30 Release（达 ungh 30 条上限，视为至少 30）**，最新 `v0.9.0`（2026-10-23）；**1,490 文件**（`kornia` 512、`tests` 378、`benchmarks` 224、`docs` 213）。

**判断（未经实测）：**

- **它解决的是"手写几何太脆、替代方案离开 GPU"的问题**：单次固定参数的模糊或缩放，几行 PyTorch / torchvision 就够；Kornia 的收益出现在批量、逐样本参数、GPU 与需要梯度的几何链路上。
- **性能数字必须连条件一起读**：10×–70× 是 RTX 4090、batch 32、对 CPU OpenCV/scikit-image 的比较；README 自己也列出输给 torchvision eager 与单图 OpenCV 的场景，不能当作普遍加速。
- **"参考实现"是定位而非既成事实**：README 把它写成路线图目标，实际可信度要看一致性测试与基准页的覆盖；本文未验证。
- **维护健康但有版本风险**：447 贡献者、`pushedAt` 距核验仅一周、Release 触达上限，说明活跃；但 0.9.x 仍在演进，生产环境应锁版本并读迁移说明。
- **开源边界分层**：Apache-2.0 覆盖代码，但仓库内集成的第三方模型/权重（如 SAM、DeDoDe 等）各有来源与许可，需逐个核对。
- 本文**未安装、未运行**，不背书任何速度、精度或鲁棒性结论。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [kornia/kornia](https://github.com/kornia/kornia) |
| 描述（API） | `Geometric Computer Vision Library for Spatial AI`（原文以蛇形 emoji 开头，此处省略） |
| 许可证 | **Apache-2.0** |
| 主语言 | **Python 100.0%**（shields.io `languages/top`，2026-12-02） |
| 技术栈 | 据 README / 文件清单：Python、PyTorch 2.5.1+、`kornia_rs`（图像 IO）、pixi（开发环境）、ONNX / `torch.compile`（导出与编译）、CUDA / MPS |
| 关注度 | **12,470 Star / 1,560 Fork / 124 关注**（ungh.cc，2026-12-02）；shields 报数与 ungh 同量级（约 `12.5k` Star / `1.6k` Fork） |
| 开放 Issue / 贡献者 | **66 开放 Issue**、**447 贡献者**（shields.io，2026-12-02） |
| 维护状态 | **2018-08-22 创建**；`pushedAt` **2026-11-25**（ungh）；last-commit 徽章为动态 SVG，未解析出具体时间 |
| 默认分支 | `main` |
| 发行版 | **30 Release**（达 ungh 30 条上限，视为至少 30）；最新 `v0.9.0`（2026-10-23） |
| 体积 | **1,490 文件**（ungh 文件清单，属下界）；顶层 `kornia:512`、`tests:378`、`benchmarks:224`、`docs:213` |

## 功能与形态

- **可微图像处理**：滤波（高斯、Sobel、中值、Box）、几何变换（仿射、单应、透视）、增强（直方图均衡、CLAHE、Gamma）、边缘（Canny、Laplacian、Sobel）。
- **增强管线**：`AugmentationSequential` / `PatchSequential` / `VideoSequential`，以及 AutoAugment、RandAugment、TrivialAugment；2D 支持图像+掩码+框+关键点同步。
- **几何视觉**：相机模型与标定、对极几何、单应与 PnP 求解、基础矩阵/本质矩阵、深度与 3D 变换、李群（`So3` / `Se3`）。
- **局部特征与匹配**：SIFT、HardNet、DISK、ALIKED、XFeat、DeDoDe、LoFTR、LightGlue，含互最近邻与比值检验。
- **预训练视觉模型**：人脸检测 YuNet、分割 SAM、分类 MobileViT / VisionTransformer 等（模型权重来源需另核许可）。
- **损失与指标**：SSIM、PSNR、Dice、Hausdorff、Tversky 等。
- **编译与导出**：大量算子支持 `torch.compile` 与 ONNX 导出，结果按算子发布在官方 export support 页。
- **纯库形态**：无独立 GUI 或服务；以 PyTorch API 供上层训练/推理管线调用。

## 使用前需要注意

- **⚠️ 性能倍数有严格前提**：10×–70× 的结论来自 RTX 4090、batch 32、对比 CPU 版 OpenCV/scikit-image；单张 `uint8` 图在 CPU 上 OpenCV 更快，与 torchvision 重叠区 eager 常更慢。别把宣传倍数当通用指标。
- **⚠️ 硬件与精度覆盖不均**：README 明说 CUDA 测试靠维护者硬件而非托管 CI（CI runner 无 GPU），MPS 半精度不在 CI、CPU 结果不能代表 MPS；float16 / bfloat16 还有逐算子的已知失败清单。
- **⚠️ 第三方模型与权重的许可分层**：Apache-2.0 只覆盖本仓库代码；集成的 SAM、DeDoDe、LoFTR、LightGlue 等模型/权重来自第三方，各有自己的许可与使用条件，商用前需逐个确认。
- **⚠️ 版本演进与 API 稳定性**：处于 0.9.x 迭代，Release 频繁；生产使用应锁定版本，并关注算子行为、默认参数与 `torch.compile` / ONNX 支持范围的变化。
- **⚠️ 能力边界**：`RANSAC` 与部分学习特征提取不带梯度；图像读写、可视化不在核心内（示例用 `kornia_rs` 或 PIL）；它不是端到端训练框架。
- **⚠️ 未验证项**：本文未安装、未跑任何基准或精度测试，README 中"编译一致""导出覆盖"等结论均未独立复核。

## 什么时候会再看

- 要在 PyTorch 训练图里做可微的相机投影、深度到 3D、位姿或李群运算时。
- 需要批量、逐样本参数、GPU 上的几何增强（图像+掩码+框+关键点同步）时。
- 要在 GPU 上跑 SIFT / LoFTR / LightGlue 等特征匹配，或需要批量 RANSAC 时。
- 准备把算子导出 ONNX 或交给 `torch.compile`，需要查支持范围时。
- 要在自己的硬件上复核"相对 OpenCV / torchvision 的快慢"时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [3d-model-anything-用iPhone扫描重建可编辑Threejs房间.md](3d-model-anything-用iPhone扫描重建可编辑Threejs房间.md)：那篇是一条"iPhone 扫描 → Agent 重建 → Three.js 查看"的**应用流程**，本篇是其中可被调用的**几何视觉算子库**；差异在"端到端产品流程"与"底层可微算法"。
- [toyxyz_RGBMocap-Windows上的视频动作捕捉工具.md](toyxyz_RGBMocap-Windows上的视频动作捕捉工具.md)：那篇是封装多个动作 AI 模型的**Windows 桌面应用**，本篇不提供成品应用、只提供算子；对照点是"打包好的视觉产品"与"给开发者用的库"。
- [RelateAnything-实时开放词汇视觉关系预测的开源模型.md](RelateAnything-实时开放词汇视觉关系预测的开源模型.md)：那篇是**学习式关系预测模型**（场景图三元组），本篇偏**传统几何与图像处理**；差异在"学习模型"与"可微几何工具集"，两者可在同一管线中互补。

## 参考来源

- GitHub 仓库：<https://github.com/kornia/kornia>
- README / 许可：<https://github.com/kornia/kornia/blob/main/README.md>、<https://github.com/kornia/kornia/blob/main/LICENSE>
- 文档 / 基准：<https://kornia.readthedocs.io>（含 performance、precision、export support 页）
- 元数据来源：ungh.cc（`repos` / `releases` / `files`）与 shields.io 徽章，均于 2026-12-02 核验

以上信息核验于 2026-12-02：均按 `main` 分支 `README.md`、1,490 项文件清单与 `LICENSE`、ungh.cc / shields.io 元数据整理。**未 clone、未安装、未运行**；功能描述除 README 明确表述外为文件清单推断，未独立验证。
