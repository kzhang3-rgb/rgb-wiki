# esp32-airplay2-surround：用 ESP32 做 AirPlay 2 多房间环绕音响

> 把一堆便宜的 **ESP32 板**拼成一套**无线 5.1 / 7.1 环绕音响**：一块 **Gateway**（ESP32-S3，或功能最多的 ESP32-P4）在 Apple TV 眼里假装成"**唯一一台 AirPlay 2 音箱**"，把完整的环绕流**原样转发**给最多 **8 块音箱板**（每路声道一块 ESP32-S3），每块板**只解码自己那一路**。三条先记住：**① 多房间同步靠同一个 Wi-Fi AP 的信标计时（TSF），作者实测音箱间偏差 0.1–0.3 ms；② 它依赖逆向来的 AirPlay 2 协议实现（`ap2_core` 的 FairPlay 表明确"不在 Apache 许可内"），AAC 用改过的 Fraunhofer FDK；③ 每个声道一块带 PSRAM 的 ESP32-S3，5.1 需要 1+6 块、7.1 需要 1+8 块板**。本笔记仅读 README / 文件清单 / 元数据 / 许可证原文，**未 clone、未编译、未烧录、未运行**。

- 状态：草稿
- 最近核验：2026-11-27（完整阅读 README 全文 465 行、文件清单 542 项、ungh 元数据 JSON、`LICENSE` 原文（Apache-2.0，11,358 字节）；未 clone、未编译、未烧录、未运行、未接任何苹果设备或音频硬件）
- 适用范围：想用**低成本 ESP32 板**自建 AirPlay 2 接收端 / 多声道无线音响方案的人；需要自备多块 **ESP32-S3（须带 PSRAM）** 与 I2S 功放 / DAC，硬件门槛与法律边界见"使用前需要注意"

## 核心结论

**事实：本项目的核心是"一台接收端 + 多块解码端"的分工。** Apple TV 只会把环绕声发给"声明自己支持环绕"的接收端；Gateway 声明支持 5.1 / 7.1，于是拿到**整条多声道流**，但它**不解码、不输出音频**——它只负责 mDNS、HAP 配对、RTSP、苹果的 PTP 时钟，并把每条指令与每个加密音频包**逐字节复制**给音箱板（Gateway 侧用 4 MiB 缓冲，ESP32-P4 为 8 MiB）。每块音箱板**不是** AirPlay 接收端（它不会出现在 iPhone 上），而是通过 mDNS 找到 Gateway、用 Gateway 下发的密钥解密、只解出**自己那一路声道**，并输出到它 DAC / 功放的**两个输出（L = R）**，可用于单只音箱 / 低音炮功放，或 bi-amp（一路推低音、一路经分频推高音）。

**事实：多房间同步来自 Wi-Fi 接入点的信标计时（TSF），不靠额外硬件。** Gateway 用 PTP 的 Sync / Follow_Up 与 Delay_Req / Delay_Resp 双向测量苹果时钟，再每秒 8 次告诉音箱"苹果时间 P 对应 TSF T"，每块板换算到自己的时钟后按苹果调度时刻播样。README 给出的**实测**：TSF 读抖动约 **4.5 µs rms**；音箱间时钟差**几 µs**；每块板播放误差在 **`±0.4 ms`** 内（由 I2S 伺服缓慢校正）；音箱间**实际 0.1–0.3 ms**（约 3–10 cm 声程）。一次 **v4.5.33** 冷启动观测：苹果时钟在识别到主时钟后 **80 ms** 就绪，音箱在锚点后 **172 ms**（另一次启动 223 ms）报出第一路音频——README 强调这是**观测到的启动时间，不保证每个网络都如此**。

