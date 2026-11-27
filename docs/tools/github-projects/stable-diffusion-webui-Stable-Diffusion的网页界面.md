# stable-diffusion-webui：Stable Diffusion 的网页界面

> 它是 Stable Diffusion 生态里最知名的 **Gradio 网页界面**：把文生图 / 图生图、后处理、训练与扩展市场塞进一个本地 Web UI；但**官方 Release 停在 2025-02**、最后提交徽章停在 **2024-07**，而仓库推送时间却是 2026-03——三者口径并不一致。

- 状态：草稿
- 最近核验：2026-11-27（阅读 `master` 分支 `README.md`（约 12,926 字符）、文件清单（315 项，ungh 下界）与 Release 列表（27 条）；元数据取自 ungh.cc 与 shields.io。**未读完 `LICENSE.txt` 正文、未安装、未运行、未复现**）
- 适用范围：想在本地用浏览器玩 Stable Diffusion（文生图 / 图生图 / 局部重绘 / 放大 / 训练 LoRA）的人，且能自己搞定 Python 环境。

## 核心结论

**项目自述（事实）**：

- README 开篇自述：**"A web interface for Stable Diffusion, implemented using Gradio library."**
- 功能面很宽：**txt2img / img2img、Outpainting、Inpainting、Color Sketch、Prompt Matrix、Stable Diffusion Upscale、Attention、Loopback、X/Y/Z plot、Textual Inversion、Extras 后处理**（GFPGAN、CodeFormer、RealESRGAN、ESRGAN、SwinIR/Swin2SR、LDSR）。
- 还有 **Training tab、Hypernetworks、Loras、Checkpoint Merger、Custom scripts、Composable-Diffusion、DeepDanbooru、xformers、API**，并声明支持 **Stable Diffusion 2.0、Alt-Diffusion、Segmind SSD-1B**。
- README 明确：**一键安装脚本仍要求你自己安装 Python 3.10.6 与 git**；文档已**从 README 迁到项目 wiki**。
- README 自述支持 **4GB 显存**（并有 2GB 可用的报告）。

**我的判断（未经实测）**：

