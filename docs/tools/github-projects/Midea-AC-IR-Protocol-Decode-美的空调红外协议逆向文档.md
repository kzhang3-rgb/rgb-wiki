# Midea-AC-IR-Protocol-Decode：某款美的空调遥控器的红外协议逆向文档

> 记录一份针对**单款美的空调（Midea MSAFA-09CRDN8）及其遥控器（RG57A7/BGEF）**的红外协议逆向文档：自述对该型号的红外协议做了完整逆向、并给出 ESP32 实现示例；**MIT**；C++ 100%。第一句先记三件事：**它是一份"协议逆向文档"（不是通用库），仓库只有 3 个文件**；**只覆盖一款机型 / 一个遥控器，结论未必通用到其它美的机型**；**属协议逆向类——本库只记元数据与结构，不转抄协议细节，也不写安装 / 使用步骤**。

- 状态：草稿
- 最近核验：2026-11-27（阅读 `main` 分支 `README.md`、`LICENSE`、文件清单（3 项）、ungh.cc / shields.io 元数据与 Release 列表；**未 clone、未编译、未烧录、未抓码、未接任何空调或红外硬件**）
- 适用范围：面向"想自制 ESP32 / Arduino 控制器去控制该型号空调"的开发者；按 README 自述需要 **ESP32 / 红外发射硬件**——但**本笔记不提供安装 / 使用步骤**（见下）

## 核心结论

**项目自述（事实）**：描述为 `Fully reverse-engineered IR protocol for Midea ACs (Remote RG57A7/BGEF) (Midea MSAFA-09CRDN8). ESP32 implementation featuring dynamic state reconstruction, checksum calculation, and correct temperature Look-Up Tables to prevent state resets.`。README `Overview` 进一步说明：本仓库**记录对 Midea MSAFA-09CRDN8 空调、使用 RG57A7/BGEF 遥控器的红外协议所做逆向**；并强调——尽管已有针对通用美的协议的库，**这个特定遥控器型号在校验和计算、温度编码（查表）与"特殊功能"开关（LED / Turbo）上，与标准实现存在差异**，故文档面向要自制 ESP32 / Arduino 控制器的开发者。README 还提到该协议被**多个贴牌品牌**的空调使用（列出 Carrier、Toshiba、Pioneer、Senville、Comfee、Lennox 部分机型、Klimaire、AirCon、Arctic King、MrCool 等），并邀请社区补充验证。Credits 标注：维护者 `chegame56`、硬件经 Midea MSAFA-09CRDN8 验证、遥控器 RG57A7/BGEF、逆向策略为"原始红外抓码分析 + 状态重建"。

