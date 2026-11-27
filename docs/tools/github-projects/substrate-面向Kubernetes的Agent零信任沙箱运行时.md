# substrate：面向 Kubernetes 的 Agent 零信任沙箱运行时

> 记录这个把"大量、不可信、大部分时间空闲的 Agent"跑在 Kubernetes 上、靠快照/恢复做高密度复用的安全运行时（`agent-substrate/substrate`，README 副标题 `Zero-trust sandboxing for millions of agents on Kubernetes.`）。三条先记住：**它只支持 VM 级沙箱（gVisor `runsc` 或 Cloud Hypervisor microVM），明确不支持普通 Linux 容器**；**它是运行时而非 Agent SDK**（跑标准 OCI 镜像、框架无关）；**许可证 Apache-2.0、默认分支 `main`、项目自称已到 1.0**。

- 状态：草稿
- 最近核验：2026-11-27（阅读 `main` 分支 `README.md`、`LICENSE`、文件清单（13,935 项，含 `vendor/`，属下界）与顶层文件、ungh.cc / shields.io 元数据、Release 列表；**未 clone、未安装、未建 kind 集群、未运行、未启动任何 Agent**）
- 适用范围：**标准 Kubernetes 集群**（官方称瞄准最新稳定版与上一个 minor；本地开发需 Go + `kubectl` + `docker`，用 `kind`）；目标负载是"自主、不可信、大多空闲"的 Agent，也覆盖推理 / 训练 / 强化学习；需 Linux 宿主（要跑上千沙箱时需调大内核 neighbor table）

## 核心结论

**项目自述（事实）**：README 描述为 `Agent Substrate: the core system`，副标题 `Zero-trust sandboxing for millions of agents on Kubernetes.` 一句话——**一个安全加固、零信任的 Agent 沙箱运行时**，自称比标准容器密度高约 10 倍、恢复在 500ms 内、每秒 500+ 次激活，支持微虚拟机与 gVisor 等多种沙箱技术，并把一组"actor（有状态工作负载，如 Agent）"映射到一小池就绪的"worker"上：Agent 大多时间在等模型 / 工具 / 人，于是把空闲 actor 从内存里快照出去、来请求时再恢复。

**四个最该记住的点：**

1. **它明确"不是 Agent SDK"，而是底下的运行时。** README 自述 "Substrate is a low-opinion runtime, not an agent SDK."，跑的是标准 OCI 容器镜像、在 gVisor 或 microVM 沙箱里、安全策略在负载之外执行，因此"任何技术栈的 Agent 无需改 SDK 即可托管"。
2. **沙箱是 VM 级、普通容器不支持。** README 安全模型第一条即：每个 actor 都跑在专用 **gVisor（`runsc`）** 或 **Cloud Hypervisor microVM** 沙箱里，计算 / 网络 / 存储隔离，"Plain Linux containers are not supported."
3. **安全模型围绕"零凭据 + 默认拒绝"。** 每个活跃 actor 默认拿到短时 **SPIFFE X.509** 身份；**沙箱内不持有任何 API Key / 云令牌 / actor JWT**，凭据由内置出口网关 `atenet-egress` 在**沙箱之外**注入到被批准的出站请求里；网络默认拒绝、无 actor 间的横向通路，出口流量受网关约束；网关本身是可替换的**策略执行点（PEP）**。
4. **它跑在标准 Kubernetes 上，只加 Agent 特有的调度、快照、身份与网络中介。** 复用 Pods、autoscaling、NetworkPolicies，目标是让 agentic / 推理 / 训练 / 强化学习负载共用一层基础设施平面。

