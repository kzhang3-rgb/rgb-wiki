# MifareClassicTool：安卓上的 MIFARE Classic 读写与分析工具

> 记录这个老牌的 Android NFC 应用：对 **MIFARE Classic** 射频卡做读取、写入、分析与"克隆"等操作，**GPL-3.0**、Java 93.2%、**2013 年创建**、6.6k★。第一句先记三件事：**它是"RFID 卡片操作工具"，读写与克隆能力真实存在（本篇只记元数据与结构、不写操作步骤）**；**作者自己明确说它不能破解密钥、也永远不会加暴力破解**；**默认分支是 `master`、许可证是 GPLv3**。

- 状态：草稿
- 最近核验：2026-11-24（阅读 `master` 分支 `README.md`、`README.zh-CN.md`、`LICENSE.txt`、`PRIVACY_POLICY.md`、`COMPATIBLE_DEVICES.md` / `INCOMPATIBLE_DEVICES.md`、文件清单（237 项）、ungh.cc / shields.io 元数据与 Release 列表；**未 clone、未安装、未运行、未对任何卡片操作**）
- 适用范围：**Android 手机**（需其 NFC 硬件支持 MIFARE Classic——部分机型不支持，仓库给了兼容 / 不兼容设备清单）；README 另提到可配合**外部 NFC 读卡器（如 ACR122U）**使用

## 核心结论

**项目自述（事实）**：描述为 `An Android NFC app for reading, writing, analyzing, etc. MIFARE Classic RFID tags.` 一句话——**面向 MIFARE Classic（一种常见的非接触式 IC 卡）的 Android 读写与分析工具**，且明确"**只与** MIFARE Classic 标签交互"。

**README 列出的功能（照录，作为能力结构；本篇不展开操作步骤）：**

- 读取 MIFARE Classic 标签；保存 / 编辑 / 分享读到的标签数据
- 按块写入标签；**克隆标签**（把一张卡的 dump 写到另一张卡，"dump-wise"写入）
- 基于**字典攻击**思路的**密钥管理**：把已知密钥放进文本文件（字典），应用逐扇区尝试认证并尽量读出
- 把标签**格式化回出厂 / 交付状态**；写特殊 MIFARE Classic 标签的**厂商块（block 0）**
- 使用**外部 NFC 读卡器**（如 ACR 122U）；创建 / 编辑 / 保存 / 分享密钥文件（字典）
- 解码 / 编码 MIFARE Classic **值块**与**访问条件**；比较 dump（**Diff Tool**）
- 显示通用标签信息、十六进制高亮、7-bit US-ASCII、访问条件表、值块整数；计算 **BCC**（块校验字符）
- **快速 UID 克隆（Quick UID clone）**；导入 / 导出 / 转换文件；内置离线帮助

**作者明确写下的边界（事实，很重要）：**

- 它**不能破解 / 入侵任何 MIFARE Classic 密钥**——要读 / 写某张卡，**你得先有这张卡的密钥**；README 说相关密钥需借助外部工具 / 硬件获得（具体工具与资料由作者与其站点给出）。
- **不会有"暴力破解"能力**——作者说因协议所限，暴力破解太慢，明确排除。
- **卸载应用会永久删除它保存的所有文件（dump / keys）。**
- **原始** MIFARE Classic 卡的厂商块（首扇区首块）**只读、不可写**；但**特殊卡**（常称为 "magic tag gen2" 或 CUID，"FUID"/"UFUID" 亦可）支持写厂商块，**从而可以做出"完全正确的克隆"**；不过并非所有特殊卡都能被它写（"gen1/gen1a/UID" 需要特殊命令序列，受 Android NFC API 限制），购买特殊卡时需注意。README 把"只想克隆 UID"指向其 "Clone UID Tool"。
- 部分手机因 NFC 控制器不支持 MIFARE Classic 而**无法使用**。

