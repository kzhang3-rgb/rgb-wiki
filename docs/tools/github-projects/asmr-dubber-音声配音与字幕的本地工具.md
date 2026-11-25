# asmr-dubber：音声配音与字幕的本地工具

> 记录这个把日 / 英 / 中音视频配成中文或英文配音 + 字幕的本地工具（识别 → 翻译 → **音色克隆配音** → 混音 → 导出）；也记下三个使用前要点：**MIT 许可（仅针对代码）**、**API Key 明文保存在 `secrets.json`**、以及**音色克隆需自行确保对声音与素材的授权**。

- 状态：草稿
- 最近核验：2026-11-24（阅读 `main` 分支 `README.md`、根 `LICENSE`（MIT 全文 1,081 字节）、文件清单（399 项）与顶层结构（`src/`、`launcher/`、`docs/`、`tests/`、`scripts/`、`pyproject.toml`、`uv.lock`）、ungh.cc / shields.io 元数据、Release 列表；**未 clone、未安装、未下载模型、未运行、未接入任何翻译 / 配音服务**）
- 适用范围：**Windows 10 / 11 | Linux x86_64**（README 平台徽章自述）；提供打包 `ASMR-Dubber.exe` 启动，无需预装 Python

## 核心结论

**项目自述（事实）**：描述为 `日语／英语／中文音视频 → 中文/英文配音与字幕。支持音色克隆、双语混音、RTF 空间处理、人声分离、批量处理和仅字幕导出。` README 的一句话是"**给音声配上另一种语言。原声的位置在哪，配音就在哪。**"

**五个最该记住的点：**

1. **一条龙流水线**：**识别 → 翻译 → 配音 → 导出** 四步；素材为日 / 英 / 中的音频或视频，产出可配成中文或英文。**已有字幕可跳过识别 / 翻译**，也可**只导出字幕不配音**。
2. **"空间跟随（RTF 空间处理）"是它的辨识度点**：逐句分析原声的**左右与远近**，让配音出现在同一位置，而非一直居中；配合**人声分离**，只在有配音的句子去掉原人声，其余保留原声（做成"完全配音版"）。
3. **音色克隆 + 多人区分**：从原声里选一句作参考即可克隆音色（README 称支持 **IndexTTS-2.5 与 IndexTTS2** 本地显卡推理），多人对话可自动区分说话人分别克隆。
4. **本地与云端混合**：识别可用 **anime-whisper / Parakeet / Faster-Whisper**；配音可用本地的 **IndexTTS** 或联网的 **Edge TTS**；**翻译需自备云端 Key（如 DeepSeek）**——README 明示"**用云端服务时，内容会发给服务商**"。
5. **数据与配置都在程序目录**：项目、模型、设置都在 **`.asmr-dubber`** 目录下；**API Key 明文保存在 `.asmr-dubber/config/secrets.json`**（README 明确提醒不要把这个文件夹发给别人）。

