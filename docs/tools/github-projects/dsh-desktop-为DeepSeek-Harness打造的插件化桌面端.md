# dsh-desktop：为 DeepSeek Harness 打造的插件化桌面端

> 把上游 DeepSeek Harness（DSH）的本地 Web UI、Host 与插件系统封装进原生桌面应用——连桌面壳本身也按「插件」接入。本文记录它的定位、安装方式与需要先确认的前提。未安装运行。

- 状态：草稿
- 最近核验：2026-12-02（阅读 `master` 分支 `README.md`、`LICENSE`、文件清单（7198 项）、ungh.cc / shields.io 元数据；**未 clone、未安装、未运行**）
- 适用范围：想用桌面 App（Windows / macOS / Linux）跑 DSH、又不想自己装 Node 的人；想参考"把固定上游版本 + 插件化桌面壳组合成桌面端"这一做法的人

## 核心结论

**事实：**
- 仓库 `anywhere-labs/deepseek-harness-desktop`（canonical name `dsh-desktop`，**与输入名不同**），README 自述是"基于 DeepSeek Harness 构建的 Windows、macOS 和 Linux 开源桌面客户端"，口号"万物皆「插件」，桌面本身也是「插件」"。
- 它把上游 `deepseek-ai/deepseek-harness` 的**本地 Web UI、Host 服务和插件系统**集成到原生桌面应用：**固定并原样运行特定上游版本**，自己只提供窗口、托盘、终端、更新与工作配置，并通过 DSH 的插件机制与上游能力组合。
- **桌面壳本身就是一个 DSH 插件**：窗口、托盘、终端、更新、工作配置作为 DSH 插件接入，与第三方插件使用相同的插件组合机制。
- 安装包覆盖 Windows x64、macOS Universal、Linux x64 / arm64；README 称无需额外环境（不用装 Node.js、不用敲命令），下载安装即用。
- README 明确声明：这是**独立社区开源项目，与深度求索不存在隶属、合作、授权或背书关系**；仓库目前无深度求索员工或上游官方团队成员参与，GitHub Contributors 中出现的上游贡献者来自 fork 继承与同步的提交历史。
- 内置能力包括：本地 Harness 服务自动启动与管理、系统托盘与窗口集成、手机远程控制（README 称 2.0.9+ 内置）、DSH Community Market 插件市场（内置）。
- 许可 **MIT**（`Copyright (c) 2026 Anywhere Labs`）；主语言 TypeScript 91.3%；默认分支 `master`。

**判断：**（我的评估，未实测）
- **它解决的是"装 DSH"这件事的门槛**：DSH 官方是一个需要 Node + pnpm 的命令行 / Web 工具；DSH Desktop 把"装 Node、跑服务、开浏览器"收进一个安装包，对只想用不想配环境的用户价值最直接。
- **"桌面本身也是插件"是它最有辨识度的设计主张**：上游固定不动、桌面壳以插件身份接入，理论上能与同一上游版本兼容的社区插件共处同一运行时——这是它区别于"换壳打包器"的关键。但这也意味着**宿主版本一变、整条兼容链都要重对**（见"使用前需要注意"）。
- **品牌与归属要把话说清**：项目名直接用了"DeepSeek Harness"商标，README 也专门写了免责声明（不隶属、不合作、未授权、不背书，命名只为说明兼容性）。**信任时应把它当社区项目，而非官方桌面端**。
- **可信度**：README 结构完整，含用户指南 / FAQ / 隐私政策 / 架构说明 / 插件生态倡议书等文档入口，工程化信号明显；但本文**未 clone、未安装、未运行**，功能描述来自 README 与元数据。

## 项目信息

