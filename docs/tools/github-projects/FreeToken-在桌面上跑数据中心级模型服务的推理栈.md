# FreeToken：把数据中心级 MoE 推理搬到桌面硬件的边缘服务栈

> 一句话记住它的取舍：FreeToken 是一个**边缘原生的 MoE 推理引擎**，把 GPU、CPU、主机内存与互联当成一块"可弹性伸缩的统一推理平台"，宣称能在游戏 PC 上跑 **290B+ 的前沿 MoE 模型**；三条关键点：**核心手段是带宽自适应的 CPU–GPU 协同执行、专家缓存与运行时显存重分配，而不是简单量化**；**对外提供 Anthropic / OpenAI 兼容 API，便于直接接 Codex、Claude Code 等 Agent**；**原生支持写的是 NVIDIA RTX 30/40/50，最新发行版是 2026-09-09 的 nightly、尚有 290 个开放 Issue，成熟度需自行评估**。本笔记未 clone、未安装、未下载模型、未运行、未复现。

- 状态：草稿
- 最近核验：2026-12-02（阅读 `main` 分支 `README.md`（5,037 字节）、文件清单（902 项，ungh 下界）、`LICENSE`、ungh.cc / shields.io 元数据；**未 clone、未安装、未下载任何权重、未启动推理服务、未复现任何速度或显存数字**）
- 适用范围：想在**个人 / 消费级硬件**上本地服务前沿开源 MoE 模型的人；想把本地推理以 **OpenAI / Anthropic 兼容 API** 接给编码 Agent 的开发者；README 点名硬件为消费级笔记本、游戏台式机与工作站 GPU，并称原生支持 **NVIDIA RTX 30 / 40 / 50 系列**。

## 核心结论

**事实：**

- 官方描述（API 原文）：`FreeToken brings datacenter-scale model serving to your desktop. Run massive models locally, fast and efficiently.`
- README 口号：**"Unlock datacenter-class intelligence on the hardware you already own — Run 290B+ frontier MoE models locally on your gaming PC at blistering interactive speeds."**
- 定位（README 原文）："an **edge-native Mixture-of-Experts (MoE) serving engine** designed for running frontier-scale open-weight models on personal and consumer hardware"，把 GPU、CPU、主机内存与互联视为**统一、弹性的推理平台**。
- 运行时（README 列出）：带宽自适应的 CPU–GPU 协同执行（`q*` 策略）、全层双缓冲 prefill 流式、全局 LRU 专家缓存、图兼容执行、**FTW 快速权重格式**。
- 语义缓存："semantic anchor checkpoints" 保存循环状态与 KV 缓存，使 Agent 的上下文编辑（工具调用、thinking 块等）**避免重复计算**。
- 显存弹性：可在**不重启引擎、不重载权重**的前提下，在专家缓存与 KV 内存之间**运行时重分配 VRAM**。
- 模型与格式：点名支持 **DeepSeek-V4-Flash、Qwen3.6-35B-A3B、GLM-5.2** 等前沿开源 MoE，量化格式含 **MXFP4 / NVFP4 / FP8 / BF16 / GGUF**。
- 接口与生态：提供 **Anthropic / OpenAI 兼容 API**，README 点名可接 **Codex、Claude Code、OpenCode、OpenClaw、DeepSeek Harness** 等编码 / 工具调用 Agent。
- 硬件：横跨消费级笔记本、游戏台式机与工作站 GPU，**原生支持 NVIDIA RTX 30、RTX 40、RTX 50 系列**。
- 两种上手方式：**桌面 App**（Windows / Linux，从 flashml.ai 下载，带 GUI 与调参）；**CLI**（`uv pip install "freetoken[accel]"`，或 clone 后用 `uv venv` + `uv pip install -e ".[accel]"` 从源码构建）。
- 文档与论文：仓库内 `docs/install.md`、`docs/quickstart.md`、`docs/models.md`、`docs/cli.md`、`docs/ftw-hotfix.md` 与 checkpoint 诊断脚本；配套论文 **arXiv:2608.16157**，标题为 *FreeToken: Efficient Edge-Native MoE Serving with Bandwidth-Adaptive Execution*。
- 来源说明（README 致谢）：设计受 **mini-sglang** 启发，并复用 **SGLang、vLLM、FlashInfer、flash-linear-attention、LightLLM、llama.cpp** 的代码与设计。

**判断（未经实测）：**

