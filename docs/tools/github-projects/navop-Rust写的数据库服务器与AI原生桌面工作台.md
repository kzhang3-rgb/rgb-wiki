# navop：Rust + GPUI 的数据库、服务器与 AI 原生桌面工作台

> 记录一个用 Rust + GPUI 写的原生桌面工作台（`feigeCode/navop`）：**无 WebView、无 Electron**，把 MySQL / PostgreSQL / Redis / MongoDB 等数据库客户端、SSH / SFTP 与终端、远程桌面和 AI Agent 收进**一个窗口**；同一份源码还出 **Navop Shell** 与 **Navop Data** 两个更小的版本。

- 状态：草稿
- 最近核验：2026-11-27（阅读仓库摘要与元数据、文件清单（3,045 项，其中根目录 `LICENSE-APACHE`、`NAVOP_LICENSE` 两处许可文件）、英文 `README.md`（12,992 B）、中文 `README_CN.md`（9,698 B）、工作区 `Cargo.toml`（20,567 B，含 60+ 成员 crate）、`.github/ai/README.md`（4,362 B）、`LICENSE-APACHE` 头部 15 行；**未下载安装包、未安装、未运行、未连任何数据库 / 服务器 / SSH、未审计源码、未核对 `NAVOP_LICENSE` 正文**）
- 适用范围：想在**一个原生窗口**里同时管数据库、Redis / MongoDB、SSH / SFTP、终端与远程桌面，并顺手接入 AI 的人；或想参考“Rust + GPUI 如何组织一个大型原生桌面应用”的读者

## 核心结论

**项目自述（事实）**：仓库描述为 `Native desktop workspace for databases, servers, and AI — built with Rust and GPUI. No WebView, no Electron. MySQL, PostgreSQL, Redis, MongoDB, SSH/SFTP, terminals, remote desktop, and AI agents in one window. Focused Navop Shell and Navop Data editions available.`。README 自述其用 **Rust 2024** 编写、由 Zed 的 GPU 加速 UI 框架 **GPUI**（<https://gpui.rs>）渲染，**没有 WebView、没有 Electron、没有内嵌浏览器**，交付一个**单一原生二进制**（不含 Node.js 或 Web 资源）。它把原本分散在多个工具里的工作合并到同一窗口：

- **数据库**：MySQL、PostgreSQL、MariaDB、SQLite、DuckDB、SQL Server、Oracle、ClickHouse、TDengine；达梦、金仓（KingbaseES）、GBase、OceanBase、openGauss、IoTDB、Oscar 通过**扩展驱动**接入。含 SQL 编辑器、执行计划、导入导出、结构与数据比较、ER 图。
- **Redis / MongoDB / MQTT**：键值 / 文档浏览，MQTT 发布订阅经扩展提供。
- **SSH 与终端**：本地 / 远程终端、分屏、快捷命令、广播输入、会话录制与可搜索日志。
- **文件与远程访问**：SFTP / FTP / FTPS（含远程编辑）、端口转发、X11、RDP / VNC、Telnet、串口。
- **AI 与自动化**：SQL 生成与分析、图表、终端协助、ACP Agent（Codex、Claude Code、OpenCode）、Agent Hub、Public MCP。
- **桌面与团队**：原生主题、English / 简体中文 / 繁體中文、加密同步、共享连接、扩展市场、Markdown 笔记。

平台覆盖 **macOS（arm64 / x64）、Windows（x64 / win32）、Linux（x64 / arm64）**；扩展体系是 **WASM 组件**（驱动 / 渲染器 / 资源工作台，安装后无需重启）。同一源码还构建 **Navop Shell**（SSH、终端、端口转发、远程桌面）与 **Navop Data**（SQL、Redis、MongoDB、ER 图）两个范围更小的版本。其 **Public MCP** 可把宿主侧工具开放给 Codex、Claude 等 MCP 客户端，服务**只监听回环地址**，客户端需用**仅当前用户可读的发现令牌**鉴权，并提供 **Safe / Confirm / Auto** 权限档与 **Tool Exposure** 工具范围限制。

