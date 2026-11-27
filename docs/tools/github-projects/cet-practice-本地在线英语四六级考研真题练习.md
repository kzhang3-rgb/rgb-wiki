# cet-practice：本地在线的英语四六级 / 考研真题练习

> 一个**本地运行、无需安装 Python / Node.js** 的**英语真题练习工具**：把**四六级（四级 46 套 / 六级 76 套，六级覆盖到 2026 年 6 月）与考研英语（英一 / 英二 / 早年统考，46 套）**打包成 **Windows / macOS 桌面应用**，支持进度 / 错题 / 收藏 / 笔记 / 划词统计与阅读中英切换。使用前注意三点：**仓库没有标准许可证**（默认保留版权、不可随意再分发）、**内容是历年真题副本**（版权归各考试机构 / 出版社，需自行判断）、本笔记**未 clone、未安装、未运行**（规模与功能均照录 README）。

- 状态：草稿
- 最近核验：2026-11-27（阅读 `main` 分支 `README.md` 与文件清单（191 项）、ungh.cc / shields.io 元数据；**未 clone、未安装、未运行**）
- 适用范围：需要**离线做历年四六级 / 考研英语真题**的备考者；成品是**预打包的桌面发行版（Windows / macOS）**，无需 Python / Node.js；也可从源码构建（后端 Python + 前端 React）

## 核心结论

**项目自述（事实）**：仓库描述为 `英语研习室：本地在线历年真题练习（四六级、考研）`，README 自述是「Windows / macOS 本地英语练习工具，支持四六级与考研英语」。题库规模（README 原文）：**六级覆盖到最新 2026 年 6 月，共 76 套**；**四级从 2020 年覆盖到 2026 年 6 月，共 46 套**；**考研划分为英一 / 英二 / 早年统考，共 46 套**。使用方式（README）：在 **Releases** 里选择系统与版本即可，**无需安装 Python 或 Node.js**；发行版按平台分 `Windows-x64`、`macOS-arm64`（Apple 芯片）、`macOS-x86_64`（Intel，macOS 14 及以上），按音频分 `WithAudio`（附带四六级听力音频）与 `NoAudio`（不含音频，保留听力题目、原文和解析）。功能上支持**记录进度、错题、收藏、笔记、划词统计和阅读中英切换**；考研整卷 PDF 从练习页链接下载，四六级原 PDF 可选下载 `v1.1.0` 的 `Optional-PDF` 补充包。README 还给出退出 / 迁移细节：Windows 解压后双击 `CET-Practice.exe`、用 `Stop.bat` 退出；Mac 拖入「应用程序」，数据存于 `~/Library/Application Support/CET-Practice/data`，备份与恢复、跨版本迁移均有说明。

