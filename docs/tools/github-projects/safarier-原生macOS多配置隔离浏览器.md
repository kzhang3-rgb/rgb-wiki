# Safarier：原生 macOS 多配置隔离浏览器

> 记录一个用 Apple 真实 WebKit 引擎做多配置隔离、并把 sing-box 代理直接内置进浏览器的 macOS 工具：它走的是"不注入脚本、靠系统原生隐私防护"的路线，而不是改版 Chrome 的指纹伪装；但仓库无许可证、集成 sing-box 涉网络合规、且 macOS 专属需自签，使用前需先确认边界。目前只读了仓库文档与元数据，未安装、未运行。

- 状态：草稿
- 最近核验：2026-11-27（阅读仓库 README.md（14,014 B）与文件清单（191 文件），以及 ungh 元数据、shields 徽章；首抓文件清单与 Release 列表失败，以下数据来自后续补抓。未安装、未运行、未编译、未审计 Swift 源码）
- 适用范围：macOS 14.0+（Sonoma）、macOS 15（Sequoia）及更高，Apple Silicon 与 Intel（Universal）。本笔记不涉及 Windows / Linux。

## 核心结论

**项目自述（事实）**：Safarier 是一个原生 macOS 多配置隔离的 WebKit 浏览器，集成 sing-box 并做"引擎级隐私对齐"。README 称每个窗口都运行在 Apple 原生 WebKit 引擎上，因而对网站呈现的连接特征、渲染引擎与系统行为"就是真实的 macOS Safari"；并称使用 Apple 原生反指纹防护来保护 Canvas、WebGL、Audio 特征，宣称"零注入脚本、零扩展"。它还提供多环境隔离（持久空间与用完即焚的临时私密空间、⌘D 一键克隆）、34 个真实 Mac 机型模拟、内置全协议代理与两跳代理链、以及一个供 AI Agent 驱动的本地 CLI 桥接（并会同步 safarier-browser Skill）。

**我的判断（未经实测）**：相比基于改版 Chrome 的指纹浏览器，"用真 Safari 引擎 + 系统隐私防护"这条路线在原理上不依赖注入脚本，方向上有其独特性；但 README 展示的"低风险"检测截图只是作者单方演示，本笔记未做任何独立验证。内置 sing-box 与 fail-closed 的两跳链，理论上能减小直连泄漏面，但"零泄漏"仍是项目自述。仓库无许可证这一条，对二次分发与商用是实打实的限制。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | Cd1s/safarier |
| 自述 | Native macOS multi-profile isolated WebKit browser with sing-box integration and engine-level privacy alignment |
| 许可证 | 无（未随仓库提供 LICENSE 文件，191 文件清单中确认无许可证文件；shields 徽章显示 "not specified"）——默认保留一切权利 |
| 技术栈 | Swift（Package.swift / SwiftPM 工程）+ Apple WebKit，少量 Objective-C 桥接（SFRRuntime.m） |
| 主语言占比 | 96.6%（shields；未注明具体语言） |
| 平台 | macOS 14.0+ / 15 及更高；Apple Silicon 与 Intel（Universal） |
| 默认分支 | main |
| 关注度 | ungh：310 Star / 94 Fork / 1 watcher；shields：427 Star / 139 Fork（2026-11-27 快照，两源不一致，此处并存不取舍） |
| 维护状态 | 创建 2026-10-24、最近推送 2026-10-31、最近更新 2026-11-03；191 文件；13 个 Release（最新 v1.5.1）；1 个开放 Issue；贡献者 11 |
| 获取方式 | 按 URL 添加的 Homebrew tap（非官方 homebrew-cask 仓库），或 GitHub Releases 的 zip（arm64 / x86_64 / universal） |

## 功能与形态

- **真实引擎路线**：每个环境跑在该系统 WebKit 引擎上，配合 Safari 私密浏览级别的反指纹防护处理 Canvas / WebGL / Audio 特征，宣称不需要注入脚本或扩展。
- **账号隔离**：每个环境独立进程与独立存储空间，Cookie、登录态、本地存储、缓存与代理路由互不串；支持持久空间与关闭即清空的临时私密空间，⌘D 一键克隆环境。
- **启动标签列表**：每个环境可配置多个 URL、排序、单独暂停而不删除，启用项在单窗口按序打开。
- **机型与区域模拟**：内置 34 个真实 Mac 机型（含 Retina 比例、P3 广色域与 HDR 显示特征）；启动时检测代理出口区域与时区，自动语言随之匹配（手配优先级更高）。
- **字体隔离**：默认开启，屏蔽第三方字体并按生效语言过滤内置与已下载的 CJK 字体。
- **内置全协议代理**：无需外部代理客户端，支持粘贴订阅 URL 或节点链接（VLESS / Reality、VMess、Trojan、Shadowsocks / SS2022、AnyTLS、SOCKS5、HTTP）；Clash YAML 订阅与本地文件还支持 Mieru、Hysteria2（含端口跳跃），但只导入节点，不应用 Clash 的 DNS、规则与监听。
- **两跳代理链**：可为 SOCKS5 / HTTP 出口指定上游（已存代理、订阅节点或自定义 sing-box outbound），当前版本覆盖 TCP 浏览且固定两跳。
- **Fail-closed 代理**：项目称代理断开时立即停止加载、绝不回退到本地真实 IP。
- **面向 AI Agent**：提供仅限本机属主的 CLI 桥接（语义快照、表单填充、OTP 输入、原生坐标点击、截图、标签管理等），会同步 safarier-browser Skill；项目明说不含 CAPTCHA 求解器，坐标点击不保证被站点接受。
- **签名与分发**：应用为 ad-hoc 签名，未经 Apple Developer ID 签名与公证，因此经由本仓库的 Homebrew tap 分发。

