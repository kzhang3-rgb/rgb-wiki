# kanzo：给人和 Agent 共用的自托管轻量看板

> 记录一个"把看板与 MCP 服务器合进同一个 4.7 MB 单文件程序"的项目：浏览器里给**人**用的原生 kanban 板，与给**编码 Agent** 用的 MCP 接口共用同一批任务，Rust 编写、零账号零配置、自托管。先记住三条事实：① **一个二进制同时是"看板 + MCP 服务器"**，`kanzo` 一跑即在 `http://localhost:4242` 起板，首次运行自动建 `~/kanzo`；② "**每轮 Agent 回复约 10–60 tokens**"说的是 **Agent 读写板时的工具开销**（工具清单约 1,000 tokens 每会话一次 + 每轮回复 10–60 tokens 纯文本），不是模型能力；③ 许可证是 **AGPL-3.0 强 copyleft**——**把它改造后通过网络对外提供服务，必须一并开源修改版**。本笔记仅阅读 README、文件清单、元数据与许可证原文，**未 clone、未安装、未运行**。

- 状态：草稿
- 最近核验：2026-11-27（阅读默认分支 `main` 的 README 全文（并核对仓库另有 `README.zh.md` / `README.tr.md` / `README.ja.md`）、ungh 元数据、60 项文件清单（下界）、仓库根 `LICENSE` 原文（AGPL-3.0，34,524 字节），以及同期的 shields.io 徽章值；**未 clone、未安装、未运行、未接任何 MCP 客户端、未在任何端口起过板**）
- 适用范围：以**自托管单机 / 局域网**为主（Linux、macOS、Windows，含树莓派）；供浏览器里的"人"与支持 MCP 的"编码 Agent"（Claude Code、Codex 等）**共用同一批任务**。`kanzo mcp` 走 stdio，运行中的板另在 `http://localhost:4242/mcp` 提供 HTTP MCP。跨网共享官方建议走 VPN（Tailscale / NetBird / WireGuard），而非直接暴露公网端口。

## 核心结论

**事实：它是一个"看板 + MCP 服务器"的二合一单文件程序。** README 开篇原话是 `Kanzo is a kanban board in your browser and an MCP server in one 4.7 MB program, so you and your coding agents work on the same tasks`。使用面被明确收在三个地方——**浏览器里的 board（给人）**、**MCP（给 Agent：取任务、移动卡片、评论）**、**`kanzo` 命令（终端与脚本）**；并强调"**你从不编辑文件**"（`You never edit a file`）。

**事实：单二进制 + 极小资源占用是它的核心卖点，且给了具体数字。** README 的 "Small and fast" 表（**标注在 Apple M4 上实测**）：程序 **4.7 MB（含 SQLite）**、内存**空闲 5 MB / 3,000 任务时 12 MB**、**启动 3 ms**、3,000 任务的板在浏览器**加载 17 ms**；**Agent 侧**：工具清单约 **1,000 tokens**（每会话一次）、**Agent 回复 10–60 tokens**（`10 to 60 tokens of plain text`）。据文件清单与 shields.io，主语言为 **Rust**。

**事实：自托管与分享有两条明确路径，且"没有登录"。** ① **实时共享**：一台机器 `kanzo share on`，其它机器 `kanzo join <地址>`（板保持运行），同一网络内所有人看到同一批任务，各自的 Agent 仍通过同一个 `kanzo mcp` 接入；README 特意为"树莓派常驻板"和"经 VPN 跨网"各配了示意图，并写明 **`There are no logins: share only on a network you trust`**（无登录，只在你信任的网络上开共享）。② **多机同步**：用一个**你自己的私有 git 仓库**（如 `github.com/you/kanzo-data`）承载板，`kanzo sync` 负责提交与拉/推，双方都改过时会让你**选保留哪一份**。数据落盘固定在 `~/kanzo`（板在 `kanzo.db`、设置在 `config.toml`），可用 `--home` 或 `KANZO_HOME` 换目录。

