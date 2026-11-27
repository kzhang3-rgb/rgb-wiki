# brochure：用 Ratatui 写的终端 RSS 阅读器

> 这篇笔记记录 **Sylviromi/brochure**——一个用 **Rust + Ratatui** 写的终端（TUI）RSS/Atom 阅读器。最该先记住三件事：其一，它把**订阅、文章、分类、已读/星标、主题**全存成本机平台数据目录下的 JSON 文件（`feeds.json` / `articles.json` / `categories.json` / `user_data.json`），**无账号依赖，但数据要自己备份或同步**；其二，**功能面偏宽**——24 个内置主题（17 深 + 7 浅）与自定义 TOML 主题、Zen 无干扰模式、内联图片（PNG/JPEG/SVG）、可折叠分类、OPML 与 saved-articles 导入导出，以及 **FreshRSS 同步**；其三，**MIT** 许可、默认分支 `master`，但**主语言名未直接核实**（shields 仅报 99.0%，README 徽章写 **Rust 1.95+**），且 **Release 未核实**（ungh 抓取失败）。以下均为文档与元数据口径：**未 clone、未安装、未运行 `brochure`、未验证任何功能**。

- 状态：草稿
- 最近核验：2026-11-27（阅读 `master` 分支 `README.md`（7,844 B）、`LICENSE`（MIT，1,066 B）、文件清单（110 项）与 ungh.cc / shields.io 元数据；**未 clone、未安装、未运行 `brochure`、未验证任何功能**）
- 适用范围：在终端里重度读 RSS/Atom、想要键盘驱动、无账号、无广告的本地阅读器的人；能接受 `cargo install` 编译（需 Rust 1.95+）或安装预编译二进制。

## 核心结论

**项目自述（事实）**（来自 `README.md`，2026-11-27）：

