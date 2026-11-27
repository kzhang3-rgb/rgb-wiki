# icloud_photos_downloader：从 iCloud 下载全部照片的命令行工具

> 记录它作为"个人数据自持"工具的实用面，也记下它 README 首行的"寻找 MAINTAINER"横幅、要改 iPhone 上的 iCloud 网页访问设置、以及 `--prune-orphans` 只移动不删除这几个容易踩的点。

- 状态：草稿
- 最近核验：2026-11-24（阅读 `master` 分支 README 全文与 `LICENSE.md`、ungh.cc / shields.io 元数据、Release 列表与完整文件清单；**未 clone、未安装、未登录任何 iCloud 账号、未运行任何命令**）
- 适用范围：**Linux / Windows / macOS**（笔记本、台式机、NAS）；命令名是 **`icloudpd`**，**不是** `icloud`（`icloud-*` 是另一个工具）

## 核心结论

**项目自述（事实）**：icloud_photos_downloader 的描述是 `A command-line tool to download photos from iCloud`。README 明写：**把整个 iCloud 照片库同步到本地**，跨 Linux / Windows / macOS，可作可执行文件直接下载，也可经包管理器（Docker、PyPI、AUR、npm）安装。**由志愿者开发与维护**——而**仓库 README 的第一行就是一条醒目的"寻找本项目 MAINTAINER"横幅**（指向 issue #1305）。

**三个最该记住的点：**

1. **九成问题出在 iCloud 侧的设置，而不是工具本身。** README 把"iCloud 前置条件"单独列了一节：必须在 iPhone / iPad 上开启 `设置 > [你的名字] > iCloud > 访问 iCloud 网页数据`；**高级数据保护（ADP）要么关闭，要么保持开启但加 `--adp-web-access`**——否则 Apple 服务器直接返回 `ACCESS_DENIED`。
2. **命令是 `icloudpd`。** README 用醒目提示强调"**It is `icloudpd`, not `icloud` executable**"；下载 Release 可执行文件时，`icloud-*` 那批文件属于**另一个工具**，别拿错。
3. **三种运行模式，删除行为要分清。** **Copy（默认）**只从 iCloud 下载新照片；**Sync**（`--auto-delete`）会删掉 iCloud 里已被移除的本地文件；**Move**（`--keep-icloud-recent-days`）会删掉 iCloud 里的照片。后两者涉及删除，**上手前必须先想清楚镜像方向**。

