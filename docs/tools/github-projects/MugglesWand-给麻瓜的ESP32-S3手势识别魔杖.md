# MugglesWand：给麻瓜的 ESP32-S3 手势识别魔杖（哈利波特初代魔杖外壳 + 端侧 TinyML）

> 记录一个把"哈利波特初代魔杖外观"做成可复刻硬件、并在 ESP32-S3 上跑 13 分类手势模型的个人项目：**六轴 IMU + 端侧 TinyML + Wi-Fi / BLE / ESP-NOW**，可接 Home Assistant；值得记的是**端侧手势识别 + 深度睡眠功耗取舍**这类做法，也要记住**它依赖 Git submodule（clone 需 `--recurse-submodules`）**、**默认 Web 界面 AP 密码是固定值**，以及 **shields 的语言口径 99.3% html 严重失真**。

- 状态：草稿
- 最近核验：2026-11-24（阅读默认分支 `main` 上的 `README.md` 全文与文件清单、`LICENSE`、Release 列表，用 ungh.cc 与 shields.io 取元数据；**未 clone、未接硬件、未烧录固件、未运行上位机、未审计源码**）
- 适用范围：**DIY 硬件项目**——需要自备 ESP32-S3 开发板、`ICM42670P` 六轴 IMU、3D 打印外壳与电池；固件用 Git submodule 组织，**克隆必须带 `--recurse-submodules`**

## 核心结论

**事实：它是一个"可复刻的魔杖"，不是纯软件。** README 自述以"哈利波特初代魔杖"为造型，硬件核心是 **ESP32-S3 + `ICM42670P` 六轴 IMU**，在**端侧**跑一个 **13 分类的手势识别 TinyML 模型**，把挥杖动作翻译成指令。对外连接方式有 **Wi-Fi、BLE、ESP-NOW** 三种，并支持接入 **Home Assistant**（走 MQTT 自动发现）。

**事实：它把"手势"与"动作"解耦成映射表。** 项目内置一张**默认手势映射表**，把识别出的手势绑到不同出口：`ha hello_homeassistant`（点亮/联动 Home Assistant）、`espnow`、`ble_keyboard`、`ble_mouse`、`ble_knob`（当旋钮）、`lumos`（点亮类）、`pov`（光绘）等。**同一套手势可以换成不同输出**，这是它设计上最值得记的一点。

**事实：它在功耗上做了具体取舍。** README 给出**静置 1 分钟进入 DeepSleep** 的策略，并给出实测电流约 **25 μA**、据此推算**理论待机约 1.8 年**。**注意这是作者自述的实测量级，本笔记未复现**。

**事实：手势特征做了"握持角度无关"处理。** README 说明识别特征不依赖持杖的绝对角度（握法 / 朝向变化时仍可用）。

