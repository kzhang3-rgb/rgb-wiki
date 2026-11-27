# FreeNodePanel：聚合免费节点的 Windows / 安卓一键订阅面板

> 记录这个把多个公开免费节点源聚合、测活去重后生成 v2rayN / Clash 订阅的本地小工具（`KJGX66F/FreeNodePanel`，自述"免费公益节点面板"）。三条先记住：**它属于"代理 / 节点"类工具——本篇只记元数据与结构、不写安装与使用步骤**；**它自带一份自撰的"非商业使用许可"（GitHub 无法识别）**；**默认分支 `main`、主语言 Go、项目极新（2026-11 才创建）**。

- 状态：草稿
- 最近核验：2026-11-27（阅读 `main` 分支 `README.md`、`LICENSE`、文件清单（46 项）与顶层文件、ungh.cc / shields.io 元数据、Release 列表；**未 clone、未安装、未运行、未订阅其链接、未连接任何节点、未验证任何节点可用性**）
- 适用范围：**仅作"免费节点面板"这类工具的元数据与结构样本**；本库只记元数据与结构、不写安装 / 使用步骤。使用任何节点的合规与安全后果由使用者自负（见"使用前需要注意"）。

## 核心结论

**项目自述（事实）**：描述为"免费公益节点面板：双击即用的 Windows 一键节点工具，聚合公开免费节点源，自动测活去重，生成 v2rayN / Clash 订阅"。README 进一步自述：它在**本地**聚合多个公开免费节点源（"免费公益节点池 + 10 个外部公共源 + 你添加的自定义源"），**自动测活、去重**，生成一份**同时兼容 v2rayN / v2rayNG 与 Clash 系（Clash Verge / FlClash / mihomo）**的订阅；服务默认只监听 `127.0.0.1`，页面是一个"自动打开的本地网页"（安卓版在 App 内打开）。

**四个最该记住的点：**

1. **它是"聚合器"，不生产节点。** README 明说节点数据全部来自下列**公开第三方项目**（bannedbook/fanqiang、ermaozi/get_subscribe、cbusifabcap/daily_free_vpn、LeilaoMi、ALIILAPRO、Au1rxx、hello-world-1989/cn-news、Misaka-blog/chromego_merge、freenode.biz、ripaojiedian、shaoyouvip 等），"本项目不生产、不存储、不控制任何节点"。
2. **它是本地小工具：单 EXE + 本地网页面板。** README 称 Windows 版为"单个 EXE（约 8 MB），双击不弹控制台窗口，浏览器自动打开面板"；安卓版把"同一套 Go 服务"跑在手机本机（`127.0.0.1`）。
3. **工作方式是对公开源做"拉取 → 测活 → 去重 → 生成订阅"的定时流水线。** README「工作原理」：启动时与每 3 小时拉取节点池与各源、TCP 系逐个握手测活后按延迟保留、跨源去重合并；订阅入口为 `http://127.0.0.1:8765/sub/<密钥>`，不带密钥一律 403；数据只落在 EXE 旁的 `data/`（节点缓存、`sub.json`、`custom_sources.json`、`server.log`）。
4. **许可与"非商业"捆在一起。** 根 `LICENSE` 是自撰的 **"FreeNodePanel 非商业使用许可证"**（中英双语，含"免费开源、仅供学习 / 研究与个人测试、严禁任何商业用途"），**GitHub 无法识别该许可**。

