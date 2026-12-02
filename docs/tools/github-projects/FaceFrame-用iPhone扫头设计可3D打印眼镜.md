# FaceFrame：用 iPhone 扫头设计可 3D 打印眼镜（TrueDepth + 端侧 GNM 拟合）

> 记录一个用 **iPhone TrueDepth** 扫描头部、生成可 3D 打印眼镜设计的 iOS 应用：Swift / SwiftUI / ARKit / Core ML，**全部在设备上完成**（TSDF 体素融合 + Google GNM 头部模型拟合 + 导出 STL）；值得记的是它**详尽的技术细节与 Validation 表**（对齐误差 3 mm → 0.15 mm），也要注意它 **pushed 与创建同日（疑似停更）**、**0 Release**。

- 状态：草稿
- 最近核验：2026-11-24（阅读默认分支 `main` 上的 `README.md` 全文（约 19 KB）与文件清单、`LICENSE`，用 ungh.cc 与 shields.io 取元数据；**未 clone、未构建、未运行、未扫描任何头部、未打印任何眼镜**）
- 适用范围：**iOS 17+**、带 **TrueDepth** 的 iPhone；Swift / SwiftUI / ARKit / Core ML

## 核心结论

**事实：它把"扫头 → 设计眼镜 → 导出可打印模型"整条链路放在设备上。** README 自述用 **TrueDepth** 扫描头部，**全部在设备上完成**：**TSDF（0.5 mm 体素）融合**、**Google GNM 头部模型拟合**、鼻 / 耳测量、**GNMFrames 9 种框型**，最终导出 `frames.stl` / `lenses.stl` / `head.stl` / `frames.obj` / `design.json`。

**事实：README 的技术细节异常详尽，并附 Validation 表。** 包括：**ARKit 单目拟合约偏深 6 cm 的修正**、SDF 对齐、Surface Nets 重建、鼻部 0.5 mm / 耳座测量、ICP 尺度、photo fit 与 Python 对齐的损失对比表、iOS 模拟器 replay 差异等。README 已含**详细 Validation 表**（对齐误差 **3 mm → 0.15 mm**；网格 vs 真值约 **0.05 mm**）。

**事实：它如实列出了已知限制。** 例如：耳后沟不可见、头发遮挡、框型模型无倾角、**全分辨率 STL 约 1.5M 三角面 / 约 70 MB**。

**事实：第三方模型许可各自独立。** README 列出：**GNM（Apache 2.0）**、**face-alignment 2D-FAN-4（BSD-3）**、**MediaPipe / Ear_Landmarker（Apache 2.0）**。

