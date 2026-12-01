# 2080ti-22G-kvmem-qwen3.8-27B-256K-36.6toks：在 2080 Ti 22G 单卡上跑 262K 长上下文的 Windows 复现链

> 一句话值得记住的取舍：**一张 2018 年的老卡（RTX 2080 Ti 22G，Turing / sm_75），跑出 262,144 token 上下文 + 36.6 tok/s 解码**——做法是**把检索式长上下文方案 KVMem 移植到 sm_75 / Windows**（上游官方只实测过 sm_120 的 5060 Ti），并公开**全套实测数字与一条提交号锁定的复现链**（`prepare-source.bat` → 编译 → 验证脚本）。它同时给两条路线：**KVMem 检索式（主线，越过 13 万 token 速度不掉）** 与 **KV 流式（备档，无损但越长越慢）**。

- 状态：草稿
- 最近核验：2026-11-27（阅读 `main` 分支 `README.md`（145 行）、`LICENSE`、文件清单（44 项）与 ungh / shields 元数据；**未 clone、未拉取上游源码、未编译、未在本机跑过任何一条命令、未复现任何一项数字**）
- 适用范围：想在**消费级单卡（尤其 Turing 20 系 / sm_75 / Windows）**上跑**长上下文本地推理**、并想对照"**检索式长上下文 vs 无损流式**"取舍的人；以及想学习"**把上游研究实现移植到一块官方没覆盖的卡、并把结果做成可复现实测**"的人。

## 核心结论

