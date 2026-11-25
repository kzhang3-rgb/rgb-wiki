# codex-chatgpt-web：在 Codex 里用 ChatGPT 网页模型

> 记录这个把 **ChatGPT Web（含 Pro）当作 Codex 原生模型**来用的桌面启动器——走你自己的 ChatGPT 登录态、**不消耗 Codex 额度**，支持上下文、工具、流式与图片；也记下三个使用前要点：**MIT**、**它是非官方浏览器自动化（不是 OpenAI API，页面选择器一变就会"显式失败"）**、以及**发行包尚未做平台签名（Gatekeeper / SmartScreen 会警告），且浏览器登录态本身就是敏感凭证**。

- 状态：草稿
- 最近核验：2026-11-24（阅读 `main` 分支 `README.md`（约 11.8 KB）、根 `LICENSE`（MIT 全文 1,087 字节）、文件清单（356 项）、Release 列表（达 ungh 30 条上限）、ungh.cc / shields.io 元数据；**未下载安装包、未安装、未登录 ChatGPT、未运行、未配置任何 MCP/harness**）
- 适用范围：**桌面启动器**：macOS 13+（arm64/x64）、**Windows x64**、**Linux x64**；从源码运行需 **Bun 1.4.0**；实际可用性取决于你的 **ChatGPT 账号/工作区**与所选模型

## 核心结论

**项目自述（事实）**：仓库描述为 `Use ChatGPT Web (including Pro) as a native model in Codex — with context, tools, streaming and images, without using Codex quota.`。README 说明：在 Codex 的原生模型选择器里使用你账户可用的 **ChatGPT Web 模型（含 Pro）**，消息经由你**已登录的 ChatGPT Web 会话**处理、受该账号限额约束。

**四个最该记住的点：**

