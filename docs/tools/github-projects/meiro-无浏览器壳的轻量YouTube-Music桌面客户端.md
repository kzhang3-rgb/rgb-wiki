# Meiro：不走浏览器壳的轻量 YouTube Music 原生桌面客户端

> 面向“浏览器版 YouTube Music 太重”的痛点，用 Go 写的原生客户端，README 称通常占用约 100 MB 内存，支持广告过滤、Last.fm 记录、同步歌词与随封面的配色。最需要注意的是：**它是非官方 Beta，依赖 YouTube 私有 Web 接口**，上游一改就可能失灵。

- 状态：草稿
- 最近核验：2026-12-29（读 `master` 分支 `README.md`、ungh 文件清单（471 项）、Release 与元数据；**未下载、未安装、未登录账号**）
- 适用范围：桌面端（README 提供 macOS/Linux/Windows 风格多平台资产，未逐一下载验证）；需要 YouTube Music 账号/网络访问

## 核心结论

- **它是什么**：`elianiva/meiro` 是独立开发的 YouTube Music 桌面客户端，用原生界面而非内嵌浏览器页面；README 称常规内存占用约 100 MB，播放不加载 YouTube Music 网页，因此不显示网页内广告。
- **功能面**：首页/探索推荐与榜单、搜索（歌/专辑/艺人/歌单）、播客连续收听、歌曲菜单（下一首、加歌单、电台、艺人页、复制链接）；播放队列、随机/循环、音量；逐行/逐词歌词来自 Better Lyrics 等第三方歌词源；Last.fm scrobbling；多套与当前歌曲封面匹配的配色与极简模式。
- **重要免责声明**：项目自述“Beta and unofficial”，与 YouTube/Google 无关联或背书，使用 YouTube 私有 Web 接口；上游变更会让浏览、搜索、播放、登录随时失效。这是非官方客户端固有的脆弱性，也涉及平台 ToS。
- **热度与维护**：ungh **385 Star / 40 Fork / 0 关注**；shields **395 / 45 Fork / 5 open Issue / 22 contributors / GPL-3.0**；创建 2026-10-08，最后推送 2026-12-20；Release 达 30+（ungh 上限），最新 `desktop-v0.9.8` 与 `desktop-minimal-v0.9.8` 于 2026-12-25 发布，更新频繁。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [elianiva/meiro](https://github.com/elianiva/meiro) |
| GitHub 描述 | Lightweight Youtube Music client in MyGo!!!!! |
| 许可 | **GPL-3.0** |
| 主语言 | Go（`.go` 265 个文件；shields 顶层语言 92.0%），另有 Astro 站点与前端资源 |
| 统计（ungh） | **385 Star / 40 Fork / 0 关注**；shields：**395 Star / 45 Fork / 5 open Issue / 22 contributors** |
| 创建 / 更新 / 推送 | **2026-10-08T07:16:39Z / 2026-12-20T19:51:18Z / 2026-12-20T14:32:56Z** |
| 默认分支 / Release | `master`；**至少 30 个 Release（ungh 截断）**，最新桌面版 `desktop-v0.9.8`（2026-12-25） |
| 文件清单 | **471 项（ungh 下界）**：`internal/`（120）、根目录 119、`website/`（55）、`youtube/`（37）、`docs/`（35）、`.agents/`（34）、`m3/`（17）、`systemmedia/`（12）、`player/`（11） |

## 功能与形态

**（一）原生播放器。** README 将其与网页壳区分：不加载 YouTube Music 网页，直接处理播放流；因此可以避开页面广告、保持较低内存，并统一桌面媒体控制与系统媒体会话（仓库含 `systemmedia/`、`player/`、`m3/` 等模块）。

**（二）音乐发现与资料库。** 提供推荐、新发行、榜单、搜索过滤、历史搜索、播客与续播；登录后可访问账号资料库（歌单、喜欢等）并写回 Last.fm 听歌记录；具体账号登录方式与凭据存放位置未核查。

**（三）歌词与主题。** 朗读行与逐词高亮同步；歌词从 Better Lyrics 等外部来源获取，准确性取决于来源；主题色随歌曲封面变化，另有无边框极简排版，适合桌面常驻播放。

**（四）安装形态。** Release 提供桌面版与 `desktop-minimal` 两套多平台包（ungh 抓不到资产名，但可见 Linux/macOS/Windows 等多尺寸文件）；仓库有 Go 模块、Bazel、Astro 官网与安装说明。本笔记不复制安装命令。

## 使用前需要注意

- **⚠️ 非官方客户端与 ToS**：使用私有接口、绕开页面广告可能与 YouTube 服务条款冲突；登录账号有被限制或失效的风险，建议只用小号测试，并遵守当地法律与平台规则。
- **⚠️ 随时可能坏**：README 明确提示 YouTube 可随时改动私有接口，导致搜索/播放/登录失效；更新仓库也未必能立即跟上，不适合作为唯一音乐来源。
- **⚠️ 第三方歌词与 Last.fm 数据**：歌词和 scrobbling 会把正在播放的曲目信息发给第三方服务；隐私边界与歌词版权由各来源决定。
- **⚠️ GPL 与资产**：代码为 GPL-3.0，再分发需履行相应义务；Release 二进制与第三方素材的许可需分别核对。
- **⚠️ 未实测**：未下载二进制、未登录、未播放、未验证“约 100 MB 内存”和所有平台包可用性。

## 什么时候会再看

- 想要一个不走 Electron/浏览器壳、低内存的 YouTube Music 桌面客户端时。
- 对比“原生客户端直连流媒体接口”与网页壳的架构、内存与维护成本时。
- 需要在本地音乐客户端中参考歌词同步、系统媒体会话与按封面生成配色的实现时。

## 相关笔记

- [返回 GitHub 项目收藏索引](README.md)

## 参考来源

- [elianiva/meiro（GitHub）](https://github.com/elianiva/meiro)
- [项目 README](https://github.com/elianiva/meiro/blob/master/README.md)
- [ungh.cc 仓库元数据](https://ungh.cc/repos/elianiva/meiro)

> 核验说明：以上基于 2026-12-29 的 README、Release 与 ungh / shields 快照；未安装或登录，功能、内存与稳定性均未验证。
