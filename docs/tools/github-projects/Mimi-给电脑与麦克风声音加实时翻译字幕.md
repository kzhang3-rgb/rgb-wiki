# Mimi：给电脑与麦克风声音加实时翻译字幕

> 记录这个"把电脑或麦克风的声音转成实时翻译字幕"的桌面应用；也记下三个使用前要点：**MIT 许可证**、**音频与识别文本会发送给你自选的服务商（需自备 API Key）**、以及**它是个版本更新很快的多平台项目（含未签名侧载平台）**。

- 状态：草稿
- 最近核验：2026-11-24（阅读 `main` 分支 `README.md`（`README_EN.md` 亦在文件清单中）、根 `LICENSE`（MIT 全文）、文件清单（1,761 项）与顶层文件、ungh.cc / shields.io 元数据、Release 列表；**未下载安装包、未安装、未运行、未配置任何服务商 API Key、未采集任何音频**）
- 适用范围：**桌面端 Windows x64 / macOS 13+（Apple 芯片或 Intel）/ Linux x86_64**，另有 **Android 10+**（`android/`）构建；开发态为 **Tauri（Rust）+ 前端（TS/React）**

## 核心结论

**项目自述（事实）**：描述为 `把电脑或麦克风声音转成实时翻译字幕。Live translated subtitles from computer or microphone audio.` README 一句话——**"给正在播放的视频，加上实时翻译字幕"**，并自述"**不用再为字幕软件单独买会员。Mimi 免费开源，用你自己的服务商 API Key**"。

**四个最该记住的点：**

1. **核心用途是"边看边译"**：给正在播放的**外语视频 / 直播 / 网课**叠加**双语（或纯译文 / 纯原文）字幕**；可移动字幕、调字号与颜色，有"沉浸模式"隐藏操作面板并支持点击穿透。
2. **BYOK（自带密钥）模式**：识别与翻译走**你自选的服务**（OpenAI、Gemini、xAI 或其他兼容服务），需在"设置 → 模型与服务"里自填凭据；README 明确提示 **"采集的音频或识别文字会发给你选择的服务"**。
3. **桌面端可指定音源**：可只听**指定应用的声音**（macOS / Windows 11），Linux 可选单独播放流；默认使用电脑声音，也可切换麦克风或同时开两路。
4. **可留作笔记 + 本地可选**：桌面端可手动开启**字幕保存 / 录音**，导出 **TXT / Markdown / WAV**（**默认不保存**）；Apple 芯片 Mac（macOS 26+）可用 **Apple 本地语音服务**，下载语言资源后**无需 API Key**。

