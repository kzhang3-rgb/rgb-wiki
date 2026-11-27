# Hysteria：抗审查的代理软件

> 这篇笔记记录 GitHub 仓库 `HyNetworks/hysteria` 的元数据与自述结构，用于了解"抗审查代理 / QUIC 代理"这类项目。
> 三件最该先记住的事：其一，仓库自述为**强大、极快、抗审查的开源代理软件**，协议**伪装成标准 HTTP/3**以规避检测；其二，本项目关注度很高（**约 22,986 Star**），但本 README 的徽章与社区链接**指向的是 `apernet/hysteria`**，本仓库与官方仓库的关系**未经核实**；其三，代理/翻墙类软件在部分国家或地区**使用可能受限或违法**，请自行了解并遵守当地法律法规。
> 本笔记仅基于元数据与文本文件阅读整理，**未 clone、未构建、未安装、未运行**该项目。

- 状态：草稿
- 最近核验：2026-11-27（阅读 `master` 分支 `README.md`（3,065 B）、`LICENSE.md`（MIT，1,044 B）、文件清单（348 项）与 ungh.cc / shields.io 元数据；**未 clone、未构建、未安装、未运行 `hysteria`、未使用任何代理功能**）
- 适用范围：想了解"抗审查代理 / QUIC 代理"这类项目的读者与研究者（**本笔记只记元数据与结构，不含任何部署、配置或使用方法**）

## 核心结论

**项目自述（事实）**：仓库描述为 `Hysteria is powerful, lightning-fast, and censorship-resistant open-source proxy software`；README 列出六项特性——多种运行模式（SOCKS5、HTTP Proxy、TCP/UDP Forwarding、Linux TProxy、TUN）；基于**定制 QUIC 协议**，在不可靠、有丢包网络上性能优异；协议**伪装成标准 HTTP/3 流量**，使审查者难以在不造成大范围附带损害的前提下检测与封锁；跨平台，为主流平台与架构提供构建并提供多种第三方应用；内置自定义鉴权、流量统计与访问控制，便于集成；有较完整的规范文档与代码供开发者贡献或自建应用。README 给出的文档入口为 `https://v2.hysteria.network/`、中文文档 `https://v2.hysteria.network/zh/`、旧版 1.x 文档 `https://v1.hysteria.network/`。

