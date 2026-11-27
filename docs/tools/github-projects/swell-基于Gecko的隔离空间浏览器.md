# Swell：基于 Gecko、在同一窗口内做完全隔离空间的极简浏览器

> 记录一个基于 Gecko、带 Arc 风格侧栏、在**同一窗口内做完全隔离空间**的极简开源浏览器：最该先记住的三件事是 **它处于 alpha、macOS 构建未签名且当前仅支持 macOS（Apple silicon）+ Linux**、**它的卖点是"跨 17 个存储隔离"（cookies、站点存储、历史、保存的密码、表单数据、扩展、权限、下载等按 space 分开，并有自动化测试套件 `tools/isolation.sh` 校验）**、**它把自己当作一个 Gecko 应用、直接住在 Firefox 源码 checkout 之内（类似 Thunderbird 的 `comm/`），用 `FIREFOX_REV` 固定修订，首次 `mach build` 约 30 分钟、需 15–20 GB 磁盘**。本笔记仅阅读仓库文档、许可证与元数据，未 clone、未构建、未安装、未运行 `swell`。

- 状态：草稿
- 最近核验：2026-11-27（阅读 `main` 分支 `README.md`（3,663 B）、`LICENSE`（MPL-2.0，16,726 B）、文件清单（322 项）与 ungh.cc / shields.io 元数据；**首抓 META/FILES/RELEASES 全失败，补抓成功**；**未 clone、未构建、未安装、未运行 `swell`**）
- 适用范围：需要在同一个浏览器窗口里并排跑多个彻底隔离的身份/账号，并愿意尝试 alpha 阶段软件的开发者和好奇用户；本笔记不涉及 Windows（项目尚未支持）。

## 核心结论

**项目自述（事实）**：

- Swell 是一个基于 Gecko 的极简、开源浏览器，带 Arc 风格侧栏，在**同一窗口内做完全隔离的空间（spaces）**；每个 space 保留自己的 cookies、站点存储、历史、保存的密码、表单数据、扩展、权限与下载，因此可以并排登录同一站点的两个账号，删除一个 space 会连同它保留的一切一起删掉。
- 状态为 **alpha**；支持 **macOS（Apple silicon）与 Linux**，Windows 以后再说；面向开发者与好奇用户，作者明说 "expect rough edges"，且 **macOS 构建尚未签名**。
- 隔离覆盖 **17 个存储**，由自动化套件（`tools/isolation.sh`）校验；密码、地址、卡片按 space 用系统钥匙串里的每 space 密钥加密；WebExtensions 按 space；摄像头、麦克风与屏幕共享按 space。
- 隐私姿态：**无遥测、无崩溃上报，且不会自动为你安装更新**；对 GitHub 上更新版本的每日检查可以关闭。
- **尚未实现**：sync、Windows 构建、历史视图、Save Page As、翻译（界面仅英文）、已公证构建。
- 构建形态：Swell 是它自己的 Gecko 应用（`app/`），核心状态在 Rust（`core/`），外加对 Mozilla 文件的一小队列 patch（`patches/`）；它**位于 Firefox 源码 checkout 之内**（像 Thunderbird 的 `comm/` 那样），用 `FIREFOX_REV` 固定修订。
- 许可为 **MPL 2.0**；第三方素材与 Mozilla 商标见 NOTICE.md，且 **Swell 与 Mozilla 无关联**。

