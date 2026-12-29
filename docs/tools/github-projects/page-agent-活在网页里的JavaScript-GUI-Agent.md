# Page Agent：活在网页里的 JavaScript GUI Agent

> 阿里开源的“页面内 GUI Agent”：给任意 Web 页面引入一段脚本，页面就有能用自然语言操作界面的 Agent，而不是从外部浏览器自动化。29.8k Star、30k 级热度，MIT，但这也意味着 Agent 直接住在业务 DOM 里——提示注入、登录态与误操作风险要一起看。

- 状态：草稿
- 最近核验：2026-12-29（读 `main` 分支 `README.md` 前段（6,517 字符）、`package.json`、ungh 文件清单（252 项）、Release 与元数据；**未引入脚本、未装 npm 包/Chrome 扩展、未打开 Demo、未执行任何自然语言操作**）
- 适用范围：Web 页面内 JavaScript Agent（README 指向 npm 包 `page-agent`、Chrome 扩展与在线 Demo/文档）；模型/后端接入未在摘要中核验

## 核心结论

- **它是什么**：`alibaba/page-agent` 的定位是 “The GUI Agent Living in Your Webpage. One script gives any web page its own AI agent.”；它是**页内** JavaScript GUI Agent，用自然语言控制网页界面，和 Playwright/无头浏览器等“页外驱动”路线不同，直接运行在页面上下文里。
- **热度与工程**：ungh **29,825 Star / 2,636 Fork / 95 关注**；shields **30k Star / 2.6k Fork / 51 open Issue / 33 contributors / MIT / 82.6% 顶层语言**；创建 2025-09-23，2026-12-28 仍有推送；**252 项文件**（`.tsx` 83、`.ts` 65、`.json` 26、`.md` 23、`.js` 24），`packages/` 206；根 `package.json` 为 `root` 1.12.4、MIT、私有、ESM；README 为英文，附中文文档 `docs/README-zh.md`、Demo、文档站、Chrome Web Store 扩展与 HN 讨论链接。
- **发布节奏**：**30 个 Release（ungh 截断）**，最新 `v1.12.4`（**2026-09-06**）附件 426 KB；此前 `v1.12.3`（2026-09-05）、`v1.12.2`（2026-07-16）。npm 包最新版本/根 package 版本 1.12.4 与 Release 节奏需另核；2026-12 仍有代码推送但 9 月后无新 Release。
- **上层形态**：README 同时提供“一行集成”“NPM 安装”和 Chrome 扩展徽章（并显示扩展评分）；仓库 `packages/` 承载多个包，`.github/` 有 CI，`docs/` 有文档；具体模型/API key/费用与浏览器兼容性需看完整文档，本笔记未展开。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [alibaba/page-agent](https://github.com/alibaba/page-agent) |
| GitHub 描述 | JavaScript in-page GUI agent. Control web interfaces with natural language. |
| 许可 | **MIT**（根目录 `LICENSE`、package 一致） |
| 主语言 | TypeScript + TSX（`.tsx` 83、`.ts` 65；shields 顶层语言 82.6%） |
| 统计（ungh） | **29,825 Star / 2,636 Fork / 95 关注**；shields：**30k Star / 2.6k Fork / 51 open Issue / 33 contributors** |
| 创建 / 更新 / 推送 | **2025-09-23T09:30:17Z / 2026-12-28T22:04:28Z / 2026-12-28T18:30:43Z** |
| 默认分支 / Release | `main`；**30 个 Release（ungh 截断）**，最新 `v1.12.4`（2026-09-06），前两版 v1.12.3、v1.12.2 |
| 文件清单 | **252 项（ungh 下界）**：`packages/`（206）、根目录 12、`.github/`（9）、`docs/`（8）、`scripts/`（7）、`.agents/`（5）、`.vscode/`（3）、`.husky/`（2） |
| 包信息 | 根 `package.json`：`root` 1.12.4、`description` “AI-powered UI agent for web applications”、MIT、private、ESM；npm 核心包名 `page-agent`（README 徽章） |
| 入口 | README 提供 One-line integration / NPM Installation、Demo、文档站、Chrome 扩展（Web Store 评分徽章）、CI 徽章与 Trendshift |

## 功能与形态

**（一）页内运行，不需要外部浏览器驱动。** 一段脚本注入后，Agent 与页面共享 DOM、JS 环境与事件循环，可直接理解/操作页面控件；README 以 “Control web interfaces with natural language” 定义核心用途，适合在页面内嵌助手、操作向导或业务系统 Copilot。

**（二）多种使用路径。** README 列 Features、Use Cases、Quick Start（One-line integration、NPM Installation）、Contributing、License、Acknowledgments；仓库另有 Chrome 扩展评分徽章与扩展链接，意味着既有开发者嵌入，也有浏览器扩展形态；`docs/` 含中英文文档，Demo 在 GitHub Pages。

**（三）工程化程度。** `packages/` 206 项、`.github/` CI、`scripts/`、`.husky/` 说明是 monorepo，有发布与格式/测试流水线；根包版本 1.12.4、Release 30 个，32+ 贡献者（shields 33），MIT 许可。热度和治理看起来正规，但不代表已通过安全审计。

**（四）依赖模型与页面上下文。** Agent 要理解自然语言并执行界面动作，必然读取页面内容并调用某个 LLM/服务（README 摘要未展示具体配置）；因此页面中的不可信文本、隐藏指令、登录态与用户数据都会进入 Agent 的上下文，隐私和提示注入是采用前必须设计的边界。

## 使用前需要注意

- **⚠️ 页内提示注入**：网页内容本身（评论、邮件、搜索片段、第三方广告、用户上传文件）能被 LLM 读到并影响动作；恶意页面可诱导 Agent 点击危险按钮、提交表单、复制/泄露页面敏感信息。需隔离不可信内容、限制可操作区域与动作白名单。
- **⚠️ 登录态与破坏性操作**：Agent 在用户已登录页面内操作，可能转账、删数据、改配置、发送消息或授权；必须人审/确认高风险动作、最小权限账号、sandbox/测试环境先行，不要直接接管生产后台。
- **⚠️ 数据流向第三方模型**：页面 DOM、聊天/客户数据、密钥与凭据可能在推理时发送到外部模型 API；需确认供应商、数据保留与合规，不要在含敏感受保护数据的页面直接启用。
- **⚠️ 扩展/一行脚本的供应链**：Chrome 扩展拥有页面上下文与广泛站点权限；一行集成脚本和 npm 包都需要锁定版本、校验来源与 CSP，避免供应链被投毒。Demo 页面与文档站也应与生产分域使用。
- **⚠️ 版本/兼容性未实测**：最新 Release 为 2026-09-06，虽然 12 月仍有 push；页面框架（React/Vue/SVG/Canvas/Shadow DOM/iframe）与浏览器兼容性、动作成功率、延迟与成本都未验证。
- **⚠️ 未实测**：未装扩展、未导入脚本、未连接模型或运行 Demo；所有功能来自 README 前段/文件清单/元数据。

## 什么时候会再看

- 要在自己的 Web 应用内嵌一个自然语言界面助手（而非外部自动化浏览器）时。
- 对比 Page Agent 与 Obscura/Playwright/Agent Desktop 等“页内 vs 页外”Agent 操作路径时。
- 研究页内 AI Agent 的提示注入、登录态、高风险动作确认与数据合规边界时。

## 相关笔记

- [Obscura：面向 AI Agent 与网页抓取的无头浏览器](Obscura-面向AI-Agent与网页抓取的无头浏览器.md)
- [Agent Desktop：给 AI Agent 用的桌面操作 CLI](agent-desktop-给AI-Agent用的桌面操作CLI.md)
- [返回 GitHub 项目收藏索引](README.md)

## 参考来源

- [alibaba/page-agent（GitHub）](https://github.com/alibaba/page-agent)
- [项目 README](https://github.com/alibaba/page-agent/blob/main/README.md)
- [中文文档](https://github.com/alibaba/page-agent/blob/main/docs/README-zh.md)
- [项目文档站](https://alibaba.github.io/page-agent/docs/introduction/overview)
- [ungh.cc 仓库元数据](https://ungh.cc/repos/alibaba/page-agent)

> 核验说明：以上基于 2026-12-29 的 README 前段、package.json、Release 与 ungh / shields 快照；未安装扩展、未运行页面操作或模型调用，功能、安全与兼容性均未验证。