**我的判断（未经实测）**：这是"**本地音视频 → 跨语言配音与字幕**"的一个功能相当完整的实现，把"**空间跟随**"和"**只替换该替换的人声**"当成卖点，确实比"整轨换音"更贴近真实需求；工程上以 **Python 包（`pyproject.toml` / `uv.lock`）+ 打包 exe 启动器** 交付。需要重点看清三点：**它做的是音色克隆**，涉及**声音权益 / 素材授权**的合规问题；**API Key 明文保存**且**云端服务会收到台词与参考音频**；**代码 MIT 但模型 / 运行时 / 云服务 / 素材各自另有规则**。项目为 **311★ / 1 贡献者**，README 自述作者有配套 B 站演示与音声示例。所有功能与描述**均照录 README，我未 clone、未运行、未接入任何服务**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [EveningStudy/asmr-dubber](https://github.com/EveningStudy/asmr-dubber) |
| 描述 | `日语／英语／中文音视频 → 中文/英文配音与字幕。支持音色克隆、双语混音、RTF 空间处理、人声分离、批量处理和仅字幕导出。` |
| 许可证 | **MIT**（根 `LICENSE`，MIT 全文 1,081 字节）；README 注明模型 / 运行时 / 云服务 / 输入作品与生成内容**适用各自规则**，见仓库 `docs/THIRD_PARTY_NOTICES.md` |
| 主语言 | **Python 84.7%**（shields.io `languages/top`，2026-11-24）；文件构成 399 项中 `.py` 175、`.png` 73、`.md` 56、`.ps1` 20、`.wav` 13、`.sh` 12、`.js` 11 |
| 技术栈 | **Python**（`pyproject.toml` / `uv.lock`）· 识别 **anime-whisper / Parakeet / Faster-Whisper** · 配音 **IndexTTS-2.5 / IndexTTS2 / Edge TTS** · 顶层含打包启动器 `ASMR-Dubber.exe`、`launcher/` |
| 关注度 | **311 Star / 15 Fork / 0 关注**（ungh.cc，2026-11-24）；shields 报 312 Star / 15 Fork |
| 开放 Issue / 贡献者 | **0 开放 Issue**、**1 贡献者**（shields.io，2026-11-24） |
| 维护状态 | **2026-07-23 创建**；`pushedAt` 2026-11-24、`updatedAt` 2026-11-23（ungh）；`last-commit` 徽章 "last sunday"（更新频繁） |
| 默认分支 | `main` |
| 发行版 | **≥30 Release**（达 ungh 30 条上限，属实为下界；最新 **`v2.2.1`**，2026-11-06；`v2.2.0` 2026-11-05、`v2.1.0` 2026-10-25、`v2.0.1` 2026-10-05 …） |
| 体积 | **399 文件**（ungh 文件清单，属下界）。顶层含 `README.md` / `README.en.md`、`LICENSE`、`pyproject.toml`、`uv.lock`、`ASMR-Dubber.exe`、`src/`、`launcher/`、`docs/`、`tests/`、`scripts/`、`design/` |

## 使用前需要注意

- **⚠️ 音色克隆的合规边界**：它能从原声克隆音色。**克隆他人声音（尤其公众人物）可能涉及人格权 / 肖像与声音权益 / 平台规则**；生成内容的合法性与平台合规**由使用者自行负责**，本笔记只记功能与结构，不背书用法。
- **⚠️ API Key 明文保存**：README 明示 Key 存放于 **`.asmr-dubber/config/secrets.json` 且为明文**——**切勿把 `.asmr-dubber` 目录分享或提交到仓库**。
- **⚠️ 使用云端服务时内容会外发**：翻译会发送**台词文本**，云端配音会发送**译文与参考音频**；README 称"全部用本地模型时不会上传任何东西"——**要离线就需全部走本地模型**，联网场景请自行评估内容敏感性。
- **⚠️ 安装包未代码签名**：README 自述首次运行 **Windows 可能弹 SmartScreen"已保护你的电脑"**，因程序**未购买代码签名**；这是未签名分发的常见现象，**请自行判断风险**。
- **⚠️ 代码 MIT ≠ 模型 / 素材可用**：模型、运行时、云服务、输入作品与生成内容**各自适用各自的许可 / 条款**，不因代码开源而自动获得授权（README 明确）。
- **⚠️ 单贡献者 + 0 开放 Issue**：**311★ / 1 贡献者**，虽更新频繁，但**社区兜底有限、历史问题无公开记录**；另需 NVIDIA 显卡体验最佳（无显卡时识别更慢、配音需联网 Edge TTS）。
- **⚠️ 内容 / 语境提示**：仓库名为 `asmr-dubber`，README 面向"音声"（含成人向音声场景的常见语境）；**内容形态与用途请自行判断并合法合规使用**。

## 什么时候会再看

- 想把**外语音视频配上另一种语言的配音 + 字幕**，且希望**保留原声空间位置、只替换交代人声**时
- 想参考"**识别 / 翻译 / 音色克隆 / 人声分离 / 空间混音**"这一整条本地音频流水线的工程组织时
- 想对照其他"本地语音 / 配音"工具时（见"相关笔记"）

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [shiyu](shiyu-离线本地的AI字幕助手.md)：同为"**本地 AI 音视频处理**"工具——本篇做"**识别 + 翻译 + 配音 + 字幕**"全流程（BYOK 混合），那篇只做"**纯离线识别 → 字幕**"；可对照两者在"离线性"与"覆盖环节"上的取舍。
- [music-geshizhuanhuan](music-geshizhuanhuan-加密音乐格式解密转换工具.md)：同为"**音频的本地处理工具**"（本篇是识别 / 配音，那篇是加密格式解密 / 转码），可对照两者在"输入源合法性"与"是否联网"上的边界。
- [VoiceStudio](VoiceStudio-全本地运行的AI语音工作室与ElevenLabs替代.md)：同为"**本地 AI 语音工具**"，可对照"配音 / 克隆流水线"与"语音工作室"两种产品形态。

## 参考来源

- GitHub 仓库：<https://github.com/EveningStudy/asmr-dubber>
- README：<https://github.com/EveningStudy/asmr-dubber/blob/main/README.md>
- 最新 Release：<https://github.com/EveningStudy/asmr-dubber/releases/latest>
- 元数据来源：ungh.cc（`repos` / `releases` / `files`）与 shields.io 徽章，均于 2026-11-24 核验
