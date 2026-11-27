# lirc-remotes：把 LIRC 配置转成 XML 的红外遥控码数据库

> 记录这份"遥控码素材库"：自述是 **LIRC remotes database**——把 LIRC 的遥控配置转成 **Pronto Hex + 协议 / 设备 / 子设备 / 功能** 的 XML；**根目录未声明许可证**；主语言 shields 报 HTML 52.4%（口径存疑）。第一句先记三件事：**它是一份"遥控码数据库"（约 2,647 个 XML 文件 / 约 550 个品牌目录），不是可运行程序**；**内容由 lirc2xml + DecodeIR 工具从 LIRC 项目转换而来**；**未声明许可证，且默认分支是不常见的 `xml`**。

- 状态：草稿
- 最近核验：2026-11-27（阅读 `xml` 分支 `README.md`、文件清单（2676 项）、ungh.cc / shields.io 元数据与 Release 列表；**未 clone、未解析任何 XML、未在真机发送或核对任何码值**）
- 适用范围：想**查询 / 取用某品牌某型号设备的红外码值**时；属**数据仓库**，需配合能解析其 XML / Pronto Hex 的工具（如 [IRremoteESP8266](IRremoteESP8266-ESP8266与ESP32的红外收发库.md)）使用

## 核心结论

**项目自述（事实）**：描述为 `The lirc remotes database`。README 全文即——"Infrared remote control signals repository：来自 **LIRC remote configurations** 项目的红外遥控信号，使用 Dr. Bengt Mårtensson 的 **lirc2xml** 与 John S. Fine 的 **DecodeIR 2.40**（Graham Dixon 修订），转换为 **Pronto Hex** 以及 **Protocol / Device / Subdevice / Function**"。即：**这是一份把 LIRC 遥控配置转成结构化 XML 的遥控码数据库**。

