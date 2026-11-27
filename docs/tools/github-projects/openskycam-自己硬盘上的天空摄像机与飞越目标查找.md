# openskycam：自己硬盘上的天空摄像机与飞越目标查找

> 一套把指向天空的 IP 摄像头 24 小时录下来、把片段留在自己硬盘上的开源系统：Cloudflare Workers 负责目录与网站/API，本机 processor 跑 YOLO 检测模型，用来找出飞过的飞机与流星——**但它很新、会长期占用存储与算力，识别结果不保证准确，摄像头还牵扯隐私**。

- 状态：草稿
- 最近核验：2026-11-27（阅读 `main` 分支 `README.md`、`docs/README.md`、`models/night-detector/README.md`、`package/dashboard/README.md`、`LICENSE`、`package.json`、文件清单（621 项）与仓库元数据；**未 clone、未部署、未录制、未运行任何模型、未读任何 Issue/PR 内容**）
- 适用范围：**仅供了解其定位、组成与仓库结构**。它是一个"本地存储 + 托管云（Cloudflare）控制面 + 本机推理"的混合形态，需要 RTSP 摄像头、就近的 Linux relay 主机、大磁盘存储主机与一个 Cloudflare 账号；下文功能与形态**全部来自仓库文件自述**，未做任何实测。

## 核心结论

**项目自述（事实）**：README 把它定位成"围绕一台指向天空的 IP 摄像头、24 小时录制、把片段留在自己的硬盘上、并找出飞过天空东西"的系统。数据链路自述为：`IP 摄像头 ──RTSP──▶ relay（Linux 主机，切成 60 秒 MP4，不重编码）──HTTPS PUT──▶ ingest Worker（Cloudflare Workers，校验、命名、在 D1 建目录）──Tunnel──▶ footage store（你的硬盘，滚动 40 天窗口）`；`website + API Worker`（Cloudflare Access 供人访问、API Key 供脚本与 agent）再经 HTTPS 把任务下发给 `processor`（macOS + Apple GPU、Linux + NVIDIA GPU 或纯 CPU），由 processor 解码帧、跑 YOLO 模型、做运动跟踪。它强调"片段永不离开你的硬盘"，Workers 是通过 Cloudflare Tunnel 访问存储的。功能自述为五条：**浏览/下载片段**（默认保留 40 天）、**用 workflow 找东西**（采样帧 → 跑一到四个检测/分类模型 → 按类别/分数/数量/时间/运动路由到 bucket）、**区分飞机与固定星光**（把同一物体的框跨录制连成轨迹，分运动/静止/短暂）、**构建训练数据**（复核检测、改正框、冻结数据集版本）、**交给 AI agent 操作**（网站每个动作都是 `/v1` API 调用，MCP 服务器给出七个工具，setup 可从 `.env` 无人值守运行）。项目还自述仓库主体为 MIT，但 `models/` 下的模型权重另有其许可。

