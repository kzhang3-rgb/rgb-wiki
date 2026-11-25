# codex-with-chatgpt：把 ChatGPT 当规划大脑接给 Codex

> 记录它"ChatGPT 负责思考、Codex 负责干活"的做法——用**只读 MCP 桥接 + Cloudflare 隧道 + OAuth**把网页版 ChatGPT 接到本机工作区，也记下三个使用前要点：**本机工作区会被公网隧道暴露**、**官方自称非 OpenAI 官方项目**、以及**主推"一段话自动安装"会把环境改动交给 Agent**。

- 状态：草稿
- 最近核验：2026-11-24（阅读 `main` 分支 `README.md`、根 `LICENSE`（MIT 全文 1,088 字节）、文件清单（73 项）与顶层文件、Release 列表、ungh.cc / shields.io 元数据；**未 clone、未安装、未运行、未开任何隧道、未接入 ChatGPT**）
- 适用范围：**本机编码环境**（Node.js ≥ 20 + git + `cloudflared`），配合 **Codex 编码 Agent** 与**网页版 ChatGPT（付费订阅）**；本篇只记元数据与结构

## 核心结论

**项目自述（事实）**：描述为 `ChatGPT thinks. Codex works. Use ChatGPT as the planning brain while keeping the Codex harness.` 一句话——**把闲置的网页版 ChatGPT 订阅额度变成 Codex 编码会话的"规划与审查大脑"**，执行权仍留在 Codex 手里。

**四个最该记住的点：**

1. **两条通道分工明确**：**控制面（Computer Use）**只在两者间传极小的 `[C2C]` 状态消息（`INIT → PLAN → EXECUTED → REVIEW → DONE`，<1 KB），**不传 diff / 日志 / 文件正文**；**数据面（MCP）**由 ChatGPT 通过 **10 个只读工具**按需拉取（`workspace_info`、`list_directory`、`read_file`、`search_workspace`、`git_status`、`git_diff`、`test_status`、`execution_summary`、`execution_output`、`read_image`）。
2. **"只读"是设计前提**：README 强调写 / 删 / shell / commit 类工具**在服务端根本不存在**，因此提示注入也开不了；令牌与单个工作区绑定，默认拒绝 `.env*`、密钥、SSH、凭据等敏感文件，可用 `.c2cignore` 追加规则。
3. **公网可达靠隧道 + OAuth**：内置 **Cloudflare Quick Tunnel** 把本地回环 MCP 服务暴露出去，接 **OAuth 2.1（PKCE S256 + 动态客户端注册 + 刷新令牌轮换）** 与**一次性配对码**（5 分钟 TTL、限次、用后即毁）；可自愿换成 **Cloudflare Named Tunnel** 拿稳定域名。
4. **主推"小白一段话安装"**：README 给出可整段复制给 Codex 的安装提示词，让 Agent 自动装 git / Node / cloudflared、clone、构建 `c2c`、装 Skill 并跑 `c2c setup`。

