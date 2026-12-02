# AirLLM：单张 4GB 显卡跑大模型的推理与训练库

> 记录一个 Python 库（`lyogavin/airllm`）：核心是把大模型**按层分片存到磁盘、推理时每次只把一层放进显存**，因此所需显存取决于**单层大小而非模型总大小**——README 自述 70B 能在单张 4GB 卡上跑、671B（DeepSeek-V3）约 12GB、2.8T（Kimi K3）约 3.72GB。三条先记住：**代价是"用磁盘 IO 和时间换显存"——每生成一个 token 都要把全部层从磁盘流一遍，所以很慢，本质不是提速而是降门槛**；**推理前要把原模型分解并按层落盘，非常吃磁盘（FAQ 里最常见的报错就是磁盘不足）**；**显存 / 速度数字全部为 README 自述，本笔记未安装、未运行、未复现任何一项**。

- 状态：草稿
- 最近核验：2026-11-27（阅读 `main` 分支 `README.md`（21,380 字符）、文件清单（108 项）与 ungh / shields 元数据；**未 `pip install`、未加载任何模型、未运行推理或训练、未复现任何显存 / 速度数字**）
- 适用范围：显存很小的机器上想**跑（或微调）远超显存容量的开源大模型**的研究 / 尝鲜用户；能接受"极慢 + 大磁盘占用"这一前提

## 核心结论

**项目自述（事实）**：

- 定位是"**用单张 4GB 显卡做 2.8T 级大模型推理**"，README 明确称其特点是**不做量化、不做蒸馏、不做剪枝**即可降低推理显存占用。
- 机制：**推理时始终只在 GPU 上保留一层**，显存需求取决于**模型单层大小而非总大小**；原始模型会先被"分解并按层保存"到 Hugging Face 缓存目录。
- 入口统一：`from airllm import AutoModel`，把 Hugging Face 仓库 ID（或本地路径）传给 `AutoModel.from_pretrained(...)` 即可，多数主流模型家族开箱即用。
- 另提供**模型压缩（`compression='4bit' / '8bit'`，块状量化）**，自述可把推理速度提升最多 **3 倍**、"精度损失几乎可忽略"（README 给出论文链接）。
- 还支持**在小显存上训练 / 微调**：冻结的基座权重按解码层流式读盘，只把适配器（LoRA）常驻显存；自述 **125B 模型可低于 6GB 训练**、27B 在 seq 512 下约 2GB。
- 自述支持的模型家族很广：Llama（2/3/3.1/3.3/4）、Qwen（1/2/2.5/3/3.5/3.8，含 MoE / Flash-Next / FP8 / VL）、DeepSeek（V2/V3/R1）、Mistral & Mixtral、Phi、Gemma、ChatGLM、Baichuan、InternLM、Yi、Kimi K3 等。
- README 自述的显存示例（**均为作者自述、在不同显卡上端到端量测**）：8B 约 1–2GB、30–47B MoE 约 1–3GB、27B dense VL 3.33GB、约 180B（MoE+PLE）5.95GB、235B MoE 约 3GB、70B 约 4GB、405B 约 8GB、671B 约 12GB。
- 另有版本沿革：v2.0（2023-12-01）加压缩提速 3×、v2.10（2024-08）支持 CPU 推理、v2.8（2023-12）支持 macOS 跑 70B、v3.0（2026-06）加 FP8 支持。

**我的判断（未经实测）**：

