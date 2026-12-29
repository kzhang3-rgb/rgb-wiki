# SponsorSkipperNet：本地纯音频识别并跳过视频赞助片段的浏览器扩展

> 用本地音频模型在视频进度条上标出片头、片尾、赞助口播、自我推广与互动提醒，支持自动跳过/提示/仅高亮，跳过可一键撤销；附离线 CLI 可导出 JSON/SRT/FFmpeg chapters。README 称基于 SenseVoice Encoder、全在设备端推理、不上传音频或浏览数据——但模型/指标均由项目自述，且 README 的 v1.6 与 GitHub 最新 Release v1.5.0 有版本差。

- 状态：草稿
- 最近核验：2026-12-29（读 `main` 分支 `README.md` 前段（7,574 字符）、ungh 文件清单（119 项）、Release 与元数据；**未安装扩展、未下载模型/CLI、未在任何视频站点运行检测或验证准确率**）
- 适用范围：Chromium 系（Chrome/Edge/Brave）与 Firefox 扩展、离线 CLI；README 标注扩展从 Chrome Web Store 安装，仓库不提供模型精度/时延的独立验证

## 核心结论

- **它是什么**：`std-microblock/SponsorSkipperNet` 是“本地纯音频 temporal segment localization 模型 + 浏览器扩展”：分析视频音轨，定位五类时间段并在进度条上标注/跳过。README 说它基于 **SenseVoice Encoder**，用数千小时中英混合社区标注数据训练；所有推理在设备本地，不依赖外部 API 或众包数据库，新视频发布后无需等待数据库覆盖。
- **五类检测与规则**：`intro`（片头）、`outro`（片尾）、`sponsor`（赞助口播，默认自动跳过）、`selfpromo`（自我推广）、`interaction`（互动提醒，如点赞订阅）；每类可配置 auto-skip / prompt / highlight / disabled，并在跳过后一键 Undo。另有离线 CLI 分析本地音视频文件并导出 JSON、SRT 字幕或 FFmpeg chapters。
- **模型与基准**：README 徽章称扩展内置 **v1.6（38.6 MiB）**，并称与 v1.5 100% drop-in 兼容；v1.6 用 LLM 审核的 Gold v2 标签训练、70L teacher 刷新与 12-checkpoint Q4-QAT hybrid soup，主打短片段、多片段、片尾赞助召回提升并降低无广告视频误报；从 v1.6 起主指标改用作者团队 3-pass LLM 审核的 Gold v3、creator-disjoint 基准。以上均为项目自述，未独立复现。
- **热度与发布**：ungh **214 Star / 12 Fork / 1 关注**；shields **216 Star / 12 Fork / 1 open Issue / 2 contributors / MIT / 顶层语言 74.0%**；创建 2026-12-06，最后推送 2026-12-17；**119 项文件**（`.ts` 62、`.py` 12、`.json` 11、`.md` 9、`.mjs` 5），`extension/` 88、`training/` 12、`weights/` 5、`inference/` 3；**9 个 Release**，GitHub 最新 `v1.5.0`（2026-12-14），此前 v1.4.1（12-11）、v1.4.0（12-09），附件 36–44 MB（v1.4.0 另有约 169 MB 包）。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [std-microblock/SponsorSkipperNet](https://github.com/std-microblock/SponsorSkipperNet) |
| GitHub 描述 | Local, audio-only sponsor segment detection for all streaming platforms. |
| 许可 | **MIT**（根目录 `LICENSE`；模型/训练数据是否单独授权未核实） |
| 主语言 | TypeScript（`.ts` 62；shields 顶层语言 74.0%），另有 Python 训练/推理脚本 |
| 统计（ungh） | **214 Star / 12 Fork / 1 关注**；shields：**216 Star / 12 Fork / 1 open Issue / 2 contributors** |
| 创建 / 更新 / 推送 | **2026-12-06T03:44:37Z / 2026-12-27T04:42:49Z / 2026-12-17T08:56:54Z** |
| 默认分支 / Release | `main`；**9 个 Release**，GitHub 最新 `v1.5.0`（2026-12-14），此前 v1.4.1、v1.4.0 |
| 文件清单 | **119 项（ungh 下界）**：`extension/`（88）、`training/`（12）、根目录 6、`weights/`（5）、`inference/`（3）、`.github/`（2）、`docs/`（2）、`scripts/`（1）；另有 `.py` 12、`.json` 11、`.md` 9、`.mjs` 5 |
| 扩展/模型版本 | README/徽章：扩展内置 v1.6（38.58 MiB / 38.6 MiB 徽章）；GitHub Releases 最新为 v1.5.0（12-14），README 另指向 Chrome Web Store 与 `MODEL_CARD.md` |

## 功能与形态

**（一）检测对象不止“广告”。** 五类时间轴标签覆盖片头/片尾/赞助口播/自我推广/互动提醒；默认只自动跳过 `sponsor`，其余按用户规则处理。这个区分很实用：片头与频道口播未必是赞助，不能一刀切全跳。

**（二）从音频而非画面/数据库判断。** 纯音频模型不依赖画面 OCR、视频元数据或众包时间戳，因此对未收录的新视频即时生效；代价是纯口播/背景乐/语言混合/无声或音乐型赞助可能误判或漏判。README 声称 Gold v3 creator-disjoint 评估降低误报，但未给出可复算的独立结果。

**（三）本地推理与隐私声明。** README 称不上传音频或浏览数据、无外部 API/众包库；这是项目承诺，仍需核对扩展的 host permissions、下载模型来源、训练/蒐集数据是否含个人信息，以及 Chrome Web Store 包与 GitHub 代码是否一致、有无遥测。

**（四）离线 CLI 与导出格式。** `inference/` 提供本地音视频分析，支持 JSON/SRT/FFmpeg chapters 导出；`training/` 12 项与 `weights/` 5 项说明仓库带训练/模型产物；v1.4.0 的 169 MB 附件显然是模型/合集大包。Chrome Web Store 评分/安装由外部商店托管，未实测。

## 使用前需要注意

- **⚠️ 版本不一致**：README、徽章与 `MODEL_CARD.md` 写 v1.6（38.6 MiB），而 GitHub Releases 最新只到 v1.5.0（12-14）；Chrome Web Store/商店包可能领先或滞后，构建来源、模型权重与许可证对应关系需逐一核对。
- **⚠️ 准确率只有作者/LLM 审核基准**：2 位贡献者、项目刚上线数周，Gold v2/v3 标注由 LLM 审核、同一团队训练/评估；“召回提升、误报下降”无法视为独立结论，需用真实中英频道/多语言/音乐片段自测（尤其不要把非赞助口播误跳）。
- **⚠️ 扩展权限与隐私承诺**：自动跳过需要读取/操作视频页进度条与 DOM，host permissions 可能覆盖多个视频站；“本地推理、无音频外传”是 README 自述，仍需看 Chrome Web Store 权限、网络请求与发布者可验证构建；敏感浏览场景可先禁用。
- **⚠️ 自动跳过是编辑性动作**：可能跳掉正片内容、漏掉免责声明/安全提示或造成剧情不连贯；先开 highlight/prompt 模式观察，再考虑 auto-skip；重要观看场景保留 Undo。
- **⚠️ 大量模型/训练数据欠核验**：`.bin` 类权重与训练脚本未审计，下载 v1.4.0 169 MB 包或 Chrome 扩展要核对来源与哈希；Linux CI/CLI 推理依赖未验证。
- **⚠️ 未实测**：未安装扩展或 CLI、未跑推理/基准、未核对 Chrome Web Store 版本与代码，所有功能/延迟/隐私声明均未独立验证。

## 什么时候会再看

- 想在自己浏览器里本地跳过视频赞助片段，又不想依赖 SponsorBlock 众包数据库或上传截图/画面时。
- 对比 SponsorSkipperNet 与 SponsorBlock/视频客户端内置跳过、或研究纯音频时间轴定位模型时。
- 评估“浏览器扩展 + 本地小模型 + 社区标注数据”的隐私与准确率权衡时。

## 相关笔记

- [Stream-Tube-Desktop：原生跨平台 YouTube 客户端](Stream-Tube-Desktop-原生跨平台YouTube客户端与去广告体验.md)
- [返回 GitHub 项目收藏索引](README.md)

## 参考来源

- [std-microblock/SponsorSkipperNet（GitHub）](https://github.com/std-microblock/SponsorSkipperNet)
- [项目 README](https://github.com/std-microblock/SponsorSkipperNet/blob/main/README.md)
- [中文 README](https://github.com/std-microblock/SponsorSkipperNet/blob/main/README.zh-CN.md)
- [ungh.cc 仓库元数据](https://ungh.cc/repos/std-microblock/SponsorSkipperNet)

> 核验说明：以上基于 2026-12-29 的 README 前段、文件清单、Release 与 ungh / shields 快照；未安装扩展、未运行 CLI 或模型，准确率、版本一致性与隐私承诺均未独立验证。
