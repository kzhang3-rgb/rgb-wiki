# tcp-brutal：把 Hysteria 的 Brutal 拥塞控制移植成 TCP 内核模块

> 一句话值得记住的取舍：它是 **Hysteria 的官方子项目**——把 Hysteria 自有的 **Brutal 拥塞控制算法**做成 **Linux 内核模块（DKMS）** 用在**普通 TCP** 上：**不探测带宽，而是按你设定的速率发**，丢包时加发以把**实际到达速率**顶到目标值。v2 起**不再需要应用配合**：给一个目标地址设一次速率，去往它的**任何程序、任何 TCP 协议**都用 Brutal。**它属"代理生态组件 + 内核网络模块"，本库只记元数据与结构、不写安装 / 加载 / 配置步骤。**

- 状态：草稿
- 最近核验：2026-11-27（阅读 `master` 分支 `README.md` 全文（167 行）、根目录 `LICENSE`、文件清单（22 项）、6 个 Release 的说明与 ungh / shields 元数据；**未 clone、未编译内核模块、未加载、未运行 `brutalctl`、未改动任何路由或拥塞控制设置、未复现 README 中任何步骤**）
- 适用范围：想了解「**把自研拥塞控制算法做成 Linux 内核模块**」这种项目形态与原理的读者；以及想弄清 Hysteria 生态里「**协议 / 客户端**」与「**内核侧加速模块**」如何分工的人。**本项目属代理生态组件且需改内核网络配置，本库只记元数据与结构、不写安装与使用步骤。**

## 核心结论