**我的判断（未经实测）**：这是一份**非常窄的逆向记录**——单一机型、单一遥控器、3 个文件、4 Star、1 贡献者、0 Release，且近一年无新提交。它的价值在于"**以具体案例指出某型美的遥控器与通用实现不同的几个点**"，但**样本极小、结论仅作者自述、未经第三方独立复现**，不宜直接当成"所有美的空调通用"。**属协议逆向 / 非官方协议分析类**，按本库红线，**只记元数据与结构，不转抄协议细节，也不写安装 / 使用步骤**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [smruchira/Midea-AC-IR-Protocol-Decode](https://github.com/smruchira/Midea-AC-IR-Protocol-Decode) |
| 描述 | `Fully reverse-engineered IR protocol for Midea ACs (Remote RG57A7/BGEF) (Midea MSAFA-09CRDN8). ESP32 implementation featuring dynamic state reconstruction, checksum calculation, and correct temperature Look-Up Tables to prevent state resets.` |
| 官网 / 文档 | 无独立站点；**README 本身就是文档主体** |
| 许可证 | **MIT**（根 `LICENSE`，`Copyright (c) 2025 Ruchira Senevirathne`） |
| 主语言 | **C++ 100.0%**（shields.io `languages/top`，2026-11-27；仓内实际仅一个 `.ino` 示例脚本） |
| 技术栈 | **C++**（Arduino / ESP32 风格示例 `Sample_Script_ESP32S3.ino`） |
| 关注度 | **4 Star / 0 Fork / 0 关注**（ungh.cc，2026-11-27）；shields 同为 4 Star / 0 Fork |
| 开放 Issue / 贡献者 | **0 开放 Issue**、**1 贡献者**（shields.io，2026-11-27） |
| 维护状态 | **2025-11-19 创建**；`pushedAt` 2025-12-20、`updatedAt` 2026-09-29（ungh）；**很新、单人项目、近一年无新提交** |
| 默认分支 | **`main`** |
| 发行版 | **0 Release** |
| 体积 | **3 文件**（ungh 文件清单，属下界；即 `LICENSE`、`README.md`、`Sample_Script_ESP32S3.ino`） |
| 仓库根目录要点 | `README.md`（协议逆向文档主体）、`LICENSE`（MIT，2025）、`Sample_Script_ESP32S3.ino`（ESP32-S3 示例脚本） |

## 功能与形态

- **形态**：一份**以 `README.md` 为载体的协议逆向文档** + 一个 ESP32-S3 示例脚本；仓库仅 3 个文件，**无构建系统、无 Release、无测试**。
- **文档结构（据 README 章节）**：覆盖 **物理层（时序）**、**数据层（字节定义）**、**校验算法**、**特殊功能包（LED / Turbo）** 与 **实现伪代码逻辑**，末附"贡献"与"致谢"。本笔记**只记录其存在与结构，不转抄其中任何协议数值或操作细节**。
- **定位（README 自述）**：供自制 ESP32 / Arduino 控制器参考，用于处理"该型遥控器与通用美的实现不同"的几个点（校验和、温度查表、特殊功能开关），以避免发送指令时状态被复位。

## 使用前需要注意

- **⚠️ 属协议逆向类，本库克制记录。** 按本库红线，**只记元数据与结构，不转抄协议细节（时序 / 字节 / 校验等具体数值一律不复制），也不写安装 / 使用步骤**。
- **⚠️ 样本极窄，结论未必通用。** 仅针对**一款机型（Midea MSAFA-09CRDN8）与一个遥控器（RG57A7/BGEF）**；README 自己也指出该型号与通用实现存在差异——**不要假设它适用于所有美的或贴牌空调**。
- **⚠️ 未经独立复核。** 4 Star、1 贡献者、0 Release、近一年无提交；协议结论源自作者自述的"原始抓码 + 状态重建"，**未见第三方复现或交叉验证**。
- **⚠️ 协议为逆向所得。** 代码本体虽为 MIT，但**逆向协议本身的合规性、以及用它控制设备的结果**，需自行评估并自负其责。
- **⚠️ 默认分支是 `main`。** 引用 README / 文件时需按 `main` 取。
- **⚠️ 本笔记只读 README / LICENSE / 文件清单与元数据，未 clone、未编译、未烧录、未抓码、未接任何空调**；Star / Fork / Issue / 贡献者等数字为 2026-11-27 快照，会随时间变化。

## 什么时候会再看

- 需要了解"**某款美的空调遥控器与通用实现到底差在哪几个点**"时（作为**单一案例**参考，不作通用结论）；
- 想参考"**一份协议逆向文档可以怎样组织结构**"（时序 → 字节 → 校验 → 特殊包 → 实现逻辑）时；
- 需要一份"**与通用实现存在差异**"的对照样本，用来提醒自己"同名协议未必同样实现"时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [IRremoteESP8266](IRremoteESP8266-ESP8266与ESP32的红外收发库.md)：那是**通用的红外收发基础库**，本仓 README 明确把它（及 Arduino-IRremote）列为"使本次逆向成为可能的开源工具"；本篇是**某台设备的协议逆向文档**——两者是"能力提供者"与"被逆向记录"的关系。
- [esp-midea-ir](esp-midea-ir-ESP8266的美的空调红外控制库.md)：那是**另一套面向美的空调、跑在 ESP8266 上的红外库**；与本篇可对照"**一个已封装好的品牌专用库**"与"**一份手工记录的逆向文档**"两种形态。
- [lirc-remotes](lirc-remotes-LIRC红外遥控码数据库.md)：那是**遥控码数据库**；本篇是**对单一机型的协议逆向**，两者都与"红外码值"相关，可对照"海量码值素材"与"单设备协议细节"。
- [zigbee2mqtt](zigbee2mqtt-把Zigbee设备桥接到MQTT的开源网关.md)：那是**把 Zigbee 设备桥进 MQTT / Home Assistant 的网关**；本篇最终目的也是**把空调接进自建控制**，只是走**红外单向下发**而非 Zigbee 协议，可对照两条把家电接入智能家居的路径。
- [MugglesWand：给麻瓜的 ESP32-S3 手势识别魔杖](MugglesWand-给麻瓜的ESP32-S3手势识别魔杖.md)：那是**自造的 ESP32-S3 硬件接 Home Assistant**；本篇示例同样跑在 ESP32-S3 上，可对照"DIY 硬件 + 协议实现"这类做法的两种用途（传感输入 vs 红外输出）。

## 参考来源

- 项目仓库与 README：https://github.com/smruchira/Midea-AC-IR-Protocol-Decode ；README 原始文件：https://raw.githubusercontent.com/smruchira/Midea-AC-IR-Protocol-Decode/main/README.md
- 许可证（MIT）：https://raw.githubusercontent.com/smruchira/Midea-AC-IR-Protocol-Decode/main/LICENSE
- 元数据 / Release / 文件清单（ungh.cc 镜像）：https://ungh.cc/repos/smruchira/Midea-AC-IR-Protocol-Decode 、https://ungh.cc/repos/smruchira/Midea-AC-IR-Protocol-Decode/releases 、https://ungh.cc/repos/smruchira/Midea-AC-IR-Protocol-Decode/files/main
- 徽章（许可 / Star / Fork / Issue / 贡献者 / 主语言 / 创建时间）：https://img.shields.io/github/license/smruchira/Midea-AC-IR-Protocol-Decode.json 等

以上信息核验于 2026-11-27。未 clone / 未编译 / 未安装 / 未运行。