1. **三种运行模式**：**Browser-only**（浏览器里自动发消息，无本地 Codex 工具）、**Full harness（With Automation）**（通过 MCP 把 ChatGPT 的工具调用接回当前 Codex 任务的**文件、终端、工具与审批**）、**Zero Risk**（不读也不操作 ChatGPT 页面，你手动粘贴并发送，再用独立的 MCP 连接器；功能受限但可控）。
2. **Full harness 走官方隧道**：它用官方 [OpenAI tunnel-client](https://github.com/openai/tunnel-client) 把 ChatGPT 工具调用接回本地 Codex 任务，**隧道是出站的**（不暴露公网 IP、不开入站端口、不需路由转发），并可走系统代理。
3. **安全边界写得很直白**：README 明说这是**非官方浏览器自动化、不是 OpenAI API**，**ChatGPT UI 改版会让选择器失效**，且"漂移会**显式失败**而非静默切换模型/传输"；同时提醒**浏览器状态是敏感的登录产物**、回环监听可被同用户进程访问、"**绝不要分享启动器 profile，请在可信工作站上使用**"；意外审批**默认 fail-closed**（除非显式开启 `--auto-approve-tool-calls`，且它只点"允许一次"）。
4. **账号/工作区门槛**：模型按账号分档（Free/Go 与付费账号可见的模型不同，Pro/Extra High 等按是否对外暴露），**写/改类操作还需要 ChatGPT 工作区与其管理员策略许可**；README 给出 GPT-6 Sol 等在不同套餐下的上下文与压缩阈值。

**我的判断（未经实测）**：这是一个"**把网页版 ChatGPT 伪装/桥接成编码 Agent 的模型后端**"的工程实现，价值在于**绕开 Codex 额度、复用你已付费的 ChatGPT 订阅**，代价是**引入了浏览器自动化的脆弱性与账号合规风险**（"不使用 Codex 额度"并不等于"不占用任何额度"——它仍受 ChatGPT 账号限额约束）。要留意三点：**它是非官方工具**，README 明确"不以任何方式绕过身份认证或访问控制"，**能与不能做取决于你的账号与工作区政策**；**发行包未平台签名**（安装器会校验 SHA-256 清单，但仍会有系统警告）；**平台覆盖为 macOS 13+ / Windows x64 / Linux x64**。所有功能与描述**均照录 README，我未安装、未运行**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [miuuyy/codex-chatgpt-web](https://github.com/miuuyy/codex-chatgpt-web) |
| 描述 | `Use ChatGPT Web (including Pro) as a native model in Codex — with context, tools, streaming and images, without using Codex quota.` |
| 许可证 | **MIT**（根 `LICENSE`，MIT 全文 1,087 字节；README 尾部标 `MIT license`） |
| 主语言 | **TypeScript 75.5%**（shields.io `languages/top`，2026-11-24）；文件构成 356 项中 `.ts` 205、`.cjs` 69、`.md` 16、`.html` 15、`.json` 8、`.svg` 6、`.tsx` 6、`.sh` 5、`.yml` 4、`.ps1` 3 |
| 技术栈 | **TypeScript + Bun**（源码运行 `bun run app`，需 Bun 1.4.0）；桌面**启动器**（README 称"自带浏览器与运行时，无需另装 Chrome / Node / Bun"）；**Full harness 走官方 `openai/tunnel-client` MCP**；多语言 README（英/简中/日/韩） |
| 关注度 | **15,873 Star / 1,239 Fork / 45 关注**（ungh.cc，2026-11-24）；shields 报 16k Star / 1.2k Fork |
| 开放 Issue / 贡献者 | **5 开放 Issue**、**16 贡献者**（shields.io，2026-11-24） |
| 维护状态 | **2026-07-26 创建**；`pushedAt` 2026-11-23、`updatedAt` 2026-11-24（ungh）；`last-commit` 徽章 "yesterday" |
| 默认分支 | `main` |
| 发行版 | **≥30 Release**（ungh 返回达 30 条上限，属下界；最新 **`v6.2.0`**，2026-11-23；另有 `v6.1.19` 2026-11-19、`v6.1.18` 2026-11-08 …） |
| 体积 | **356 文件**（ungh 文件清单）。顶层含 `README.md` / `README.zh-CN.md` / `README.ja.md` / `README.ko.md` / `LICENSE` / `CONTRIBUTING.md` / `SECURITY.md` / `TROUBLESHOOTING.md` / `package.json` / `bun.lock` / `tsconfig.json` |

## 使用前需要注意

- **⚠️ 非官方浏览器自动化，脆弱且涉及合规**：README 反复强调它"**不是 OpenAI API**"，ChatGPT UI 改版会破坏选择器（漂移会显式失败）；**使用须遵守 OpenAI 使用条款与你的工作区政策**，README 声明"不绕过身份认证或访问控制"，但**能否使用、是否触犯条款由使用者自行判断**。
- **⚠️ 浏览器登录态是敏感凭证**：README 提醒**绝不要分享启动器 profile**、回环监听可被同本地用户进程访问、**请在可信工作站上使用**；任务提示会被 OpenAI 处理并留在你的 ChatGPT 历史里。
- **⚠️ 发行包未平台签名**：README 说明构建**尚未做平台签名**，Gatekeeper / SmartScreen 可能告警；安装器会先校验已发布的 **SHA-256 清单**，但仍需你自行判断来源与完整性。
- **⚠️ "不消耗 Codex 额度" ≠ 免费无限**：它受**你的 ChatGPT 账号限额**约束；上下文窗口随账号类型与所选 effort 变化，且**写/改类工具操作还需工作区管理员策略许可**。
- **⚠️ Full harness 有额外门槛**：需在 ChatGPT 里开启 **Developer Mode**、创建名为 **`Codex Native2`** 的 Tunnel 连接器（Authentication: None / Allow all actions）并验证运行时；**意外的审批默认 fail-closed**。
- **⚠️ 平台与版本约束**：发行包目前仅覆盖 **macOS 13+（arm64/x64）、Windows x64、Linux x64**；从源码运行需 **Bun 1.4.0**，且更新前应先退出启动器。

## 什么时候会再看

- 想了解"**把网页版 ChatGPT 桥接成编码 Agent 模型后端**"（绕开 Codex 额度、复用订阅）的工程做法时
- 想参考"**用官方 tunnel-client + MCP 把远端工具调用接回本地编码任务**"、以及"**漂移即显式失败、审批默认 fail-closed**"这类安全设计时
- 想对照其它"**Codex / Claude Code 扩展与模型来源**"类工具时（见"相关笔记"）

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [workbuddy-auto-signin](workbuddy-auto-signin-自动签到领积分的Python脚本.md)：两者都围绕"**AI 编码助手的账号/额度**"——本篇是**把 ChatGPT 网页模型接进 Codex 本体**，那是**自动化领取第三方签到积分/Credits**；可对照"**额度/模型来源替换**"与"**额度获取**"两种不同目标。
- [Claude-Code-Game-Studios](Claude-Code-Game-Studios-把ClaudeCode变成游戏工作室的模板.md)：本篇面向 **Codex**，那是面向 **Claude Code** 的多 Agent 模板——可对照两家编码 Agent 的扩展生态。
- [linuxdo-idea-ui](linuxdo-idea-ui-把网站伪装成办公软件的油猴脚本集.md)：那套油猴脚本包含 **Codex 桌面 app 外观**与 **Claude Code / Codex CLI 终端 TUI 外观**皮肤，本篇则是真正**把 ChatGPT 网页模型接进 Codex**——可对照"给编码 Agent 换界面"与"给编码 Agent 换模型来源"两种思路。
- [sshyard](sshyard-跨平台桌面SSH与SFTP客户端.md)：那是**可通过 MCP/Skill 接入 Claude Code、Codex 等本地 Agent** 的 SSH 客户端，本篇是**把 ChatGPT 网页模型接进 Codex**——可对照"Agent 被其它软件接入"与"Agent 接入其它模型"两个方向。

## 参考来源

- GitHub 仓库：<https://github.com/miuuyy/codex-chatgpt-web>
- Release 列表：<https://github.com/miuuyy/codex-chatgpt-web/releases>
- 元数据来源：ungh.cc（`repos` / `releases` / `files`）与 shields.io（`stars` / `forks` / `issues` / `contributors` / `license` / `languages/top` / `last-commit`）徽章，均于 2026-11-24 核验
- README 与 `LICENSE` 原文：`raw.githubusercontent.com/miuuyy/codex-chatgpt-web/main/`（2026-11-24 读取）