**判断：它的阅读价值在"端侧 3D 重建 + 参数化人体模型拟合 + 量化验证"这条少见链条。** 对做端侧 3D / 人体测量的人来说，**Validation 表**与"单目拟合偏深 6 cm 的修正"这类细节比功能本身更有价值。需要额外记住：**仓库极新且疑似停更**（**创建与 pushed 同为 2026-10-23**、**0 Release**、**0 贡献者**），**它更像一份"技术说明 + 原型"，而非可长期依赖的成品**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [YannisDC/FaceFrame](https://github.com/YannisDC/FaceFrame) |
| 许可证 | **Apache-2.0**（根目录 `LICENSE`）；第三方模型许可各自独立（GNM Apache 2.0、face-alignment 2D-FAN-4 BSD-3、MediaPipe / Ear_Landmarker Apache 2.0） |
| 主语言 | shields.io 报 **Swift 97.8%** |
| 关注度 | **21 Star / 2 Fork / 0 关注 / 0 个开放 Issue / 0 位贡献者**（2026-11-24；ungh.cc 与 shields.io 两源一致） |
| 维护状态 | **2026-10-23 创建**；`pushedAt` **2026-10-23**（**与创建同日，疑似停更**）；默认分支 `main` |
| 发行版 | ungh 返回 **0 条 Release**（**无正式发布**） |
| 仓库文件 | `main` **76 项**（ungh.cc 文件清单，**可能不完整，仅作下界**）；根目录仅 `.DS_Store` / `LICENSE` / `README.md` |
| 端侧能力 | TrueDepth 扫描、TSDF 融合（0.5 mm 体素）、GNM 头部模型拟合、GNMFrames 9 种框型、导出 STL / OBJ / JSON |

## 功能与形态

- **扫描**：iPhone TrueDepth 采集头部；ARKit 单目拟合（README 述及约偏深 6 cm 的修正）。
- **重建**：TSDF 0.5 mm 体素融合 + SDF 对齐 + Surface Nets。
- **拟合**：Google GNM 头部模型拟合；鼻部 0.5 mm / 耳座测量；ICP 尺度。
- **框型**：GNMFrames 9 种框型。
- **导出**：`frames.stl` / `lenses.stl` / `head.stl` / `frames.obj` / `design.json`。
- **验证**：README 附 Validation 表（对齐误差 3 mm → 0.15 mm；网格 vs 真值约 0.05 mm）。
- **已知限制**：耳后沟不可见、头发遮挡、框型模型无倾角、全分辨率 STL 约 1.5M 三角面 / 约 70 MB。

## 使用前需要注意

- **⚠️ 疑似停更 / 早期原型**：**创建与 pushed 同为 2026-10-23**、**0 条 Release**、**0 位贡献者**；**更像技术说明 + 原型，稳定性与后续维护需自行判断**。
- **⚠️ 需要 TrueDepth 硬件**：依赖带 TrueDepth 的 iPhone，**iOS 17+**。
- **⚠️ 测量有明确物理限制**：README 已列出"耳后沟不可见、头发遮挡、框型无倾角"等；**不能保证成品眼镜可装配**，打印前需自行验证。
- **⚠️ 输出文件体积大**：全分辨率 STL 约 **1.5M 三角面 / 约 70 MB**。
- **⚠️ 第三方模型许可各自独立**：GNM（Apache 2.0）、face-alignment 2D-FAN-4（BSD-3）、MediaPipe / Ear_Landmarker（Apache 2.0）；**使用其模型须遵守各自条款**。
- **⚠️ 头面部数据敏感**：扫描结果属生物特征类数据，**数据留存在设备上，但分享导出的 STL / JSON 前需自行评估**。
- **⚠️ 验证数据来自项目自述**：Validation 表与误差数字均为 README 自述，**本笔记未复现**。
- **本笔记未做任何实测**：未 clone、未构建、未运行、未扫描任何头部、未打印任何眼镜；所有功能描述均取自 README 与第三方元数据，**未独立验证**。

## 什么时候会再看

- 想参考"**端侧 3D 重建（TSDF / Surface Nets）+ 参数化人体模型（GNM）拟合**"的完整技术链时。
- 想参考"**如何用 Validation 表把测量误差量化并如实呈现**"（3 mm → 0.15 mm）时。
- 想参考"**单目深度拟合的已知偏差（偏深约 6 cm）如何修正**"这类工程细节时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同为"AI + 硬件设计 / 端侧模型"方向**：[jumper：22 自由度螃蟹机器人的 AI 设计与动作工具包](jumper-22自由度螃蟹机器人的AI设计与动作工具包.md)、[MugglesWand：给麻瓜的 ESP32-S3 手势识别魔杖](MugglesWand-给麻瓜的ESP32-S3手势识别魔杖.md)——可对照"端侧模型驱动设计"与"端侧模型驱动交互"两种用法。
- **同为 iPhone 端侧传感器应用**：[iPhoneMirror：Windows 上投屏并反控 iPhone](iPhoneMirror-Windows上投屏并反控iPhone.md)——可对照"用 iPhone 传感器做测量"与"把 iPhone 屏幕投到电脑"两类端侧利用方式。
- **同为"用 iPhone 扫描 + 端侧重建三维"方向**：[3d-model-anything：用 iPhone 扫描房间、重建可编辑的 Three.js 场景](3d-model-anything-用iPhone扫描重建可编辑Threejs房间.md)——那是**用 iPhone 的 LiDAR 扫房间、重建可编辑 Three.js 场景**；本篇是**用 iPhone 扫头、设计可 3D 打印的眼镜**。一个重建空间、一个驱动定制硬件，可对照两种"iPhone 扫描 → 三维产物"的用法。

## 参考来源

- 仓库主页与 `README.md`（`main` 分支，约 19 KB；核验日期 2026-11-24）：https://github.com/YannisDC/FaceFrame
- 许可：根目录 `LICENSE`（Apache-2.0）；第三方模型许可：GNM（Apache 2.0）、face-alignment 2D-FAN-4（BSD-3）、MediaPipe / Ear_Landmarker（Apache 2.0）
- 元数据（Star / Fork / 关注 / Issue / 贡献者 / 创建与推送时间 / 默认分支 / Release 列表 / 文件清单）：ungh.cc 的 `repos` / `files` 接口与 shields.io 徽章，均于 2026-11-24 核验

以上信息核验于 2026-11-24：仓库内容与 Star 数可能变化。**未 clone、未构建、未运行、未扫描任何头部、未打印任何眼镜**；文中所有功能描述与验证数据均为 README 与第三方元数据自述，本笔记未独立验证。
