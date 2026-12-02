# llm.asm：纯 x86-64 汇编实现的 LLM 推理、裸机启动 OS 与从零 GPT 训练

> 一个"把 AI 塞进不该有 AI 的地方"的工程合集：用 **100% 纯 x86-64 NASM 汇编**（零 C、零 libc、零依赖）实现 **Qwen3-0.6B 推理（15.1 KB 静态 ELF）**、**可启动裸机 OS（27.2 KB）**、**带 Braille TUI 的从零 Mini-GPT 训练器（33.9 KB）**，外加 **Ring `-1` SVM 虚拟机监控器**、**Linux eBPF LSM** 与**无应用临时 OS**——六个阶段，体积以 KB 计。

- 状态：草稿
- 最近核验：2026-12-01（阅读 `main` 分支 `README.md`、`LICENSE`、文件清单（258 项）与 ungh / shields 元数据；**未 clone、未编译、未运行任何阶段、未复现任何基准、未阅读各阶段子目录的 `README.md`**）
- 适用范围：想研究**极低层的 LLM 推理实现**（纯汇编 / 零依赖 / 极小体积）；想参考"**把模型推理跑在裸机 / 内核里 / eBPF 里**"的工程做法；或想了解**从零训练小 GPT**在汇编里的实现与"数值对齐 PyTorch"的验证方式时

## 核心结论

**事实：**

- 仓库 `alesha-pro/llm.asm`；description 为 `Qwen3-0.6B inference (12 KB), bare-metal bootable OS (22 KB), and from-scratch Mini-GPT trainer with live Braille TUI (32 KB) in 100% pure x86-64 NASM assembly. Zero C, zero libc, zero dependencies.`；README 标语 "AI where it doesn't belong: bare metal, Ring `-1` hypervisors, and Linux kernel eBPF. Zero libc. Zero runtime dependencies. Tens of kilobytes."
- 许可 **MIT**（根 `LICENSE`，`Copyright (c) 2026 Alexey Fateev (alesha-pro)`）。
- 主语言 **Assembly**（shields `languages/top` 50.0%）。
- 关注度 ungh **4214 Star / 44 关注 / 643 Fork** vs shields **4.3k / 662**、**11 open Issue、17 贡献者**。
- 创建 **2026-11-25**、`pushedAt` **2026-11-30**（`updatedAt` 2026-12-01）；默认分支 **`main`**；**0 Release**；**258 文件**。
- **六个阶段**（README Projects 表，体积与指标均为**项目自报**）：
  - `01-qwen3-inference`（`Qwen3-0.6B` 静态 ELF，**15.1 KB** / 15,064 B，纯 x86-64 NASM）——自报 **126.8 tok/s**（40 线程）、比 `llama.cpp` CPU **+18%..+36%**、**64/64** PyTorch 对齐。
  - `02-baremetal-os`（可启动裸机 OS，**27.2 KB** / 27,164 B，纯 x86-64 NASM）——自报 **74–94 ms** 启动、KVM 16 vCPU **134.9 tok/s**、Proxmox **0 GB 磁盘**下 55.4 tok/s。
  - `03-minigpt-train`（Mini-GPT 训练器 + TUI，**33.9 KB** / 33,872 B，纯 x86-64 NASM）——自报 **27,662 tok/s**、与 PyTorch 梯度余弦 **1.0000000000**、**80×24** Braille UI。
  - `04-ring1-kernel-surgeon`（Ring `-1` SVM 虚拟机监控器，**75.4 KB** / 75,424 B，NASM + 零 libc C）——自报 MiniCPM5-2B 实时内核崩溃修补、**97.54%** pass@1（119/122）、**0%** 危险。
  - `05-ebpf-jev`（Linux 6.12 eBPF LSM，**21.3 KB** / 21,280 B，eBPF C + INT8 RNN）——自报 hook 中位 **5.65 µs**、**0** 浮点、**500/500** `0-LSB` 一致、原子热切换。
  - `06-zero-app-os`（无应用临时 OS，**113 KB** / 115,160 B，纯 x86-64 NASM）——自报 **0** 应用、**0** C、**0 GB** 磁盘，MiniCPM5-2B 现场写 x86-64 游戏 + Ring-0 `#PF` 修补约 0.3s。
