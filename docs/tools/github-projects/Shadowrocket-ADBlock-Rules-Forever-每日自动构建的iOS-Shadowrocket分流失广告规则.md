# Shadowrocket-ADBlock-Rules-Forever：每日自动构建的 iOS Shadowrocket 分流失广告规则

> 33k Star 的 iOS Shadowrocket 规则集，每天北京时间 8:00 由 Python 按模板重新生成 `.conf`：自动转换 GFWList/EasyList/乘风等广告与代理规则，提供黑/白名单、国内外划分、直连/代理、回国、仅去广告与懒人配置等 13 种选择。它是纯文本规则、不是代理软件本身；README 夹带强烈政治立场文字，需与技术内容分开看。

- 状态：草稿
- 最近核验：2026-12-29（读 `release` 分支 `readme.md`（9,624 字符）前段/目录、ungh 文件清单（33 项）、Release 与元数据；**未安装 Shadowrocket、未导入任何 `.conf`、未在 iOS 上联网验证规则**）
- 适用范围：iOS/iPadOS 的 Shadowrocket（付费代理客户端）规则文件；生成分支为 `release`，规则更新时间为 README 所述每日北京时间 8:00

## 核心结论

- **它是什么**：`Johnshall/Shadowrocket-ADBlock-Rules-Forever` 自称“最完善的 iOS Shadowrocket 规则”。规则是纯文本 `.conf`，只定义哪些域名直连/走代理、哪些广告或跟踪域名要拦截；**无法提供代理节点或“魔法上网”功能**，必须自备 Shadowrocket 与代理服务器。
- **怎么生成**：README 说由 Python 按模板定期自动生成，上游包括 GFWList（转黑名单）、Greatfire Analyzer 的屏蔽域名、EasyList / EasyList China / Peter Lowe 广告与隐私跟踪列表、乘风规则，并优化 Apple 及 CDN 域名、Top500 直连表与代理组懒人配置；规则每日 8:00 重新构建并发布到 `release` 分支。
- **规则矩阵**：黑名单/白名单 × 去广告与否、国内外划分 × 去广告与否、全局直连、全局代理、回国规则、仅去广告、懒人配置（含策略组）等 13 类；README 给出按“哪些网站必须代理/直连”选择的表格，所有规则默认局域网直连。
- **热度与维护**：ungh **32,886 Star / 2,164 Fork / 141 关注**；shields **33k / 2.2k Fork / 17 open Issue / 1 contributor / license not identifiable by github / top lang none / last_commit yesterday**；创建 2021-12-06，2026-12-13 元数据更新、2026-12-12 最后推送；**33 项文件**（`.png` 14、`.conf` 14、`.yml` 2、`.url` 1、`.md` 1），根目录 16、`figure/` 15、`.github/` 2；**1 个 Release**：`v1.0.0` “Time to say Goodbye.”（2022-10-23，prerelease，无附件，更像历史告别标记）。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [Johnshall/Shadowrocket-ADBlock-Rules-Forever](https://github.com/Johnshall/Shadowrocket-ADBlock-Rules-Forever) |
| GitHub 描述 | 提供多款 Shadowrocket 规则，拥有强劲的广告过滤功能。每日 8 时重新构建规则。 |
| 许可 | 根目录有 `LICENSE`；shields 显示 **`license not identifiable by github`**，具体条款以文件原文为准 |
| 主语言 | shields `none`；内容为 `.conf` 规则 + PNG 图 + GitHub Actions 配置 |
| 统计（ungh） | **32,886 Star / 2,164 Fork / 141 关注**；shields：**33k Star / 2.2k Fork / 17 open Issue / 1 contributor** |
| 创建 / 更新 / 推送 | **2021-12-06T09:06:28Z / 2026-12-13T12:01:06Z / 2026-12-12T23:02:49Z** |
| 默认分支 / Release | **`release`**；**1 个 Release** `v1.0.0`（2022-10-23，prerelease，无附件） |
| 文件清单 | **33 项（ungh 下界）**：根目录 16、`figure/`（15）、`.github/`（2）；`.conf` 14、`.png` 14、`.yml` 2、`.url` 1、`.md` 1 |
| 文档与入口 | `readme.md` 9,624 字符；项目 GitHub Pages 规则选择指南与二维码、Shadowrocket 配置说明；未在本笔记复述具体订阅链接/安装步骤 |

## 功能与形态

**（一）把“分流”做成可选规则集。** README 表格把规则分三类目标：哪些网站被墙走代理（GFWList 黑名单）、哪些正常网站直连（Top500/中国）、哪些全部代理/全部直连；再叠加“去广告”层（GFWList + Greatfire + EasyList/China + Peter Lowe + 乘风 + iOS 网页/App/视频广告自定义规则），适配不同网络使用策略。

**（二）自动更新与生态联动。** `.github/`、`.yml` 与 `release` 分支名说明 GitHub Actions 每日构建发布 `.conf`；README 也介绍快捷指令定时更新、多个规则文件切换、代理组懒人配置和二维码导入（具体步骤不复制）。`figure/` 15 张图用于选择指南/二维码，`readme.md` 与 LICENSE 是主要文字文件。

**（三）维护历史与个人色彩。** README 开头称原作者 h2y 停止维护 `Shadowrocket-ADBlock-Rules` 后，本项目以个人理解接力更新，承诺每日 8:00 北京时间自动发布；README 还写了一大段关于“保护自己/信息屏障/独立判断”的政治性劝诫，并称“极端政治人士或已被洗脑立即离开”。这是作者夹带的主观言论，不代表技术事实，也不影响对规则文件/许可证的客观核验。

**（四）代理客户端边界。** 规则只能控制 Shadowrocket 的分流/拦截；不能生成节点、订阅或代理服务。项目 1 位贡献者、17 open Issue、2022 年一个“Goodbye”预发布标记与 README 持续更新并存，需区分历史 Release 和当前 release 分支的 `.conf`。

## 使用前需要注意

- **⚠️ 不是代理服务，别混淆合规责任**：规则本身不含节点也不提供联网能力；实际使用代理/绕过网络管理可能受当地法律与服务条款限制。README 中的政治言论不是事实陈述，按所在环境规则自行判断。
- **⚠️ 规则会误判/失效**：黑名单/白名单依赖 GFWList、EasyList、Top500 等第三方列表；网站改域名、CDN 变动、误封登录/支付/更新域名都可能导致打不开或泄露直连流量。用前备份原配置，先用只去广告/白名单小范围测试。
- **⚠️ 每日自动更新 = 远端规则供应链**：`.conf` 由仓库 Actions 生成，订阅后客户端每天/定时拉取；若上游列表被投毒、仓库/分支权限失守或导入来源被篡改，可能把敏感域名导向错误路径或触发大范围拦截。优先从官方 GitHub `release` 分支/Pages 获取，核对变更与 HTTPS。
- **⚠️ 许可证状态不明确**：根目录有 LICENSE 文件，但 shields 无法识别且 README 未在摘要给出许可；批量复制/再分发/商用前读原文并确认。Star 33k ≠ 可任意使用。
- **⚠️ 单维护者与活跃度**：1 位贡献者、17 open Issue，规则更新依赖个人；README 的个人政治表达可能影响社区讨论质量，但技术问题仍应看 `.conf` 与 Actions 日志。
- **⚠️ 未实测**：未导入任何配置、未安装 Shadowrocket、未验证广告拦截率/漏拦截/更新时延/不同地区表现。

## 什么时候会再看

- 在 iOS Shadowrocket 中需要现成、按日更新且区分黑/白名单、国内外、只去广告等模式的分流+广告规则时。
- 研究“上游规则列表 → Python 模板 → GitHub Actions → 每日发布 `.conf`”的规则供应链时。
- 评估第三方规则导致误封、泄露或上游失效的风险模型时。

## 相关笔记

- [返回 GitHub 项目收藏索引](README.md)
- [v2ray-rules-dat-enhanced：每日自动构建的双内核分流与去广告路由规则](v2ray-rules-dat-enhanced-每日自动构建的双内核分流与去广告路由规则.md)——那篇面向 v2rayN/v2rayNG 的 Xray/sing-box 双内核规则，本篇面向 Shadowrocket `.conf`；同属每日自动构建的代理分流/去广告规则，可对照格式、上游与更新风险。
- [Ghost Proxifier Pro：按进程拦截 Winsock 的 Windows 透明代理引擎](Ghost-Proxifier-Pro-按进程拦截Winsock的Windows透明代理引擎.md)——本篇是 iOS 规则分流数据，Ghost Proxifier Pro 是 Windows 进程级 Winsock Hook 代理（闭源未签名，仅记结构）；可对照「规则路由」与「进程注入重定向」两种代理路线及其信任边界。

## 参考来源

- [Johnshall/Shadowrocket-ADBlock-Rules-Forever（GitHub）](https://github.com/Johnshall/Shadowrocket-ADBlock-Rules-Forever)
- [项目 README（release 分支）](https://github.com/Johnshall/Shadowrocket-ADBlock-Rules-Forever/blob/release/readme.md)
- [项目规则选择指南页](https://johnshall.github.io/Shadowrocket-ADBlock-Rules-Forever)
- [ungh.cc 仓库元数据](https://ungh.cc/repos/Johnshall/Shadowrocket-ADBlock-Rules-Forever)

> 核验说明：以上基于 2026-12-29 的 README 前段、文件清单、Release 与 ungh / shields 快照；未导入配置或联网测试，广告拦截效果、误封率与许可条款均未验证。
