# v2ray-rules-dat-enhanced：每日自动构建的双内核分流与去广告路由规则

> 面向 v2rayN/v2rayNG 的增强分流数据集：同时产出 Xray `.dat` 与 sing-box `.srs`，覆盖境内直连、境外/Google/AI 代理、广告拦截、游戏下载直连等，按预设路由组合使用，每天自动构建并周度健康检查。MIT、95★、46 文件；它是规则数据，不是代理软件或节点，自动更新会改变本机所有流量走向，本笔记只记元数据与结构、不写导入/配置步骤。

- 状态：草稿
- 最近核验：2026-12-29（读 `main` 分支 `README.md` 前段（15,831 字符）、ungh 文件清单（46 项）、Release 与元数据；**未下载规则资产、未导入 v2rayN/v2rayNG、未修改任何代理或 DNS 设置、未验证规则准确性**）
- 分类：敏感类别（代理/分流规则与网络配置）；仅记录元数据、结构与风险
- 适用范围：电脑版 v2rayN（Xray 的 `.dat`、sing-box/TUN 的 `.srs`）与安卓 v2rayNG；不包含节点/订阅/代理核心

## 核心结论

- **它是什么**：`johnnyliat/v2ray-rules-dat-enhanced` 是 v2rayN/v2rayNG 使用的“国内外分流增强规则”自动化仓库：按类别从上游规则源构建 Xray Geo 数据文件（`.dat`）、sing-box rule-set（`.srs`）与 v2rayN 路由模板，Release 提供成品下载，README 提供三套路由预设与 DNS 说明。
- **覆盖规则（README 自述）**：国内直连、境外/AI/Google 代理、广告拦截、游戏下载直连、国外游戏代理、国内 QUIC 直连；同时支持 Xray DAT 与 sing-box SRS 双内核数据；三套路由预设：`Pro-v12-智能分流`（推荐）、“仅代理被墙”、以及另一套按需预设；默认 DNS 策略用 `IPOnDemand`（仅代理被墙时改 `AsIs`），第二行 sing-box 域名解析策略留空。
- **工程与自动化**：ungh **95 Star / 11 Fork / 0 关注**；shields **95 Star / 11 Fork / 0 open Issue / 2 contributors / `license not identifiable by github` / 顶层语言 100.0%（脚本语言）/ last_commit=yesterday / created=december**；创建 **2026-12-09**，2026-12-28 推送、2026-12-29 更新；**46 项文件**（`.json` 15、`.py` 8、`.png` 6、`.md` 5、`.txt` 4、`.yml` 3、`.log` 3、无扩展名 2），`docs/` 18、`v2rayN/` 9、根 8、`scripts/` 7、`.github/` 3、`tests/` 1；**10 个 Release（ungh 截断）**，最新 `202612281234`（2026-12-28 12:37），`202612281227`、`202612281222` 同日多版；每个 Release 多个资产：约 16.86 MB、12.66 MB、8.35 MB 数据包及 76 B/78 B/1,733 B 小文件。根有 `LICENSE`，README 徽章写 MIT（shields 未能识别）。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [johnnyliat/v2ray-rules-dat-enhanced](https://github.com/johnnyliat/v2ray-rules-dat-enhanced) |
| GitHub 描述 | v2rayN / 安卓 v2rayNG 国内外分流增强规则：国内直连，境外、Google 与 AI 代理，广告拦截，游戏下载直连、国外游戏代理，国内 QUIC 直连。Xray DAT 与 sing-box SRS 双内核数据，三套路由预设，每日自动更新。 |
| 许可 | 根 `LICENSE`，README 徽章标 **MIT（原创代码）**；shields 报 `not identifiable by github`；上游规则源/GeoIP/GeoSite 的各自许可可能不同，分发规则数据前需读 LICENSE/来源清单 |
| 主语言 | shields 顶层语言 100.0%（生成脚本/Python 等）；含 JSON 规则模板与 `.dat`/`.srs` 成品资产 |
| 统计（ungh） | **95 Star / 11 Fork / 0 关注**；shields：**95 Star / 11 Fork / 0 open Issue / 2 contributors** |
| 创建 / 更新 / 推送 | **2026-12-09T10:27:04Z / 2026-12-29T04:08:05Z / 2026-12-28T18:39:55Z** |
| 默认分支 / Release | `main`；**10 个 Release（ungh 截断）**，最新 `202612281234`（2026-12-28），同日 `202612281227`、`202612281222` 等多次构建 |
| 文件清单 | **46 项（ungh 下界）**：`docs/`（18）、`v2rayN/`（9）、根 8、`scripts/`（7）、`.github/`（3）、`tests/`（1）；`.json` 15、`.py` 8、`.png` 6、`.md` 5、`.txt` 4、`.yml` 3、`.log` 3 |
| 文档/工作流 | `README.md` 15,831 字符；`LICENSE`；`.github/workflows/build.yml`、`health.yml`（每日构建 + 每周健康检查）；`v2rayN/template.json`（路由模板）；`docs/` 说明与 DNS 自检；Release 成品 `.dat`/`.srs` |

## 功能与形态

**（一）生成产物。** 仓库脚本按分类汇总上游域名/IP/进程等规则，生成 Xray 的 `geosite`/`geoip` 等 `.dat`、sing-box 的 `rule-set-{0}/{1}.srs`、以及 v2rayN 的 `template.json` 路由规则集；`v2rayN/` 9 项与根 `.json` 15 项承载模板/配置快照，`scripts/` 7 个 Python 脚本负责抓取、转换、校验或发布，`tests/` 1 项与 `health.yml` 做健康检查。

**（二）自动构建与发布。** GitHub Actions `build.yml` 每日构建并生成日期标签 Release（标签为 `YYYYMMDDHHMM`，同一天可多次发布），`health.yml` 每周检查上游/产物；README 称“规则每日自动检查更新”，用户也可 Fork 按自己习惯定制并让 Actions 产出自己的规则。

**（三）三套预设与 DNS。** README 介绍 `Pro-v12-智能分流`、`Pro-v12-仅代理被墙` 与第三套预设（主文档中给“三套路由预设”）；规则匹配顺序约 21 条；DNS 部分说明 `IPOnDemand`/`AsIs` 选择、sing-box DNS 策略留空、DNS 自检方法与常见问题；这些是 v2rayN/v2rayNG 客户端配置，不在本笔记复述操作步骤。

**（四）面向普通用户的“填地址即用”分发。** README 强调“填好三个地址就能用”，给出 Geo 文件、sing-box rule-set、路由规则集三类来源 URL 以及客户端菜单步骤；这是使用指南，本笔记按敏感规则不转载。

## 使用前需要注意

- **⚠️ 这是敏感的网络分流/代理配置数据**：会把不同域名/IP 的流量送往“直连/代理/拦截”，影响系统所有应用（DNS、QUIC、游戏、AI、Google、广告域名）；配置错误可导致隐私流量直连、国内站点走代理变慢、支付/银行/内网被代理、QUIC 异常、无法上网等；仅应在授权且合规的网络环境使用，并遵守当地法律与网络服务条款；本笔记不提供导入/配置步骤。
- **⚠️ 自动更新与供应链信任**：规则每日甚至同日多次重新发布，Release 资产约 8–17 MB 二进制 `.dat`/`.srs`，客户端自动拉取等于持续信任仓库 Actions 与上游规则源；上游误判、被污染或账号被盗可让域名被错误代理/直连/拦截；建议固定可信 release、比对哈希、审阅 diff，并对广告拦截导致的误杀准备回滚。
- **⚠️ 规则仓库不提供节点与匿名性**：它不是 VPN/代理软件，不含节点/订阅；代理的隐私、安全、日志与合法性取决于另配的 v2ray/Xray/sing-box 节点与客户端；分流规则不能防止节点看到流量，也不能保证 DNS 泄露防护。
- **⚠️ 许可边界**：README 徽章写“原创代码 MIT”，但 shields 不识别，根 `LICENSE` 需读；GeoIP/GeoSite/广告列表等上游数据可能有各自许可/署名要求，MIT 不一定覆盖全部生成数据；再分发/商用需核对。
- **⚠️ 极新、维护者少、质量声明未经独立验证**：2026-12-09 创建，2 贡献者、95★、0 open Issue（更可能是新项目）；10 个 Release 为自动化构建，README 的“健康检查/规则准确/三套预设更好”等均未独立验证；上游规则源变化可能随时造成误分流。
- **⚠️ 未实测**：未下载 Release、未导入客户端、未改 DNS/路由、未验证任何平台或规则命中；所有内容基于 README 前段、文件清单与元数据。

## 什么时候会再看

- 研究“上游规则 → 多内核数据格式生成 → Actions 每日构建/健康检查 → 客户端订阅”的规则分发流水线时（只看架构）。
- 评估代理规则的数据来源、每日自动更新、DNS/QUIC/游戏/AI 分流与供应链风险时。
- 需要与 Shadowrocket 分流规则对照（不同客户端/格式，见 Shadowrocket-ADBlock-Rules-Forever 笔记）时。

## 相关笔记

- [返回 GitHub 项目收藏索引](README.md)
- [Shadowrocket-ADBlock-Rules-Forever：每日自动构建的 iOS Shadowrocket 分流与去广告规则](Shadowrocket-ADBlock-Rules-Forever-每日自动构建的iOS-Shadowrocket分流失广告规则.md)

## 参考来源

- [johnnyliat/v2ray-rules-dat-enhanced（GitHub）](https://github.com/johnnyliat/v2ray-rules-dat-enhanced)
- [项目 README](https://github.com/johnnyliat/v2ray-rules-dat-enhanced/blob/main/README.md)
- [ungh.cc 仓库元数据](https://ungh.cc/repos/johnnyliat/v2ray-rules-dat-enhanced)

> 核验说明：以上基于 2026-12-29 的 README 前段、文件清单、Release 与 ungh / shields 快照；未导入客户端或改动任何网络设置，规则效果与安全性未验证；本笔记不提供代理配置步骤。