| 项 | 值 |
| --- | --- |
| 仓库 | `anywhere-labs/deepseek-harness-desktop`（canonical `dsh-desktop`） |
| 描述 | `为 DeepSeek Harness (DSH) 插件生态打造的现代化桌面端解决方案。万物皆「插件」，桌面本身也是「插件」。` |
| 许可 | **MIT**（`Copyright (c) 2026 Anywhere Labs`） |
| 主语言 | **TypeScript 91.3%** |
| 技术栈 | Electron 桌面壳 + 固定上游 DSH 源码（`deepseek-harness/` 子模块继续用其自身 pnpm workspace）+ Cordis 插件体系；外层仓库用 Yarn |
| 关注度 | ungh **37090 Star / 1678 Fork / 79 关注** vs shields **37k / 1.7k** |
| 社区 | **314 个开放 Issue、49 位贡献者**（shields） |
| 创建 / 推送 | **2026-08-13 创建**、`pushedAt` **2026-11-30**（`updatedAt` 2026-11-30；shields 报 last-commit=today） |
| 默认分支 | **`master`** |
| Release | **30**（最新 `v2.0.24-beta.2`，2026-11-23） |
| 文件数 | **7198**（ungh 文件清单，属下界；vendor 5445 / dsh-plugin-desktop 461 / dsh-plugin-desktop-beta 413 / dsh-desktop-next 405 / patches 132 / dsh-community-market 103 / .agents 95 / scripts 44 / dsh-community-fabric 33 / docs 22） |
| 官网 | <https://dshdesktop.cn> |

## 功能与形态

- **桌面端封装**：把上游 DSH 的本地 Web UI 带到原生桌面；自动启动和管理本地 Harness 服务，集成系统托盘与桌面窗口，无需安装 Node.js 或执行命令。
- **平台与包格式**：Windows x64（NSIS 安装程序）、macOS Universal（DMG 拖入 Applications）、Linux x64 / arm64（deb / AppImage / tar.gz，仅发布在 GitHub Release；发布页含 `SHA256SUMS.txt`）。
- **手机远程控制**：通过 iOS 和 Android 远程连接 Desktop，在手机上发起任务、查看 Agent 进度（README 称 2.0.9+ 已内置）。
- **内置插件市场**：DSH Community Market，提供插件发现、详情、安装与管理；另有 `dsh-community-fabric`（统一插件 contract 草案）与 `dsh-community-market` 目录。
- **首启向导（Setup Wizard）**：未初始化的 profile 首次启动先显示向导，可设窗口模式 / 系统材质、插件市场、通知、是否用系统默认浏览器打开及 Web 访问范围；完成或跳过后才启动 Host 与主窗口。
- **Web 服务访问范围**：默认仅监听本机回环；"用浏览器打开"不改网络暴露范围；局域网访问是独立可选设置（详见下节）。
- **自动更新请求头**：固定版本检查请求携带 `X-DSH-Desktop-Version` / `X-DSH-Desktop-Channel`（stable / beta）；macOS、Windows 还携带 `X-DSH-Desktop-Installation-Id`（本机生成并持久保存的随机 UUID，非硬件推导；Linux 不发）。
- **通道并存**：稳定版与 Beta 桌面包分别在 `dsh-plugin-desktop/` 与 `dsh-plugin-desktop-beta/`，另有 `dsh-desktop-next`。
- **开发方式**：外层仓库用 Yarn，固定的 `deepseek-harness/` 子模块继续用自己的 pnpm workspace；`corepack yarn dev` 起开发，`corepack yarn check` 做 headless 检查（README 自述）。
- **文档入口**：用户指南、FAQ、隐私政策、为什么做 DSH Desktop、插件开发、插件生态倡议书、架构说明、桌面插件接口说明等。

## 使用前需要注意

- **⚠️ 非官方、且与深度求索无隶属关系**：README 明确该项目是独立社区项目，与深度求索不存在隶属、合作、授权或背书关系；仓库名与品牌直接使用了"DeepSeek Harness"商标。**信任时应按社区项目对待**。
- **⚠️ 局域网访问不提供鉴权**：README 用"危险"标注——向局域网开放后，**所有与你处于同一局域网的人都能直接打开 DSH 并操作你的电脑**，只应在完全信任的网络中谨慎开启。
- **⚠️ 上游版本被"固定"，兼容性靠对该版本**：DSH 处于 developer preview、上游会有破坏性变更；DSH Desktop 固定并原样运行某个上游版本，**只有与该固定版本兼容的插件能用**，升级上游即需重新对齐。
- **⚠️ Linux 版不能在应用内更新**：发现新版本只提示并打开对应发布页，需**手动下载与当前安装方式相同的格式覆盖安装**（deb 用 `apt install` 覆盖，AppImage 替换文件）。
- **⚠️ 自动更新请求会携带本机标识头**：macOS 与 Windows 会发送本机生成并持久保存的随机 UUID（`X-DSH-Desktop-Installation-Id`），Linux 不发；介意者需知悉这一出站元数据。
- **⚠️ 仓库体积大**：ungh 文件清单即 7198 项，其中 `vendor/` 占 5445 项；由于未 clone，本文对技术栈与目录的判断只来自 README 与文件清单。
- **⚠️ 本文未实测**：**未 clone、未安装、未运行、未审计源码**；上文功能除 README 明确表述外均为文件清单推断或元数据，引用前请自行核对当前版本。
- **⚠️ README 里的徽章、图示与相对图片链接在本文已改写为纯文本或 https 绝对链接**；关注度数据为 2026-12-02 快照。

