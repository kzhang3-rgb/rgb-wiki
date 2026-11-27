# ente：端到端加密的照片、认证器与存储云

> 当你想找一套「开源 + 端到端加密、可自托管」的云相册 / 认证器 / 私密存储时看这篇；也提前记下三个使用前要点：**AGPL-3.0 强 copyleft**、**E2EE 下"忘记密码 = 可能失去数据"的密钥/恢复机制**，以及**"云 + 客户端 + 服务端同处一仓"的组织复杂度**。

- 状态：草稿
- 最近核验：2026-11-27（阅读了 `main` 分支的 `README.md`、`architecture/README.md`、`cli/README.md`、根 `LICENSE` 首部、`apple/apps/cast/README.md`、`apple/apps/ensu/README.md`、`android/apps/ensu/README.md`，以及 ungh.cc / shields.io 元数据与完整文件清单；**未 clone、未部署（含自托管服务端）、未安装任何 App、未注册账号**）
- 适用范围：跨平台消费端——**iOS / Android / F-Droid / Web / Linux / macOS / Windows**（README 所述）；自托管路径面向能自行编译与运维后端的人

## 核心结论

**项目自述（事实）**：描述是 `💚 End-to-end encrypted cloud for everything.`。README 明写：Ente 提供一个**完全开源、端到端加密**的平台，让你把数据存到云端而**无需信任服务商**；在此平台之上已构建三款产品——**Ente Photos**（Apple / Google Photos 的替代）、**Ente Locker**（存放重要文档与凭据的安全空间）、**Ente Auth**（已被弃用的 Authy 的 2FA 替代）。这是一个**单仓（monorepo）**：客户端的 **iOS / Android / F-Droid / Web / Linux / macOS / Windows** 与**后端服务端**源码**都在同一仓库**。README 还称其源码与密码学已由三家外部机构审计：**Cure53**（德国）、**Symbolic Software**（法国密码学专家）、**Fallible**（印度渗透测试）。