**我的判断（未经实测）**：这是一套"**本地存储 + Cloudflare Workers 控制面板 + 本机推理**"的三段式方案，比单机 NVR 复杂得多——它把**视频本体留在本地**，却把**目录、网站与 API 放在 Cloudflare**（D1 / R2 / Durable Objects），所以"数据自持"只在"视频本体"这一层成立，元数据与访问控制仍在云上。从文件清单看工程完成度较高：`package/`（dashboard、worker、docs、shared）、`external/`（relay、store 两个可独立部署的组件）、`processor/`（Python 推理与训练笔记本）、`db/migrations/`（十几个 schema 迁移）、`setup/`（引导安装）、`models/`（预训练权重）齐备，并配了 `make check`、类型检查与架构校验。**许可必须拆开看**：仓库主体是 MIT，`models/night-detector` 的权重却是 AGPL-3.0（README 明说因衍生自 Ultralytics YOLO）。**以上均从 README、文件清单、`LICENSE`、`package.json` 与各子模块 README 推断，未 clone、未部署、未录制、未运行模型。**

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [Deibler/openskycam](https://github.com/Deibler/openskycam) |
| 描述 | `Record a sky camera around the clock, keep the footage on your own disk, and find what flew past.` |
| 许可证 | **MIT**（`LICENSE`，1,071 B，`Copyright (c) 2026 Hunter Deibler`）；`models/` 下模型权重**另有许可**（`models/night-detector` 为 **AGPL-3.0**） |
| 主语言 | `languages/top` **72.4%**（shields.io，2026-11-27；**具体语言名未核实**） |
| 关注度 | **100 Star / 13 Fork / 1 关注**（ungh.cc，2026-11-27）/ **101 Star / 13 Fork**（shields.io，两源略有差异） |
| 开放 Issue / 贡献者 | **0 开放 Issue**、**2 贡献者**（shields.io，2026-11-27） |
| 维护状态 | **2026-10-26 创建**；`pushedAt` **2026-11-14**；`updatedAt` 2026-11-16 |
| 默认分支 | `main` |
| 发行版 | **未核实**（`/releases` 端点请求失败） |
| 体积 | **621 文件**（文件清单） |
| 文档站 | https://docs.openskycam.org/ （自述） |

## 功能与形态

- **是什么（README 自述）**：录制一台指向天空的 IP 摄像头（H.264 / H.265），relay 把流按 60 秒切成 MP4 且不重编码；片段存在自己的磁盘上；Cloudflare Workers 为每一分钟建立目录并提供网站与 API；本机 processor 对片段跑检测模型。
- **组成（README 组成表）**：`relay`（摄像头就近的 Linux 主机，一台 Raspberry Pi 4/5 即可）、`Ingest Worker`（Cloudflare Workers）、`footage store`（有**大磁盘**的 macOS/Linux 主机，自述 4 Mbps 约 **每天 43 GB**）、`website + API`（Cloudflare Workers + D1 + R2 + Durable Objects，置于 Cloudflare Access 之后）、`processor`（macOS/Linux，**GPU 可选**）、`Documentation`（静态文件）。
- **可做的事（README 自述）**：浏览/下载片段（选日期、逐小时拖动、下载原始文件，默认保留 **40 天**）；用 **workflow** 从一个时间窗采样帧、跑一到四个检测/分类模型，并按类别/分数/数量/时间/运动路由到 **bucket**，可单次运行或每晚随录制自动运行；把同一物体的框连成**轨迹**（运动/静止/短暂），从而保留移动的飞机、排除固定灯光；**复核检测**并冻结带图像/标注/轨迹/划分的**数据集版本**；**交给 agent**（网站能力等价的 `/v1` API + MCP 服务器）。
- **为 agent 而建（README 自述）**：MCP 服务器在 `/v1/mcp`，自述"七个工具"覆盖网站全部动作，连上时给出"六份指南 + 五个分步技能"（`build-a-workflow`、`find-detections`、`take-photos`、`download-footage`、`verify-changes`）；`npm run setup -- --yes` 从 `.env` 无人值守运行；护栏自述为"没有 key 能创建 key、删除需预览与确认、编辑冲突时报错而非覆盖新版本、每次工具调用都被记录"。
- **模型（`models/night-detector/README.md` 自述）**：一个 **YOLO26s** 夜景检测器（`night-yolo26s-1920.pt`，20.6 MB，整帧 1920 px），类别为 **Plane / Meteorite**；自述在留出夜测得"找到 95% 的飞机、90% 的流星，误报 7% 的恒星与固定灯光"；训练自一台 4K 摄像头、仅在**夜间**（本地时间 22:00–05:00）；许可为 **AGPL-3.0**（衍生自 Ultralytics YOLO26s）。
- **仓库结构（README 自述）**：`package/`（dashboard / worker / shared / docs）、`external/`（relay / store）、`processor/`（Python 推理、模型同步、跟踪、训练 notebook）、`db/migrations/`、`docs/`、`models/`、`setup/`，以及面向大华摄像头的 `camera_mcp.py`；包与云资源沿用项目旧名 **SkyVision**（`skyvision-dashboard`、`skyvision_processor`、`skyvision-catalog`）。
- **上手方式（README 自述）**：需要 **RTSP 摄像头 + 一台就近 Linux 主机（relay）+ 一台大磁盘主机 + 带域名的 Cloudflare 账号**，然后 `curl -fsSL https://raw.githubusercontent.com/Deibler/openskycam/main/setup/install.sh | bash`；引导式 setup 会登录 Cloudflare、建库与桶、装 store 与 relay、部署两个 Worker 并等待第一条录制到达。
- **许可细节（README `License` 段自述）**：仓库为 **MIT**；`models/` 下权重自带许可（夜景检测器为 **AGPL-3.0**）；开放至他人服务的场景会带上 AGPL-3.0 的义务，或需 Ultralytics 企业许可；`package/dashboard/openskycam-media-kit` 中的名称与 logo **不在许可覆盖范围内**。

## 使用前需要注意

- **⚠️ 我没有做任何验证**：**未 clone、未部署、未录制、未运行模型、未审计源码、未读任何 Issue/PR 内容**。下文全部来自 `README.md`、`docs/README.md`、`models/night-detector/README.md`、`package/dashboard/README.md`、`LICENSE`、`package.json` 与文件清单**自述**，不代表实际行为。
- **⚠️ 持续录制会持续占用存储与算力（事实）**：README 自述 footage store 需"一台有大磁盘的 macOS/Linux 主机"，**4 Mbps 约每天 43 GB**，默认滚动保留 **40 天**——这是**长期、线性增长**的磁盘占用，按自述口径估算 40 天约上 TB 级别。同时 processor 会（可每晚自动）解码帧并跑 YOLO 模型：GPU 虽"可选"，但**持续检测本身就是持续算力消耗**，机器要长期开机。**上马前务必按自己的码率、保留天数与检测频率核算磁盘与电力/算力成本。**
- **⚠️ 摄像头隐私与邻里隐私（提醒，非事实断言）**：尽管镜头朝向天空，它本质是一台 **24 小时不间断录制并长期留存的 IP 摄像头**，画面仍可能带到邻居窗户、屋顶、街面或路过的人。**录制范围、留存时长、谁能访问（Cloudflare Access 名单、API Key 持有者）与是否需征得邻里同意，都要在部署前想清楚**；镜头一旦被记录，删除与合规成本都很高。这不是技术缺陷，但是使用前最需要先想明白的一件事。
- **⚠️ "飞越目标查找"的识别结果不保证准确（事实 + 提醒）**：项目自带的模型卡明确写了限制——**只针对一台摄像头、一个站点训练**，换机位/镜头/曝光/天空会"recall 更低、误报更多"；**只见过夜间**（未见过白天与黄昏）；**可能把卫星标成 Plane**（两者都在移动，且模型没有卫星类）；其指标还是在"人工已复核的旧模型检测结果"上算的，**衡量的是"保留旧模型找到的目标"，而非"两台模型都漏掉的物体"**。**所以检测/分类结果只能当线索，不能当事实。**
- **⚠️ 项目很新、沉淀薄（事实）**：**2026-10-26 创建**，到核验日仅约一个月；**贡献者 2 人、开放 Issue 0 个**（其内容我未阅读），**无第三方验证**。配合上面"24 小时录制 + 自托管 + 模型推理"的复杂度，**Star 涨得快不等于久经检验**。
- **⚠️ 许可必须分开看：主体 MIT，但模型权重是 AGPL-3.0（事实）**：仓库 `LICENSE` 是标准 **MIT**（Copyright (c) 2026 Hunter Deibler），但 README 与模型卡都写明 `models/` 下的权重**不走 MIT**——`models/night-detector` 权重为 **AGPL-3.0**（衍生自 Ultralytics YOLO26s）。**如果你把含该权重的服务对外提供，会触发 AGPL-3.0 的义务，或需购买 Ultralytics 企业许可**；此外项目名称与 logo（media-kit）**不在许可覆盖范围**。**重打包或二次分发前请把这两类许可分别处理。**
- **⚠️ 依赖 Cloudflare 与一整套硬件（事实）**：README 明说需要 **RTSP 摄像头 + 就近 Linux relay 主机 + 大磁盘主机 + 带域名的 Cloudflare 账号**；控制面用到 **Cloudflare Workers / D1 / R2 / Durable Objects** 与 **Tunnel**。自述有 **三步必须人工**：首次 Cloudflare 登录、在 Cloudflare 后台创建隧道/登录应用/关闭 API 主机 Browser Integrity Check 的规则、在网站创建 API Key。**这既绑定了云厂商，也意味着数据流并非"完全离线"。**
- **⚠️ 发行版 / 关注度口径存疑（事实）**：`/releases` 端点请求失败，**是否有正式 Release、版本节奏如何，本笔记未核实**；关注度为 **1**（ungh.cc）很可能只是该口径（GitHub 已弱化 watchers），**不代表无人关注**。Star 数两个来源也不一致（ungh 100 / shields 101）。

## 什么时候会再看

- 想搭一套**面向天空的持续录制 + 本地留存 + 自动目标检测**方案（流星、飞机、卫星观测或"我出门那晚天上有啥"）时。
- 想参考"**视频本体留本地、元数据与控制面放 Cloudflare Workers + D1/R2，经 Tunnel 互通的混合自托管架构**"时。
- 想研究"**让 AI agent 端到端操作一个自托管系统**"的样本：网站动作全量映射为 `/v1` API、MCP 服务器 + 分步技能、`.env` 无人值守安装与一组明确护栏。
- 想研究"**同一仓库里，主体代码与预训练权重走不同许可（MIT + AGPL-3.0）**"该如何在文档里说清楚时——这个仓库把两者分开写了。
- 想对照不同形态：本篇是**天空观测 + 自托管存储 + 本机推理**；`monitor` 是**轻量服务器探针**；`cloudflared` 是它用到的**Cloudflare Tunnel 客户端**；`ente` 是**端到端加密的托管照片/存储**。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **本篇直接用到、且需要先搞懂的一环**：[cloudflared](cloudflared-Cloudflare隧道客户端.md)——openskycam 自述"Workers 经 Cloudflare Tunnel 到达本地 footage store"，那篇讲的就是这条隧道的客户端及其"只支持一年内版本"等运维约束，可作为"本地存储如何被云上控制面安全触达"的对照读物。
- **同为"自托管 + 数据自持"，但对象不同**：[monitor](monitor-用Rust写的轻量服务器探针.md)——那是**Rust 写的服务器状态探针**（采指标、做告警）；本篇采的是**天空视频**并做目标检测。可对照"自托管方案里，采集什么、存在哪、谁来消费"这三种设计取向。
- **同为"把媒体数据自己存起来"的另一条路线**：[ente](ente-端到端加密的照片与存储云.md)——那是**端到端加密的照片与文件云**（隐私优先）；本篇是**明文视频留在本机、元数据在云上的天空摄像机**。可对照"端到端加密托管"与"本地留存 + 云控制面"两类隐私取舍。

## 参考来源

- 仓库主页与 `README.md`（核验日期 2026-11-27）：https://github.com/Deibler/openskycam
- 许可证文件：`LICENSE`（MIT，1,071 B）；模型权重许可：`models/night-detector/LICENSE`（AGPL-3.0）
- 子模块与文档：`docs/README.md`、`models/night-detector/README.md`、`package/dashboard/README.md`；文档站 https://docs.openskycam.org/
- 依赖与脚本：`package.json`（name `skyvision`，`setup` / `check` 等脚本）
- 仓库元数据（Star / Fork / 关注 / 贡献者 / 开放 Issue / 创建与推送时间 / 默认分支 / 文件数；`/releases` 请求失败）：https://ungh.cc/repos/Deibler/openskycam 与 shields.io，2026-11-27

以上信息核验于 2026-11-27：Star / Fork / 关注 / 贡献者 / 开放 Issue 与时间线均为核验日快照，随时变化。**未 clone、未部署、未录制、未运行模型、未审计源码、未读任何 Issue/PR 内容**；功能、组成、许可与技术栈**均来自 `README.md`、`docs/README.md`、`models/night-detector/README.md`、`package/dashboard/README.md`、`LICENSE`、`package.json` 与文件清单（621 项）自述**。**`/releases` 端点请求失败，发行版情况未核实**；**关注度为 1 很可能是 ungh 口径**、**Star 两个来源不一致（100 / 101）**，均已在表中注明。模型识别**准确性、隐私与许可**仅转述自述，请以官方文档与实际部署为准。
