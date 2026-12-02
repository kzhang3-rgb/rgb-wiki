# hob：在自己电脑上本地跑开源模型的桌面 AI 助手

> 记录 Frigade 出的开源桌面应用 Hob：**在自己电脑上本地跑开源权重模型**（README 点名 Gemma、gpt-oss），**免账号、可离线、自称是 Claude / ChatGPT 的免费开源替代**。使用前先记住三点：**模型要在本机硬件上跑**（README 未给最低配置）、**项目 2026-10-14 才创建且 `pushedAt` 停在 2026-10-30**、**本笔记未 clone / 未安装 / 未运行**。

- 状态：草稿
- 最近核验：2026-11-27（阅读 `main` 分支 `README.md` 与文件清单（405 项）、`LICENSE`、`package.json`、ungh.cc / shields.io 元数据；**未 clone、未安装、未运行**）
- 适用范围：桌面端 **macOS / Windows / Linux**（README 提供 `Hob-mac-arm64.dmg`、`Hob-windows-x64.exe`、`Hob-linux-x86_64.AppImage` 三类安装包）；面向"本地跑开源权重模型"的通用桌面助手用途（对话、处理文档等）

## 核心结论

**项目自述（事实）**：仓库描述为 `An easier way to use AI on your own computer. A free, open-source alternative to Claude and ChatGPT that runs open-weight models like Gemma and gpt-oss locally on Mac, Windows and Linux. Private, and works offline.` README 首屏写：它是"更简单地在你自己电脑上用 AI"，是 Claude / ChatGPT 的免费开源替代；"填 PDF 表单、处理文档以及更多"，"免费、私密、可离线"；并由 "Hob picks the best frontier open-weight model that fits your computer and sets everything up for you"（Hob 会替你挑一台你电脑跑得动的最好前沿开源权重模型并自动配置好）。README 署名 Made by Frigade，并链到官网 `hob.chat`。