**我的判断（未经实测）**：它的定位是“**数据库 / 运维工具 + AI 的合体**”，用“无 WebView 的 GPU 原生渲染”作为与 Electron 类工具的主要差异点——若 README 属实，多连接并行时的大结果集、终端分屏与图表会更顺滑。但要保持三点冷静：① **项目很新**（2026-07-10 创建）、**开放 Issue 有 64 个**，“大而全的统一工作台”在单项能力上未必比专精工具强，长期稳定性仍需观察；② **许可不是纯宽松开源**（Apache-2.0 + 一份补充协议，见下），不能当“随便商用、随便 fork 再分发”的项目；③ 它是**能连数据库、能连服务器、能开 SSH / 远控**的工具，**凭据与网络边界最终得自己管**。以上均为对照 README 与仓库文件的判断，我**没有下载、安装或运行过它**。

## 项目信息

| 项 | 内容 |
| --- | --- |
| 仓库 / 归属 | `feigeCode/navop`（账号 `feigeCode`；默认分支 **main**） |
| 定位 | 面向数据库、服务器与 AI 的原生桌面工作台；官网 `https://navop.dev`、文档站 `https://docs.navop.dev`、下载中心 `https://navop.dev/zh-CN/extensions` |
| 许可证 | **Apache-2.0 + Navop 补充协议**：`LICENSE-APACHE`（10,305 B，头部署名 `Copyright 2024 - 2025 Longbridge`）+ `NAVOP_LICENSE`；README 徽章写 `Apache-2.0 + supplementary terms`。**根目录没有 `LICENSE-MIT`**，故**不是 MIT/Apache 双许可**——`LICENSE-MIT` 仅出现在第三方 crate `crates/modem-transfer/LICENSE-MIT`。GitHub 未能识别该许可（`sh_license=not identifiable by github`） |
| 许可要点（自述） | README：源码为 **Apache-2.0**，Navop 自有部分**另受 Navop 补充协议约束**——允许经**免费分发渠道**（如 releases、Flatpak 仓库、免费应用商店）分发，但**禁止商业转售、收取费用、竞争性产品或服务、付费分发平台**；第三方组件沿用各自许可；授权咨询邮箱 `xiaofei.hf@gmail.com` |
| 主语言 | **Rust（Rust 2024 edition）**；shields `languages/top` 报 **97.9%** |
| 技术栈 | **GPUI**（GPU 加速原生渲染，无 WebView / Electron）；WASM 组件扩展；内置 Public MCP 服务端；终端内核用 Alacritty 的 `alacritty_terminal` crate |
| 关注度 | **2,251 Star / 225 Fork / 11 关注**（仓库 API，2026-11-27）；ungh 口径 2.3k Star / 228 Fork |
| 开放 Issue / 贡献者 | **64 开放 Issue** / **86 贡献者** |
| 创建 / 最近推送 | **2026-07-10 创建**；`pushed` **2026-11-25T12:26:10Z**（`updated` 2026-11-25T13:58:42Z） |
| Release | **≥30**（ungh 返回达 30 条上限，属下界）；最新 **v0.23.4** |
| 体积 / 文件数 | **3,045 文件** |
| 工程结构 | Cargo workspace，`default-members = ["apps/navop"]`；含 60+ 成员 crate（`db`、`db-value`、`ssh`、`terminal`、`remote_desktop`、`port_forwarding`、`x11_forwarding`、`otp`、`mcp_host`、`public_mcp`、`agent_runtime`、`extension-*`、`notes`、`markdown-editor`、`er_flow` 等） |
| 应用形态（同源三版本） | `apps/navop`（完整版）、`apps/navop-shell`（SSH / 终端 / 端口转发 / 远程桌面）、`apps/navop-data`（SQL / Redis / MongoDB / ER 图）；安装包分别用 `navop-`、`navop-shell-`、`navop-data-` 前缀，可并存安装 |
| 平台 / 安装 | macOS：`.dmg`、`.tar.gz`（arm64 / x64）；Windows：`.msi`、`.exe`、`.zip`、`-portable.zip`（x64 / win32），亦可 `scoop install navop`；Linux：`.tar.gz`、`-portable.tar.gz`（x64 / arm64）与 `.deb`、`.rpm`、`.AppImage`（x64）。资源另可在镜像与 `https://navop.pdyyds.cn/releases/<tag>/<file>` 下载，附 `sha256sums.txt` 校验 |
| 构建 | 需 Rust 2024 与各平台系统依赖；Linux `./script/bootstrap`、Windows `.\script\install-window.ps1`，随后 `cargo run -p navop`；检查用 `cargo build` / `cargo test --all` / `cargo clippy --workspace --all-targets` / `cargo fmt --check` |