**我的判断（未经实测）**：这是"**代理 / 机场 / 节点**"赛道里的一个工具类实现，和 FreeSubsCheck 那类"纯 GitHub Actions 订阅仓库"不同——**它把"聚合 + 测活 + 生成订阅"做成一个本地桌面 / 手机应用**，并把"每次打开自动更新一遍"当作应对"免费节点寿命只有几小时到几天"的策略。**但它落在本库的敏感边界内**（代理 / 节点聚合与订阅分发），因此**本篇只记它的元数据、许可与结构，不记录任何获取、安装或使用节点的步骤**。另有两点按元数据即可看出：**项目极新（2026-11-03 创建、仅 1 位贡献者）**，且它**随包分发的二进制未购买代码签名、安卓需侧载 APK**。所有功能与描述**均照录 README 与元数据，我未 clone、未安装、未运行、未连接任何节点**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [KJGX66F/FreeNodePanel](https://github.com/KJGX66F/FreeNodePanel) |
| 描述 | 免费公益节点面板：双击即用的 Windows 一键节点工具，聚合公开免费节点源，自动测活去重，生成 v2rayN / Clash 订阅 |
| 官网 | **无独立官网**（README 未给；产物走 Releases） |
| 许可证 | **"FreeNodePanel 非商业使用许可证"**（根 `LICENSE`，1,969 字节，中英双语；**非 OSI 开源**，shields 报 "not identifiable by github"） |
| 主语言 | **Go 78.8%**（shields.io `languages/top`，2026-11-27） |
| 技术栈 | **Go**（单文件 HTTP 服务 + 系统托盘）· 仅依赖 `gopkg.in/yaml.v3` · 安卓版为**手工 build-tools 管线**（aapt2 / javac / d8 / apksigner，无 Gradle）· 纯 `build-tools` 打包（`android-app/`） |
| 关注度 | **481 Star / 65 Fork / 2 关注**（ungh.cc，2026-11-27）/ **约 483 Star / 约 65 Fork**（shields.io） |
| 开放 Issue / 贡献者 | **13 开放 Issue**、**1 贡献者**（shields.io，2026-11-27） |
| 维护状态 | **2026-11-03 创建**；`pushedAt` 2026-11-26、`updatedAt` 2026-11-26（ungh）；**活跃（极新）** |
| 默认分支 | **`main`** |
| 发行版 | **8 Release**（ungh 上限约 30，按下界看待）；最新 **`v1.5.2`**（2026-11-26），前序 `v1.5.1` 2026-11-24、`v1.5.0` 2026-11-05、`v1.4.0` 2026-11-04、`v1.3.0` 2026-11-03 … |
| 体积 | **46 文件**（ungh 文件清单，属下界） |
| 仓库根目录要点 | `README.md`、`LICENSE`、`main.go`、`server.go`、`sources.go`、`custom.go`、`clash.go`、`dns.go`、`diag.go`、`update.go`、`util.go`、`ext.go`、`hidden_windows.go` / `hidden_other.go`、`tray_windows.go` / `tray_other.go`、`go.mod` / `go.sum`、`android-app/`、`使用说明.txt`、`停止后台.bat`、`build.bat` / `build.sh` / `build-linux.sh`、`docs/panel.png` |

## 数据来源与工作原理（仅结构）

**数据来源（README「数据来源与致谢」，全部为公开第三方项目）**：节点池本体 `bannedbook/fanqiang`；外部源 `ermaozi/get_subscribe`、`cbusifabcap/daily_free_vpn`、`LeilaoMi/AutoMergePublicNodes-Optimized`、`ALIILAPRO/v2rayNG-Config`、`Au1rxx/free-vpn-subscriptions`、`hello-world-1989/cn-news`、`Misaka-blog/chromego_merge`、`freenode.biz`、`ripaojiedian/freenode`、`shaoyouvip/free` 等；界面灵感来自 `AndyWork952/chromego-panel`（README 称无代码隶属关系）。

**处理管线（README「工作原理」，只记结构、不展开步骤）**：拉取节点池与各源 → 解析 → TCP 系逐个握手测活、按延迟保留（Hysteria 系走 UDP 按上限收录）→ 跨源去重合并 → 按客户端 User-Agent 分流输出两种格式（v2rayN 的 base64 链接列表 / Clash 的 YAML）→ 以 `127.0.0.1:8765/sub/<密钥>` 提供订阅入口（缺密钥 403）。运行数据落在 EXE 旁 `data/`。

> 说明：以上仅为"它如何组织数据与产出"的**结构留档**；**本篇不记录任何获取节点、导入订阅或配置客户端的具体操作步骤**。

## 使用前需要注意

- **⚠️ 敏感类别：代理 / 节点聚合工具。** 它聚合、分发第三方免费代理节点与订阅，落在本库"代理 / 机场 / 分流"敏感边界内；**按规则本篇只记元数据与结构、不写安装 / 使用步骤**，也不对其节点做任何可用性或安全性背书。
- **⚠️ 节点来自第三方公开源，寿命短、来路不明。** README 自陈"免费节点寿命普遍只有几小时到几天"，且节点运营者理论上可见未加密流量；README 自身亦提示"不要用公共节点登录重要账号""不要传输敏感文件"等。**使用任何节点的合规与安全后果由使用者自负。**
- **⚠️ 授权是自撰的"非商业使用许可"（非 OSI 开源）。** README / LICENSE 明确"免费开源、仅供学习、研究与个人测试，严禁任何商业用途"（含收费分发、捆绑预装、收费代部署等）；**它不属于 MIT / Apache 等标准开源许可**，再分发须保留许可全文与非商业限制。
- **⚠️ 面板本身无登录保护。** README 的"安全提醒"写明：面板里的删除源、重置密钥、退出后台等操作**没有登录保护**，只有订阅地址本身带密钥；默认只监听 `127.0.0.1`，若改用 `FNP_LISTEN=0.0.0.0` 对外监听的形态有暴露风险（README 建议只放可信内网、别直接暴露公网）。
- **⚠️ 二进制未购买代码签名、安卓需侧载。** 未签名单文件程序首次运行会触发 SmartScreen；安卓版为 APK 侧载（README 提到正式版与原型版签名不同、跨签名需先卸载重装）。
- **⚠️ 项目极新、单人维护。** 2026-11-03 创建、仅 1 位贡献者、46 个文件，却在很短时间内攒到数百 Star 与 8 个 Release——**维护确定性与长期可持续性未知**。
- **⚠️ 本笔记只读 `README.md` / `LICENSE` / 文件清单 / 元数据与 Release**；Star / Fork / Issue / 贡献者等数字为 2026-11-27 快照，会随时间变化。

## 什么时候会再看

- 想了解"**免费节点面板 / 订阅聚合器**"这类工具的**结构与数据来源**（而非如何使用）时；
- 想对照"**本地应用聚合公开源并生成订阅**"与"**纯 CI 订阅仓库**"两种免费节点分发形态时；
- 想参考一份**自撰的非商业许可（GitHub 无法识别）+ 未签名分发**的成品写法时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [FreeSubsCheck](FreeSubsCheck-自动爬取并校验的免费节点订阅仓库.md)：那是"**靠 GitHub Actions 定时爬取 + 校验 + 提交订阅文件**"的仓库（本体几乎无代码，产物即仓库）；本篇是"**本地应用聚合公开源并生成订阅**"的工具——两者都在"把第三方公开免费节点整理成订阅"，可对照"CI 流水线产物"与"本地应用"两种实现（两篇都只记机制与结构、不做节点背书）。
- [bowel](bowel-macOS上原生Go渲染的mihomo客户端.md)：那是**订阅的消费端**（macOS 上的 mihomo 客户端）；本篇是**订阅的生产 / 聚合端**——一个负责"用"，一个负责"供"，可对照节点订阅链条的两端（本篇只记元数据与结构）。

## 参考来源

- 项目仓库与 README：https://github.com/KJGX66F/FreeNodePanel ；README 原始文件：https://raw.githubusercontent.com/KJGX66F/FreeNodePanel/main/README.md
- 许可证（FreeNodePanel 非商业使用许可证）：https://raw.githubusercontent.com/KJGX66F/FreeNodePanel/main/LICENSE
- 元数据 / Release / 文件清单（ungh.cc 镜像）：https://ungh.cc/repos/KJGX66F/FreeNodePanel 、https://ungh.cc/repos/KJGX66F/FreeNodePanel/releases 、https://ungh.cc/repos/KJGX66F/FreeNodePanel/files/main
- 徽章（许可 / Star / Fork / Issue / 贡献者 / 主语言 / 创建时间）：https://img.shields.io/github/license/KJGX66F/FreeNodePanel.json 等

以上信息核验于 2026-11-27。未 clone / 未安装 / 未运行。
