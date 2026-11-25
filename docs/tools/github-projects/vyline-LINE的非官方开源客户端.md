# vyline：LINE 的非官方开源客户端（Bun + React + Hono + SQLite）

> 记录一个 **LINE 非官方客户端**：用 Bun + React + Hono + SQLite 实现 Web / Windows / macOS / Linux / Docker 端，README 明示与 LINE / LY 官方无任何关系、风险自担。**本库只记录元数据与结构，不写任何对接或使用步骤**；需要注意 **ToS / 账号 / 数据风险**、**AI 功能会把内容发给 Yahoo 的 Agent I**、以及 README 是 `README.src.md` 生成的产物。

- 状态：草稿
- 最近核验：2026-11-24（阅读默认分支 `main` 上的 `README.md` 全文（日文为主，系由 `README.src.md` 生成的产物）、`LICENSE`、文件清单与 Release 列表，用 ungh.cc 与 shields.io 取元数据；**未 clone、未构建、未运行、未登录任何账号**）
- 适用范围：**Web / Windows / macOS / Linux / Docker**（桌面与服务器形态）；运行时依赖 Bun

## 核心结论

**事实：它是一个第三方（非官方）LINE 客户端。** README 自述基于 Bun + React + Hono + SQLite + Vite 构建，覆盖 Web / Windows / macOS / Linux / Docker。功能涵盖对话、媒体、资料、群组、主题、备份快照、多账号、公开 API 与 CLI。

**事实：README 用 `[!CAUTION]` 明确划清关系与风险。** 明示与 **LINE / LY 官方无任何关系**，使用需**自担 ToS、账号与数据风险**。

**事实：AI 功能存在内容外发。** README 说明其 AI 功能会把内容**发给 Yahoo 的 Agent I**。

**判断：它的阅读价值在于"非官方客户端的工程结构"，而非功能本身。** 仓库里有 `openapi.yaml`、`AGENTS.md`、`skills-lock.json`、`lychee.toml`、`osv-scanner.toml`、`iOSbackup.py` 等，能看到一个多端客户端 + 公开 API + 安全 / 链接扫描配置的完整工程组织。**按本库长期原则，此类非官方客户端 / 协议逆向类别只记录元数据与结构，不写对接步骤**；需要额外记住的是：**这类客户端连接的是官方私有接口，接口变更即失效，且使用本身可能违反服务条款**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [nezumi0627/vyline](https://github.com/nezumi0627/vyline) |
| 许可证 | **MIT**（根目录 `LICENSE`）；**logo 素材另有 `logo/LICENCE`（CC BY 4.0）**，素材与代码许可不同 |
| 主语言 | shields.io 报 **TypeScript 96.9%** |
| 关注度 | **111 Star / 8 Fork / 0 关注 / 4 个开放 Issue / 7 位贡献者**（2026-11-24；ungh.cc 与 shields.io 两源一致） |
| 维护状态 | **2026-05-17 创建**；`pushedAt` **2026-11-23**（**活跃**）；默认分支 `main` |
| 发行版 | ungh 返回 **8 条 Release**（可能被截断，按下界看待）；最新 **`v1.2.3`**（2026-11-07，README 视其为当前稳定基准点） |
| 仓库文件 | `main` **705 项**（ungh.cc 文件清单，**可能不完整，仅作下界**）；含 `AGENTS.md`、`skills-lock.json`、`openapi.yaml`、`iOSbackup.py`、`lychee.toml`、`osv-scanner.toml` |
| README 形态 | **由 `README.src.md` 生成的产物**（日文为主）；修改 README 需改源文件 |

## 功能与形态

- **形态**：Web / Windows / macOS / Linux / Docker 多端。
- **技术栈**：Bun + React + Hono + SQLite + Vite。
- **功能**（README 自述）：对话、媒体、资料、群组、主题、备份快照、多账号、公开 API、CLI。
- **AI 功能**：README 说明会把内容发给 **Yahoo 的 Agent I**。

## 使用前需要注意

- **⚠️ 非官方客户端 / 协议逆向类别（本库只记元数据与结构，不写对接步骤）**：README 的 `[!CAUTION]` 明示与 **LINE / LY 官方无关系**；使用需**自担 ToS、账号与数据风险**。
- **⚠️ AI 功能会外发内容**：会把内容发给 **Yahoo 的 Agent I**；使用前需知晓数据流向。
- **⚠️ 账号与数据风险**：登录第三方客户端意味着把账号凭据交给自己编译 / 运行的代码；README 亦提醒风险自担。
- **⚠️ 接口私有、易失效**：依赖官方私有接口，官方变更即可能不可用。
- **⚠️ 许可分层**：代码 **MIT**，但 **logo 素材为 CC BY 4.0**（`logo/LICENCE`），两者不可混用同一口径。
- **⚠️ README 是生成产物**：由 `README.src.md` 生成，直接编辑 README 会被覆盖。
- **本笔记未做任何实测**：未 clone、未构建、未运行、未登录任何账号；所有功能描述均取自 README 与第三方元数据，**未独立验证**。

## 什么时候会再看

- 想参考"**非官方 / 第三方客户端的工程组织**"（多端 + 公开 API + OpenAPI 文档 + 链接 / 依赖扫描配置）时。
- 想参考"**README 由源文件生成**"这类文档流水线做法时。
- 想对照"**同为一个上游服务的多种第三方客户端（官方 App / 网页 / 第三方）在能力与风险上的差异**"时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同属"非官方客户端 / 依赖私有接口"类别**（本库同类只记元数据与结构）：可在 [bowel：macOS 上原生 Go 渲染的 mihomo 客户端](bowel-macOS上原生Go渲染的mihomo客户端.md)、[EmbyProxy-VPS：VPS 上的 Emby 反代管理面板](EmbyProxy-VPS-VPS上的Emby反代管理面板.md)、[codex-chatgpt-web：在 Codex 里用 ChatGPT 网页模型](codex-chatgpt-web-在Codex里用ChatGPT网页模型.md) 等篇中找到同类边界处理的写法。
- **同为"多端客户端 + 公开 API + 本地数据库"的工程结构**：可对照 [nectarlink：把安卓手机与电脑合成一体](nectarlink-把安卓手机与电脑合成一体.md)——两者都涉及"账号 / 数据流向"与"端到端范围"的说明，可对照两篇对**数据流向**的交代详略。

## 参考来源

- 仓库主页与 `README.md`（`main` 分支，日文为主；核验日期 2026-11-24）：https://github.com/nezumi0627/vyline
- 许可：根目录 `LICENSE`（MIT）与 `logo/LICENCE`（CC BY 4.0，素材）
- 元数据（Star / Fork / 关注 / Issue / 贡献者 / 创建与推送时间 / 默认分支 / Release 列表 / 文件清单）：ungh.cc 的 `repos` / `releases` / `files` 接口与 shields.io 徽章，均于 2026-11-24 核验

以上信息核验于 2026-11-24：仓库内容、Star 数与 Release 列表可能变化。**未 clone、未构建、未运行、未登录任何账号**；文中所有功能描述均为 README 与第三方元数据自述，本笔记未独立验证。**本库对此类非官方客户端只记录元数据与结构，不提供对接或使用步骤。**
