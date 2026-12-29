# Ely Office：用 Rust 与 GPUI 写的离线优先七合一办公套件

> 一个安装包带七个桌面应用：文档、表格、幻灯片、PDF、邮件、Git、Markdown；Rust + GPUI 原生界面，文档引擎跑在独立 worker 进程，文件留在本地，无账号/无云同步。MIT、2.3k★、21 Release；但 Office 格式兼容靠 LibreOfficeKit/MuPDF/Tesseract 等上游，安装包 400–840 MB，0.1.x 迭代极快且 11 位贡献者。

- 状态：草稿
- 最近核验：2026-12-29（读 `main` 分支 `README.md` 前段（15,160 字符）、`README.zh-CN.md` 文件信息、`Cargo.toml` 摘录、ungh 文件清单（6,136 项）、Release 与元数据；**未下载 400+ MB 安装包、未安装、未打开 DOCX/XLSX/PPTX/PDF/邮件、未测兼容性/内存/离线行为**）
- 适用范围：README 称 macOS、Windows、Linux 三平台打包；Rust workspace edition 2024、rust-version 1.100（构建门槛）；桌面应用使用，非 Web SaaS

## 核心结论

- **它是什么**：`ELY-Open-Source/ElyOffice` 自称 “offline-first desktop office suite written in Rust and GPUI”；一套安装包含 **七个应用**，强调文件留在用户目录、无账号/无云服务/不强制同步，原生速度、低开销，文档引擎放在隔离 worker 进程里保持 UI 响应。
- **七个应用（README At a glance）**：ElyDoc（DOCX/ODT，LibreOfficeKit）、ElyTable（XLSX/ODS/CSV，公式/筛选/透视表/图表，LibreOfficeKit）、ElyShow（PPTX/ODP，动画/演讲者视图/倒计时/记分牌，LibreOfficeKit + 系统媒体）、ElyPDF（MuPDF + Tesseract，阅读/批注/签名/填表/扫描件 OCR 搜索）、ElyMail（Gmail/Outlook/iCloud/IMAP/POP3，摘录截断）、以及 Git 客户端与 Markdown 编辑器（README 口号含 Git 和 Markdown）。
- **热度与工程**：ungh **2,214 Star / 119 Fork / 7 关注**；shields **2.3k Star / 120 Fork / 8 open Issue / 11 contributors / MIT / 顶层语言 75.3% / last_commit=last sunday / created=october**；创建 2026-10-19，2026-12-26 更新与推送；**6,136 项文件**（`.md` 2,445、`.rs` 1,736、`.json` 318、`.js` 290、`.patch` 249、`.py` 214、`.sh` 167、`.eml` 108），`tasks/` 2,278、`crates/` 996、`site/` 793、`vendor/` 601、`apps/` 588、`tests/` 331、`patches/` 250、`docs/` 88、`assets/` 75、`packaging/` 62、`scripts/` 34、根 18、`.github/` 18、`examples/` 2。
- **发布与版本**：**21 个 Release**，最新 `v0.1.22`（2026-12-19，Ely Office 0.1.22），`v0.1.21`（12-12）、`v0.1.20`（12-07）在前；每版十余个资产，既有 88–250 B 的小文件（校验/元数据/签名等，README 未在摘录说明），也有 **423–842 MB** 的大安装包，下载量数百至数千；`Cargo.toml` workspace version **0.1.23**，高于最新 Release 0.1.22，说明 main 已领先一版。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [ELY-Open-Source/ElyOffice](https://github.com/ELY-Open-Source/ElyOffice) |
| GitHub 描述 | Ely Office: offline-first desktop apps in Rust and GPUI |
| 许可 | **MIT**（根 `LICENSE`、README 徽章、Cargo `license = "MIT"`）；但 `engines`/`vendor` 中 LibreOfficeKit、MuPDF、Tesseract 等上游有各自许可，需一并遵守 |
| 主语言 | Rust（`.rs` 1,736；shields 顶层语言 75.3%），另有 JS、Python、Shell 与大量 Markdown |
| 统计（ungh） | **2,214 Star / 119 Fork / 7 关注**；shields：**2.3k Star / 120 Fork / 8 open Issue / 11 contributors** |
| 创建 / 更新 / 推送 | **2026-10-19T23:04:42Z / 2026-12-26T04:38:23Z / 2026-12-26T07:25:24Z** |
| 默认分支 / Release | `main`；**21 个 Release**，最新 `v0.1.22`（2026-12-19），v0.1.21（12-12）、v0.1.20（12-07）在前 |
| 文件清单 | **6,136 项（ungh 下界）**：`tasks/`（2,278）、`crates/`（996）、`site/`（793）、`vendor/`（601）、`apps/`（588）、`tests/`（331）、`patches/`（250）、`docs/`（88）、`assets/`（75）、`packaging/`（62）、`scripts/`（34）、根 18、`.github/`（18）、`examples/`（2） |
| 清单/文档 | `README.md` 15,160 字符、`README.zh-CN.md` 11,649 字符；`LICENSE`；`Cargo.toml`（workspace resolver 3，members `apps/*`/`crates/*`，exclude `engines`/`reference`/`vendor`，version 0.1.23，edition 2024，rust-version 1.100，publish=false）；`docs/help.md`、`CONTRIBUTING.md`；官网 office.elygpui.com |

## 功能与形态

**（一）七合一桌面套件。** ElyDoc 文档、ElyTable 表格、ElyShow 演示、ElyPDF、ElyMail、Git、Markdown 共用一个安装包与 GPUI 壳，支持 macOS/Windows/Linux；核心卖点是离线、本地文件、无账号/云同步/强制登录。UI 截图与站点 site/ 793 项、官网下载与总下载量动态徽章。

**（二）复用成熟文档引擎。** 文档/表格/演示由 LibreOfficeKit 做 DOCX/ODT/XLSX/ODS/PPTP/ODP 解析渲染与保存；PDF 用 MuPDF，OCR 用 Tesseract；ElyShow 另有原生系统媒体；邮件连接 Gmail/Outlook/iCloud/IMAP/POP3；`engines`/`reference`/`vendor` 独立于 Rust workspace，带大量 `patches/`（250）与 `vendor/`（601）适配上游、构建打包。这解释了体积（安装包 400–840 MB）与“兼容现有 Office 格式但不从零造格式引擎”的工程路线。

**（三）进程隔离与性能主张。** README 称文档引擎跑在隔离 worker 进程，使编辑、保存、滚动时 UI 保持响应；Rust + GPUI 原生渲染主打低开销/原生速度。worker 隔离可降低崩溃连带与阻塞，但是否为安全沙箱（对恶意文档）README 未说明，需审计。

**（四）仓库工作流特征。** `tasks/` 2,278、`site/` 793、`patches/` 250、`.md` 2,445、`.eml` 108 很突出，像是以任务/规格/补丁驱动开发并内置邮件样本/测试；`crates/` 996、`apps/` 588、`tests/` 331 是主要代码。Cargo workspace 依赖含 `ely-gpui-component` Git 依赖（README 摘录截断），构建需 Rust 1.100、可能拉取 Git 依赖与 vendored 引擎，复现门槛不低。

## 使用前需要注意

- **⚠️ 安装包巨大且上游许可分层**：Release 安装包 423–842 MB、平台多；仓库 MIT 只覆盖 Ely 自有代码，LibreOfficeKit（MPL/LGPL 等）、MuPDF（AGPL/商业双许可是常见模式，具体版本需核对）、Tesseract（Apache-2.0）与字体/邮件组件/第三方依赖有各自许可与分发义务；商用/再分发前要逐项审计。
- **⚠️ 0.1.x 极早期 + 版本漂移**：2026-10-19 创建，约 2 个月 21 个 Release，11 贡献者、8 open Issue、6,136 文件；Cargo 0.1.23 领先 Release 0.1.22；`tasks/` 2,278 显示开发任务驱动但 README 未给稳定版承诺；不要用于不可替代的重要文档的唯一副本。
- **⚠️ Office 兼容不等于 Microsoft Office 等价**：DOCX/XLSX/PPTX 通过 LibreOfficeKit 转换/渲染，复杂样式、宏、ActiveX、公式、图表、字体替换、修订/批注、动画可能不一致或丢格式；保存前备份原文件并用目标 Office 校验；ElyMail 的 Gmail/Outlook/iCloud 互操作与 OAuth 支持未验证。
- **⚠️ “离线优先/无云”不是“无网络”**：邮件客户端必然连邮件服务商、Git 需连远端、可能检查更新/下载组件；README 的“无账号、无云、无强制同步”指 Ely 自身不提供云服务，不代表不向第三方发送数据；需核验遥测/更新/邮件凭据存储与网络请求。
- **⚠️ 打开不可信文档/邮件/PDF 的风险**：LibreOfficeKit/MuPDF/Tesseract 等解析复杂二进制与 OCR；恶意文档/邮件/超长扫描件可能触发解析漏洞、内存膨胀或大量 OCR 耗时；worker 进程是否安全沙箱未验证，不要在存有高价值密钥的主环境打开来源不明文件。
- **⚠️ 供应链与构建**：Git 依赖、vendored 上游、`patches/` 250 项、`vendor/` 601 项、发布资产中的 88–250 B 小文件用途未读；下载需从官方 Release/官网并核对；Rust 1.100/edition 2024 构建门槛高。
- **⚠️ 未实测**：未下载/安装、未打开任何文档/PDF/邮件、未测三平台、性能、进程隔离、格式兼容与内存；以上仅基于 README 前段、Cargo.toml 摘录、文件清单与 Release 元数据。

## 什么时候会再看

- 想找离线优先、本地文件、Rust 原生 UI 的轻量办公套件替代/补充时。
- 研究“GPUI 壳 + worker 隔离 + LibreOfficeKit/MuPDF/Tesseract 引擎 + 多平台大安装包”的桌面应用架构时。
- 对比本地优先写作工具（deepwrite/research-workbench）与传统 Office 套件的工程取舍时。

## 相关笔记

- [返回 GitHub 项目收藏索引](README.md)
- [deepwrite：本地优先的 AI 写作 Harness 工作台](deepwrite-本地优先的AI写作Harness工作台.md)
- [research-workbench：本地离线的 AI 论文写作工作台](research-workbench-本地离线的AI论文写作工作台.md)

## 参考来源

- [ELY-Open-Source/ElyOffice（GitHub）](https://github.com/ELY-Open-Source/ElyOffice)
- [项目 README](https://github.com/ELY-Open-Source/ElyOffice/blob/main/README.md)
- [项目 README（简体中文）](https://github.com/ELY-Open-Source/ElyOffice/blob/main/README.zh-CN.md)
- [官网](https://office.elygpui.com)
- [ungh.cc 仓库元数据](https://ungh.cc/repos/ELY-Open-Source/ElyOffice)

> 核验说明：以上基于 2026-12-29 的 README 前段、Cargo.toml 摘录、文件清单、Release 与 ungh / shields 快照；未下载安装或打开文档，兼容性、性能、安全与上游许可均未独立验证。
