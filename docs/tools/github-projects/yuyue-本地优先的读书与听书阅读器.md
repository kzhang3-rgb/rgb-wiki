# yuyue（语阅）：本地优先的读书与听书阅读器

> 一个主张"书和笔记只留在你自己设备上"的本地阅读器：支持 EPUB / PDF / TXT / MOBI / AZW3，能读能听能记；Mac、Windows、Android、iPhone、iPad 五端原生界面，共用一套 Rust 核心；同步走你自己的 iCloud Drive 或 WebDAV，不依赖任何账号体系。

- 状态：草稿
- 最近核验：2026-12-01（阅读 `main` 分支 `README.md`（约 10 KB）、`LICENSE` 头部、文件清单（1156 项）、Release 列表（ungh 返回 12 条）及 ungh / shields 元数据；**未下载、未安装、未在任一平台运行、未复现朗读 / 同步 / AI 书伴等功能**）
- 适用范围：想找**不注册账号、书籍与笔记留本地**的跨平台阅读 / 听书工具，或想参考"Rust 核心 + 各端原生界面"的多端工程做法。许可 **GPL-3.0**（强 copyleft）。

## 核心结论

**一句话定位（README 自述）**：`读书、听书的本地阅读器，支持 Mac、Windows、Android、iPhone 和 iPad。没有账号，不用登录，书和笔记都留在你自己的设备上。`；README 明示"**不做账号、书城、广告和推荐流**"。

**事实：**

1. **本地优先、无账号体系**：书、进度、笔记默认留在本机或你自己的网盘；同步用**你自己的 iCloud Drive 或 WebDAV**（坚果云、群晖、Nextcloud 等），README 称冲突时**交给用户选择、不偷偷覆盖**，并可整库备份成 `.yuyue` 快照。

2. **阅读能力**：支持 **EPUB / PDF / TXT / MOBI / AZW3**，多纸张主题与日夜模式；可用**局域网 Wi-Fi 传书**，也可连 **OPDS / WebDAV 书库**（Calibre、Kavita、Komga）。

3. **"读着听、听着读"**：点哪句从哪句朗读、高亮跟读、自动翻页；语音来源包括**本机离线语音（含声音克隆）**、**免 Key 的微软在线语音**与**系统声音**，另有双语播客与有声书。目标是"听到一半拿起来看，正好停在同一行"。

4. **笔记与回顾**：划线、写想法、今日回顾、**年度阅读热力图**与书摘卡片；可导出 **Markdown / EPUB / CSV**，或直接发到 **Obsidian / Notion / flomo / Anki**。

5. **读外文原著**：点词查释义、整句翻译，支持原文 / 双语对照 / 仅译文切换；可导入 **MDict 词典**，带生词本与四六级、雅思、GRE 难词注释。

6. **"不剧透"的 AI 书伴**：可接 **Apple 智能**、本机 **Ollama / LM Studio**，或自备 **DeepSeek / OpenAI / Claude** 等 API；README 称其"只根据已读部分回答、每句都能点回原文"，并会在隔天打开时给"前情提要"。

7. **工程结构是"共享核心 + 各端原生"**：**Rust 共用核心**（导入整理、断句、进度、同步）＋ **TypeScript 书页**（跑在系统 WebView 里排字与高亮）＋ 各端界面分别用 **SwiftUI（iPhone/iPad/Mac）**、**Kotlin + Jetpack Compose（Android）**、**WinUI 3 / C#（Windows）**；设计参数统一生成，跨端一致性靠共享用例与 Midscene 端到端测试对齐。仓库 **1156 个文件**、**12 个 Release**（最新 `v0.1.10`）。

**判断（个人看法，未验证）**：它的取舍很清楚——**放弃账号与云同步的便利，换取"数据归你 + 无广告无推荐"**，并把"读 / 听 / 记"三件事对齐到同一句话上，这是电子书阅读器里比较少见的完整度。真正的风险在**分发方式**：不上架、无商业代码签名证书，意味着 macOS / Windows 首次安装要手动放行、iOS 要自行侧载（免费签名 7 天过期），对普通用户门槛不低；且项目**很新**（2026-11 创建，`v0.1.x`），功能与稳定性都在早期。