- 这是"奠基层"项目：**扩展（Extension）生态极大**，但 README 的功能清单更像"历史上加过的东西"叠加，**当前版本是否全部可用未验证**。
- README 里仍留着 "Now without any bad letters!" 之类调侃，说明其更新叙事是**长期叠加式的**，而非阶段性重写。
- 27 条 Release **未达 ungh 30 条上限，可视为完整**；最新是 **v1.10.1（2025-02-09）**，此后无新 Release——但仓库 `pushed 2026-03-02`，说明仍有推送动作而非发布新版本。
- **未验证**：显存占用、出图速度、扩展兼容性，以及"支持 4GB/2GB 显存"这类自述。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [AUTOMATIC1111/stable-diffusion-webui](https://github.com/AUTOMATIC1111/stable-diffusion-webui)（规范名与输入一致） |
| 描述（API） | Stable Diffusion web UI |
| 许可证 | **AGPL-3.0**（shields 取值） |
| 关注度 | **165,393 Star / 31,027 Fork / 1,245 关注**（ungh，2026-11-27） |
| 开放 Issue / 贡献者 | 约 2.4k 开放 Issue / 429 贡献者（shields） |
| 创建 / 最近推送 | 2022-08-22 创建 / **2026-03-02 推送** |
| 默认分支 / Release / 文件数 | **master** / 27 条（未达上限，视为完整；最新 v1.10.1，2025-02-09；最早 v1.0.0-pre，2023-01-24）/ 文件清单 315 项（ungh 下界） |
| 主语言 / 形态 | 语言占比 87.5%（**未核实语言名**）/ 本地 Web UI（Gradio）+ 命令行启动脚本 |

**关于两个时间口径不一致（务必注意）**：本仓库的"最近推送"是 **2026-03-02**（ungh `pushed`），但 shields.io 的 `last-commit` 徽章报的是 **july 2024**。两者**统计口径不同**——`pushed` 反映仓库层面最近一次推送活动，`last-commit` 徽章通常指向默认分支上"最后一次被认定为提交"的时间（也可能受缓存或分支选择影响）。因此**判断"是否活跃"时不要只取其一**；同时最新 Release 停在 2025-02，三者并不互相印证。

## 功能与形态

- 形态是**一个在本地启动的 Gradio 网页应用**：由 `webui.sh` / `webui.bat`（配 `webui-user.sh` / `webui-user.bat`）调用 `launch.py`、`webui.py` 启动，浏览器访问本机端口使用。
- 文件清单显示核心逻辑在 `modules/`（sd_models、sd_samplers、processing、txt2img、img2img、ui_* 等），内置扩展在 `extensions-builtin/`（**LDSR、Lora、ScuNET、SwinIR、canvas-zoom-and-pan、hypertile、mobile、postprocessing-for-training、prompt-bracket-checker、soft-inpainting**）。
- 另有 `scripts/`（custom_code、xyz_grid、prompt_matrix、img2imgalt、loopback、outpainting 等内置脚本）、`javascript/` 与 `html/`（前端）、`configs/`（v1-inference、sd_xl_inpaint、sd3-inference、alt-diffusion、instruct-pix2pix 等配置）、`test/`（pytest 用例）、`textual_inversion_templates/` 与 `localizations/`（训练模板与本地化）。
- `models/` 下是占位说明文件（checkpoints、VAE、deepbooru 等需用户自备），符合"**界面自带、模型自备**"的形态。

## 使用前需要注意

- **⚠️ README 要求特定 Python 版本**：安装说明写的是 **Python 3.10.6**，并提示"更新的 Python 不支持 torch"——**版本敏感，别用最新 Python 硬装**。
- **⚠️ 时间口径不一致**：`pushed 2026-03-02` 与 shields `last-commit = july 2024` 口径不同，**最新 Release 又停在 2025-02**；判断维护状态需三个信号一起看，勿单取其一。
- **⚠️ 许可证是 AGPL-3.0**（shields 取值）：**商业 / 闭源集成前需评估 AGPL 义务**；README 只有一句 "Now with a license!"，未在正文给出版本，建议在仓库页二次确认。`LICENSE.txt` 正文本篇**未逐字读**。
- **⚠️ 低显存是"有报告"而非保证**：4GB（甚至 2GB）可跑属 README 自述，**实际门槛未验证**。
- **⚠️ 文档不在 README**：README 明确把文档迁到 wiki，**具体用法要去 wiki 看**，README 只有功能罗列与安装入口。
- **⚠️ 依赖 git 与联网**：安装流程要 `git clone` 并下载依赖，**离线环境不便**。
- **⚠️ 开放 Issue 约 2.4k**：Star 极高但问题积压多，遇到疑难不一定有官方响应。
- **⚠️ 本篇未做任何验证**：未安装、未运行、未复现任何功能，所有能力描述均来自 README 自述或元数据。

## 什么时候会再看

- 想在本地跑 SD 出图 / 重绘 / 放大 / 训练 LoRA，且偏好**表单式 Web 界面**时。
- 要对比它与 ComfyUI 在"节点图 vs 表单"上的取舍时。
- 想参考**大型 Python + Gradio 项目的模块组织**（`modules/` + `extensions-builtin/` + `scripts/`）时。
- 需要核实它是否仍在更新（对照 pushed / last-commit / Release 三个信号）时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同为扩散模型 GUI，取向不同**：[ComfyUI-节点式扩散模型GUI与推理后端](ComfyUI-节点式扩散模型GUI与推理后端.md)——ComfyUI 以**节点图工作流**为核心，本篇是**表单式 Web 界面**；可对照"接线式"与"面板式"两种交互。
- **封装层的另一种做法**：[qwen-image-local-在8GB显卡上本地跑Qwen-Image的桌面工具](qwen-image-local-在8GB显卡上本地跑Qwen-Image的桌面工具.md)——它把 ComfyUI 当引擎做**单模型桌面应用**，本篇是**通用多模型 Web UI**。
- **视频方向的节点套件**：[ComfyUI-MiniMaxH3-Easy-MiniMaxH3视频节点套件](ComfyUI-MiniMaxH3-Easy-MiniMaxH3视频节点套件.md)——同为"跑扩散模型的本地工作台"，一个出图、一个出视频。

## 参考来源

- GitHub 仓库：https://github.com/AUTOMATIC1111/stable-diffusion-webui
- 原文：`README.md`（约 12,926 字符）
- 文件清单（315 项）与 Release 列表（27 条）：ungh.cc，2026-11-27
- 元数据来源：ungh.cc 与 shields.io，2026-11-27 核验

以上信息核验于 2026-11-27：Star / 版本可能变化。仅阅读 `README.md`、文件清单、Release 列表与元数据（**未读 `LICENSE.txt` 正文**）；**未安装、未运行、未复现**。
