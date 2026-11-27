# bgscan：终端里的多协议 IP 扫描与隧道验证器（Go + BubbleTea TUI）

> 记录一个用 Go 写的**多协议 IP 扫描器**：ICMP / TCP / HTTP 1.1·2·3(QUIC) / DNS 加多种 DNS 隧道与 Xray 出口管理，终端 TUI 操作、结果可导出 CSV。**属"网络扫描 + 隧道 + 代理分流"类别，本库只记录元数据与结构，不写操作步骤**；需注意它**内建大量公共云 IP 段、支持导入 `vless://` / `hysteria2://` 等分享链接**，以及 README 尾部含加密货币捐赠地址。

- 状态：草稿
- 最近核验：2026-11-24（阅读默认分支 `main` 上的 `README.md` 全文与文件清单、`LICENSE`、Release 列表，用 ungh.cc 与 shields.io 取元数据；**未 clone、未构建、未运行、未扫描任何网络**）
- 适用范围：终端（TUI）；**Linux / macOS / Windows** 等可运行 Go 二进制的平台；需要网络与目标可达性

## 核心结论

**事实：它是一个多协议网络扫描 / 验证工具，用 TUI 操作。** README 自述技术栈为 **Go + BubbleTea**，协议覆盖 **ICMP、TCP、HTTP 1.1 / 2 / 3(QUIC)、DNS**，并内置多种 **DNS 隧道**（DNSTT、VayDNS、Slipstream、MasterDNS、StormDNS、TheFeed）与 **Xray** 出口管理。

**事实：它可按"链式"逐个协议往下筛。** README 说明支持链式扫描（如 **ICMP → TCP → HTTP**），每层筛掉不可用的目标；结果可导出 **CSV**，并可**回灌**继续使用。

**事实：它内建公共云 IP 段并支持导入代理分享链接。** README 提到内建 **Cloudflare / AWS / Azure / Google** 等 IP 列表；**Xray outbound 管理与测速支持 `vless://` / `vmess://` / `trojan://` / `ss://` / `hysteria2://` / `wireguard://` 等分享链接**；配置以 **TOML** 组织。

