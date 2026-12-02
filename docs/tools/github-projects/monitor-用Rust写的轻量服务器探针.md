# monitor：用 Rust 写的轻量级服务器探针

> 一套用 **Rust（axum + SQLite）** 写的**自托管服务器探针**：hub 接收 **Linux agent** 经 **WebSocket / JSON-RPC 2.0** 上报的**秒级状态指标**，自带后台与公开状态页，并支持 **Telegram / 自定义 Webhook** 通知。**使用前要点**：被监控端的 agent 在**另一个仓库**（`monitor-probe/agent`）且**只面向 Linux**；hub 与 agent 需**自己分别部署**；前端为 React + Vite，构建需 **Node + Rust** 工具链。

- 状态：草稿
- 最近核验：2026-11-27（阅读 `main` 分支 `README.md` 与文件清单（75 项）、`LICENSE`、`Cargo.toml`、ungh.cc / shields.io 元数据；**未 clone、未部署、未运行**）
- 适用范围：**仅供了解其定位、组成与仓库结构**。hub（后台 / API / 状态页宿主）与 agent（Linux 端采集）**分属不同仓库**；本笔记只覆盖 `monitor` 这个 hub 仓库，功能、部署与安全边界**均来自 README 与仓库文件自述**，未做任何实测。

## 核心结论

