# dsh-dafeiyu：桌面常驻的大鱼 DSH 伴侣，用原生窗口显示真实任务状态

> 记录一个由 DeepSeek Harness（DSH）插件启动、随 DSH 一起退出的**桌面原生伴侣**：透明、无边框、始终置顶，用 DSH 会话事件显示思考 / 查找 / 修改 / 执行 / 验证 / 等待确认 / 完成 / 错误等真实状态。先记住三个取舍：**软件代码是 MIT，但角色素材来自 `PC2005-cloud/dsh-pet`、另有独立素材许可，MIT 不覆盖素材**；**平台支持不齐——Windows 随包带 Helper，Linux arm64 要回退 Python + PySide6，macOS 仍标实验性**；**WebUI 与官方桌面端是两个 profile，装在一端不会自动出现在另一端，两端都启用会各起一个原生角色**。本笔记未 clone、未安装、未运行、未复现任何功能。

- 状态：草稿
- 最近核验：2026-12-02（阅读 `main` 分支 `README.md`（7,772 字符 / 144 行）、文件清单（3,616 项，ungh 下界）、`LICENSE`、ungh.cc / shields.io 元数据；**未 clone、未安装、未运行、未下载 npm 包或 Release 资源**）
- 适用范围：DSH 用户（浏览器 WebUI 的 `web` profile 或官方桌面端的 `desktop` profile）；原生角色需 Host 所在桌面有图形环境；Node.js 仅在不使用官方桌面端内置安装环境时需要

## 核心结论

**事实：**

- 描述（API 原文）：`Desktop-native BigFish companion for DeepSeek Harness — real Agent status, always on top on Windows.`
- README 定位：大肥鱼由 DSH 插件启动、随 DSH 一起退出；**透明、无边框、始终置顶的原生窗口**，让用户在编辑器、浏览器或其他应用中也能看到 Agent 的工作状态。
- 状态与信息（README）：显示**真实任务状态**（思考、查找、修改、执行、验证、等待确认、完成、错误）；展示项目、步骤、多任务与 DSH 提供的待办进度，没有真实进度时显示阶段；在状态气泡与设置页显示 DeepSeek 余额，区分 API Key 与已登录账户；兼容 WebUI 与官方桌面端的共享客户端，两个客户端使用各自的插件配置；支持拖动、摸头、戳身体、碰尾巴，以及大小、气泡、声音与减少动态设置；可选在 DSH 页面右下角显示轻量角色（默认关闭）。
- README 明确：**状态来自 DSH 会话事件，大肥鱼不会读取屏幕**；推理强度与进度只显示上游实际提供的信息。
- 客户端区分（README 表）：浏览器 WebUI 用 `web` profile，入口 `http://127.0.0.1:3080/`；官方桌面端用 `desktop` profile，通过 `dsh://open` 唤起桌面应用。**WebUI 中安装的插件不会自动出现在桌面端；两边都启用会各自启动原生角色**；第三方桌面包装器可能仍使用 `web` profile。客户端包的 `platform: web` 也适用于官方桌面端（官方 Electron 应用使用同一套 Web 客户端），原生角色由对应 Host 启动。
- 安装口径（README）：npm 包 `dsh-dafeiyu@0.1.23`，Windows / Linux / macOS 共用**一个 `.tgz` 包**；GitHub 自动生成的 Source code（zip / tar.gz）是源码、不是安装包。官方桌面端推荐在应用内插件面板安装；用命令行装 `desktop` profile 时**必须用桌面应用自带的 `dsh`**，独立安装的 npm / `npx @deepseek-ai/dsh` CLI 不能修改官方桌面端 profile。
- 余额显示（README）：默认出现在状态气泡底部与设置页；自动来源优先用 DSH 模型设置中的 DeepSeek API Key，未配置时尝试已登录账户；API Key 走 `/user/balance`，账户走 DSH 的 DeepSeek 账户服务；每分钟自动刷新，手动刷新最快每 5 秒一次；失败时保留上次成功结果并标明"上次查询"；自定义网关需实现相同的 `/user/balance`；**README 称 API Key、登录凭据和上游原始错误不会进入余额页面、角色消息或事件流**；没有余额凭据也能正常显示任务状态，可关闭余额显示。
- 平台矩阵（README）：Windows 10 / 11 x64 随包提供 Helper，WSL2 可通过 Windows 互操作启动；Linux x64 随包提供 Qt Helper，需要图形桌面、glibc 2.35+，Ubuntu 24.04 有验收记录；Linux arm64 **包里没有随架构 Helper**，会自动回退到 Python Helper，需要 `python3` 与 `PySide6>=6.7,<7`，缺失时会写明确日志；macOS 12+ 为原生 Swift / AppKit Helper、Universal 构建，**实验性支持**。
- README 说明：标准安装包已包含 Helper，**不需要自己安装 Python 或运行 Helper**；从源码使用时需自行构建；macOS 小字号与拖动边缘已修复并通过 CI，但仍需真实机器验证视觉效果与多屏操作。原生角色显示在 **Host 所在的桌面**；远程服务器、无图形环境和浏览器客户端不在同一台机器时，需先确认 Host 运行位置。
- 更新与排错（README）：WebUI 用户完全退出 DSH 后执行 `dsh plugin --profile web update dsh-dafeiyu`；**官方桌面端 `0.2.0-rc.2` 暂不支持应用内自动更新**，需卸载后重装或使用自带命令；首次启动要把约 100 MB 的 Qt 运行库解压到临时目录，杀毒软件实时扫描可能让冷启动明显变慢，首次就绪等待上限已放宽到 180 秒（之后 60 秒）。
- 素材与授权（README）：当前动态素材来自 `PC2005-cloud/dsh-pet`，以来源的 **24 fps** 转成透明 WebP 帧；当前清单含 **16 组动作、3,444 帧**，画布 412 × 344；**软件代码与角色素材适用不同授权**，需完整阅读 `ASSET_LICENSE.md`、`assets/dsh-pet-LICENSE.txt` 与 `LICENSE`；旧版素材及社区拖拽图片保留在 `legacy/`，不随 npm 包分发。
- 许可：根 `LICENSE` 为 **MIT**（`Copyright (c) 2026 QCYTSN`）。
- 时间与发行：2026-08-14 创建，`pushedAt` 2026-10-29；**30 Release**（达 ungh 30 条上限，视为至少 30；最新 `v0.1.23`，2026-10-29）。

