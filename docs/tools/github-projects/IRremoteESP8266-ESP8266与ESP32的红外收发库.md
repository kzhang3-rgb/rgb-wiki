# IRremoteESP8266：在 ESP8266 / ESP32 上收发红外信号的协议库

> 记录这个几乎"自带一块红外收发能力"的 ESP 库：自述在 **ESP8266 / ESP32** 上用 Arduino 框架**发送与接收**红外（IR）信号、支持多种协议、基于 Ken Shirriff 的 Arduino-IRremote。第一句先记三件事：**它是"红外比特流收发"的底层库，不绑定任何具体设备或品牌**；**支持协议非常多（`SupportedProtocols.md` 表格约 135 条协议 / 设备条目）**；**许可证是 LGPL-2.1（弱 copyleft），默认分支是 `master`**。

- 状态：草稿
- 最近核验：2026-11-27（阅读 `master` 分支 `README.md`、`SupportedProtocols.md`、`LICENSE.txt`、文件清单（1877 项）、ungh.cc / shields.io 元数据与 Release 列表；**未 clone、未编译、未烧录、未接任何红外收发元件或开发板**）
- 适用范围：需要一块 **ESP8266 或 ESP32** 开发板、**940nm 红外发射 LED / 红外接收模块**（如 TSOP17/22/24/36/38/44/48 系列解调器）与 **Arduino 框架**；库按 Arduino 库形式分发（Arduino IDE / PlatformIO）

## 核心结论

**项目自述（事实）**：描述为 `Infrared remote library for ESP8266/ESP32: send and receive infrared signals with multiple protocols. Based on: https://github.com/shirriff/Arduino-IRremote/`。README 开篇即"让您用常见 940nm 红外 LED 与常见红外接收模块，在 ESP8266 或 ESP32 上**发送 _和_ 接收**红外信号"（走 Arduino 框架）。README 另说明：本库面向**家电（尤其空调）及其它设备的红外信号解码与编码**；支持协议与设备清单见 `SupportedProtocols.md`；本库最初源自 **Ken Shirriff** 的 `Arduino-IRremote`，v2.0 起几乎被"针对 ESP8266 的资源重新写过"。

**四个最该记住的点：**

1. **它是"编解码红外比特流"的通用库，不是某台设备的驱动。** 它提供 `IRsend`（发送）/ `IRrecv`（接收解码）等类，把红外脉冲编解成"协议 + 数据"；**具体某台设备支不支持，取决于 `SupportedProtocols.md` 里有没有对应协议**。
2. **支持协议极多。** README 指向的 `SupportedProtocols.md`（由 `tools/scrape_supported_devices.py` 生成，标注最后生成于 2026-01-02）是一张"协议 / 品牌 / 型号 / 是否支持空调"的大表，含表头在内共 **137 行表格**（即约 **135 条协议 / 设备条目**），其中相当一部分是各家**空调**。
3. **许可证是 LGPL-2.1（弱 copyleft），不是 MIT / GPL。** 作为库被别的程序链接使用通常无碍，但**修改库本体再做分发**要遵守 LGPL 的条款。
4. **它有明确的版本破坏性变更历史。** README 专门写了"从 v2.0 升级"和"从 v2.5 升级"：v2.0 起用法有变化；v2.5 起把 `#define` 常量改成 C++ `const`（命名改为 `kConstantName` 风格），**旧代码可能编不过**（旧名做了有限别名兼容）。

