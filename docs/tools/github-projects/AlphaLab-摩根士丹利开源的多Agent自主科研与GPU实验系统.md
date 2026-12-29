# AlphaLab：摩根士丹利开源的多 Agent 自主科研与 GPU 实验系统

> 给一个数据集和一句自然语言目标，AlphaLab 就自主探索数据、生成领域适配器、用 Builder/Critic/Tester 对抗循环造评测、再用 Strategist/Workers/Dispatcher 跑几十个 GPU 实验并把经验沉淀进 Playbook，直到收敛或预算耗尽。Apache-2.0、MSML 仓库的 `projects/alpha-lab` 子项目；能力很强，但 README 明确警告它拥有与你 shell 相同的权限，且论文结果靠 4×H100 与每轮 $150–200 API 费用。

- 状态：草稿
- 最近核验：2026-12-29（读 `main` 分支 `projects/alpha-lab/README.md`（13,945 字符，前 269/295 行）、MSML 根 `README.md` 前段与 `MSML/papers` 列表、ungh 仓库元数据与文件清单（全仓 3,267 项）；**未 clone、未安装 Python/PyTorch、未配置 OpenAI/Anthropic Key、未运行 demo 或 GPU 实验、未复现论文数字**）
- 适用范围：论文实验环境需 Python 3.11、PyTorch、4×H100、OpenAI 或 Anthropic API Key；demo 支持仅 CPU（树模型）、单 GPU、多 GPU 合成汇率数据；目标域需有客观、易自动评估的指标
- 备注：用户给出的 URL 定位到 `morganstanley/MSML` 仓库的 `tree/main/projects/alpha-lab` 子目录；本笔记只针对该子项目，仓库其余 `papers/` 与 `projects/` 不展开

## 核心结论

