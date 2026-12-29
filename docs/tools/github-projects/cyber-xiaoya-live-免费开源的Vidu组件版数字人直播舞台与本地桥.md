# cyber-xiaoya-live：免费开源的 Vidu 组件版数字人直播舞台与本地桥

> 赛博小雅直播版用浏览器舞台页 + FastAPI 本地桥 + Vidu s2 云端渲染 + 本地 LLM/TTS 组出可被弹幕驱动的数字人直播；AGPL-3.0、2.8k★。仓库不含人物形象、克隆音色、人设、动作库、歌库与 API Key，Vidu 按秒计费、LLM/TTS 另需模型或服务，不是下载即播的成品。

- 状态：草稿
- 最近核验：2026-12-29（读 `main` 分支 `README.md` 前段（14,619 字符）、`README-MAC.md` 文件信息、ungh 文件清单（80 项）、Release 与元数据；**未克隆下载、未申请 Vidu/LLM/TTS 凭证、未启动本地桥/舞台、未开播或测试弹幕**）
- 适用范围：README 主指南面向 Windows 10/11 + NVIDIA ≥8GB 显存 + WSL2/CUDA（TTS 本地）；另附 macOS Apple Silicon 社区指南（M4 Pro/24G 实测）；数字人画面与推流由 Vidu 云端渲染

## 核心结论