**项目自述（事实）**：README 把它定位成"**用 Rust 写的轻量级服务器探针**"，并把特性列为四条——**实时监控**（秒级实时数据展示）、**轻量高效**（Rust 构建、低资源占用、极简高效）、**自托管**（完全掌控数据隐私、部署简单）、**通知**（节点掉线、流量、到期与登录，推送到 **Telegram 或自定义 Webhook**）。它把自身拆成四个仓库：`monitor`（**hub：后台、API、公开页宿主**）、[agent](https://github.com/monitor-probe/agent)（**Linux agent**）、[monitor-theme-default](https://github.com/monitor-probe/monitor-theme-default)（内置默认主题）、[themes](https://github.com/monitor-probe/themes)（主题站，收录第三方主题并在线预览）。数据链路自述为一行：`agent (Linux) ──WebSocket / JSON-RPC 2.0──▶ hub (axum + SQLite) ──▶ 后台 + 状态页`。文档站自述为 `monitor-document.pages.dev`，主题站为 `monitor-themes.pages.dev`。`Cargo.toml` 里的 crate 名是 **`monitor-hub`**、版本 **1.5.2**、描述 `Lightweight server monitoring hub`，许可 `MIT`。

**我的判断（未经实测）**：这个仓库**只是"hub"那一半**——被监控主机上要跑的 agent 在 `monitor-probe/agent`，README 的组成表已说明；所以**只 clone 这一个仓库是跑不出完整监控的**。从文件清单与依赖看，它是典型的"**单二进制自托管服务**"形态：`rust-embed` 把 `web-admin/`（React + Vite）打进 hub 二进制，`rusqlite`（bundled）做本地存储，`tar` + `flate2` 做主题包，release profile 用 `lto` / `opt-level = "z"` / `panic = "abort"` / `strip` 走**体积优先**路线——这与"轻量"的自述一致。它的取舍也和 `openITCOCKPIT`、`LeePanel` 这类不同：不做重型指标引擎、不做桌面客户端，而是"**一个 hub + 一堆 Linux agent 长连接上报**"的轻量自托管方案。**这些是从 README、文件清单和 `Cargo.toml` 推断的，未 clone、未编译、未运行、未读 `src/` 实现、未读 Issue 内容。**

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [monitor-probe/monitor](https://github.com/monitor-probe/monitor) |
| 描述 | `用 Rust 写的轻量级服务器探针 (Rust + axum + SQLite)` |
| 许可证 | **MIT**（`LICENSE`，1,064 B） |
| 主语言 | **Rust 69.6%**（shields.io `languages/top`，2026-11-27） |
| 技术栈 | **Rust + axum + SQLite**（据描述 / Cargo.toml） |
| 关注度 | **629 Star / 78 Fork / 0 关注**（ungh.cc，2026-11-27）/ **669 Star / 82 Fork**（shields.io，两源略有差异） |
| 开放 Issue / 贡献者 | **3 开放 Issue**、**3 贡献者**（shields.io，2026-11-27） |
| 维护状态 | **2026-08-27 创建**；`pushedAt` 2026-11-22（ungh） |
| 默认分支 | `main` |
| 发行版 | **未核实**（ungh `/releases` 请求失败） |
| 体积 | **75 文件**（ungh 文件清单，属下界） |

## 功能与形态

- **特性（README 自述）**：实时监控（秒级）、轻量高效（Rust、低资源占用）、自托管（数据自持、部署简单）、通知（节点掉线 / 流量 / 到期 / 登录 → Telegram 或自定义 Webhook）。
- **组成（README 自述）**：本仓库是 **hub（后台、API、公开页宿主）**；被监控端的 **Linux agent 在 `monitor-probe/agent`**；另有内置默认主题 `monitor-theme-default` 与第三方主题站 `monitor-probe/themes`。
- **数据链路（README 自述）**：`agent (Linux) ──WebSocket / JSON-RPC 2.0──▶ hub (axum + SQLite) ──▶ 后台 + 状态页`。
- **后端结构（据文件清单 `src/` 推断，未读实现）**：`main.rs`（入口）、`api.rs`（HTTP / WS 接口）、`agent_ws.rs`（agent 长连接）、`auth.rs`（认证，依赖含 `argon2` / `sha2`）、`db.rs`（SQLite）、`notify.rs`（通知投递，对应 Telegram / Webhook）、`frontend.rs`（对内嵌前端的服务）；`src/testdata/schema-v1.0.0.sql` 显示存在一份 **schema v1.0.0** 的数据库定义。
- **前端（据文件清单推断）**：`web-admin/` 是 **React + TypeScript + Vite** 面板（`vite.config.ts`、`tsconfig*.json`、shadcn 风格 `src/components/ui/*`），页面含 `Nodes`、`Data`、`Ping`、`Notify`、`Security`、`Settings`、`Themes`、`Update`、`Install` 等；由依赖中的 `rust-embed` **打进 hub 二进制**（`src/frontend.rs` + `include-exclude` feature）。
- **依赖与技术选型（`Cargo.toml`）**：`axum 0.8`（`ws` / `macros`）、`tokio`（多线程运行时）、`rusqlite 0.41`（`bundled` / `backup`，即编译内置 SQLite）、`reqwest 0.12`（`rustls-tls`，用于外发通知 / 拉取 agent 二进制，注释称用 `ring` 校验 agent 二进制）、`argon2` + `sha2` + `base64` + `hex`（认证与哈希）、`rust-embed`（内嵌前端）、`tar` + `flate2`（主题包，选纯 Rust 后端以便 `FROM scratch` 镜像）、`rustix`（提升文件句柄上限、设 `TCP_USER_TIMEOUT`）、`tower-http`（limit / gzip）。
- **构建与分发（据文件清单推断）**：`build.rs`、`install.sh` / `install-hub.sh`（安装脚本）、`Dockerfile`、`.github/workflows/`（`audit.yml` / `ci.yml` / `release.yml`）；release profile 为 `lto = true`、`opt-level = "z"`、`panic = "abort"`、`strip = true`、`codegen-units = 1`（**体积 / 发布优先**）。
- **文档与主题站（README 自述）**：文档 https://monitor-document.pages.dev ；主题站 https://monitor-themes.pages.dev （在线预览、复制地址即可在面板安装）。
- **许可（`LICENSE`）**：标准 **MIT** 文本，署名 `Copyright (c) 2026 stqfdyr`。

## 使用前需要注意

- **⚠️ 我未做任何验证**：**未 clone、未部署、未运行、未编译、未审计源码、未读任何 Issue 内容**。下文全部功能与形态**来自 `README.md`、文件清单、`Cargo.toml` 与 `LICENSE` 自述**，不代表实际行为。
- **⚠️ 这个仓库只是"hub"那一半（事实，最关键）**：README 组成表明写 `monitor` = **hub（后台、API、公开页宿主）**，被监控端的 **agent 在 `monitor-probe/agent`**。**只 clone 本仓库没有 agent，采集不到任何数据**；要跑起来必须**同时部署 hub 与各主机上的 agent**。
- **⚠️ agent 只面向 Linux（事实）**：README 组成表把 agent 标注为 **Linux agent**。被监控主机若是 Windows / 其它平台，**README 未提供对应 agent**（我未核验是否另有实现）。
- **⚠️ "自托管 + 公开页"意味着数据外流路径要自己想清楚（事实 + 推断）**：hub 是**自己部署的网络服务**，要对外提供后台与公开状态页；通知会把**节点掉线 / 流量 / 到期 / 登录**等信息**推送到 Telegram 或自定义 Webhook**。**这些外发目标、以及状态页会暴露哪些信息，需自行评估**（我未核验具体字段与鉴权细节，只看到 `auth.rs` 与 `argon2` 的存在）。
- **⚠️ 发行版 / Release 未核实（事实）**：ungh 的 `/releases` 请求失败，**仓库是否有正式 Release、版本节奏如何，本笔记未核实**；`Cargo.toml` 报 crate 版本 **1.5.2**、schema 文件为 **`schema-v1.0.0.sql`**，仅作参考。
- **⚠️ 两个来源的 Star / Fork 不一致（事实）**：ungh.cc 报 **629 / 78 / 关注 0**，shields.io 报 **669 / 82**，**两源口径不同，均以核验日 2026-11-27 为准**；关注度为 `0` 很可能只是 ungh 口径（GitHub 已弱化 watchers），**不代表无人关注**。差异原因未查明。
- **⚠️ 项目很新、沉淀薄（事实）**：**2026-08-27 创建**，到核验日约 3 个月即约 629–669 Star，传播较快；但**贡献者仅 3 人、开放 Issue 3 个，其内容我未阅读**，也**无第三方验证**。**Star 涨得快不等于久经检验**，尤其这是"部署在服务器上采集数据"的工具。
- **⚠️ 部署形态涉及系统权限（推断）**：依赖里 `rustix` 用于**提升文件句柄上限与设 `TCP_USER_TIMEOUT`**，`Cargo.toml` 注释提到**发行镜像用 `FROM scratch`、二进制用 `cross` 交叉编译（musl）**；agent 侧（另一仓库）通常需较宽权限采集指标。**具体需要哪些权限、如何加固，我未核验**——上生产前请以官方文档为准。

## 什么时候会再看

- 需要一套**轻量、自托管**的服务器状态监控 / 探针，替代或补充重量级监控栈（如 Nagios / Prometheus 系）时。
- 想参考"**Rust + axum + SQLite 做 hub，agent 经 WebSocket / JSON-RPC 2.0 长连接上报**"这种自托管监控架构时。
- 想研究"**把 React 面板用 `rust-embed` 打进单二进制**、并用 **tar + flate2 主题包**做前端可替换设计"的工程取舍时。
- 想对照不同监控形态：本篇是**轻量探针 + 自托管 hub**；`openITCOCKPIT` 是**企业向的配置界面 + 重型引擎**；`LeePanel` 是**桌面客户端 + 本地 SSH** 的服务器面板。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- 同为"服务器监控 / 运维平台"，但形态不同：`openITCOCKPIT`（给 Nagios / Naemon / Prometheus 做配置界面的开源监控平台）与企业向监控栈，与本篇"轻量探针 + 自托管 hub"可对照体量与部署方式。
- 同为"管理服务器"的不同切入点：`LeePanel`（桌面客户端 + 本地 SSH 的 Linux 面板）、`mistgate`（自建小规模 VPN 车队面板）等自托管面板，可对照"数据采集侧"与"控制面板侧"的分工。
- 同为"用 Rust 写的自托管服务"：`aimux`、`FluxDown` 等 Rust 项目，可对照其依赖选型（axum / rusqlite / rust-embed）与体积优先的构建配置。

- **同为“本地采集 + 自持存储”，但采集对象不同**：[openskycam](openskycam-自己硬盘上的天空摄像机与飞越目标查找.md)——那是把天空摄像头 24 小时录制留在自己硬盘、用本机 YOLO 找飞机与流星的系统；本篇是采集服务器指标的 Rust 轻量探针。可对照“把摄像头视频留在本地”与“把主机指标留在本地”两种自持采集。
- **同为"自托管指标采集"，对象不同**：[tinytraffic：单二进制自托管的隐私友好网站分析](tinytraffic-单二进制自托管的隐私友好网站分析.md)——那是**网站访问分析**（访客 / 来源 / 页面 / 目标，无 Cookie、每日盐哈希）；本篇是**服务器资源探针**（主机 CPU / 内存 / 网络等）。可对照"业务访问指标"与"基础设施指标"两类自托管监控。

## 参考来源

- 仓库主页与 README（核验日期 2026-11-27）：https://github.com/monitor-probe/monitor
- 许可证文件：`LICENSE`
- 仓库元数据（Star / Fork / 关注 / 贡献者 / 开放 Issue / 创建与推送时间 / 默认分支 / 文件数；`/releases` 请求失败）：https://ungh.cc/repos/monitor-probe/monitor 与 shields.io，2026-11-27
- 依赖与构建配置：`Cargo.toml`；文档站 https://monitor-document.pages.dev ；主题站 https://monitor-themes.pages.dev

以上信息核验于 2026-11-27：Star / Fork / 关注 / 贡献者 / 开放 Issue 与时间线均为核验日快照，随时变化。**未 clone、未部署、未运行、未编译、未审计源码、未读任何 Issue 内容**；功能、组成、技术栈与架构**均来自 `README.md`、文件清单（75 项）、`Cargo.toml` 与 `LICENSE` 自述**。**ungh 与 shields 的 Star / Fork 不一致**、**Release 数未核实（ungh `/releases` 请求失败）**、**关注度为 0 很可能是 ungh 口径**，均已在表中注明。
