# Shadowrocket-Rules：小火箭分流规则配置

> 一份开箱即用的 Shadowrocket 规则配置，记录它的分流思路和上游来源。节点需要自备，本笔记未在设备上实际导入验证。

- 状态：草稿
- 最近核验：2026-10-30（阅读仓库 README 与 GitHub API 元数据，未在 iOS 设备上导入使用）
- 适用范围：iOS 上的 Shadowrocket；另有同作者的 Clash 版本

## 核心结论

这是一份按服务分流的 Shadowrocket 配置，导入一条 Raw 链接即可使用，不自带节点或订阅，需要自己添加。它的价值主要在于已经把常见服务分好类并分配了默认出口：谷歌走日本、AI 服务走美国、香港券商走香港、国内服务和苹果服务直连，兜底走代理。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [LingJingMaster/Shadowrocket-Rules](https://github.com/LingJingMaster/Shadowrocket-Rules) |
| 许可证 | MIT |
| 内容形态 | 纯规则与配置文件，没有程序代码 |
| 关注度 | 1302 Star、153 Fork（2026-10-30 的 API 快照，会变动） |
| 维护状态 | 2026-02-26 创建，最近一次推送在 2026-10-21，仍在更新 |
| 配套项目 | 同作者的 [Clash-Rules](https://github.com/LingJingMaster/Clash-Rules) |

## 使用方式

仓库给出的导入流程：

1. 复制配置的 Raw 链接（默认分支为 `main`，文件为 `Shadowrocket.conf`）。
2. 打开 Shadowrocket → 配置 → 右上角 `+` → 粘贴链接 → 下载。
3. 点击已下载的配置，设为使用中。
4. 在首页添加自己的节点或订阅。
5. 做连通性测试，选择可用节点连接。

```text
https://raw.githubusercontent.com/LingJingMaster/Shadowrocket-Rules/refs/heads/main/Shadowrocket.conf
```

仓库也提供了二维码，可扫码导入。

## 分流设计

配置共 19 条优先级规则，比较特别的是这几条：

- DNS 防泄露（HTTPDNS）默认 REJECT。
- 谷歌服务（含 Gemini）默认走日本节点，可手动切香港。
- AI 服务（ChatGPT、Claude、苹果智能等）默认走美国节点。
- 券商服务（富途、moomoo、长桥、老虎、雪盈、盈透等）默认走香港节点。
- 香港银行与汇丰香港默认直连，哔哩哔哩、苹果服务、私有网络也直连。
- 最后是 GEOIP CN 直连和"漏网之鱼"兜底走代理。

邮件服务默认走 PROXY，可在 DIRECT 和地区节点之间切换。

## 规则集来源

上游规则来自公开项目，而不是全部自写：

- [blackmatrix7/ios_rule_script](https://github.com/blackmatrix7/ios_rule_script)：主要规则集。
- [iab0x00/ProxyRules](https://github.com/iab0x00/ProxyRules)：AI 服务补充规则。
- 自维护的 `Mail.list`、`Apple.list`、`HK_Broker.list`、`HSBC_HK.list`、`HK_Banks_Direct.list`：补充邮件协议端点、苹果 CDN 直连域名、券商域名与交易 IP 段、香港银行域名。

这意味着规则的准确性依赖上游项目的更新。

## 使用前需要注意

- 项目只提供规则，不提供节点和订阅，也没有机场推荐，需要自己准备。
- 默认出口是按作者的使用场景设定的（日本、香港、美国节点），换成自己的节点后需要重新调整策略组。
- 这类规则集依赖上游更新，建议定期更新配置，否则新增服务的域名可能落进兜底规则。
- 我未在 iOS 设备上导入过，配置与当前 Shadowrocket 版本的兼容性、各默认策略的实际效果都没有验证。

## 什么时候会再看

- 需要在 iOS 上把 AI、谷歌、券商、香港银行分开走不同出口时。
- 想参考它的分流优先级排序方式，或需要同一套规则的 Clash 版本时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同为"让设备对外表现与真实情况不同"的绕行手段，层面不同**：[iap2loc：跨平台 iOS 虚拟定位客户端](iap2loc-跨平台iOS虚拟定位客户端.md)——那是 iOS 侧改**设备的物理定位**（iAP2 下发 NMEA）；本篇改的是**网络分流**（哪些流量走哪里）。一个改"我在哪"、一个改"我怎么出去"（**iap2loc 属敏感工具，本站只记元数据与结构、不作背书**）。
- **服务端侧的另一条路线**：[mistgate](mistgate-自建小规模VPN车队面板.md)——那是**自建代理面板 + 节点车队**（Hysteria2 / VLESS / REALITY，AGPL-3.0、单二进制 + SQLite）；本篇是**客户端分流规则配置**。两者一个在服务端、一个在客户端，常配套使用。
- **macOS 侧的图形客户端**：[bowel](bowel-macOS上原生Go渲染的mihomo客户端.md)——那是 **macOS 上用 Go 原生渲染（不走 WebView）的 mihomo 客户端**；本篇是**规则集**（另有 Clash 版本，mihomo 可直接吃 Clash 规则）。一个提供规则、一个消费规则。
- **同涉及"网络 / 分流配置"，但一个是设备侧网络栈**：[Linux-Router](Linux-Router-把Debian设备变成路由器的Web控制台.md)——那篇是**把设备本身变成路由器 / 热点**（NetworkManager / 热点 / LAN 网段，设备侧网络栈管理）；本篇是**客户端分流规则**。想搭一台"能自己管网的家用网关"时，两篇分别覆盖"底下这台机器怎么管网"与"上面跑什么分流规则"。
- **同属代理主题**：[FreeSubsCheck](FreeSubsCheck-自动爬取并校验的免费节点订阅仓库.md)——本篇是分流规则（节点自备），那篇是用 GitHub Actions 定时爬取与校验的**外部节点订阅产物**（无许可证，来源为第三方公开池，**本库不为其来源背书**）。
- **同为"客户端侧的分流 / 规则"，平台不同**：[B-box：基于 sing-box 换 Flutter 新界面的安卓客户端](B-box-基于sing-box换Flutter新界面的安卓客户端.md)——那是 **Android 上带完整 Flutter 界面的 sing-box 客户端**（非官方分支）；本篇是 iOS 小火箭的分流规则集（另有 Clash 版本）。一个管"**规则怎么写**"，一个管"**客户端怎么用**"。

- **同属"代理"主题、指向节点来源的风险**：[Paolujichang：记录"跑路机场"的社区众包名单仓库](Paolujichang-记录跑路机场的社区众包名单仓库.md)——本篇的规则**不含节点**，节点通常来自"机场"订阅；那篇正是**对"机场"这类服务商的社区风险名单**（众包投稿、**未经核实**）。可对照"规则 / 客户端"与"服务商风险"两端。

- **同为"分流规则"但面向不同平台 / 生态**：[Custom_OpenClash_Rules](Custom_OpenClash_Rules-面向OpenClash的配置规则与覆写资源.md)——那是**围绕 OpenClash（OpenWrt / ImmortalWrt）的成套配置、订阅转换模板、规则与覆写模块**；本篇是 **iOS 小火箭**的分流规则集。可对照"**iOS 客户端规则订阅**"与"**软路由 / OpenClash 资源库**"两种形态，**两篇均属敏感类别、只记结构**。

## 参考来源

- 项目仓库与 README：https://github.com/LingJingMaster/Shadowrocket-Rules
- Clash 版本仓库：https://github.com/LingJingMaster/Clash-Rules
- 主要上游规则集：https://github.com/blackmatrix7/ios_rule_script

以上信息核验于 2026-10-30，Star 数与规则内容可能变化。未实际导入使用，效果未经验证。
