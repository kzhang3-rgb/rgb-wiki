# inswift-eth：Inswift Zigbee 3.0 PoE 以太网 USB 适配器固件

> `Inswift-dev/inswift-eth` 是 Inswift Zigbee 3.0 PoE 以太网/USB 适配器的固件集合：ESP32 负责以太网/转换，射频侧支持 TI CC2652P/P7 与 Silicon Labs EFR32MG21/24，可在 LAN/USB/WiFi 上承载 Zigbee。仓库是二进制 `.bin` 为主（55 个）、仅有 6 个预发布，无 LICENSE；刷错硬件或变体可能变砖。

- 状态：草稿
- 最近核验：2026-12-29（读 `main` 分支 `README.md` 前段（4,166 字符）、ungh 文件清单（80 项）、Release 与元数据；**未下载固件、未连接或刷写任何 PoE Zigbee 适配器、未验证 Home Assistant/Z2M/ZHA 兼容性**）
- 适用范围：README 标题为 Inswift Zigbee 3.0 PoE Ethernet USB Adapter Firmware，支持 Zigbee over LAN/USB/WiFi；具体硬件版本/子型号需按仓库目录与 README 对应

## 核心结论

- **它是什么**：`Inswift-dev/inswift-eth` 提供 Inswift Zigbee 3.0 PoE 以太网 USB 适配器的固件；README 称使用 **ESP32 + TI CC2652P/P7 或 Silicon Labs EFR32MG21/24**，支持 **Zigbee over LAN、USB、WiFi**，适合把 Zigbee 协调器接入网络/主机。
- **硬件分层与定位**：README 给出性能排序 EFR32MG24 > EFR32MG21 > CC2652P7 > CC2652P，兼容性排序 CC2652P > EFR32MG24 > EFR32MG21 > CC2652P7（原文一处误写 CC2562P）；MG24 支持 Matter/Thread 等多协议、Secure Vault 与 AI/ML 加速，CC2652P 系主打稳定 zigbee 适配（Zigbee2MQTT/ZHA 的 `adapter: zstack`）。
- **芯片参数（README 自述）**：CC2652P 48MHz Cortex-M4/88KB RAM、理论 200 设备、-105dBm/+20dBm；CC2652P7 同处理器、152KB RAM、支持 MTD 等；MG21 80MHz Cortex-M33/64KB RAM、20dBm/-104.3dBm、原生 Zigbee+Bluetooth；MG24 78MHz M33/256KB RAM、AI/ML 加速、Matter/Thread、-105.4dBm/19.5dBm。参数为 README 自述，未查证。
- **热度与发布**：ungh **25 Star / 5 Fork / 1 关注**；shields **25 / 5 Fork / 1 open Issue / 3 contributors / license not specified / 顶层语言 78.7%**；创建 2025-08-07，2026-12-27 元数据更新，2026-10-22 最后推送；**80 项文件**（`.bin` 55、`.md` 15、`.py` 3、`.yaml` 2、`.mp4` 2、`.cpp` 1、`.h` 1、`.json` 1），`ti-cc2652/` 53、`esphome/` 17、`ZBM_USB_dongle/` 2、`media/` 2、`tasmota/` 2、`esp32-ETH-52P/` 1、`esp32-ETH-MG24/` 1；**6 个 Release，均为 prerelease**，最新 `v2026.02.09`（2026-02-10，3 个附件约 0.39/3.08/1.30 MB），此前 v2025.11.22、v1.1.0（2025-11-08）。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [Inswift-dev/inswift-eth](https://github.com/Inswift-dev/inswift-eth) |
| GitHub 描述 | （无描述） |
| 许可 | **仓库无 `LICENSE` 文件，shields 显示 `not specified`**（固件再分发/商用前需确认；文中引用的第三方代码/固件另有许可） |
| 主语言 | shields 顶层语言 78.7%（未显示名称）；文件以 `.bin` 55 为主，源码/配置仅 `.py` 3、`.cpp` 1、`.h` 1、`.yaml` 2 |
| 统计（ungh） | **25 Star / 5 Fork / 1 关注**；shields：**25 Star / 5 Fork / 1 open Issue / 3 contributors** |
| 创建 / 更新 / 推送 | **2025-08-07T15:13:56Z / 2026-12-27T08:13:59Z / 2026-10-22T02:09:44Z** |
| 默认分支 / Release | `main`；**6 个 Release（全部 prerelease）**，最新 `v2026.02.09`（2026-02-10）；v2025.11.22、v1.1.0 在前 |
| 文件清单 | **80 项（ungh 下界）**：`ti-cc2652/`（53）、`esphome/`（17）、`ZBM_USB_dongle/`（2）、`media/`（2）、`tasmota/`（2）、根目录 1、`docs/` 1、`esp32-ETH-52P/` 1、`esp32-ETH-MG24/` 1；另 `.bin` 55、`.md` 15、`.py` 3、`.yaml` 2、`.mp4` 2 |

## 功能与形态

**（一）ESP32 + 射频模块的桥接固件。** 由 ESP32 承担以太网/USB/WiFi 网络与主机通信、TI/Silicon Labs 芯片运行 Zigbee 协议栈；目录里 `esp32-ETH-52P`、`esp32-ETH-MG24`、`ZBM_USB_dongle`、`ti-cc2652`、`esphome`、`tasmota` 对应不同硬件/固件方案。仓库并非单一应用源码树，而是多硬件固件与配置/工具合集（`.bin` 55）。

**（二）面向 Zigbee2MQTT / ZHA 的适配。** README 对 CC2652P/P7 明确写需配置 `adapter: zstack`，并在 Zigbee2MQTT/ZHA 得到完全支持（作者自述）；MG21/MG24 主打多协议网关/更强制程与射频。PoE 以太网供电 + 网络承载 Zigbee 意味着协调器可放弱电箱/远端，通过 LAN 连接 Home Assistant 等主机。

**（三）LED 状态与硬件文档。** README 有 Balloon 图、SOC 参数表、LED 状态状态表（BLUE 工作模式/zigbee USB、GREEN zigbee 网络、RED 网络链路、Cyan 启动中、Blue 常亮 USB-ZigBee 模式等）以及 `media/` 实拍/演示 mp4、`docs/` 文档；这些说明它是 DIY/硬件适配器固件，刷写前需对照板卡与芯片变体。

**（四）预发布节奏。** 6 个 Release 全部标 prerelease，日期跨越 2025-11 到 2026-02（最新 v2026.02.09），最后 push 2026-10-22；仓库可能随时修改但未发稳定版，适配的 ESP32/CC2652/MG21/MG24 固件版本与硬件批次必须一一对应。

## 使用前需要注意

- **⚠️ 刷错固件可能变砖/失去 PoE 网络**：仓库按 ESP32 + TI/Silicon Labs 多平台、多型号组织，不同板卡/射频芯片/Flash 需对应镜像。没有独立硬件鉴定/恢复工具时不要盲刷；先确认板卡丝印、芯片、分区与官方刷写说明。
- **⚠️ 无 LICENSE**：仓库无许可证文件，公开可读不等于可自由再分发、改作或商用；若计划在产品/服务中集成，需确认固件与所含 ESPHome/Tasmota/第三方代码的授权与开源义务。
- **⚠️ 只有预发布与少量源码**：55 个 `.bin`、源码只有 3 个 Python + 1 个 C++/头文件，核心闭源/预编译成分重；3 贡献者、25 Star、1 open Issue、6 个预发布，遇到问题难排障。README 自身也有芯片名/排序笔误（CC2562P、CC652P7）。
- **⚠️ 网络暴露面**：Zigbee over LAN/WiFi 把协调器暴露在局域网，需隔离 IoT VLAN、限制可访问主机与端口；不要直接映射到公网。PoE 供电异常/固件 OTA 失败会影响智能家居控制。
- **⚠️ 参数与兼容性均未验证**：200 设备、覆盖/灵敏度/发射功率、Zigbee2MQTT/ZHA 完全支持均为 README 自述；不同固件、主机适配器选项与真实稳定性未测。
- **⚠️ 未实测**：未下载任何 `.bin`、未刷写/连接硬件、未验证 Matter/Thread、PoE 或 Home Assistant 集成。

## 什么时候会再看

- 拥有 Inswift Zigbee 3.0 PoE 适配器，需选择对应 CC2652P/P7、MG21/MG24 固件或查 LED/刷写资料时。
- 研究“ESP32 网络桥 + TI/Silicon Labs Zigbee 射频 + PoE”的智能家居协调器方案时。
- 评估多协议 Zigbee 网关的硬件选型、固件供应链与预发布风险时。

## 相关笔记

- [返回 GitHub 项目收藏索引](README.md)

## 参考来源

- [Inswift-dev/inswift-eth（GitHub）](https://github.com/Inswift-dev/inswift-eth)
- [项目 README](https://github.com/Inswift-dev/inswift-eth/blob/main/README.md)
- [ungh.cc 仓库元数据](https://ungh.cc/repos/Inswift-dev/inswift-eth)

> 核验说明：以上基于 2026-12-29 的 README 前段、文件清单、Release 与 ungh / shields 快照；未下载或刷写固件，兼容性、性能、许可与硬件安全均未验证。