## 功能与形态

- **一个窗口，多块工作台**：数据库客户端、Redis / MongoDB 客户端、SSH / SFTP 与终端、远程桌面、AI Agent 共用同一原生外壳，不必在多个工具之间切换（README 自述）。
- **AI 接入面较宽**：既可做 SQL 生成 / 分析与图表、终端协助，也可接入 **ACP Agent（Codex、Claude Code、OpenCode）** 与 **Agent Hub**；对外则通过 **Public MCP** 把宿主工具开放给其它 MCP 客户端。
- **命令行与技能**：提供 `@navop/cli`（npm），可用 `navop skill install --target codex --scope user` 安装技能；`@navop/mcp` 是给原生 MCP 客户端用的 **stdio 桥接**：

  ```bash
  npm install -g @navop/cli@latest
  navop skill install --target codex --scope user
  ```

- **扩展体系**：WASM 组件扩展可加**驱动、渲染器、资源工作台**，安装后无需重启；国产数据库多经扩展驱动接入。
- **团队与同步**：加密同步、共享连接、扩展市场、Markdown 笔记、原生主题与三语界面。
- **仓库内的自动化说明**（`.github/ai/README.md`）：项目自带一个 **issue 机器人**（自动分诊 + 可选自动改码 + 评审闭环），引擎默认走 Codex；其安全边界自述包括——控制面脚本 checkout 后复制到 runner 临时目录并冻结、agent 步骤清空 `GITHUB_TOKEN` / `GH_TOKEN`、每步输出跑**凭据泄漏扫描**、受保护路径（`.github/**`、`scripts/ai/**`、`Cargo.lock` 等）agent 不得修改、**fork PR 只处理元数据不执行**、改码只产出**草稿 PR 且永不自动合并**。这一节可当作“给仓库配 AI 自动化时如何划边界”的参考。

## 使用前需要注意

- **⚠️ 它能连数据库、连服务器、开 SSH / 远控——凭据与网络边界最终得自己管。** README 提到走**原生钥匙串**等集成保存凭据、Public MCP 只监听回环并加重令牌，但这些都属于**项目自述**；连接哪些目标、开放哪些端口、凭据落在哪里、是否跨公网，**责任在使用者**。本笔记**未验证其凭据加密实现**。
- **⚠️ 许可不是纯宽松开源，商用受补充协议限制。** 源码为 **Apache-2.0**，但 Navop 自有部分**另受 `NAVOP_LICENSE` 约束**，明文**禁止商业转售、收取费用、竞争性产品或服务、付费分发平台**；商用授权需**另行联系作者**。且 GitHub **未能识别**该许可，按 `license` 字段或徽章判断会出错。**`NAVOP_LICENSE` 正文我在本次核验中未逐条阅读。**
- **⚠️ 不是 MIT/Apache 双许可。** 根目录**只有** `LICENSE-APACHE` 与 `NAVOP_LICENSE`，**没有 `LICENSE-MIT`**；`LICENSE-MIT` 只出现在第三方 crate `crates/modem-transfer/`。把本项目写成“MIT + Apache 双许可”是错的。
- **⚠️ 有分版本，注意许可与功能边界。** 同一源码出 **Navop（完整）/ Navop Shell / Navop Data** 三版，安装包前缀不同、可并存；能力范围不同（Shell 无数据库、Data 无终端 / 远控）。挑版本前先确认要的是哪一块能力。
- **⚠️ 项目较新、Issue 偏多。** **2026-07-10 才创建**，最近推送 2026-11-25，**64 个开放 Issue、86 位贡献者**。功能面铺得很宽（数据库 + 终端 + 远控 + AI + 扩展 + 团队同步），这类“大而全”工具在早期往往单项深度与稳定性仍需时间验证。
- **⚠️ 开 Public MCP 等于把宿主能力交给 AI 客户端。** 建议先确认权限档（**Safe / Confirm / Auto**）与 **Tool Exposure** 范围，再决定暴露哪些工具；开启后的实际风险取决于你接的是哪个客户端、给它多少本机权限。本笔记**未测试该功能**。
- **⚠️ 许可证文件署名不是项目作者。** `LICENSE-APACHE` 头部写的是 `Copyright 2024 - 2025 Longbridge <https://longbridge.com>`（疑似复制的模板文件）——引用版权 / 许可时**以文件正文为准**，不要据此判断作者归属。
- **⚠️ 本笔记未做任何实测。** 未下载安装包、未安装、未运行、未连任何数据库 / 服务器 / SSH、未审计源码；上面对功能与安全设计的描述**均来自 README、文件清单与仓库内说明文档**，不是我的独立验证结论。

