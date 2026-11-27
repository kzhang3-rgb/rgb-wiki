# OpenGFW：可在自家网络里自建的 DPI 流量审查防火墙

> 一句话值得记住的取舍：README 自述它是「**你自己的 DIY 版中国防火长城**」——一个跑在 Linux 上、基于 **nftables / NFQueue** 的**深度包检测（DPI）流量分析与过滤**程序，能识别 HTTP / TLS / QUIC / DNS / SSH / WireGuard / OpenVPN 等协议、并做「全加密流量」识别与 Trojan 检测。**它属"流量审查 / 网络过滤"类，本库只记元数据与结构、不写安装 / 规则编写 / 使用步骤**；另需注意一个特殊背景：仓库一度被作者下架（因被一家审查方案公司抄袭），后经社区要求重新公开，作者已声明**自己不再主动开发**。

- 状态：草稿
- 最近核验：2026-11-27（阅读 `master` 分支 `README.md` 全文（45 行）、根目录 `LICENSE`、文件清单（74 项）与 ungh / shields 元数据；**未 clone、未构建、未在路由器或任何设备上运行、未编写任何规则、未复现 README 中任何步骤**）
- 适用范围：想了解「**自建 DPI 级流量识别与过滤**」这类项目的**能力边界与合规风险**的读者；不需要实际部署。**本项目属流量审查类，本库不写安装 / 配置 / 规则编写步骤。**

## 核心结论

**事实：它是什么。** README 自述：`OpenGFW` 是「**你自己的 DIY 版中国防火长城**」，以**灵活、易用的开源程序**形式**在 Linux 上**运行，自述口号是「凭什么只有当局能玩？是时候把审查能力民主化了——把网络主权的快感带进你家路由器，像专业人士一样过滤」。MIT/MPL 之外的信息不重要，重点是它是**一套在本地网络里做 DPI 与过滤的引擎**，I/O 目前**只有 NFQueue**（即经 `nftables` 把流量交给用户态处理）。

**事实：README 顶部有一段非同寻常的「下架—复公开」说明（照录要点）。** 作者称：今年早些时候**从 GitHub 下架了本仓库**，主因是发现 **Geedge Networks**（一家与中国政府关系密切、向多国政府销售审查方案的公司）**抄袭 OpenGFW 的代码并用于其产品**；作者强调 **OpenGFW 是为网络研究、广告拦截、家长控制等目的而建，从未意图助长国家审查**，看到被这样使用「与当初构建并开源的初衷根本相悖」；经内部讨论与社区要求后**决定重新公开**；**目前不打算自己主动继续开发**，会把精力放到 **Hysteria 等抗审查项目**上，但**保留仓库、接受 PR、适时发布新版本**。

