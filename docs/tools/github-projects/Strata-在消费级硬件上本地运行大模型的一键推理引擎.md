# Strata：在消费级硬件上本地运行大模型的一键推理引擎

> 一键在 Windows/Linux/macOS 本地跑大模型与多模态：自研推理引擎覆盖 Intel/AMD/Nvidia/Apple 硬件，桌面与终端双入口，主打 GGUF 低比特量化权重、自动 RAM 溢出与热专家显存池。MIT、约 7.1 万★、387 贡献者；但不足 4 个月 30 Release、1,900 open Issue、权重动辄 97–189 GiB，量化质量与硬件矩阵均未独立验证。

- 状态：草稿
- 最近核验：2026-12-29（读 `main` 分支 `README.md` 前段（20,778 字符）、ungh 文件清单（10,471 项）、Release 与元数据；**未下载安装包或模型、未运行推理、未测试任何硬件/量化精度/内存溢出行为**）
- 适用范围：README 称 Windows/Linux/macOS；NVIDIA、AMD、Intel Arc、Apple Silicon，以及 GitHub 描述称 Intel/AMD CPU；推荐运行 DeepSeek 低比特 GGUF 需 12 GiB+ 显存并可自动 RAM 溢出；大模型权重需 96 GiB+ 存储/内存组合

## 核心结论