**我的判断（未经实测）**：它把"**订阅额度闲置 vs API 额度紧张**"这个矛盾，用"官方网页 + 只读桥接"的方式绕出一个解法，**安全设计（只读、路径收敛、OAuth、敏感文件默认拒绝）在 README 里交代得比多数同类项目细**。但它**自称 "Unofficial community project. Not affiliated with or endorsed by OpenAI."**，且核心动作是**把本机工作区经公网隧道暴露给网页服务**——即便只读且加 OAuth，**这仍是把本地代码暴露到公网**，加上**自动每日自更新**与**把环境改动交给 Agent 自动执行**，使用前必须自行评估合规与暴露面。所有机制描述**均照录 README，我未 clone、未安装、未运行**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [XiaoDuoYa/codex-with-chatgpt](https://github.com/XiaoDuoYa/codex-with-chatgpt) |
| 描述 | `ChatGPT thinks. Codex works. Use ChatGPT as the planning brain while keeping the Codex harness.` |
| 许可证 | **MIT**（根 `LICENSE`，全文 1,088 字节） |
| 主语言 | **TypeScript 98.3%**（shields.io `languages/top`，2026-11-24）；文件构成 73 项中 `.ts` 55、`.md` 7、`.json` 3 |
| 技术栈 | **Node.js ≥ 20 + TypeScript + pnpm**（`pnpm-workspace.yaml`）；`vitest` 测试（README 称约 150 用例）；**Cloudflare Tunnel（cloudflared）**；**OAuth 2.1 / MCP** |
| 关注度 | **7,731 Star / 709 Fork / 13 关注**（ungh.cc，2026-11-24）；shields 报 7.7k Star、709 Fork |
| 开放 Issue / 贡献者 | **17 开放 Issue**、**17 贡献者**（shields.io，2026-11-24） |
| 维护状态 | **2026-08-28 创建**；`pushedAt` 2026-10-01、`updatedAt` 2026-11-23（ungh）；`last-commit` 徽章 "october" |
| 默认分支 | `main` |
| 发行版 | **5 Release**（未达上限）；最新 `v0.1.4`（2026-10-01）；此前 `v0.1.0`（2026-08-30）为"首个公开版本" |
| 体积 | **73 文件**（ungh 文件清单，属下界）；顶层含 `README.md` / `README.zh-CN.md` / `LICENSE` / `bin/c2c.js` / `skill/SKILL.md` / `docs/`（architecture / protocol / security / troubleshooting） |

## 使用前需要注意

- **⚠️ 核心动作是把本机工作区暴露到公网**：默认用 **Cloudflare Quick Tunnel** 打通公网到本地回环 MCP 服务。即便"只读 + OAuth 2.1 + 一次性配对码"，**暴露面与合规后果仍由使用者承担**，切勿在含密钥 / 生产凭据的机器上随手启用。
- **⚠️ 非官方项目**：README 明写 `Unofficial community project. Not affiliated with or endorsed by OpenAI.`；"**把网页版订阅额度用于编码 Agent 的规划与自动化读取**"是否贴合相关服务的条款，需自行判断，本篇不做结论。
- **⚠️ 自动安装 / 自动更新改变本机环境**：主推的"一段话安装"会让 Agent 自动安装 git / Node / cloudflared、克隆、构建并装 Skill；README 又称 Skill **每天自动检查 GitHub 并自更新**。对非技术用户是卖点，但**等于把本机软件安装与更新交给自动化流程**。
- **⚠️ 依赖第三方隧道组件**：公网可达依赖 **cloudflared**；README 亦提示 QUIC 被拦时需设置 `C2C_TUNNEL_PROTOCOL=http2`。**隧道服务可用性、证书与域名归属不在本项目控制范围内**。
- **⚠️ 敏感文件默认拒绝，但仍需自核**：设计上默认拒绝 `.env*`（放行 `.env.example`）、密钥、SSH、凭据，并支持 `.c2cignore`；**默认规则能否覆盖你的敏感文件布局需自行核对**，不要默认"绝对安全"。
- **⚠️ 本篇只记元数据与结构**：为避免提供可操作细节，这里不展开安装 / 配置 / 隧道搭建的具体命令与步骤。

## 什么时候会再看

- 想研究"**只读 MCP + OAuth + 隧道**"如何把网页版 AI 接到本机工作区这套安全模型时
- 想对照其它"给编码 Agent 加规划 / 控制层"的做法时（见"相关笔记"）
- 想评估"**用订阅替代 API 额度**"这类用法是否值得时（务必先核对条款与暴露面）

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [t3code](t3code-把编码智能体收进一个控制平面.md)：同为"给编码 Agent 加控制 / 规划层"——t3code 是**把本机 Agent 收进统一控制面 + 多端审批**，本篇是**用 ChatGPT 网页版当规划大脑、只读 MCP 桥接**，可对照"控制面"与"规划大脑"两种取舍。
- [opencode](opencode-开源终端编码Agent.md)：被本项目列为可驱动的编码 Agent 之一，可对照"被编排的 Agent"与"编排它的桥接层"的关系。
- [oracle](oracle-给编码助手请第二意见的CLI.md)：同样想给编码助手引入"第二个大脑做审查"，可对照"独立 CLI 审阅"与"公网桥接审阅"两条路径。

## 参考来源

- GitHub 仓库：<https://github.com/XiaoDuoYa/codex-with-chatgpt>
- README（英文）：<https://github.com/XiaoDuoYa/codex-with-chatgpt/blob/main/README.md>
- README（中文）：<https://github.com/XiaoDuoYa/codex-with-chatgpt/blob/main/README.zh-CN.md>
- Releases：<https://github.com/XiaoDuoYa/codex-with-chatgpt/releases>
- 元数据来源：ungh.cc（`repos` / `releases` / `files`）与 shields.io 徽章，均于 2026-11-24 核验