**事实：自述的能力清单（README「Features」）。**
- **完整 IP/TCP 重组 + 多种协议分析器**：HTTP、TLS、QUIC、DNS、SSH、SOCKS4/5、WireGuard、OpenVPN「以及更多」。
- **对全加密流量的识别**：面向 **Shadowsocks、VMess** 等的「fully encrypted traffic」检测（README 引用了 `gfw.report` 上一篇 **USENIX Security 2023** 论文）。
- **Trojan（协议）检测**。
- **[WIP] 基于机器学习的流量分类**。
- 完整 **IPv4 / IPv6** 支持、**基于流的多核负载均衡**、**连接 offloading**。
- **基于 [expr](https://github.com/expr-lang/expr) 的规则引擎**、**规则热重载**（向进程发 `SIGHUP`）。
- 可扩展的 **analyzer / modifier 框架**、可扩展的 IO 实现（**目前只有 NFQueue**）、**[WIP] Web UI**。

**事实：README 自述的「用例」六条**：广告拦截、家长控制、恶意软件防护、**为 VPN / 代理服务做滥用防护**、流量分析（仅记录模式），以及一条玩笑式的「帮你实现独裁野心」。

**事实：README 有醒目警告。** 顶部 `[!CAUTION]` 写着「项目仍处于**非常早期的开发阶段**，**风险自负**，正在寻找贡献者」。

**事实：许可与元数据。** 根目录 `LICENSE` 为 **Mozilla Public License Version 2.0（MPL-2.0）**（原文首行 "Mozilla Public License Version 2.0"），README 徽章与 shields `license` 同为 MPL-2.0；主语言 **Go**（shields `languages/top` 返回 `label: go`、`100.0%`）。

**判断：它值得记的不是"怎么用"，而是它暴露的两件事。**
1. **DPI 与"全加密流量识别"并不神秘，也不算大工程**：一个 Go 程序 + nftables 队列，就能做到协议识别、Shadowsocks / VMess / Trojan 这类代理流量的**启发式识别**，并附上学术论文出处。对**做代理 / 抗审查**的一方来说，这是一份"对手能力清单"；对做审查的一方来说，它是一套现成零件。
2. **作者的下架—复公开说明，是一份罕见的"开源被武器化"案例**：同一份代码，作者声称被审查方案公司抄袭后用于商业审查产品，于是作者一边重新公开、一边声明退出主动开发并转向**抗审查**（Hysteria）。**这说明"中性工具"在现实中会被按最有利于权力的一端使用**，也是收藏它时最该记住的一点。

**判断：可靠性边界。** README 极短，**没有安装步骤、没有配置示例、没有部署前提**（本笔记也因此无法判断它实际好不好用）；作者已明确表示不再主动开发，**可用性与维护状态取决于社区**；仓库很新（2026-09-19 创建）、**Release 仅 1 个**。以上均来自 README 与元数据，**本笔记未 clone、未构建、未运行**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [HyNetworks/OpenGFW](https://github.com/HyNetworks/OpenGFW) |
| 描述（ungh） | "OpenGFW is your very own DIY Great Firewall of China" |
| 许可证 | **MPL-2.0**（根目录 `LICENSE` 原文首行 "Mozilla Public License Version 2.0"；README 徽章与 shields `license` 同为 MPL-2.0） |
| 主语言 | **Go 100.0%**（shields `languages/top`，`label` 即语言名 `go`） |
| 关注度 | **两源不一致**：**324 Star / 98 Fork / 0 关注**（ungh，2026-11-27）；**347 Star / 102 Fork**（shields，2026-11-27）；**1 开放 Issue、10 贡献者**（shields，2026-11-27） |
| 创建 / 最近推送 | **2026-09-19 创建**；ungh `pushedAt` **2026-10-04**、`updatedAt` 2026-11-04；shields `last-commit` 徽章 "october"、`created-at` "september" |
| 默认分支 | **`master`** |
| Release | **1 个**：`v0.4.3`（2026-10-04，说明为"修复 QUIC ClientHello 在握手跨多个包时分片时的检测"；三份 Linux 资产 `-386` / `-amd64` / `-arm64`，下载数 18 / 112 / 32）——**仓库曾下架后重新公开，更早版本的 Release 未在本次接口返回中出现** |
| 文件数 | **74**（ungh 清单，仅为下界） |
| 顶层可见项 | `README.md`、`README.zh.md`、`README.ja.md`、`LICENSE`、`main.go`、`go.mod`、`go.sum`、`.gitignore`、`analyzer/`、`engine/`、`io/`、`modifier/`、`ruleset/`、`cmd/`、`docs/`、`.github/` |

## 功能与形态

**形态是一套「内核转发 + 用户态分析」的框架，而不是一个开箱即用的成品。** 顶层目录已透露它的分层：`io/`（I/O 抽象，**目前只实现 NFQueue**）、`analyzer/`（协议分析器）、`modifier/`（数据包修改器）、`engine/`（引擎与规则调度）、`ruleset/`（规则集）、`cmd/`（命令入口）、`main.go`（单二进制入口）。README 把 `expr` 规则引擎、规则热重载（`SIGHUP`）、按流的多核负载均衡与连接 offloading 列为设计要点。

**它做的事情可以概括成一条流水线（只记结构，不复述做法）**：把经过本机 `nftables` 的流量**排入 NFQueue** → 由用户态做 **IP/TCP 重组** → 交给各**协议分析器**识别（HTTP / TLS / QUIC / DNS / SSH / SOCKS / WireGuard / OpenVPN 等）→ 对**加密流量**做启发式判定（Shadowsocks / VMess / Trojan）→ 由 **`expr` 规则**决定放行、记录或修改（modifier）。「仅记录模式」可只做流量分析不拦截。

**README 自陈的定位是"研究 / 家长控制 / 广告拦截 / 滥用防护"，措辞却是"DIY 防火长城"。** 这种自我表述的张力，与顶部那段"被审查公司抄袭后下架"的说明放在一起，构成了这个项目最值得记录的特征。

## 使用前需要注意

- **⚠️ 本项目属「流量审查 / 网络过滤」类，本库只记元数据与结构、不写安装 / 配置 / 规则编写 / 使用步骤。** 需要落地时请回到仓库 README、`docs/` 与 `ruleset/` 原文，并自行评估合法性与后果。
- **⚠️ 合规与伦理风险是首要的**：它是一套可用于**拦截、分类、识别与限制他人网络流量**的工具；在**家庭 / 企业 / 运营商 / 公共网络**中部署可能触及**监听、隐私、网络安全与审查**相关的法律与伦理问题，须自行了解并遵守所在地法律法规与所属网络的使用条款。
- **⚠️ 作者自己披露的"被武器化"背景**：README 称其代码曾被一家专营审查方案的公司（Geedge Networks）抄袭后用于其产品；作者因此一度下架并声明退出主动开发。**使用与评价它时，这一背景比技术细节更值得注意。**
- **⚠️ 项目仍在极早期**：README 自带 `[!CAUTION]`「风险自负」；Web UI 与 ML 流量分类均标注为 **[WIP]**。
- **⚠️ 维护状态取决于社区**：作者已明确表示**不再主动开发** OpenGFW（转向 Hysteria 等抗审查项目），只保留仓库并接受 PR / 适时发版。
- **⚠️ 运行平台受限**：README 定位为 **Linux** 程序，I/O **目前仅支持 NFQueue**（通常意味着要依赖 `nftables` 与队列配置）。
- **⚠️ 关注度两源不一致**（ungh 324 Star / 98 Fork vs shields 347 / 102）；**Release 仅 1 个**且仓库很新（2026-09-19 创建）。
- **⚠️ 以上均为本笔记阅读 README 与元数据所得，未 clone、未构建、未运行、未复现任何步骤**；「已整理」不等于「已验证」。

## 什么时候会再看

- 想了解「**自建 DPI 级流量识别与过滤**」这类项目的**能力清单**（重组、协议识别、加密流量识别、规则引擎、NFQueue）时。
- 想收集「**开源工具被武器化 / 被审查方案公司抄袭**」这一现象的**一手案例**（README 顶部那段说明）时。
- 想对照「**审查侧工具**」与「**抗审查侧工具**」的能力与关系时（见相关笔记：同一组织下的 Hysteria 正是"反方向"的项目）。
- 想了解「**同一团队同时（或先后）维护审查与抗审查项目**」这种少见张力时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同一组织（HyNetworks）下的"反方向"项目**：[hysteria：抗审查的代理软件](hysteria-抗审查的代理软件.md)——那是**抗审查的 QUIC 代理**（伪装成 HTTP/3 以规避检测），本篇是**做（DPI）检测与过滤**的一端；README 也明确说自己将转去投入 **Hysteria 等抗审查项目**。**两篇合看，等于同一套流量识别博弈的两端。**
- **同为"流量识别 / 网络侧探测与分析"**：[bgscan：终端里的多协议 IP 扫描与隧道验证器](bgscan-终端里的多协议IP扫描与隧道验证器.md)——那是**客户端侧的主动扫描与隧道测速**（ICMP/TCP/HTTP/DNS，含代理分享链接导入）；本篇是**被动式的包重组与协议识别**。可对照"主动探测"与"被动识别"两类网络侧工具。

## 参考来源

- 项目仓库与 README：<https://github.com/HyNetworks/OpenGFW>
- README 引用论文（全加密流量识别）：<https://gfw.report/publications/usenixsecurity23/en/>
- README 引用的规则引擎：<https://github.com/expr-lang/expr>
- 同组织下的抗审查项目：<https://github.com/HyNetworks/hysteria>
- 元数据与徽章：ungh（<https://ungh.cc/repos/HyNetworks/OpenGFW>）与 shields.io，核验于 2026-11-27

以上信息核验于 2026-11-27（仅阅读仓库 `master` 分支 `README.md`、`LICENSE`、文件清单与 ungh / shields 元数据；未 clone、未构建、未运行、未编写任何规则、未复现 README 中任何步骤）。本笔记属"流量审查 / 网络过滤"类，仅记元数据与结构，不写安装与使用步骤。
