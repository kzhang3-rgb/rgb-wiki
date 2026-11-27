# zigbee2mqtt：把 Zigbee 设备桥接到 MQTT 的开源网关

> 记录这个把 Zigbee 设备接进 MQTT、从而摆脱各家厂商专有网关的项目：自述用 MQTT 桥接并控制 Zigbee 设备、**GPL-3.0**、TypeScript 97.8%。第一句先记三件事：**它不是"装上就用"的纯软件——需要自备 Zigbee 适配器（协调器）+ 一个 MQTT broker**；**它由三个各自独立开发的仓库组成（zigbee2mqtt + zigbee-herdsman + zigbee-herdsman-converters）**；**默认分支是 `master`、许可证是 GPLv3（强 copyleft）**。

- 状态：草稿
- 最近核验：2026-11-24（阅读 `master` 分支 `README.md`、`LICENSE`、`AI_POLICY.md`、`AGENTS.md`、文件清单（147 项）、ungh.cc / shields.io 元数据与 Release 列表；**未 clone、未 `pnpm install`、未运行、未接任何 Zigbee 设备或 MQTT broker**）
- 适用范围：需要一台 **Zigbee 适配器（协调器，如 CC2652 / CC2531 / SkyConnect / SMLIGHT 等）** 与一个 **MQTT broker（如 Mosquitto）**；运行环境为 **Node.js**（官方文档另给 Docker / 裸机 / HA Add-on 等安装方式）

## 核心结论

**项目自述（事实）**：描述为 `Zigbee 🐝 to MQTT bridge 🌉, get rid of your proprietary Zigbee bridges 🔨`。一句话——**用 MQTT 桥接并控制 Zigbee 设备，从而不再依赖厂商的专有网关**；README 进一步强调"把事件桥接出来，让你用**任意**智能家居基础设施集成 Zigbee 设备"（因为它走的是通用 MQTT，而非某个平台的私有协议）。

**四个最该记住的点：**

1. **它是三层架构中的"最上层"，不是一个单体。** README 明确说 Zigbee2MQTT 由**三个各自独立开发的仓库**组成：`zigbee-herdsman`（连适配器、管 Zigbee 通信，向上暴露 API）、`zigbee-herdsman-converters`（把**具体设备型号**映射到它支持的 Zigbee cluster）、`zigbee2mqtt`（驱动 herdsman，把 Zigbee 消息映射成 MQTT 消息，并维护系统状态）。**设备支持列表在 `zigbee-herdsman-converters`，不在本仓库。**
2. **状态存在一个 `database.db` 文件里。** README 说明它用 `database.db`（**带 JSON 数据库的文本文件**）记录已连接设备及其能力——**既意味着状态明文可读可改，也意味着备份/迁移就是处理这个文件**。
3. **它刻意"平台中立"，靠 MQTT 接入各家。** README 点名的集成有 **Home Assistant（官方 Add-on）**、Homey、Domoticz、Gladys Assistant、ioBroker；Web 前端另有 `zigbee2mqtt-frontend` 与 `zigbee2mqtt-windfront` 两个独立项目。
4. **对一个如此成熟的项目，它的"使用门槛"主要在硬件与运维，而不是代码。** 支持设备列表很广（小米、IKEA、Philips、OSRAM 等），"新增设备支持也相对容易"——但**前提仍是你有一个 Zigbee 适配器和一个跑得起来的 MQTT broker**。

