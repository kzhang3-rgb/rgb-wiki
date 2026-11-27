# arcane：现代 Docker 管理面板

> Arcane 是用 **Go + SvelteKit** 打造的**现代、自托管的 Docker 管理面板**，口号 "Modern Docker Management, Designed for Everyone"，当前 `main` 已是 **v3**。上手前先记住三点：**安装与配置全部走官方文档站 getarcane.app**（README 本身几乎不含步骤）；**2.x 旧线保留在 `release/2.x.x` 分支**，升级前务必认清版本线；功能建议已迁到 **GitHub Discussions**，issue 只收 Bug。

- 状态：草稿
- 最近核验：2026-11-27（阅读 `main` 分支 `README.md` 与文件清单（2,547 项）、`LICENSE`、`package.json`、ungh.cc / shields.io 元数据；**未 clone、未部署、未运行**）
- 适用范围：自托管 Docker / 容器管理场景；后端为 **Go**（`backend/` 约 919 项）、前端为 **SvelteKit + Vite**（`frontend/` 约 1,306 项，pnpm workspace，Node `>=26`），另有一个独立的 **Go CLI**（`cli/` 约 119 项，自带 sigstore/cosign 校验的自更新）；具体安装与支持矩阵以官方文档为准。

## 核心结论

**项目自述（事实）**：README 非常短，主体是 Logo 加一句 slogan——**"Modern Docker Management, Designed for Everyone."**（仓库描述同此）。它对自身的交代只有：`main` 分支是 **v3** 版本，上一个 2.x 系列见 **`release/2.x.x`** 分支；功能建议（Feature requests）已迁到 **GitHub Discussions**，Issue 现仅用于 **Bug 报告**；安装、配置与开发指引一律指向 **官方文档站 getarcane.app**；另提供 **SBOM（软件物料清单）**于 getarcane.app/sbom、**Crowdin** 多语言翻译入口，以及 pkg.go.dev 上的 Go 模块 `getarcane.dev/arcane/v3`。仓库根目录另有 `AGENTS.md` / `CLAUDE.md` / `AI_POLICY.md` / `CONTRIBUTING.md` / `SECURITY.md` / `CHANGELOG.md` / `Justfile` / `.goreleaser.yaml` 等工程文件。