**我的判断（未经实测）**：它本质上是**纯数据仓库**——根目录按**品牌**分成约 **550 个目录**，其下是以遥控器型号命名的 **约 2,647 个 `.xml` 文件**（共 2,676 项），每个 XML 记录一台遥控器的红外码（Pronto Hex + 协议 / 设备 / 子设备 / 功能）；**没有任何可执行代码**。**它属于正常的开源数据**，如实记录即可。需要注意的是：**根目录未声明许可证**（shields 报 `license: not specified`），且**默认分支为 `xml`**、数据自 2015 年后基本未更新、仅 1 个 Release。主语言 shields 报 **HTML 52.4%**，但仓库主体是 XML 数据、并无 HTML 文件，**该百分比可信度低**。所有描述**均照录 README / 元数据，我未解析 XML、未核对码值**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [probonopd/lirc-remotes](https://github.com/probonopd/lirc-remotes) |
| 描述 | `The lirc remotes database` |
| 官网 / 文档 | 无独立站点；数据源自 **LIRC remote configurations** 项目（SourceForge），转换工具 **lirc2xml**（Dr. Bengt Mårtensson）与 **DecodeIR 2.40**（John S. Fine） |
| 许可证 | **未声明**（根目录无 `LICENSE` / `LICENSE.md` / `LICENSE.txt` / `LICENCE` / `COPYING` / `NOTICE`；shields 报 `license: not specified`） |
| 主语言 | shields 报 **HTML 52.4%**（`languages/top`，2026-11-27；**口径可能失真**——仓库主体是 2,647 个 XML 遥控码文件，无 HTML 文件） |
| 技术栈 | **数据为主**（XML 码表 / Pronto Hex）；生成链依赖 **lirc2xml** 与 **DecodeIR 2.40** |
| 关注度 | **50 Star / 12 Fork / 5 关注**（ungh.cc，2026-11-27）；shields 同为 50 Star / 12 Fork |
| 开放 Issue / 贡献者 | **0 开放 Issue**、**3 贡献者**（shields.io，2026-11-27） |
| 维护状态 | **2015-07-22 创建**；`pushedAt` **2015-12-16**、`updatedAt` 2026-10-17（ungh）；**基本停更（属数据快照型）** |
| 默认分支 | **`xml`**（不常见） |
| 发行版 | **1 Release**（`lirc-remotes-1.0`，2015-07-22） |
| 体积 | **2,676 文件**（ungh 文件清单，属下界；其中约 **2,647 个 `.xml`**、根下约 **550 个品牌目录**） |
| 仓库根目录要点 | `README.md`、`.gitignore`、`.htaccess`，以及按**品牌**组织的目录（如 `sony/`、`philips/`、`toshiba/`、`yamaha/`、`mitsubishi/`、`technics/` …），其下为若干 `.xml` 遥控码文件 |

## 功能与形态

- **形态**：一份**遥控码数据库**（数据仓库，**非可运行程序**）；无构建系统、无测试、无源码逻辑。
- **内容结构**：根目录按**厂商 / 品牌**分目录（约 550 个），其内是以**遥控器型号**命名的 `.xml` 文件（约 2,647 个）；每个 XML 记录该遥控器的红外码——**Pronto Hex** 及 **Protocol / Device / Subdevice / Function** 字段。
- **来源链（README 自述）**：来自 **LIRC remote configurations** 项目，经 **lirc2xml** 与 **DecodeIR 2.40** 转换为 XML/Pronto Hex。
- **定位**：作为"红外码素材库"，供其它工具（红外发送库 / 家电控制项目）选取与引用码值。

## 使用前需要注意

- **⚠️ 未声明许可证。** 根目录没有 `LICENSE` / `COPYING` / `NOTICE` 等文件（shields 也报 `not specified`）。**使用或再分发前需自行确认授权**，并留意上游 LIRC 数据的授权情况。
- **⚠️ 它是数据仓库，不是程序。** 没有任何可执行代码，不能单独"运行"；要发码需自行解析其中的 XML / Pronto Hex，再用别的工具（如红外发送库）发出。
- **⚠️ 默认分支是 `xml`（非常规）。** 引用 README / 文件清单时需按 `xml` 取，不能想当然用 `main` / `master`。
- **⚠️ 基本停更、是十年前的快照。** 数据最后推送 2015-12-16，仅 1 个 Release（2015-07-22）；覆盖面与正确性此后未再更新。
- **⚠️ 主语言口径存疑。** shields 报 HTML 52.4%，但仓库主体是 XML 数据、无 HTML 文件，**该百分比可信度低**，不建议引用。
- **⚠️ 码值正确性未复核。** 本笔记只读 README / 文件清单 / 元数据，**未逐一解析或核对任何码值、未在真机验证**；Star / Fork / Issue 等数字为 2026-11-27 快照，会随时间变化。

## 什么时候会再看

- 想给**某品牌 / 某型号设备找现成红外码值**（尤其冷门老设备）时；
- 想参考"**一个按厂商组织的遥控码数据库**"的分层结构与字段（Pronto Hex + 协议 / 设备 / 子设备 / 功能）时；
- 需要把"**码值素材库**"与"**红外发送运行时**"串起来用时（配合红外发送库）。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [IRremoteESP8266](IRremoteESP8266-ESP8266与ESP32的红外收发库.md)：那是**在 ESP 上收发红外的运行时库**；本篇是**遥控码的原始素材库**——一个负责"发出去"，一个提供"发什么"，两者常配合使用。
- [esp-midea-ir](esp-midea-ir-ESP8266的美的空调红外控制库.md)：那是**面向美的空调、封装好指令的库**；本篇是**海量设备的原始码值**，可对照"整包封装的品牌库"与"通用码值数据库"。
- [Midea-AC-IR-Protocol-Decode](Midea-AC-IR-Protocol-Decode-美的空调红外协议逆向文档.md)：那是**对单一机型协议的手工逆向文档**；本篇是**收集来的码值表**，可对照"深度协议细节"与"广度码值覆盖"。
- [zigbee2mqtt](zigbee2mqtt-把Zigbee设备桥接到MQTT的开源网关.md)：那是**把 Zigbee 设备桥进 MQTT / Home Assistant 的网关**；本篇提供的是**红外**侧的码值，可对照把家电接进自建控制的两种介质（Zigbee 协议 vs 红外码）。
- [MugglesWand：给麻瓜的 ESP32-S3 手势识别魔杖](MugglesWand-给麻瓜的ESP32-S3手势识别魔杖.md)：那是**自造的 ESP32-S3 硬件接 Home Assistant**；本篇的码值可支撑"用 ESP 发红外控家电"这类 DIY，可对照"DIY 硬件"与"码值数据"两类资源。
- **同为"控制电视 / 家电"，介质不同**：[OpenTV-Remote：安卓与 iPhone 上的开源智能电视遥控器](OpenTV-Remote-安卓与iPhone上的开源智能电视遥控器.md)——那是用手机经家里 Wi-Fi（Android TV Remote v2 / Tizen / LG SSAP / 蓝牙 HID）控智能电视的开源 App；本篇是"发什么"的**红外码值数据库**（供 ESP 等红外发射端使用）。可对照"Wi-Fi / 蓝牙本地协议"与"红外码值"两种控制介质。

## 参考来源

- 项目仓库与 README：https://github.com/probonopd/lirc-remotes ；README 原始文件：https://raw.githubusercontent.com/probonopd/lirc-remotes/xml/README.md
- 数据来源（LIRC remote configurations）：http://sourceforge.net/p/lirc-remotes/code/ci/master/tree/
- 转换工具：lirc2xml（http://www.bengt-martensson.de/harc/lirc2xml.html）、DecodeIR 2.40（John S. Fine）
- 元数据 / Release / 文件清单（ungh.cc 镜像）：https://ungh.cc/repos/probonopd/lirc-remotes 、https://ungh.cc/repos/probonopd/lirc-remotes/releases 、https://ungh.cc/repos/probonopd/lirc-remotes/files/xml
- 徽章（许可 / Star / Fork / Issue / 贡献者 / 主语言 / 创建时间）：https://img.shields.io/github/license/probonopd/lirc-remotes.json 等

以上信息核验于 2026-11-27。未 clone / 未编译 / 未安装 / 未运行。