- **定位**：`A terminal RSS reader built with Ratatui.`——键盘驱动、面向无干扰阅读的终端 RSS 阅读器。
- **格式**：开箱同时支持 **RSS 与 Atom**。
- **数据与配置**：全部数据存**平台数据目录**，文件为 `feeds.json`、`articles.json`、`categories.json`、`user_data.json`；OPML 与 saved-article 导出**默认落到 Downloads**。
- **功能概览**：24 个内置主题（17 深 + 7 浅）+ 自定义 TOML 主题、Zen 无干扰模式、内联图片（PNG/JPEG/SVG）、可折叠分类、保存文章、OPML 导入导出、saved-articles JSON 导入导出（FreshRSS/Inoreader 星标格式）、**FreshRSS 同步**、鼠标支持、链接提示、按键弹窗、Readability 抓全文、抓取策略（启动/每小时/每天/从不）、feed 编辑器、剪贴板复制、更新日志查看器（详见下文「功能与形态」）。
- **安装**（README 三选一）：`cargo binstall brochure`（预编译二进制，Linux / macOS / Windows）、`cargo install brochure --locked`（从源码编译）、`pkgin install brochure`（经 pkgsrc，NetBSD 等）；启动命令为 `brochure`。源构建**要求 Rust 1.95 或更高**。README 另称每个 [GitHub release](https://github.com/Sylviromi/brochure/releases/latest) 都附有预编译二进制（**该 Release 未能核实**）。
- **贡献者 CI 检查**（README）：`cargo fmt && cargo clippy --all-features -- -D warnings && cargo test --all-features`。

**我的判断（未经实测）**：相对同类终端 RSS 阅读器，它的功能覆盖偏全（**FreshRSS 双向同步 + Readability 补全文 + OPML 双向 + saved-articles 兼容星标格式 + 内联图片 + 主题系统**），且坚持「**本地 JSON 文件优先、不强制账号**」这一取向；打开 FreshRSS 同步后，可当作自托管阅读器的客户端使用，形成「本地改、服务器同步」的组合。**风险观察**：关注度低（19 Star、2 贡献者），属年轻项目（2026-04 创建、2026-10 最近推送），长期维护依赖少数人；**Release 未核实**，二进制渠道需自行确认。以上均为**未经实测**的文档推断，**未评价性能、稳定性与主题实际观感**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [Sylviromi/brochure](https://github.com/Sylviromi/brochure) |
| 描述 | `A terminal RSS reader built with Ratatui.` |
| 许可证 | **MIT**（`LICENSE` 1,066 B，Copyright (c) 2026 Sylviromi） |
| 主语言 | **语言名未直接核实**；shields `languages/top` 报 **99.0%**，据 README 徽章推断为 **Rust**（要求 **Rust 1.95+**） |
| 技术栈 | **Rust + Ratatui**（README："Built with Ratatui"），终端 TUI 界面 |
| 关注度 | **19 Star / 2 Fork / 1 关注**（ungh.cc，2026-11-27）；shields 报 **19 Star / 1 Fork**（**两源 Fork 数不一致，引用时注明来源**） |
| 开放 Issue / 贡献者 | **0 开放 Issue、2 贡献者**（shields.io，2026-11-27） |
| 维护状态 | **2026-04-17 创建**、**2026-10-29 pushed**（ungh.cc）；活跃度未评估 |
| 默认分支 | master |
| 发行版 | **未核实**（ungh `releases` 首抓与补抓均失败 `RELEASES_FAIL`；README 称每个 GitHub release 附预编译二进制） |
| 体积 | **110 文件**（ungh `files/master`，属下界） |

## 功能与形态

以下均按 **README 自述**口径转述，未实测：

- **主题（自述）**：内置 **24 个主题（17 深 + 7 浅）**，从 **Settings → Theme** 打开，列表里可**实时预览**；也可克隆任一内置或已有自定义主题再改色。可含 Catppuccin、Rose Pine、Dracula、Tokyo Night、Nord、Gruvbox、Everforest、Solarized、Monokai 等。自定义主题可**任意数量**，**内联存于 `user_data.json`**，导入导出走 `.toml` 文件。
- **自定义主题格式（自述）**：**16 个颜色键全部必填**。README 给出的 TOML 形如：

```toml
name = "My Theme"

[colors]
accent    = "#cba6f7"   # 聚焦边框、选中项、激活高亮
link      = "#89b4fa"   # 链接与行内高亮
success   = "#a6e3a1"   # 已读文章、正向指示
header    = "#fab387"   # 分区标题、弹窗标题
bg        = "#1e1e2e"   # 主面板背景
bg_dark   = "#181825"   # 标签栏、侧栏外壳
text      = "#cdd6f4"   # 文章标题与正文
muted     = "#a6adc8"   # 时间戳、次要信息
border    = "#313244"   # 面板分隔线、未聚焦面板边框
warning   = "#f9e2af"   # 未读数徽标、星标图标
code      = "#94e2d5"   # 代码块前景色
sky       = "#89dceb"   # 文章元信息、日期
pink      = "#f5c2e7"   # 分类强调色（侧栏配色轮换）
error     = "#f38ba8"   # 错误信息、删除确认
selection = "#313244"   # 列表项选中背景
code_bg   = "#181825"   # 行内代码 / 代码块背景
```

- **阅读（自述）**：**Zen 模式**—隐藏所有界面部件、全屏无干扰阅读，正文宽度可配；**内联图片**—PNG、JPEG、SVG 直接在正文中渲染；**Readability 抓全文**—feed 只给摘要时补全正文。
- **组织（自述）**：**分类**—把 feed 收进可折叠分组，折叠/展开状态**跨重启记忆**；**保存文章**—把文章存进自建分类；**feed 编辑器**（`e`）—在 TUI 内**重命名、移动、删除** feed 与分类，不离开界面。
- **导入导出（自述）**：**OPML 导入/导出**（带进或带走既有订阅）；**saved-articles 导入/导出**（FreshRSS、Inoreader 等用的**星标条目 JSON** 格式）。
- **同步（自述）**：**FreshRSS 同步**—同步订阅、文章与已读/星标状态（归在一个 FreshRSS 分类下）。
- **交互（自述）**：**鼠标支持**—点击标签/feed/分类/文章/设置/链接，滚轮滚动，拖拽复制文本，编辑器内拖放（横向拖分类可改嵌套，拖出面板取消）；**链接提示**—按 `f` 给正文里每个链接与图片打标签，输入标签可打开（`F` 复制）；**按键弹窗**—任意界面按 `?` 查看该屏按键；**剪贴板复制**—一键复制文章或 feed 的 URL；**更新日志查看器**—在应用内浏览 release notes。
- **抓取（自述）**：**抓取策略**可选**启动时 / 每小时 / 每天 / 从不**刷新。
- **数据落盘（自述）**：全部数据存**平台数据目录**，无需手工管理配置文件——

  | 平台 | 路径 |
  | --- | --- |
  | Linux | `~/.local/share/brochure/` |
  | macOS | `~/Library/Application Support/brochure/` |
  | Windows | `%APPDATA%\brochure\` |

  文件为 `feeds.json`、`articles.json`、`categories.json`、`user_data.json`。
- **形态（自述）**：面向终端的 TUI 应用；README 以 `Tab` / `Shift+Tab` 在 **Feeds · Saved · Settings · Changelog** 四个界面间切换。

## 使用前需要注意

- **⚠️ 订阅与阅读数据是本机文件，需自行备份/同步**：`feeds.json` / `articles.json` / `categories.json` / `user_data.json` 存在**平台数据目录**（Linux `~/.local/share/brochure/`、macOS `~/Library/Application Support/brochure/`、Windows `%APPDATA%\brochure\`）。跨机器迁移或重装系统前应自行备份；README 未提供云端备份机制（**未经实测**）。
- **⚠️ Release 与安装渠道未核实**：ungh.cc 的 `releases` **首抓与补抓均失败（`RELEASES_FAIL`）**，因此**无法确认是否存在可用 Release 及其版本号**；README 声称预编译二进制随 Release 发布、可用 `cargo binstall brochure` 安装，但三种安装方式**均未实测**，二进制来源与完整性需自行确认。
- **⚠️ 源码编译有版本门槛**：从源码编译**要求 Rust 1.95+**，README 称需「几分钟」；版本不符或离线环境会失败（**未经实测**）。
- **⚠️ FreshRSS 同步需自备服务器与凭据**：该功能需你自己有 **FreshRSS 服务器与访问凭据**；README 正文未展开凭据/配置细节，接入前需自行准备（**未经实测**）。
- **⚠️ 自定义主题 16 个颜色键全部必填**：少填可能不生效，需按文档逐项填写（**未经实测**）。
- **⚠️ 关注度与主语言存在「两源不一致 / 未核实」**：Fork 数两源不同（ungh `2` / shields `1`）；主语言名未直接核实（shields 仅报 99.0%，据徽章推断为 Rust）。引用这些数字时须注明来源与核验日期。

## 什么时候会再看

- 想在终端里有一个「**数据在本地、可离线、键盘驱动**」的 RSS/Atom 阅读器时。
- 需要把现有 **OPML 订阅或 FreshRSS 星标**迁进一个本地阅读器时。
- 想参考「**TUI 里做主题系统 + 内联图片 + Zen 模式**」的实现做法（需读源码）时。
- 想评估一个「**本地文件优先、可选打开 FreshRSS 同步**」的阅读器形态时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同为"把订阅源收成可读产物"但落点不同**：[Horizon：把自己关注的源收成一份每日新闻简报](Horizon-把自己关注的源收成一份每日新闻简报.md)——那是**多源流水线**（RSS / HN / Reddit / Telegram / X… 经 profile 规则筛成每日双语简报并分发）；本篇是**终端里的本地 RSS/Atom 阅读器**（数据存本机 JSON、可选 FreshRSS 同步）。可对照"**加工成简报**"与"**订阅 + 取阅**"两种形态。
- **同为"RSS 阅读器"但形态不同**：[papr：原生 RSS 阅读器与给 Agent 用的 CLI](papr-原生RSS阅读器与给Agent用的CLI.md)——那是**原生桌面 RSS 阅读器并带给 Agent 用的 CLI**；本篇是**Ratatui 写的终端 TUI**（键盘驱动 + 主题系统 + 内联图片）。可对照"**原生 GUI**"与"**终端 TUI**"两条路线。

## 参考来源

- GitHub 仓库：<https://github.com/Sylviromi/brochure>
- 原文：`README.md`（7,844 B）、`LICENSE`（1,066 B，MIT）
- 元数据来源：ungh.cc（`repos` / `releases` / `files`）与 shields.io 徽章（`stars` / `forks` / `issues` / `contributors` / `license` / `languages/top` / `last-commit` / `created-at`），均于 2026-11-27 核验

以上信息核验于 2026-11-27。