**我的判断（未经实测）**：这是"**开源 + E2EE + 可自托管**的消费级云存储"里少见的**产品线完整、多端齐全、且后端同源开放**的一档。它把"不信任服务商"落成了架构承诺，并且**密码学实现有公开文档**（`architecture/README.md` 逐步解释了密钥派生与加密流程）。需要清醒的是：E2EE 的另一面是**密钥在你手里、责任也在你手里**——密码与恢复密钥一旦同时丢失，服务端帮不了你；同时 **AGPL-3.0 属强 copyleft**，若基于它做联网服务交付，许可义务比 MIT / Apache 重得多。所有功能与描述**均照录 README 与官方加密文档，我未 clone、未部署、未安装、未注册**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [ente/ente](https://github.com/ente/ente) |
| 描述 | `💚 End-to-end encrypted cloud for everything.` |
| 官网 | <https://ente.com> |
| 许可证 | **AGPL-3.0**（根 `LICENSE`，GNU Affero GPL v3，34,523 字节，2026-11-27 核验）。见"使用前需要注意" |
| 主语言 | **单一语言占比 35.4%**（shields.io `languages/top`，2026-11-27）——**仅为最大语言占比，并非单一语言项目**。文件清单中 `.dart` 2,029、`.ts`/`.tsx` 1,347、`.rs` 637、`.go` 614、`.kt` 206、`.swift` 183（ungh 文件清单，属下界，2026-11-27） |
| 关注度 | **30,542 Star / 1,940 Fork / 82 关注**（ungh.cc，2026-11-27）；shields 报 **31k Star / 1.9k Fork**（两源并存，差异源于取整口径） |
| 开放 Issue / 贡献者 | **167 开放 Issue**、**367 贡献者**（shields.io，2026-11-27） |
| 维护状态 | **2022-11-01 创建**；`pushedAt` 2026-11-26T23:01:08Z、`updatedAt` 2026-11-26T23:18:17Z（ungh，**持续活跃**）；shields `last-commit` 显示 "today" |
| 默认分支 | `main` |
| 发行版 | **≥30 Release**（ungh 返回 30 条即工具上限，**属下界**；最新 `locker-v1.0.13`，2026-11-27） |
| 体积 | **8,913 文件**（ungh 文件清单，属下界） |
| 服务端技术栈 / 自托管部署步骤 | **未核实**（本次素材含加密架构文档与 CLI 文档，**未含服务端构建与部署说明**） |

## 功能与形态

- **一个平台，三款产品**（README 所述）：
  - **Ente Photos**：旗舰产品，卖点含 **3x 数据复制、人脸检测、语义搜索、私密分享、协作相册、家庭套餐、易导入易导出、后台上传**，且**全程端到端加密**。**付费服务**，提供 **10GB 免费存储**，也可 clone 仓库自托管。
  - **Ente Auth**：开源端到端加密认证器，**永久免费**。
  - **Ente Locker**：存放文档 / 凭据 / 笔记的私密空间，支持私密分享与紧急访问；**免费至 100 项**，订阅 Photos 后至 **1000 项**；iOS 与 Android。
- **客户端形态**：README 列出的分发渠道包括 **App Store / Google Play / F-Droid / Obtainium / 桌面端 / Web**；客户端覆盖 iOS / Android / F-Droid / Web / Linux / macOS / Windows。
- **单仓组织**：客户端 App、**服务端**、以及随仓库演进的其它端（见下）同处一仓，配套大量 CI 工作流（`.github/workflows/` 下含 app / auth / cast / locker / photos / server / web / rust 等多条流水线）。
- **仓库内其它端（择要）**：`apple/apps/cast`（**Ente Cast tvOS** 应用，Rust 经 UniFFI 生成 Swift 绑定）；`ensu`（iOS / Android **端上应用**，构建需 Rust 与 `cargo codegen`，素材中 README 含 gguf 模型等测试环境变量）。
- **CLI**：`cli/` 是一个 **Go 编写的命令行工具**，用于从 Ente **导出数据**、并可用它**解密 Ente Auth 的导出**；支持 Docker 运行。**注意**：`cli/README.md` 明写该 Go CLI **已被"新的 Ente CLI"取代**，过渡期仍受支持但新开发只在新 CLI。
- **加密架构（`architecture/README.md` 所述，事实）**：数据在离开设备前用你的密钥加密。核心要素包括 `masterKey`（注册时客户端生成）、由密码派生（libsodium `crypto_pwhash`，内部为 **Argon2 v1.3**）的 `keyEncryptionKey`、`collectionKey`、`fileKey`；分享基于 `publicKey` / `privateKey`（`crypto_box_seal`），并以 **Verification ID**（`publicKey` 的 sha256 转 BIP39 助记词）供双方比对身份；登录用 `oneTimeToken` / `authToken`；提供 `recoveryKey` 用于找回。底层用 **libsodium**（XSalsa20 / XChaCha20 / Poly1305 / X25519）。

## 使用前需要注意

- **⚠️ E2EE 的密钥与恢复机制：忘记密码可能等于失去数据。** 按 `architecture/README.md`：只有你手上的密码能派生出 `keyEncryptionKey` 来解出 `encryptedMasterKey`；重置密码依赖 `recoveryKey`。**文中并未给出"密码与恢复密钥都丢失"时的服务端兜底方案**——即数据理论上不可恢复。自托管同样如此。**请把恢复密钥单独、离线妥善保存。**
- **⚠️ 自托管 = 自己承担部署、运维与可靠性。** README 只说"可以 clone 仓库并选择自托管"，但**自托管的依赖、步骤与最低配置在本次素材中未包含**（写作"未核实"）。官方另称会把数据**跨 3 家云服务商复制**以保证可靠性（见 ente.com/reliability）——自托管时这套可靠性需你自己设计。
- **⚠️ AGPL-3.0 是强 copyleft，含网络使用条款。** 根 `LICENSE` 为 **GNU Affero GPL v3**。AGPL 的关键差别在于：**若你修改后以网络服务形式提供给他人使用，需向使用者提供对应源码**。把它并入闭源产品或对外 SaaS 前，请先确认许可义务。
- **⚠️ 仓库组织复杂："云 + 客户端 + 服务端"同处一仓。** **8,913 个文件、多语言（`.dart` 2,029、`.ts`/`.tsx` 1,347、`.rs` 637、`.go` 614、`.kt` 206、`.swift` 183）**；shields 的 `languages/top` 只是"**最大单一语言占 35.4%**"，**不要把它误读成单一语言仓库**。改动一处常需跨多个子项目与大量 CI 工作流，学习与构建成本不低。
- **⚠️ 三款产品三种商业模式，别混淆"开源"与"免费"。** Ente Photos 为**付费服务**（含 10GB 免费额度）；Ente Auth **永久免费**；Ente Locker **免费至 100 项**、订阅 Photos 后至 1000 项。README 的 "fully open source" 指**源码开放**，**不等于托管服务免费**。
- **⚠️ 仓库边界在持续扩张。** 仓内除三大产品外还有 `cast`（tvOS）、`ensu`（端上应用）等仍在演进的端；文件结构与文档**可能随版本变动**，以 `main` 分支实况为准。
- **⚠️ 旧 Go CLI 已被新 CLI 取代。** 依据 `cli/README.md`：该 Go CLI **deprecated**，过渡期受支持但新开发只在新 CLI 进行——用旧 CLI 导出数据前先看官方迁移指南。

## 什么时候会再看

- 想评估"**开源 + 端到端加密 + 可自托管**的云相册 / 认证器"整体方案，而非只看单一 App 时
- 想借鉴其**公开的加密架构文档**（密钥分层、分享与恢复、Verification ID 的写法）时
- 想对照"**数据自持 / 从云端迁回本地**"这一主题下其它工具（见"相关笔记"）时

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [ai-image-manager](ai-image-manager-本地优先的AI照片管理器.md)：同为"照片管理"主题，但它**本地优先、无云端 E2EE**；可对照"本地 AI 检索"与 ente 的"云端端到端加密"两条路线。
- [icloud_photos_downloader](icloud_photos_downloader-从iCloud下载全部照片的命令行工具.md)：把云上照片库**搬回本地**的命令行工具，与 ente 的"数据自持 / 迁移"取向相邻；ente 亦自带 Go CLI 用于导出。
- [docuseal](docuseal-开源自托管电子签名与PDF表单平台.md)：同为"**自托管 + 私有数据**"类开源服务，可对照其自托管部署形态与许可取向。

## 参考来源

- 仓库主页：<https://github.com/ente/ente>
- 加密架构文档：<https://github.com/ente/ente/blob/main/architecture/README.md>
- CLI 文档：<https://github.com/ente/ente/blob/main/cli/README.md>
- 许可证：<https://github.com/ente/ente/blob/main/LICENSE>
- 官网：<https://ente.com>
- 密码学审计说明：<https://ente.com/blog/cryptography-audit/>
- 数据可靠性（跨 3 家云复制）：<https://ente.com/reliability>
- 安全漏洞披露入口：<https://github.com/ente/ente/security/advisories/new>
- 元数据来源：ungh.cc（`repos` / `releases` / `files`）与 shields.io 徽章，均于 2026-11-27 核验

以上信息核验于 2026-11-27。