**我的判断（未经实测）**：这是一个**长期维护、社区较大**的移动端 RFID 工具（13 年历史、6.6k★、74 贡献者，但版本推进已偏慢，最新 `v4.3.1` 停在 2026-01）。**它的能力是"对已有密钥的卡片做读写与分析"，而不是"破解卡片"**——作者对此的表述很清楚。但**"读写 + 克隆"本身就是敏感能力**：它既可用于正当场景（读写自己拥有或获授权的卡、做搬移 / 备份、学习 MIFARE 结构），也可能被用于未授权复制门禁 / 储值类卡片。**因此本篇只记录元数据与结构，不写任何操作流程**；也请只对自己拥有或明确获授权的卡片使用。README 的功能与边界表述**照录，我未 clone、未安装、未运行**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [ikarus23/MifareClassicTool](https://github.com/ikarus23/MifareClassicTool) |
| 描述 | `An Android NFC app for reading, writing, analyzing, etc. MIFARE Classic RFID tags.` |
| 官网 / 帮助 | <https://www.icaria.de/mct/>（含文档、APK、截图、Help & Info） |
| 许可证 | **GPL-3.0**（**文件名为 `LICENSE.txt`**，GPLv3 全文 35,147 字节；根目录**没有**名为 `LICENSE` 的文件） |
| 主语言 | **Java 93.2%**（shields.io `languages/top`，2026-11-24） |
| 分发渠道 | Google Play（含捐赠版）、F-Droid、作者站点直链 APK |
| 关注度 | **6,555 Star / 1,037 Fork / 180 关注**（ungh.cc，2026-11-24）；shields 报 6.6k Star / 1k Fork |
| 开放 Issue / 贡献者 | **31 开放 Issue**、**74 贡献者**（shields.io，2026-11-24） |
| 维护状态 | **2013-02-12 创建**；`pushedAt` 2026-10-11、`updatedAt` 2026-11-14（ungh）；`last-commit` 徽章 "october"；**长期维护，但版本推进偏慢** |
| 默认分支 | **`master`** |
| 发行版 | **10 Release**（未达 ungh 30 条上限，视为较完整；最新 `v4.3.1` 2026-01-25；前序 `v4.3.0` 2026-01-22、`v4.2.3` 2024-08-31、`v4.2.2` 2024-02-03 …） |
| 体积 | **237 文件**（ungh 文件清单，属下界） |
| 仓库根目录要点 | `README.md` / `README.zh-CN.md` / `README.zh-TW.md`、`LICENSE.txt`、`PRIVACY_POLICY.md`、**`COMPATIBLE_DEVICES.md`**、**`INCOMPATIBLE_DEVICES.md`**、`CHANGELOG.txt`、`renovate.json` |

## 使用前需要注意

- **⚠️ 敏感类别：本篇只记录元数据与结构，不写任何操作步骤。** 它的**读写与"克隆"能力真实存在**（README 明确列出 "Clone MIFARE Classic tags" 与 "Quick UID clone"）。此类工具可能被用于**未授权访问门禁 / 储值类卡片**等违法用途；请**只对自己拥有或获得明确授权的卡片操作**，并自行确认当地法律。
- **⚠️ 它不能破解密钥，别误以为"装上就能读任何卡"。** README 明确：需**先有该卡的密钥**；应用**不含暴力破解**。README 对其"如何获得密钥"指向外部工具与资料——**本篇不复述、不展开**。
- **⚠️ 特殊卡的"完全克隆"能力需注意。** 对支持写厂商块的"magic / CUID"类**特殊卡**，它可写出**完全正确的克隆**；购买与使用此类特殊卡及其用途的合法性需自行判断。
- **⚠️ 卸载即删文件。** README 提醒：卸载应用会**永久删除**它保存的 dump / 密钥文件；需要留存请先自行导出。
- **⚠️ 依赖具体手机的 NFC 硬件。** 部分机型（NFC 控制器不支持 MIFARE Classic）**无法使用**；先查 `INCOMPATIBLE_DEVICES.md` / `COMPATIBLE_DEVICES.md`。
- **⚠️ 授权是 GPLv3（强 copyleft）；默认分支是 `master`；许可证文件名是 `LICENSE.txt`（不是 `LICENSE`）。** 抓取许可文件时需注意文件名差异。
- **⚠️ 分发渠道不唯一。** Google Play（含捐赠版）、F-Droid、作者站点直链 APK 均可下载；**签名与完整性未核验**，请自行确认来源。
- **⚠️ 本笔记只读 README / LICENSE / PRIVACY_POLICY / 设备清单与元数据，未 clone、未安装、未运行、未对任何卡片操作**；Star / Fork / Issue / 贡献者等数字为 2026-11-24 快照。

## 什么时候会再看

- 需要对**自己拥有或获授权的** MIFARE Classic 卡做读取 / 写入 / 分析时；
- 想了解 MIFARE Classic 的结构概念（扇区 / 块 / 访问条件 / 值块 / BCC / 厂商块）作为背景知识时；
- 想参考一个**移动端 NFC 工具如何写清能力边界与免责声明**（"不能破解密钥""不会有暴力破解""卸载即删文件"）时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。

## 参考来源

- 项目仓库与 README：https://github.com/ikarus23/MifareClassicTool ；README 原始文件：https://raw.githubusercontent.com/ikarus23/MifareClassicTool/master/README.md
- 中文 README：https://raw.githubusercontent.com/ikarus23/MifareClassicTool/master/README.zh-CN.md
- 许可证（GPL-3.0，文件名为 `LICENSE.txt`）：https://raw.githubusercontent.com/ikarus23/MifareClassicTool/master/LICENSE.txt
- 隐私政策与设备兼容清单：仓库根 `PRIVACY_POLICY.md`、`COMPATIBLE_DEVICES.md`、`INCOMPATIBLE_DEVICES.md`
- 作者站点（文档 / APK / Help & Info）：https://www.icaria.de/mct/
- 元数据 / Release / 文件清单（ungh.cc 镜像）：https://ungh.cc/repos/ikarus23/MifareClassicTool 、https://ungh.cc/repos/ikarus23/MifareClassicTool/releases 、https://ungh.cc/repos/ikarus23/MifareClassicTool/files/master
- 徽章（许可 / Star / Fork / Issue / 贡献者 / 主语言 / 创建时间）：https://img.shields.io/github/license/ikarus23/MifareClassicTool.json 等

以上信息核验于 2026-11-24。未 clone / 未安装 / 未运行 / 未对任何卡片操作。