**我的判断（未经实测）**：定位清楚——**"本地、私密、离线可用"的桌面 AI 助手**，最贴近的是"本地大模型桌面客户端"这一类（见文末互链建议）。README 本身很短（1,422 B），基本只承担落地页职能（logo、一句话卖点、下载链接、截图、帮助 / 贡献 / 许可链接），真正的功能深度要靠**文件清单**去还原——所以我把它"据 README"与"据文件清单推断"严格分开。**主要取舍都在本地侧**：得像普通桌面客户端一样自己下模型、备算力、管磁盘，而**这件事的硬件门槛 README 只字未提**，加上项目很新、近一月无推送，稳定性仍待观察。所有功能均照录 README 或据文件清单推断，**我未 clone、未安装、未运行、未审计源码**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [FrigadeHQ/hob](https://github.com/FrigadeHQ/hob) |
| 描述 | `An easier way to use AI on your own computer. …runs open-weight models like Gemma and gpt-oss locally on Mac, Windows and Linux. Private, and works offline.` |
| 许可证 | **MIT**（`LICENSE`，1,064 B） |
| 主语言 | **TypeScript 92.2%**（shields.io `languages/top`，2026-11-27） |
| 技术栈 | 据 `package.json` / 文件清单：**pnpm monorepo**（`pnpm-workspace.yaml`，`packageManager: pnpm@10.7.0`）；桌面壳为 **Electron**（`app/electron-builder.yml`、`app/electron.vite.config.ts`，主进程 / preload / renderer 三段式），前端 **React + TypeScript**；本地推理代码位于 `app/src/engine/`（`gemma.ts`、`gemmaLoop.ts`）与 `app/src/main/engine.ts`、`app/src/main/gguf/reorder.ts`（README 未点名具体运行时，此处为文件清单推断）；另有 macOS 原生 **Swift** 组件（`app/native/`）与 Next.js 官网（`site/`） |
| 关注度 | **566 Star / 49 Fork / 4 关注**（ungh.cc，2026-11-27）/ **568 Star / 49 Fork**（shields.io） |
| 开放 Issue / 贡献者 | **2 开放 Issue**、**3 贡献者**（shields.io，2026-11-27） |
| 维护状态 | **2026-10-14 创建**；`pushedAt` 2026-10-30（ungh）；shields last-commit=october |
| 默认分支 | `main` |
| 发行版 | **7 Release**（最新 `v0.2.6`） |
| 体积 | **405 文件**（ungh 文件清单，属下界） |

## 功能与形态

- **形态是桌面 GUI 应用，不是 CLI。** `app/` 下是 Electron 的主进程（`app/src/main/`）、preload（`app/src/preload/`）与 renderer（`app/src/renderer/src/`，React + `.tsx` 界面）。
- **本地推理（据文件清单推断）。** `app/src/engine/`（`gemma.ts`、`gemmaLoop.ts`、`sampling.ts`、`timing.ts`、`tools.ts`、`worker.ts`）与 `app/src/main/engine.ts`、`app/src/main/gguf/reorder.ts` 对应 README 的"本地跑开源权重模型"；README 点名 **Gemma、gpt-oss** 这类开源权重模型，但**未点名推理后端**。
- **自动选型与下载。** `app/src/main/hardware.ts`、`catalog.ts`、`downloader.ts` 与独立包 `packages/picker/`（`bandwidth.ts`、`catalog-schema.ts`、`pick.ts`）呼应 README 的"Hob 替你挑一台你电脑跑得动的最好模型并自动配置好"；模型清单在 `catalog/catalog.json`、`catalog/licenses.json`。
- **文档与文件处理。** `app/src/main/tools/` 下有 `pdf.ts`、`photos.ts`、`files.ts`、`report.ts`、`chart.ts`、`vision.ts`、`web.ts`，与 README"填 PDF 表单、处理文档"呼应。
- **插件 / 工具生态。** `app/src/main/plugins/`（`mcp.ts`、`mcpb.ts`、`mcpHttp.ts`、`oauth.ts`、`skills.ts`、`registry.ts`、`tools.ts`）与 `app/plugins/{pdf,web,code,calendar-mail}/hob-plugin.json`；配套文档在 `docs/plugins/`（`connectors.md`、`python-tools.md`、`skills.md`、`reference.md`）。
- **语音与视觉。** `app/src/renderer/src/speech/whisper.worker.ts`（语音转写，名含 whisper）与 `app/src/main/vision/`（`server.ts`、`install.ts`、`catalog.ts`）。
- **平台与原生组件。** README 提供 Mac / Windows / Linux 三类安装包；`app/native/hob-mac/main.swift`、`app/native/hob-pdf/main.swift` 为 macOS 原生辅助。
- **多语言。** `app/src/shared/locales/` 含约 32 个地区语言 JSON（含 `zh-CN.json`、`zh-TW.json`）。
- **仓库构成。** pnpm monorepo：`app/`（应用）、`packages/picker/`（模型选型）、`catalog/`（模型目录与校验）、`site/`（Next.js 官网）；测试面较厚，`app/test/` 与 `app/e2e/`（Vitest + Playwright）用例众多。
- **"免费、私密、离线"是 README 的核心卖点**：免账号、不上传、无需联网即可使用（README 原话 "Free, private, and works offline."）。

## 使用前需要注意

- **⚠️ 硬件门槛未知。** README 只说"Hob 会挑一台你电脑跑得动的最好模型"，**未给出最低 CPU / 内存 / 显存 / 磁盘要求**；本地跑 Gemma / gpt-oss 一类模型对内存或显存有实际要求，能否跑、跑得动多大模型需自行确认。
- **⚠️ 模型体积与首次下载。** 需在本机下载并存储开源权重模型；README 强调可**离线**使用，但**首次获取模型仍需要网络**，磁盘占用与下载耗时随模型规模变化。
- **⚠️ 项目很年轻，且 `pushedAt` 停在 2026-10-30。** 2026-10-14 创建，`pushedAt` 2026-10-30（此后无推送记录，仅 `updatedAt` 2026-11-25）；**约一个月无新提交**。566★ / 49 Fork / **3 贡献者** / 2 开放 Issue——体量小、迭代与稳定性都需自行判断。
- **⚠️ 背后是一个商业公司（Frigade）。** README 署名 "Made by Frigade" 并链到 `hob.chat` 官网，开源仓库与商业网站并存；长期方向、是否会调整许可或商业模式，以官方为准。
- **⚠️ 发行包签名 / 公证与完整性我未核验。** 安装包来自 GitHub Release（`.dmg` / `.exe` / `.AppImage`）；macOS / Windows 的签名与公证情况、Linux AppImage 来源请自行确认后再安装。
- **⚠️ 本地推理后端等为文件清单推断。** 本笔记为静态阅读：README 未点名推理运行时，"GGUF / llama.cpp 风格本地推理"等判断**未经运行验证**；插件、Python 工具（`app/src/main/python/`）等实际可用性亦未实测。
- **⚠️ 本笔记只读 README（1,422 B）/ `LICENSE` / `package.json` / 405 项文件清单与 ungh.cc、shields.io 元数据，未 clone、未安装、未运行、未审计源码**；Star / Fork / Issue / 贡献者等均为 **2026-11-27** 快照。

## 什么时候会再看

- 想找**免账号、可离线、本地跑开源权重模型**的桌面客户端，想横向比较"云 / 本地"取长补短时；
- README 更新出**最低硬件要求 / 支持的模型清单**，需要核对本机能否跑时；
- 关注该项目是否恢复推送（`pushedAt` 停在 2026-10-30）、后续 Release 与贡献者是否增长时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。

- **同属"在本地把模型跑起来"，层级不同**：[airllm：单张 4GB 显卡跑大模型的推理与训练库](airllm-单张4GB显卡跑大模型的推理与训练库.md)——那是**逐层流式读盘、用磁盘换显存**的底层推理 / 训练库；本篇是面向终端用户的**本地模型桌面助手**（自动选模型、免账号）。可对照"**底层库**"与"**开箱即用的应用**"两层。
- **同属"本地桌面 AI 助手"，重心不同**：[linger：在消费级 PC 上本地运行的开源个人 Agent](linger-在12GB显卡上跑125B模型的本地个人Agent.md)——那是**把"本地大脑 + 记忆 + 主动 + 桌面 / 浏览器操作"叠成整套个人 Agent** 的产品（靠 PolyStrata 把 125B 放进 12 GB 显卡）；本篇是**更轻的本地模型桌面助手**（自动选模型、免账号）。可对照"**完整个人 Agent 套件**"与"**本地模型对话助手**"两种重心。
- **同属"本地 / 自托管 + AI 的健康助手"，定位不同**：[ironm：看得到你全部数据的 AI 健身教练（Powered by Mirobody）](ironm-看得到你全部数据的AI健身教练.md)——那是**自托管、让 AI 读取个人健康数据**的健身教练；本篇是**本地跑开源模型的通用桌面助手**。可对照"**领域专用健康教练**"与"**通用本地助手**"两种定位。
- **相关对照**：[colibri：把巨型 MoE 模型分层放进 GPU／内存／NVMe 的 C 语言推理引擎](colibri-在普通硬件上跑分层MoE推理的C引擎.md)——一篇被大量 Star 的 C 语言推理引擎笔记。

## 参考来源

- 仓库主页与 README（核验日期 2026-11-27）：https://github.com/FrigadeHQ/hob
- 许可证文件：`LICENSE`
- 仓库元数据（Star / Fork / 关注 / 贡献者 / 开放 Issue / 创建与推送时间 / 默认分支 / Release 数 / 文件数）：https://ungh.cc/repos/FrigadeHQ/hob 与 shields.io，2026-11-27

以上信息核验于 2026-11-27：均按 `main` 分支 `README.md`（1,422 B）与 405 项文件清单、`LICENSE`（MIT）、`package.json` 及 ungh.cc / shields.io 元数据整理。**未 clone、未安装、未运行、未审计源码**；"功能与形态"中除 README 明确表述外均为文件清单推断，硬件要求、模型清单、运行表现与安装包签名均未经实测。