**我的判断（未经实测）**：这是"**把云上个人数据搬回自己手里**"这一类工具的典型代表——**功能成熟（2016 年至今仍在迭代）**，但**维护靠志愿者、且正在公开招募主维护人**，长期可用性存在不确定性。它**读取你的 Apple 账号凭据并代你登录 iCloud**，属于把最敏感的一类账号交给第三方代码，**账号安全与 Apple 服务条款风险自负**。所有功能与前置条件**均照录 README，我未 clone、未安装、未登录、未运行**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [icloud-photos-downloader/icloud_photos_downloader](https://github.com/icloud-photos-downloader/icloud_photos_downloader) |
| 描述 | `A command-line tool to download photos from iCloud` |
| 许可证 | **MIT**（根 `LICENSE.md`，1,083 字节；`LICENSE` 与 `LICENSE.txt` 均 404）。见"使用前需要注意"① |
| 主语言 | **Python 94.5%**（shields.io `languages/top`，2026-11-24） |
| 分发形态 | **CLI 可执行文件**（每平台 Release 资产）+ **包管理器**（Docker / PyPI / AUR / npm）+ 源码构建 |
| 关注度 | **12,502 Star / 880 Fork / 107 关注**（ungh.cc，2026-11-24）；shields 报 13k Star / 882 Fork |
| 开放 Issue / 贡献者 | **73 开放 Issue**、**59 贡献者**（shields.io，2026-11-24） |
| 维护状态 | **2016-05-13 创建**；`pushedAt` 2026-11-23、`updatedAt` 2026-11-23（ungh，**持续活跃但由志愿者维护**） |
| 默认分支 | `master` |
| 发行版 | **≥30 Release**（ungh 返回 30 条即工具上限，**属下界**；最新 `v1.34.0`，2026-11-20；次新 `v1.33.1` 2026-11-17、`v1.33.0` 2026-11-03） |
| 体积 | **272 文件**（ungh 文件清单，属下界）。顶层文档含 `CHANGELOG.md` / `CONTRIBUTING.md` / `CODE_OF_CONDUCT.md` / `EXPERIMENTAL.md` / `README.md` 及 Docker / AUR / npm / PyPI 各自 README |

## 主要功能（照录 README）

- **三种运行模式**：**Copy**（默认，只下载新照片）· **Sync**（`--auto-delete`，同步删除本地已在上游移除的文件）· **Move**（`--keep-icloud-recent-days`，下载后删除 iCloud 上的照片）
- **Live Photos**（图片与视频作为两个独立文件）与 **RAW**（含 RAW+JPEG）支持
- **同名照片自动去重**
- **一次性下载** 或 **持续监视 iCloud 变化**（`--watch-with-interval`，如 `--watch-with-interval 3600` 表示每小时轮询）
- **增量运行的优化**（`--until-found` 与 `--recent`）
- **照片 EXIF 元数据更新**（`--set-exif-datetime`）
- `--auth-only`：**独立创建并授权会话**（必要时完成 2SA/2FA 验证），也可用来**验证会话是否仍然有效**
- 更多选项见 `icloudpd --help`；部分新特性先进入实验模式（见 `EXPERIMENTAL.md`）

## 使用前需要注意

- **⚠️ 出问题先查 iCloud 侧设置，而不是工具**：必须在 iPhone / iPad 上开启 `设置 > [你的名字] > iCloud > 访问 iCloud 网页数据`；**ADP（高级数据保护）要么关闭，要么加 `--adp-web-access`**，否则一律 `ACCESS_DENIED`。这些开关在 Apple 侧、本仓库无法代你打开。
- **⚠️ 命令名是 `icloudpd`，不是 `icloud`**：下载 Release 资产时，`icloud-*` 系列属于**另一个工具**（README 明确点名）。
- **⚠️ Sync / Move 模式会删除文件**：`--auto-delete`（删本地）与 `--keep-icloud-recent-days`（删 iCloud）都涉及不可逆操作，**先在小范围 / 备份过的目录上验证**。
- **⚠️ `--prune-orphans` 只移动、不永久删除**：被清理的文件移入 **`.icloudpd-pruned/`** 目录，**永不永久删除**。README 原话：**"即使计数一致，也不能证明 Apple 给出的列表是完整的"**。需要把它从相册扫描中排除；清理异常只告警、不导致下载失败。要连带清理已有的旧孤儿文件，需显式一次性启用 `--prune-orphans-adopt-existing`，并**先用 `--dry-run` 预览**（涉及归属要求、哈希开销与恢复步骤，见 `docs/reference.md`）。
- **⚠️ 会把 Apple 账号凭据交给工具**：它代你登录 iCloud（含 2SA/2FA），**凭据与会话 cookie 的存储位置与保护方式我未审计**；请在理解风险后再用，并遵守 Apple 服务条款。
- **⚠️ 志愿者维护、正在招募主维护人**：README 第一行即"寻找 MAINTAINER"，**长期可用性无承诺**，遇到问题只能靠社区 Issue / Discord / Discussions。
- **⚠️ MIT 只覆盖仓库代码**：Release 资产管理、Apple 服务条款、以及你下载内容的版权，各有其约束，与本仓库许可无关。

## 什么时候会再看

- 想把自己的 iCloud 照片库**完整导回本地 / NAS**、且看重"跨平台命令行 + 可持续增量同步"时
- 想复盘"**Sync / Move / Copy 三种镜像方向**"与"**删除类操作先 dry-run**"该怎么设计时
- 想对照其他"下载 / 传输"类工具时（见"相关笔记"）

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [galaxy-downloader](galaxy-downloader-多平台媒体下载器.md)：同为"把线上内容批量取回本地"的下载器，可对照其多平台适配与 CLI 形态。
- [misterdownloadmanager](misterdownloadmanager-用Rust从零写的干净房间多协议下载管理器.md)：多协议下载管理器，对照"下载任务的调度与管理"。
- [FluxDown](FluxDown-Rust写的多协议下载管理器.md)：Rust 多协议下载管理器，可对照命令行下载工具的设计取向。
- [localsend](localsend-局域网内跨设备传文件的开源AirDrop替代.md)：若目标是"设备间搬文件"（而非云端拉取），localsend 是另一条路径。
- **同为"照片上云这件事"，方向与路线不同**：[ente：端到端加密的照片与存储云](ente-端到端加密的照片与存储云.md)——那是"开源 + 端到端加密、可自托管"的云相册 / 存储平台（把照片存进自己的加密云）；本篇是"从 iCloud 批量取回本地"的命令行下载器（把照片从别人的云拉回本地）。可对照"自建加密云"与"从商业云拉取"两条路径。

## 参考来源

- GitHub 仓库：<https://github.com/icloud-photos-downloader/icloud_photos_downloader>
- 官方文档站：<https://icloud-photos-downloader.github.io/icloud_photos_downloader/>
- 主维护人招募 issue：<https://github.com/icloud-photos-downloader/icloud_photos_downloader/issues/1305>
- 元数据来源：ungh.cc（`repos` / `releases` / `files`）与 shields.io 徽章，均于 2026-11-24 核验