**我的判断（未经实测）**：这是一个把**历年真题做成本地桌面刷题应用**的"内容 + 前端"型项目——文件清单显示技术形态为**后端 Python（`backend/` 含 `main.py` / `db.py` / `kaoyan.py`）+ 前端 React / TypeScript / Vite（`frontend/` 含 `pages/` 与 `components/`）+ 打包脚本（`packaging/`，含 Windows / macOS 构建）+ 一批 GitHub Actions 发布工作流**，价值主要在**题库整理与练习体验**，而非代码本身。两点需自行判断：**① 仓库没有标准许可证文件**（`LICENSE-NOTICE.md` / `THIRD_PARTY_NOTICES.md` 都**不是标准授权文本**，shields 报 `not identifiable by github`，意味着**默认保留版权、不可随意再分发**）；**② 内容是历年真题副本**，版权归各考试机构 / 出版社，README 未对题库来源与授权作声明。另外仓库**创建于 2026-10-25、发行版却已到 `v1.5.0`（7 个 Release）**，属于**短期内高频迭代**的项目，功能与题库会随版本变动。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [o-Sakurajimamai-o/cet-practice](https://github.com/o-Sakurajimamai-o/cet-practice) |
| 描述 | `英语研习室：本地在线历年真题练习（四六级、考研）` |
| 许可证 | **未提供标准许可证**（无 `LICENSE` 文件，shields 报 `not identifiable by github`；仓库内有 `LICENSE-NOTICE.md` 与 `THIRD_PARTY_NOTICES.md`，但**不是标准授权文件**） |
| 主语言 | **Python 47.0%**（shields.io `languages/top`，2026-11-27） |
| 技术栈 | **后端 `backend/`**（Python，含 `main.py` / `db.py` / `kaoyan.py` / 导入器 `importer/`）+ **前端 `frontend/`**（React + TypeScript + Vite，含 `pages/`、`components/`、`exam.ts`）+ **打包 `packaging/`**（Windows / macOS 构建脚本）+ GitHub Actions 发布工作流（据文件清单归纳，**未审计源码**） |
| 关注度 | **265 Star / 13 Fork / 0 关注**（ungh.cc，2026-11-27）/ **443 Star / 26 Fork**（shields.io，**两源差异较大**） |
| 开放 Issue / 贡献者 | **1 开放 Issue**、**1 贡献者**（shields.io，2026-11-27） |
| 维护状态 | **2026-10-25 创建**；`pushedAt` **2026-11-12**、`updatedAt` **2026-11-12**（ungh）；shields `last-commit` = `november`、`created-at` = `october` |
| 默认分支 | `main` |
| 发行版 | **7 Release**（最新 `v1.5.0`；ungh，上限约 30 条，属下界） |
| 体积 | **191 文件**（ungh 文件清单，属下界）；`README.md` 1,740 B |

## 功能与形态

- **题库范围（README 自述）**：**六级 76 套**（覆盖到 2026 年 6 月）· **四级 46 套**（2020 → 2026 年 6 月）· **考研英语 46 套**（英一 / 英二 / 早年统考）。
- **本地桌面运行、开箱即用**：在 **Releases** 选系统与版本，**无需安装 Python 或 Node.js**；`Windows-x64`、`macOS-arm64`、`macOS-x86_64`（macOS 14+）三档平台包。
- **音频可选**：`WithAudio` 附带四六级听力音频；`NoAudio` 不含音频，但**保留听力题目、原文和解析**。
- **练习辅助功能（README）**：记录**进度、错题、收藏、笔记、划词统计**，以及**阅读中英切换**。
- **原始 PDF 获取路径**：考研整卷 PDF 从**练习页链接**下载；四六级原 PDF 可选下载 `v1.1.0` 的 `Optional-PDF` 补充包。
- **数据与迁移**：Windows 用 `Stop.bat` 退出，旧版需解压到新目录再用「备份与恢复」迁移记录；Mac 数据在 `~/Library/Application Support/CET-Practice/data`，替换应用前建议先备份。
- **源码 / 构建路径**：源码运行与打包见 `docs/BUILD.md`，Mac 使用说明见 `docs/MACOS.md`，第三方许可见 `THIRD_PARTY_NOTICES.md`。
- **文件构成（据文件清单）**：`backend/`（服务端与题库导入）· `frontend/`（React 前端，含 `public/kaoyan-assets/` 下大量图片）· `packaging/`（构建与打包）· `scripts/`（`*.bat`）· `tests/` · `third_party_licenses/`（依赖许可证副本）· `seed/` 与 `settings.json`。

## 使用前需要注意

- **⚠️ 没有标准许可证（事实）**：仓库内**探测不到 `LICENSE` 等标准授权文件**，shields 报 `not identifiable by github`；仅有 `LICENSE-NOTICE.md` 与 `THIRD_PARTY_NOTICES.md`（后者是第三方依赖许可汇总，**不是对本仓库自身内容的授权**）。按默认规则，**无许可证即保留版权**——**再分发、二次发布、商用前请自行确认**。
- **⚠️ 内容是历年真题副本，版权不在作者**：四六级 / 考研真题及官方解析的**版权归各考试机构 / 出版社**；README **未声明题库来源与授权**。**"能下载练习"不等于"可自由再分发"**。
- **⚠️ 依赖预打包发行版，非网页服务**：README 的路径是**下载平台安装包**（Windows / mac 分架构）；**源码构建需自备 Python 与 Node 工具链**（见 `docs/BUILD.md`），README 未给一键脚本。
- **⚠️ 更新频繁、题库与版本会变**：仓库 **2026-10-25 创建**、已发 **7 个 Release（最新 `v1.5.0`）**，`pushedAt` 2026-11-12——**功能与题库随版本变化**，跨版本升级需按 README 用「备份与恢复」迁移记录。
- **⚠️ 两处浏览量口径不一致（事实）**：ungh.cc 报 **265 Star / 13 Fork / 0 关注**，shields.io 报 **443 Star / 26 Fork**，**两源差异较大**；请以第三方数据仅作趋势参考，勿当精确值。
- **⚠️ 本笔记未做任何验证**：**未 clone、未安装、未运行应用、未审计任何源码或题目内容**；文中题库范围、功能清单与使用步骤均**来自 README 与文件清单本身**，答案 / 解析 / 音频的准确性与完整性**未核实**。
- **⚠️ 敏感类别声明**：本项目为**合规的本地真题练习工具**（非自动化刷课 / 签到类脚本）；本库**只记录其元数据与形态，不给安装、使用或获取题库的操作步骤**。

## 什么时候会再看

- 需要**离线做历年四六级 / 考研英语真题**（含听力音频与解析）时。
- 想找一个**开箱即用、无需配置开发环境**的本地刷题桌面应用时。
- 想参考"**把成套真题做成本地练习应用**"的组织方式（题库导入器 + 前端练习页 + 进度 / 错题 / 笔记）时。
- 想对照"**真题类内容项目**"的**授权与版权处理差异**时（见下方互链对象）。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。

## 参考来源

- 仓库主页与 README（核验日期 2026-11-27）：https://github.com/o-Sakurajimamai-o/cet-practice
- 许可证：**仓库无 `LICENSE` 文件**（shields 报 `not identifiable by github`；仓库内 `LICENSE-NOTICE.md` / `THIRD_PARTY_NOTICES.md` 非标准授权文件）
- 仓库元数据（Star / Fork / 关注 / 贡献者 / 开放 Issue / 创建与推送时间 / 默认分支 / Release 数 / 文件数）：https://ungh.cc/repos/o-Sakurajimamai-o/cet-practice 与 shields.io，2026-11-27

以上信息核验于 2026-11-27：Star 数、Release 与文件数可能变化；**"四级 46 套 / 六级 76 套 / 考研 46 套"为 README 自述，文件数 191 为 ungh 镜像的下界**。**未 clone、未安装、未运行、未审计源码**；题库来源、题目与解析准确性、音频完整性均**未核实**。**⚠️ 仓库无标准 LICENSE 文件，默认保留版权；真题内容版权归各考试机构 / 出版社，再分发前须自行判断。**