- 它解决的是"**能不能跑**"，不是"**跑得快**"。每生成一个 token 都要把全部层从磁盘重新流一遍，速度受限于磁盘带宽；README 自己也说回复可能很慢、因此推荐用 `TextStreamer` 流式输出。**把它当"把大模型塞进小显存"的降门槛手段是合理的，当性能方案则不合适**（未经实测）。
- **磁盘是隐藏的硬门槛**：推理前要把模型分解并按层落盘，FAQ 第一条报错（`MetadataIncompleteBuffer`）最常见原因就是**磁盘不足**；`delete_original=True` 只能省一半。也就是说它把"显存不够"换成了"磁盘要大 + 时间要长"（未经实测）。
- 关注度与维护都不错：**43,463 Star / 4,501 Fork**（ungh）、**20 位贡献者**、`pushed` 就在核验当天（2026-11-26）、2023-06 创建至今持续更新，相对成熟；但 **112 个开放 Issue** 也说明问题积压不少（未经实测）。
- 依赖链敏感：部分新模型要特定 `transformers` 版本甚至从 git 源码安装（README 提到 Flash-Next 需带 `qwen4_exp` 的 `transformers` 构建），**复现门槛不低**（未经实测）。
- README 顶部含第三方推广链接与赞助入口，并专门发警告"**AirLLM 没有官方代币 / 加密货币**，任何同名代币（如某些链上的 $AIRLLM）均为第三方冒充"——**引用时注意官方分发渠道只有 PyPI 与仓库本身**（未经实测）。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [lyogavin/airllm](https://github.com/lyogavin/airllm)（规范名与输入一致） |
| 描述（API） | "AirLLM 2.8T LLM inference with single 4GB GPU" |
| 许可证 | **Apache-2.0**（shields 报 Apache-2.0；README 徽章指向的许可徽章文案亦为 Apache-2.0） |
| 主语言 | shields `languages/top` 报 **93.9%**（**未核实具体语言名**；从文件看应为 Python） |
| 关注度 | **43,463 Star / 4,501 Fork / 339 关注**（ungh，2026-11-27）；shields 的 `stars` 徽章返回 `inaccessible`（未取到），shields `forks` 报 4.5k |
| 开放 Issue / 贡献者 | **112 开放 Issue / 20 贡献者**（shields） |
| 创建 / 最近推送 | **2023-06-12 创建**；`pushedAt` **2026-11-26**、`updatedAt` 2026-11-26（shields `last-commit` 报 today） |
| 默认分支 / Release / 文件数 | `main`；**0 GitHub Release**（ungh `/releases` 返回空数组；tags 未取 → **未核实**）；**108 个文件** |
| 分发方式 | 通过 PyPI 分发（`pip install airllm`）；仓库含 `.github/workflows/release.yml` |
| 硬件前提 | 自述可在单张 4GB–12GB 级显卡上跑 70B–671B；macOS 仅 Apple silicon、仅 Llama 风格模型 |
| 相关资源 | 论文（块状量化）：arXiv 2212.09720；示例 notebook（Colab）；作者另有 Anima / RLHF / training 子目录 |

## 功能与形态

README 描述的形态是"**一个 pip 包 + 一行 `AutoModel`**"：

- **推理**：`AutoModel.from_pretrained("<hf-repo-id>")` 加载任意支持模型，用法接近普通 transformers 模型；可选 `compression='4bit' / '8bit'`、`profiling_mode`、`layer_shards_saving_path`、`hf_token`、`prefetching`（预取以重叠读盘与计算，仅 AirLLMLlama2 支持）、`delete_original` 等配置。
- **按模型家族的适配**：`air_llm/airllm/` 下有 `airllm_baichuan.py`、`airllm_chatglm.py`、`airllm_mixtral.py`、`airllm_qwen*.py`、`airllm_kimi_k3.py`、`airllm_qwen4_exp.py` 等分家族实现，加 `auto_model.py` 自动识别。
- **分层落盘与持久化**：`persist/` 下有 `model_persister.py`、`safetensor_model_persister.py`、`mlx_model_persister.py`（Mac 走 MLX）。
- **训练 / 微调**：`airllm_lora.py`、`lora_linear.py`、`lora_data.py` 与 `examples/train_qwen38_lora.py` 等；数据为每行一个 JSON 对象（`text` 或 `prompt`/`completion`、`instruction`/`input`/`output`）。
- **测试与示例**：`tests/` 下有 20 余个测试与 notebook；仓库还含 Anima 相关目录（`anima_100k/`）与 RLHF、training 子目录。

## 使用前需要注意

- **⚠️ 未安装、未运行、未复现任何数字。** 本笔记只读 `README.md`、文件清单与元数据；**未 `pip install`、未加载任何模型、未跑推理或训练**；所有显存 / 速度 / 训练门槛数字**均为 README 自述**，且是在不同显卡上端到端量测的自述，引用时须带此限定。
- **⚠️ 显存省了，磁盘和时间补上。** 推理前要把模型**分解并按层落盘**，非常吃磁盘；FAQ 头号报错（`MetadataIncompleteBuffer`）多因磁盘不足。**它是"降门槛"而非"提速"**——每个 token 都要把全部层从磁盘流一遍。
- **⚠️ 推理很慢。** README 自述回复可能耗时较长、因此推荐用 `TextStreamer` 流式输出；期望"接近本地常驻显存"的速度会失望。
- **⚠️ 平台与模型覆盖有硬边界。** macOS 仅 **Apple silicon**，且仅支持 **Llama 风格**模型（`LlamaForCausalLM` / `MistralForCausalLM`），其他架构会在下载前直接报错；CPU 推理自 v2.10 起支持。
- **⚠️ 依赖链敏感。** 部分新模型需特定 `transformers` 版本甚至从 git 源码安装（README 提到 Flash-Next 需带 `qwen4_exp` 的 `transformers` 构建），复现门槛不低。
- **⚠️ 0 个 GitHub Release。** ungh 显示 Release 为空，实际分发走 **PyPI（`pip install airllm`）**；不要把"无 Release"理解为无版本。
- **⚠️ README 含推广与赞助内容，官方渠道要认准。** README 顶部有第三方推广链接与赞助入口，并警告"**AirLLM 没有官方代币 / 加密货币**，任何同名代币均为第三方冒充"——**官方分发只有 PyPI 与仓库本身**。
- **⚠️ 112 个开放 Issue。** 项目活跃但问题积压不少，使用前建议先检索 Issue。
- **⚠️ 主语言名未核实。** shields 只报 93.9%，未给出语言名。

## 什么时候会再看

- 需要"**在极小显存上跑 / 微调超大模型**"的可行方案，或评估"用磁盘 IO 换显存"这条路线是否可接受时。
- 需要对比"**分层 / 流式推理**"与"**量化压缩**"两种降门槛路线的取舍时（见下"相关笔记"）。
- 想复现某个具体模型的显存 / 速度数字（勿直接引用 README 自述，需自己端到端实测）时。
- 需要确认它的平台边界（macOS 仅 Apple silicon 与 Llama 风格模型）、依赖版本要求或 Issue 积压是否变化时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同属"在普通硬件上把超大模型跑起来"，实现路线不同**：[colibri：在普通硬件上跑分层 MoE 推理的 C 引擎](colibri-在普通硬件上跑分层MoE推理的C引擎.md)——那是用 **C 写的分层 MoE 推理引擎**（面向本地、可暴露 OpenAI 兼容服务）；本篇是 **Python 库**（逐层流式读盘，覆盖几乎所有主流模型家族，且含训练）。可对照"**精简 C 引擎 + 本地服务**"与"**通用 Python 库 + 训练支持**"。
- **同属"在本地把模型跑起来"，层级不同**：[hob：在自己电脑上本地跑开源模型的桌面 AI 助手](hob-在自己电脑上本地跑开源模型的桌面AI助手.md)——那是面向终端用户的**本地模型桌面助手**（自动选模型、免账号）；本篇是它可能用到的**底层推理 / 训练库**。可对照"**开箱即用的应用**"与"**底层库**"两层。
- **同属"用小显卡跑大模型"**：[qwen-image-local：在 8GB 显卡上本地跑 Qwen-Image 的桌面工具](qwen-image-local-在8GB显卡上本地跑Qwen-Image的桌面工具.md)——那是针对**图像生成模型**的小显存桌面工具；本篇面向**文本 LLM 的推理与训练**。可对照两种"小显卡跑大模型"的落地形态。
- **同属"用消费级显卡在本地跑大模型"，瓶颈取向不同**：[2080 Ti 22G 单卡跑 262K 长上下文的 Windows 复现链](2080ti-22G-kvmem-qwen3.8-27B-256K-36.6toks-把长上下文KVMem搬到2080Ti22G单卡的复现链.md)——那是**逐层流式读盘、用磁盘 IO 换显存**，让"显卡装不下整个模型"也能跑；本篇是**把"检索式长上下文（KVMem）"搬到 2018 年的 sm_75 老卡（2080 Ti 22G）**，在显存够、但注意力内存（KV）吃紧时用检索近似压住 KV 增长。可对照"**换显存**"与"**换注意力内存**"两种降门槛路线。
- **相关对照**：[FreeToken：把数据中心级 MoE 推理搬到桌面硬件的边缘服务栈](FreeToken-在桌面上跑数据中心级模型服务的推理栈.md)——一句话记住它的取舍：FreeToken 是一个**边缘原生的 MoE 推理引擎**，把 GPU、CPU、主机内存与互联当成一块"可弹性伸缩的统一推理平台"，宣称能在游戏 PC 上跑 **290B+ 的前沿 MoE 模型*…。

## 参考来源

- GitHub 仓库：<https://github.com/lyogavin/airllm>
- PyPI：<https://pypi.org/project/airllm/>；论文（块状量化）：<https://arxiv.org/abs/2212.09720>
- 原文：`README.md`（21,380 字符，含 Quickstart、压缩 / 配置、macOS、流式输出、支持模型、训练、FAQ 与引用信息）
- 元数据来源：ungh.cc（`repos` / `files`（108 项）/ `releases`（空））与 shields.io 徽章（`forks` / `issues` / `contributors` / `license` / `languages/top` / `last-commit` / `created-at`；`stars` 徽章返回 `inaccessible`），均于 2026-11-27 核验
- 机械致谢（README 列）：代码大量基于 SimJeg 在 Kaggle 竞赛中的工作

以上信息核验于 2026-11-27：Star / 版本可能变化。**未 `pip install`、未加载任何模型、未运行推理或训练、未复现任何显存 / 速度 / 训练门槛数字**；所有性能与门槛数字均为 `README.md` 自述，本笔记**未独立验证**；GitHub Release 数为 0，实际分发走 PyPI；README 含推广与赞助内容及"无官方代币"警告。