**事实：它是什么。** README 首句：**"一张 2018 年的 22G 老卡，跑出 26 万 token 上下文 + 36.6 tok/s 解码。"** 它把 [KVMem](https://github.com/kvmem/kvmem-llama.cpp)（检索式长上下文）**移植到 Turing / sm_75 / Windows**——上游官方 rc3 预编译只实测过 RTX 5060 Ti（sm_120），**Turing 的公开实测数据本仓自称是"独一份"**；为补齐，本仓提供了 Windows/MSVC 构建、`kvmem_win_compat.h` 兼容层、CMake 修正与 sm_75 验证，并给出**一条提交号锁定的完整复现链**。

**事实：主线的实测数字（作者本机 RTX 2080 Ti 22G）。** 模型线 **Qwen3.8-27B-GSQ-RCO-IQ3_S + MTP + 视觉，262K 上下文，q8_0 KV**：**decode 36.6 tok/s**（对照上游作者 RTX 5060 Ti 16G 为 **31.7 tok/s**）、**MTP 接受率 58.6% / 61.6%**（n_max=3 + ReplaySSM）、**上下文 262,144 tokens**、**显存 16,552 / 22,528 MiB（余 ~6 GB）**；README 称算术 / 代码 / 中文 / 逻辑 / 创作验货全对、无 IQ3 乱码。备档的 KV 流式路线下，**260,096 token 的 needle-in-a-haystack 精确命中**。

**事实：两条路线，同一张卡按任务切换。** **KVMem（主线·检索式）**：已完成的 KV 块存**主机内存**，每轮按 query **检索**相关块进 GPU 工作集，注意力只看工作集（工作集约 **52K**）→ **26 万上下文下 decode 恒定 ~36.6 tok/s**，代价是**检索近似**。**KV 流式（备档·无损）**：KV 后备存储放**系统内存**，按需流式搬取，注意力看**全部历史** → **常驻区内 30–42 tok/s，越过 135K 后掉到 ~9.6 tok/s**。README 的一句话概括：前者**"把'越长越慢'换成'检索可能漏块'"**，后者**"精确，但越长越慢"**。

**事实：它的机制解释、环境与上游动态。** 机制：检索式把注意力计算量压成**常数**（越过 13 万 token 速度不掉，README 称本机实测是流式的 **3–4 倍**）；22G 比上游 16G 配方**多出 ~6 GB 余量**，可上调 `--kvmem-budget` / `--kvmem-gen-reserve` 换更高检索命中率与更长单回合产出；decode 受显存带宽约束（2080 Ti **616 GB/s** > 5060 Ti **448 GB/s**）。环境：**Windows 10/11 · VS 2022/18 (MSVC) · CUDA Toolkit 13.2 Update 2 · Git**，四条命令快速开始。上游动态（**2026-09-28 调研**）：**v0.16.0-rc3**（Windows 预编译覆盖 RTX 20/30/40/50 编译目标，sm_75 代码在内）、**v0.16.0-rc3-prism.3**（Ternary Bonsai 2 27B，CUDA 12.9）、**v0.17.0**（tag 已打、release 未发；会话 NVMe / 磁盘缓存、多对话 host KV 常驻、多卡层切分 + MTP、OpenAI Responses API；**单回合 `--kvmem-gen-reserve` 上限尚未修复**）；本仓**基线锁定 `13b7a15`**（v0.16.0-rc1 + 4 commits，即 36.6 tok/s 实测所用树；README 徽章另标 llama.cpp pin 为 `b81c99b`），升级策略是等 v0.17.0 正式发布后整体重验。

**事实：作者自己写了"诚实的边界"。** ① KVMem 是**检索近似**：全局综合类任务（全文总结、跨段事实对比）**可能漏块**，这类任务应切到流式备档；② **单次生成不得超过 `--kvmem-gen-reserve`**（IQ3 配方 **16384 token，含思考**），上游 v0.17 在修，本机可自行上调缓解；③ **实测仅覆盖一张卡（2080 Ti 22G）、一个模型线（Qwen3.8-27B）**，其他 Turing 卡欢迎提 issue；④ **本仓不分发模型权重、CUDA 运行库，不含任何密钥**，仅提供移植补丁、构建脚本与实测数据。

**事实：仓库结构与致谢。** 结构：仓库根有 `README.md`（中文主文档）与 `README_EN.md`；**`kvmem/`（★ 主线：KVMem 移植）** 含复现手册、`prepare-source.bat`、`build-windows-sm75.bat`、`include/kvmem_win_compat.h`（Windows 兼容层）、`patches/`（父仓补丁 + llama.cpp 子模块快照补丁）、`tools/`（needle / 多 needle / decode / A-B 测试脚本）、`docs/`（方案评估 + Windows/sm_75 移植验证报告）；**`kv-streaming/`（◇ 备档：adaptive KV streaming，无损路线）** 含 `README.md` / `README_EN.md` 与 `patches/ scripts/ tools/ results/ docs/`、`requirements.txt`。致谢：**KVMem 实现源自 `kvmem/kvmem-llama.cpp`；adaptive KV streaming 实现源自 `RaymondHuang210129/llama.cpp-adaptive-kv-streaming`**；模型各自许可。

**判断：它真正值钱的是"移植 + 可复现"这两件事，而不是又一个长上下文方案。** KVMem 本体属于上游项目；本仓的增量是**把上游没覆盖的硬件（sm_75 / Windows）打通，并把每一项数字都挂在一条提交号锁定的复现链上**。这与同库 [airllm](airllm-单张4GB显卡跑大模型的推理与训练库.md) / [colibri](colibri-在普通硬件上跑分层MoE推理的C引擎.md) 的"用消费级硬件跑大模型"是同一母题的不同切面：它们省的是**权重显存**（流式读盘 / 分层放置），本篇省的是**注意力内存**（KV）。

**判断：把它当"性能声明"引用时，要注意它的证据强度与单点性。** 好的一面是**基线提交号锁定、启动参数与验证脚本齐备、并主动写出边界**；但**所有数字都来自作者的一台机器、一张卡、一条模型线**，**未见第三方复现**，且**关注度极低（10 Star / 1 Fork / 1 贡献者 / 0 Release）**。**判断：把 36.6 tok/s、"3–4 倍"、"near-lossless" 当作"单个样本的一次实测"**，需要时按它的复现链自证，不要直接当基准线。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [kael-odin/2080ti-22G-kvmem-qwen3.8-27B-256K-36.6toks](https://github.com/kael-odin/2080ti-22G-kvmem-qwen3.8-27B-256K-36.6toks) |
| 描述（ungh） | RTX 2080 Ti 22G（sm_75）单卡本地长上下文最优解：KVMem 主线 262K 上下文 / 36.6 tok/s 实测（IQ3+MTP+视觉），KV 流式无损备档；完整源码复现链 + 构建/补丁/测试工具 |
| 许可证 | **MIT**（`LICENSE`，`Copyright (c) 2026 kael-odin`；README 徽章与 shields `license` 同为 MIT） |
| 主语言 | shields `languages/top` 显示 **Python 60.6%**（`label` 即语言名）；核心产物实为**移植补丁 + `.bat` 构建 / 验证脚本 + 中文文档** |
| 关注度 | ungh **10 Star / 1 Fork / 0 关注**（2026-11-27）；shields 同期 **10 Star / 1 Fork**、**2 open Issue、1 贡献者**（两源 Star / Fork 一致） |
| 创建 / 最近推送 | **2026-09-04 创建**；`pushedAt` **2026-09-29**、`updatedAt` 2026-11-17；shields `last-commit` 与 `created-at` 均为 "september" |
| 默认分支 | **`main`** |
| Release | **0 个**（ungh `releases` 返回空数组；无版本化） |
| 文件数 | **44**（ungh 清单；另含 `assets/readme/hero.svg` 等 README 配图） |
| 协作性质 | **单贡献者**（shields `contributors` = 1）；**创建后 25 天内即停更**（`pushedAt` 2026-09-29 之后无推送），**低 Star、无 Release、无版本化** |

## 功能与形态

- **两条推理路线**：`kvmem/`（★ 主线，检索式长上下文）与 `kv-streaming/`（◇ 备档，adaptive KV streaming，无损）。
- **主线交付物是"复现链"，不是成品**：`prepare-source.bat`（拉上游 v0.16.0-rc1 基线 + llama.cpp 并打 sm_75 / Windows 补丁 = 完整源码）→ `build-windows-sm75.bat`（sm_75 显式目标 + FA_ALL_QUANTS）→ 生产配方启动（IQ3_S + MTP + 视觉 + 262K + q8_0 KV）→ `tools/needle-test.py` 做质量 / 性能验证。
- **配套文档在 `kvmem/docs/`**：方案评估 + Windows/sm_75 移植验证报告（中文），含免管理员 redist 安装法与完整启动参数。
- **备档路线三步**：`kv-streaming/scripts/prepare-source.bat` → `build-sm75.bat` → `package-sm75.bat`（打包服务器 + DLL），其 `results/` 存实测数据。
- **免编译试玩入口**：上游 **v0.16.0-rc3 Windows 预编译**（RTX 20 系编译目标已覆盖）与 **prism.3 实验版**（Bonsai 2 27B，解压即跑）。

## 使用前需要注意

- **⚠️ 属"本地长上下文推理"类，本库只记元数据与结构、不写安装 / 编译 / 启动 / 使用步骤**；本笔记中出现的四条命令等仅作事实引述。
- **⚠️ 所有实测数字都是"作者一台机器的一次实测"。** 证据是**单卡（2080 Ti 22G）、单模型线（Qwen3.8-27B）、单次（README 未给重复次数与统计口径）**，**未见第三方复现**；引用 36.6 tok/s、"3–4 倍"、"near-lossless" 时应注明这是**作者自述 + 提交号锁定的复现链**，不是独立基准。
- **⚠️ KVMem 路线是"检索近似"，不是无损。** 全局综合类任务（全文总结、跨段事实对比）**可能漏块**，作者本人要求这类任务切到流式备档——**用错路线会得到"看起来合理但漏了内容"的答案**。
- **⚠️ 单次生成上限受 `--kvmem-gen-reserve` 约束**（IQ3 配方 **16384 token，含思考**），**上游 v0.17 才在修**；本机可上调，但受 22G 显存余量限制。
- **⚠️ 硬件与依赖前置很窄。** 目标平台是 **Windows + MSVC（VS 2022/18）+ CUDA Toolkit 13.2 Update 2**，且补丁围绕 **Turing / sm_75**；**其他架构 / 系统未验证**。使用需**按基线从上游拉源码再打补丁**（`prepare-source.bat`），升级到上游 v0.17 后需整体重验。
- **⚠️ 需自备模型权重与运行库。** 本仓**不分发模型权重、CUDA 运行库**（仅给移植补丁、构建脚本与实测数据）；模型各自许可，使用前自行确认权重来源与许可。
- **⚠️ 关注度极低且已停更。** **10 Star / 1 Fork / 1 贡献者 / 0 Release**，**2026-09-04 创建、2026-09-29 后无推送**；**更像一份"个人移植记录 / 实验报告"**，不宜当作"有社区维护的稳定依赖"。
- **⚠️ README 中的徽章与相对链接（`assets/readme/hero.svg`、`kvmem/docs/...`、`kv-streaming/README.md` 等）为仓库内相对引用**，本笔记已改写为纯文本或 https 绝对链接。
- **⚠️ 本笔记仅阅读 `main` 分支 `README.md`、`LICENSE`、文件清单与 ungh / shields 元数据**；**未 clone、未拉取上游源码、未编译、未在本机运行任何命令、未复现任何数字**。

## 什么时候会再看

- 想在**消费级单卡（尤其 Turing 20 系 / sm_75 / Windows）**上跑**长上下文本地推理**、并需要一份"检索式 vs 无损流式"的取舍参照时。
- 想学习「**把上游研究实现移植到一块官方没覆盖的卡**」（Windows/MSVC 构建、兼容层头文件、CMake 修正、显存验证）并**把结果做成提交号锁定的复现链**这种工程做法时。
- 想对照「**省权重显存**」（[airllm](airllm-单张4GB显卡跑大模型的推理与训练库.md) 的逐层流式读盘、[colibri](colibri-在普通硬件上跑分层MoE推理的C引擎.md) 的分层放置）与「**省注意力内存**」（本篇 KVMem）两条降门槛路线时。
- 想核实它的基线提交号（`13b7a15`）、上游 v0.17.0 是否已正式发布、或是否有第三方在别的 Turing 卡上复现了它的数字时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同属"用消费级显卡在本地跑大模型"，瓶颈取向不同**：[airllm：单张 4GB 显卡跑大模型的推理与训练库](airllm-单张4GB显卡跑大模型的推理与训练库.md)——那是**逐层流式读盘、用磁盘 IO 换显存**，让"显卡装不下整个模型"也能跑；本篇是**把"检索式长上下文（KVMem）"搬到 2018 年的 sm_75 老卡**，显存够但注意力内存（KV）吃紧时用检索近似压住 KV 增长。可对照"**换显存**"与"**换注意力内存**"两种降门槛路线。
- **同属"在普通硬件上把大模型跑起来"，优化对象不同**：[colibri：在普通硬件上跑分层 MoE 推理的 C 引擎](colibri-在普通硬件上跑分层MoE推理的C引擎.md)——那是**把模型权重分层放置、冷专家流式读盘**（省权重显存与磁盘）；本篇是把**长上下文的 KV 内存**用检索近似压成恒定开销，并给出 Turing/sm_75 的完整复现链。可对照"**省权重内存**"与"**省注意力内存**"两条线。

## 参考来源

- 项目仓库与 README：<https://github.com/kael-odin/2080ti-22G-kvmem-qwen3.8-27B-256K-36.6toks>
- 上游实现：[KVMem](https://github.com/kvmem/kvmem-llama.cpp)（检索式长上下文）；备档路线源自 <https://github.com/RaymondHuang210129/llama.cpp-adaptive-kv-streaming>
- 仓库内文档（README 引）：`kvmem/docs/kvmem-windows-port-zh.md`、`kvmem/README.md`、`kv-streaming/README.md`
- 元数据与徽章：ungh（<https://ungh.cc/repos/kael-odin/2080ti-22G-kvmem-qwen3.8-27B-256K-36.6toks>）与 shields.io，核验于 2026-11-27

以上信息核验于 2026-11-27（仅阅读仓库 `main` 分支 `README.md`（145 行）、`LICENSE`、文件清单（44 项）与 ungh / shields 元数据；**未 clone、未拉取上游源码、未编译、未在本机运行任何命令、未复现任何实测数字**）。**文中的 36.6 tok/s、"3–4 倍"、near-lossless 等均为仓库自述，本笔记未独立验证。**
