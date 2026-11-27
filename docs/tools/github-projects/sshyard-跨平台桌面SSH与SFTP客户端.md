# sshyard：跨平台桌面 SSH 与 SFTP 客户端

> 记录这款用 **Go（mygo 构建）**写的**跨平台桌面 SSH / SFTP 客户端**——把终端、文件管理与 AI 助手收进一个 App；也记下三个使用前要点：**AGPL-3.0**、**Linux 端保存/解锁凭据依赖系统 Secret Service（libsecret ≥ 0.19 + 会话 D-Bus），缺少时需改走本地主密码**、以及**它是个 2026-10 才创建的新项目**。

- 状态：草稿
- 最近核验：2026-11-24（阅读 `main` 分支 `README.md`（英文，约 10.5 KB）与文件清单（1,157 项）、根 `LICENSE`（AGPL-3.0 全文 34,523 字节）、Release 列表（达 ungh 30 条上限）、ungh.cc / shields.io 元数据；**未 clone、未安装、未连接任何主机、未配置任何 AI 提供商**）
- 适用范围：**桌面端 macOS / Windows / Linux**；开发态需 **Go 1.27.3** 与 **mygo**（无需 cgo）；Linux 凭据功能需系统 **Secret Service / libsecret ≥ 0.19**

## 核心结论

**项目自述（事实）**：仓库描述为 `SSHYard is a native desktop SSH / SFTP client for macOS, Windows and Linux, bringing terminals, file management and AI assistance into one app. | SSHYard 是一款跨平台桌面 SSH / SFTP 客户端，支持 macOS、Windows 和 Linux，搭配 AI Agent以及更多工具帮助您提升效率`。

**四个最该记住的点：**

1. **一个 App 里塞了"终端 + 文件管理 + AI 助手 + 主机凭据管理"**：终端支持标签 / 分屏 / 搜索 / 真彩色 / 多种配色与 `.itermcolors` 导入、命令历史补全、SSH 之外还有 **Telnet / 串口 / 本地终端**（Windows 上含 PowerShell / CMD / Git Bash / WSL）；工作区含系统监控、进程、Docker、tmux、snippets、广播命令、会话日志等**可停靠面板**。
2. **SFTP 与终端并排，且能做主机间直传**：目录跟随、服务器无 SFTP 时回退 **SCP**、内建带目录树的标签编辑器、可经 sudo 访问文件、拖拽与文件夹传输（保留权限与修改时间）、**跨服务器复制/粘贴时数据经 App 流式传输不落本地磁盘**，传输队列支持暂停/续传/重试并在传输时保持唤醒。
3. **AI 助手与 Agent 集成**：每个主机可有独立助手（对话按主机保存，工作发生在**远端主机**上）；可接入 AI 提供商，或**本机检测到的 ACP agents（Claude Code、Codex、Grok、Gemini CLI 等）**，支持多选与各自模型/思考档位；并有 **Ask / Review / Full** 三种访问模式；还提供开放 API、**MCP 与 Skill** 让本地 AI Agent 接入（**Agent 访问默认关闭**，一键为 Claude Code / Codex 配置 Skill）。
4. **主机与凭据管理较完整**：可从 SSH config 导入、从 Xshell / MobaXterm / PuTTY 等**十款客户端迁移**、粘贴主机列表、或 `user@host:port` 快速连接；支持密码 / OpenSSH / PEM / PuTTY 密钥、OpenSSH 证书、SSH agent 与免密登录；**本地加密凭据存储**、密钥生成与公钥安装、基于指纹校验变更的主机密钥、known hosts 管理；并支持**多跳跳板、HTTP/SOCKS5 代理、本地/远程/动态端口转发**。