## 什么时候会再看

- 需要一个**无 WebView 的原生桌面工作台**，把数据库、Redis / MongoDB、SSH / SFTP、终端与远程桌面**合进一个窗口**时。
- 想参考 **Rust + GPUI 如何组织一个大型原生桌面应用**（60+ crate 工作区、WASM 扩展体系、平台原生集成）时。
- 想设计“**把桌面 / 数据库能力通过 MCP 开放给 AI**”的授权与权限档位（回环端口 + 用户级令牌 + Safe / Confirm / Auto + Tool Exposure）时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同为“多数据库桌面客户端”，路线相反**：[LakeDB](LakeDB-本地优先的多数据库桌面客户端.md)——那篇是**本地优先、专有许可（非开源）**，只在各自连接工作区里查询，AI 需“先复核再执行”；本篇是 **20+ 种数据库 + SSH / 终端 / 远控 + AI** 的统一工作台、Apache-2.0 + 补充协议。两篇对照能看清“数据库客户端”从“专精单点”到“一栈式平台”的两端。
- **同为“终端 + 文件管理 + AI 助手”的一栈式 SSH 工具**：[sshyard](sshyard-跨平台桌面SSH与SFTP客户端.md)——那篇用 **Go（mygo）** 构建、**AGPL-3.0**，把终端 / SFTP / AI 助手 / 主机凭据收进一个 App；本篇用 **Rust + GPUI**、**Apache-2.0 + 补充协议**，并在 SSH 之外还带数据库与远控。可对照“SSH 工作台”的两种技术栈与许可取向。
- **技术栈最近的一篇：同为 Rust + GPUI 的原生终端 / SSH 工作区**：[pebrel](pebrel-给AI-CLI用的GPU加速终端与SSH工作区.md)——那篇是 **GPU 加速终端 + SSH 工作区 + AI CLI 会话的家**（GPL-3.0），聚焦“同时开好几个 AI CLI”的场景；本篇把范围扩到**数据库 / 服务器 / AI**。两篇都是 **Rust + GPUI、无 WebView** 的原生桌面路线，可对照 GPUI 在不同产品里的落地与许可差异。

## 参考来源

- 仓库标识：`feigeCode/navop`（默认分支 **main**）；本笔记的事实来自对该仓库公开内容的读取：仓库摘要 / 元数据、文件清单（3,045 项）、`README.md`、`README_CN.md`、`Cargo.toml`、`.github/ai/README.md`、`LICENSE-APACHE` 头部。
- 项目官网与下载中心：<https://navop.dev>（中文站点 `https://navop.dev/zh-CN/extensions`）
- 官方文档站：<https://docs.navop.dev>
- 镜像发布：<https://cnb.cool/navop-dev/navop/-/releases>
- GPU UI 框架 GPUI：<https://gpui.rs>
- Star 历史图表：<https://star-history.dera.page>
- 核验时间：2026-11-27（仓库摘要 / `repo.json` 元数据、文件清单、raw 通道的 `README.md`、`README_CN.md`、`Cargo.toml`、`LICENSE-APACHE`、`.github/ai/README.md`）。**未读取 `NAVOP_LICENSE` 正文，未实测运行。**

以上信息核验于 2026-11-27。
