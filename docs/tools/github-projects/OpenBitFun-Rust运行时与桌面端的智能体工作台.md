# OpenBitFun：Rust 运行时与桌面端的智能体工作台

> 记录这个"**用 Rust 写 Agent 运行时 + Tauri 做桌面端**"的**通用智能体工作台**（四种 Harness 模式、跨设备远程控制、Mini Apps、可自改扩展），也记下三个使用前要点：**README 多处指向 `GCWing/OpenBitFun`（与本仓库 `openBitFun/OpenBitFun` 口径不一致）**、**1.0.0 与旧版 0.2.x 数据不兼容（需迁移工具）**、以及**远程控制默认走其官方 Relay / 在线身份服务**。

- 状态：草稿
- 最近核验：2026-11-24（阅读 `main` 分支 `README.md`、`README.zh-CN.md`、根 `LICENSE`（MIT，1,062 字节）、根 `package.json`、文件清单（9,561 项）与顶层结构、ungh.cc / shields.io 元数据、Release 列表；**未 clone、未 `pnpm install`、未运行、未使用任何 Relay / 身份服务、未安装任何 Mini App**）
- 适用范围：**桌面端 Windows | macOS | Linux**（Tauri），另有**手机端**（源码已迁至 `OpenBitFun-Mobile`）与 **CLI / Relay 宿主**；从源码运行需 **Node.js 22.12+ / pnpm 10.15 + Rust 工具链 + Tauri 前置依赖**

## 核心结论

**项目自述（事实）**：描述为 `OpenBitFun combines a high-performance agent runtime written in Rust with a polished desktop application. It pairs the depth of a Code Agent with open, general-purpose capabilities for work beyond software development.` 一句话——**面向"写代码之外"的通用工作的智能体工作台**。

**六个最该记住的点：**

1. **四种 Harness 模式**：**Minimal**（快速协作）、**Standard**（多步日常任务）、**Ultimate**（复杂任务，多 Agent 分工汇总）、**Creative**（用 Mini Apps 扩展界面与能力）——由"Agent Harness"决定任务如何被规划、调用工具、协调 Agent。
2. **跨设备 + 手机远控**：桌面端可**在不同联网电脑之间切换整个工作区**（会话 / 文件 / 任务状态随之切换）；手机或浏览器可作为**遥控器**下发指令、查看进度、响应审批；任务在所选主机上继续运行。
3. **默认官方 Relay，无需自建服务器**：同账号设备控制**默认走官方 Relay**，可用 GitHub 或邮箱验证码登录；**同局域网也支持**；设备间载荷**端到端加密**（密钥在设备上生成），但 Relay 仍处理账号 / 设备 / 路由元数据。
4. **Mini Apps**：把日常需求**让 Agent 建成小应用**（如 Git 洞察面板、演示工作区、表单），每个 Mini App = 专用界面 + 一段 Agent 对话；可安装复用，或到 **Mini App Marketplace** 发现。
5. **可自改、可扩展**：可建**专家 Agent**（选模型、定角色、配工具）、通过 **MCP** 接工具、把流程沉淀为 **Skills**、用 **Hooks** 定制运行方式；README 称**可让它的 Code Agent 去改 OpenBitFun 自身**（改 UI / 工具 / 运行时源码）。
6. **Rust 运行时 + 评测数字**：用 **Rust Agent Runtime** 管理会话状态、上下文与工具执行（持久会话、中断恢复、长期记忆、上下文压缩与缓存复用）；README 给出 **DeepSWE v1.1** 评测：**GLM-5.3-Flash 通过率 64.6%（P50 42.9 分钟）**、**DeepSeek-V4-Flash 通过率 56.6%（P50 19.6 分钟）**。

