# esp-midea-ir：面向 esp-open-rtos 的美的空调红外遥控库

> 记录这个"小而老"的美的空调红外库：自述是 **ESP8266 上控制美的空调的红外遥控库**、面向 **esp-open-rtos** 框架；**MIT**；C 90.4%。第一句先记三件事：**它是给 `esp-open-rtos` 用的库，不是 Arduino / ESP-IDF 库**；**仓库极小（共 5 个文件，源码只有 1 个 `.c` + 1 个 `.h`）**；**代码自 2016 年后未再更新，属"基本停更"的老库**。

- 状态：草稿
- 最近核验：2026-11-27（阅读 `master` 分支 `README.md`、`LICENSE`、文件清单（5 项）、ungh.cc / shields.io 元数据与 Release 列表；**未 clone、未编译、未烧录、未接任何空调或红外硬件**）
- 适用范围：需要一块 **ESP8266**、**esp-open-rtos 框架**与**红外发射硬件**；库以 esp-open-rtos 组件形式提供（`component.mk`）

## 核心结论

**项目自述（事实）**：描述为 `Midea Air conditioner IR remote library for ESP8266`。README 全文极简，共三句——"`# esp-midea-ir`"、"ESP8266 IR remote control library for Midea Air conditioner"、"Library for [esp-open-rtos] framework"、"See demo project for reference"（指向独立的 demo 仓库 `sheinz/esp-midea-ir-demo`）。即：**在 ESP8266 上用 esp-open-rtos 发送美的空调红外指令的库**。

