# Ghost Proxifier Pro：按进程拦截 Winsock 的 Windows 透明代理引擎

> Windows 进程级透明代理工具：README 称用 MinHook 拦截应用层 Winsock API，让指定进程及其子进程走 HTTP/SOCKS5，而不改全局路由/装虚拟网卡，支持 TCP+UDP、Lazy Handshake 与插件 SDK。但仓库只有图标/占位/发行说明，**看不到源码也无 LICENSE 文件**，Release 二进制未签名、README 还教关 Edge 防护与绕过 SmartScreen；属注入/代理配置敏感类别，本笔记只记元数据、结构与风险，不写安装或使用步骤。

- 状态：草稿
- 最近核验：2026-12-29（读 `master` 分支 `README.md` 前段（18,100 字符）、`README-EN.md` 文件信息、ungh 文件清单（138 项）、Release 与元数据；**未下载安装包/插件、未运行、未注入任何进程、未修改 Winsock/代理设置、未审计二进制**）
- 分类：敏感类别（进程注入 / Winsock API Hook / 网络代理）；仅记录元数据、结构与风险
- 适用范围：README 称 Windows 平台，进程级透明代理，支持 TCP 与 UDP 转发到 HTTP/SOCKS5；与同名开源 CLI `liliBestCoder/ghost-proxifier`（MIT）区分

## 核心结论