**我的判断（未经实测）**：这是**代码体量扎实、功能面很宽**的自托管 Docker 面板，架构是"**Go 后端 + SvelteKit 前端 + 独立 CLI**"三件套，从 `backend/internal/` 的模块划分看，覆盖范围已超出"看容器"——含 Compose 项目、Swarm、多环境/边缘 Agent、GitOps、镜像更新跟踪、卷备份、多通道通知与定时任务调度。代价是**门槛与权限面都不小**：README 几乎不写安装步骤，真正可用的信息全在官方文档；而面板要管理容器/卷/网络，通常需要挂载 Docker socket 或部署配套 Agent，属于**高权限**工具，选型前应先读官方文档与安全说明。**以上判断基于 README、文件清单与元数据，未 clone、未部署、未运行，未做任何实测。**

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [getarcaneapp/arcane](https://github.com/getarcaneapp/arcane) |
| 描述 | `Modern Docker Management, Designed for Everyone` |
| 许可证 | **BSD-3-Clause**（`LICENSE`，1,499 B） |
| 主语言 | **Go 66.8%**（shields.io `languages/top`，2026-11-27） |
| 技术栈 | **Go 后端**（`backend/`，含 Go workspace `go.work`、`golangci.yml`、`pkg/` 与按领域拆分的 `internal/` 模块）+ **SvelteKit/Vite 前端**（`frontend/`，pnpm workspace，`package.json` 要求 Node `>=26`、`pnpm@12.23.0`）+ **独立 Go CLI**（`cli/`，含 sigstore/cosign 自更新）；集成 Docker/GitOps/Swarm、OIDC、LDAP，边缘 Agent 走 gRPC；工具链含 Justfile、GoReleaser、devcontainer（据文件清单与 `package.json`） |
| 关注度 | **10,587 Star / 600 Fork / 19 关注**（ungh.cc，2026-11-27）/ **11k Star / 598 Fork**（shields.io） |
| 开放 Issue / 贡献者 | **9 开放 Issue**、**108 贡献者**（shields.io，2026-11-27） |
| 维护状态 | **2025-04-19 创建**；`pushedAt` 2026-11-27（ungh） |
| 默认分支 | `main` |
| 发行版 | **≥30 Release**（ungh 上限，属下界；最新 `v3.1.1`） |
| 体积 | **2,547 文件**（ungh 文件清单，属下界） |

## 功能与形态

- **定位（README）**：README 只给 slogan——"面向所有人的现代 Docker 管理"；它**未点名任何竞品**，因此"与 Portainer 的异同"需以官方文档为准，不宜由本笔记断言。
- **交付形态（据文件清单）**：三层——Go 后端（`backend/`，约 919 项）、SvelteKit 前端（`frontend/`，约 1,306 项，路由含 dashboard / containers / agents / account 等）、独立命令行工具（`cli/`，约 119 项，含 `admin`、`agents`、`auth`、`backups` 等子命令与自更新）。
- **管理对象（据 `backend/internal/` 模块）**：容器、镜像（含补丁与 attestations）、镜像更新跟踪、网络、卷（含备份 / 恢复 / 工作区）、**Compose 项目**（`pkg/projects` 处理 compose 文件）、**Swarm**（configs / nodes / secrets / services / stacks）、镜像仓库（含浏览）、模板。
- **多环境与协作**：`environment` 模块（含 enrollment / health / proxy / snippets）与 `pkg/agent` 边缘 Agent（gRPC 传输、隧道、租约）；`user` / `role` / `authz` 提供用户、角色与授权，支持 **OIDC** 与 **LDAP**。
- **通知与自动化**：`pkg/notifications` 覆盖 Discord / Email / Gotify / Google Chat / Matrix / ntfy / Pushover / Signal / Slack / Telegram 等多通道，另有 webhook；`internal/scheduler` 提供大量定时任务（自动更新、自动打补丁、漏洞扫描、自动修复、备份清理、LDAP 同步、分析统计等），数据库迁移编号已到 `00119+`。
- **安装方式（README 未写步骤）**：README 把安装指向官方文档站；仓库 `docker/` 目录提供了 `Dockerfile` / `Dockerfile-static` / `Dockerfile-agent` / `Dockerfile-agent-static`，以及 `docker/examples/` 下的 `compose.basic.yaml`、`compose.agent.yaml`、`compose.otel.yaml`、`compose.podman-rootful.yaml`、`compose.podman-rootless.yaml` 与 Podman Quadlet 示例——**实际步骤以官方文档为准**。

## 使用前需要注意

- **⚠️ README 极简，真正信息在官方文档**：安装、配置、开发指引全部集中在 **getarcane.app**；README 与仓库本身不含可照抄的上手步骤，不要套用第三方旧教程。
- **⚠️ 版本线要认清**：`main` 是 **v3** 大版本，**2.x 旧线在 `release/2.x.x` 分支**；升级前先确认自己跟的是哪条线，跨大版本升级请读官方发布说明。
- **⚠️ 属高权限工具，部署有前提**：面板要管理容器 / 镜像 / 卷 / 网络，通常需访问 Docker socket 或部署配套 Agent（`docker/Dockerfile-agent*`），权限面大；多环境 / Swarm / GitOps 等模式各有前置条件，务必先读官方文档与安全说明再暴露到网络。
- **⚠️ 关注度数字口径不一致**：ungh.cc 报 **10,587 Star / 600 Fork / 19 关注**，shields.io 报 **11k Star / 598 Fork**；两者均为快照，易变，**以 2026-11-27 为准**，不要当作实时值。
- **⚠️ 发行版与体积都是下界**：ungh 的 Release 接口上限约 30 条、文件清单可能不全，故"≥30 Release（最新 `v3.1.1`）"与"2,547 文件"均属**下界**。
- **⚠️ 从源码构建需注意工具链**：`package.json` 要求 **Node `>=26`** 且用 **pnpm 12**（`preinstall` 强制 `pnpm`）；后端为 Go workspace（`go.work`）。版本不匹配会直接卡在安装阶段。
- **⚠️ 参与贡献前先读 `AI_POLICY.md`**：仓库根目录含 `AI_POLICY.md`、`CLAUDE.md`、`AGENTS.md` 等文件，说明项目对 **AI 辅助贡献**有明确政策，提交前应一并阅读（对照本库既有笔记可了解这类约定）。
- **⚠️ 许可为 BSD-3-Clause**：`LICENSE` 写明 Copyright (c) 2025, Kyle Mendell；第 3 条禁止用版权人名义为衍生品背书，再分发时注意保留声明与商标边界。
- **⚠️ 本笔记未做实测**：以上功能与结论均来自 README、文件清单与元数据；**未 clone、未部署、未运行、未审计源码**。

## 什么时候会再看

- 需要一个**现代、自托管的 Docker / Compose 管理面板**，想评估同类方案时。
- 想用**一套界面同时管理多环境 / 多主机**（边缘 Agent）或 **Swarm** 时。
- 想用 **GitOps** 方式管理 Compose 部署，或需要镜像更新跟踪、卷备份、多通道告警时。
- 想参考"**Go 后端 + SvelteKit 前端 + 独立 CLI**"这一套现代自托管产品的工程结构（Go workspace、GoReleaser、Justfile、devcontainer、SBOM、CodeQL/Trivy）时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。

## 参考来源

- 仓库主页与 README（核验日期 2026-11-27）：https://github.com/getarcaneapp/arcane
- 许可证文件：`LICENSE`
- 仓库元数据（Star / Fork / 关注 / 贡献者 / 开放 Issue / 创建与推送时间 / 默认分支 / Release 数 / 文件数）：https://ungh.cc/repos/getarcaneapp/arcane 与 shields.io，2026-11-27

以上信息核验于 2026-11-27：仅阅读 README、文件清单（2,547 项）、`LICENSE`、`package.json` 与 ungh.cc / shields.io 元数据。**未 clone、未部署、未运行、未审计源码**；Star 数、Release 数与文件数均可能变化且部分仅为下界，实际安装与支持范围请以官方文档站 getarcane.app 为准。