**我的判断（未经实测）**：这是一个**成熟、活跃、社区大**的自建智能家居"底座"——8 年历史、1.6 万 Star、460+ 贡献者、月度发版，且刻意用 MQTT 与平台解耦。**真正的取舍在运维侧**：它把你从"厂商云 + 专有网关"里解放出来，代价是**你得自己维护适配器、MQTT broker、网络与升级**。另一处值得单独标注的是它有 **`AI_POLICY.md`**（见下）——明确**"不允许使用自主智能体为本项目贡献"**——在越来越多用 Agent 提 PR 的当下，这是个少见的、写得很清楚的社区立场。所有功能与描述**均照录 README / 元数据，我未 clone、未安装、未运行**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [Koenkk/zigbee2mqtt](https://github.com/Koenkk/zigbee2mqtt) |
| 描述 | `Zigbee 🐝 to MQTT bridge 🌉, get rid of your proprietary Zigbee bridges 🔨` |
| 官网 / 文档 | <https://www.zigbee2mqtt.io/>（Getting started、Supported devices、Integrations 等均在文档站） |
| 许可证 | **GPL-3.0**（根 `LICENSE`，GPLv3 全文 35,141 字节） |
| 主语言 | **TypeScript 97.8%**（shields.io `languages/top`，2026-11-24） |
| 技术栈 | **TypeScript** · 运行时 **Node.js** · 包管理 **pnpm** · 测试 **Vitest** · 格式化/检查 **Biome**（据 `AGENTS.md`） |
| 关注度 | **15,843 Star / 2,061 Fork / 202 关注**（ungh.cc，2026-11-24）；shields 报 16k Star / 2.1k Fork |
| 开放 Issue / 贡献者 | **493 开放 Issue**、**461 贡献者**（shields.io，2026-11-24） |
| 维护状态 | **2018-04-08 创建**；`pushedAt` 2026-11-22、`updatedAt` 2026-11-24（ungh）；**活跃** |
| 默认分支 | **`master`** |
| 发行版 | **≥30 Release**（达 ungh 30 条上限，按下界看待；**月度发版节奏**，最新 `2.14.3` 2026-11-01；前序 `2.14.2` 2026-10-01、`2.14.1` 2026-09-03、`2.14.0` 2026-09-01、`2.13.0` 2026-08-01 …） |
| 体积 | **147 文件**（ungh 文件清单，属下界，且不含 `lib/` 等目录下的深层文件） |
| 仓库根目录要点 | `README.md`、`LICENSE`、**`AI_POLICY.md`**、**`AGENTS.md`**、`CONTRIBUTING.md`、`CODE_OF_CONDUCT.md`、`CHANGELOG.md`(378 KB)、`package.json`、`pnpm-lock.yaml`、`pnpm-workspace.yaml`、`biome.json`、`release-please-config.json`、`index.js`、`cli.js`、`update.sh`、`docker/Dockerfile` |

## 架构与集成

**三层架构（README 自述，自下而上）：**

| 层 | 仓库 | 职责 |
| --- | --- | --- |
| 适配器通信 | [Koenkk/zigbee-herdsman](https://github.com/Koenkk/zigbee-herdsman) | 连接协调器硬件、处理 Zigbee 通信，向上暴露 API（如对 TI 硬件走 zStack 监控与测试 API） |
| 设备映射 | [Koenkk/zigbee-herdsman-converters](https://github.com/Koenkk/zigbee-herdsman-converters) | 把**具体设备型号**映射到它支持的 Zigbee cluster；**设备支持列表在这里** |
| 桥接与状态 | **本仓库（zigbee2mqtt）** | 驱动 herdsman，把 Zigbee 消息映射为 MQTT 消息，并用 `database.db` 维护设备与能力状态 |

**代码结构（据 `AGENTS.md`）**：源码在 `lib/`，核心文件包括 `controller.ts`（主编排）、`eventBus.ts`（事件驱动通信）、`zigbee.ts`（Zigbee 网络管理，叠在 zigbee-herdsman 之上）、`mqtt.ts`（MQTT 客户端）、`state.ts`（状态）、`extension/`（扩展系统）、`model/`（Device / Group 领域模型）、`util/`、`types/`（含公开 MQTT API 的 `api.ts`）；测试在 `test/`，产物在 `dist/`，运行时数据在 `data/`。

**前端（独立仓库）**：[nurikk/zigbee2mqtt-frontend](https://github.com/nurikk/zigbee2mqtt-frontend)、[Nerivec/zigbee2mqtt-windfront](https://github.com/Nerivec/zigbee2mqtt-windfront)。

**主要集成（README 点名）**：**Home Assistant**（官方 Add-on [zigbee2mqtt/hassio-zigbee2mqtt](https://github.com/zigbee2mqtt/hassio-zigbee2mqtt)）、Homey、Domoticz、Gladys Assistant、ioBroker。

## 使用前需要注意

- **⚠️ 它不是"装上就用"的纯软件，前提是硬件 + broker。** 你需要**一个 Zigbee 适配器（协调器）**与**一个 MQTT broker**。硬件兼容性、固件与适配器型号需先按官方文档核对，否则"跑起来"这一步就过不去。
- **⚠️ 授权是 GPLv3（强 copyleft）。** 可自由使用与修改，但**分发衍生作品时须同样以 GPLv3 开源**；若要闭源商用需另做评估。
- **⚠️ 默认分支是 `master`（不是 `main`）。** 抓取 README / 文件清单时需按 `master` 取。
- **⚠️ 设备支持取决于上游 `zigbee-herdsman-converters`，不在本仓库。** 想知道"我的设备支不支持"，应查文档站的 Supported devices（或该 converters 仓库）；本仓库的 Issue 更多是运行与集成问题。
- **⚠️ 状态是明文文本文件（`database.db`）。** 这是"可读可改"的优点，也意味着**迁移、备份、误改**都会直接作用在它上面；共享或暴露该文件等于暴露设备与网络信息。
- **⚠️ 大项目 = 开放性 Issue 多、升级需跟节奏。** 493 个开放 Issue、460+ 贡献者、月度发版；Release Notes 也提示了**弃用 32 位平台**（Node.js 22 于 2027-04 EOL 后最低版本将到 v24，届时 32 位平台不再有官方构建，Docker 的 `linux/386`、`linux/arm/v6`、`linux/arm/v7` 镜像停更）。**升级前先读对应 Release Notes。**
- **⚠️ 仓库含 `AI_POLICY.md`（少见的明确 AI 贡献政策）。** 要点照录：**个人使用 AI 自由**；但**不允许用 AI 生成与维护者沟通的评论**、**不允许未经许可在 PR 上跑 agent/bot**、**不允许"自主智能体"为本项目贡献**（要求"人类在环、理解 AI 产出"）、**AI 辅助需在 PR 中披露**，并把 AI 辅助贡献按更高标准审视。仓库另有 `AGENTS.md`（面向编码 Agent 的工程约定）——说明它**允许受控的 AI 辅助开发，同时划了清晰的社区红线**。
- **⚠️ 本笔记只读 README / LICENSE / AI_POLICY / AGENTS / 元数据，未 clone、未运行**；Star / Fork / Issue / 贡献者等数字为 2026-11-24 快照，会随时间变化。

## 什么时候会再看

- 想**自建 Zigbee 网关**、用 MQTT 把 Zigbee 设备接进 Home Assistant 或其它智能家居系统时；
- 想参考"**用 MQTT 把硬件协议与上层平台解耦**"这一架构取舍的落地方式时；
- 想参考一份**写得清楚的 AI 贡献政策（`AI_POLICY.md`）**时——特别是"允许辅助、禁止自主 Agent、要求人类在环与披露"的边界写法。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [ha-mcp](ha-mcp-让AI助手配置与自动化HomeAssistant的MCP服务器.md)：那是**给 Home Assistant 接 MCP、让 AI 用自然语言改 HA 配置**的服务器；本篇是**把 Zigbee 设备桥进 HA（及其它平台）的底层网关**——一个在"设备接入层"、一个在"AI 操作层"，两者常出现在同一套 HA 自建方案里。
- [MugglesWand：给麻瓜的 ESP32-S3 手势识别魔杖](MugglesWand-给麻瓜的ESP32-S3手势识别魔杖.md)：那是一根**自造魔杖**，走 **MQTT 自动发现接 Home Assistant**；本篇是把**现成 Zigbee 设备**桥进 HA。可对照"**自造硬件直连**"与"**协议桥接地层网关**"两种把设备接进 HA 的做法。
- **同为「把家电接进自建控制」的另一条介质（红外）**：[IRremoteESP8266](IRremoteESP8266-ESP8266与ESP32的红外收发库.md)（ESP 上收发红外）、[lirc-remotes](lirc-remotes-LIRC红外遥控码数据库.md)（遥控码数据库）、[esp-midea-ir](esp-midea-ir-ESP8266的美的空调红外控制库.md) 与 [Midea-AC-IR-Protocol-Decode](Midea-AC-IR-Protocol-Decode-美的空调红外协议逆向文档.md)（美的空调红外）——本篇走 **Zigbee 协议桥接**，那几篇走**红外单向下发**，可对照把家电接入智能家居的两种介质。

## 参考来源

- 项目仓库与 README：https://github.com/Koenkk/zigbee2mqtt ；README 原始文件：https://raw.githubusercontent.com/Koenkk/zigbee2mqtt/master/README.md
- 官方文档站（Getting started / Supported devices / Integrations）：https://www.zigbee2mqtt.io/
- 许可证（GPL-3.0）：https://raw.githubusercontent.com/Koenkk/zigbee2mqtt/master/LICENSE
- AI 贡献政策：https://raw.githubusercontent.com/Koenkk/zigbee2mqtt/master/AI_POLICY.md
- 面向编码 Agent 的工程约定：https://raw.githubusercontent.com/Koenkk/zigbee2mqtt/master/AGENTS.md
- 上游模块：https://github.com/Koenkk/zigbee-herdsman 、https://github.com/Koenkk/zigbee-herdsman-converters
- 元数据 / Release / 文件清单（ungh.cc 镜像）：https://ungh.cc/repos/Koenkk/zigbee2mqtt 、https://ungh.cc/repos/Koenkk/zigbee2mqtt/releases 、https://ungh.cc/repos/Koenkk/zigbee2mqtt/files/master
- 徽章（许可 / Star / Fork / Issue / 贡献者 / 主语言 / 创建时间）：https://img.shields.io/github/license/Koenkk/zigbee2mqtt.json 等

以上信息核验于 2026-11-24。未 clone / 未安装 / 未运行 / 未接任何 Zigbee 设备或 MQTT broker。
