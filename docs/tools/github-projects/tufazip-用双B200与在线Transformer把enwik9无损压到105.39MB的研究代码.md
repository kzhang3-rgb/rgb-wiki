# tufazip：用双 B200 与在线 Transformer 把 enwik9 无损压到 105.39 MB 的研究代码

> Tufa Labs 的极限压缩实验：用 2×NVIDIA B200 跑“量化离线 Cycle2 先验初始化的在线 Transformer”，把 1 GB 的 enwik9 无损压到 100,958,324 B，加 4.43 MB 解码器 ZIP 后排名总量 105,388,353 B；压缩/解压各约 7.3 天，训练成本另计。MIT、1.1k★、1 贡献者、13 文件、0 Release；README 给出确定性解码器产物与 SHA-256，但未见独立复现。

- 状态：草稿
- 最近核验：2026-12-29（读 `master` 分支 `README.md`（2,409 字符）、`pyproject.toml` 摘录、ungh 文件清单（13 项）、元数据；**未 clone、未下载压缩产物/权重、未运行 CUDA/解码器、未验证 SHA-256 或基准排名**）
- 适用范围：README 明确要求 **Linux x86-64、恰好两张可见 NVIDIA B200 GPU、GCC、CUDA 13.0、cuDNN 9.20、Python 3.12.3、uv**；解码 enwik9 产物体积 1,000,000,000 B

## 核心结论