**我的判断（未经实测）**：这是一个**很小、很老、单一用途的库**——共 5 个文件、39 Star，源码仅 `midea-ir.c` / `midea-ir.h` 两个文件；`pushedAt` 停在 **2016-06-06**（创建日 2016-06-03 后 3 天），此后近十年无新提交（`updatedAt` 2026-11-21 仅是元数据变化）。有 1 个开放 Issue、0 Release、README 只有 3 行。**价值主要在于"一个特定框架（esp-open-rtos）下的现成组件 + 极简参考"**；若你用的是 Arduino 生态，它并不对口（应看 IRremoteESP8266）。所有描述**均照录 README / 元数据，我未 clone、未编译、未烧录**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [sheinz/esp-midea-ir](https://github.com/sheinz/esp-midea-ir) |
| 描述 | `Midea Air conditioner IR remote library for ESP8266` |
| 官网 / 文档 | 无独立站点；README 仅 3 行，指引"See demo project"：https://github.com/sheinz/esp-midea-ir-demo |
| 许可证 | **MIT**（根 `LICENSE`，`Copyright (c) 2016 sheinz`） |
| 主语言 | **C 90.4%**（shields.io `languages/top`，2026-11-27） |
| 技术栈 | **C** · **esp-open-rtos** 框架（`component.mk`，即作为该框架的组件使用） |
| 关注度 | **39 Star / 7 Fork / 3 关注**（ungh.cc，2026-11-27）；shields 同为 39 Star / 7 Fork |
| 开放 Issue / 贡献者 | **1 开放 Issue**、**1 贡献者**（shields.io，2026-11-27） |
| 维护状态 | **2016-06-03 创建**；`pushedAt` **2016-06-06**（创建后 3 天，此后无新提交）、`updatedAt` 2026-11-21（ungh）；**基本停更** |
| 默认分支 | **`master`** |
| 发行版 | **0 Release** |
| 体积 | **5 文件**（ungh 文件清单，属下界） |
| 仓库根目录要点 | `README.md`（3 行说明）、`LICENSE`（MIT，2016）、`component.mk`（esp-open-rtos 组件构建文件）、`midea-ir.c`、`midea-ir.h` |

## 功能与形态

- **形态**：面向 **esp-open-rtos** 的一个**组件库**；源码就是 `midea-ir.c` + `midea-ir.h` 两个文件，配 `component.mk`；**无示例、无测试、无 Release**（示例在独立的 `esp-midea-ir-demo` 仓库）。
- **能力（据 README）**：在 ESP8266 上发送**美的空调**的红外遥控指令。
- **定位**：面向 **ESP8266 + esp-open-rtos** 的开发者；**不是 Arduino 库**，与 IRremoteESP8266 所属生态不同。

## 使用前需要注意

- **⚠️ 框架绑定在 esp-open-rtos。** 它不是 Arduino / ESP-IDF 库；若你的项目跑在其它框架上，不能直接拿来用。
- **⚠️ 基本停更。** 代码最后推送停在 **2016-06-06**（创建后 3 天），此后近十年无新提交；README 只有 3 行、无文档。
- **⚠️ 极简到近乎没有说明。** 源码仅两个文件，无测试、无 Release、无示例（示例在另一个 demo 仓库）；上手前需自行读源码理解协议与接口。
- **⚠️ 默认分支是 `master`（不是 `main`）。**
- **⚠️ 需自备 ESP8266 与红外发射硬件。**
- **⚠️ 本笔记只读 README / LICENSE / 文件清单与元数据，未 clone、未编译、未烧录、未接硬件**；Star / Fork / Issue / 贡献者等数字为 2026-11-27 快照，会随时间变化。

## 什么时候会再看

- 在 **esp-open-rtos** 上要给美的空调做红外控制、想找现成组件时；
- 想对照"**极简、单一用途的老库**"与"**通用多协议、长期维护的大库（IRremoteESP8266）**"两种做法时；
- 需要一份"**同一品牌（美的）空调红外控制**"的另一种实现样本时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [IRremoteESP8266](IRremoteESP8266-ESP8266与ESP32的红外收发库.md)：那是**通用、活跃、支持上百种协议的红外收发库**（Arduino / PlatformIO 生态）；本篇是**单一品牌（美的）空调、面向 esp-open-rtos 的小库**——一个在"广度与维护度"这端、一个在"专一与极简"那端。
- [Midea-AC-IR-Protocol-Decode](Midea-AC-IR-Protocol-Decode-美的空调红外协议逆向文档.md)：那是**某款美的空调的协议逆向文档**；本篇是**已封装成库的美的空调红外实现**，两者可对照"手工逆向记录"与"现成组件"两种形态。
- [lirc-remotes](lirc-remotes-LIRC红外遥控码数据库.md)：那是**遥控码数据库**；本篇是**把美的空调红外指令发出去的库**，可对照"码值素材"与"运行时实现"。
- [zigbee2mqtt](zigbee2mqtt-把Zigbee设备桥接到MQTT的开源网关.md)：那是**把 Zigbee 设备桥进 MQTT / Home Assistant 的网关**；本篇走**红外单向下发**控制空调，可对照把家电接进自建控制的两种协议路径。
- [MugglesWand：给麻瓜的 ESP32-S3 手势识别魔杖](MugglesWand-给麻瓜的ESP32-S3手势识别魔杖.md)：那是**自造 ESP 硬件接 Home Assistant**；本篇是**ESP8266 上的红外控制库**，同属"用 ESP 板 DIY 智能家居控制"，可对照"传感输入"与"红外输出"。

## 参考来源

- 项目仓库与 README：https://github.com/sheinz/esp-midea-ir ；README 原始文件：https://raw.githubusercontent.com/sheinz/esp-midea-ir/master/README.md
- 参考 demo 仓库：https://github.com/sheinz/esp-midea-ir-demo
- 许可证（MIT）：https://raw.githubusercontent.com/sheinz/esp-midea-ir/master/LICENSE
- 元数据 / Release / 文件清单（ungh.cc 镜像）：https://ungh.cc/repos/sheinz/esp-midea-ir 、https://ungh.cc/repos/sheinz/esp-midea-ir/releases 、https://ungh.cc/repos/sheinz/esp-midea-ir/files/master
- 徽章（许可 / Star / Fork / Issue / 贡献者 / 主语言 / 创建时间）：https://img.shields.io/github/license/sheinz/esp-midea-ir.json 等

以上信息核验于 2026-11-27。未 clone / 未编译 / 未安装 / 未运行。