- **它是什么**：`liliBestCoder/ghost-proxifier-pro`（Ghost Proxifier Pro）是 Windows 原生进程级透明代理工具：README 称通过 **MinHook 拦截应用层 Winsock API**，把拖入的进程及其子进程流量透明转发到 HTTP/SOCKS5 代理；宣称 TCP 与 UDP 双协议、无需虚拟网卡或驱动、不修改系统路由表。
- **宣称的技术特性**：进程级细粒度（指定某进程走代理，不动全局路由）；“全家桶”进程追踪——接管父进程后自动识别/拦截其启动的关联子进程；Lazy Handshake（延迟握手）兼容现代异步 IO；插件机制（插件 SDK 在官网/另一仓库，现有插件一览）；支持应用列表、启动台、运行截图、工具对比、FAQ 等章节；`icons/` 81、`update/` 3、`tools/` 2、`docs/` 1。
- **热度与发布**：ungh **777 Star / 43 Fork / 1 关注**；shields **792 Star / 43 Fork / 5 open Issue / 3 contributors / `license not identifiable by github` / 顶层语言 94.6% / last_commit=last sunday / created=march**；创建 2026-03-17，2026-12-25 推送、2026-12-27 更新；**138 项文件**（`.png` 59、`.svg` 40、`.html` 13、`.md` 4、`.txt` 4、`.css` 4、`.jpg` 3、无扩展名 2），`icons/` 81、根 49、`update/` 3、`.github/` 2、`tools/` 2、`docs/` 1；**10 个 Release**，最新 `v1.3.0`（2026-12-07 11:38，附件约 5.78 MB 与 8.03 MB 下载 587/1047 次 + 小文件），`v1.2.2`（2026-11-10，4.53/5.24 MB）、`v1.2.1`（2026-10-10）在前；**无 LICENSE 文件、无源码清单（仅图标/HTML/更新文件）**。
- **许可与开源口径**：README 顶部推广“Ghost Proxifier 开源版”——另一仓库 `liliBestCoder/ghost-proxifier`，纯命令行、MIT；**本仓库 Pro 未见开源许可证、未见应用源码，仅发行二进制与营销/文档资源**。因此不能把 Pro 称为开源软件；shields 也报 license not identifiable。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [liliBestCoder/ghost-proxifier-pro](https://github.com/liliBestCoder/ghost-proxifier-pro) |
| GitHub 描述 | Ghost Proxifier Pro：Windows 进程级透明代理引擎，MinHook 拦截 Winsock API，指定进程及子进程走 HTTP/SOCKS5，支持 TCP/UDP、延迟握手等 |
| 许可 | **仓库无 LICENSE 文件**；shields 报 `not identifiable by github`。README 称另一开源版 CLI `ghost-proxifier` 为 MIT，但不等于 Pro 授权；Pro 源码未在仓库中，默认保留权利 |
| 主语言 | shields 顶层语言 94.6%；文件以图标/网站/文档为主（`.png` 59、`.svg` 40、`.html` 13），**无应用源码**；看不到 C/C++/Rust 实现文件 |
| 统计（ungh） | **777 Star / 43 Fork / 1 关注**；shields：**792 Star / 43 Fork / 5 open Issue / 3 contributors** |
| 创建 / 更新 / 推送 | **2026-03-17T07:48:04Z / 2026-12-27T04:31:46Z / 2026-12-25T19:46:43Z**；默认分支 **`master`** |
| Release | **10 个**，最新 `v1.3.0`（2026-12-07），v1.2.2（2026-11-10）、v1.2.1（2026-10-10）；每版多个 4–8 MB 附件与 330/393 B 小文件；**无 Release notes 正文** |
| 文件清单 | **138 项（ungh 下界）**：`icons/`（81）、根 49、`update/`（3）、`.github/`（2）、`tools/`（2）、`docs/`（1）；`.md` 4、`.html` 13、`.txt` 4、`.png` 59、`.svg` 40 |
| 文档/生态 | `README.md` 18,100 字符、`README-EN.md` 26,301 字符；官网 ghostproxifier.com；插件 SDK 文档外链；QQ 群/TG 频道/群组入口；赞助商；Bilibili 使用视频；应用图标/截图；更新器目录 `update/` |

## 功能与形态

**（一）进程级代理拦截而非全局代理。** README 对比传统全局代理/TUN：不改系统全局路由表、不装虚拟网卡/驱动，改为在目标进程内 hook Winsock API，把连接重定向到代理；可按进程指定规则，理论上只影响选定进程，避免与 VPN/其他代理路由冲突；支持 TCP 与 UDP。

**（二）“全家桶”子进程追踪与延迟握手。** Pro 宣称识别父进程派生的所有子进程并自动套用代理规则（对 Chrome/Electron/游戏启动器等多进程应用有用）；Lazy Handshake 声称在不破坏异步 IO 的前提下延迟握手；这两点均属 README 自述，闭源二进制无法审计。

**（三）插件与更新。** README 有插件机制与 SDK 外链，`update/` 3 项显示自带更新器/更新描述；插件可能扩展特定应用/协议，但也意味着要加载更多第三方代码；`icons/` 81 与根 49 多为图标/截图/HTML，不构成可审计源码。

**（四）分发与社群。** v1.3.0 等 Release 提供两个约 5–8 MB 主附件（安装版/便携版或不同架构，README 摘要未说明具体名称）与小校验/说明文件；官网、TG 频道/群组、QQ 群、B 站视频、赞助商；项目 2026-03 创建后持续更新到 v1.3.0。

## 使用前需要注意

- **⚠️ 闭源二进制 + 进程注入 + 未签名**：仓库无源码、无 LICENSE，Release 只有预构建包；README 自己承认**未购买微软代码签名证书**，部分杀毒软件会报毒、SmartScreen 会拦截；其核心行为是在其他进程内注入 MinHook/Winsock Hook，这与安全软件的可疑行为特征一致，无法从仓库验证无后门/无数据外传。不要关闭安全软件或在主力/工作设备上运行来源不明构建。
- **⚠️ README 的风险绕过指引**：README 指导用户在 Edge 临时关闭“防止有害网站和下载”、在 SmartScreen 点“更多信息→仍要运行”——即使作者称是误报，这也是高风险操作，会同时放过真正恶意下载；本笔记不转载这些步骤；如确需验证，应在隔离虚拟机、独立账号、可回滚快照中进行，并由独立安全团队审计二进制/网络行为。
- **⚠️ 注入稳定性和系统/游戏兼容性**：Hook 其他进程可能导致崩溃、竞态、异步 IO 卡死、游戏反作弊/EDR 冲突；README 要求注入前完全退出目标程序（重复启动/子进程覆盖）；与 Windows 更新、应用自更新、沙箱/受保护进程兼容性未知；UDP 转发尤其易破坏游戏/语音/QUIC。
- **⚠️ 代理流量与合规**：配置 HTTP/SOCKS5 代理后，目标进程所有 TCP/UDP（含 DNS、局域网、内网、支付、更新）都可能被重定向；代理运营者可见目标/流量元数据，错误规则可让内网/银行应用走代理或泄露数据；仅在你拥有/获授权的网络与设备使用并遵守法律/服务条款；本笔记不提供安装、注入或规则设置步骤。
- **⚠️ 无源码/许可与“开源版”区别**：README 用“开源版 CLI（MIT）”为 Pro 引流，但 Pro 仓库本身无源码、无 LICENSE；不能审计或自由再分发 Pro；第三方插件 SDK/插件仓库、官网下载、TG 群文件可能不是原版，存在供应链与仿冒风险。
- **⚠️ 热度数据与版本**：777★/43 fork/5 open Issue/3 contributors；10 Release 但无 release notes，版本差异/修复内容不明；不轻信“零侵入/高兼容/完美兼容”等营销措辞。
- **⚠️ 未实测**：未下载、未运行、未注入、未读取二进制；所有机制与能力仅来自 README 与元数据，实际是否安全/可用均未验证。

## 什么时候会再看

- 仅作为“进程级 Winsock Hook 代理 vs 全局路由/TUN/规则分流”的架构对比样本，或在隔离环境做安全评估对象时。
- 评估闭源网络工具的未签名分发、SmartScreen/AV 绕过指引、进程注入与供应链风险时。
- 对比规则分流方案（v2ray-rules-dat-enhanced / Shadowrocket 规则）与进程级拦截方案时（只看设计，不实操）。

## 相关笔记

- [返回 GitHub 项目收藏索引](README.md)
- [v2ray-rules-dat-enhanced：每日自动构建的双内核分流与去广告路由规则](v2ray-rules-dat-enhanced-每日自动构建的双内核分流与去广告路由规则.md)
- [Shadowrocket-ADBlock-Rules-Forever：每日自动构建的 iOS Shadowrocket 分流与去广告规则](Shadowrocket-ADBlock-Rules-Forever-每日自动构建的iOS-Shadowrocket分流失广告规则.md)

## 参考来源

- [liliBestCoder/ghost-proxifier-pro（GitHub）](https://github.com/liliBestCoder/ghost-proxifier-pro)
- [项目 README](https://github.com/liliBestCoder/ghost-proxifier-pro/blob/master/README.md)
- [项目 README（English）](https://github.com/liliBestCoder/ghost-proxifier-pro/blob/master/README-EN.md)
- [ungh.cc 仓库元数据](https://ungh.cc/repos/liliBestCoder/ghost-proxifier-pro)

> 核验说明：以上基于 2026-12-29 的 README 前段、文件清单、Release 与 ungh / shields 快照；未下载、未运行、未审计二进制，安全性/兼容性均未验证；本笔记不提供安装、签名绕过、注入或代理配置步骤。
