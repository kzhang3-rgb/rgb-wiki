# codex-mobile-bridge：在手机上续接电脑的编码会话

> 记录这个**自托管网关 + 多端 App**：让你从手机 / 平板 / 浏览器**继续电脑上的 Codex、Claude Code、DeepSeek Harness、ZCode 会话**，任务仍在原电脑 / 原服务器执行；也记下三个使用前要点：**AGPL-3.0-only**、**网关复用原客户端账号与执行环境（自托管 + 远程接入的暴露面需自评）**、以及**含隧道 / 内嵌 cloudflared、iOS 仍需自行签名**。

- 状态：草稿
- 最近核验：2026-11-24（阅读 `main` 分支 `README.md`、根 `LICENSE`（AGPL-3.0 全文 34,523 字节）、文件清单（1934 项）与元数据、Release 列表；**未 clone、未安装、未运行网关、未配对任何设备、未接入任何模型账号**）
- 适用范围：宿主为**电脑上的网关**（Windows / macOS / Linux，含 WSL）+ **手机 / 平板 / 浏览器**客户端；手机无需登录相同模型账号，用**网关登录或可撤销的扫码配对**接入；**本篇只记元数据与结构**

## 核心结论

**项目自述（事实）**：描述为"**从手机、平板或电脑浏览器继续 Codex Claude DSH Zcode App、CLI、WSL CLI 会话，兼容官方登录、API 与自定义模型服务**"。README 强调**任务继续在原电脑执行，Codex 的 SSH 任务继续在原服务器执行；网关复用原客户端的会话、认证和执行环境，不让手机重新运行一套 Agent**。

**四个最该记住的点：**

1. **定位是"把电脑上的编码 Agent 会话延伸到手机 / 浏览器"**：四个客户端（**Codex、Claude Code / Cowork、DeepSeek Harness、ZCode**）各保留**独立聊天列表、账号与工作区**；在手机 / Web 上可创建会话、查看回复、发附件、切换模型与推理强度、处理**权限请求（审批）**。
2. **自托管网关 + 可撤销配对**：手机**无需登录相同模型账号**，用网关登录或**可撤销的扫码配对**接入；网关**复用原客户端的账号、历史、工作目录与执行环境**（含 SSH、WSL CLI）。
3. **多信道连接**：局域网、固定 HTTPS、临时 HTTPS 合并到一张"**电脑卡片**"，可查看延迟、手动选择或自动切换，并保留聊天、草稿与阅读位置；README 还提到 **Cloudflare 固定入口**与网络恢复、通知（通用 / 飞书 / 钉钉 / Discord / Telegram 的 Webhook 模板）。
4. **工程与发行**：**桌面网关 App（Electron，含 Windows ConPTY 组件）+ 手机 App（Android / iOS）**；Release 提供多平台安装资产（README 顶部即列出各平台下载量徽章）；**Android 新旧版需分别安装**（不能直接覆盖旧版）；**iOS 仍需自行签名**。

