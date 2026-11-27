# WorkDaddy：给 WorkBuddy / CodeBuddy 桌面端做增强与多账号管理的本地注入助手

> 记录这个"用 Chrome DevTools Protocol 给**第三方闭源桌面客户端** WorkBuddy / CodeBuddy 注入增强面板"的本地工具；也记下使用前必读的几点：**它读写该客户端的本地数据与多账号凭据**、**多账号管理与"无人值守跑长任务"触碰凭据与自动化边界**、**可能违反上游服务条款**、且**客户端升级易失效**。

- 状态：草稿
- 最近核验：2026-11-27（阅读 `main` 分支 `README.md`（全文，14,004 B）与文件清单（369 项）、根 `LICENSE`（1,200 B）、仓库梗概与元数据（ungh.cc / shields.io）；另择要读了 `README_ja.md`；**未 clone、未下载任何安装包、未安装或运行任何脚本、未连接任何客户端、未实测任何功能、未审计源码**）
- 适用范围：macOS 11+ / Windows 10/11 / Linux 上**已安装并登录 WorkBuddy（国内版 / 国际版 WorkBuddy AI）或 CodeBuddy（CN / 国际版，仅 Electron 智能体窗口）** 的用户；想参考"用 CDP 给闭源 Electron 客户端做界面注入 + 本地守护进程 + 本地 HTTP API"这类做法的工具作者

## 核心结论

**项目自述（事实）**：自述为"**WorkBuddy、CodeBuddy 桌面端增强助手**"——一个基于 **Chrome DevTools Protocol (CDP)** 的注入工具：**不改官方安装包与签名**，由启动器给客户端多带一个 `--remote-debugging-port=9222` 参数，守护进程 `daemon.js` 通过 CDP 连接运行中的客户端，用 `Runtime.evaluate` 把 `inject.js` 推到渲染进程，在右下角渲染机器人按钮与多标签面板（账号 / 主题 / 会话 / 模型 / 增强 / 自动化 / 电脑 / 关于 / 设置），并在 `127.0.0.1:47832` 起本地 HTTP API。四款客户端 `workbuddy-cn` / `workbuddy-ai` / `codebuddy-cn` / `codebuddy-intl` 各用独立 profile、独立端口（本地 API `47832`–`47835`、渲染器 CDP `9222`–`9225`）。自述功能含：多账号独立备份、点切即用、免退出 OAuth 登新账号、账号加密导入导出；国内版成长计划 / 签到 / 连续活跃天数 / Buddy 解锁与旅行状态查询；Token 与积分用量统计；积分不足时的账号切换建议；模型限流与预计解封时间；自动化任务（GitHub / Gitee 发现导入、自然语言创建、手动 / 事件 / 定时触发）；**权限弹窗免打扰**；暂存提示词与快捷短语；六种主题（含**毛玻璃**与视频壁纸）；跨账号会话迁移与会话分支；模型同名管理；防休眠；**异常中断会话自动续接**。自述"账号与配置全部留在本机"。

**我的判断（未经实测）**：这是"**给闭源客户端做界面 / 体验增强**"这一类里做得相当工程化的一份——**本地回环 CDP 注入、不动官方二进制与签名、有约 180 个 `.test.js` 测试与跨平台打包脚本**，比"直接改客户端文件"的做法侵入性小。但必须强调三件事：**① 它读写的是第三方闭源客户端（WorkBuddy / CodeBuddy）的本地数据与登录态，并管理多账号凭据**——这会触碰上游服务条款与账号合规边界（自述与官方"无隶属关系、未获授权"）；**② "多账号独立备份 + 免退出 OAuth 登新账号 + 加密导出含可恢复登录态的 token"与"无人值守跑长任务"涉及凭据保管与自动化边界**，token 泄露风险需自行评估；**③ CDP 注入强绑定客户端界面结构**，上游改版可能失效（自述"界面没大改就照常工作"）。所有功能与描述**均照录 README / 文件清单，我未安装、未连接、未实测任何一项**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | babygoton/WorkDaddy |
| 描述（自述） | WorkBuddy、CodeBuddy 桌面端增强助手：签到 / 猫猫旅行成长计划查询、多账号独立备份、点切即用；免打扰模式让 AI 无人值守跑长任务；跨账号会话迁移、异常中断自动续接；暂存 / 快捷提示词；毛玻璃主题与更多实用功能 |
| 许可证 | **AGPL-3.0-or-later**（根 `LICENSE`，1,200 B，`Copyright (C) 2024-2026 WorkDaddy Contributors`，带项目附加声明）；README 徽章与「许可与声明」节亦称 [GNU Affero General Public License v3.0]。注：**shields.io / GitHub 报 `not identifiable`（官方许可识别未命中）——与文件实际内容不一致，两源并存** |
| 主语言 | 未在仓库元数据中给出明确标签；shields `languages/top` 报 **92.4%**（推断以 **JavaScript 为主**，2026-11-27） |
| 技术栈 | **Node.js**（自述要求 **≥22.13**）；通过 **CDP 注入渲染进程**；本地守护进程 + 本地 HTTP API（`127.0.0.1:47832` 起）；打包脚本覆盖 macOS DMG / Windows `Setup.exe` + Portable ZIP / Linux DEB（`amd64`、`arm64`） |
| 关注度 | **3,491 Star / 381 Fork / 7 关注**（ungh.cc，2026-11-27）/ **3.5k Star / 387 Fork**（shields，两源略有差异） |
| 开放 Issue / 贡献者 | **182 开放 Issue**、**15 贡献者**（shields.io，2026-11-27） |
| 维护状态 | **2026-08-18 创建**；`updatedAt` 2026-11-26、`pushedAt` 2026-11-22（ungh.cc）；shields `last-commit` 报 "last sunday"、`created-at` 报 "august" |
| 默认分支 | `main` |
| 发行版 | **≥30 个 Release（疑似上限 30）**，最新版本标注 **1.2.23**（ungh.cc，2026-11-27） |
| 体积 | **369 文件**（ungh 文件清单）。顶层含 `README.md` / `README_en.md` / `README_ja.md` / `LICENSE` / `AGENTS.md`、`scripts/`（大量 `.js` `.sh` `.ps1` `.vbs` 与打包 / 安装 / 卸载脚本）、`test/`（约 180 个 `.test.js`）、`tools/`（`markdown-preview`、`toast-runtime`）、`schemas/`、`examples/automation-packages/`、`docs/images/` |