**我的判断（未经实测）**：这是一条"**Rust 运行时 + Tauri 桌面 + 跨设备远控 + Mini Apps 生态**"的重型通用 Agent 工作台路线，热度很高（4.1k★、48 贡献者、更新频繁），并把"写代码之外的通用工作"作为差异化。但有三处需自行核实：**README 里的下载 / 移动端链接与 Star History 指向 `GCWing/OpenBitFun`**，而本仓库是 **`openBitFun/OpenBitFun`**（`LICENSE` 版权署名为 `CWing`）——**两者关系未在 README 交代**；**1.0.0 与旧版 0.2.x 数据不兼容**，旧数据需用迁移工具；**远程控制默认依赖其在线 Relay 与身份服务**（LAN 模式也不是离线登录），隐私边界取决于对服务商的信任。所有功能与描述**均照录 README，我未 clone、未安装、未运行、未使用任何 Relay / 身份服务**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [openBitFun/OpenBitFun](https://github.com/openBitFun/OpenBitFun)（README 多处引用 `GCWing/OpenBitFun`，两者关系未交代） |
| 描述 | `OpenBitFun combines a high-performance agent runtime written in Rust with a polished desktop application. It pairs the depth of a Code Agent with open, general-purpose capabilities for work beyond software development.` |
| 官网 / 下载 | <https://openbitfun.com/>（下载页 `/download`）；用户指南 <https://playbook.openbitfun.com>；Mini App 市场 <https://market.openbitfun.com/miniapp/> |
| 许可证 | **MIT**（根 `LICENSE`，1,062 字节，版权署名 `CWing`；README 标 "core code is MIT"） |
| 主语言 | **Rust**（shields.io `languages/top`，2026-11-24）；文件构成 9,561 项中 `.ts` 3,196、`.rs` 2,435、`.tsx` 1,405、`.md` 455、`.mjs` 441、`.json` 365、`.scss` 360 |
| 技术栈 | **Rust Agent Runtime（Cargo） + Tauri 桌面**；前端 **TypeScript / React（TSX）+ SCSS**；含 **Monaco** 编辑器；pnpm monorepo（`src/web-ui`、`src/crates`、`src/apps`（含 `relay-server` / `cli` / `data-tools`）、`packages`、`sdk`、`MiniApp` 等）；Node.js 22.12+ / pnpm 10.15 |
| 关注度 | **4,105 Star / 314 Fork / 12 关注**（ungh.cc，2026-11-24）；shields 报 4.1k Star / 316 Fork |
| 开放 Issue / 贡献者 | **107 开放 Issue**、**48 贡献者**（shields.io，2026-11-24） |
| 维护状态 | **2026-02-02 创建**；`pushedAt` 2026-11-23、`updatedAt` 2026-11-22（ungh）；`last-commit` 徽章 "yesterday" |
| 默认分支 | `main` |
| 发行版 | **≥30 Release**（ungh 上限，属下界；最新 **`v1.0.12`**，2026-11-20；另有 `v1.0.11` 2026-11-16、`v1.0.10` 2026-11-09 …） |
| 体积 | **9,561 文件**（ungh 文件清单，属下界），主体在 `src/`（7,550）；顶层含 `README.md` / `README.zh-CN.md` / `README.ja.md` / `LICENSE` / `Cargo.toml` / `package.json` / `pnpm-workspace.yaml` / `AGENTS.md` / `SECURITY.md` / `THIRD_PARTY_NOTICES.md` |

## 使用前需要注意

- **⚠️ 仓库归属口径不一致**：任务给定的仓库是 **`openBitFun/OpenBitFun`**（ungh 按其返回数据），但 **README 的 Star History、移动端 Releases 链接均指向 `GCWing/OpenBitFun`**，`LICENSE` 版权为 `CWing`——**是否为改名迁移 / 组织转移，README 未说明，我未核实**；下载与订阅前请确认来源。
- **⚠️ 1.0.0 与旧版数据不兼容**：README 明确 **1.0.0 与 legacy 0.2.x 数据不兼容**，迁移旧数据需用 **OpenBitFun Data Tools**（当前支持稳定版 **0.2.17–0.2.19**）；升级前务必备份。
- **⚠️ 远程控制默认依赖在线服务**：跨设备远控**默认走官方 Relay**，且**桌面 / LAN 模式均使用其在线身份服务登录（LAN 不是离线登录选项）**；**设备间载荷端到端加密**，但 **Relay 仍处理账号 / 设备 / 路由元数据**，且加密**不覆盖**到模型提供方、消息机器人或已发布 Pages 的流量——隐私边界取决于对服务商的信任（详见其 `relay-server/FAQ.md`）。
- **⚠️ 会跑长任务、可自改代码**：它以"持久会话 / 中断恢复 / 长任务"为卖点，且允许 Agent **修改 OpenBitFun 自身与你的工作区源码**；在真实项目上使用请先做好隔离与版本控制。
- **⚠️ 移动端源码已拆仓**：Android / iOS / HarmonyOS 源码与发行已迁至 **`OpenBitFun-Mobile`**；本仓库保留浏览器移动 Web、Desktop / CLI / Relay 宿主实现。
- **⚠️ 功能与评测未实测**：README、`package.json` / `Cargo.toml` 与 Release 说明里的能力，以及 **DeepSWE v1.1 的通过率数字**，**均照录 README，我未 clone、未安装、未运行、未复现评测**。

## 什么时候会再看

- 想找一个"**Rust 运行时 + 桌面 + 手机远控**"、把 Agent 用于**写代码之外通用工作**的工作台时
- 想参考"**多种 Agent Harness 模式**""**跨设备工作区切换 + Relay 端到端加密**""**Mini Apps = 界面 + Agent 对话**"这些设计时
- 想对照其他"**编码 Agent / Agent 编排 / Agent 工作台**"项目时（见"相关笔记"）

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [oh-my-coder](oh-my-coder-多智能体协作的国产大模型编程助手.md)：同为"**多 Agent / 智能体工作台**"方向（都强调不止写代码的通用能力），可对照两者在**运行时语言**（Rust vs Python）与**形态**（Rust + Tauri 桌面 + 远控 vs CLI/Web/插件）上的差异。
- [hypit](hypit-给AI编程智能体的克隆爆款视频工作流.md)：同为"**让编码 Agent 做非编码工作**"的思路（hypit 让 Agent 做视频），可对照两者对"Agent 通用化"的不同切入点与扩展方式。
- [opencode](opencode-开源终端编码Agent.md)：同为**开源 Agent 项目**，可对照"**终端编码 Agent**"与"**Rust 运行时 + 桌面工作台**"的定位。
- [paseo](paseo-编排多个编码Agent的桌面与移动开发环境.md)：同为"**桌面 + 移动编排 Agent**"，可对照两者的远控 / 编排与扩展模型。

## 参考来源

- GitHub 仓库：<https://github.com/openBitFun/OpenBitFun>
- README：<https://github.com/openBitFun/OpenBitFun/blob/main/README.md>（中文版 `README.zh-CN.md`、日文版 `README.ja.md`）
- 许可证：<https://github.com/openBitFun/OpenBitFun/blob/main/LICENSE>
- Releases：<https://github.com/openBitFun/OpenBitFun/releases>
- 官网 / 下载：<https://openbitfun.com/>
- 元数据来源：ungh.cc（`repos` / `releases` / `files`）与 shields.io 徽章，均于 2026-11-24 核验