- **它是什么**：`Niko1221/Strata` 是本地 AI 应用 + 自研推理引擎（桌面 App 与 terminal app），口号 “Run powerful AI on your own computer. Chat, code and work with images, locally.” README 称免费、开源、无需账号；GitHub 描述强调 Windows/Linux/macOS 一键安装，支持所有 Intel、AMD、Nvidia 与 Apple 硬件。
- **模型与推理路径（README 自述）**：主推 **DeepSeek-V4.1-Flash-1214** 的 ISTA-DASLab GSQ-RCO 低比特量化：IQ1_S 1.50 bpw / 96.71 GiB、IQ1_M 1.75 bpw / 112.73 GiB、IQ2_XXS 2.00 bpw / 129.27 GiB；配套 DSpark-3 MoE drafter（7.92 GiB，默认自适应开启）、Engram table（IQ4_NL 103.0 GiB / Q8_0 GGUF / 官方 1214 MXFP8 189.1 GiB）与 Vision mmproj（Q8_0 0.48 GiB / BF16 0.91 GiB）；称可直接从 GGUF 在 12 GiB+ 显卡运行，支持自动 RAM overflow 与 hot-expert VRAM pool。
- **工程体量与热度**：ungh **70,972 Star / 7,969 Fork / 314 关注**；shields **71k Star / 8k Fork / 1.9k open Issue / 387 contributors / MIT / 顶层语言 44.3% / last_commit=last friday / created=september**；创建 2026-09-24，2026-12-25 推送、2026-12-29 更新；**10,471 项文件（ungh 下界）**（`.py` 2,170、`.json` 1,789、`.cpp` 1,321、`.hpp` 1,004、`.mjs` 768、`.md` 588、`.txt` 487、`.cu` 300），`engine/` 3,709、`docs/` 2,911、`terminal/` 2,005、`app/` 1,479、`tools/` 320、`.github/` 35、根 9、`notices/` 3；**30 个 Release（ungh 截断）**，最新 `v0.2.44`（2026-12-25 19:16），同日 `v0.2.43`（15:39）、前一日 `v0.2.42`（12-24）；资产包含 545 B/428 B 小文件与约 80–295 MB 的多平台安装包/组件，部分下载量数万至数十万。
- **文档与商业形态**：README 有英/简中/日/德/法/西/葡/波兰文链接；含 GitHub Sponsors 与 Buy Me a Coffee 赞助徽章；有 Models、Install（Desktop app / Terminal app）、Hardware、Tools、Help、Support Strata 章节；根 `LICENSE`（MIT）；`notices/` 3 项与 `docs/` 2,911 项（大量媒体/模型卡/多语言文档）。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [Niko1221/Strata](https://github.com/Niko1221/Strata) |
| GitHub 描述 | Big AI models on any consumer hardware: one-click install for Windows / Linux / Mac. Strata inference engine supports all Intel, AMD, Nvidia and Apple hardware. |
| 许可 | **MIT**（根 `LICENSE`、README 徽章）；模型权重（如 DeepSeek 系列、量化项目等）有各自许可，不自动随仓库 MIT 授权；`notices/` 为第三方声明 |
| 主语言 | 多语言：Python、C++/CUDA、JS/mjs 等（`.py` 2,170、`.cpp` 1,321、`.cu` 300；shields 顶层语言 44.3%） |
| 统计（ungh） | **70,972 Star / 7,969 Fork / 314 关注**；shields：**71k Star / 8k Fork / 1.9k open Issue / 387 contributors** |
| 创建 / 更新 / 推送 | **2026-09-24T16:40:20Z / 2026-12-29T01:54:09Z / 2026-12-25T19:01:56Z** |
| 默认分支 / Release | `main`；**30 个 Release（ungh 截断）**，最新 `v0.2.44`（2026-12-25 19:16），`v0.2.43`（12-25 15:39）、`v0.2.42`（12-24）在前 |
| 文件清单 | **10,471 项（ungh 下界）**：`engine/`（3,709）、`docs/`（2,911）、`terminal/`（2,005）、`app/`（1,479）、`tools/`（320）、`.github/`（35）、根 9、`notices/`（3）；`.md` 588、`.txt` 487、`.cu` 300 |
| 文档/清单 | `README.md` 20,778 字符；`LICENSE`；`docs/lang/README.zh-CN.md` 等多语言 README；`docs/media`、`docs/packages`、`notices/`；无根 manifest；桌面宿主在 `app/`（含品牌资源与 host） |

## 功能与形态

**（一）本地聊天、编码与图像。** 桌面 App（`app/` 1,479 项）与终端 App（`terminal/` 2,005 项）共享推理引擎（`engine/` 3,709 项）；README 称可在桌面或用喜欢的编码工具，支持 chat、code、images，无需账号；`tools/` 320 项提供工具调用/脚本。

**（二）低比特 GGUF + 异构显存/内存管理。** 模型列表按 provider/量化给出 bpw 与 GiB；引擎支持从 GGUF 加载、自动 RAM overflow（显存不足时溢到内存）与 hot-expert VRAM pool（MoE 热专家常驻显存）；DSpark-3 MoE drafter 默认自适应投机解码、Engram 表与视觉投影器为可选配套；`engine/` 含 C++/CUDA（`.cu` 300）与 Python 绑定/工具。

**（三）跨硬件与安装包。** README 称支持 NVIDIA、AMD、Intel Arc、Apple Silicon（GitHub 描述另称 Intel/AMD CPU），Windows/Linux/macOS 一键安装；Release 多平台资产 80–295 MB（可能含运行时、CLI、桌面壳）；terminal app 可作为命令行/终端界面使用。

**（四）支持与生态。** GitHub Sponsors / Buy Me a Coffee 赞助；多语言文档；Models 区列 Hugging Face 模型卡链接；`docs/` 与 `notices/` 承载第三方许可与媒体；`tools/` 与 `.github/` 35 项显示工程/发布自动化；README 提到 `12 GiB+ graphics cards` 条件下运行 100+ GiB 级模型，核心依赖 offload/量化而非全部权重驻留显存。

## 使用前需要注意

- **⚠️ 超大显存/内存与存储门槛被“12 GiB+”弱化**：主推模型量化后 96.71–129.27 GiB，配套 Engram 表 103–189.1 GiB；12 GiB 显存只是可运行条件，仍需海量系统 RAM/SSD 交换与极长时间加载，自动 RAM overflow 可能严重降速/卡顿/磨损 SSD，不能理解为“12 GB 显卡流畅跑满血大模型”。具体需看模型卡与实测。
- **⚠️ 低比特量化质量损失**：IQ1_S/IQ1_M/IQ2_XXS（1.5–2.0 bpw）属极限压缩，代码、数学、长上下文、工具调用与多语言能力可能显著退化；模型名/量化卡来自第三方（ISTA-DASLab 等），README 未在摘录中给出本引擎与官方实现/其他推理器的质量对比，需自行评测。
- **⚠️ 极速膨胀的项目与 1,900 open Issue**：2026-09-24 创建、约 3 个月 71k★、387 贡献者、30 Release、最新 v0.2.44（12-25 单日两版）、1.9k open Issue；更新极快、回归/安装故障/平台差异风险高，0.2.x 不适合作为关键生产依赖，需锁版本与备份配置。
- **⚠️ 模型/权重许可与供应链**：仓库 MIT 不覆盖 DeepSeek 等模型权重、量化项目、Engram/Vision 权重与第三方运行库；下载模型需遵守各自许可（部分有地区/商业限制）；Release 安装包体积大且版本密集，从官方渠道下载并校验；赞助/模型站外链需核对官方来源。
- **⚠️ 硬件兼容宣称范围过宽**：GitHub 描述称“all Intel, AMD, Nvidia and Apple hardware”，README 主要列 GPU 与 Apple Silicon；不同 CPU/核显/旧 GPU/内存容量组合未必可用；Windows/macOS/Linux 各发行版驱动差异大，需以实际支持矩阵和测试为准。
- **⚠️ 数据与隐私**：本地推理可减少云端数据外发，但模型下载、更新检查、错误/遥测、第三方工具调用与 Hugging Face 访问仍可能联网；企业/敏感数据场景需断网验证并审计 `engine/`、`app/`、`terminal/` 与依赖。
- **⚠️ 未实测**：未下载安装、未加载/运行任何 GGUF 或量化模型、未测硬件加速/速度/质量/内存溢出/稳定性；README 与描述中的所有性能与支持范围均为项目自述。

## 什么时候会再看

- 想在消费级 PC/Mac 本地跑超大 MoE/多模态模型，比较低比特量化 + RAM overflow + 专家缓存方案时。
- 研究桌面/终端双入口 + 自研 GGUF 推理引擎 + 多硬件后端与投机解码的工程路线时。
- 需要评估“12 GiB 显卡跑 100+ GiB 模型”的真实内存/速度/质量权衡时。

## 相关笔记

- [返回 GitHub 项目收藏索引](README.md)
- [MFlashKV：让 GPU 内核直接读写 NVMe 的加速器存储访问原语](MFlashKV-让GPU内核直接读写NVMe的加速器存储访问原语.md)

## 参考来源

- [Niko1221/Strata（GitHub）](https://github.com/Niko1221/Strata)
- [项目 README](https://github.com/Niko1221/Strata/blob/main/README.md)
- [项目 README（简体中文）](https://github.com/Niko1221/Strata/blob/main/docs/lang/README.zh-CN.md)
- [ungh.cc 仓库元数据](https://ungh.cc/repos/Niko1221/Strata)

> 核验说明：以上基于 2026-12-29 的 README 前段、文件清单、Release 与 ungh / shields 快照；未下载安装或运行推理，硬件支持、速度、量化质量与内存表现均未独立验证。