- **它是什么**：`Tufalabs/tufazip`（tufazip v2）是 Tufa Labs 的文本极限压缩研究代码/工件：GitHub 描述称“We shrink 1 GB of Wikipedia to 105.39 MB, losslessly.” README 描述为 100,958,324 字节 `enwik9-v2.bin` 工件的确定性解码器；算法为“Online Transformer initialized from a quantized offline Cycle2 prior”（在线 Transformer，以量化离线 Cycle2 先验初始化）。
- **关键数字（README Submission data，未独立复现）**：`enwik9-v2.bin` **100,958,324 B**；解码器 ZIP（原版已验证 archive，含 weights 与 vocabulary）**4,430,029 B**；**Ranked total 105,388,353 B**（两者相加）；压缩约 **631,548 秒**（约 7.31 天）、解压约 **645,748 秒**（约 7.47 天）；压缩时间不含离线训练；机器 2×NVIDIA B200（Linux x86-64）；运行时 Python 3.12.3、NumPy 2.4.6、PyTorch 2.12.0+cu130、CUDA 13.0、cuDNN 9.20；作者 Tommy He。
- **校验与期望文件**：README 表列 `enwik9-v2.bin` 100,958,324 B / SHA-256 `198451a21f64386b487b8ea97e141562db355eec9cc9af34e7bbb6a022bcce77`；`weights.bin` 4,334,741 B / SHA-256 `e94c089f8eb985a87307dca3a7702385fcaccd14d95743811f8788f7da24448d`；解码 `enwik9` 1,000,000,000 B / SHA-256 `159b85351e5f76e60cbe32e04c677847a9ecba3adc79addab6f4c6c7aa3744bc`。状态目录仅存可恢复 checkpoint，可选。
- **热度与体量**：ungh **1,058 Star / 72 Fork / 3 关注**；shields **1.1k Star / 74 Fork / 2 open Issue / 1 contributor / MIT / 顶层语言 78.2% / last_commit=september / created=september**；创建 2026-09-03，2026-11-21 最后推送、2026-12-18 元数据更新；**13 项文件（ungh 下界）全部在根目录**（无扩展名 4、`.py` 3、`.md` 1、`.voc` 1、`.c` 1、`.toml` 1、`.lock` 1、`.bin` 1），**0 Release**；有 `LICENSE`（MIT）、`pyproject.toml`（name tufazip 0.1.0，requires-python >=3.10，依赖 numpy>=2.2.6、tensorboard>=2.20.0、torch>=2.12.0；README 固定栈为 numpy 2.4.6 / torch 2.12.0+cu130）。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [Tufalabs/tufazip](https://github.com/Tufalabs/tufazip) |
| GitHub 描述 | We shrink 1 GB of Wikipedia to 105.39 MB, losslessly. |
| 许可 | **MIT**（根 `LICENSE`、shields 一致）；enwik9 数据来自 Large Text Compression Benchmark（Matt Mahoney），其本身许可/署名需遵守；模型权重/压缩产物许可随仓库 LICENSE 或有单独说明，使用前确认 |
| 主语言 | Python（`.py` 3）+ C（`.c` 1，可能为解码加速）+ CUDA/PyTorch 依赖；shields 顶层语言 78.2% |
| 统计（ungh） | **1,058 Star / 72 Fork / 3 关注**；shields：**1.1k Star / 74 Fork / 2 open Issue / 1 contributor** |
| 创建 / 更新 / 推送 | **2026-09-03T12:53:22Z / 2026-12-18T05:03:15Z / 2026-11-21T16:15:12Z**；默认分支 **`master`** |
| Release | **0 Release** |
| 文件清单 | **13 项（ungh 下界），全部在根目录**：无扩展名 4、`.py` 3、`.md` 1、`.voc` 1、`.c` 1、`.toml` 1、`.lock` 1、`.bin` 1；含 `README.md`、`LICENSE`、`pyproject.toml`、lock、vocab 等 |
| 文档/来源 | `README.md` 2,409 字符；博客 tufalabs.ai/research/tufazip；Tweet；致谢 Matt Mahoney 的 Large Text Compression Benchmark 与《Data Compression Explained》，Jerome Sieber 指导、Tufa Labs 提供算力；v1 保留在 commit `794dda3` |

## 功能与形态

**（一）针对 enwik9 的专用解码器。** 仓库不是通用压缩软件：README 只描述如何解码 100,958,324 字节的 `enwik9-v2.bin` 为 1,000,000,000 字节的原始 enwik9，并提供权重/数据/输出的字节数与 SHA-256 供校验；包含 3 个 Python 脚本、1 个 C 文件、vocab、权重/压缩工件，目标是“可复现的解码器交付”。

**（二）算法与资源消耗。** 分类属“在线 Transformer + 量化离线 Cycle2 先验”的神经压缩/语言建模式无损压缩：模型在编码/解码过程中在线更新，需要双 B200 推理/训练级算力；压缩、解压都要约一周（~631,548 s / ~645,748 s），压缩耗时还不含离线训练；Ranked total 把解码器代码+权重 ZIP（4.43 MB）计入压缩率，透明但不同于普通 gzip/xz 的纯码流比较。

**（三）研究定位与历史。** 与 Hutter Prize / Large Text Compression Benchmark 的 enwik9 传统相关（致谢 Matt Mahoney）；v1 在 commit `794dda3` 可查；博客与 Tweet 用于展示结果；项目仅 13 文件，重点在压缩/解码工件和论文级结果，而非产品化 CLI/文档。

**（四）确定性声明。** README 称“Deterministic decoder”，并给出预期文件哈希；确定性依赖精确固定 CUDA/cuDNN/PyTorch/Python/NumPy 与恰好双 B200 环境；“Repeat identical command if interrupted”用状态目录续跑。无独立第三方复现记录在摘要中。

## 使用前需要注意

- **⚠️ 不是通用压缩工具，硬件/时间门槛极高**：需 Linux x86-64、恰好 2 张可见 NVIDIA B200、CUDA 13.0、cuDNN 9.20、GCC、Python 3.12.3；解压 1 GB 文本要 ~7.5 天，压缩也 ~7.3 天且不含离线训练；普通设备/单卡/消费级 GPU 不可照搬；B200 云租金与能耗成本远超存储收益，只是研究基准。
- **⚠️ 对比口径需谨慎**：105.39 MB 是码流 100.96 MB + 解码器 ZIP 4.43 MB；对比传统压缩器时后者通常只需极小二进制且秒/分钟级，本方案算力/时间换取压缩率；是否已正式提交 Hutter Prize、是否创纪录、与其他 2026 压缩方案排名均未在 README 摘录中给出，不应称“世界纪录”或“最佳”。
- **⚠️ 数据来源与训练先验合规**：enwik9 来自英文 Wikipedia 的 Large Text Compression Benchmark，数据许可/署名需遵守；离线 Cycle2 先验的训练数据是否只含允许的外部语料、是否与评测集重叠、训练算力/成本与“压缩时间不含离线训练”的公平性需读博客/论文/代码；1 GB Wikipedia 的压缩收益不等于通用文件/图片/视频/二进制压缩效果。
- **⚠️ 结果未独立复现**：1 贡献者、2 open Issue、0 Release、13 文件、最后推送 2026-11-21；本笔记未下载工件、未验证 SHA-256、未跑解码；硬件栈极具体（PyTorch 2.12.0+cu130、NumPy 2.4.6、CUDA 13.0、cuDNN 9.20），不同驱动/版本文档未保证一致；GitHub 描述“We shrink 1 GB...”是营销式措辞，需以 README 的确定性与哈希为准。
- **⚠️ 产物来源/完整性与许可证**：`enwik9-v2.bin`/`weights.bin` 是否实际放在仓库或需 Releases（0 Release）/外部下载不清楚；文件列表有 1 个 `.bin`、1 个 `.voc`、13 项，可能用 Git LFS 或说明在 README/博客；下载时核对 SHA-256；MIT 许可覆盖代码，压缩工件/第三方模型/数据集的许可需确认。
- **⚠️ 长任务与资源泄漏**：7 天级 GPU 任务、checkpoint 续跑、显存/温度/抢占都可能中断；多卡必须恰好 2 张可见 B200，云实例可见卡数不符会失败；本笔记未验证恢复逻辑。
- **⚠️ 未实测**：未 clone、未安装依赖、未编译 C、未下载/解码 enwik9、未复现任何 SHA/排名；所有数字均为 README 自述。

## 什么时候会再看

- 研究 LLM/Transformer 用于无损压缩、enwik9 基准、在线模型更新与先验初始化时。
- 评估神经压缩的压缩率 vs 算力/时间/解码器体积（含权重）综合成本时。
- 需要参考“确定性解码 + 固定运行时版本 + SHA-256 + checkpoint 续跑”的研究工件交付方式时。

## 相关笔记

- [返回 GitHub 项目收藏索引](README.md)

## 参考来源

- [Tufalabs/tufazip（GitHub）](https://github.com/Tufalabs/tufazip)
- [项目 README](https://github.com/Tufalabs/tufazip/blob/master/README.md)
- [Tufa Labs 博客：tufazip](https://tufalabs.ai/research/tufazip)
- [Large Text Compression Benchmark](https://www.mattmahoney.net/dc/text.html)
- [ungh.cc 仓库元数据](https://ungh.cc/repos/Tufalabs/tufazip)

> 核验说明：以上基于 2026-12-29 的 README、pyproject.toml 摘录、文件清单与 ungh / shields 快照；未下载或解码任何工件、未复现哈希/压缩率/排名，算力与时间成本极高。