**我的判断（未经实测）**：这是"**把本机编码 Agent 会话安全地延伸到手机**"的一个较完整实现——关键在于它**不重跑 Agent**，而是**复用原客户端的认证与执行环境**，因此会话、草稿、审批都能延续。但它本质是一个**自托管网关 + 远程接入**：一旦启用，你电脑上的编码环境与会话会经由隧道 / 反向代理暴露给手机乃至公网，**访问控制、配对撤销与暴露面必须你自己评估与加固**；同时它是**较年轻的多人工项目**（232★、12 贡献者、但 **59 个开放 Issue**）。所有功能与描述**均照录 README，我未 clone、未安装、未运行网关、未配对任何设备、未接入任何账号实测**。**本篇只记元数据与结构，不含任何安装 / 配置 / 隧道 / 配对的操作步骤。**

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [try2love/codex-mobile-bridge](https://github.com/try2love/codex-mobile-bridge) |
| 描述 | `从手机、平板或电脑浏览器继续 Codex Claude DSH Zcode App、CLI、WSL CLI 会话，兼容官方登录、API 与自定义模型服务。Self-hosted browser access to your existing Codex Claude DSH Zcode App、CLI、WSL CLI chats, with local/SSH sessions, approvals and notifications.` |
| 许可证 | **AGPL-3.0-only**（根 `LICENSE`，AGPLv3 全文 34,523 字节）；shields `license` 报 `AGPL-3.0` |
| 主语言 | **Python 59.0%**（shields.io `languages/top`，2026-11-24） |
| 技术栈 | **自托管网关 + Electron 桌面客户端**（含 Windows ConPTY 组件）+ **Android / iOS App**；内嵌 **cloudflared / 隧道**与反向代理接入；**Webhook 通知**（通用 / 飞书 / 钉钉 / Discord / Telegram）；网关复用 Codex / Claude Code / DeepSeek Harness / ZCode 的会话与认证 |
| 关注度 | **232 Star / 45 Fork / 0 关注**（ungh.cc，2026-11-24）；shields 亦报 232 Star / 45 Fork |
| 开放 Issue / 贡献者 | **59 开放 Issue**、**12 贡献者**（shields.io，2026-11-24） |
| 维护状态 | **2026-09-29 创建**；`pushedAt` 2026-11-21、`updatedAt` 2026-11-24（ungh） |
| 默认分支 | `main` |
| 发行版 | **≥30 Release**（ungh 上限，属下界）；ungh 列表首条 **`v2.2.2-preview.1`**（2026-11-17），`shields v/release` 报正式版 **`v2.2.1`** |
| 体积 | **1934 文件**（ungh 文件清单，属下界）；顶层含 `README.md` / `README_EN.md` / `LICENSE` / `RELEASE_NOTES.md` / `site/` / `mobile/` / `docs/` |

## 使用前需要注意

- **⚠️ 授权是 AGPL-3.0-only（强 copyleft，含网络条款）**：可自由使用 / 修改，但**分发衍生作品须同样以 AGPLv3 开源**；若你把它作为**网络服务**提供给他人，AGPL 也会触发提供源码的要求——闭源 / 商用前务必看清条款。
- **⚠️ 自托管网关 + 远程接入的暴露面需自评**：它**复用你电脑上原客户端的账号与执行环境**，并经局域网 / 隧道 / 反向代理把会话暴露到手机或公网；**访问控制、配对撤销、隧道与代理配置的安全性必须你自己负责**（README 含 Cloudflare 固定入口与内嵌 cloudflared 相关能力）。
- **⚠️ 涉及第三方客户端账号与用量条款**：它接入 Codex / Claude Code / DeepSeek Harness / ZCode，**手机接入不等于多开账号**，但**仍受各服务自身的使用 / 用量 / 合规条款约束**，请自行判断。
- **⚠️ 多端安装与签名**：Android 新旧版需**分别安装**（不能直接覆盖，绑定与草稿不自动迁移）；**iOS 仍需自行签名**；桌面网关为 Electron 应用（Windows 包携带 ConPTY 组件）。
- **⚠️ 项目较年轻、Issue 多**：**232★ / 12 贡献者 / 59 开放 Issue**，2026-09 创建；README 自述 WSL 账号管理等部分功能仍标为**实验性**。
- **⚠️ 只记元数据与结构**：**未 clone、未安装、未运行、未配对、未接入任何账号**，不含任何安装 / 配置 / 隧道 / 配对的操作步骤。

## 什么时候会再看

- 想让**手机 / 平板随时续接电脑上的编码 Agent 会话**（且不愿在手机上重跑一套 Agent）时
- 想参考"**自托管网关复用原客户端认证与执行环境 + 扫码配对 + 多信道切换**"的工程架构时
- 想对照其他"**编码 Agent 的工作台 / 控制平面 / 移动端**"项目时（见"相关笔记"）

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [WinShun](WinShun-Windows上的文件搜索与快速启动器.md)：同处"**提升桌面工作效率 + 接入 AI 助手**"的取向——那篇是**给 AI 提供本机文件检索（MCP）的启动器**，本篇是**让 AI 编码会话延伸到手机**的网关。
- [dsh-Go](dsh-Go-DeepSeek-Harness的安卓客户端.md)：同属"**把编码 Agent 带到移动端**"——本篇面向 **Codex / Claude / DSH / ZCode** 多客户端，那篇面向 **DeepSeek Harness**，可对照两侧的接入路径。
- [t3code](t3code-把编码智能体收进一个控制平面.md)：同为"**把多个编码 Agent 收拢到统一入口**"的思路，可对照"**本地控制平面**"与"**自托管远程网关**"两种组织方式。

## 参考来源

- GitHub 仓库：<https://github.com/try2love/codex-mobile-bridge>
- 项目展示页：<https://try2love.github.io/codex-mobile-bridge/>
- Release 列表：<https://github.com/try2love/codex-mobile-bridge/releases>
- 元数据来源：ungh.cc（`repos` / `releases` / `files`）与 shields.io 徽章，均于 2026-11-24 核验