- **它是什么**：`cyber-xiaoya/cyber-xiaoya-live`（赛博小雅直播版 · 组件版数字人（Vidu s2））是作者“天工开帧”开源的虚拟主播直播工作流：浏览器舞台页负责主播操作、字幕与动作触发；本地 FastAPI 桥接 Vidu 云端渲染和本地 LLM/TTS；配套弹幕采集器可把抖音/B站/YouTube/视频号弹幕灌进桥中驱动回应。
- **核心链路（README 自述）**：浏览器舞台页 → 文字 → 本地桥（FastAPI :8795）→ type9 → Vidu 云端；Vidu 只负责把文字/音频渲染成口型、表情、动作并通过 RTC 频道推流；LLM 思考、分句、本机 TTS 生成 PCM 声道与其余控制在本机完成；浏览器再经 WebRTC 订阅 Vidu 渲染画面，OBS 等可选再推给直播平台。
- **热度与体量**：ungh **2,687 Star / 715 Fork / 12 关注**；shields **2.8k Star / 729 Fork / 2 open Issue / 3 contributors / AGPL-3.0 / 顶层语言 69.2%**；创建 2026-10-24，2026-12-25 最后推送；**80 项文件**（`.py` 43、`.json` 8、无扩展名 5、`.md` 4、`.txt` 3、`.ps1` 3、`.mp4` 2、`.png` 2），`tools/` 32、`src/` 21、根目录 13、`assets/` 7、`data/` 2、`personas/` 2、`audio/` 1、`refs/` 1、`stage/` 1；有 `LICENSE`（AGPL-3.0）与 `requirements.txt`，无根 manifest 详细摘要。
- **发布与配套**：**1 个 Release** `v1.0.0`（2026-10-24，标题“v1.0.0 · 赛博小雅直播版首发”，1 个 668 KB 附件，下载 2,707 次）；配套仓库 `cyber-xiaoya/cyber-xiaoya-danmaku` 收集弹幕（README 称设 `tts.output=dh` 接入）。README 声明“永久免费开源”，唯一官方来源为本仓库，任何付费售卖、代下载、代部署均未经授权。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [cyber-xiaoya/cyber-xiaoya-live](https://github.com/cyber-xiaoya/cyber-xiaoya-live) |
| GitHub 描述 | 赛博小雅直播版 · 组件版数字人（Vidu s2）· 免费开源 AGPL-3.0 · 作者：天工开帧（抖音/B站/YouTube 同名） |
| 许可 | **AGPL-3.0**（根 `LICENSE`、README 徽章一致） |
| 主语言 | Python（`.py` 43；shields 顶层语言 69.2%）、浏览器舞台前端/JSON 配置等 |
| 统计（ungh） | **2,687 Star / 715 Fork / 12 关注**；shields：**2.8k Star / 729 Fork / 2 open Issue / 3 contributors** |
| 创建 / 更新 / 推送 | **2026-10-24T16:54:32Z / 2026-12-28T00:45:57Z / 2026-12-25T19:39:11Z** |
| 默认分支 / Release | `main`；**1 个 Release** `v1.0.0`（2026-10-24，668 KB 附件） |
| 文件清单 | **80 项（ungh 下界）**：`tools/`（32）、`src/`（21）、根目录 13、`assets/`（7）、`data/`（2）、`personas/`（2）、`audio/`（1）、`refs/`（1）、`stage/`（1） |
| 文档 | `README.md` 14,619 字符；`README-MAC.md` 2,645 字符（Apple Silicon 社区指南，PR #4/#7）；`LICENSE`、`requirements.txt` |

## 功能与形态

**（一）组件化而非成品。** README 明确“不是下载双击就能播的成品”：提供舞台页 + 本地桥 + 弹幕/歌单/录播链路，但不含作者的人物形象、克隆音色、人设、动作库、歌库和任何 API Key；这些需用户自备（或自训/自购），作者称照 README 从零跑通约 1 小时（未验证）。

**（二）舞台页 + 本地桥 + Vidu 云渲染。** 舞台页（`stage/`、前端资源）显示数字人画面、实时字幕、快捷指令/点播/参考图面板与输入框；本地桥（FastAPI）接收文字/动作/弹幕/歌单并通过 Vidu type9 接口驱动云端数字人，同时把 LLM 回复分句、本机 TTS 合成 PCM 音频流（可与 Vidu 口型同步配合）；浏览器用 WebRTC 订阅 Vidu RTC 渲染。OBS 摄像头/推流为可选项。

**（三）必须投入的服务与硬件（README 表）**：Windows 10/11 + NVIDIA GPU ≥8GB 显存（TTS 本地跑，画面云渲染）、Vidu 账号 + API Key（按秒计费，**1 积分/秒**）、LLM API Key（DeepSeek 或任意 OpenAI 兼容服务）、TTS（OmniVoice/WSL2 + CUDA 等；否则无声）、ffmpeg；弹幕采集器、点播歌库、OBS 可选。macOS 社区方案用 `say`/`edge-tts`/MLX 本地 OmniVoice，数字人仍走 Vidu 云端。

**（四）弹幕到动作的演示。** README 展示抖音直播实拍截图与 6 秒演示：观众弹幕进来 → 舞台页把指令翻译成动作（如“拿出墨镜戴上”）→ 数字人执行；配套 `cyber-xiaoya-danmaku` 负责多平台弹幕采集。实际弹幕驱动准确率、延迟、内容安全与主播人设约束未测试。

## 使用前需要注意

- **⚠️ 持续付费与外部依赖**：Vidu 按渲染时长计费（README 说 1 积分/秒）、LLM 调用按 token、TTS 本地需 GPU/显存（或云端 TTS 另计费）、还需 API Key 与可能的代理；README 的“免费开源”仅指代码，长期开播的云渲染/LLM 成本不可忽略。
- **⚠️ 肖像/声音/内容授权**：仓库不含作者形象与克隆音色；即使自备素材，数字人形象、真人肖像、克隆声音、歌曲、字体、背景音乐与动画素材都需合法授权；直播平台的 AI 合成内容标识、虚拟主播/录播规则与广告法需自查。
- **⚠️ 云端隐私与凭证安全**：文本/音频、人设、弹幕、观众互动会流向 Vidu、LLM 供应商、TTS/弹幕平台；API Key 存本机 `.env`/配置，勿提交到 Git 或直播画面；本地 FastAPI :8795 应避免直接暴露公网。
- **⚠️ 安装复杂度与系统权限**：Windows + NVIDIA + WSL2/CUDA + ffmpeg + Node/Python/uv 多环境；TTS（OmniVoice）是最大卡点，作者称照着做约 1 小时，实际可能受显卡驱动/CUDA/Python 版本拖累；README-MAC 是社区贡献且仅 M4 Pro/24G 实测。
- **⚠️ 项目早期与供应链**：3 位贡献者、1 个 Release（2026-10-24）、2 个 open Issue、2 个月 2.7k★；README 称唯一官方来源并警惕付费代装/代部署，第三方打包/镜像/收费教程有夹带恶意代码或骗取 API Key 风险；AGPL-3.0 下若修改后向网络用户提供，需按许可证提供对应源码。
- **⚠️ 未实测**：未克隆、未运行、未申请任何 API Key、未开播或测试弹幕/语音/延迟/计费，所有架构与效果均来自 README。

## 什么时候会再看

- 想搭一个可由弹幕/LLM 驱动的虚拟主播直播，且愿意自备形象/声音与付费 Vidu 渲染时。
- 研究“浏览器舞台 + 本地 FastAPI 桥 + 云渲染 RTC + 本地 LLM/TTS + 弹幕采集”的混合实时 Agent 架构时。
- 评估数字人直播的云成本、肖像/声音授权、平台 AI 内容合规与安装复杂度时。

## 相关笔记

- [返回 GitHub 项目收藏索引](README.md)
- [AIRI：自托管的 AI 虚拟角色与实时语音陪伴](AIRI-自托管的AI虚拟角色与实时语音陪伴.md) —— 同样围绕虚拟角色与语音，但 AIRI 是自托管陪伴产品，本篇是直播用数字人舞台 + 本地桥 + 云端渲染。

## 参考来源

- [cyber-xiaoya/cyber-xiaoya-live（GitHub）](https://github.com/cyber-xiaoya/cyber-xiaoya-live)
- [项目 README](https://github.com/cyber-xiaoya/cyber-xiaoya-live/blob/main/README.md)
- [macOS 启动指南](https://github.com/cyber-xiaoya/cyber-xiaoya-live/blob/main/README-MAC.md)
- [ungh.cc 仓库元数据](https://ungh.cc/repos/cyber-xiaoya/cyber-xiaoya-live)

> 核验说明：以上基于 2026-12-29 的 README 前段、文件清单、Release 与 ungh / shields 快照；未克隆、未运行、未配置第三方凭证或开播，功能、费用与合规均未独立验证。