- **它是什么**：`morganstanley/MSML` 下 `projects/alpha-lab` 是 **AlphaLab**，摩根士丹利机器学习研究团队发布的“自主研究 Agent / harness”：给数据集 + 自然语言目标（“优化这些 CUDA kernel”“预测这个时间序列”“20 分钟内训出最好的小语言模型”），无需人类干预，自主探索数据、搭建评测框架、在 GPU 上跑几十个实验，并随实验进化方法论。配套论文 *AlphaLab: Autonomous Multi-Agent Research Across Optimization Domains with Frontier LLMs*。
- **四个阶段（README 自述）**：Phase 0 Adapter Resolution——按数据生成/定制约 11 个文件的领域适配器（各角色提示词、指标定义、实验结构、`domain_knowledge.md`），即“由模型做 prompt engineering”；Phase 1 Data Exploration——单个 Explorer 自主运行 1–2 小时，写代码、画图、搜论文、记笔记，产出报告与 `learnings.md`；Phase 2 Adversarial Evaluation Construction——Builder 写评测框架，**全新无共享上下文的 Critic** 审计数据泄漏/前视偏差/指标错误，Tester 写跑自动测试直到全过；Phase 3 GPU-scale Experimentation——Strategist 提实验、Workers 实现分析、纯 Python Dispatcher 调度 GPU，持久 **Playbook** 积累领域知识，直到连续 20 个实验无改进或预算耗尽；Supervisor 监控健康，错误率高时诊断并热补适配器知识。
- **工具与递归委派**：所有 agent 共用 `shell_exec`（完整 Unix shell，约占全部工具调用 50%）、`web_search`、`spawn_agent`（带独立上下文与全工具访问的子代理，可递归）、`view_image`，另有 `read_file`、`grep_file`、`propose_experiment`、`report_to_user` 与适配器专用工具；工具定义在 `src/alpha_lab/tools.py`。
- **论文结果（作者自述，未复现）**：CUDA kernels 对 `torch.compile` 平均 **4.4×** 加速、最高 **91×**，在 83% 任务上胜出；LLM pretraining 20 分钟/<100M 参数预算下 Opus 达 **0.7578** val BPB（比单次基线低 22% loss）；交通预测 24h 道路占用（862 传感器）RMSE **0.0214**（Opus，比季节基线好 25%）；每轮 campaign **$150–200** LLM API、**12–48 小时**、**4×H100**；GPT-5.2 与 Claude Opus 4.6 在三域均发现定性不同解，无一方全面占优。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库/子目录 | [morganstanley/MSML · projects/alpha-lab](https://github.com/morganstanley/MSML/tree/main/projects/alpha-lab) |
| GitHub 描述（全仓） | Repo for Morgan Stanley Machine Learning Research group's publications |
| 子项目 README | “AlphaLab — Autonomous research agent.”；随论文发布；`README.md` 13,945 字符（子目录），另有 `DETAILS.md` |
| 许可 | 全仓 **Apache-2.0**（根 `LICENSE`、shields `Apache-2.0`、README Licensing 章节）；子目录代码随仓；模型/数据集/第三方库有各自许可 |
| 主语言 | 全仓 `.py` 1,348、`.yaml` 699、`.md` 190、`.pkl` 150、`.pdf` 114、`.sh` 95、`.csv` 80；shields 顶层语言 53.2%；AlphaLab 为 Python + 前端、PyTorch、LLM API |
| 全仓统计（ungh） | **291 Star / 58 Fork / 14 关注**；shields：**354 Star / 69 Fork / 1 open Issue / 12 contributors** |
| 创建 / 更新 / 推送 | 全仓 **2021-11-09T20:15:36Z / 2026-12-13T21:19:02Z / 2026-10-15T19:37:42Z**；main |
| Release / 文件 | 全仓 **0 Release**；**3,267 项文件（ungh 下界）**：`papers/` 3,064、`projects/` 199、根 4；AlphaLab 位于 `projects/` 下（本笔记未单独统计子目录文件数） |
| 根文档 | 全仓 `README.md` 8,194 字符；列 2026 年论文（Online Tokenization、AHA、AriadneMem、Context Pruning for Coding Agents、LLaDA-MedV、OTPrune、Prompt-OT 等）；项目入口 `projects/alpha-lab`；`LICENSE` |
| 子项目文档/入口 | `projects/alpha-lab/README.md`（Phase 0–3、安全警告、Quick Start、复现论文结果、运行自己的实验、硬件配置、仪表盘）；`DETAILS.md`、`src/alpha_lab/tools.py`、`requirements.txt`、`.env.example`、`data/`、`frontend/`、`run.py`、`serve.py` |

## 功能与形态

**（一）领域无关的自定义适配器。** 领域行为不硬编码在主流程，而由模型根据实际数据与网页检索生成/修改约 11 文件适配器（提示词、指标、实验结构、领域知识）；同一管线用于 CUDA kernel 优化、LLM 预训练、时间序列预测等只要有客观可评指标的任务；支持不同模型供应商（README 实验用 GPT-5.2 与 Claude Opus 4.6；配置可改 provider/model/reasoning_effort）。

**（二）对抗式评测构建。** Critic 无共享上下文、独立审计数据泄漏/前视偏差/指标错误，Tester 自动测试直到通过；这正对自动科研最大问题“指标错了后面全错”；但 Critic 仍是 LLM，能否发现所有泄漏/统计缺陷需看论文与独立复现。

**（三）并行实验 + 持久 Playbook。** Strategist/Workers 在 Dispatcher（纯 Python，无 LLM）调度下并行占 GPU；每次实验结论写入 Playbook 作为在线 prompt 优化/领域经验，后续 agent 复用；Supervisor 监控错误率并热修适配器；`spawn_agent` 支持递归子代理隔离上下文。

**（四）运行形态与演示。** README 提供 CPU-only 合成汇率 demo（树模型 XGBoost/LightGBM/Random Forest，无需 GPU）、单 GPU、多 GPU（4×并行）三套配置；都跑完整 Phase 0–3（5 分钟适配器、30–90 分钟探索、20–60 分钟评测、1–3 小时实验，视硬件）；`serve.py` 启 Web Dashboard（被动实时事件查看器，可在运行前/中/后启动，默认端口 8000）；论文复现用四个数据集：合成汇率、Traffic、LLM Speedrun（val BPB）、CUDA KernelBench（GFLOPS），需 `huggingface_hub` 下载。README 说代码库很大程度由 AI 编码 Agent 构建，可能需要按环境微调，可用 Claude Code 等帮写配置。

## 使用前需要注意

- **⚠️ README 自带安全警告：它与你的 shell 同权限**：AlphaLab 让 LLM 循环自主运行；你能 `rm`/覆写的文件它也能，能写跑任意脚本、装包、改环境、发网络请求；作者称“不恶意但自主，会犯错”。必须在隔离工作区/容器/专用机器运行、备份数据、最小权限、不要用高权限账号或暴露生产凭据；本笔记不提供运行步骤。
- **⚠️ 提示注入与数据外泄风险**：Agent 有 `web_search`、完整 shell 与网络，读入的数据/网页/论文/代码、先前 Playbook 或实验输出都可能含提示注入，诱导它执行命令、外传数据或错误修改评测；阶段 0/1 依赖网页检索；需网络出口控制、只读数据、凭据隔离、审计命令与产物。
- **⚠️ 费用与硬件门槛**：论文每轮 campaign $150–200 LLM API、12–48 小时、4×H100；demo 虽可 CPU/单 GPU，但完整实验仍有 API 与 GPU 时间成本；多代理递归 spawn 可能放大 token；预算上限、max_experiments/time_limit 需设好，避免失控账单。
- **⚠️ 评测/结果未独立复现**：4.4×/91× CUDA、0.7578 BPB、0.0214 RMSE、比基线好 22%/25% 均来自论文/README；GPU kernel 正确性、基准公平性、数据泄漏、20 分钟预算统计口径需读论文；交通数据/LLM 预训练/汇率合成数据与真实业务分布不同，不能把 demo/论文数字当生产收益。
- **⚠️ 自动生成评测与“自进化”风险**：Critic 仍可能漏掉前视偏差、多重比较、过拟合验证集、隐藏测试污染；Playbook 是自我积累的知识，错误结论会自我强化；Supervisor 热改适配器可能引入新错误；需要人工审核最终模型/代码/报告。
- **⚠️ 子项目/全仓版本与维护**：MSML 全仓 2021 年创建，最后推送 2026-10-15，12 位贡献者、0 Release、全仓仅 291–354★；AlphaLab 是论文配套代码，不是成熟商业产品；README 说代码主要 AI 构建、可能需调试；论文中的 2026 模型名/数字已按仓库快照记录，未独立核验；仓库根 Apache-2.0 不自动覆盖下载的数据集/模型/第三方依赖许可。
- **⚠️ 未实测**：未 clone/安装/配置 Key/跑 demo、未看 `DETAILS.md` 全文/论文全文/全部源码、未验证任何基准或隔离能力；以上仅据 README 前 269 行、仓库元数据与文件清单。

## 什么时候会再看

- 研究“自主科研 Agent / AI Scientist”如何做数据探索、自动生成评测、对抗审计、并行 GPU 实验和经验沉淀时。
- 需要给有客观指标的研究任务（kernel 优化、时序预测、小模型预训练）设计端到端 LLM harness 时。
- 评估自治 Agent 的 shell 权限、提示注入、成本预算与评测可信性时。

## 相关笔记

- [返回 GitHub 项目收藏索引](README.md)
- [GenericAgent：约 3 千行种子代码的自进化全能 Agent 框架](GenericAgent-约3千行种子代码的自进化全能Agent框架.md)
- [research-workbench：本地离线的 AI 论文写作工作台](research-workbench-本地离线的AI论文写作工作台.md)

## 参考来源

- [morganstanley/MSML · projects/alpha-lab（GitHub 目录）](https://github.com/morganstanley/MSML/tree/main/projects/alpha-lab)
- [AlphaLab README](https://github.com/morganstanley/MSML/blob/main/projects/alpha-lab/README.md)
- [MSML 仓库 README](https://github.com/morganstanley/MSML/blob/main/README.md)
- [ungh.cc 仓库元数据](https://ungh.cc/repos/morganstanley/MSML)

> 核验说明：以上基于 2026-12-29 读取的 AlphaLab README 前 269 行、MSML 根 README 前段、ungh 文件清单（全仓）与 shields 快照；未安装运行或复现论文，性能/成本/安全隔离声明均未独立验证。