**判断：它的阅读价值主要在"终端 TUI 的分层扫描流水线"这类工程结构，不在功能本身。** 按本库长期原则，**网络扫描、DNS 隧道、代理 / 分流类别只记录元数据与结构，不提供操作步骤**。需要额外记住两点：① 这类工具的能力**同时具备"检测"与"用于规避"的两面性**，使用须自行确认合规边界；② README 尾部含**加密货币捐赠地址**（BTC / ETH / BNB / TRX），属索取捐赠，非评价。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [MohsenBg/bgscan](https://github.com/MohsenBg/bgscan) |
| 许可证 | **GPL-3.0**（根目录 `LICENSE`；README 标 `Copyright (c) 2026 MohsenBg`） |
| 主语言 | shields.io 报 **Go 97.3%** |
| 关注度 | **94 Star / 9 Fork / 1 关注 / 11 个开放 Issue / 1 位贡献者**（2026-11-24；ungh.cc 与 shields.io 两源一致） |
| 维护状态 | **2026-01-02 创建**；`pushedAt` **2026-11-23**（**活跃**）；默认分支 `main` |
| 发行版 | ungh 返回 **18 条 Release**（可能被截断，按下界看待）；最新 **`v2.12.2`**（2026-11-05） |
| 仓库文件 | `main` **631 项**（ungh.cc 文件清单，**可能不完整，仅作下界**）；含 `README.fa.md`、`CODE_OF_CONDUCT.md`、`CONTRIBUTING.md`、`SECURITY.md` |
| 捐赠 | README 尾部列出 **BTC / ETH / BNB / TRX** 地址 |

## 功能与形态

- **形态**：终端 TUI（Go + BubbleTea）。
- **协议**：ICMP / TCP / HTTP 1.1 / HTTP 2 / HTTP 3(QUIC) / DNS。
- **隧道**：DNSTT、VayDNS、Slipstream、MasterDNS、StormDNS、TheFeed 等。
- **链式扫描**：可组合（如 ICMP → TCP → HTTP）逐层筛除。
- **IP 列表**：内建 Cloudflare / AWS / Azure / Google 等公共 IP 段。
- **Xray 出口**：outbound 管理与测速，支持 `vless://` / `vmess://` / `trojan://` / `ss://` / `hysteria2://` / `wireguard://` 分享链接。
- **配置与输出**：TOML 配置；结果 **CSV** 导出 / 回灌。

## 使用前需要注意

- **⚠️ 属"网络扫描 + 隧道 + 代理分流"类别（本库只记录元数据与结构，不写操作步骤）**：其能力既可用于网络诊断，也具备用于规避的一面；使用须自行确认合规边界。
- **⚠️ 内建大量公共云 IP 段**：Cloudflare / AWS / Azure / Google 等列表内置于工具，扫描行为的影响面需自行评估。
- **⚠️ 支持导入代理分享链接**：`vless://` / `hysteria2://` 等分享链接可被导入做测速与管理；**链接来源与合规性自担**。
- **⚠️ 扫描需授权**：对非自有网络进行扫描可能触犯法律法规或服务条款，**本库不提供任何操作指引**。
- **⚠️ GPL-3.0 强 copyleft**：二次分发与衍生需遵循 GPL-3.0。
- **⚠️ 单人项目、开放 Issue 多**：**1 位贡献者 / 11 个开放 Issue**；迭代快，行为可能随版本变化。
- **⚠️ README 含捐赠地址**：尾部有 BTC / ETH / BNB / TRX 地址，属索取捐赠。
- **本笔记未做任何实测**：未 clone、未构建、未运行、未扫描任何网络；所有功能描述均取自 README 与第三方元数据，**未独立验证**。

## 什么时候会再看

- 想参考"**终端 TUI 中组织分层 / 链式扫描流水线**"的工程结构时。
- 想参考"**多协议探测统一成一个 TUI + TOML 配置 + CSV 输出**"的组织方式时。
- 想对照"**面向代理 / 分流场景的工具在 README 里如何交代边界**"时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同属代理 / 分流类别**（本库同类只记元数据与结构）：[bowel：macOS 上原生 Go 渲染的 mihomo 客户端](bowel-macOS上原生Go渲染的mihomo客户端.md)、[Custom_OpenClash_Rules](Custom_OpenClash_Rules-面向OpenClash的配置规则与覆写资源.md)、[Shadowrocket-Rules：小火箭分流规则配置](Shadowrocket-Rules-小火箭分流规则配置.md)——可对照"规则 / 客户端"与"扫描 / 测速"两类工具的分工。
- **同为 Go 编写的终端工具**：[CrunchyCleaner：Windows 与 Linux 的缓存清理 TUI](CrunchyCleaner-Windows与Linux的缓存清理TUI.md)——两者都是 **Go 单二进制 + 终端 TUI**，可对照"网络侧 TUI"与"磁盘侧 TUI"的交互设计。
- **同为"流量识别 / 网络侧探测与分析"**：[OpenGFW：可在自家网络里自建的 DPI 流量审查防火墙](OpenGFW-可自建的DPI流量审查防火墙.md)——那是**被动式的包重组与协议识别**（nftables / NFQueue 上的 DPI，含加密流量识别与 Trojan 检测）；本篇是**客户端侧的主动扫描与隧道测速**。可对照"主动探测"与"被动识别"两类网络侧工具。

## 参考来源

- 仓库主页与 `README.md`（`main` 分支，核验日期 2026-11-24）：https://github.com/MohsenBg/bgscan
- 许可：根目录 `LICENSE`（GPL-3.0）
- 元数据（Star / Fork / 关注 / Issue / 贡献者 / 创建与推送时间 / 默认分支 / Release 列表 / 文件清单）：ungh.cc 的 `repos` / `releases` / `files` 接口与 shields.io 徽章，均于 2026-11-24 核验

以上信息核验于 2026-11-24：仓库内容、Star 数与 Release 列表可能变化。**未 clone、未构建、未运行、未扫描任何网络**；文中所有功能描述均为 README 与第三方元数据自述，本笔记未独立验证。**本库对此类网络扫描 / 隧道 / 代理工具只记录元数据与结构，不提供操作指引。**