**我的判断（未经实测）**：这是**红外遥控领域最主流的 ESP 端基础库之一**——10 年历史、3,600+ Star、130+ 贡献者，且把"支持哪些协议"做成了可核对的大表。**真正的价值在"广度"**：想做万能红外遥控/接收器（尤其空调），它往往就是起点；代价是**你得自备红外收发硬件**，且遇到表里没有的协议要自己抓码或去贡献。值得单独留意的是它**版本升级会出现破坏性变更**——升级前应读 `ReleaseNotes.md`。所有功能与描述**均照录 README / 元数据，我未 clone、未编译、未烧录**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [crankyoldgit/IRremoteESP8266](https://github.com/crankyoldgit/IRremoteESP8266) |
| 描述 | `Infrared remote library for ESP8266/ESP32: send and receive infrared signals with multiple protocols. Based on: https://github.com/shirriff/Arduino-IRremote/` |
| 官网 / 文档 | API 文档（Doxygen）：<https://crankyoldgit.github.io/IRremoteESP8266/doxygen/html/>；wiki（Troubleshooting / FAQ / Upgrading to v2.0） |
| 许可证 | **LGPL-2.1**（根 `LICENSE.txt`，GNU Lesser General Public License v2.1） |
| 主语言 | **C++ 94.8%**（shields.io `languages/top`，2026-11-27） |
| 技术栈 | **C++** · **Arduino 框架**（ESP8266 / ESP32）· **PlatformIO**（`platformio.ini`）· **Doxygen**（文档）· Python（`tools/`、`python/` 下的生成与辅助脚本） |
| 关注度 | **3,672 Star / 951 Fork / 99 关注**（ungh.cc，2026-11-27）；shields 报 3.7k Star / 955 Fork |
| 开放 Issue / 贡献者 | **89 开放 Issue**、**131 贡献者**（shields.io，2026-11-27） |
| 维护状态 | **2015-06-07 创建**；`pushedAt` 2026-08-23、`updatedAt` 2026-11-19（ungh）；**长期活跃，但发版节奏明显放缓**（最新 Release 为 2026-01-02） |
| 默认分支 | **`master`** |
| 发行版 | **≥30 Release**（达 ungh 30 条上限，按下界看待；最新 `v2.9.0` 2026-01-02；前序 `v2.8.6` 2023-07-28、`v2.8.5` 2023-05-08、`v2.8.4` 2022-09-18 …） |
| 体积 | **1,877 文件**（ungh 文件清单，属下界） |
| 仓库根目录要点 | `README.md`（另有德 / 法 / 荷译本 `README_de.md` / `README_fr.md` / `README_nl.md`）、**`LICENSE.txt`**、**`SupportedProtocols.md`**、`ReleaseNotes.md`、`SECURITY.md`、`keywords.txt`、`library.json`、`library.properties`、`platformio.ini`、`Doxyfile`、`CPPLINT.cfg`、`pylintrc`、`.style.yapf`；目录 `src/`、`examples/`、`test/`、`tools/`、`python/`、`docs/`、`assets/` |

## 功能与形态

- **形态**：一个 **Arduino / PlatformIO 库**（`library.properties` / `library.json` / `platformio.ini`），核心在 `src/`，示例在 `examples/`，测试在 `test/`；`docs/` 下打包了 Doxygen 生成的 HTML API 文档。
- **能力**：对外提供红外**发送**与**接收解码**两类能力（`IRsend` / `IRrecv` 等类），把红外脉冲编解为"协议 + 数据"，覆盖空调、电视、音响等大量设备协议；`SupportedProtocols.md` 是可核对的支持清单（生成于 2026-01-02 的 137 行表格，约 135 条条目）。
- **来源与演进**：最初源自 Ken Shirriff 的 `Arduino-IRremote`（Mark Szabo 改 `IRsend` 上 ESP8266、Sebastien Warin 做接收解码 `IRrecv`）；**v2.0 起针对 ESP8266 重写**；**v2.5 起常量由 `#define` 改为 C++ `const`（`kConstantName`）**。
- **典型用途（README 自述方向）**：用 ESP8266 / ESP32 自制红外遥控或接收器，控制空调等设备。

## 使用前需要注意

- **⚠️ 它不是"装上就用"的纯软件，前提是红外硬件。** 你需要**一块 ESP8266 / ESP32 开发板**与**红外发射 LED / 接收模块**（如 940nm LED、TSOP 系列解调器）。接线、载波与供电细节需先核对文档，否则"发得出去、收得回来"这一步就过不去。
- **⚠️ 授权是 LGPL-2.1（弱 copyleft）。** 作为库被链接使用通常无碍，但**修改库本体并再分发**需遵守 LGPL 条款；若要把库代码并入闭源产品，需另做评估。
- **⚠️ 默认分支是 `master`（不是 `main`）。** 抓取 README / 文件清单时需按 `master` 取。
- **⚠️ 升级会有破坏性变更。** v2.0 改过用法，v2.5 把 `#define` 改成 `const`（`kConstantName`），旧代码可能编不过；**升级前先读 `ReleaseNotes.md` 与对应 wiki 升级页**。
- **⚠️ 它是"收发比特流"的库，不负责设备语义。** 想知道"我的设备支不支持"，应查 `SupportedProtocols.md`；表里没有的协议，需要自己抓码并（可选）向项目贡献。
- **⚠️ 发版节奏已放缓。** 最新 Release 是 2026-01-02 的 `v2.9.0`，而 89 个开放 Issue 仍在；对"长期未更新的协议适配"要有预期。
- **⚠️ 本笔记只读 README / SupportedProtocols / LICENSE / 元数据，未 clone、未编译、未烧录、未接硬件**；Star / Fork / Issue / 贡献者等数字为 2026-11-27 快照，会随时间变化。

## 什么时候会再看

- 想用 **ESP8266 / ESP32 自制红外遥控器或红外接收器**、尤其要控制多种品牌家电 / 空调时；
- 想参考"**一个长期维护的红外协议库如何组织上百种协议**"（表驱动 + 生成支持清单 + Doxygen 文档）时；
- 需要核对"**某品牌 / 某型号空调是否有现成红外协议实现**"时（先查 `SupportedProtocols.md`）。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [Midea-AC-IR-Protocol-Decode](Midea-AC-IR-Protocol-Decode-美的空调红外协议逆向文档.md)：那是一份**针对某款美的空调遥控器的协议逆向文档**，其 README 明确把本库列为"使逆向成为可能的开源工具"之一；本篇是**通用的红外收发基础库**——一个提供能力、一个记录某台设备的协议细节，属上下游关系。
- [esp-midea-ir](esp-midea-ir-ESP8266的美的空调红外控制库.md)：那是**另一套面向美的空调、跑在 ESP8266 上的红外库**（走 esp-open-rtos）；与本篇可对照"**通用多协议库**"与"**单一品牌专用小库**"两种做法。
- [lirc-remotes](lirc-remotes-LIRC红外遥控码数据库.md)：那是**遥控码的数据库**（LIRC 配置转成的 XML 码表），可以理解为"协议 / 码值的原始素材库"；本篇是"在 ESP 上把码值收发出去的运行时库"，两者是数据与运行时的关系。
- [zigbee2mqtt](zigbee2mqtt-把Zigbee设备桥接到MQTT的开源网关.md)：那是**把 Zigbee 设备桥进 MQTT / Home Assistant 的网关**；本篇是**用 ESP 直接发红外以控制空调等设备**。可对照"用现成 Zigbee 协议"与"用红外单向下发指令"两种把家电接进智能家居的路径。
- [MugglesWand：给麻瓜的 ESP32-S3 手势识别魔杖](MugglesWand-给麻瓜的ESP32-S3手势识别魔杖.md)：那是**自造的 ESP32-S3 手势识别硬件**（MQTT 自动发现接 Home Assistant）；本篇提供**红外收发能力**，两者同属"用 ESP 板 DIY 智能家居硬件"，可对照"传感输入"与"红外输出"两种角色。

## 参考来源

- 项目仓库与 README：https://github.com/crankyoldgit/IRremoteESP8266 ；README 原始文件：https://raw.githubusercontent.com/crankyoldgit/IRremoteESP8266/master/README.md
- 支持协议清单：https://raw.githubusercontent.com/crankyoldgit/IRremoteESP8266/master/SupportedProtocols.md
- API 文档（Doxygen）：https://crankyoldgit.github.io/IRremoteESP8266/doxygen/html/
- 许可证（LGPL-2.1）：https://raw.githubusercontent.com/crankyoldgit/IRremoteESP8266/master/LICENSE.txt
- 元数据 / Release / 文件清单（ungh.cc 镜像）：https://ungh.cc/repos/crankyoldgit/IRremoteESP8266 、https://ungh.cc/repos/crankyoldgit/IRremoteESP8266/releases 、https://ungh.cc/repos/crankyoldgit/IRremoteESP8266/files/master
- 徽章（许可 / Star / Fork / Issue / 贡献者 / 主语言 / 创建时间）：https://img.shields.io/github/license/crankyoldgit/IRremoteESP8266.json 等
- 上游来源：https://github.com/shirriff/Arduino-IRremote/

以上信息核验于 2026-11-27。未 clone / 未编译 / 未安装 / 未运行。