- **体积数字存在不一致**：**description 里写的 12 KB / 22 KB / 32 KB 与 README Projects 表的 15.1 KB / 27.2 KB / 33.9 KB 不同**；README 表精确到字节（15,064 / 27,164 / 33,872 B），疑为早期快照。
- **基准**：Qwen3-0.6B `Q8_0` CPU 解码，AMD EPYC 7642（47 核在线、CPU-only `-ngl 0`），对比 `llama.cpp`；`FAST_Q8=1` 走 **INT8×INT8 AVX2+F16C 内核**（`vpmaddubsw` / `vpmaddwd`、`.asmbin` v2 FP16 块缩放、头主序 KV 缓存、并行 GQA）；裸机 OS 因 **2 MiB 大页恒等映射**再快约 10%（跨线程逐位一致）。
- **构建**：`git clone … && cd llm.asm && make all`；需要 **x86-64 CPU（AVX2 + FMA + F16C）**（阶段 1–2 可用 `AVX1=1` 退到 AVX + SSE4.1；`SSE2=1` 可为任意 x86-64 构建裸机 OS）、`nasm`、GNU `binutils`；阶段 2 的 ISO 用 `grub-mkrescue`（需 `grub-pc-bin` / `grub-efi-amd64-bin` / `mtools` / `xorriso`）与 `qemu-system-x86_64`（KVM）；阶段 4 需 **AMD SVM + NPT（`nested=1`）** 与内核头文件；阶段 5 面向 **Linux 6.12（`CONFIG_BPF_LSM=y`）**；Python 仅用于**离线权重导出**与参考实现。
- **结构**：`shared/`（**3,857 行共享 NASM 核心**，阶段 1–3 复用）· 六个阶段目录 · `scripts/` · `assets/` · `Makefile`。
- **生态（README 列出的下游）**：`tcsenpai/ringzero`（Rust `no_std` Limine OS，把 `llm.asm` 引擎跑在 **ring 0**）、`jpr5/llm.asm`（阶段 01 的 **AArch64** 移植，面向 AWS Graviton / Apple silicon，另带 HTTP 前端与容器镜像）。
- README 声明 `main` 分支**只收**"零冗余 x86-64 汇编、裸机 OS、虚拟机监控器、内核内 ML 且带硬数值验证"的内容，并要求先读 `CONTRIBUTING.md`。

**判断：**

- 核心价值在**"把边界推到底"的工程演示**：把 Qwen3-0.6B 推理压到 **15 KB 静态 ELF**、把模型跑进**裸机 / Ring `-1` / eBPF**——它回答的不是"怎样最好用"，而是"**最少需要什么才能跑起一个 LLM**"。对理解推理引擎的**最低构件**（权重格式、量化内核、KV 缓存、内存映射）有参考价值。
- **可信度要看"自报 vs 验证"**：README 的**验证口径写得较实**（与 PyTorch 的余弦 / 逐位一致、跨线程 token 精确一致、eBPF verifier 通过、`0-LSB` 一致、`0` 浮点等），但**所有数字都是项目自报**，我**未复现任何一项**；加上 description 与 README 的体积数字已不一致，引用具体指标前应自行核对。
- **门槛与风险都集中在"特权层"**：阶段 2 / 4 / 6 涉及**裸机启动、Ring `-1` 虚拟机监控器、内核崩溃修补、无应用 OS**——本质是**研究 / 演示性质**，**不要在在用的生产设备上随意实验**；先理解并在**隔离环境**（QEMU / Proxmox / 专用机器）里进行是前提。
- **许可宽松（MIT）但"能跑"依赖特定硬件与内核**：AVX2+FMA+F16C、阶段 4 需 AMD SVM+NPT、阶段 5 锁定 Linux 6.12——**不是"任何机器 clone 就能跑"**。
- **生态已出现下游**（ringzero、AArch64 移植），说明它在"极简推理引擎"这条小众路线上已有一定影响；但仓库**创建仅 6 天即 4214★**，热度与成熟度需分开看。

## 项目信息

