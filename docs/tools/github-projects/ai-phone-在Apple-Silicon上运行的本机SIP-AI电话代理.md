# ai-phone：在 Apple Silicon 上运行的本机 SIP AI 电话代理

> 把 SIP 电话做成“电脑上的 AI 电话代理”：Apple Silicon 本地 MLX 语音识别/合成 + 本地或云 LLM，既能接听也能按指令外呼，SIP 中继需自备 Telnyx/Twilio/SignalWire 等账号并按量付费。AGPL-3.0、488★、0 Release；语音通话涉及同意、录音、误拨与提示注入等现实风险。

- 状态：草稿
- 最近核验：2026-12-29（读 `main` 分支 `README.md` 前段（5,910 字符）、`pyproject.toml` 摘录、ungh 文件清单（235 项）、元数据；**未 clone、未安装、未申请 SIP/运营商账号、未拨打或接听任何电话、未下载模型**）
- 适用范围：**仅 macOS on Apple Silicon**（Intel Mac、Linux、Windows 当前不支持）；Python `>=3.11,<3.14`；默认 4B 本地模型建议 16 GB 内存、9B 需 32 GB，8 GB 可选 2B；需数 GB 磁盘存模型

## 核心结论

- **它是什么**：`oxnw/ai-phone` 是运行在本机的 SIP 电话 daemon + AI agent：`pyproject.toml` 自述 “SIP-native, fully local AI phone appliance”。用本地 MLX 语音识别/语音合成与本地或云端大模型，处理来电、按指令外呼；README 标题“An AI phone agent that runs on your computer.”。
- **语音与模型**：README 称当前语音后端在 Apple Silicon 上使用 **MLX**，即使对话由云模型处理，语音识别/合成仍在本地；本地模型按内存推荐（2B/4B/9B），安装时下载权重。`pyproject.toml` 显示 Python 依赖含 `mlx-audio[stt,tts]`（Git 固定 commit、darwin）、`mlx-lm>=0.31`、`misaki[en]>=0.9.4`、`silero-vad>=5`、`huggingface_hub`、`numpy`、`soxr`、`pyyaml`、`httpx` 等；native 目录 15 项含 C++/C 源文件。
- **电话链路**：可直接用 SIP 地址互拨；要拨打/接听真实电话号码，需自备 Telnyx、Twilio、SignalWire 账号或其他 SIP trunk，**运营商通话费另计**；setup 可选择只接听、只外呼或两者，并配置模型、线路与声音。来电者可以是任意普通电话或 SIP 客户端，不受本机 macOS 限制。
- **热度与成熟度**：ungh **476 Star / 73 Fork / 2 关注**；shields **488 Star / 73 Fork / 3 open Issue / 2 contributors / AGPL-3.0 / 顶层语言 93.1% / last_commit=november / created=october**；创建 2026-10-27，最后推送 2026-11-02、元数据更新 2026-11-27；**235 项文件**（`.py` 178、`.md` 17、`.json` 9、`.sh` 7、`.yml` 4、无扩展名 3、`.i` 3、`.cpp` 3），`tests/` 111、`src/` 74、`native/` 15、根 11、`scripts/` 11、`docs/` 8、`.github/` 5；**0 Release**；有 `LICENSE`；版本 0.0.1。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [oxnw/ai-phone](https://github.com/oxnw/ai-phone) |
| GitHub 描述 | A SIP phone daemon with local speech and language models on Apple Silicon. |
| 许可 | **AGPL-3.0**（根 `LICENSE`、README 徽章）；`pyproject.toml` 写 `AGPL-3.0-or-later`，实际取用按源码 LICENSE 文本 |
| 主语言 | Python（`.py` 178；shields 顶层语言 93.1%），含 C/C++ native SIP 库与 Cython `.i` 等 |
| 统计（ungh） | **476 Star / 73 Fork / 2 关注**；shields：**488 Star / 73 Fork / 3 open Issue / 2 contributors** |
| 创建 / 更新 / 推送 | **2026-10-27T19:17:56Z / 2026-11-27T22:04:37Z / 2026-11-02T20:37:36Z** |
| 默认分支 / Release | `main`；**0 Release** |
| 文件清单 | **235 项（ungh 下界）**：`tests/`（111）、`src/`（74）、`native/`（15）、根 11、`scripts/`（11）、`docs/`（8）、`.github/`（5）；`.py` 178、`.md` 17、`.sh` 7 |
| 文档/清单 | `README.md` 5,910 字符；`pyproject.toml`（`ai-phone` 0.0.1，requires-python >=3.11,<3.14）；`docs/usage.md`、`architecture-essentials.md`、`docs/setup.png`、`docs/signalwire.md`；根 `LICENSE` |

## 功能与形态

**（一）SIP daemon + 命令行控制。** README 分安装、Usage、Agent integration、Models、Documentation、License。安装脚本添加 `ai-phone` 命令并准备 Python 包与 native SIP 库；setup 交互式选择来电/外呼、模型、线路、声音；`ai-phone run` 启动 daemon，来电期间需保持运行；外呼通过另一终端给 agent 下“打给某号码并做什么”的指令。setup 不安装常驻后台服务，退出即停止。

**（二）本地优先的语音与可替换模型。** Apple Silicon 上 STT/TTS 走 MLX；setup 根据内存推荐本地模型并下载权重；pyproject 显示除本地模型外还依赖 `httpx` 等可访问网络/云模型。README 明确“即使云模型处理对话，语音后端仍用 MLX”，说明本地与云是混合可选项，并非所有配置都“全本地”。

**（三）Agent 集成。** README 有 Agent integration 章节（供其他 agent/脚本发起通话，如示例调用命令带指令参数）；`tests/` 111 项、`src/` 74 项、`native/` 15 项显示测试与 SIP/native 层占比高；但本笔记未读全部源码与 tests。

**（四）电话基础设施在项目外。** 项目不提供电话号码/运营商；真实号码需用户在 Telnyx/Twilio/SignalWire 或 SIP trunk 服务商开通并计费，SIP 凭据、号码、通话记录与录音（若启用）由用户和服务商处理；声纹/克隆与语音合成依赖模型权重许可。

## 使用前需要注意

- **⚠️ 自动外呼/接听的法规与平台规则**：AI 自动打电话涉及电信法规、机器人通话披露、禁止骚扰/垃圾电话、目标地区录音同意（一方/双方同意）与运营商条款；用 AI 声音/克隆声还可能受平台与当地法律限制；不要用于骚扰、冒充、诈骗、未经同意的录音/营销；本笔记不提供安装/配置或号码操作步骤。
- **⚠️ 提示注入与不可信来电音频**：来电者或语音内容可能诱导 Agent 说出敏感信息、执行工具/外呼、泄露配置或作出承诺；语音识别在口音/噪声/多语言下会错，SIP 来电者身份不可仅凭号码信任；需要最小权限、白名单、人工确认和呼叫上限。
- **⚠️ 费用与账号**：Telnyx/Twilio/SignalWire 等 SIP 中继按分钟/号码计费，模型也可能走云 API；安装下载数 GB 权重；长期运行 daemon 需处理掉线、重连与额度；本机需保持唤醒。
- **⚠️ “fully local” 口径有限制**：description 称 fully local，但 README 明确可选云模型，云模型会把通话文本/上下文发给模型方；“语音在本地”不等于“所有内容不出本机”；需逐项确认 setup 选的模型、TTS/STT、日志与录音保存位置。
- **⚠️ 平台依赖与早期状态**：仅 Apple Silicon macOS；Intel/Linux/Windows 不支持；Python 3.11–3.13；2 贡献者、3 open Issue、0 Release、最后推送 2026-11-02（核验时约 2 个月无推送）；native SIP 库/安装脚本/模型下载链路未审计，供应链与兼容性风险存在。
- **⚠️ 录音/隐私与 AGPL**：通话录音、转写与日志含高度敏感个人信息，需加密、保留期限与删除策略；AGPL-3.0-or-later 下分发/修改或向网络用户提供服务需评估源码提供义务；模型权重有各自许可。
- **⚠️ 未实测**：未安装、未下载模型、未配置 SIP、未拨打电话/接听、未测延迟/识别准确率/Agent 调用；所有能力依据 README 前段与 pyproject 摘录。

## 什么时候会再看

- 研究“SIP 电话 + 本地 STT/TTS/LLM + 可调用 Agent + 真实号码中继”的语音电话代理架构时。
- 评估 AI 自动呼叫/接听的同意、录音、误拨、提示注入和费用风险时。
- 对比 Cicada 的会议同传/字幕（被动监听系统音频）与 ai-phone 的主动电话通道时。

## 相关笔记

- [返回 GitHub 项目收藏索引](README.md)
- [Cicada（知了）：会议与直播实时双语字幕、同传与会议纪要](Cicada-知了-任何会议与直播的实时双语字幕同传与会议纪要.md)

## 参考来源

- [oxnw/ai-phone（GitHub）](https://github.com/oxnw/ai-phone)
- [项目 README](https://github.com/oxnw/ai-phone/blob/main/README.md)
- [ungh.cc 仓库元数据](https://ungh.cc/repos/oxnw/ai-phone)

> 核验说明：以上基于 2026-12-29 的 README 前段、pyproject.toml 摘录、文件清单与 ungh / shields 快照；未安装、未配置线路或模型、未进行任何通话，功能、时延与费用均未独立验证。