**判断（未经实测）：**

- **它在 DSH 生态里算"有真实工程投入"的那一档。** 30 条 Release、9 位贡献者、持续到 2026-10 的推送，且有 CI 构建三平台 Helper、验收记录与更新 / 回退文档——比同生态里只有个位数 Star 的插件成熟得多。但版本仍是 `0.1.x`，且 0.1.19–0.1.23 连续修补 Helper 冷启动、透明区点击穿透、跨显示器拖动等平台问题，**说明跨平台桌面层仍在爬坑**。
- **它做的是"展示伴侣"，不是"加能力"。** 只读 DSH 会话事件、不读屏幕、不发起模型调用；价值在于"把 Agent 状态放桌面可见"。这类插件的风险点不在模型侧，而在**平台打包、素材授权与凭据读取**。
- **最大的法律 / 分发注意点是素材与代码许可分离。** 根 MIT 只覆盖代码；角色素材来自上游 `dsh-pet`，有自己的许可与署名要求，**不能把"仓库 MIT"等同于"整套素材可随意再用"**。
- **两个 profile 的隔离是真实的可用性陷阱。** WebUI 装的不会出现在桌面端；两端都开会各起一个原生角色；命令行改 `desktop` profile 还必须用应用自带的 `dsh`。README 写得很清楚，但第一次用容易踩。
- **可信度：** 未 clone、未安装、未运行；上述功能与平台矩阵均来自 README，未独立验证。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [QCYTSN/dsh-dafeiyu](https://github.com/QCYTSN/dsh-dafeiyu) |
| 描述（API） | `Desktop-native BigFish companion for DeepSeek Harness — real Agent status, always on top on Windows.` |
| 许可证 | **MIT**（`LICENSE`，`Copyright (c) 2026 QCYTSN`，**仅覆盖软件代码**）；角色素材另有 `ASSET_LICENSE.md` / `assets/dsh-pet-LICENSE.txt` |
| 主语言 | **JavaScript 54.1%**（shields.io `languages/top`，2026-12-02） |
| 技术栈 | JavaScript / Node.js DSH 插件；原生 Helper（Windows 随包、Linux Qt、Linux arm64 Python + PySide6、macOS Swift / AppKit）；透明 WebP 帧素材；npm 包 `dsh-dafeiyu` |
| 关注度 | **631 Star / 59 Fork / 1 关注**（ungh.cc，2026-12-02）；shields 报 636 / 60（关注徽章读取失败） |
| 开放 Issue / 贡献者 | **9 开放 Issue**（shields.io，2026-12-02）、**9 贡献者**（项目元数据；shields 贡献者徽章读取失败） |
| 维护状态 | **2026-08-14 创建**；`pushedAt` 2026-10-29（ungh）；last-commit 徽章 "october" |
| 默认分支 | `main` |
| 发行版 | **30 Release**（达 ungh 30 条上限，视为至少 30；最新 `v0.1.23`，2026-10-29） |
| 体积 | **3,616 文件**（ungh 文件清单，属下界）；顶层 assets:3,453、legacy:54、test:27、docs:14、runtime:14、native:13、src:12 及若干根文件 |

## 功能与形态

- **桌面原生窗口**：透明、无边框、始终置顶；由 DSH 插件启动、随 DSH 退出，显示在 Host 所在桌面。
- **真实任务状态**：思考 / 查找 / 修改 / 执行 / 验证 / 等待确认 / 完成 / 错误，以及项目、步骤、多任务、待办进度；无真实进度时退回阶段显示。
- **余额看板**：气泡底部与设置页显示 DeepSeek 余额，区分 API Key 与已登录账户来源；每分钟自动刷新，失败保留上次结果。
- **互动与设置**：拖动、摸头、戳身体、碰尾巴；角色大小、气泡、提示音、减少动态、安静 / 标准 / 活泼等设置；可选页面内轻量角色（默认关闭）。
- **双客户端支持**：浏览器 WebUI 的 `web` profile 与官方桌面端的 `desktop` profile 各自配置、各自启动原生角色；共享同一套 Web 客户端。
- **多平台 Helper**：Windows 随包 Helper；Linux x64 Qt Helper；Linux arm64 回退 Python + PySide6；macOS 原生 Swift / AppKit（实验性）。
- **素材帧清单**：16 组动作、3,444 帧透明 WebP，画布 412 × 344；旧素材留在 `legacy/`、不进 npm 包。

## 使用前需要注意

- **⚠️ 代码 MIT 不等于素材可以用**：角色动画来自上游 `PC2005-cloud/dsh-pet`，适用独立素材许可；根 `LICENSE` 只覆盖软件代码，**二次分发 / 商用前必须读 `ASSET_LICENSE.md` 与 `assets/dsh-pet-LICENSE.txt`**。
- **⚠️ WebUI 与官方桌面端是两个 profile，容易装错 / 重复启动**：`web` 与 `desktop` 各自配置，WebUI 装的不会自动出现在桌面端；两端都启用会各起一个原生角色；用命令行改 `desktop` profile 时**必须用桌面应用自带的 `dsh`**，独立 npm CLI 改不了。
- **⚠️ 版本仍是 `0.1.x`，桌面端自动更新缺失**：官方桌面端 `0.2.0-rc.2` 暂不支持应用内自动更新，需卸载重装或使用自带命令；README 记录 0.1.19–0.1.23 连续修补平台问题，说明跨平台层仍在快速迭代，**升级前要能回退**。
- **⚠️ 平台支持不齐**：Linux arm64 **没有随架构 Helper**，要 `python3` + `PySide6>=6.7,<7`；macOS 仍标实验性；原生角色只显示在 **Host 所在桌面**，远程服务器 / 无图形环境 / 浏览器客户端不在同一台机器时看不到。
- **⚠️ 首次启动有体积与等待成本**：首次要把约 100 MB 的 Qt 运行库解压到临时目录，杀毒软件实时扫描可能让冷启动明显变慢，首次就绪等待上限 180 秒；这是本地磁盘 / 性能的实质开销。
- **⚠️ 余额显示会读取 DSH 中的 DeepSeek 凭据**：自动来源优先用 DSH 模型设置里的 API Key，或已登录账户服务；自定义网关必须实现相同的 `/user/balance`，否则查询失败。README 称凭据与上游原始错误不会进入界面 / 消息 / 事件流，但**这一点本笔记未核验**。
- **⚠️ 未 clone、未安装、未运行、未下载 Release 包**：以上功能、平台矩阵、素材授权说明均来自 README 与文件清单；"已整理"不等于"已验证"。
- **⚠️ README 中的徽章 / 相对图片链接已改写为纯文本或 https 绝对链接**；关注度等元数据为 2026-12-02 快照，shields 与 ungh 数值略有出入。

## 什么时候会再看

- 想给 DSH 加"桌面常驻状态显示"类插件、比较"只读会话事件"与"读屏幕 / 自动化操作"两种路线时。
- 想评估一个**跨平台原生 Helper 打包**（Windows Qt / Linux arm64 Python / macOS Swift）的实际维护成本时。
- 想在 DSH 生态里找"有持续 Release 与多贡献者"的插件作为对照样本时。
- 想核对"软件 MIT + 角色素材另许可"这类拆分授权在分发时的边界时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同生态的桌面端**：[dsh-desktop：为 DeepSeek Harness 打造的插件化桌面端](dsh-desktop-为DeepSeek-Harness打造的插件化桌面端.md)——那篇把 DSH 的 Web UI / Host / 插件系统封进原生桌面应用；本篇是跑在 DSH 之上、只负责状态展示的伴侣。可对照"桌面壳"与"桌面挂件"两种形态。
- **同为 Windows 桌面角色 / 桌面陪伴**：[TooDesktop：Windows 动态壁纸与桌面角色的本地 AI 桌面](TooDesktop-Windows动态壁纸与桌面角色的本地AI桌面.md)——那篇是含动态壁纸、聊天陪伴与本地 AI 创作的完整桌面；本篇只显示 DSH Agent 状态、不发起模型调用。可对照"桌面 AI 主机"与"状态伴侣"的边界。
- **同生态的移动客户端**：[dsh-Go：把 DeepSeek Harness 装进 Android 手机的客户端](dsh-Go-DeepSeek-Harness的安卓客户端.md)——那篇把 DSH 带到手机；本篇把 DSH 状态放到桌面。可对照"远程接入"与"本机展示"两种落点。
- **宿主框架**：[deepseek-harness：DeepSeek 开源的 Agent 框架](deepseek-harness-DeepSeek开源Agent框架.md)——本篇是它的第三方插件；宿主仍处 developer preview，插件需按版本适配。

## 参考来源

- GitHub 仓库：<https://github.com/QCYTSN/dsh-dafeiyu>
- README / 许可：<https://github.com/QCYTSN/dsh-dafeiyu/blob/main/README.md>、<https://github.com/QCYTSN/dsh-dafeiyu/blob/main/LICENSE>、<https://github.com/QCYTSN/dsh-dafeiyu/blob/main/ASSET_LICENSE.md>
- 元数据来源：ungh.cc（`repos` / `releases` / `files`）与 shields.io 徽章，均于 2026-12-02 核验

以上信息核验于 2026-12-02：均按 `main` 分支 `README.md`、3,616 项文件清单与 `LICENSE`、ungh.cc / shields.io 元数据整理。**未 clone、未安装、未运行**；功能描述除 README 明确表述外为文件清单推断，未独立验证。
