# Cicada（知了）：任何会议与直播的实时双语字幕、同传与会议纪要

> 跨 macOS/Windows/Linux/Android/iOS 的实时字幕、同声传译与 AI 会议纪要工具：直接监听系统音频（不让机器人入会），按说话键把翻译后的语音送回会议，支持双语转写、结构化笔记、录音回放。Apache-2.0，5k★，2 个月 16 个 Release；但“全程本地/隐私”只对 Apple Silicon 的部分语音识别成立，其他平台与翻译/纪要可能依赖云端模型与 Ling API Key。

- 状态：草稿
- 最近核验：2026-12-29（读 `main` 分支 `README.md` 前段（21,193 字符）、`README.zh-CN.md` 文件信息、ungh 文件清单（698 项）、Release 与元数据；**未下载任何客户端、未安装虚拟音频驱动/权限、未登录 Ling API、未加入会议或直播、未测试字幕/同传/纪要质量**）
- 适用范围：README 标 macOS 14.4+、Windows 10 2004+、Ubuntu 22.04+、Android 10+、iOS 26+；功能描述称 Mac/Windows/Linux/Android/iPhone/iPad，网页与文档存在外部站点 cicada.indaloop.app

## 核心结论

- **它是什么**：`wquguru/cicada`（知了 · Cicada）是“给任何会议/直播加实时双语字幕、同声传译和 AI 会议纪要”的开源客户端：直接捕获电脑正在播放的系统音频，不派 bot 加入会议，监听/转写/翻译并生成结构化笔记；支持说话键触发翻译语音、双语转写、多人/混合会议、会议记录和回放。
- **卖点与工作原理**：README 称“Every call. Every stream. No language barrier. Understand, speak back, and remember everything.” 它监听系统音频（不加入会议、不让其他人察觉）；到你的发言时按住 Talk 键（Mac 右 `⌥`、Windows 右 `Ctrl`，可自定义）说话，对端在通话里听到翻译后的语音；Apple Silicon 上全部语音识别在本地，音频不离电脑。
- **热度与工程质量**：ungh **4,960 Star / 810 Fork / 12 关注**；shields **5k Star / 811 Fork / 33 open Issue / 10 contributors / Apache-2.0 / 顶层语言 36.0%**；创建 2026-11-01，2026-12-21 最后推送；**698 项文件**（`.swift` 175、`.py` 97、`.kt` 70、`.cs` 64、`.sh` 55、`.xml` 53、`.md` 38、`.strings` 17），`android/` 155、`windows/` 104、`linux/` 102、`Sources/` 88、`ios/` 53、`Tests/` 48、`site/` 33、`scripts/` 26、`Resources/` 16、`docs/` 15、根 13、`server/` 13、`tools/` 12、`.github/` 11。
- **发布与资产**：**16 个 Release**，最新 `v1.11.0`（2026-11-29，名称“知了 Cicada 1.11.0”，11 个附件 949 B–约 90.36 MB，最大包下载约 10,084 次），此前 `v1.10.1`、`v1.10.0`（2026-11-14）；多平台（Swift/Python/Kotlin/C#）与 GitHub Actions 发布，说明产品线广且迭代快；有 `LICENSE`（Apache-2.0），无根 manifest。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [wquguru/cicada](https://github.com/wquguru/cicada) |
| GitHub 描述 | 知了 Cicada · 任何会议和直播的实时字幕、同声传译、AI 会议纪要，Mac、Windows、Linux、Android 免费开源。Live subtitles, interpreting and meeting notes for any call or stream, on Mac, Windows, Linux and Android. |
| 许可 | **Apache-2.0**（根 `LICENSE`、README 徽章一致） |
| 主语言 | 多语言：Swift、Python、Kotlin、C#、Shell 等；shields 顶层语言 36.0% |
| 统计（ungh） | **4,960 Star / 810 Fork / 12 关注**；shields：**5k Star / 811 Fork / 33 open Issue / 10 contributors** |
| 创建 / 更新 / 推送 | **2026-11-01T05:41:23Z / 2026-12-28T22:55:11Z / 2026-12-21T16:00:08Z** |
| 默认分支 / Release | `main`；**16 个 Release**，最新 `v1.11.0`（2026-11-29），v1.10.1 / v1.10.0（2026-11-14）在前 |
| 文件清单 | **698 项（ungh 下界）**：`android/`（155）、`windows/`（104）、`linux/`（102）、`Sources/`（88）、`ios/`（53）、`Tests/`（48）、`site/`（33）、`scripts/`（26）、`Resources/`（16）、`docs/`（15）、根 13、`server/`（13）、`tools/`（12）、`.github/`（11） |
| 文档/站点 | `README.md` 21,193 字符、`README.zh-CN.md` 10,167 字符；日/韩等 README 链接；官网 cicada.indaloop.app；作者 X @wquguru |

## 功能与形态