**事实：面向 Agent 的能力以 MCP 为主，另有命令行与一个事件 HTTP 接口。** MCP 接入示例（README 原样）：`claude mcp add kanzo --scope user -- kanzo mcp`、`codex mcp add kanzo -- kanzo mcp`；板运行中还有 `http://localhost:4242/mcp`。Agent 会**按仓库的 git remote 自动认出项目**、把卡片移到 `doing`、边做边评论、到 `review` 时留言"如何续接会话"。任务支持列（`todo` / `doing` / `review` / `done`，可选 `backlog`）、`waits_on`（未完成的前置任务会让 `next_task` 跳过它）、`project`（跨项目搬卡片，编号不变）、`url`、以及一套与 GitHub 类似的过滤器（`tag:` / `status:` / `project:` / `is:human` / `is:waiting` / `has:` 等）。对**服务 / 脚本**另提供事件流：`GET /api/events?since=<cursor>&wait=25`，事件类型含 `task.created` / `task.moved` / `task.updated` / `task.deleted` / `comment.added`；事件与改动**写在同一事务里**，默认保留最近 1,000 条。

**事实：许可证是 AGPL-3.0。** README 的 License 段与仓库根 `LICENSE`（34,524 字节，GNU Affero GPL v3）一致，表述为"use it, change it and share it; if you offer a changed version over a network, share its source too"——即**通过网络提供修改版时需公开其源码**（AGPL 的典型网络条款）。

