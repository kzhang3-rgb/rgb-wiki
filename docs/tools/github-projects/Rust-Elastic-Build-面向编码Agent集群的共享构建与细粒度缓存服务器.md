# Rust Elastic Build：面向编码 Agent 集群的共享构建与细粒度缓存服务器

> “1000 个 Agent、一套共享构建基础设施”的早期实现：Axum 服务端 + SQLite + 内容寻址 blob 存储，统一包、构建动作、二进制与缓存，核心缓存细到文件/函数/模块接口/泛型实例/构建动作。43★、1 贡献者、0 Release、仅 macOS/Linux；Cargo 写 MIT OR Apache-2.0，但仓库根没有 LICENSE 文件。

- 状态：草稿
- 最近核验：2026-12-29（读 `main` 分支 `README.md` 前段（14,785 字符）、`Cargo.toml` 摘录、ungh 文件清单（64 项）、元数据；**未 clone、未编译、未启动 elastic-server/client、未执行任何构建动作或远程回调**）
- 适用范围：**macOS 与 Linux**（README 称构建动作经 `/bin/sh` 执行）；面向 Mac/Linux 原生、Docker 或远程客户端的编码 Agent 集群；workspace 版本 0.1.0、Rust edition 2021

## 核心结论

- **它是什么**：`RSI-Labs/Rust-Elastic-Build` 是“reference-aware, shared build infrastructure for fleets of coding agents”：一个 server 统一协调 packages、build actions、binaries 与 caches，多个 native/Docker/remote client 共享结果，每个构建单元只编译一次；设计文档为 `draft/building_system.md`（“1000 agents, one shared build infrastructure”）。
- **三个 crate**：`elastic-core`（内容校验和、细粒度 cache key、模块 manifest、确定性源码/包归档、成本感知 GC 评分、共享 API 类型）；`elastic-server`（Axum HTTP server、SQLite WAL+连接池、内容寻址 blob store、构建协调器、本地/远程 worker、引用图、trash/pins/leases/GC、dashboard、日志监控）；`elastic-client`（CLI + library、本地内容寻址缓存、完全离线本地构建、marker 文件、心跳/回调 daemon）。
- **细粒度缓存与协调（README 自述）**：分别缓存 `file`、`function`、`module_interface`、`generic_instance`、`build_action`；key 含 unit、namespace、compiler key、build profile、optimization level、OS、架构、编译器版本；全局协调器用部分唯一索引+协调逻辑去重相同构建动作，并发请求等待并共享一次执行；引用图记录 `client_refs`、`artifact_deps`、`pins`、`leases`、`action_deps` 与磁盘位置反查；GC 考虑孤儿、容量压力、trash、pin/lease/依赖保护与重建成本。
- **热度与成熟度**：ungh **43 Star / 4 Fork / 0 关注**；shields **45 Star / 4 Fork / 0 open Issue / 1 contributor / `license not specified` / 顶层语言 98.5% / last_commit=december / created=december**；创建 **2026-12-03**，2026-12-09 元数据更新，最后推送 2026-12-03；**64 项文件**（`.rs` 43、`.toml` 8、`.md` 5、`.yml` 1、无扩展名 1、`.lock` 1、`.example` 1、`.png` 1），`crates/` 46、根 5、`experiments/` 5、`config/` 3、`docs/` 3、`.github/` 1、`draft/` 1；**0 Release**；无根 LICENSE 文件；`Cargo.toml` workspace.package 声明 `license = "MIT OR Apache-2.0"`。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [RSI-Labs/Rust-Elastic-Build](https://github.com/RSI-Labs/Rust-Elastic-Build) |
| GitHub 描述 | 无 |
| 许可 | `Cargo.toml` workspace 声明 **MIT OR Apache-2.0**；但文件清单**无 LICENSE/LICENSE-MIT/LICENSE-APACHE**，shields 报 **not specified**；实际授权文件缺失，复用前需向维护者确认 |
| 主语言 | Rust（`.rs` 43；shields 顶层语言 98.5%） |
| 统计（ungh） | **43 Star / 4 Fork / 0 关注**；shields：**45 Star / 4 Fork / 0 open Issue / 1 contributor** |
| 创建 / 更新 / 推送 | **2026-12-03T13:08:59Z / 2026-12-09T05:35:55Z / 2026-12-03T23:55:07Z** |
| 默认分支 / Release | `main`；**0 Release** |
| 文件清单 | **64 项（ungh 下界）**：`crates/`（46）、根 5、`experiments/`（5）、`config/`（3）、`docs/`（3）、`.github/`（1）、`draft/`（1）；`.toml` 8、`.md` 5 |
| 文档/清单 | `README.md` 14,785 字符；`docs/architecture.md`、`docs/architecture-overview.png`；`draft/building_system.md`；根 `Cargo.toml` 列出三个 workspace 成员；`.md` 5（含 AGENTS.md 可能性，未逐一读） |

## 功能与形态

**（一）共享构建服务端。** `elastic-server` 是 Axum HTTP 服务 + SQLite（WAL、pool）+ 内容寻址 blob store，带 dashboard（README Quick start 示例端口 7878）、日志/监控、package 发布与拉取、远程 worker 与回调端点；`experiments/`、`config/`、`draft/` 存实验/配置/设计草稿。README 头部有架构图 `docs/architecture-overview.png`。

**（二）细粒度增量缓存。** 与常规按整个 crate/目标缓存不同，它把缓存拆成函数、模块接口、泛型实例、构建动作与文件级；key 含编译器/优化级别/OS/架构/配置等；服务端全局协调相同 action，多个 Agent 请求同一动作时只跑一次并共享；`/api/v1/cache/*` 与 HTTP API summary 在 README 中列出（本笔记不复述操作）。

**（三）引用感知的产物管理。** client/action/artifact 的引用、pin、lease 与磁盘反查构成持久图；`GET /api/v1/artifacts/{id}/detail` 可解释保留原因；GC 综合孤儿、容量、trash、pin/lease/依赖与成本评分；支持 trash 恢复与 artifact location reverse-map。

**（四）多种客户端形态。** README 区分 native、Docker、remote client 与完全离线本地构建；client 有 CLI + library、本地内容寻址缓存、marker 文件、心跳/回调 daemon；远程机器上要暴露 scan 与 completion callback 端点，server 需要能访问该回调 URL；build action 用 `/bin/sh` 执行，因此只支持 macOS/Linux。

## 使用前需要注意

- **⚠️ 授权文件缺失**：Cargo 声明 MIT OR Apache-2.0，但根目录无 LICENSE/LICENSE-MIT/LICENSE-APACHE，shields 报 not specified；未附许可证原文可能不满足 MIT/Apache 的“随附声明”条件，复用/分发前必须确认，不能只看 Cargo 字段。
- **⚠️ 极早期、单人、单次推送**：2026-12-03 创建并最后推送，1 贡献者、43–45★、0 Release、0 open Issue（更可能是没人用而非没有 bug）；部分功能清单是 README “已实现”自述，未独立复现；当前只有一个设计草稿与实验目录，不适合直接当生产构建基础设施。
- **⚠️ 共享构建即共享代码执行与供应链**：服务端协调远程构建动作、客户端执行 `/bin/sh`、远程 worker 与回调端点；这等于在集群内传递并执行代码。已读片段未说明认证、授权、租户隔离、TLS、签名/校验与网络暴露最小化策略；若把 dashboard/API/回调端点暴露在不可信网络，可能被投毒缓存/产物、触发构建或耗尽资源。需完整审计安全模型。
- **⚠️ 缓存正确性假设多**：细粒度 key 依赖编译器版本、OS/架构、profile、模块接口/generic instance 计算与确定性源码归档；任何 key 规范化/哈希/依赖追踪漏洞都可能导致**错误复用构建产物**；内容寻址/校验和可检测部分损坏，但不自动证明语义正确。
- **⚠️ GC 与 lease/pin 风险**：协调器/引用图/GC 尚新，误回收、死锁、孤儿堆积或 pin/lease 泄漏可能导致构建失败/磁盘膨胀；成本感知保留策略需压测。
- **⚠️ 平台与依赖**：仅 macOS/Linux（/bin/sh），Windows 不可用；Docker 客户端/远程 worker 涉及容器、网络与凭据配置；Rust workspace 8 个 toml/锁文件，构建工具链与 SQLite/blob 存储路径需规划。
- **⚠️ 未实测**：未 clone、未 `cargo build`、未启动服务/客户端、未测试并发调度、缓存命中、GC、远程回调或安全边界；所有性能/正确性结论仅为 README 自述。

## 什么时候会再看

- 设计“多编码 Agent 共享构建缓存/远程编译/包与产物分发”的基础设施，需要参考细粒度 cache key、action 合并、引用图与 GC 时。
- 研究内容寻址存储、lease/pin 保留理由与可解释 GC 时。
- 做构建缓存可信性/供应链安全评估时，作为早期样本对照。

## 相关笔记

- [返回 GitHub 项目收藏索引](README.md)

## 参考来源

- [RSI-Labs/Rust-Elastic-Build（GitHub）](https://github.com/RSI-Labs/Rust-Elastic-Build)
- [项目 README](https://github.com/RSI-Labs/Rust-Elastic-Build/blob/main/README.md)
- [架构说明](https://github.com/RSI-Labs/Rust-Elastic-Build/blob/main/docs/architecture.md)
- [ungh.cc 仓库元数据](https://ungh.cc/repos/RSI-Labs/Rust-Elastic-Build)

> 核验说明：以上基于 2026-12-29 的 README 前段、Cargo.toml 摘录、文件清单与 ungh / shields 快照；未编译、未启动、未测试并发/缓存/GC/安全，授权文件缺失与未验证性质需特别注意。