**判断：它是"硬件 + 端侧模型"的完整范例，阅读价值主要在三处。** ① **端侧 TinyML 的特征工程**（如何让手势识别不绑定固定握持角度）；② **低功耗状态机**（把重力感应用于唤醒、静置即睡）；③ **"识别 → 出口"映射的软件结构**（蓝牙键盘 / 鼠标 / 旋钮 / ESP-NOW / MQTT 五类出口共用一套手势）。**需要额外警惕的是三点**：① 仓库用 **Git submodule** 组织固件，**普通 clone 拿到的是不完整源码**；② 配套 Web 图形界面**默认 AP 名 `Muggles' Wand`、密码是固定值 `12345678`**，属硬编码默认值；③ shields 的 `languages/top` 报 **html 99.3%**，**明显口径失真**（仓库主体是硬件资料、固件与文档，含 `复刻指南.pdf`），不能当"这是一个网页项目"看。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [zou-shui/MugglesWand](https://github.com/zou-shui/MugglesWand) |
| 许可证 | **MIT**（根目录 `LICENSE`） |
| 主语言 | shields.io 报 **html 99.3%**（**口径失真**：仓库主体为硬件资料 / 固件 / 文档，含 `复刻指南.pdf`，不应据此判断技术栈） |
| 关注度 | **158 Star / 22 Fork / 2 关注 / 0 个开放 Issue / 1 位贡献者**（2026-11-24；ungh.cc 与 shields.io 两源一致） |
| 维护状态 | **2026-09-29 创建**；`pushedAt` **2026-11-11**（核验时未在近两周内更新）；默认分支 `main` |
| 发行版 | ungh 返回 **0 条 Release**（**无成品固件发布**，需自行编译烧录） |
| 仓库文件 | `main` **77 项**（ungh.cc 文件清单，**可能不完整，仅作下界**）；根目录可见 `.gitmodules` / `LICENSE` / `README.md` / `复刻指南.pdf` |
| 配套材料 | 上位机程序 + Web 图形界面（AP `Muggles' Wand` / 默认密码 `12345678` / `192.168.4.1`）；光绘工具 POVTool；`复刻指南.pdf` |

## 功能与形态

- **硬件**：ESP32-S3 主控 + `ICM42670P` 六轴 IMU（加速度 + 陀螺仪）；3D 打印的"初代魔杖"外壳。
- **端侧手势识别**：13 分类 TinyML 模型在 ESP32-S3 上本地推理；特征做**握持角度无关**处理。
- **连接与联动**：Wi-Fi / BLE / ESP-NOW 三种通道；可接入 **Home Assistant**（MQTT 自动发现）。
- **默认手势映射**（部分）：`ha hello_homeassistant`、`espnow`、`ble_keyboard`、`ble_mouse`、`ble_knob`、`lumos`、`pov` 等。
- **功耗**：静置 1 分钟进入 DeepSleep；README 自述实测约 **25 μA**、推算理论待机约 **1.8 年**。
- **配套上位机**：Web 图形界面用于配置 / 调试（AP 模式，地址 `192.168.4.1`）；另有光绘 POVTool。

## 使用前需要注意

- **⚠️ 硬件自备、DIY 成本**：需要 ESP32-S3 开发板、`ICM42670P` IMU、3D 打印外壳与电池；**不是"下载即用"的软件**。
- **⚠️ 依赖 Git submodule**：固件用 submodule 组织，**普通 `git clone` 拿不到完整源码**，必须 `git clone --recurse-submodules`；README 亦有说明。
- **⚠️ Web 界面默认凭据为固定值**：AP 名 `Muggles' Wand`、**密码 `12345678`**、地址 `192.168.4.1`。**这是硬编码的默认值**，若在公开环境使用需自行更改。
- **⚠️ 无成品 Release**：0 条 Release，**无预编译固件**，需自行搭建工具链编译烧录。
- **⚠️ 语言口径失真**：shields 报 html 99.3%，**不能据此判断这是一个网页项目**；仓库主体是硬件资料、固件与文档。
- **⚠️ 功耗数字未经复现**：25 μA / 1.8 年为 README 自述量级，**本笔记未实测**。
- **⚠️ 单人项目**：**1 位贡献者 / 0 个开放 Issue**；pushed 距今已有一段时间，**更新节奏需自行观察**。
- **本笔记未做任何实测**：未 clone、未接硬件、未烧录、未运行上位机、未审计源码；所有功能与数字均取自 README 与第三方元数据，**未独立验证**。

## 什么时候会再看

- 想参考"**端侧 TinyML 手势识别 + 角度无关特征工程**"的实现时。
- 想参考"**把识别结果与输出出口（BLE 键鼠 / 旋钮 / ESP-NOW / MQTT）解耦成映射表**"的软件结构时。
- 想参考"**用 IMU 静置判据做 DeepSleep、把功耗压到 μA 级**"的低功耗状态机时。
- 想参考"**DIY 硬件仓库用 Git submodule 组织固件、并附 PDF 复刻指南**"的工程做法时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同为 ESP32 / 端侧硬件项目**：[xiaozhi-esp32：基于 MCP 的 ESP32 语音聊天机器人](xiaozhi-esp32-基于MCP的ESP32语音聊天机器人.md)——那是**语音对话**取向的 ESP32 项目；本篇是**手势识别 + DIY 硬件**取向。可对照"端侧推理 + 外设连接"的两种落法。
- **同接 Home Assistant / MQTT**：[ha-mcp：让 AI 助手配置与自动化 Home Assistant 的 MCP 服务器](ha-mcp-让AI助手配置与自动化HomeAssistant的MCP服务器.md)、[zigbee2mqtt：把 Zigbee 设备桥接到 MQTT 的开源网关](zigbee2mqtt-把Zigbee设备桥接到MQTT的开源网关.md)——本篇把魔杖当作一个 MQTT 设备接进 HA，可与这两篇对照"设备如何进入智能家居总线"。
- **同为给旧硬件 / 外设加新能力的 ESP32-S3 项目**：[esp32-usb-to-airprint：用 ESP32-S3 给旧打印机加 AirPrint 与 AirScan](esp32-usb-to-airprint-用ESP32-S3给旧打印机加AirPrint与AirScan.md)——可对照两篇对 ESP32-S3 外设与协议栈的不同用法。
- **同用 ESP 板做智能家居硬件（红外方向）**：[IRremoteESP8266](IRremoteESP8266-ESP8266与ESP32的红外收发库.md)（ESP 上收发红外的基础库）、[esp-midea-ir](esp-midea-ir-ESP8266的美的空调红外控制库.md)（美的空调红外库）、[Midea-AC-IR-Protocol-Decode](Midea-AC-IR-Protocol-Decode-美的空调红外协议逆向文档.md)（某款美的空调协议逆向）与 [lirc-remotes](lirc-remotes-LIRC红外遥控码数据库.md)（遥控码数据库，`xml` 分支）——本篇是**手势输入 → MQTT 接 HA**，那几篇是**红外输出 / 码值**，可对照 ESP 板在智能家居 DIY 里的两种角色。

## 参考来源

- 仓库主页与 `README.md`（`main` 分支，核验日期 2026-11-24）：https://github.com/zou-shui/MugglesWand
- 许可：根目录 `LICENSE`（MIT）
- 文件清单与元数据（Star / Fork / 关注 / Issue / 贡献者 / 创建与推送时间 / 默认分支 / Release 列表 / 文件清单）：ungh.cc 的 `repos` / `releases` / `files` 接口与 shields.io 徽章，均于 2026-11-24 核验

以上信息核验于 2026-11-24：仓库内容、Star 数与 Release 列表可能变化。**未 clone、未接硬件、未烧录固件、未运行上位机、未审计源码**；文中所有功能与数字均为 README 与第三方元数据自述，本笔记未独立验证。