- **它押注的是"MoE 稀疏性 + 带宽调度"而非"量化压缩"**：把专家缓存、KV、prefill 流式与 CPU–GPU 协同放在核心位置，目标是让**模型不必整体装进显存**；这与"把权重压到更低比特"是两条不同路线，适用范围也不同。
- **"面向 Agent"是明确的产品取向**：语义锚点缓存直接针对工具调用 / thinking 等上下文编辑，API 兼容层又对齐主流编码 Agent；它更像"本地 Agent 的推理后端"，而不是通用聊天服务器。
- **硬件覆盖偏 NVIDIA**：README 只写原生支持 RTX 30/40/50；AMD、Apple Silicon 或纯 CPU 路径未在 README 中承诺，选型时应按实际硬件核对文档（判断）。
- **很年轻且 Issue 面很宽**：2026-07 创建、约四个月 1.7 万+ Star，但 **290 个开放 Issue**、最新发行版是 **2026-09-09 的 nightly**，而 `pushedAt` 已到 2026-11-30——代码在动、正式发版没跟上，生产使用需谨慎。
- **"290B+ / 交互级速度"是 README 主张**：本文**未 clone、未运行**，无法验证具体模型、显存 / 内存占用与吞吐。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [FlashML-org/FreeToken](https://github.com/FlashML-org/FreeToken) |
| 描述（API） | `FreeToken brings datacenter-scale model serving to your desktop. Run massive models locally, fast and efficiently.` |
| 许可证 | **Apache-2.0** |
| 主语言 | **Python 76.5%**（shields.io `languages/top`，2026-12-02） |
| 技术栈 | Python · 边缘 MoE 推理引擎（CPU–GPU 协同、专家缓存、KV / 显存弹性管理、FTW 权重格式）· Anthropic / OpenAI 兼容 API · `uv` 安装 · 桌面 App（Windows / Linux）；代码来源含 SGLang / vLLM / FlashInfer / llama.cpp 等 |
| 关注度 | **17857 Star / 1764 Fork / 106 关注**（ungh.cc，2026-12-02）；shields 报 **18k Star / 1.8k Fork** |
| 开放 Issue / 贡献者 | **290 开放 Issue**、**26 贡献者**（shields.io，2026-12-02） |
| 维护状态 | **2026-07-20 创建**；`pushedAt` 2026-11-30（ungh）；last-commit 徽章按该值 |
| 默认分支 | `main` |
| 发行版 | **6 Release**（最新为 `nightly`，2026-09-09） |
| 体积 | **902 文件**（ungh 文件清单，属下界）；顶层 `python:638`、`tests:196`、`scripts:19`、`docs:14` |

## 功能与形态

- **MoE 服务引擎**：面向稀疏专家的调度、缓存与预填充，目标是在消费级硬件上服务前沿规模模型。
- **带宽自适应执行**：按 CPU–GPU 带宽协同执行（`q*` 策略），全层双缓冲 prefill 流式，减少等待与气泡。
- **显存弹性管理**：运行时在专家缓存与 KV 之间重分配 VRAM，无需重启或重载权重。
- **Agent 友好缓存**：语义锚点 checkpoint 复用循环状态 / KV，避免工具调用与 thinking 上下文反复重算。
- **兼容 API**：Anthropic / OpenAI 兼容接口，可直接对接到编码与工具调用 Agent。
- **多种消费形态**：桌面 App（带 GUI，Windows / Linux）与 CLI（`freetoken[accel]`）。
- **权重格式与量化**：FTW 快速权重格式，支持 MXFP4 / NVFP4 / FP8 / BF16 / GGUF。
- **工程配套**：`tests` 196 项、`scripts` 含 checkpoint 诊断工具、`docs` 覆盖安装 / 快速开始 / 模型 / CLI / FTW 修复。

## 使用前需要注意

- **⚠️ "290B+ 在游戏 PC 上跑"是 README 主张，未给最低配置**：README 描述硬件类别与 RTX 30/40/50 支持，但**没有列出具体显存 / 内存 / 磁盘门槛**；能否跑某个模型需按 `docs/models.md` 与实际硬件核对，不能只按 Star 数与口号选型。
- **⚠️ 原生支持集中在 NVIDIA**：README 只承诺 RTX 30 / 40 / 50；AMD、Apple Silicon、纯 CPU 等路径未在 README 中出现，相关硬件上是否可用需另查文档与 Issue。
- **⚠️ 项目极新且 Issue 面很宽**：2026-07 创建、**290 个开放 Issue**、最新发行版停在 **2026-09-09 的 nightly**；正式稳定版与文档同步度都可能不足，生产部署建议锁 commit、先做小模型验证。
- **⚠️ 开源的是引擎，不等于整套产品都开源**：桌面 App 从 flashml.ai 下载，README 未说明其源码与仓库的关系；模型权重来自第三方（DeepSeek、Qwen、GLM 等），**权重许可须单独遵守**，与本仓库 Apache-2.0 不同。
- **⚠️ 兼容 API 不等于可安全对外暴露**：README 只说明 Anthropic / OpenAI 兼容，未提鉴权、TLS 或访问控制；若监听非本机地址，应自行加反向代理与认证，避免把本地推理端点直接暴露到网络。
- **⚠️ 复用多个上游项目的代码**：README 致谢 SGLang、vLLM、FlashInfer、flash-linear-attention、LightLLM、llama.cpp；这些上游各有许可与专利条款，二次分发前应核对许可兼容性。
- **⚠️ 本文未做任何实测**：**未 clone、未安装、未下载模型、未运行**，未验证显存占用、速度、API 兼容性或语义缓存效果。
- **⚠️ README 的 logo 与桌面截图已改写为纯文本**：`assets/freetoken-logo*.svg`、`assets/desktop-console.png` 等 https 图片未嵌入。

## 什么时候会再看

- 想在**单机 / 消费级 GPU** 上服务一个前沿开源 MoE 模型，并比较"专家缓存路线"与"分层卸载路线"时。
- 需要给本地编码 Agent 提供 **OpenAI / Anthropic 兼容端点**，评估 FreeToken 是否够稳定时。
- 想研究"运行时重分配 VRAM + 语义锚点缓存"如何服务 Agent 的长上下文编辑时。
- 项目发布稳定版或 Issue 数明显收敛后，再评估生产可用性。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同为"在普通硬件上跑巨型 MoE"，一个用 C 做分层放置、一个用 Python 做边缘服务**：[colibri：把巨型 MoE 模型分层放进 GPU／内存／NVMe 的 C 语言推理引擎](colibri-在普通硬件上跑分层MoE推理的C引擎.md)——那篇是 C 引擎，把热专家放 GPU、温专家放内存、冷专家从 NVMe 流式读取；本篇是 Python 服务栈，强调带宽自适应 CPU–GPU 协同、专家缓存与显存弹性重分配，并直接提供兼容 API。可对照"放置策略"与"服务化调度"两种解法。
- **同是"用小显存放大大模型"，一个靠逐层卸载、一个靠 MoE 稀疏**：[AirLLM：单张 4GB 显卡跑大模型的推理与训练库](airllm-单张4GB显卡跑大模型的推理与训练库.md)——那篇每生成一个 token 都要把全部层从磁盘流一遍，用磁盘 IO 换显存；本篇利用 MoE 的专家稀疏性，把"每次只用到一小部分权重"作为前提。可对照"层卸载"与"专家调度"的代价结构。
- **一个提供推理后端，一个本身就是本地 Agent**：[linger：把 Claude 级大脑本地跑在消费级 PC 上的开源个人 Agent](linger-在12GB显卡上跑125B模型的本地个人Agent.md)——那篇用自研引擎把 125B 模型塞进 12 GB 显卡，并叠加个人助理能力；本篇只做服务引擎，通过兼容 API 供 Codex / Claude Code 等外部 Agent 使用。可对照"引擎 + Agent 一体"与"引擎作为底座"。

## 参考来源

- GitHub 仓库：<https://github.com/FlashML-org/FreeToken>
- README / 许可：<https://github.com/FlashML-org/FreeToken/blob/main/README.md>、<https://github.com/FlashML-org/FreeToken/blob/main/LICENSE>
- 论文：<https://arxiv.org/abs/2608.16157>
- 元数据来源：ungh.cc（`repos` / `releases` / `files`）与 shields.io 徽章，均于 2026-12-02 核验

以上信息核验于 2026-12-02：均按 `main` 分支 `README.md`、902 项文件清单与 `LICENSE`、ungh.cc / shields.io 元数据整理。**未 clone、未安装、未运行**；功能描述除 README 明确表述外为文件清单推断，未独立验证。
