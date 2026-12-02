# ComfyUI：节点式扩散模型 GUI 与推理后端

> ComfyUI 是一款**基于节点图（graph/nodes）的扩散模型工具**：既是可视化的本地生图/生视频界面，也是可被 API 调用的推理后端；本仓库是它的**主仓库（core）**，周边还有桌面端、前端、管理器与云服务等独立项目。

- 状态：草稿
- 最近核验：2026-11-27（阅读 `master` 分支 `README.md`（约 10,506 字符）、文件清单（1,366 项，ungh 下界）、`LICENSE` / `CONTRIBUTING.md` / `QUANTIZATION.md` 等文件名，以及 ungh.cc / shields.io 元数据；许可标识取自 shields.io，未逐字核读 `LICENSE` 正文）。**未安装 PyTorch、未运行 `main.py`、未复现任何工作流。**
- 适用范围：想在**本地消费级显卡**上跑图像/视频/音频/3D 扩散模型的创作者与开发者，以及要把生成流程接入生产管线的工程团队。

## 核心结论

**项目自述（事实）**：

- **形态是"节点图 GUI + API + 后端"三合一**：README 自称"diffusion model GUI, api and backend with a graph/nodes interface"，并称是"世界上最快的本地推理引擎"。
- **主打本地消费级硬件**：README 称借助"异步权重流（asynchronous weight streaming）"，可在低至 **4GB 显存 + 8GB 内存**上较快速地跑起最大的开源模型。
- **原生支持大量开源模型**：README 列了图像生成、图像编辑、视频、音视频、音频、3D 与视觉、文本生成等成批模型名（如 Stable Diffusion 1.5/SDXL/SD3.5、Flux、Qwen Image、Wan、LTX-Video、Hunyuan 系列、SAM、Depth Anything 等）。
- **可通过"Partner / API 节点"调用闭源模型**：README 提到借 partner nodes 访问 Nano Banana、Seedance、Hunyuan3D 等闭源模型。
- **多平台多分发**：Windows / Linux / macOS；桌面应用、便携版、云版、`comfy-cli`，或手动 `git clone` + `pip install -r requirements.txt` + `python main.py`。

**我的判断（未经实测）**：