**我的判断（未经实测）**：它把"**实时翻译字幕**"从"买会员的字幕软件"变成了"**自己拿服务商 API 拼出来的开源工具**"，方向清晰、落地轻。但有一条**必须自己权衡的核心取舍**：既然是 BYOK + 云服务，**音频与识别文本会离开本机**——除非走 Apple 本地服务或其它本地方案，否则**隐私 / 合规要求高的场景要三思**。社区侧它更新活跃（≥30 个 Release、10 位贡献者、1 个开放 Issue），多平台覆盖也较广，但 **macOS / Linux / iOS 等平台的签名 / 公证、侧载情况我未核验**。所有功能与描述**均照录 README，我未下载、未安装、未运行、未采集音频**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [yuxino/Mimi](https://github.com/yuxino/Mimi) |
| 描述 | `把电脑或麦克风声音转成实时翻译字幕。Live translated subtitles from computer or microphone audio.` |
| 官网 | <https://mimi.yuxino.cn/> |
| 许可证 | **MIT**（根 `LICENSE`，MIT 全文 1,064 字节，Copyright © 2026 yuxino） |
| 主语言 | **Rust 48.1%**（shields.io `languages/top`，2026-11-24）；文件构成 1,761 项中 `.rs` 442、`.md` 347、`.ts` 182、`.tsx` 174、`.xml` 173、`.kt` 145 |
| 技术栈 | **Tauri（Rust）+ 前端（TypeScript / React）**；另有 Android（Kotlin）构建；识别 / 翻译走外部服务商 API（OpenAI / Gemini / xAI 等），Apple 芯片 Mac 支持 Apple 本地语音服务 |
| 关注度 | **961 Star / 62 Fork / 2 关注**（ungh.cc，2026-11-24）；shields 报 962 Star / 62 Fork |
| 开放 Issue / 贡献者 | **1 开放 Issue**、**10 贡献者**（shields.io，2026-11-24） |
| 维护状态 | **2026-07-22 创建**；`pushedAt` 2026-11-22、`updatedAt` 2026-11-23（ungh）；`last-commit` 徽章 "last sunday" |
| 默认分支 | `main` |
| 发行版 | **≥30 Release**（ungh 上限，属下界；最新 **`v1.7.3`**，2026-11-16；`v1.7.2` 2026-11-14、`v1.7.1` 2026-11-13 …） |
| 体积 | **1,761 文件**（ungh 文件清单，属下界）。顶层含 `README.md` / `README_EN.md` / `LICENSE` / `THIRD_PARTY_NOTICES.md` / `AGENTS.md`(AI 编码约定) / `package.json` |

## 使用前需要注意

- **⚠️ 音频与识别文本会离开本机**：默认路径下，采集的音频或识别文字会**发送给你选择的服务商**（OpenAI / Gemini / xAI 等），且"**服务商可能收费**"。隐私 / 合规敏感场景要么改用 Apple 本地服务等本地方案，要么自行评估。
- **⚠️ 云服务需自备 API Key**：使用云服务要自填凭据，费用由你的服务商账户承担；Apple 本地服务（macOS 26+）可免 Key，但**需先下载对应语言资源**。
- **⚠️ 平台签名 / 公证情况我未核验**：多平台安装包（macOS DMG、Windows EXE、Linux AppImage / DEB、Android）的**签名与来源完整性请自行确认**；macOS 13+ 需按架构选择安装包。
- **⚠️ 默认不保存、但可主动录下来**：字幕保存与录音**默认关闭**，一旦开启会把字幕 / 音频落到本地（可导出 TXT / Markdown / WAV）——注意处理敏感内容的落盘与留存。
- **⚠️ 权限较多、涉及系统声音采集**：桌面端可能涉及屏幕 / 声音采集与麦克风权限；Linux（Wayland）与各平台的采集方式差异较大，README 指向 `docs/usage.zh-CN.md`，**具体权限行为我未实测**。
- **⚠️ 多语言社区项目、更新快**：功能在多平台间存在差异（如"只听指定应用声音"仅 macOS / Windows 11），升级前建议先确认所用平台的能力矩阵。

## 什么时候会再看

- 想免费（BYOK）给外语视频 / 直播 / 网课叠加**实时翻译字幕**、又不想为字幕软件买会员时
- 想参考"**Tauri 桌面端 + 外部识别 / 翻译服务**"的实时字幕工程做法，或想对比本地方案与云方案时
- 想对照其他"字幕 / 语音 / 翻译"类工具时（见"相关笔记"）

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [pinyin-annotator](pinyin-annotator-给中文文章批量加拼音的离线网页工具.md)：同为"**面向语言 / 阅读的本地优先工具**"——那边把**中文文章**标注拼音、**纯前端完全离线**，这边把**外语语音**实时译成字幕、**默认走云服务**，可对照"**离线优先**"与"**BYOK 云服务**"两条路线。
- [1zimu](1zimu-一字幕浏览器扩展.md)：同为"**给内容叠加字幕**"的工具（那边是浏览器扩展的方向），可对照桌面端与浏览器扩展两种形态。
- [VoiceStudio](VoiceStudio-全本地运行的AI语音工作室与ElevenLabs替代.md)：同为"**语音类本地优先工具**"，可对照"实时识别 / 翻译"与"语音生成 / 克隆"两个方向。

## 参考来源

- GitHub 仓库：<https://github.com/yuxino/Mimi>
- 官网：<https://mimi.yuxino.cn/>
- 发布页：<https://github.com/yuxino/Mimi/releases>
- 元数据来源：ungh.cc（`repos` / `releases` / `files`）与 shields.io 徽章，均于 2026-11-24 核验