## 功能与形态

- **运行形态**：先装并登录对应官方客户端，再装匹配品牌的增强包（`WorkDaddy` / `WorkDaddy AI` / `CodeDaddy CN` / `CodeDaddy`）；四款包独立安装、各自账号备份目录。macOS 发布 4 款 DMG、Linux 发布 4 款 DEB、Windows 生成 Setup.exe 与 Portable ZIP（自述，具体资产以 Releases 为准）。
- **注入原理（自述）**：启动器给客户端附加 `--remote-debugging-port=9222`，**二进制与签名原封不动**；`daemon.js` 监听登录 / 认证网络事件 + 文件监听兜底，按 `account.uid` 备份登录信息；`inject.js` 渲染右下角机器人与多标签面板；本地 `127.0.0.1:47832` HTTP API 供面板 fetch 调用。
- **面板能力**：账号（积分 / 签到 / 成长进度 / 限流解封时间 / 加密导入导出）、主题（WorkBuddy 六种外观含跟随系统与毛玻璃 / 视频壁纸；CodeBuddy 仅黑白悬浮机器人）、会话（筛选 / 批量复制删除 / 跨账号自动复制）、模型（备份 / 复制 / 编辑 / 连通测试）、增强（免打扰 / 异常续接 / 会话分支 / 暂存提示词 / 快捷短语）、自动化、电脑（休眠控制）、关于（更新与脱敏错误诊断）、设置（中 / 英）。
- **自动化**：从 GitHub / Gitee 公开仓库"发现任务"导入（导入后保持停用、不覆盖同名 ID）、让 WorkBuddy 用自然语言创建任务；触发方式含手动 / 事件（客户端加载、打开面板、页面就绪、账号切换等）/ 定时；可导出 JSON 或 ZIP。
- **平台机制（自述）**：macOS 启动器用本机 Node.js；Windows 有 Portable ZIP 与 Setup.exe；Linux 发布 DEB 并可选 systemd 用户服务；关闭接管主题后恢复客户端原生主题。
- **源码组织（自述 + 文件清单）**：`scripts/` 内含 `daemon.js`、`inject.js`、`session-*.js`、`automation-*.js`、`credit-*.js`、`workbuddy-*.js`、`codebuddy-*.js`、`theme-*.js` 及大量安装 / 打包脚本；`test/` 覆盖账号、会话、自动化、主题、平台边界等；`schemas/automation-package.v1.schema.json` 定义自动化包格式。

## 使用前需要注意