**我的判断（未经实测）**：从描述与文档结构看，这是一个已进入 2.x 阶段的成熟代理项目，生态（第三方应用、多平台构建）较完整。但需要特别指出：本 README 的许可证徽章指向相对路径 `LICENSE.md`，而 Release、Discussions 徽章与 star-history 图的仓库名均写为 **`apernet/hysteria`**（官方仓库），Telegram 社群链接亦为 `t.me/hysteria_github`——也就是说，**本 README 指向 `apernet/hysteria`**。因此**本仓库 `HyNetworks/hysteria` 与官方 `apernet/hysteria` 的关系（fork / 镜像 / 组织改名）未经核实**，无法据此判断哪一方是所谓"官方"、哪一方是拷贝。以上均为**未经实测**的文本观察，不做真伪或优劣判断。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [HyNetworks/hysteria](https://github.com/HyNetworks/hysteria) |
| 描述 | `Hysteria is powerful, lightning-fast, and censorship-resistant open-source proxy software` |
| 许可证 | **MIT**（`LICENSE.md` 1,044 B，版权署名 "Copyright 2023 Toby"） |
| 主语言 | shields.io 报告主语言占比 **93.6%**（**未核实语言名**；从 README 与项目性质看应为 **Go**，此项为推断，未经核实） |
| 技术栈 | 定制 **QUIC** 协议、伪装为 **HTTP/3** 流量（自述）；主语言按上项推断为 Go（未经核实） |
| 关注度 | **22,986 Star / 2,295 Fork / 148 关注**（ungh.cc）；shields.io 徽章报约 **23k / 2.3k**（两种口径并存） |
| 开放 Issue / 贡献者 | **241 开放 Issue / 37 贡献者**（shields.io） |
| 维护状态 | 2020-04-21 创建，2026-11-19 最近 push（ungh.cc）；持续提交并持续发版 |
| 默认分支 | master |
| 发行版 | **≥30 Release**，最新 **app/v2.14.0**（补抓 ungh releases） |
| 体积 | **348 文件**（ungh.cc 文件清单，属下界） |
| 备注 | README 徽章与社区链接指向 **apernet/hysteria**；本仓库与官方关系**未核实** |

## 功能与形态

以下均按 README「自述」口径整理，只描述结构，不写使用方法：

- 自述为"多面手"：覆盖 SOCKS5、HTTP Proxy、TCP/UDP Forwarding、Linux TProxy、TUN 等多种模式，并称仍在持续扩充。
- 自述为"极快"：以**定制 QUIC 协议**为底层，面向不可靠、有丢包的网络的性能表现。
- 自述为"抗审查"：协议**伪装成标准 HTTP/3 流量**，目标是让审查者难以检测和封锁而不同时影响大量正常流量。
- 自述为"跨平台"：为主流平台与架构提供构建，并配套一批第三方应用。
- 自述为"易集成"：内置**自定义鉴权、流量统计与访问控制**等能力，便于接入既有基础设施。
- 自述为"文档友好"：对外提供规范与代码，供开发者贡献或自建应用，并配套社群。
- 文档形态：分 2.x 文档（`https://v2.hysteria.network/`，含中文 `https://v2.hysteria.network/zh/`）与 1.x 旧版文档（`https://v1.hysteria.network/`）。

## 使用前需要注意

- **⚠️ 仓库来源未核实**：本 README 的 Release、Discussions 徽章与 star-history 图均指向 **`apernet/hysteria`**，而本仓库为 `HyNetworks/hysteria`；**两者关系（fork / 镜像 / 组织改名）未经核实**，请勿据此断言谁是官方、谁是拷贝。
- **⚠️ README 指向官方仓库**：徽章与社群链接指向 `apernet/hysteria`（如 `https://github.com/apernet/hysteria/releases`、`https://github.com/apernet/hysteria/discussions`、`https://t.me/hysteria_github`），使用前请自行判断来源可信度。
- **⚠️ 合规风险**：代理 / 翻墙类软件在部分国家或地区**使用可能受限或违法**，请自行了解并遵守当地法律法规。
- **⚠️ 安装与使用风险自负**：本笔记不含任何安装步骤、配置方法或使用教程；如需实际部署，安全与合规风险需自行承担。
- **⚠️ 维护压力**：shields.io 显示 **241 开放 Issue**，数量较大，可能反映维护与响应压力。
- **⚠️ 自述未经实测**：协议"伪装成标准 HTTP/3""抗审查""极快"等均为 README 自述，本笔记**未做任何实测或抓包验证**。
- **⚠️ 语言信息未核实**：主语言 93.6% 由 shields.io 徽章给出，**语言名未经核实**，笔记中据项目性质推断为 Go，属未经确认的推断。

## 什么时候会再看

- 需要确认 `HyNetworks/hysteria` 与 `apernet/hysteria` 的真实关系（是否为 fork / 镜像 / 组织改名）时。
- 需要核对 Star / Fork / Issue / Contributor 等易变关注度数据是否发生较大变化时。
- 需要对照 2.x 与 1.x 文档差异，或核对 README 是否更新（如徽章指向是否变化）时。
- 需要在代理 / QUIC 代理类项目中做横向比较（如与 sing-box、mihomo 生态对比）时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [B-box：基于 sing-box 换 Flutter 新界面的安卓客户端](B-box-基于sing-box换Flutter新界面的安卓客户端.md)。
- [bowel：macOS 上原生 Go 渲染的 mihomo 客户端](bowel-macOS上原生Go渲染的mihomo客户端.md)。
- **同一组织（HyNetworks）下的"审查侧"项目**：[OpenGFW：可在自家网络里自建的 DPI 流量审查防火墙](OpenGFW-可自建的DPI流量审查防火墙.md)——那是**做（DPI）检测与过滤**的一端（MPL-2.0、Go、基于 nftables / NFQueue，能识别 Shadowsocks / VMess / Trojan 等加密流量），本篇是**抗审查的一端**；其 README 也称作者将转去投入"**Hysteria 等抗审查项目**"。**两篇合看，等于同一套流量识别博弈的两端。**
- **同组织的"内核侧加速模块"**：[tcp-brutal：把 Hysteria 的 Brutal 拥塞控制移植成 TCP 内核模块](tcp-brutal-Hysteria的TCP拥塞控制内核模块.md)——那是**把本篇自有的 Brutal 拥塞控制算法做成 Linux 内核模块、作用于普通 TCP** 的一端（不探测带宽、按设定速率硬顶；v2 起任何程序 / 任何基于 TCP 的协议都能走）；本篇是**协议与服务端**。**Brutal 就是本篇自有的拥塞控制算法**，可对照"**自研协议内实现**"与"**下沉到内核通用能力**"两种做加速的路径。

## 参考来源

- GitHub 仓库：<https://github.com/HyNetworks/hysteria>
- 官方文档（README 指向）：<https://v2.hysteria.network/>
- 中文文档（README 指向）：<https://v2.hysteria.network/zh/>
- 旧版 1.x 文档（README 指向）：<https://v1.hysteria.network/>
- README 徽章与社群所指向的仓库：<https://github.com/apernet/hysteria>（关系未核实）
- 原文：`README.md`（3,065 B）、`LICENSE.md`（1,044 B，MIT）
- 元数据来源：ungh.cc（`repos` / `releases` / `files`）与 shields.io 徽章，均于 2026-11-27 核验

以上信息核验于 2026-11-27。