**我的判断（未经实测）**：这是一个**功能面很广**的"一栈式 SSH 工作台"，定位接近"**终端 + 文件管理 + AI + 运维面板**"的合体，AI 集成（尤其复用本机 ACP agents 并让工作发生在远端主机）是它与传统 SSH 客户端的主要差异。要留意三点：**它是很新的项目**（2026-10-26 创建，约 282★ / 4 贡献者），功能多意味着长期稳定性与边界仍需观察；**Linux 凭据依赖系统 Secret Service**（DEB 声明 `libsecret-1-0 >= 0.19` + 会话 D-Bus），在受限账号下需用"本地主密码（Argon2id 密封 master key）"模式；授权是 **AGPL-3.0（强 copyleft）**。所有功能与描述**均照录 README，我未安装、未运行**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [Licoy/sshyard](https://github.com/Licoy/sshyard) |
| 描述 | `SSHYard is a native desktop SSH / SFTP client for macOS, Windows and Linux, bringing terminals, file management and AI assistance into one app. \| SSHYard 是一款跨平台桌面 SSH / SFTP 客户端……` |
| 许可证 | **AGPL-3.0**（根 `LICENSE`，AGPLv3 全文 34,523 字节；README 标 `GNU Affero General Public License v3.0`） |
| 主语言 | **Go 93.4%**（shields.io `languages/top`，2026-11-24）；文件构成 1,157 项中 `.go` 760、`.svg` 256、`.png` 74、`.json` 11、`.md` 9、`.sh` 6、`.py` 5、`.html` 5、`.webp` 4、`.yml` 3 |
| 技术栈 | **Go（用 [mygo](https://github.com/egoist/mygo) 构建）**，原生桌面 UI，无 cgo；开发需 **Go 1.27.3**；AI 侧支持**自定义提供商**与**本机 ACP agents（Claude Code / Codex / Grok / Gemini CLI 等）**，并提供 **API / MCP / Skill** 集成 |
| 关注度 | **282 Star / 24 Fork / 3 关注**（ungh.cc，2026-11-24）；shields 报 316 Star / 29 Fork |
| 开放 Issue / 贡献者 | **8 开放 Issue**、**4 贡献者**（shields.io，2026-11-24） |
| 维护状态 | **2026-10-26 创建**；`pushedAt` 2026-11-16、`updatedAt` 2026-11-16（ungh）；`last-commit` 徽章 "yesterday" |
| 默认分支 | `main` |
| 发行版 | **≥30 Release**（ungh 返回达 30 条上限，属下界；最新 **`v1.6.2`**，2026-11-22；另有 `v1.6.1` 2026-11-22、`v1.6.0` 2026-11-20、`v1.5.0` 2026-11-18 …） |
| 体积 | **1,157 文件**（ungh 文件清单）。顶层含 `README.md` / `README_ZH.md` / `README_ZH_TW.md` / `README_KO.md` / `README_JA.md` / `LICENSE` / `AGENTS.md` / `go.mod` / `go.sum` / `main.go` / `desktop*.go` 等 |

## 使用前需要注意

- **⚠️ Linux 凭据依赖系统服务**：保存/解锁凭据需要 **libsecret ≥ 0.19（`libsecret-1.so.0`）、会话 D-Bus 与可用的 Secret Service 提供方**（如 GNOME Keyring）；**仅装 libsecret 不提供运行中的 Secret Service**。受限账号下可改用**本地主密码**（master key 以 Argon2id 密封），但**忘记密码只能从备份恢复**。
- **⚠️ 用普通桌面用户运行，不要 root / sudo**：README 明确要求以普通用户运行，`.deb` 应经能解析依赖的包管理器安装；压缩包 / `install.sh` 方式为**按用户安装**且**不会自动装 libsecret / GTK / Secret Service**。
- **⚠️ 授权为 AGPL-3.0（强 copyleft）**：分发衍生作品须同样以 AGPL-3.0 开源；并入闭源产品或服务需另行评估。
- **⚠️ AI 助手可"在远端主机上干活"**：其助手能通过 SSH/Telnet/串口/本地终端**执行命令、编辑文件**，并有 Ask / Review / **Full** 访问模式；**Full 模式权限高**，接入前请想清楚授权边界；**Agent 访问默认关闭**，需手动为 Claude Code / Codex 一键配置 Skill。
- **⚠️ 新项目、功能面很广**：2026-10-26 才创建，约 **282★ / 4 贡献者 / 8 开放 Issue**；功能覆盖终端、SFTP、Docker、tmux、代理、AI、备份等众多模块，**长期稳定性与各模块成熟度需自行验证**。
- **⚠️ 备份与同步涉及凭据外发**：其"备份/恢复"可保存到**本地、WebDAV、S3 兼容存储或私有 GitHub Gist**；若启用云备份，**请确认备份文件的加密口令与存放位置的安全性**。

## 什么时候会再看

- 想找一个"**终端 + SFTP + AI 助手 + 运维面板**"合一的跨平台 SSH 客户端时
- 想参考"**让 AI Agent 通过 MCP / Skill 操控 SSH 客户端**"、或"**复用本机 ACP agents 并把工作约束在远端主机**"的设计时
- 想对照其它"**SSH / 终端 / 远程管理**"类项目时（见"相关笔记"）

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [codex-chatgpt-web](codex-chatgpt-web-在Codex里用ChatGPT网页模型.md)：本篇是**把 Claude Code、Codex 等本地 Agent 接入 SSH 客户端**（Agent 被其它软件使用），那是**把 ChatGPT 网页模型接进 Codex**（Agent 接入其它模型）——可对照"Agent 被接入"与"Agent 接入外部模型"两个方向。
- [LeePanel](LeePanel-靠本地SSH管理服务器的开源Linux面板桌面端.md)：同为"**在桌面端通过 SSH 管理服务器**"的工具，可对照"**一体化客户端（终端+SFTP+AI）**"与"**Linux 面板桌面端**"两种产品形态。
- [pebrel](pebrel-给AI-CLI用的GPU加速终端与SSH工作区.md)：两者都涉及"**终端 + SSH + AI 工作流**"，可对照它们在"面向 AI CLI 的工作区"与"面向运维的通用客户端"上的侧重点。

- **同为“桌面端一体化客户端”，但覆盖范围不同**：[navop](navop-Rust写的数据库服务器与AI原生桌面工作台.md)——那是 Rust + GPUI 的原生桌面工作台，把数据库、SSH/SFTP、终端、远程桌面与 AI Agent 收进一个窗口；本篇聚焦 SSH/SFTP 的跨平台桌面客户端。可对照“数据库与运维全部合一”与“只做 SSH/SFTP 单点”两种一体化程度。

## 参考来源

- GitHub 仓库：<https://github.com/Licoy/sshyard>
- Release 列表：<https://github.com/Licoy/sshyard/releases>
- 元数据来源：ungh.cc（`repos` / `releases` / `files`）与 shields.io（`stars` / `forks` / `issues` / `contributors` / `license` / `languages/top` / `last-commit`）徽章，均于 2026-11-24 核验
- README 与 `LICENSE` 原文：`raw.githubusercontent.com/Licoy/sshyard/main/`（2026-11-24 读取）