**我的判断（未经实测）**：这是一个**体量大、热度高但历史很短**的基础设施项目（8,000+ Star，2026-05 才创建），方向是把"**Agent 隔离与调度**"做成集群级的一等公民，与 Simon Willison 常说的"把不可信代码关进沙箱"是同一问题域。它的取舍很鲜明：**用 VM 级隔离换安全、用快照/恢复换密度**，代价是**必须有一个 Kubernetes 集群**且宿主支持 gVisor / Cloud Hypervisor（普通容器被明确排除），上手成本远高于"装个依赖跑起来"。另外要留意：README 自称"1.0、承诺公共 API / CLI / 配置格式兼容"，但同页又写 "the project is VERY young"、且**可能在近期不 review 不契合核心目标的贡献**——**成熟度承诺与项目自述的"非常年轻"之间存在张力**。所有功能与描述**均照录 README 与元数据，我未 clone、未安装、未运行、未建集群**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [agent-substrate/substrate](https://github.com/agent-substrate/substrate) |
| 描述 | `Agent Substrate: the core system` |
| 官网 / 文档 | <https://ate.dev>（架构、安全、API、CLI 等文档在仓库 `docs/` 下；GKE 安装见官方指南 <https://docs.cloud.google.com/kubernetes-engine/ai-ml/install-overview-substrate>） |
| 许可证 | **Apache-2.0**（根 `LICENSE`，11,358 字节） |
| 主语言 | **Go 90.2%**（shields.io `languages/top`，2026-11-27） |
| 技术栈 | **Go** · **Kubernetes**（kind 本地集群） · **gVisor（`runsc`）** / **Cloud Hypervisor microVM** · **SPIFFE** 身份 · **Envoy**（`atenet` 路由/代理） · **Protobuf / buf** · Envoy + `kubectl-ate` CLI |
| 关注度 | **8,426 Star / 937 Fork / 38 关注**（ungh.cc，2026-11-27）/ **约 8.4k Star / 约 942 Fork**（shields.io） |
| 开放 Issue / 贡献者 | **636 开放 Issue**、**138 贡献者**（shields.io，2026-11-27） |
| 维护状态 | **2026-05-13 创建**；`pushedAt` 2026-11-25、`updatedAt` 2026-11-26（ungh）；**活跃** |
| 默认分支 | **`main`** |
| 发行版 | **12 Release**（ungh 上限约 30，按下界看待）；最新 **`v1.0.1`**（2026-11-20），里程碑 **`v1.0.0`**（"Fully armed and operational"，2026-11-05），此前有 `v1.0.0-rc.1/2/3` |
| 体积 | **13,935 文件**（ungh 文件清单，属下界，且含 `vendor/` 下 vendored 依赖） |
| 仓库根目录要点 | `README.md`、`LICENSE`、`CONTRIBUTING.md`、`GOVERNANCE.md`、`MAINTAINERS.md`、`CODE_OF_CONDUCT.md`、`AGENTS.md`、`go.mod` / `go.sum`、`buf.yaml`、`.golangci.yaml`、`cmd/`、`demos/`、`docs/`、`hack/`、`benchmarking/`、`site/`、`vendor/`、`logo/` |

## 架构与安全模型

**安全原则（README 自述，逐条引）：**

- **Always sandboxed, VM-grade boundaries**：每个 actor 都在专用 gVisor（`runsc`）或 Cloud Hypervisor microVM 里，计算 / 网络 / 存储隔离，**不支持纯 Linux 容器**。
- **Per-agent cryptographic identity**：每个活跃 actor 默认获得短时 **SPIFFE X.509** 证书，出口网关可按需签发 per-actor **JWT**，两者携带 actor 身份与 atespace，并设计为可与外部身份系统联邦。
- **Zero credentials in the sandbox**：actor 从不持有身份 JWT / 证书、API Key 或云令牌；内置出口网关 `atenet-egress` 在沙箱外注入凭据，因此被提示注入或攻破的 agent "没有东西可外泄"。
- **Default-deny networking**：actor 起始只有私有网络栈、无入站（除经入口路由器 `atenet-router`）、无 actor 间或到控制面的横向访问，出站受出口网关限制。
- **Pluggable policy at the edge**：出口网关作为**外部策略执行点（PEP）**，可整套替换，从而挂接自己的授权 / DLP / 提示注入扫描 / 云 IAM，策略代码不进不可信沙箱。

**核心命令（README「Tour」）**：`cmd/ateapi`（gRPC 控制面 API）、`cmd/atelet`（节点级 DaemonSet，监管 worker pod、协调快照）、`cmd/atecontroller`（调谐 WorkerPool 的 K8s 控制器）、`cmd/ate-idp-server`（actor JWT 的 OIDC 发现与密钥集）、`cmd/atenet`（Envoy 路由与代理 sidecar）、`cmd/ateworker-gvisor` / `cmd/ateworker-microvm`（沙箱内执行 checkpoint / restore、或跑 cloud-hypervisor VM）、`cmd/podcertcontroller`、`cmd/kubectl-ate`（CLI）、`cmd/benchmarking`（含 `glutton` 压测）。核心概念以 Actor / Atespace / ActorTemplate / WorkerPool / Worker 组织（见 `docs/reference/glossary.md`）。

**框架无关与生态**：README 点名兼容 **ADK、LangChain、Claude Code / Codex / Antigravity、MCP**（可把 MCP server 以 Substrate Actor 部署）；生态举例 **Google [`google/ax`]（Agent Executor）** 与 CNCF Sandbox 项目 **kagent**。演示含 Counter、Sandbox(Antigravity)、Claude Code Multiplex、Multi-Template、Request Parking 等。

## 使用前需要注意

- **⚠️ 只支持 VM 级沙箱，不支持普通 Linux 容器。** 你需要宿主具备 **gVisor（`runsc`）或 Cloud Hypervisor microVM** 能力；想用普通容器的方案在这里行不通——这是它安全模型的硬前提，也是选型能否落地的前提。
- **⚠️ 它必须跑在 Kubernetes 上。** README 的 Quickstart 面向 `kind` 本地集群（`hack/create-kind-cluster.sh`），正式环境走 GKE 等；**这意味着一整套 K8s 运维**（Pods、autoscaling、NetworkPolicies），不是"单机装个包"就能体验。
- **⚠️ "1.0 兼容承诺"与"项目非常年轻"并存。** README 自称 1.0、承诺公共 API / CLI / 配置格式不随小版本破坏，但同页写 "the project is VERY young" 且**近期可能不 review 不契合目标的贡献**——把兼容承诺当作方向而非保证。
- **⚠️ 安全模型全部来自 README 自述，未审计代码。** 零凭据、默认拒绝、MITM 拦截、SPIFFE/JWT 联邦等均为文档描述；**我在架构与威胁模型层面只听自述，未读实现、未做任何验证**。
- **⚠️ 上游依赖链与宿主调整。** 跑上千沙箱需调大内核 neighbor table（`net.ipv4.neigh.default.gc_thresh1/2/3`）；依赖 gVisor / Envoy / SPIFFE 等外部组件，升级与兼容需自行跟踪。
- **⚠️ 关注度高但历史很短。** 2026-05 创建至今约半年，Star / Fork / 贡献者涨得快、636 个开放 Issue 也说明仍在快速演进期。
- **⚠️ 本笔记只读 `README.md` / `LICENSE` / 文件清单 / 元数据与 Release**；Star / Fork / Issue / 贡献者等数字为 2026-11-27 快照，会随时间变化。

## 什么时候会再看

- 想在 **Kubernetes 上高密度、安全地托管大量 Agent / 工具**（尤其"大多空闲、按需唤醒"的形态）时；
- 想参考"**把空闲 actor 快照出内存、按请求恢复**"与"**凭据只在沙箱外的出口网关注入**"这两条架构取舍的落地方式时；
- 想参考 **SPIFFE 身份 + 默认拒绝网络 + 可插拔 PEP** 这套零信任边界写法时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [cua](cua-面向计算机操作Agent的驱动与沙箱.md)：那是 trycua 的"**驱动 + 跨 OS 沙箱 + 基准**"组合（本机 VM / 容器、桌面级 computer-use）；本篇是**集群级、VM 级隔离的 Agent 运行时**——一个偏"单机 / 桌面操作"，一个偏"Kubernetes 上大规模托管"，同属"给不可信 Agent 造隔离"这一层，侧重点不同。
- [t3code](t3code-把编码智能体收进一个控制平面.md)：那是把本机编码 Agent 收进统一**控制面**（上层，管人机交互）；本篇是跑 Agent 的**运行时**（底层，管隔离与调度）——一个在"控制层"、一个在"执行层"，可对照"统一入口"与"安全底座"两种定位。

## 参考来源

- 项目仓库与 README：https://github.com/agent-substrate/substrate ；README 原始文件：https://raw.githubusercontent.com/agent-substrate/substrate/main/README.md
- 许可证（Apache-2.0）：https://raw.githubusercontent.com/agent-substrate/substrate/main/LICENSE
- 项目站（README 链接）：https://ate.dev ；GKE 安装指南：https://docs.cloud.google.com/kubernetes-engine/ai-ml/install-overview-substrate ；GKE 安装器源码：https://github.com/ai-on-gke/substrate-gke
- 生态：https://github.com/google/ax 、https://github.com/kagent-dev/kagent
- 元数据 / Release / 文件清单（ungh.cc 镜像）：https://ungh.cc/repos/agent-substrate/substrate 、https://ungh.cc/repos/agent-substrate/substrate/releases 、https://ungh.cc/repos/agent-substrate/substrate/files/main
- 徽章（许可 / Star / Fork / Issue / 贡献者 / 主语言 / 创建时间）：https://img.shields.io/github/license/agent-substrate/substrate.json 等

以上信息核验于 2026-11-27。未 clone / 未安装 / 未运行。