**（一）实时监听系统音频。** 不向会议发送 bot，不要求主持人同意安装；直接取系统音频做实时转写/翻译/字幕（README 称可在腾讯会议、飞书、钉钉、企业微信、Zoom 等任何电脑发声的应用上工作，摘录到 Zoom 处截断）。Windows/Linux/Android 可能需要虚拟音频设备、屏幕/音频捕获权限，macOS 需系统录屏/麦克风等权限；实际兼容性未测。

**（二）双语字幕 + 双向同传。** 实时显示双语字幕和语言检测，支持面对面/混合会议；按住可自定义的“说话键”说原文，系统把翻译后的合成语音送回通话，使对方听到目标语言；可能涉及本机回环音频路由与麦克风虚拟驱动，延迟、丢字、回声与翻译错误未验证。

**（三）会议纪要 + 回放。** README 章节含结构化会议纪要、会议记录、回放、说话人区分等；AI 笔记可能总结错/漏/幻觉，重要约定需人工校对与录音留存合规。

**（四）本地与云边界。** “Apple Silicon 上全部语音识别在本地，音频不离开电脑”是 README 明确范围；并未说所有平台、翻译、会议纪要都在本地。README 另有 **Models** 与 **Setting up a Ling API key** 章节，说明至少部分能力依赖 Ling API/云模型（可能收费、联网、传输文本/音频）；其他平台是否上传音频、保留多久、模型供应商未知，需要逐项读 Privacy & Permissions。

**（五）多端与更新。** `Sources/`（macOS/iOS Swift）、`windows/`（C#）、`linux/`（Python 等）、`android/`（Kotlin）、`ios/`、`server/`（可能 API 代理/同步）；16 Release 与 10 贡献者、33 open Issue，2 个月冲到 5k★，属于高热度早期项目；`README.zh-CN.md` 比英文版短近半，细则以英文 README 为准。

## 使用前需要注意

- **⚠️ 录制与监听合规**：直接监听系统音频、转录会议/直播并保存纪要，涉及参与者知情同意、公司数据政策、录音录像与隐私法；即使“不让别人察觉”技术上可行，也不代表可未经同意录音/转写/翻译他人发言或直播内容。
- **⚠️ 云依赖与费用**：README 有 Ling API key 设置和 Models 章节；翻译/纪要/Ling 语音等可能上传文本/音频到第三方并按量计费；只有 Apple Silicon 的识别明确宣称本地，Windows/Linux/Android 的模型与隐私边界要读 `Privacy & Permissions` 和实际网络请求。
- **⚠️ 准确性风险**：实时字幕/自动语言识别/同传/会议纪要在口音、多人重叠、噪声、专用名词、数字/否定词上可能出错；翻译语音还可能改变语气/承诺含义，正式谈判、医疗/法律咨询不可依赖未校对输出。
- **⚠️ 权限与驱动风险**：需系统音频/麦克风/屏幕录制/辅助功能等权限，可能安装虚拟音频设备或注入系统音频；这些权限较敏感，下载需核对 Release 签名与来源；公司设备可能禁止。
- **⚠️ 项目早期与发布节奏**：11 月创建、16 个 Release、多语言多平台、33 open Issue、顶层 README 文本不一致；作者还做了防冒充声明（与任何加密货币/代币/NFT 无关），说明热门项目被仿冒风险；只从官方仓库/官网下载。
- **⚠️ 未实测**：未安装客户端、未配置 API key、未测试腾讯会议/飞书/钉钉/Zoom、未验证本地/云边界、字幕延迟、翻译质量或费用。

## 什么时候会再看

- 需要参加跨语言会议/看外语直播，想实时双语字幕、双向同传和结构化会议纪要时。
- 研究“系统音频捕获 + 本地/云 ASR + 翻译 + TTS 回送 + LLM 纪要”的多端 Agent 工程形态时。
- 评估远程会议录音/翻译的隐私合规、权限与虚拟音频驱动风险时。

## 相关笔记

- [返回 GitHub 项目收藏索引](README.md)
- [ai-phone：在 Apple Silicon 上运行的本机 SIP AI 电话代理](ai-phone-在Apple-Silicon上运行的本机SIP-AI电话代理.md)——Cicada 监听会议/直播音频做字幕与同传，ai-phone 直接接打 SIP 电话；都涉及实时语音、翻译/合成与通话合规，但前者是被动监听、后者是主动电话通道。

## 参考来源

- [wquguru/cicada（GitHub）](https://github.com/wquguru/cicada)
- [项目 README（English）](https://github.com/wquguru/cicada/blob/main/README.md)
- [项目 README（简体中文）](https://github.com/wquguru/cicada/blob/main/README.zh-CN.md)
- [官网 cicada.indaloop.app](https://cicada.indaloop.app)
- [ungh.cc 仓库元数据](https://ungh.cc/repos/wquguru/cicada)

> 核验说明：以上基于 2026-12-29 的 README 前段、文件清单、Release 与 ungh / shields 快照；未安装、未联网、未测试音视频与纪要，隐私/费用/准确性均未独立验证。