**判断：它的差异化在"把 Agent 协作降成一个小程序"，代价是安全边界要靠网络信任来兜。** 同类里，不少方案要么是"给人用的任务板"（Agent 靠脚本旁路），要么是"给 Agent 用的编排器"（人只是旁观）；Kanzo 把**同一批任务的读写入口按"人 / Agent / 脚本"分成三种**，再用单二进制把部署成本压到"跑一条命令"。**但 README 明确"无登录"、默认 `listen = 127.0.0.1`，只在 `share` 时对你所在网络打开**——也就是说，**共享的价值与风险都来自"你信任的网络边界"**，而非应用内鉴权。文中数字均为 README 自述、本笔记**未实测**；版本仅到 `v0.4.x`，接口仍在早期。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [emanuele-em/kanzo](https://github.com/emanuele-em/kanzo) |
| 描述（API） | Self-hosted, sharable kanban for humans and agents. One 4.7 MB binary, 5 MB of RAM, 10 to 60 tokens per agent reply, starts in 3 ms, zero setup. |
| 许可证 | **AGPL-3.0**（`LICENSE` 34,524 字节） |
| 主语言 | **Rust**（shields 同期 languages/top：**rust 66.7%**；其余为内嵌前端 JS / HTML 等） |
| 关注度 | **1,359 Star / 124 Fork / 8 关注**（ungh，2026-11-27；shields 同期 1.4k / 124）；**9 开放 Issue、贡献者 19 人**（shields） |
| 创建 / 最近推送 | 创建 **2026-10-25**；最近推送 **2026-11-24**；元数据更新 2026-11-27 |
| 默认分支 / Release / 文件数 | 默认分支 **main**；**11 条 Release，最新 `v0.4.2`**（ungh；**tag 总数未核实**）；ungh 文件清单 **60 项**（可能不全，仅作下界） |
| 根目录可见文件 | `Cargo.toml` / `Cargo.lock`、`README.md`（另有 `README.zh.md` / `README.tr.md` / `README.ja.md`）、`CHANGELOG.md`、`LICENSE`、`rustfmt.toml`、`dist-workspace.toml`、`server.json`、`.gitignore`、`.cargo/config.toml`、`.github/`（CI、issues 模板、CONTRIBUTING、SECURITY 等）、`docs/img/`（截图与演示 GIF）、`src/`（`main.rs`、`mcp.rs`、`store.rs`、`web.rs`、`share.rs`、`sync.rs`、`service.rs`、`export.rs`、`update.rs`、`home.rs`、`schema.sql`、`app.js`、`zh-cn.js`、`index.html` 等） |

## 功能与形态

- **一句话形态**：浏览器里的**原生看板** + 一个 **MCP 服务器**，两者合在同一个 `kanzo` 二进制里；`kanzo` 启动后板在 `http://localhost:4242`，首次运行创建 `~/kanzo`。
- **三种入口，同一批任务**：**board**（人，浏览器）、**MCP**（Agent）、**`kanzo` 命令**（终端 / 脚本）。
- **安装 / 运行**：安装脚本一行装（macOS / Linux，含树莓派；Windows 走 PowerShell 一行）；`cargo install kanzo`；也可从 Release 下 Windows zip 后把 `kanzo.exe` 放进 `PATH` 上的 `bin`（README 称"自更新只在那个位置生效"）。Release 由 GitHub 签名，可用 `gh attestation verify <file> --repo emanuele-em/kanzo` 校验。
- **命令**：`kanzo`（起板；`--port` / `--no-open`）、`kanzo service install`（开机常驻，如树莓派）、`kanzo mcp`、`kanzo share on|off`、`kanzo join <ip>` / `kanzo leave`、`kanzo sync`（`--repo` / `--keep-local` / `--keep-remote`）、`kanzo export`（Markdown / JSON）、`kanzo update`、`kanzo init`、`kanzo --version`；所有命令可带 `--home <dir>`。
- **人侧体验**：快捷键（`n` 新建、`/` 或 ⌘K 全局搜、`f` 过滤、⌘↵ 保存等）；多选 / 拖拽批量操作；列表视图；"**Human 任务**"标记（Agent 会绕开）；任务内贴图；任务可带 URL；任务描述 / 评论里可写"用本地编辑器打开某文件"的链接；侧栏折叠与拖拽排序；Chrome / Edge 可"安装为应用"。
- **Agent 侧接口**：**MCP**（stdio：`kanzo mcp`；HTTP：`/mcp`）；Agent 由 git remote 认项目、移动卡片、评论、到 `review` 留言如何续接；README 提及的工具面含 `list_tasks`、`next_task`、`filter`，以及 `waits_on` / `project` / `url` 等语义。
- **服务 / 脚本侧接口**：`GET /api/events`（游标 `last` + `wait` 长轮询），可做"任务进 `todo` 就起一个 Agent"这类联动；事件类型见上。
- **多机**：**实时共享**（`share on` / `join`，无登录）与 **git 同步**（`sync`，用你自己的私有仓库）。`config.toml` 控制 `port`、`listen`、`mcp_http`、`editor`、`hosts`（反代域名；**反代只服务板，不能开文件或改共享**）；这些设置**按机器各自保留**，`kanzo sync` 不包含它们。

## 使用前需要注意

- **⚠️ AGPL-3.0 的传染性**：这是**强 copyleft**。仅自用 / 自托管通常没问题，但**一旦把修改过的 Kanzo 通过网络对外提供服务（SaaS、团队共享服务等），AGPL 要求把修改版的完整源码一并开放给使用者**。若打算在闭源产品里嵌入或二次分发，务必先读根目录 `LICENSE` 全文（34,524 字节）与 `.github/CONTRIBUTING.md` 的授权条款，别按 MIT 的心智模型处理。
- **⚠️ 自托管：没有登录，风险全在"网络边界"**。README 原话 **`There are no logins: share only on a network you trust`**。`share on` 会把板对你所在网络打开；跨网共享官方建议走 **Tailscale / NetBird / WireGuard** 等 VPN，而**不是**直接暴露公网端口。默认 `listen = 127.0.0.1`（仅本机）；改成 `0.0.0.0` 等于对网络全开。反代（`hosts`）只服务板、**不能开文件或改共享**。
- **⚠️ 数据落盘与备份要自己负责**。整个板是**单文件 `kanzo.db`（SQLite）**，放在 `~/kanzo`（或用 `--home` / `KANZO_HOME` 指到别处）。用 `kanzo sync` 把板推到一个**私有** git 仓库是一种备份 / 多机手段，但**同步的只是板**（`config.toml` 里的设置按机器各自保留、不参与 `sync`）；`kanzo export`（Markdown / JSON）适合做快照或迁移。请自行落实备份策略。
- **⚠️ 早期版本（v0.4.x），接口可能变动**。项目 2026-10-25 才创建，最新 Release 仅 `v0.4.2`，处于**快速演进期**——`/api/events` 的事件格式、MCP 工具名与命令行参数都可能在小版本间调整。用于长期自动化前应固定版本，并留意 `CHANGELOG.md`。
- **⚠️ Agent 写看板的权限边界**。同一个板同时被"人"和"Agent"读写，MCP 默认就能**取任务、移动卡片、写评论、跨项目搬任务、改 URL**；README 给出的边界手段是**"Human 任务"标记**（人给自己留的，Agent 会绕开）与 `next_task` 的 `waits_on` 跳过逻辑——**但这不是权限系统**：没有按 Agent 区分的 ACL，谁连上 `kanzo mcp`（或 `/mcp`）基本就能改同一块板。多人 / 多 Agent 共享同一板时应先约定好分工。
- **⚠️ 本笔记只读未跑**。以上命令、性能数字（4.7 MB / 5 MB RAM / 3 ms / 10–60 tokens）与安全表述**均来自 README 与元数据自述，未经实测**；未 clone、未安装、未运行、未接入任何 MCP 客户端。

## 什么时候会再看

- 想要一个**人和编码 Agent 共用同一批任务**的轻量看板，又不想搭服务、注册账号时。
- 想参考"**把看板 + MCP 服务器收进一个单文件二进制**"的工程做法，或"**没有登录、靠网络信任做共享**"的取舍时。
- 需要一个**开机常驻、极低占用**的任务板（例如放在树莓派上，配合 VPN 给几台机器共享）时。
- 想用 `/api/events` 长轮询做"**任务驱动起 Agent**"这类自动化联动时。
- 评估 **AGPL-3.0 项目能否被集成进自己的（闭源）产品**时，作为又一个条款样本。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同为"自托管 + 内含看板"的对照**：[gitea：自托管的一体化 Git 服务平台](gitea-自托管一体化Git服务平台.md)——Gitea 是**一站式开发平台**（Git、PR、Issue、**看板（Kanban）**、CI/CD，MIT），看板只是其功能之一；Kanzo 反过来是**只做"看板 + MCP"的小程序**（AGPL-3.0）。可对照**"平台附带的看板"与"专做看板的小工具"在定位、许可与运维成本上的差别**。
- **同为"单文件二进制 + MCP + 面向编码 Agent"**：[ai-memory：跨厂商编码 Agent 的长期记忆服务器](ai-memory-跨厂商编码Agent的长期记忆服务器.md)——那里把**长期记忆与跨 Agent 交接**做成 git 支撑的 Markdown wiki + 单二进制（默认零 LLM 调用）；Kanzo 是**共用的任务看板** + 单二进制。两者都在"给编码 Agent 配基础设施、用单二进制压低部署成本"，可对照**"记忆 / 交接"与"任务 / 协作"两条互补路径**。
- **同为"围绕编码 Agent 的任务编排"**：[agent-orchestrator：把一队编码 Agent 从任务管到合并 PR 的桌面 + 移动工作台](agent-orchestrator-编排编码Agent编队的桌面与移动工作台.md)——那里是公司出品的**重型编排工作台**（每份任务起 worker、各在自己的 worktree / 分支、默认开遥测）；Kanzo 是**极简的共用看板**（默认无账号、无遥测）。可对照**"重编排"与"轻看板"两种把任务交给 Agent 的方式**。

## 参考来源

- 项目仓库与 README：https://github.com/emanuele-em/kanzo （本篇读的是 `main` 分支 README；仓库另有 `README.zh.md` / `README.tr.md` / `README.ja.md`）
- 许可证原文：仓库根 `LICENSE`（GNU Affero GPL v3，34,524 字节）
- 安装 / 命令 / MCP / 事件 API / 分享与同步说明：README 的 Install / Start / Use the board / Connect your agents / React to changes / Use it on several computers / Commands / Settings 各节
- 元数据（Star / Fork / 关注 / 创建与推送时间 / 默认分支）：ungh 镜像，2026-11-27
- 徽章值（Stars 1.4k / Forks 124 / 开放 Issue 9 / 贡献者 19 / license AGPL-3.0 / 主语言 rust 66.7% / last-commit last tuesday / created-at october）：shields.io，2026-11-27 同期
- Release（11 条，最新 `v0.4.2`）与文件清单（60 项，下界）：ungh 镜像，2026-11-27

以上信息核验于 2026-11-27（仅阅读 README、文件清单、元数据与 AGPL-3.0 许可证原文；**未 clone、未安装、未运行、未接任何 MCP 客户端**）。Star 数、Release 与接口可能快速变化。