**事实：它是什么。** README 自述：`TCP Brutal` 是 **[Hysteria](https://hysteria.network/) 的拥塞控制算法移植到 TCP**、以 **Linux 内核模块**形式提供；Brutal 算法本身的说明在 Hysteria 文档里。README 明确它是「**Hysteria 的官方子项目（official subproject）**」，会**与 Hysteria 内的 Brutal 实现保持同步**，并且项目有中文文档（`README.zh.md`）。

**事实：v2 的最大变化是"不再需要应用配合"。** README 顶部加粗写着：从 v2 起，TCP Brutal **不再需要应用的特殊支持**——**给一个目标地址设一次速率**，随后**去往它的每一条连接**都走 Brutal，**不分程序、不分基于 TCP 的协议**。

**事实：Brutal 的工作原理（README「How it works」，此处只记原理，不复述操作）。**
- **按设定速率直接发，不探测带宽**：与 cubic、BBR 不同，Brutal **不做带宽探测**，而是**按配置速率给数据包定速**；发生丢包时**反而多发**，以把「**实际被接收到的速率**」维持在目标值。
- **前提是你知道链路带宽**：README 明说「**它假定你知道这条路径的带宽**；设得太高，你只会制造丢包」。
- **只需一端运行**：Brutal 控制的是**发送**，线上 TCP 协议不变，**对端什么都不需要**；由于代理用户**以下载为主**，**只在服务端运行**就能拿到大部分收益。
- **分组（Groups）**：同一组内的连接**共享一个总速率**，且**不是静态均分**——谁在发谁拿，某条连接用不到自己那份就把余量让给别人。组有两种形成方式：**目标地址规则**，或**应用在该 socket 上设置 group id**。
- **规则（Rules）**：一条规则把**目标前缀**映射到一个组。要生效需要**两件事**且由 `brutalctl` 一并完成：规则本身（由模块保存在 `/proc/net/tcp_brutal/rules` 下），以及一条**让内核为该前缀的新连接选中 brutal** 的路由（README 描述其形式为「与 `ip route replace <prefix> via <gateway> congctl lock brutal proto 233` 同构」，下一跳取自当前路由表）。它创建的路由带 **`proto 233`** 标记，因此 `brutalctl` 不会碰到其它路由；可用 `noroute` 自行管理路由；**多条规则匹配时按最长前缀优先**。
- **规则只作用于新连接**：连接**建立时**才加入规则所属的组；新增规则**不影响已存在的连接**；用 `add` 改速率会对该组**实时生效**；`del` 之后**新连接不再匹配**，而**已有连接按旧速率继续**直到关闭。
- **默认锁定（Locked）**：路由的 `lock` 与规则共同作用后，**应用无法改算法或改速率**（应用若自行尝试会拿到 `EPERM`，应继续照常发送）；想允许应用自设参数要用 `nolock`。
- **不要把 brutal 设成系统默认拥塞控制**：**既无规则、也无应用设置**的连接会**按 1 Mbps 跑**；README 说没有理由把它设为默认。

**事实：工具与接口（只记名称与形态）。** 项目提供 **`brutalctl`** 命令行工具；安装走 **DKMS 方式**并由一个安装脚本下载，**要求 Linux 5.10 或更高**；另有 **NixOS flakes** 的模块接入。开发者侧接口包括：在 socket 上把拥塞控制设为 `brutal`；套接字选项 **`TCP_BRUTAL_PARAMS`（编号 23301）**，其结构含 **速率（bytes/s）、`cwnd_gain`（以 0.1 为单位，README 建议 1.5x–2x，即写 15 或 20）、`group_id`（0 表示仅本连接）**；以及只读的 **`TCP_BRUTAL_VERSION`（23302）**，返回 `major << 16 | minor << 8 | patch` 供应用判断是否支持分组（v2 为 `0x020000` 起）。规则文件 **`/proc/net/tcp_brutal/rules`** 每行是一组 `key=value`（含 `dst` / `rate` / `gain` / `lock` / `id` / `members` / `sent` 等，带实时计数），写入接受 `add` / `del` / `flush` 三种命令。

**事实：v1 与 v2 的关键差异是"分组"。** README 说 v1 **没有分组**，因此**只适用于把一切复用到单条 TCP 连接上的协议**；有了分组后，**"一条流一条连接"的协议也能用**。v2.0.0 的 Release 说明还写明：**老内核（低于 5.10）上安装脚本会停止安装并说明如何取回最后一个 v1 版本**，且 **v1 代码保留在 `v1` 分支**。

**事实：给代理协议的一条建议（README「Exchanging bandwidth in a proxy protocol」）。** Brutal 需要知道带宽，而多数 TCP 代理协议**没有**让客户端与服务端交换带宽的字段；README 建议**借用每种代理协议都有的「目标地址」字段**：支持 TCP Brutal 的客户端请求一个特殊地址（如 `_BrutalBwExchange`），服务端若接受，双方就在这条连接上交换各自带宽。

**判断：这是理解 Hysteria 生态分工的关键一块。** 之前记的 `hysteria` 是**协议与服务端**，这份是**Linux 内核侧的 TCP 拥塞控制模块**：一个解决"在自家协议上跑得快"，一个把同类算法**下沉到内核的普通 TCP 栈**，从而让**任何程序、任何 TCP 协议**都能用——这正好解释了 v2 "不再需要应用支持"为什么是它的核心卖点。**收藏它时最该记住的是这个"从自研协议下沉到内核通用能力"的路径。**

**判断：它的可靠性边界来自"前提假设"而非代码质量。** Brutal 的正确使用**强依赖你知道链路真实带宽**：README 明说设得过高**只会制造丢包**；且**无规则、无应用设置的连接会按 1 Mbps 跑**（因此作者明确反对把它设为系统默认）。这些"用错就变慢"的特性，使它**更适合懂带宽的代理运维**，而不是随便装上的通用加速。另外它**只控制发送端**、**规则重启即失效**（README 提醒需要的话写进开机脚本）。以上均来自 README 与 Release 说明，**本笔记未 clone、未编译、未加载、未运行**。

**判断：仓库归属的一条可验证线索（推断，未独立核实）。** 本仓库为 `HyNetworks/tcp-brutal`，但 **v1.0.2 / v1.0.3（2024 年）的 Release 说明里，链接指向的是 `apernet/tcp-brutal`**（PR 与 compare 链接均如此），而 **v2.0.0 / v2.0.1（2026 年）的说明则指向 `HyNetworks/tcp-brutal`**。这**倾向于说明 `apernet` 组织在此期间更名为 `HyNetworks`**（GitHub 仓库转移会保留历史 Release），但**本笔记未独立核实**这一关系——这也与 `hysteria`、`OpenGFW` 两篇里记的"`HyNetworks/*` 与 `apernet/*` 关系未核实"相互印证。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [HyNetworks/tcp-brutal](https://github.com/HyNetworks/tcp-brutal) |
| 描述（ungh） | "Hysteria's congestion control algorithm ported to TCP, as a Linux kernel module" |
| 许可证 | **GPL-3.0**（根目录 `LICENSE` 原文 "GNU GENERAL PUBLIC LICENSE / Version 3, 29 June 2007"；shields `license` 同为 GPL-3.0）——**内核模块与内核同许可，符合 GPL 要求** |
| 主语言 | **C 50.3%**（shields `languages/top`，`label` 即语言名 `c`） |
| 关注度 | **1,191 Star / 115 Fork / 12 关注**（ungh，2026-11-27）；shields 同期为 **1.2k Star / 115 Fork**（Star 取整）；**10 开放 Issue、5 贡献者**（shields，2026-11-27） |
| 创建 / 最近推送 | **2023-11-01 创建**；ungh `pushedAt` **2026-09-26**、`updatedAt` 2026-11-26；shields `last-commit` 徽章 "september"、`created-at` "november 2023" |
| 默认分支 | **`master`** |
| Release | **6 个**：`v2.0.1`（2026-09-26）、`v2.0.0`（2026-09-05）、`v1.0.3`（2024-07-30）、`v1.0.2`（2024-03-30）、`v1.0.1`（2023-11-19）、`v1.0.0`（2023-11-06）；资产均为 `tcp-brutal.dkms.tar.gz`（v2.0.1 约 12.7 KB，下载 3,747 次）+ `hashes.txt`；**v2 两个版本由 `github-actions[bot]` 自动发布**，v1.0.2 / v1.0.3 作者为 `tobyxdd` |
| 文件数 | **22**（ungh 清单，仅为下界） |
| 顶层可见项 | `README.md`、`README.zh.md`、`LICENSE`、`logo.png`、`Makefile`、`flake.nix`、`.clang-format`、`.gitignore`、`brutal_cc.c`、`brutal_rules.c`、`brutal_sockopt.c`、`brutal.h`、`example/`、`scripts/`、`tools/`、`.github/` |

## 功能与形态

**形态：一个内核模块 + 一个用户态工具 + 一套示例。** 顶层 C 源文件已透露它的分层：`brutal_cc.c`（拥塞控制算法本体，即 `tcp_congestion_ops` 实现）、`brutal_sockopt.c`（套接字选项 `TCP_BRUTAL_PARAMS` / `TCP_BRUTAL_VERSION`）、`brutal_rules.c`（目标前缀规则与 `/proc/net/tcp_brutal/rules`）、`brutal.h`（共享定义）；`tools/` 放 `brutalctl`，`example/` 是 README 提到的速度测试示例（客户端并开多条连接、共享一个速率组），`scripts/` 与 `flake.nix` 负责安装与 NixOS 接入，`Makefile` 负责编译。

**两条使用路径，v2 后以第一条为主**（只记形态，不复述命令）：
1. **系统级规则（v2 新增）**：`brutalctl` 把一个**目标前缀**映射到一个共享速率的**组**，并写好让内核为新连接选中 brutal 的**路由**（带 `proto 233` 标记）；此后**该前缀上的一切 TCP 流量**自动走 Brutal——**不需要应用改一行代码**。
2. **应用级（v1 起就有）**：支持 Brutal 的程序在 socket 上直接**设算法为 `brutal`** 并给出**速率**（可选 `cwnd_gain` 与 `group_id`），自行决定哪些连接走 Brutal。

**与 Hysteria 的关系是"同步实现"，不是"依赖"。** README 称其为 Hysteria 的官方子项目并与 Hysteria 内的 Brutal **保持同步**；但两者可独立运行：内核模块作用于**普通 TCP**，Hysteria 则在自己的协议里用 Brutal。

## 使用前需要注意

- **⚠️ 本项目属「代理生态组件 + 内核网络模块」，本库只记元数据与结构、不写安装 / 加载 / 配置 / 使用步骤。** 需要落地时请回到仓库 README、`scripts/`、`tools/` 与 `flake.nix` 原文，并自行承担后果。
- **⚠️ 它会改动系统的内核与网络配置**：以 **DKMS** 方式**编译并加载自定义内核模块**，并会**写入影响内核选路的路由**（带 `proto 233`）；加载第三方内核模块有**内核崩溃 / 不稳定 / 与内核版本不匹配**的风险，且安装脚本会**从网络拉取并执行**——请自行判断可信度与必要性。
- **⚠️ 使用门槛在于"必须知道真实带宽"**：Brutal **不探测带宽**，README 明说**设得过高速率只会制造丢包**；实际带宽写错会**让情况比默认拥塞控制更糟**。
- **⚠️ 默认速率陷阱**：**既无规则、也无应用设置**的连接会**按 1 Mbps 跑**；作者明确要求**不要**把 brutal 设为系统默认拥塞控制。
- **⚠️ 规则不持久**：**重启后规则丢失**，README 提示需要就写进开机脚本；且规则**只对建立时的新连接生效**。
- **⚠️ 默认"锁定"会拦应用**：带锁规则下应用改算法 / 改速率会收到 `EPERM`，需要应用**自行容错**（README 给了示例的处理方式）；不想锁要用 `nolock`。
- **⚠️ 平台与版本限制**：**仅 Linux**，**要求内核 5.10 或更高**；低于 5.10 时安装脚本会**停止安装**并指向最后一个 v1 版本（v1 代码保留在 `v1` 分支）。
- **⚠️ 归属关系待核实**：老 Release 指向 `apernet/tcp-brutal`、新 Release 指向 `HyNetworks/tcp-brutal`，**组织改名 / 转移的推断未独立核实**（见"核心结论"）。
- **⚠️ 合规提醒**：它常被部署在**代理服务端**提升带宽利用率；此类用途在部分国家或地区**使用可能受限或违法**，请自行了解并遵守当地法律法规。
- **⚠️ 以上均为本笔记阅读 README 与 Release 说明所得，未 clone、未编译、未加载、未运行、未复现任何步骤**；「已整理」不等于「已验证」。

## 什么时候会再看

- 想参考「**把自研拥塞控制算法做成 Linux 内核模块（DKMS）**」的**工程形态**（算法 / 套接字选项 / 规则 / 工具四层拆分，`Makefile` + `flake.nix` 双分发）时。
- 想理解 **Hysteria 生态的分工**：「协议与服务端（`hysteria`）」与「**内核侧 TCP 加速模块（本篇）**」各自负责什么、为什么 v2 要把能力"下沉到任何 TCP 协议"时。
- 想评估「**不探测带宽、按设定速率硬顶**」这类**主动式拥塞控制**的适用条件与失败模式（带宽设错即劣化、默认 1 Mbps 陷阱）时。
- 想确认 `HyNetworks/*` 与 `apernet/*` 的真实关系时（本笔记只给出**基于 Release 链接的推断**，未独立核实；`hysteria`、`OpenGFW` 两篇亦记有同一疑问）。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **它是这个项目的官方子项目 / 上游依赖**：[hysteria：抗审查的代理软件](hysteria-抗审查的代理软件.md)——那是 **Hysteria 协议与服务端**（自研 QUIC 协议、伪装 HTTP/3），**Brutal 就是它自有的拥塞控制算法**；本篇把这个算法**移植成 Linux 内核模块**作用于**普通 TCP**。**可对照"自研协议内实现"与"内核通用能力下沉"两种做加速的路径。**
- **常与服务端配套的部署场景**：[mistgate：给"自己的几台服务器"用的自建代理车队面板](mistgate-自建小规模VPN车队面板.md)——那是**服务端的代理面板 + 节点车队**（支持 Hysteria2 等）；Brutal 这类内核侧加速通常就装在**代理服务端**上提升带宽利用率。可对照"**管节点**"与"**给节点提速的内核模块**"两者的分工。

## 参考来源

- 项目仓库与 README：<https://github.com/HyNetworks/tcp-brutal>
- README 指向的 Hysteria 文档（Brutal 算法说明）：<https://hysteria.network/>（含 `https://hysteria.network/docs/advanced/Full-Server-Config/#bandwidth-behavior-explained`）
- 老 Release 说明中出现的上游仓库引用：<https://github.com/apernet/tcp-brutal>（本笔记据此**推断**组织曾更名，未独立核实）
- 元数据与徽章：ungh（<https://ungh.cc/repos/HyNetworks/tcp-brutal>）与 shields.io，核验于 2026-11-27

以上信息核验于 2026-11-27（仅阅读仓库 `master` 分支 `README.md`、`LICENSE`、文件清单、6 个 Release 说明与 ungh / shields 元数据；未 clone、未编译内核模块、未加载、未运行 `brutalctl`、未改动任何路由或拥塞控制设置、未复现 README 中任何步骤）。本笔记属"代理生态组件 / 内核网络模块"类，仅记元数据与结构，不写安装与使用步骤。