| 项 | 内容 |
| --- | --- |
| 仓库 | [alesha-pro/llm.asm](https://github.com/alesha-pro/llm.asm) |
| 用途自述 | `Qwen3-0.6B inference (12 KB), bare-metal bootable OS (22 KB), and from-scratch Mini-GPT trainer with live Braille TUI (32 KB) in 100% pure x86-64 NASM assembly. Zero C, zero libc, zero dependencies.` |
| 许可证 | **MIT**（`LICENSE`，`Copyright (c) 2026 Alexey Fateev (alesha-pro)`） |
| 主语言 | **Assembly**（shields 50.0%） |
| 形态 | 多阶段工程合集（推理引擎 / 裸机 OS / 训练器 / 虚拟机监控器 / eBPF / 临时 OS），以纯 NASM 汇编为主，`make` 构建 |
| 关注度 | ungh **4214 Star / 44 关注 / 643 Fork** vs shields **4.3k / 662**、**11 open Issue、17 贡献者** |
| 时间 | 创建 **2026-11-25**；`pushedAt` **2026-11-30**；`updatedAt` 2026-12-01 |
| 默认分支 / Release / 文件 | `main` / **0 Release** / **258 文件** |
| 结构要点 | `shared/`（3,857 行共享 NASM 核心）· `01-qwen3-inference/` · `02-baremetal-os/` · `03-minigpt-train/` · `04-ring1-kernel-surgeon/` · `05-ebpf-jev/` · `06-zero-app-os/` · `scripts/` · `assets/` · `Makefile` |

## 功能与形态

- **阶段 01 · Qwen3 推理（15.1 KB）**：`python3 scripts/export_weights.py … --out models/qwen3-0.6b-q8_0.asmbin … && ./build/asm-llm -m … --chat -t 16`；静态 ELF，无运行时依赖。
- **阶段 02 · 裸机 OS（27.2 KB）**：`make os-run MODEL=… SMP=16` 或 `make os-iso` 生成 **BIOS + UEFI 混合 ISO**（约 661 MiB，**无预构建 ISO 可下载**，需自行构建）；README 的 Proof 段给出 QEMU KVM 与 Proxmox（0 GB 磁盘）的 VGA 控制台截图。
- **阶段 03 · Mini-GPT 训练器（33.9 KB）**：`./build/asm-gpt-train --data data/tinyshakespeare.txt --steps 400 --seq 128 -t 16 --save …`；带 **80×24 UTF-8 Braille 实时 TUI**（Loss 曲线 + 采样）。
- **阶段 04 · Ring `-1` 内核外科医生（75.4 KB）**：`cd 04-ring1-kernel-surgeon && make hv && python3 verifier/kvm_verifier.py --selftest`；在 24 个 LAPIC 核上做实时 `#PF` / `#DE` / `#UD` 修补。
- **阶段 05 · Linux 6.12 eBPF LSM（21.3 KB）**：`cd 05-ebpf-jev && bash testbed/build.sh && testbed/run_vm.sh verify`；通过 eBPF verifier、0 浮点、原子热切换。
- **阶段 06 · 无应用临时 OS（113 KB）**：`cd 06-zero-app-os && make && make iso`；权重与可启动 ISO 另存于 Hugging Face（`alesha-pro/I-Deleted-Linux-ZeroApp-2B`）。
- **验证口径**：各阶段都给出与参考实现的数值一致性（余弦 / 逐位 / token 精确 / `0-LSB`）与跨线程一致性指标。
- **生态下游**：`tcsenpai/ringzero`（ring 0 跑该引擎）、`jpr5/llm.asm`（AArch64 移植）。

## 使用前需要注意

- **⚠️ 未 clone、未编译、未运行、未复现基准**：本篇所有能力、体积与性能数字均来自 **`README.md` 与目录结构**，**未跑 `make`、未启动任何阶段、未复现任何基准、未阅读各阶段子目录 `README.md`**，也**未审计任何汇编 / C / eBPF 源码**。
- **⚠️ 指标全部为项目自报，且数字已不一致**：性能（tok/s、加速比、µs 级 hook）与正确性（余弦 / 逐位一致）均**未经我独立验证**；**description 的 12 KB / 22 KB / 32 KB 与 README 表的 15.1 KB / 27.2 KB / 33.9 KB 不同**——引用任何具体数字前请自行核对。
- **⚠️ 涉及特权与低层操作的实验**：阶段 2 / 4 / 6 是**裸机启动、Ring `-1` 虚拟机监控器、内核崩溃修补、无应用 OS** 这类**研究 / 演示**内容，**不要在在用的生产设备上随意实验**；请仅在**隔离环境**（QEMU / Proxmox / 专用机器）中理解与运行。
- **⚠️ 硬件与内核依赖具体**：需要 **AVX2 + FMA + F16C**（否则按 README 的 `AVX1=1` / `SSE2=1` 退级）；阶段 4 需 **AMD SVM + NPT（`nested=1`）**；阶段 5 面向 **Linux 6.12（`CONFIG_BPF_LSM=y`）**——**不是"任意机器都能跑"**。
- **⚠️ 仓库很新，且 `main` 分支范围声明严格**：**2026-11-25 创建**、6 天内 4214★、**0 Release**；README 声明 `main` **只收**"零冗余汇编 / 裸机 OS / 虚拟机监控器 / 内核内 ML + 硬数值验证"，普通功能类 PR 可能不被接受。
- **⚠️ 构建链与环境有额外要求**：需要 `nasm` 与 GNU `binutils`；ISO / USB 步骤还需 `grub-*` / `mtools` / `xorriso`；阶段 2 **无预构建 ISO 可下载**，须自行构建（约 661 MiB 后再写入 U 盘）。
- **⚠️ README 中的徽章 / 图示为 GitHub 相对链接**：本篇按"纯文本或 https 绝对链接"改写，未内嵌任何外链图片。

## 什么时候会再看

- 想研究**极小 LLM 推理引擎的最低构件**（权重格式、量化内核、KV 缓存、内存映射）时。
- 想参考"**把推理跑在裸机 / 内核里 / eBPF 里**"这类把 AI 推到系统底层的工程做法时。
- 想借鉴"**与 PyTorch 逐位 / 余弦一致、跨线程 token 精确一致**"这类**硬数值验证**的写法时。
- 想对照不同"**从零实现 LLM**"路线的分层（纯汇编 / C / Python）与各自的门槛、体积与取舍时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同为"用底层语言写的极简推理引擎"，一条 C 一条汇编**：[colibri：在普通硬件上跑分层 MoE 推理的 C 引擎](colibri-在普通硬件上跑分层MoE推理的C引擎.md)——那篇是 **C 写的分层 MoE 推理引擎**（热专家上卡、冷专家流式读盘，用**外存换显存**跑更大模型）；本篇是**纯 x86-64 汇编写的单模型推理**（**16 KB 级体积 + AVX2 INT8 内核**跑得更快更小）。可对照"**省资源跑大模型**"与"**极致精简跑小模型**"两种极简路线。
- **同为"从零训练一个小 GPT"，实现语言分属两端**：[LLMs-from-scratch：从零手写并训练一个 GPT 式 LLM 的官方配套代码仓库](LLMs-from-scratch-从零手写并训练一个GPT式LLM的官方配套代码仓库.md)——那是 **PyTorch 教学实现**（逐节手写分词、注意力到 GPT，强调"不用外部 LLM 库"）；本篇的阶段 03 是**纯汇编的 Mini-GPT 训练器**（含 Braille TUI，并与 PyTorch 做梯度余弦一致核对）。可对照"**读得懂的教材实现**"与"**压到 KB 级的汇编实现**"。
- **同属"把 LLM 与底层系统结合"的奇思**：[qwenputer：把一台 32 位 RISC-V 计算机编译进语言模型权重](qwenputer-把一台32位RISC-V计算机编译进语言模型权重.md)——那篇是**把一台计算机编译进模型权重**（不训练、只编译，往权重里"加"东西）；本篇是**把 LLM 推理跑进裸机 / Ring `-1` / eBPF**（训练得到权重、把引擎推到底层）。一个动"**权重的内容**"，一个动"**推理的运行环境**"，都在试探"AI 能待在多低层"。

## 参考来源

- 项目仓库与 README：https://github.com/alesha-pro/llm.asm
- 许可证：https://raw.githubusercontent.com/alesha-pro/llm.asm/main/LICENSE（MIT）
- 各阶段说明（README 指向，本篇未阅读）：`01-qwen3-inference/README.md`、`02-baremetal-os/README.md`、`03-minigpt-train/README.md`、`04-ring1-kernel-surgeon/README.md`、`05-ebpf-jev/README.md`、`06-zero-app-os/README.md`、`CONTRIBUTING.md`
- 生态下游：https://github.com/tcsenpai/ringzero 、https://github.com/jpr5/llm.asm
- 元数据（Star / Fork / 关注 / 创建与推送时间 / 默认分支 / Release / 文件清单）：ungh.cc `repos`、`releases`、`files` 接口，2026-12-01
- shields 徽章（`stars` / `forks` / `issues` / `contributors` / `license` / `languages/top` / `last-commit` / `created-at`），2026-12-01

以上信息核验于 2026-12-01。
