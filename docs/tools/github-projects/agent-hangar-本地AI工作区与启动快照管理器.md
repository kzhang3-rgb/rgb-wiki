# Agent Hangar：本地 AI 工作区登记、启动与自动快照

> 针对“AI 编程 Agent 留下满盘 `demo`、`test2`、`新建文件夹(3)`”的本地工作区管理器。亮点是**启动前自动快照、每次显示完整命令、终止进程树需二次确认**；但它很新、仅 Windows，且快照只覆盖部分目录，不能当完整备份。

- 状态：草稿
- 最近核验：2026-12-29（读 `main` 分支 `README.md`、`package.json`、`Cargo.toml`、ungh 文件清单（115 项）与元数据；**未 clone、未安装、未启动任何 Agent**）
- 适用范围：Windows；README 自述 Tauri 桌面应用 + Rust 工作区 + Vue 前端，带 GUI、CLI、MCP 与 REST 入口

## 核心结论

- **它是什么**：`Bevis23/agent-hangar` 是本地 workspace 管理器：导入/拖入目录后只记录路径，集中显示项目卡片、git 分支、未提交文件数、最后打开时间，并能一键在其中启动已检测到的编码 Agent。
- **安全设计**：每次启动前自动为工作区做快照（排除依赖目录，每个工作区保留 5 份；非 git 目录也支持）；启动前显示将要执行的确切命令并等用户确认；停止整棵进程树需要二次确认。这些是 README 的设计承诺，本笔记未验证。
- **入口形态**：桌面 GUI + CLI + MCP + REST 共享一个本地数据库；README 首页强调“无账号、无网络、无遥测”，但 MCP/REST 的存在意味着本地其他程序可调用其能力，仍需看权限与监听范围。
- **状态与成熟度**：仓库创建于 2026-10-26，仅 **3 Star / 0 Fork / 0 关注**，唯一 Release 是 `v0.3.0`（2026-10-26），两个二进制资产下载数均 0；shields 显示 1 位贡献者、MIT。属于早期自用工具，尚未经过大量用户检验。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [Bevis23/agent-hangar](https://github.com/Bevis23/agent-hangar) |
| GitHub 描述 | Local workspace manager for AI coding agents — register, organize, and launch your projects, with auto-snapshot safety before every launch. |
| 许可 | **MIT**（根目录 `LICENSE`，`Cargo.toml` workspace 亦标 MIT） |
| 主语言 | shields 顶层语言 **44.1%**（未显示名；文件以 `.png` 49、`.vue` 16、`.rs` 14 为主，产品为 Rust + Vue） |
| 统计（ungh） | **3 Star / 0 Fork / 0 关注**；shields：**3 Star / 0 Fork / 0 open Issue / 1 contributor** |
| 创建 / 更新 / 推送 | **2026-10-26T15:47:20Z / 2026-12-05T02:49:26Z / 2026-10-27T08:35:29Z** |
| 默认分支 / Release | `main`；**1 个 Release**：`v0.3.0` / Hangar 0.3.0（2026-10-26，2 个资产） |
| 版本 | `package.json` **0.3.0**；`Cargo.toml` workspace **0.3.0**（与 Release tag 一致） |
| 文件清单 | **115 项（ungh 下界）**：`src-tauri/`（58）、`src/`（22）、`crates/`（13）、根目录 11、`scripts/`（6）、`docs/`（5） |

## 功能与形态

**（一）集中登记。** 不移动文件夹，只登记路径；支持按 Agent、git 状态筛选，标签/收藏/分组，并每 30 秒刷新一次分支与未提交文件计数；侧栏可浏览文件树与预览/编辑 Markdown、文本、图片（Ctrl+S 保存）。

**（二）启动与监控。** 自动发现已安装的命令行 Agent，也能手动添加桌面应用；可多选工作区后分别用各自的 Agent 启动；提供实时进程状态和 14 天活动时间线（合并启动、提交、Agent 报告、快照）。

**（三）快照保护。** 每次启动前自动快照，保留 5 份/工作区并排除依赖目录，适用于非 git 项目；但快照并非完整备份方案，也不覆盖运行中 Agent 对数据库、网络或外部服务的副作用。

**（四）本地工具集成。** MCP 与 REST 为其他 Agent/脚本提供接入面；README 称一个本地数据库、无遥测。集成收益与风险都来自“本地服务可被调用”，未在本笔记核实认证与访问边界。

## 使用前需要注意

- **⚠️ 快照不等于可恢复一切**：README 明确排除了依赖目录且只保留 5 份；未跟踪文件、git 历史以外的状态、外部数据库与部署动作都可能无法回滚。
- **⚠️ “停止进程树”具有破坏性**：二次确认只防误触，不改变强制终止 Agent 进程可能中断写入、丢失上下文的后果；不要在未保存时操作。
- **⚠️ 自动检测与启动真实命令**：虽然启动前显示命令，Agent 本身仍可能执行任意文件修改与网络请求；先在可丢弃目录或虚拟机中试用。
- **⚠️ 本地服务不等于无攻击面**：MCP/REST 若监听本地端口或被不可信客户端调用，可能让其他程序触发登记、读取工作区信息或启动进程；需确认绑定地址、鉴权与数据位置。
- **⚠️ 早期项目**：3 Star、0 Fork、0 Release 下载，最后推送 2026-10-27；Windows 限定；README 与发布包未独立验证，不能直接用于重要仓库。

## 什么时候会再看

- 本地 AI 编码留下的临时项目太多，需要一个不改动目录的登记与检索面板时。
- 想参考“启动 Agent 前自动快照 + 展示完整命令 + 停止进程树二次确认”的本地安全交互设计时。
- 需要给多个本地 Agent 统一提供工作区/MCP 工具入口，并愿意参与早期工具试用时。

## 相关笔记

- [research-workbench：本地离线的 AI 论文写作工作台](research-workbench-本地离线的AI论文写作工作台.md)
- [DeepWrite：本地优先的 AI 写作 Harness 工作台](deepwrite-本地优先的AI写作Harness工作台.md)
- [返回 GitHub 项目收藏索引](README.md)

## 参考来源

- [Bevis23/agent-hangar（GitHub）](https://github.com/Bevis23/agent-hangar)
- [项目 README](https://github.com/Bevis23/agent-hangar/blob/main/README.md)
- [ungh.cc 仓库元数据](https://ungh.cc/repos/Bevis23/agent-hangar)

> 核验说明：以上基于 2026-12-29 的 README、清单文件与仓库元数据快照；未安装、未启动任何 Agent，快照/进程控制/本地服务权限均未实测。
