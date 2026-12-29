# Looped-Weight-Space-image-vid-repro：把 Looped WSP 的迷宫推理做成 4 秒逐循环动画

> 这不是 Looped WSP 的官方训练/权重仓库，而是一份**很窄、很新的复现**：只复现论文 Figure 2 里“手写 transformer 在 30×30 迷宫上逐圈传播、找到最短路”的 hero 动画。它提供 C++17 推理引擎、权重与生成脚本，**不包含、也不重放 LLM 那 39 分钟写权重过程**；而且仓库自有代码没有单独 LICENSE，复用时必须把上游 MIT 资产与作者自有代码分开看。

- 状态：草稿
- 最近核验：2026-12-29（读 `main` 分支 `README.md`（128 行 / 6,488 字节）、ungh 文件清单（13 项）、Release 与 ungh / shields 元数据；**未 clone、未安装 C++ 编译器或 ffmpeg、未编译、未运行、未看视频**）
- 适用范围：C++17 编译器 + `ffmpeg`（`make` 编译并重新生成权重头文件，`make video` 生成动画）；无需 Python（仅重写 header 时用 `python write_weights.py --header`）

## 核心结论

- **它是什么**：`Legendarylibr/Looped-Weight-Space-image-vid-repro` 的 GitHub 描述与 README 自述为复现 **Looped Weight-Space Programming（arXiv:2612.41432，Elsayed 等，MBZUAI）Figure 2 hero animation**：在 30×30 迷宫里，一个 19,936 个 dense 权重（922 个 stored nonzeros）的手写 transformer 通过单 block 反复循环，把从 G 到 S 的最短路“扫”出来并着色。README 自豪地说 “reproduced end to end”。
- **仓库里实际有什么**：`src/main.cpp`（C++ 推理引擎）、`src/weights.h`（由 Python 生成）、`weights/maze.json`、`weights/maze.npz`、`write_weights.py`、`maze.txt`（seed-3 30×30、README 称 104 步最短路）、`maze_solved.png`、`maze_wave.mp4`、`Makefile`，以及 `writing/` 下两份上游 brief 文本；共 **13 个文件**。
- **机制**：README 称 C++ 引擎是论文 `run.py` 的 maze 子集的 **C++ port**，保持相同 sparse matmul 顺序、softmax 与 per-loop readout capture；`write_weights.py` 从解密出的公式重建权重（coordinate embeddings、四个 attention heads 读四邻域、86-wide ReLU counter MLP、flag readout 等），可验证写出张量与已提交 `weights/maze.npz` **bit-identical**，并可用 `--header` 重新生成 `src/weights.h`。
- **自述结果（未复现）**：初始蓝 wave 以每 loop 一格从 G 扩散；到 S 后橙色路径从 S 到 G，同样每 loop 一格；本 demo 说 **208 个 loop 解出 104-step maze**；输出 `maze_wave.mp4` 为 1280×720、24fps、约 4.3 秒、104 帧 h264。README 还称与参考实现 port parity 机器校验一致（104 个 states、final grids 0 differing cells、路径有效且最短）——这些都未由本笔记运行确认。
- **边界非常重要**：作者明确说 **只复现 inference——运行 Claude 写出的既有权重；不复现 writing——39 分钟 Claude Code 会话未公开**；也只复现 maze hero 一项，不复现其他 8 项任务、trained baselines 或其他 maze 规模。动画着色方案也说明了差异：按每个 output cell 何时翻成 `o` 的真实 readout 时间着色，而非论文 Figure 2 的 hidden-state 着色（可见 readout 的 wave，与论文同 observable wave）。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [Legendarylibr/Looped-Weight-Space-image-vid-repro](https://github.com/Legendarylibr/Looped-Weight-Space-image-vid-repro) |
| GitHub 描述 | “Reproduction of Looped Weight-Space Programming (arXiv:2612.41432): real per-loop state animation of the written maze transformer + the analytic weight writing (bit-verified)” |
| 许可 | **根目录无 LICENSE**；ungh / shields 报 **license not specified**。README 称随仓库的 weights 与 writing briefs 来自上游、为 MIT；但作者自写 C++ 引擎与脚本的许可未声明（不要把它当 MIT 代码仓库） |
| 主语言 | shields 顶层语言 75.0%（C++ + Python 混合；文件少） |
| 统计（ungh） | **0 Star / 0 Fork / 0 关注**；shields **0 Star / 0 Fork / 0 open Issue / 1 contributor** |
| 创建 / 更新 / 推送 | **2026-12-26T14:14:09Z / 2026-12-26T14:42:50Z / 2026-12-28T00:41:13Z** |
| 默认分支 / Release | `main`；**1 Release**：`v1.0.0`（2026-12-28T00:41:13Z，标签说明 “Looped Weight-Space maze demo (C++ engine)”，正文 “First release: the paper's Figure-2 hero animation, reproduced end to end.”）；**0 个资产** |
| 文件清单 | **13 项**（ungh）：`README.md`、`.gitignore`、`Makefile`、`maze.txt`、`maze_solved.png`、`maze_wave.mp4`、`src/main.cpp`、`src/weights.h`、`weights/maze.json`、`weights/maze.npz`、`write_weights.py`、`writing/01_maze_hard_network_brief.txt`、`writing/14_blind_reading_prompts.txt` |

## 结构与运行逻辑

**（一）权重与盲读。** 19,936 个 dense 权重、922 个 stored nonzeros 与论文里该 maze 模型的规模一致；`write_weights.py` 保存了从 shipped `npz` 反推/重建的公式（README 说属于论文 Section 6 的 “blind reading” 过程），运行后可 bit-for-bit 重建同样的张量。但 README 明确：**LLM 当时得出这些公式的 39 分钟会话 transcript 没公开**，所以本仓库不能重放“写权重”的推理过程。

**（二）C++ 引擎。** `src/main.cpp` 是单文件实现；`Makefile` 编译并生成 `src/weights.h`，支持传入任意 ≤128 的迷宫；`maze.txt` 固定为 seed-3 的 30×30 硬迷宫（最短路径 104 步）；`make video` 调 ffmpeg 输出视频与最终图。**本笔记未读 `main.cpp` 全文、未编译，无法确认任何实现正确性或是否与论文参考实现等价。**

**（三）和上游官方仓库的关系。** 这是第三方复现，不是 `mbzuai-oryx/LoopedWSP` 官方仓库；官方仓库有十种任务的权重和 `run.py`，本仓库只摘出 maze 一项并换成 C++ 引擎。若要检查其他任务或原始 Python 实现，应去官方仓库；若想读 LLM 写权重时使用的 prompt，本仓库只带两份 brief，官方仓库有 23 个 prompts 文件。

## 使用前需要注意

- **⚠️ 只复现了推理动画，不是完整复现**：不包含 writing 会话，不复现其他任务/基线/其他尺寸；README 引用的 “100% Maze-Hard、Sudoku、Hanoi、GraphWalks” 等属于上游论文自述，本仓库没有跑。
- **⚠️ 许可不完整**：根目录没有 LICENSE；README 仅称 vendored weights 与 writing briefs 来自上游 MIT；作者自写的 C++ 引擎、Makefile、脚本未单列许可。复用时需分别取得上游许可并联系作者确认自有代码许可。
- **⚠️ 极新、单贡献者、0 Star**：2026-12-26 创建、2026-12-28 才推送 v1.0.0，Release **无二进制资产**；13 个文件中还有生成产物/视频，未做独立代码审计。
- **⚠️ 细节漂移风险**：README 自称 19,936 dense / 922 nonzeros、104 frames、208 loops；这些是作者说明，未运行；视频帧数/最短路径步数若被改写或换 maze 会变。
- **⚠️ 未运行**：未 clone、未编译 C++、未装 ffmpeg、未执行 Python、未看视频、未核对端口/路径 parity。

## 什么时候会再看

- 想只看 “Looped WSP 的迷宫到底怎么在每一步循环中扩散” 的直观展示或做教学动画时。
- 想对照“官方 Python 权重 + 多任务”与“第三方单任务 C++ port”的工程量/许可差异时。
- 想研究“已公开权重 + 重建公式”的复现能做到什么、又不能替代原 LLM 写权重过程时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)
- **上游官方仓库**：[LoopedWSP：MBZUAI-ORYX 的循环权重空间编程官方仓库](LoopedWSP-MBZUAI的循环权重空间编程官方仓库.md)——有 19,936 权重的十个 transformer、`run.py`、23 个 prompts；本篇只摘出 maze 动画。
- **同研究线/方法背景**：[Weight-Space-Programming：effl-lab 官方代码与文本权重模型](Weight-Space-Programming-effl-lab官方代码与文本权重模型.md)；[权重空间编程不需要 Transformer](../../papers/权重空间编程不需要Transformer-LLM手写权重时选了稀疏表而非注意力.md)
- **工具化与目录**：[weight-space-programming（NormalTechGuy）：Agent 技能与 MCP 工具包](weight-space-programming-NormalTechGuy的Agent技能与MCP工具包.md)；[Awesome-Weight-Space-Programming：350+ 篇 WSP 文献目录](Awesome-Weight-Space-Programming-350篇WSP文献目录与证据矩阵.md)
- **上游论文全文笔记（2612.41432）**：[Looped Weight-Space Programming：LLM 手写单 block 循环 Transformer 执行长算法推理](../../papers/Looped权重空间编程-LLM手写单block循环Transformer执行长算法推理.md)——官方仓库与权重来自该论文；第三方复现只覆盖迷宫推理动画，不覆盖写权重过程。

## 参考来源

- 仓库主页：https://github.com/Legendarylibr/Looped-Weight-Space-image-vid-repro
- README、文件清单（13 项）、Release `v1.0.0` 与 ungh / shields 元数据，2026-12-29
- 上游：Looped Weight-Space Programming（arXiv:2612.41432）；[mbzuai-oryx/LoopedWSP](https://github.com/mbzuai-oryx/LoopedWSP)

以上信息核验于 2026-12-29：**未 clone、未编译、未运行、未查看视频、未验证任何 parity 或权重细节**；文中所有 loop 数、帧率、逐位一致声明均为 README 自述。