## 项目信息

| 项 | 值 |
| --- | --- |
| 仓库 | [inokoru/yuyue](https://github.com/inokoru/yuyue) |
| 描述 | 读书、听书的本地阅读器，支持 Mac、Windows、Android、iPhone 和 iPad。没有账号，不用登录，书和笔记都留在你自己的设备上。 |
| 许可 | **GPL-3.0**（`LICENSE`；第三方组件与模型许可见 `NOTICE`） |
| 主语言 | **Swift**（shields `languages/top` 34.8%；实际为 Rust 核心 + TypeScript 书页 + Swift / Kotlin / C# 多端） |
| 关注度 | ungh **101 Star / 1 关注 / 10 Fork**；shields **103 / 10**、**15 open Issue、4 贡献者**（2026-12-01 快照） |
| 时间 | **2026-11-23 创建**；`pushedAt` **2026-11-30**；`updatedAt` **2026-12-01** |
| 默认分支 | `main` |
| Release | **12**（ungh 返回全部），最新 **`v0.1.10`** |
| 文件数 | **1156** |
| 支持平台 | macOS 14+（Apple 芯片 / Intel）· Windows 10 1809+ / 11（x64 / ARM64）· Android 8.0+ · iOS 17+（侧载）；Linux 桌面端仅在路线图 |
| 国内镜像 | <https://cnb.cool/inokoru/yuyue/-/releases> |

## 功能与形态

- **阅读**：EPUB / PDF / TXT / MOBI / AZW3；多纸张与日夜模式；局域网 Wi-Fi 传书；OPDS / WebDAV 书库（Calibre / Kavita / Komga）。
- **听书**：点句朗读、高亮跟读、自动翻页；本机离线语音（含声音克隆）· 免 Key 微软在线语音 · 系统声音；双语播客与有声书。
- **笔记**：划线 / 想法 / 今日回顾 / 年度热力图 / 书摘卡片；导出 Markdown / EPUB / CSV；发到 Obsidian / Notion / flomo / Anki。
- **外文**：点词释义、整句翻译、双语对照；MDict 词典、生词本、考试难词注释。
- **AI 书伴**：Apple 智能 / 本机 Ollama·LM Studio / 自备云端 API；只据已读部分回答、答案可点回原文。
- **同步**：自备 iCloud Drive 或 WebDAV；冲突交给用户；整库 `.yuyue` 快照。
- **分发**：不上应用商店；国内镜像 + GitHub Releases；Mac / Windows / Android 可直接下载安装并支持应用内检查更新，iPhone / iPad 为未签名 `.ipa`（进阶用户自行侧载）。

## 使用前需要注意

- **⚠️ GPL-3.0（强 copyleft）**：修改 / 再分发需遵守 GPL v3 义务；商用集成前逐条读 `LICENSE` 与 `NOTICE`。
- **⚠️ 不上架、无商业代码签名证书**：macOS 首次打开需到"隐私与安全性"手动放行，Windows 首次运行可能触发 SmartScreen"仍要运行"，属预期行为而非异常。
- **⚠️ iPhone / iPad 需自行侧载**：官方只提供**未签名 `.ipa`**，需配合第三方工具（README 推荐 Impactor）与**你自己的 Apple ID** 签名；免费 Apple ID 签名的应用 **7 天后过期**、需开启开发者模式、需连接电脑，且**苹果随时可能调整侧载机制**——README 明说"无法保证此方式长期可用"。
- **⚠️ 默认开启匿名使用统计**：README 称默认收集**匿名功能使用统计**，**不收集书名、笔记、划线与搜索词**，可在「关于」页关闭；介意者请先关。
- **⚠️ 用 AI 书伴时内容会离开本机**：接 Apple 智能或云端 API 时，相关文本会发往对应服务；若在意外流，改用本机 Ollama / LM Studio。
- **⚠️ 敏感凭据的存放**：README 称 API Key 与网盘密码在 macOS 存于 App 沙盒的本机权限文件、Windows 用 **DPAPI**（当前用户范围）加密，**均不进同步、不进快照**。
- **⚠️ 项目很新、仍在早期**：**2026-11-23 创建**、版本号 `v0.1.x`、**15 个 open Issue**、4 位贡献者；Linux 桌面端只在路线图。功能与稳定性可能快速变化。
- **⚠️ 关注度为文档核验**：ungh 101 Star vs shields 103，两源接近；**未下载、未安装、未运行、未复现**任何朗读 / 同步 / AI 功能。

## 什么时候会再看

- 需要一款**不注册账号、书与笔记留本地**的跨平台阅读 / 听书工具时。
- 想参考"**Rust 共享核心 + 各端原生 UI（SwiftUI / Compose / WinUI）+ WebView 书页**"的多端工程做法时。
- 想对照"**自备 iCloud / WebDAV 同步**"与"**官方云账号同步**"两种数据归属方案的取舍时。
- 关注"**不上架、纯侧载分发**"这类项目的安装门槛与合规写法时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同为"跨平台开源电子书阅读器"，最直接的同位对照**：[modureader：跨平台开源的电子书与 PDF 阅读器](modureader-跨平台开源的电子书与PDF阅读器.md)——两者都做 EPUB / PDF 多端阅读；差异在：本篇额外整合了**听书（TTS 含声音克隆）+ 笔记导出 + AI 书伴 + 自备网盘同步**，且用 **Rust 核心 + 各端原生 UI**。可对照"**阅读器**"与"**读听记一体 + 本地优先**"两种定位。
- **同为"把书读成声音"的方向**：[abts：把 B 站当有声书库的安卓听书播放器](abts-把B站当有声书库的安卓听书播放器.md)——那是把 B 站内容当**有声书源**的安卓播放器；本篇是**本地书库**上的"读着听、听着读"。可对照"**在线内容当书源**"与"**本地文件 + 同步**"两条路线。
- **EPUB 处理的下游近邻**：[epublib：读写 EPUB 的 Java 库](epublib-读写EPUB的Java库.md)——那是可嵌入的 **EPUB 读写库**（JVM）；本篇是**面向最终用户的多端应用**（自带 Rust 核心）。可对照"**库**"与"**应用**"，以及 EPUB 支持在不同技术栈里的落法。
- **听书语音的能力来源**：[Qwen3-TTS：阿里开源的端到端语音生成与克隆模型](Qwen3-TTS-阿里开源的端到端语音生成与克隆模型.md)——本篇的本机离线语音**含声音克隆**；那篇是开源 TTS / 克隆模型。可对照"**应用内置的语音能力**"与"**底层语音模型**"。

## 参考来源

- 项目仓库与 README（中文，约 10 KB）：https://github.com/inokoru/yuyue
- 许可（GPL-3.0）：https://github.com/inokoru/yuyue/blob/main/LICENSE
- 第三方组件与模型许可（NOTICE）：https://github.com/inokoru/yuyue/blob/main/NOTICE
- 路线图：https://github.com/inokoru/yuyue/blob/main/ROADMAP.md
- 多端一致性工程架构：https://github.com/inokoru/yuyue/blob/main/docs/dev/multi-platform-architecture.md
- 国内镜像（Release）：https://cnb.cool/inokoru/yuyue/-/releases
- 元数据（Star / Fork / Watcher / 创建与推送时间 / 默认分支 / Release 列表 / 文件清单）：ungh.cc `repos`、`releases`、`files` 接口，2026-12-01

以上信息核验于 2026-12-01，仅阅读仓库文档与元数据，未下载安装、未在任何平台运行、未复现任何功能。
