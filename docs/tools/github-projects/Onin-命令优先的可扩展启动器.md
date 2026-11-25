# Onin：命令优先的可扩展启动器

> 记录这个受 Raycast / uTools 启发、用 **Tauri + SvelteKit** 做的**键盘优先启动器**；也记下三个使用前要点：**README 的下载链接指向另一个仓库 `b-yp/Onin`**、**macOS 未 Apple 签名（需 `xattr -cr`）**、以及**默认分支是 `dev`**。

- 状态：草稿
- 最近核验：2026-11-24（阅读 `dev` 分支 `README.md` + 文件清单（714 项）与顶层文档、根 `LICENSE`、ungh.cc / shields.io 元数据、Release 列表；**未下载安装包、未安装、未运行、未开发任何插件**）
- 适用范围：**桌面端 Windows | macOS**（README 平台徽章自述）；开发态需 **Node.js ≥ 18 + pnpm ≥ 8 + Rust**

## 核心结论

**项目自述（事实）**：描述为空（仓库无 description），README 一句话——**"The extensible, command-centric launcher for pro users."**，自称受 **Raycast / uTools** 启发。

**五个最该记住的点：**

1. **它是"启动器 + 平台"**：不止启动 App / 搜文件 / 跑命令，还提供 **Plugin SDK**（发布为 `onin-sdk`），开发者可扩展任意工作流；技术栈 **Tauri（Rust）+ SvelteKit（Web）**。
2. **键盘优先**：卖点即"**手不离键盘**"——每个动作都只需几次按键（Key Features：Blazing Fast / Extensible / Beautiful UI / Keyboard First / Developer Friendly）。
3. **Monorepo 结构清晰**：pnpm workspaces 管理 `packages/app`（主应用，Tauri + SvelteKit）、`packages/sdk`（插件 SDK `onin-sdk`）、`packages/demo`（SDK 测试场）。
4. **文档入口成体系**：`packages/app/docs/API.md`、`PLUGIN_COMMAND_USAGE.md`、`WINDOW_LIFECYCLE_FINAL.md`，以及 `packages/sdk/README.md`。
5. **README 的"下载"与其他描述是分离的**：**下载按钮指向 `github.com/b-yp/Onin/releases`**，而本仓库是 `Onin-app/Onin`；且**明确提醒 macOS 用户**会遇 "Onin is damaged and can't be opened"、需执行 `xattr -cr /Applications/Onin.app`（**即未 Apple 签名**）。

**我的判断（未经实测）**：这是一条"**用 Web 技术做原生启动器**"的路线（Tauri + SvelteKit），与 Raycast / uTools 同场竞争，**插件生态（`onin-sdk`）是它的核心差异化**。但有三处口径需要你自己核实：**README 下载链接指向的仓库（`b-yp/Onin`）与本仓库（`Onin-app/Onin`）不是同一个**，是否为同一项目的迁移 / fork 未在 README 交代；**默认分支是 `dev` 而非 `main`**（阅读源码与提 PR 时要注意）；**macOS 包未签名**，安装需手动去隔离。另有 **GPL-3.0（强 copyleft）** 与**小项目量级**（52★ / 4 贡献者）两点。所有功能与描述**均照录 README，我未下载、未安装、未运行**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [Onin-app/Onin](https://github.com/Onin-app/Onin) |
| 描述 | **无**（仓库 description 为空）；README 定位为 `The extensible, command-centric launcher for pro users.` |
| 许可证 | **GPL-3.0**（根 `LICENSE`，GPLv3 全文 35,070 字节）；README 徽章亦标 GPL-3.0 |
| 主语言 | **Rust 38.6%**（shields.io `languages/top`，2026-11-24）；文件构成 714 项中 `.ts` 199、`.svelte` 152、`.rs` 149、`.tpl` 71、`.md` 46 |
| 技术栈 | **Tauri（Rust）+ SvelteKit（Web）**；Monorepo（pnpm workspaces）；插件 SDK 发布为 `onin-sdk` |
| 关注度 | **52 Star / 7 Fork / 1 关注**（ungh.cc，2026-11-24）；shields 报 54 Star / 8 Fork |
| 开放 Issue / 贡献者 | **6 开放 Issue**、**4 贡献者**（shields.io，2026-11-24） |
| 维护状态 | **2025-04-24 创建**；`pushedAt` / `updatedAt` 2026-11-10（ungh） |
| 默认分支 | **`dev`**（注意：不是 `main`） |
| 发行版 | **≥30 Release**（ungh 上限，属下界；最新 **`v1.32.4`**，2026-11-21） |
| 体积 | **714 文件**（ungh 文件清单，属下界），集中在 `packages`=691。顶层含 `README.md`(3.6 KB) / `README_zh.md`(3.8 KB) / `package.json` / `pnpm-lock.yaml`(346 KB) / `pnpm-workspace.yaml` |

## 使用前需要注意

- **⚠️ README 下载链接与仓库不一致**：下载按钮指向 **`github.com/b-yp/Onin/releases`**，而本仓库是 **`Onin-app/Onin`**；**推断为同一项目的不同命名口径，但 README 未说明关系**，下载前请确认来源与完整性（也可直接看本仓库的 Release）。
- **⚠️ macOS 未 Apple 签名**：README 自述会遇 "Onin is damaged and can't be opened"，需执行 `xattr -cr /Applications/Onin.app` 去掉隔离属性——**这意味着包未经 Apple 签名 / 公证**，安装前请自行判断风险。
- **⚠️ 默认分支是 `dev`**：与多数仓库的 `main` 不同；阅读源码、对比差异或提交 PR 时**注意分支**（ungh 也按 `dev` 返回文件清单）。
- **⚠️ 授权为 GPL-3.0（强 copyleft）**：分发衍生作品须同样以 GPLv3 开源，闭源商用需另评估。
- **⚠️ 小项目 + 名称口径需自行核实**：**52★ / 7 关注 / 4 贡献者 / 6 开放 Issue**，热度与社区兜底有限；另 README 的仓库归属（`b-yp` vs `Onin-app`）**我未核实**。
- **⚠️ 平台仅 Windows | macOS**：README 未承诺 Linux；快速开始需 **Node.js ≥ 18 + pnpm ≥ 8 + Rust**，首次 `pnpm tauri dev` 需 3–10 分钟编译。

## 什么时候会再看

- 想找一个"**键盘优先、可插件扩展**"的启动器（Raycast / uTools 替代思路）时
- 想参考"**Tauri + SvelteKit + 插件 SDK**"的 Monorepo 工程组织，或"用 Web 技术写原生启动器"的做法时
- 想对照其他"启动器 / 效率工具"类项目时（见"相关笔记"）

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [Lertaro](Lertaro-Windows本地文件搜索与效率启动器.md)：同为"**本地文件搜索 + 效率启动器**"，可对照两者的技术栈、插件模型与目标平台。
- [kitty-tools：原生 macOS 与 Windows 的菜单栏效率工具箱](kitty-tools-原生macOS与Windows的菜单栏效率工具箱.md)：它把"启动器"作为**工具箱里的一块**（与剪贴板历史、翻译、截图、12 个插件并列），而非独立产品；本篇则是**专门的启动器 + 插件 SDK**。可对照"**独立启动器**"与"**工具箱内的启动器模块**"两种做法，以及两者的插件/扩展模型（`onin-sdk` ←→ kitty-tools 的"添加才运行"插件）。

## 参考来源

- GitHub 仓库：<https://github.com/Onin-app/Onin>
- 元数据来源：ungh.cc（`repos` / `releases` / `files`）与 shields.io 徽章，均于 2026-11-24 核验