## 使用前需要注意

- **⚠️ 无许可证，默认保留一切权利**：仓库未提供任何许可证文件（191 文件清单中确认无 LICENSE），shields 显示 "not specified"。这意味着默认保留一切权利，二次分发、修改或商用前需先取得作者授权。
- **⚠️ 集成 sing-box，涉及代理与网络边界**：应用内置 sing-box（上游 SagerNet/sing-box，GPL-3.0-or-later）做多协议代理路由，并支持订阅、节点与两跳链。代理的使用受当地法律法规与目标网站服务条款约束，请自行确认合规与网络边界。
- **⚠️ macOS 专属，需自签/自构建**：仅支持 macOS 14+；应用为 ad-hoc 签名、未公证，官方经"按 URL 添加的 Homebrew tap"或 Releases 的 zip 分发，首次启动可能需手动执行 `xattr -dr com.apple.quarantine` 去除隔离标记。
- **⚠️ 两源关注度不一致**：ungh 为 310 Star / 94 Fork / 1 watcher，shields 为 427 Star / 139 Fork（2026-11-27 快照），两者不一致，此处并存，不做取舍。
- **⚠️ "零泄漏 / 低风险"为项目自述**：README 称每个环境严格走指定节点、断线即停不回退本地 IP，并展示"低风险"指纹检测截图；这些均为项目单方陈述，本笔记未实测。

## 什么时候会再看

- 需要在 macOS 上并排跑多个相互隔离的账号，且希望用系统原生 Safari 引擎而非改版 Chrome 时。
- 想研究"用真实引擎 + 系统隐私防护替代注入式指纹伪装"这条技术路线时。
- 需要在一个浏览器内直接接入 sing-box 多协议订阅与两跳代理链时。
- 待其补齐许可证，或对其代理合规与"零泄漏"结论有独立验证后，再重新评估。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同为"多账号环境隔离"主题**：[CCBaga](CCBaga-Claude身份与浏览器环境管理工具.md)——它管的是本地身份与浏览器环境读数校验，本篇管的是用真实 Safari 引擎跑多环境；一个偏"身份与环境读数"，一个偏"隔离的浏览器本体"。
- **同为"多账号隔离 + 网络出口"主题**：[claude-switcher](claude-switcher-Fail-Closed账号环境管理器.md)——它把 14 项环境审计做成启动前硬门禁并用进程级 Kill-Switch 兜底，本篇则把 fail-closed 的"断线不回退"做进浏览器代理层。
- **同为"sing-box 客户端"主题**：[B-box](B-box-基于sing-box换Flutter新界面的安卓客户端.md)——那是安卓上的 sing-box 非官方客户端，本篇是把 sing-box 作为内置代理内核的 macOS 浏览器，可对照二者的代理内核用法与合规边界。
- **同为"多环境隔离的浏览器"但引擎与许可不同**：[swell](swell-基于Gecko的隔离空间浏览器.md)——那是基于 **Gecko / Firefox** 在同一窗口内做**多 space 隔离**（MPL-2.0、alpha）；本篇基于 **Apple 原生 WebKit** 做**多配置隔离**并内置 sing-box 代理（无许可证）。可对照"**隔离浏览器本体**"的两种引擎与许可路线。

## 参考来源

- 项目自述（description）与仓库 README.md（14,014 B）、README.zh-CN.md、CONTRIBUTING.md（仓库 Cd1s/safarier，main 分支）。
- 仓库文件清单（191 文件）及 .github/、scripts/、Sources/、Tests/、docs/ 目录内容。
- ungh 元数据与 shields 徽章（Star / Fork / watcher / 许可证 / 主语言 / Issue / 贡献者 / 创建与推送时间）。
- sing-box 上游项目（SagerNet/sing-box，GPL-3.0-or-later）。
- 社区：https://linux.do

以上信息核验于 2026-11-27。
