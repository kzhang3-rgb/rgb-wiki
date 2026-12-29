# MFlashKV：让 GPU 内核直接读写 NVMe 的加速器存储访问原语

> MiniMax 开源的低层存储原语：让 NVIDIA/AMD/摩尔线程/昇腾的加速器内核直接对 NVMe SSD 做 4 KiB 块读写，每个 IoLink 持有独立 I/O 队列对，批量描述符在原生流上两阶段提交/收割。MIT、3.5k★、10 贡献者、0 Release；需特定硬件/内核与 Linux，属早期系统研究代码而非通用 KV 缓存产品。

- 状态：草稿
- 最近核验：2026-12-29（读 `main` 分支 `README.md` 前段（19,591 字符）、ungh 文件清单（78 项）、元数据；**未 clone、未编译、未在 CUDA/ROCm/MUSA/Ascend 环境运行、未测吞吐/延迟/正确性或数据安全**）
- 适用范围：README 徽章列 C++17、CUDA SM80+、AMD HIP（ROCm XIO）、Moore Threads MUSA `mp_31`、昇腾 950 AIV、Linux target、NVMe 4 KiB 块；论文 PDF 在仓库 `docs/`

## 核心结论

- **它是什么**：`MiniMax-AI/MFlashKV` 让加速器内核（GPU/NPU）直接对 NVMe SSD 进行 **4 KiB 块**读写；每个 **IoLink** 拥有一个 NVMe I/O 队列对，应用按 link 分组请求，在原生 stream 上两阶段 enqueue：submit 时加速器发出第一波请求，finish 时收割整批；Linux target 负责导出队列、数据槽与 doorbell。README 称可在 target 模块仍活跃时访问 SSD。
- **多后端统一描述符**：NVIDIA CUDA（内核直接驱动本地 NVMe 队列，或 DOCA GPUNetIO over RoCEv2）、AMD HIP（通过 ROCm XIO 的 RoCEv2 RC 队列对）、Moore Threads MUSA（内核直接驱动 mlx5 RoCEv2 RC 队列对）、Ascend 950 AIV（AIV 驱动专用 UDMA 队列到本地 CPU URMA 端点导出的段）；共享描述符在 `mflashkv`，各后端提供连接设置与原生 stream 启动接口，接受相同 descriptor 数组、设备侧请求计数与按请求状态布局。
- **工程与热度**：ungh **3,526 Star / 392 Fork / 16 关注**；shields **3.5k Star / 394 Fork / 15 open Issue / 10 contributors / MIT / 顶层语言 46.0% / last_commit=last thursday / created=december**；创建 **2026-12-05**，2026-12-28 更新与推送；**78 项文件**（`.hpp` 24、`.cc` 15、无扩展名 10、`.h` 9、`.cuh` 5、`.md` 4、`.c` 3、`.cu` 2），`src/` 31、`include/` 13、`examples/` 12、`target/` 11、根 7、`lru/` 3、`docs/` 1；**0 Release**；有 `LICENSE`（MIT）、`docs/MFlashKV-MiniMax.pdf`、`API_IOLINK.md`、`DESIGN.md`、`Makefile`。
- **更新节奏**：README News 2026-12-15 增加 Moore Threads MUSA 后端支持 GPU 发起的 RoCEv2 NVMe 读写；项目 12 月初创建、3 周多即 3.5k★、多硬件后端；论文与 M4 技术报告同期（M4 公告也提到 MFlashKV），显示 MiniMax 在做 KV cache 卸载到 SSD 的软硬协同叙事。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [MiniMax-AI/MFlashKV](https://github.com/MiniMax-AI/MFlashKV) |
| GitHub 描述 | 无 |
| 许可 | **MIT**（根 `LICENSE`、README 徽章一致）；论文 PDF 与第三方驱动/ROCm/DOCA/CUDA 等受各自许可约束 |
| 主语言 | C++17（`.hpp` 24、`.cc` 15、`.h` 9、`.cuh` 5 等；shields 顶层语言 46.0%），CUDA/HIP/MUSA/Ascend 内核 |
| 统计（ungh） | **3,526 Star / 392 Fork / 16 关注**；shields：**3.5k Star / 394 Fork / 15 open Issue / 10 contributors** |
| 创建 / 更新 / 推送 | **2026-12-05T06:13:39Z / 2026-12-28T14:21:18Z / 2026-12-28T11:44:53Z** |
| 默认分支 / Release | `main`；**0 Release** |
| 文件清单 | **78 项（ungh 下界）**：`src/`（31）、`include/`（13）、`examples/`（12）、`target/`（11）、根 7、`lru/`（3）、`docs/`（1）；`.hpp` 24、`.cc` 15、无扩展名 10、`.h` 9、`.cuh` 5、`.md` 4 |
| 文档/清单 | `README.md` 19,591 字符；`LICENSE`；`docs/MFlashKV-MiniMax.pdf`（论文）；`API_IOLINK.md`（API 与所有权）、`DESIGN.md`（传输设计）；`include/mflashkv/{batch,cuda,hip,musa,ascend}.hpp`；`Makefile`、`examples/`、`lru/` |

## 功能与形态

**（一）GPU/NPU 发起 NVMe I/O。** 不是传统“CPU 读盘再拷贝到显存”，而是加速器内核直接读写本地或远端（经 RoCEv2）SSD 队列；每个 IoLink 独占 NVMe I/O queue pair；应用自持 payload memory 并为每个请求选择 link，按 link 分组批量提交，提交/完成两阶段在原生 stream 上 amortize 开销。

**（二）统一 API + 多硬件后端。** 公共头文件 `batch.hpp` 定义描述符；`cuda.hpp`（本地 NVMe 或 DOCA GPUNetIO RoCEv2）、`hip.hpp`（ROCm XIO）、`musa.hpp`（mlx5 RoCEv2 RC）、`ascend.hpp`（UDMA/URMA）；每后端提供连接建立、内核 launch、每请求状态布局；Linux target 导出队列、数据槽、doorbell 与内存注册/所有权规则（`API_IOLINK.md`）。

**（三）示例与缓存策略。** `examples/` 12 项覆盖 CUDA 本地/共享本地 SSD、HIP、MUSA、Ascend；`lru/` 3 项提供 PureLRU 示例；`target/` 11 项为 Linux 内核/用户态 target 支撑；论文 PDF 与 DESIGN.md 描述传输与评估。README 标题“SSD access while the target module is active”强调 target 模块活跃时也能访问 SSD。

**（四）与 MiniMax 模型叙事的关系。** MiniMax-M4 技术公告称 MSA2 + MFlashKV 将运行时 KV cache 卸载到 SSD 而不牺牲延迟；本仓库是底层原语与论文，不含 M4 模型权重、推理服务或 KV cache 管理器完整产品；`lru/` 与示例是构建块，不是开箱可用的“无限 KV 缓存”。

## 使用前需要注意

- **⚠️ 需要特权硬件/驱动并存在数据与系统风险**：直接操作 NVMe 队列、doorbell、设备内存注册、内核/用户态 target、RoCEv2/UDMA 需要特定内核、驱动、固件与 root/设备权限；配置错误可能导致 I/O 错误、数据损坏、IOMMU/内存越界、内核崩溃或设备重置；只在隔离实验机/专用存储上验证，绝不在唯一数据盘上试验。
- **⚠️ 硬件限定极强**：CUDA SM80+、本地 NVMe 或 DOCA GPUNetIO；AMD HIP 需 ROCm XIO；MUSA 需 `mp_31`/mlx5；Ascend 仅 950 AIV；Linux target、4 KiB NVMe 块；其他 GPU/NPU/SSD/内核/RoCE 网卡/Doorbell 布局不保证兼容；README 的跨后端“同一描述符”不等于性能/语义完全一致。
- **⚠️ 研究原型、无 Release、接口可变**：2026-12-05 创建，0 Release，10 贡献者、15 open Issue、活跃推送；API 与内核模块/驱动补丁未稳定，论文结果与 M4 宣传的 KV cache 卸载收益未独立复现；论文/README 数字不可直接外推到通用推理工作负载。
- **⚠️ 多租户与隔离边界**：设备侧内核直接发 I/O，应用自管 payload memory 与请求状态；若在共享 GPU/多租户/不可信代码环境，需确认内存注册、doorbell/队列访问、权限与错误隔离不会越界；本笔记未读 `API_IOLINK.md`/`DESIGN.md` 全文，安全模型未知。
- **⚠️ 许可与依赖**：仓库 MIT，但 CUDA/DOCA、ROCm XIO、MUSA、CANN/Ascend、mlx5/OFED 等驱动与库有各自许可与出口/使用条款；论文 PDF 与第三方商标不属于 MIT 自动覆盖；商用部署需逐项合规。
- **⚠️ 未实测**：未 clone、未编译、未运行示例、未测带宽/延迟/IOPS/尾延迟/正确性/崩溃恢复；所有机制与新闻仅来自 README 前段、文件清单与元数据。

## 什么时候会再看

- 研究 GPU-initiated I/O、NVMe 队列直通、RoCEv2/UDMA、KV cache 卸载到 SSD 的系统实现时。
- 评估 MiniMax MSA2/MFlashKV 论文与 M4 推理架构宣称的硬件前提和可复现性时。
- 需要对比常规 CPU page cache/块层 I/O 与加速器内核直接发 NVMe 的描述符/队列模型时。

## 相关笔记

- [返回 GitHub 项目收藏索引](README.md)
- [MiniMax-M4：2.74T 总参多模态 MoE 技术报告与待发权重](MiniMax-M4-2.74T总参多模态MoE技术报告与待发权重.md)
- [Rust Elastic Build：面向编码 Agent 集群的共享构建与细粒度缓存服务器](Rust-Elastic-Build-面向编码Agent集群的共享构建与细粒度缓存服务器.md)
- [Strata：在消费级硬件上本地运行大模型的一键推理引擎](Strata-在消费级硬件上本地运行大模型的一键推理引擎.md)——那篇面向终端用户的本地大模型推理引擎，主打 GGUF 量化与 RAM 溢出；本篇是其底层可用的 GPU 直读 NVMe 原语之一（M4 公告也提到 MFlashKV），可对照「系统原语」与「应用引擎」。

## 参考来源

- [MiniMax-AI/MFlashKV（GitHub）](https://github.com/MiniMax-AI/MFlashKV)
- [项目 README](https://github.com/MiniMax-AI/MFlashKV/blob/main/README.md)
- [ungh.cc 仓库元数据](https://ungh.cc/repos/MiniMax-AI/MFlashKV)

> 核验说明：以上基于 2026-12-29 的 README 前段、文件清单与 ungh / shields 快照；未编译/运行、未验证任何性能或正确性声明，硬件/内核要求与数据安全风险需自行评估。
