# PhoneBox：把旧 Android 手机变成电脑桌面副屏与触控面板

> 让闲置 Android 手机（5+）通过 USB 或配对 Wi-Fi 变成 Windows/Linux/macOS 的桌面面板：显示 PC 状态、AI 编码额度/会话、媒体、智能家居与自动化，或当触控面板。README 称 160+ 组件、35 模板、25 种语言，免 root/账号/云；但项目 7 周 20k Star、222 贡献者、每日多版，安全与稳定性未经独立审计。

- 状态：草稿
- 最近核验：2026-12-29（读 `main` 分支 `README.md` 前段（22,722 字符）与语言列表、ungh 文件清单（1,646 项）、Release 与元数据；**未下载桌面 Agent/APK、未连接手机、未配对 USB/Wi-Fi、未显示任何 PC 或 AI 数据**）
- 适用范围：Android 5+ 手机作面板；桌面 Agent 为 Windows/Linux/macOS（README 徽章 .NET 10）；iOS 目录 47 项存在但 README 摘要未列为主推

## 核心结论

- **它是什么**：`ersinkoc/phonebox` 把旧 Android 手机变成电脑的桌面面板/触控控制台；README 副标题称 “PC stats, AI coding sessions, music and touch controls over USB or Wi-Fi. Windows, Linux and macOS. No root, PhoneBox account or cloud service required.” 描述还写 **160+ widgets、35 templates**，覆盖 PC 状态、AI 编码额度与会话、媒体、智能家居与自动化，25 种语言。
- **项目热度与体量**：ungh **20,399 Star / 1,939 Fork / 69 关注**；shields **21k / 2k Fork / 2 open Issue / 222 contributors / MIT / 顶层语言 46.3% / last_commit today**；创建 2026-11-07，2026-12-28 更新与推送；**1,646 项文件**（`.cs` 600、`.js` 399、`.yaml` 222、`.kt` 67、`.md` 65、`.xml` 62、`.png` 54、`.swift` 31），`agent/` 646、`tools/` 299、`android/` 289、`packaging/` 225、`docs/` 99、`ios/` 47。
- **发布节奏**：**30 个 Release（ungh 截断）**，最新 `v0.13.7`（2026-12-29，12 个附件 4.89–59.7 MB 不等，含 Windows/Linux/macOS 包与 Android APK），`v0.13.6`（12-28）、`v0.13.5`（12-27）紧邻；3 天内多版、版本仍 0.x，说明仍在高频迭代。README 指向 GitHub Pages 在线 Demo、最新下载与 Quick start。
- **文档与许可证**：`README.md` 22,722 字符 + `README_copilot.md` 20,184 字符；语言列表含 English、Türkçe、Deutsch、Français、Español、Italiano、Português、Português (Brasil)、Română、Nederlands、Polski、Русский、Ελληνικά、Tiếng Việt、中文（简体/繁體）、日本語、한국어、Bahasa Indonesia、ไทย、Українська、हिन्दी、Čeština、العربية、فارسی；根目录 `LICENSE`（MIT）。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [ersinkoc/phonebox](https://github.com/ersinkoc/phonebox) |
| GitHub 描述 | Turn an old Android phone into a desk panel and touch control deck for Windows, Linux and macOS: over 160 widgets and 35 templates for PC stats, AI coding quotas and sessions, media, smart home and automation, in 25 languages. USB or paired Wi-Fi; no root, no account, no cloud. |
| 许可 | **MIT**（根目录 `LICENSE`；README 徽章一致） |
| 主语言 | C#（`.cs` 600）、JavaScript（`.js` 399）、Kotlin（`.kt` 67）、Swift（`.swift` 31）；shields 顶层语言 46.3% |
| 统计（ungh） | **20,399 Star / 1,939 Fork / 69 关注**；shields：**21k Star / 2k Fork / 2 open Issue / 222 contributors** |
| 创建 / 更新 / 推送 | **2026-11-07T16:45:16Z / 2026-12-28T06:09:23Z / 2026-12-28T01:15:47Z** |
| 默认分支 / Release | `main`；**30 个 Release（ungh 截断）**，最新 `v0.13.7`（2026-12-29），v0.13.6（12-28）、v0.13.5（12-27）在前 |
| 文件清单 | **1,646 项（ungh 下界）**：`agent/`（646）、`tools/`（299）、`android/`（289）、`packaging/`（225）、`docs/`（99）、`ios/`（47）、`.github/`（15）、根目录 13、`scripts/`（8）、`extras/`（3）、`.wrongstack/`（1）、`bucket/`（1）；另有 `.yaml` 222、`.md` 65、`.xml` 62、`.png` 54 |
| 平台徽章 | Windows · Linux · macOS / .NET 10；Android 5+；README 有 Build status、latest release、MIT 徽章 |

## 功能与形态

**（一）桌面面板 + 触控副屏。** 桌面 Agent 采集 PC 状态、AI 编码会话/额度、媒体、智能家居/自动化信息并推送到旧手机；手机端显示组件/模板并回传触控操作。README 的 Quick start 是“装桌面 Agent → 连接手机（USB 或配对 Wi-Fi）→ 自定义页面”；它卖点是零 root、零 PhoneBox 账号、零云服务。

**（二）组件、模板和多语言。** 描述称 160+ widgets、35 templates；页面与模板可按场景拼装（系统监控、AI 编码配额/会话、媒体控制、智能家居与自动化）。`docs/` 99 项与 25 语言 README 说明国际化投入大；但“160+”“35 模板”只在描述/README，未逐项核验。

**（三）多端技术栈。** `agent/` 646 项用于 C# 桌面 Agent（.NET 10）；`android/` 289 项 Kotlin；`ios/` 47 项 Swift（是否正式支持未在摘要确认）；`tools/` 299 与 `.yaml` 222 可能是生成器/组件定义/测试，`packaging/` 225 打包；大仓库但文件类型表明不少是自动生成代码/配置（未证实）。

**（四）发布与演示。** README 有 GitHub Pages Live Demo、Windows installer、Quick start；`v0.13.7` 当日发布 11+ 个超过 50 MB 的平台包与一个 4.89 MB Android APK；因 0.x 快速迭代，安装前看清对应 OS/架构与校验。

## 使用前需要注意

- **⚠️ 本地网络不等于天然安全**：USB 或配对 Wi-Fi 会建立桌面 Agent 与手机的本地连接；“无云”是 README 声明，但配对认证、传输加密、局域网内其他主机能否连接/控制、手机丢失后会话是否失效都需审查。不要把管理端口暴露到公网，Wi-Fi 用隔离 SSID。
- **⚠️ 显示敏感信息的面板风险**：PC 状态、AI 编码额度与会话可能包含项目名、模型用量、提示/输出摘要；在共享空间或旧手机（可能无锁屏/系统过旧）上显示需限制内容；智能家居/触控动作还可能触发设备控制。
- **⚠️ 官方 Cloud 声明与外部依赖**：README 说无需 PhoneBox 账号/云；但某些组件（媒体、智能家居、AI 额度）可能需本地服务、API key 或 OAuth，数据会流向对应第三方，不能把整个 App 当“零数据外发”。
- **⚠️ 项目极新、发布极快、供应链风险**：7 周 20k Star、222 contributors、3 天多版、30 Releases、1,646 文件，可能大量自动生成/外部贡献；下载 50 MB 级安装包/APK 需核对发布者、签名、SHA256，避免第三方转载。`.wrongstack/`、`bucket/` 等杂项目录值得维护质量关注。
- **⚠️ 旧手机与平台限制**：Android 5+ 老设备的 WebView/浏览器/电池管理与网络稳定性差异大；旧手机长期插电可能鼓包，需限充/散热；.NET 10 与 iOS 47 文件的支持范围未实测。
- **⚠️ 未实测**：未下载安装程序、未运行桌面 Agent、未连接手机、未验证组件/模板数量、延迟、隐私或稳定性。

## 什么时候会再看

- 想利用闲置 Android 手机做 PC 监控/AI 编码状态/智能家居/媒体触控副屏时。
- 参考“桌面 Agent + 手机前端 + USB/WiFi 本地配对 + 组件/模板系统”的跨端架构时。
- 评估免 root/免账号本地面板与云面板在隐私、安全、更新频率上的权衡时。

## 相关笔记

- [返回 GitHub 项目收藏索引](README.md)
- [BB Cast：局域网给 Android TV 推装 APK 与远程输入遥控](BB-Cast-局域网给Android-TV推送安装APK与远程输入遥控.md)——同样把旧/闲置 Android 设备再利用，PhoneBox 把旧手机变成 PC 副屏/触控面板，BB Cast 让 Android TV 通过局域网网页接受 APK 推装与手机遥控；都需关注本地网络控制面的访问安全。

## 参考来源

- [ersinkoc/phonebox（GitHub）](https://github.com/ersinkoc/phonebox)
- [项目 README](https://github.com/ersinkoc/phonebox/blob/main/README.md)
- [在线 Demo](https://ersinkoc.github.io/phonebox/)
- [ungh.cc 仓库元数据](https://ungh.cc/repos/ersinkoc/phonebox)

> 核验说明：以上基于 2026-12-29 的 README 前段、文件清单、Release 与 ungh / shields 快照；未下载、未连接设备、未实测组件与网络边界，功能、隐私与安全性均未独立验证。