**事实：协议实现与许可边界。** AirPlay 2 协议核心（`ap2_core`、`apple_clock`）来自作者自己的 [esp-airplay2-core](https://github.com/Kristian8606/esp-airplay2-core)（Apache-2.0），但其 **FairPlay setup 应答（`src/fairplay/fairplay_tables.c`）是逆向得来的固定互操作数据，不在 Apache 许可内**；AAC 解码用 **Fraunhofer FDK AAC 的"第三方修改版"**，该许可**不授予任何专利权利**。项目自述**与 Apple 无关联、未获 Apple 背书**。

**判断（未实测）：** 这是"用一堆几十元 MCU 取代一台 AV 功放 + 多条喇叭线"的路线，**方案本身**（一台假接收端 + TSF 同步 + 每声道单板解码）比成品更有参考价值。但它同时踩了三条线——**硬件门槛（板多、须带 PSRAM、要自己接 I2S 功放）、协议合法性（逆向 AirPlay / FairPlay）、AAC 专利**——且 README 明说自己**处于活跃开发中、只测过 1 台 Gateway + 5 只音箱**，默认值与接线都可能变。适合"看得懂固件、愿意折腾"的人，不适合当成品音箱买。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [Kristian8606/esp32-airplay2-surround](https://github.com/Kristian8606/esp32-airplay2-surround) |
| 描述（API） | ungh 返回为空（README 首页自述见下） |
| 许可证 | **Apache-2.0**（`LICENSE` 11,358 字节）；README 另自述：仓库为 **Apache License 2.0, Copyright 2026 Kristian Dimitrov**，`components/` 各带自己的许可与 `NOTICE`；**例外**：`ap2_core` 的 FairPlay 表来自逆向、FDK AAC 为"第三方修改版"（许可不授专利） |
| 主语言 | **C++ 56.7%**（shields.io `languages/top`，2026-11-27；仓库实为 ESP-IDF 的 C / C++ 混合固件工程） |
| 关注度 | **306 Star / 19 Fork / 6 关注**（ungh，2026-11-27）；shields 同期 **419 Star / 28 Fork**（**两源不一致，并存记录**）；**4 开放 Issue、贡献者 2 人**（shields） |
| 创建 / 最近推送 | **2026-10-24 创建**；`pushedAt` **2026-11-18**、`updatedAt` 2026-11-18（ungh）；shields `last-commit` 徽章 "yesterday"、`created-at` "october" |
| 默认分支 / Release / 文件数 | 默认分支 **`main`**；**0 Release**（ungh releases 返回空）；文件数 **542**（tag 总数**未核实**） |
| 根目录可见文件 | `.gitignore`、`CMakeLists.txt`、`GALLERY.md`、`LICENSE`、`NOTICE`、`README.md`、`VERSION`；目录 `common/`、`components/`、`coprocessor/`、`docs/`、`images/`、`main/`、`speaker/`、`tools/`、`web/` |

**README 首页自述（描述字段为空，故照录标题与副标题）**：`# ESP32 AirPlay 2 Surround Gateway`——"Wireless 5.1 / 7.1 surround sound from an Apple TV, built from low-cost ESP32 boards: one Gateway (an ESP32-S3, or an ESP32-P4 for the most features), and one ESP32-S3 per speaker."

## 功能与形态

**README 自述能力（照录 README）**：

- **环绕**：5.1 与 7.1 AAC（Apple Music Dolby Atmos、Apple TV 应用里的电影 / 剧集）。
- **立体声**：ALAC 44.1 kHz / 16-bit 与**无损 48 kHz / 24-bit**、AAC 44.1 / 48 kHz；立体声在前置一对 + 低音炮播（像 AV 功放）。
- **单一 AirPlay 目标**：只选 Gateway；配对、RTSP、苹果时钟都由 Gateway 处理一次。
- **Apple Home（HomeKit）**：整套系统作为**一个配件**做配对、封面、播放与音量控制。
- **多房间 / 同步**：靠 AP 信标计时（TSF）做到**微秒级时钟对齐**，无额外硬件、无线材。
- **房间校准 / 房间 EQ**：Gateway 上可选 **INMP441 I2S 麦克风**（或 P4 板载麦克风），从听音位测距离 / 延迟 / 电平；README 称 Room EQ 与 **REW** 的扫描、等级、平滑、目标类型与滤波器对应，可从 Mac 上的 REW 经 AirPlay 测量。
- **Web 电台**：Gateway 上的网络电台（MP3 / AAC over HTTP/HTTPS）。
- **USB 播放器（实验性）**：USB 盘上的 FLAC / WAV / ALAC / AAC / MP3，**逐位**送到音箱。
- **每只音箱**：2 × 24 段参数 EQ、单声道或 **bi-amp**（低音 + 高音，Linkwitz-Riley 分频）、响度与延迟设置。
- **格式即时切换**：Apple TV 逐曲在立体声 / 环绕间切换，音箱无需重连即可跟随。
- **CPU 占用**：7.1 时每只音箱约占**三分之一 CPU 核**（得益于改过的 Fraunhofer FDK AAC 解码器，只合成一路声道）。
- **两套 Gateway 板、一份代码**：ESP32-S3（与音箱同款板）或 **DFRobot FireBeetle 2 ESP32-P4**（P4 特性最多：双倍转发缓冲、高速 USB、封面缩略图、板载麦克风）；用 `idf.py set-target` 选芯片。

**音频通路原理（README "How it works"）**：

1. **Gateway 是唯一的 AirPlay 接收端**——它声明支持 5.1 / 7.1，Apple TV 因此把整条多声道流发给它；mDNS、HAP 配对、RTSP、苹果 PTP 时钟均在此运行。
2. **只转发、不解码**——苹果的每条指令（格式、密钥、起播、清空、暂停、音量、计时）经一个小的控制协议下发给音箱，每个加密音频包逐字节复制给每块音箱板。
3. **每块音箱只解自己那一路**——一块 ESP32-S3 无法实时解全部 8 声道也不必；音箱用 Gateway 下发的密钥解密后只播自己那一路。
4. **一条双向苹果时钟给所有板**——Gateway 用 PTP 测双向路径后发布一条平滑时钟线；同一 AP 上所有板共享其信标计时（TSF）。（ESP32-P4 的 Wi-Fi 在板载 ESP32-C6 上：由 Gateway 自己给 C6 装本项目的固件，用一根线上的脉冲标记 TSF，由 P4 硬件打时间戳。）

**各声道播放内容（README 表格，照录要点）**：7.1 时前置 / 中置 / 侧后置各播自己声道、低音炮播 LFE；5.1 时后置播侧置；立体声时前置播左右、中置静音、低音炮播 L+R 混音。低音炮只播 LFE（电影的低频效果）与立体声混音，**不做低频管理**（前置需自行还原合理低音）。

**硬件要求（README）**：

- **Gateway**：一块 **ESP32-S3**（N8R8 或 N16R8，需带 **UART 口 + 原生 USB 口**，无音频输出、只靠 USB 供电），或 **DFRobot FireBeetle 2 ESP32-P4**（16 MB flash / 32 MB PSRAM）；建议放在信号好的位置（它承担最多 Wi-Fi 流量）。可选 **USB 盘**与 **INMP441 麦克风**。
- **每只音箱**：**ESP32-S3（8 MB flash + 8 MB PSRAM）**——**PSRAM 必需**（仅音频流缓冲就要 6 MB，无 PSRAM 或 2 MB 的板不能用）；音频输出二选一：**I2S 功放**（如 **MAX98357A**，约 3 W）或 **I2S DAC**（如 **PCM5102A**）+ 任意模拟功放；音箱 4–8 Ω；5 V USB（≥ 1 A）+ 大功放单独供电；外壳；约 5 根跳线。
- **板数**：5.1 = 1 Gateway + **6** 只音箱；7.1 = 1 Gateway + **8** 只音箱；可先 2–3 只起步。**中置承载大部分对白**，建议早建。
- **发送端与网络**：环绕只由 **Apple TV** 发送（iPhone / iPad / Mac 发的是立体声，也能播）；**2.4 GHz Wi-Fi**（ESP32-S3 / P4 的 C6 均无 5 GHz）；**所有板必须在同一个 AP**——共享时钟就是该 AP 的信标计时，挂在别的 AP 上的音箱会记一条警告并保持静音。

**构建与上手（README "Quick start" / "First start" 要点）**：需 **ESP-IDF v6.1**（`install.sh esp32s3,esp32p4`）；Gateway 在根工程 `idf.py build flash monitor`，P4 先 `idf.py set-target esp32p4`；**音箱是独立子工程**（`cd speaker`，永远按 ESP32-S3 构建）；新板首启开一个 `ESP32-AirPlay-Setup` 热点配网，再到各自 `http://<board-ip>/` 命名、在 Gateway 的 `/speakers` 页分配角色。

**仓库形态（542 个文件，属固件工程 + 资源）**：根为 ESP-IDF 工程（`CMakeLists.txt` / `main/`），下辖 `speaker/`（音箱固件，含体积巨大的 `components/fdk_aac/fdk-aac/**` 与 `speaker/main/audio/*`）、`common/`（PTP 时钟、TSF 拟合、sync 脉冲等）、`components/`（helpers / led / log_stream / ota / settings / web_server / wifi，各带 LICENSE + NOTICE）、`coprocessor/c6/`（P4 的 C6 协处理器固件）、`web/`（`index/eq/roomeq/speakers/logs/speedtest` 等 `.html` 与 `.js`）、`docs/`（17 篇 `.md`：hardware / install / calibration / technical / troubleshooting / usb-player / web-pages 及多篇 spec）、`tools/`（USB 基准测试、`test_rew_parse.js`）、`images/`（GALLERY 配图）。README 另指向作者的相关项目：本仓库的 **`standalone` 分支**（每块板自成一台单声道 AirPlay 接收端）与 [airplay-esp32](https://github.com/Kristian8606/airplay-esp32)（ESP32-S3 立体声 AirPlay 2 接收端）。

## 使用前需要注意

- **⚠️ 依赖非官方的逆向 AirPlay 协议实现（事实，法律边界）**：`ap2_core` 的 **FairPlay setup 应答来自逆向工程、明确"不在 Apache 许可内"**；项目自述与 Apple 无关联、未获背书。这是自建接收端的方案，**不是官方授权实现**，是否触发厂商条款需自行判断。
- **⚠️ AAC 专利与 FDK 许可（事实）**：AAC 解码为 **Fraunhofer FDK AAC 第三方修改版**，其许可允许源码 / 二进制再分发、但**明确不授予任何专利权利**；README 指出 **AAC 专利许可需通过 Via Licensing 或专利持有者获取**。商用 / 分发前须评估专利费。
- **⚠️ 硬件门槛高（事实）**：**每个声道一块带 PSRAM 的 ESP32-S3**（无 PSRAM 或 2 MB 的板不可用）；5.1 需 **1+6 块**、7.1 需 **1+8 块**板；每块还要接 I2S 功放 / DAC + 电源。README 强烈建议现在买 **N16R8（16 MB flash）**，8 MB 板接近写满。
- **⚠️ 延迟与同步有条件（事实）**：音箱间实测 **0.1–0.3 ms**、播放误差 `±0.4 ms`、冷启动起播 **172–223 ms**（README 称非保证值）；**所有板必须在同一 AP**——挂在别的 AP（含 mesh 其它节点）上的音箱**会静音**。README 给出的同步数据**不能**代表与 HomePod 等成品的声学对齐。
- **⚠️ 处于活跃开发中、仅小规模实测（事实）**：README 用 `> [!NOTE]` 强调"**项目在活跃开发中**……功能、默认值与接线仍可能变化"；已测配置为 **1 Gateway + 5 只音箱**。另有 **0 Release**，只能自行编译烧录，无稳定发行版。
- **⚠️ 关注度两源不一致（事实）**：ungh 记 **306 Star / 19 Fork**，shields 同期记 **419 / 28**，相差明显；两者都记，**真实数值以你查看当日为准**。
- **⚠️ 我未做任何验证**：**未 clone、未编译、未烧录、未运行、未接任何苹果设备或音频硬件**。上述架构、实测数字、引脚与许可说明**全部来自 README、文件清单与许可证原文本身**，未复现。

## 什么时候会再看

- 想用**低成本 ESP32 板自建 AirPlay 2 接收端 / 无线多声道音响**、且愿意接受"多板 + 自己接线 + 自己编译"时。
- 想参考"**用一台假接收端聚合多声道流、再按声道分发 + 用 AP 信标做同步**"的固件架构（PTP 时钟、TSF 拟合、每声道单板解码、Gateway 转发）时。
- 想对照"**给非苹果硬件补齐苹果协议**"的其它实现（AirPrint / AirPlay 接收端等，见相关笔记）时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- 同思路（给非苹果硬件补苹果协议，同为 ESP32-S3 固件）：[esp32-usb-to-airprint：用 ESP32-S3 给旧打印机加 AirPrint 与 AirScan](esp32-usb-to-airprint-用ESP32-S3给旧打印机加AirPrint与AirScan.md)——那篇是**打印 / 扫描协议翻译**，本篇是 **AirPlay 2 环绕接收 + 多声道分发**；都是"用一块小 MCU 把老 / 非苹果设备接进苹果生态"。
- 同为 AirPlay 接收端：[android-airplay-server：把安卓设备变成 AirPlay 接收端](android-airplay-server-把安卓设备变成AirPlay接收端.md)——那篇是**安卓软件侧**接收端（UxPlay / GPL-3.0），本篇是 **ESP32 硬件侧**接收端 + 多声道分发，可对照"软件接收"与"硬件接收"两条路线。
- 同为 ESP32 完整固件工程：[xiaozhi-esp32：基于 MCP 的 ESP32 语音聊天机器人](xiaozhi-esp32-基于MCP的ESP32语音聊天机器人.md)——那也是 ESP-IDF 上的完整设备固件（语音 / 大模型方向），本篇是音频协议 / 同步方向，可对照"给 ESP32 写完整固件"的不同业务面。
- 同为"改造家用音箱类硬件"，方向不同：[xiaoai-doubao：把小爱音箱 Pro 改成孩子的英语玩伴](xiaoai-doubao-把小爱音箱Pro改成孩子的英语玩伴.md)——那篇是**改写小米成品智能音箱的固件**做**语音对话**（刷机、绑定火山引擎豆包语音）；本篇是**用 ESP32 自建硬件**做 **AirPlay 2 环绕接收**，可对照"改造成品固件"与"自建硬件做音频协议"两种玩法。

## 参考来源

- 项目仓库与 README：https://github.com/Kristian8606/esp32-airplay2-surround
- 协议核心来源（README 标注）：esp-airplay2-core https://github.com/Kristian8606/esp-airplay2-core
- 相关项目（README 标注）：airplay-esp32 https://github.com/Kristian8606/airplay-esp32 ；AAC 解码 fdk-aac https://github.com/mstorsjo/fdk-aac
- 许可证说明（README 标注）：Via Licensing（AAC 专利许可）
- 元数据（Star / Fork / 关注 / 创建与推送时间 / 默认分支 / Release 数 / 文件数）：ungh.cc 镜像 JSON，2026-11-27；开放 Issue / 贡献者 / 主语言 / license / 徽章：shields.io，2026-11-27

以上信息核验于 2026-11-27（阅读 README 全文、文件清单 542 项、ungh 元数据与 `LICENSE` 原文）。Star / Fork 数与提交活动随时变化，且**两源数值不一致**。**未 clone、未编译、未烧录、未运行、未接任何苹果设备或音频硬件**；架构、实测数字、硬件清单与许可说明均来自 README、文件清单与许可证原文本身。**本笔记不构成对该方案可用性、合法性或音质表现的担保。**