## 什么时候会再看

- 想让 DSH 在桌面上一键可用（尤其 Windows / macOS 用户）时。
- 想研究"**固定上游 + 插件化桌面壳**"如何把桌面本身做成一枚插件时。
- 需要对比 DSH 生态里的几种桌面 / 客户端形态（Electron 壳、Tauri、手机客户端）时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **它封装与固定的宿主**：[deepseek-harness：DeepSeek 开源的 Agent 框架](deepseek-harness-DeepSeek开源Agent框架.md)——本篇是把上游 DSH 固定版本封进桌面 App，那篇是宿主本体（developer preview、会有破坏性变更）；"固定上游"这一前提正是桌面端能否长期跟进的关键。
- **DSH 生态里另一枚"可视化插件市场"**：[dsh-market：DSH 可视化插件市场](dsh-market-DSH可视化插件市场.md)——本仓库内置的是 DSH Community Market，本篇可对照"桌面端自带的插件市场"与"装机后装进 DSH 的可视化市场"两条发现路径。
- **同为 DSH 的"整装外壳"，形态不同**：[dsh-Go：DeepSeek Harness 的安卓客户端](dsh-Go-DeepSeek-Harness的安卓客户端.md)——那篇把 Ubuntu + Node.js + dsh 打包进 **Android App**，本篇是 **桌面 App**；可对照"手机端"与"桌面端"两种封装。
- **生态里的第三方插件目录**：[dsh-plugins-store：DSH 插件市场](dsh-plugins-store-DSH插件市场.md)——那是一个基于 Topic 自动收录的插件目录，可对照"社区目录"与"内置市场"两种发现方式。
- **相关对照**：[dsh-dafeiyu：桌面常驻的大鱼 DSH 伴侣，用原生窗口显示真实任务状态](dsh-dafeiyu-桌面常驻的大鱼DSH伴侣.md)——记录一个由 DeepSeek Harness（DSH）插件启动、随 DSH 一起退出的**桌面原生伴侣**：透明、无边框、始终置顶，用 DSH 会话事件显示思考 / 查找 / 修改 / 执行 / 验证 / 等待确认 / …。
- **相关对照**：[dsh-web：DeepSeek Harness 的 Web 插件聚合生态](dsh-web-DeepSeek-Harness的Web插件聚合生态.md)——一个把 DSH Web GUI 插上"全家桶"的插件生态：任务看板、梁神模式、智能体小队、实时浏览器视图、手机远程、SSH 运维、用量统计、皮肤……以 25 个 `@linxin666/dsh-*` 包按需挂载。

## 参考来源

- 仓库主页与 README（`master` 分支，核验日期 2026-12-02）：<https://github.com/anywhere-labs/deepseek-harness-desktop>
- 官网：<https://dshdesktop.cn>
- 许可证文件：`LICENSE`（MIT，`Copyright (c) 2026 Anywhere Labs`）
- 元数据：ungh.cc（repos / files / releases）与 shields.io 徽章，2026-12-02

以上信息核验于 2026-12-02：阅读 `master` 分支 `README.md`、`LICENSE`、文件清单（7198 项）与 ungh.cc / shields.io 元数据。**未 clone、未安装、未运行、未审计源码**，文中功能与技术栈除 README 明确表述外均为文件清单推断或元数据，未经实测。