**我的判断（未经实测）**：把"多账号隔离"从"多开窗口/多份 profile"提升为"同一窗口内的多个 space"，确实切中了 Arc 一类的使用习惯，而"隔离 17 个存储 + 自动化套件校验"是它相对一般浏览器改用方案的差异化卖点。但以上全部为项目单方自述，本笔记未做任何独立验证，**且项目仍处 alpha**：README 明确标注 Status: alpha，版本号为 v0.55.0-alpha。"直接住在 Firefox 源码 checkout 之内、用 `FIREFOX_REV` 固定上游"这一形态决定了它的构建与维护成本偏高（15–20 GB 磁盘、强绑定修订），也意味着它更像一个"Gecko 应用发行版"而非普通可独立 clone 构建的项目。是否真的做到"删除 space 即删除其全部数据""17 个存储互不串"，需要后续独立实测后方能采信。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [ivantacca/swell](https://github.com/ivantacca/swell) |
| 描述 | （ungh 首抓失败未取到描述；README 自述为基于 Gecko 的极简浏览器，带 Arc 风格侧栏与同窗口隔离空间） |
| 许可证 | **MPL-2.0**（`LICENSE` 16,726 B）；第三方素材与 Mozilla 商标见 NOTICE.md；与 Mozilla 无关联 |
| 主语言 | shields `languages/top` 报 **65.7%**（未核实具体语言名；从 README 看为 **Rust core + Gecko/C++ 应用 + 少量 patch**） |
| 技术栈 | Gecko（Firefox 源码 checkout）+ Rust core（`core/`）+ C/C++ 应用（`app/`）+ patch 队列（`patches/`）；用 `mach` 构建，`FIREFOX_REV` 固定上游修订 |
| 关注度 | **33 Star / 3 Fork / 0 watcher**（ungh `repos` 与 shields 一致） |
| 开放 Issue / 贡献者 | **0 开放 Issue / 2 贡献者**（shields） |
| 维护状态 | 2026-10-26 创建、2026-11-03 最近推送（**很新**）；**322 文件**（ungh `files`，属下界）；README 标注 **Status: alpha** |
| 默认分支 | main |
| 发行版 | **1 Release**，最新 **v0.55.0-alpha** |
| 体积 | 仓库文件 322 项（ungh `files`，属下界）；本地构建约需 **15–20 GB** 磁盘 |

## 功能与形态

> 以下统一采用 README「自述」口径。

- **隔离空间（spaces）**：每个 space 有独立身份与侧栏树（收藏夹、固定标签与文件夹、today 视图）、命令栏、标签恢复，以及 Cmd+Z 把删掉的行放回去；删除一个 space 会一并删掉它保留的一切（自述）。
- **跨 17 个存储隔离**：cookies、站点存储、历史、保存的密码、表单数据、扩展、权限、下载等按 space 分开，并称有自动化套件 `tools/isolation.sh` 校验（自述）。
- **加密与权限按 space**：密码、地址、卡片按 space 用系统钥匙串里的每 space 密钥加密；WebExtensions 按 space；摄像头、麦克风与屏幕共享按 space（自述）。
- **杂项能力**：下载按 space、页内查找、打印、拼写检查（英文）、按站点与 space 缩放、开发者工具、从 Arc 导入（读取 `StorableSidebar.json`）（自述）。
- **隐私姿态**：无遥测、无崩溃上报，且不会自动安装更新；对 GitHub 上新版本的每日检查可以关闭（自述）。
- **尚未实现**：sync、Windows 构建、历史视图、Save Page As、翻译（界面仅英文）、已公证构建（自述）。

README 自述的实际构建步骤（摘自其 "How it is built"）：

```sh
git clone --filter=blob:none https://github.com/mozilla-firefox/firefox firefox
git clone https://github.com/ivantacca/swell firefox/swell
firefox/swell/tools/setup.sh --checkout     # pins Firefox to FIREFOX_REV, applies patches/
cd firefox
export MOZCONFIG=$PWD/swell/mozconfig
./mach bootstrap                            # once
./mach build                                # about 30 minutes the first time, 15-20 GB of disk
./mach run
```

## 使用前需要注意

- **⚠️ 明确处于 alpha 阶段**：README 顶部即标注 "Status: alpha"，2026-11-03 才最近推送；版本号为 v0.55.0-alpha。作者面向开发者与好奇用户，明说 "expect rough edges"，请勿当作稳定日常浏览器。
- **⚠️ macOS 构建未签名、未公证**：README 称 alpha 版**未签名也未公证**，macOS 首次会拒绝打开，需右键应用选择 **Open**（再确认一次 **Open**），或运行 `xattr -dr com.apple.quarantine /Applications/Swell.app` 去掉隔离标记；只有以后的 Beta 版才会签名。
- **⚠️ 平台仅 macOS（Apple silicon）+ Linux**：README 支持范围是 macOS（Apple silicon）与 Linux，**Windows 明确"以后再支持"**；Linux 需要 GTK 3，且为了加密保存密码需要 libsecret 与运行中的 keyring。
- **⚠️ 界面仅英文，多项常用功能尚未实现**：sync、历史视图、Save Page As、翻译（界面仅英文）、已公证构建均标注为"尚未实现"；没有同步，意味着换机或重装需自行迁移。
- **⚠️ 置于 Firefox 源码 checkout 之内开发，构建体积大且强绑定修订**：Swell 位于 Firefox 源码 checkout 内部（类似 Thunderbird 的 `comm/`），用 `FIREFOX_REV` 固定上游修订；首次 `mach build` 约 30 分钟、需 15–20 GB 磁盘，构建与维护门槛不低。
- **⚠️ 项目很新、体量很小**：仓库 2026-10-26 创建、2026-11-03 最近推送，关注度仅 **33 Star / 3 Fork / 0 watcher**、**2 贡献者**、**0 开放 Issue**；数据与行为都可能快速变化，请以核验当日快照为准。

## 什么时候会再看

- 需要在同一个窗口里并排登录同一站点的两个账号，且要求 cookies、存储、密码、扩展、权限等彻底隔离时。
- 想研究"一个 Gecko 应用如何直接嵌在 Firefox 源码 checkout 内、用 patch 队列 + `FIREFOX_REV` 固定上游"这种开发与分发方式时。
- 想对照 Arc 式侧栏（spaces、固定标签与文件夹、命令栏、Cmd+Z 撤销删除行）在开源浏览器上的实现思路时。
- 待其退出 alpha、补齐 Windows 构建与签名/公证，或需要独立验证"17 存储隔离"结论时，再重新评估。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同为"多账号环境隔离"主题**：[Safarier](safarier-原生macOS多配置隔离浏览器.md)——它用原生 macOS WebKit 引擎做多配置隔离，本篇用 Gecko 在同一窗口内做隔离空间；一个偏"多配置的隔离浏览器本体"，一个偏"同窗口多 space 的 Gecko 应用"。

## 参考来源

- GitHub 仓库：<https://github.com/ivantacca/swell>
- 原文：`README.md`（3,663 B）、`LICENSE`（16,726 B，MPL-2.0）
- 元数据来源：ungh.cc（`repos` / `releases` / `files`，首抓失败后补抓）与 shields.io 徽章（`stars` / `forks` / `issues` / `contributors` / `license` / `languages/top` / `last-commit` / `created-at`），均于 2026-11-27 核验

以上信息核验于 2026-11-27。