- **⚠️ 它增强的是第三方闭源客户端**：WorkDaddy 面向 **WorkBuddy / CodeBuddy**（其商标与资源归各自权利人）做界面与体验增强；README 明确"**与两者官方无隶属关系、未获官方授权或认可**"。以注入方式管理其登录态、读写其本地数据，**可能违反上游服务条款**，请自行确认授权与合规边界。
- **⚠️ 会读写本地数据与多账号凭据**：自述"账号备份和本地配置保存在本机"、按 `account.uid` 备份登录信息；**账号导出文件含可恢复登录状态的 token**（新版用密码 + 随机 salt + AES-256-GCM 加密，密码不写入文件）。请像保护密码一样保管导出文件，"免退出 OAuth 登新账号"亦涉及多账号凭据流转。
- **⚠️ "多账号 + 无人值守"触碰自动化与凭据边界**：自述"**免打扰模式让 AI 无人值守跑长任务**"、"跨账号会话迁移 / 异常中断自动续接"、权限弹窗免打扰等功能，本质是**用自动化替代人工确认**。放行零决策弹窗、跨账号搬运会话时，请自行评估对账号安全与平台风控的潜在影响。
- **⚠️ 可能向上游服务发请求**：自述登录、积分等功能会访问 WorkBuddy / CodeBuddy 官方 API，自动更新访问 GitHub Releases，**显式执行模型连通测试时会向你配置的第三方模型地址发送请求及对应 API Key**；"发送错误诊断"（Sentry）默认开启（可关闭，脱敏、自述不含账号 / 会话 / Token / API Key）。
- **⚠️ CDP 注入强绑定客户端版本**：自述"**官方升级 WorkBuddy 后只要界面没大改就照常工作**"——反过来说界面大改即可能失效；CodeBuddy 支持范围为 **Electron 智能体窗口，不含 VS Code 编辑器模式**的增强面板。
- **⚠️ 许可证两源不一致**：根 `LICENSE` 与 README 均为 **AGPL-3.0-or-later**，但 **shields.io / GitHub 报 `not identifiable`（未识别）**；据文件内容判断为 AGPL-3.0-or-later，引用时以文件为准并注明差异。
- **⚠️ 未实测**：本笔记仅据 README / 文件清单 / 元数据整理，**未 clone、未下载安装包、未安装或运行任何脚本、未连接任何客户端、未实测任何功能、未审计源码**；所有功能均照录自述，未独立验证。

## 什么时候会再看

- 想**给 WorkBuddy / CodeBuddy 桌面端**做多账号切换、会话迁移、主题与免打扰增强，且接受其合规与失效风险时
- 想参考"**本地回环 CDP 注入 + 守护进程 + 本地 HTTP API + 按 profile 隔离多客户端**"这类给闭源 Electron 客户端做增强的工程做法时
- 想对照"**给闭源客户端做增强 / 注入 / 换皮**"的不同侵入性路径时（见"相关笔记"）

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同为"给闭源 Electron 客户端做注入式增强"，侵入性不同**：[antigravity2-cn：给 Antigravity 2.0 做零依赖中文汉化的注入包](antigravity2-cn-给Antigravity-2.0做零依赖中文汉化的注入包.md)——那是**解包并重写官方 `app.asar`**（改安装包、可一键还原）；本篇是**不动二进制与签名、运行时 CDP 注入**。可对照"改包"与"运行时注入"两类定制对宿主安装包的侵入性差异。
- **同为"给现成 AI 客户端做界面增强"，挂载点不同**：[agy-powertools：给 Antigravity 2.0 做界面增强与汉化的插件](agy-powertools-给Antigravity-2.0做界面增强与汉化的插件.md)——那是**挂载式插件**（自述只读本地会话记录、不改安装文件）；本篇是**注入面板 + 本地守护进程**，且额外接管登录态与多账号。可对照两类增强对宿主数据与凭据的接触面差异。
- **同为"给 AI 客户端换外观"**：[dsh-client-ui-skin-claude：给 DSH Web 界面换上 Claude 风格皮肤](dsh-client-ui-skin-claude-给DSH-Web界面换上Claude风格皮肤.md)——那是给 DeepSeek Harness **重映射设计 token 的皮肤**（不改宿主源码），本篇把主题（含毛玻璃 / 视频壁纸）作为面板众多能力之一。可对照"纯换皮"与"换皮 + 功能注入"的范围差异。

## 参考来源

- 仓库主页与 `main` 分支 `README.md`（全文，14,004 B）、`README_ja.md`（择要），核验日期 2026-11-27
- 根 `LICENSE`（AGPL-3.0-or-later，1,200 B，含项目附加声明）
- 仓库文件清单（369 项）：`scripts/`、`test/`、`tools/`、`schemas/`、`examples/`、`docs/images/` 等
- 梗概与元数据（Star / Fork / 关注 / 开放 Issue / 贡献者 / 创建与推送时间 / 默认分支 / 文件数 / Release 数）：ungh.cc 镜像与 shields.io，2026-11-27

以上信息核验于 2026-11-27：Star / Release 数 / 版本可能变化。**未 clone、未下载安装包、未安装或运行任何脚本、未连接任何客户端、未实测任何功能、未审计源码**；**CDP 注入原理、多账号备份与导出、免打扰与自动续接、自动化任务、跨平台打包等均为 README 自述，本笔记未独立验证**；许可证据根 `LICENSE` 判定为 **AGPL-3.0-or-later**，而 shields / GitHub 报 `not identifiable`，两者不一致并存；本项目通过注入方式增强 **WorkBuddy / CodeBuddy（第三方闭源客户端）**，**官方无隶属关系**，存在服务条款、账号合规与凭据安全边界，需自行确认。