- "最快""4GB 显存跑最大模型"等均为**项目自述**，**未复现**，也未做横向基准对比，实际速度高度依赖具体 GPU/模型/量化方式。
- 从文件清单看，**这是一个规模很大的 Python 工程**：`comfy/`（模型实现与采样）、`comfy_extras/`（大量 `nodes_*.py`）、`comfy_api_nodes/`（各厂商 API 节点）、`comfy_execution/`、`comfy_api/`、`app/`（含 assets 数据库、模型管理、节点管理等）、`api_server/`，还有 `alembic_db/`（数据库迁移）——**说明它已不只是"一个脚本"**，而是一个带数据库与后台服务的应用，**具体复杂度未验证**。
- `blueprints/` 下是一批**预置工作流 JSON 模板**（文本到图像、图像编辑、视频、音频等），与 README"可保存/加载工作流 JSON"的说法一致；**未逐一打开核对**。
- 根目录存在 `custom_nodes/` 示例与 `models/` 占位目录、`extra_model_paths.yaml.example`，印证其**节点/模型可扩展、可外挂目录**的设计。
- README 的 API 描述（"graph/nodes interface..."）与其 H3 标语（"The most powerful and modular AI engine for content creation."）用词不同，属**同一项目的不同表述**，非矛盾。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [Comfy-Org/ComfyUI](https://github.com/Comfy-Org/ComfyUI)（规范名与输入一致） |
| 描述（API） | The most powerful and modular diffusion model GUI, api and backend with a graph/nodes interface. The fastest local inference engine in the world. |
| 许可证 | GPL-3.0 |
| 关注度 | **148,708 Star / 17,722 Fork / 854 关注**（ungh，2026-11-27） |
| 开放 Issue / 贡献者 | 4.5k / 355 |
| 创建 / 最近推送 | 2023-01-17 / 2026-11-26 |
| 默认分支 / Release / 文件数 | master / 30 条（达 ungh 上限，视为"至少 30"），最新 `v0.46.0`（2026-11-18） / 1,366（下界） |
| 语言占比 | 99.7%（shields 仅给百分比，未核实语言名） |
| 形态 / 分发 | 本仓库为 Python core/后端；周边含 [Comfy Desktop](https://www.comfy.org/download)、前端仓库 ComfyUI_frontend、ComfyUI-Manager、[Comfy Cloud](https://www.comfy.org/cloud)、Comfy CLI 等独立项目 |

## 功能与形态

README 把 ComfyUI 讲成三件事：**节点图界面 + 高效本地推理 + 可嵌入生产的后端**。界面侧强调"无代码搭建可复用的图像/视频/音频/3D/文本工作流"，并给出子图（subgraphs）、工作流模板、**App Mode**（把复杂工作流收成简单 UI）；后端侧强调本地 API 与（在 Products 表里提到的）Developer Platform。

推理侧的核心主张是"面向本地消费级硬件做了极致优化"：异步队列、**局部图重执行（partial graph re-execution）**、智能显存/内存管理、模型卸载（offloading）、量化模型支持；并明确可用 `--offline` 完全离线、或用 `--disable-partner-nodes` 只关掉 API 节点。功能列表还包括：加载 checkpoint 或分离的 diffusion model / VAE / 文本编码器 / LoRA / ControlNet / adapter / 放大器；内置 inpainting/outpainting、蒙版与合成、模型合并、放大、帧插值、分割、深度估计等工具；支持 16bit PNG、32bit EXR、10bit AVIF 等高位深与 HDR。

安装侧，README 明确"**推荐用 Comfy Desktop**"，其他路径有 Windows 便携版、Comfy Cloud、`comfy-cli`（`pip install comfy-cli && comfy install`）与手动安装（`git clone` + `pip install -r requirements.txt` + `python main.py`）；并给出 Python 3.13/3.14 与 torch 2.7+、NVIDIA 需 cu130 以上的提示。README 还给了排障要点（关掉 GGUF 节点、用 `--disable-all-custom-nodes`、去掉各种"提速"命令行参数）与一长串参考链接（文档、快捷键、启动参数、changelog、节点参考、自定义节点开发等）。

文件清单进一步显示：节点能力主要由 `comfy_extras/nodes_*.py` 提供（可见 nodes_wan、nodes_video、nodes_sd3、nodes_controlnet、nodes_minimax_h3、nodes_sam3、nodes_mesh_io 等大量文件），闭源/云模型接入集中在 `comfy_api_nodes/`（可见 openai、gemini、bfl、kling、luma、runway、pika、minimax、qwen、ideogram、veo 等厂商文件）。README 明确指出**自定义节点经 ComfyUI-Manager 安装与更新**，前端是**独立仓库 ComfyUI_frontend**——本笔记区分"主仓库"与这些周边项目。

## 使用前需要注意

- **⚠️ 主仓库 ≠ 全部**：README 出现的 Comfy Desktop、ComfyUI-Manager、前端（ComfyUI_frontend）、Comfy Cloud、Comfy CLI、Developer Platform 都在**其他仓库或产品**里，本仓库是 Python core/后端；别把周边项目的功能记到主仓库头上。
- **⚠️ 开放 Issue 量级大（约 4.5k）**：对这类高速迭代、插件生态庞大的项目而言不算意外，但也意味着**问题单不一定被及时处理**；此处为 shields 汇总值，未逐条查看。
- **⚠️ "最快/4GB 显存跑大模型"是自述**：**未复现**，实际可用性与速度依你的 GPU、驱动、CUDA/torch 版本和量化方式而定。
- **⚠️ 环境门槛偏硬**：README 要求可用的 PyTorch，NVIDIA 20 系及以上需 cu130+、torch 2.7 起步，Python 3.13 支持好、3.14 可用但**部分自定义节点可能有问题**；**未安装验证**。
- **⚠️ 许可为 GPL-3.0**：若要把 ComfyUI 或其代码嵌入你的产品，需评估 GPL 的传染性影响（**未逐字核读 `LICENSE`，也未做法律判断**）。
- **⚠️ 闭源模型节点多半依赖外部 API 与账号**：`comfy_api_nodes/` 面向各厂商服务，使用可能涉及付费与各家条款；`--offline` 只保证"核心不主动下载、内置功能离线"，**不代表所有节点都离线可用**。
- **⚠️ README 的模型清单很长且含较新/预览性命名**：**未核实**其中每个模型的可用状态与许可证。
- **⚠️ 我只读了 README 与文件清单，未安装、未运行、未打开任何工作流 JSON、未做基准测试。**

## 什么时候会再看

- 需要在**本地用节点图搭生图/生视频/生音频流程**、并希望复用别人的工作流时：从 `blueprints/` 的预置 JSON 或 workflows 库入手。
- 需要把生成流程**接进应用/生产管线**时：看 README 的 API 与 Developer Platform，而不是只当桌面工具用。
- 需要**确认某个模型/节点是否内置**时：查 `comfy_extras/nodes_*.py` 与文档站的节点参考，别只信 README 的长清单。
- 遇到性能/报错问题时：先按 README 的 Troubleshooting 四条走（torch/cu 版本、清掉 GGUF 节点、`--disable-all-custom-nodes`、去掉各种"提速"参数）。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同一件事的两种界面**：[stable-diffusion-webui：Stable Diffusion 的网页界面](stable-diffusion-webui-Stable-Diffusion的网页界面.md)——SD WebUI 偏表单式网页界面，ComfyUI 偏节点图式工作流；两者都做本地扩散模型推理，交互范式不同。
- **本仓库的一个扩展节点套件**：[ComfyUI-MiniMaxH3：Easy-MiniMaxH3 视频节点套件](ComfyUI-MiniMaxH3-Easy-MiniMaxH3视频节点套件.md)——主仓库 `comfy_extras/nodes_minimax_h3.py` 之类能力可与之对照，属"主仓库 vs 周边套件"的关系。
- **在低显存上跑绘图的另一路线**：[qwen-image-local：在 8GB 显卡上本地跑 Qwen-Image 的桌面工具](qwen-image-local-在8GB显卡上本地跑Qwen-Image的桌面工具.md)——它把特定模型封装成桌面工具，ComfyUI 则提供通用节点图；可比较"专用小工具"与"通用引擎"的取舍。
- **把 ComfyUI 当成画布上的一个渠道的上层工作台**：[infinite-canvas：集画布 / 导演台与生图 / 视频的开源 AI 创作工作台](infinite-canvas-集画布导演台与生图视频的开源AI创作工作台.md)——它 README 自述**新增 RunningHub 与 ComfyUI 工作流渠道、并做了 ComfyUI Bridge（设备注册 / 工作流发现 / 任务恢复 / 本机预览）**，把 ComfyUI 工作流接进自己的画布节点。可对照"**面向画布的工作台**"与"**被它调用的节点图引擎 / 推理后端**"的上下游关系（两者都以"节点 + 连线"组织，但一个是创作界面、一个是推理内核）。
- **相关对照**：[dsh-imagegen：DSH Web GUI 的 AI 生图插件](dsh-imagegen-DSH-Web-GUI的AI生图插件.md)——记住三点：它是 **DeepSeek Harness（DSH）Web GUI** 里的一枚**生图插件**（文生图 / 图生图 / 无限画布 / 电商套图 / 提示词反推 / 画廊）。

## 参考来源

- GitHub 仓库：<https://github.com/Comfy-Org/ComfyUI>
- 原文：`README.md`（约 10,506 字符）、文件清单 1,366 项（ungh 下界）、`comfy_extras/` 与 `comfy_api_nodes/` 文件名，2026-11-27 核验
- 元数据来源：ungh.cc 与 shields.io，2026-11-27 核验

以上信息核验于 2026-11-27：Star / 版本可能变化。未安装 PyTorch/CUDA、未运行 `main.py`、未复现任何工作流或基准；模型清单、性能自述与周边项目状态均未核实。
