# Obscura：面向 AI Agent 与网页抓取的 Rust 无头浏览器

> 为 Agent 和 scraping 场景造的无头浏览器，用 Rust 写了 DOM、JS、渲染、CDP、MCP、SSRF 防护等 11 个 crate，提供从纯抓取到 JS 渲染、带 stealth 的多种构建。它很热（4.6 万 Star）、版本迭代快，但“防检测/stealth”与抓取的合规边界需要单独评估。

- 状态：草稿
- 最近核验：2026-12-29（读 `main` 分支 `README.md` 前段/标题、`Cargo.toml` 摘录、ungh 文件清单（597 项）、Release 与元数据；**未下载二进制、未编译、未用任何网站实测抓取或 stealth 效果**）
- 适用范围：README 提供 Linux x86_64/ARM64、NixOS、macOS Apple Silicon/Intel、Windows、Docker 与源码构建安装入口；本笔记不复制命令

## 核心结论

- **它是什么**：`h4ckf0r0day/obscura` 是“The headless browser for AI agents and web scraping”的 Rust 实现；从 `Cargo.toml` 的 workspace 成员可见其模块：`obscura-dom`、`obscura-ssrf`、`obscura-net`、`obscura-browser`、`obscura-cdp`、`obscura-js`、`obscura-mcp`、`obscura-render`、`obscura-cli`、`obscura-webgl`、`obscura`。
- **能力组合**：静态抓取页面/提取标题/链接、执行 JS 后 dump HTML、CDP 协议、MCP 接口、DOM/JS/渲染/WebGL 与 SSRF 防护；README 安装标题区分 Rendering / Rendering and stealth / No rendering / No rendering, with stealth 四种构建组合，说明“渲染”和“隐蔽性”是可拆分的构建特性。
- **热度与发布**：ungh **45,926 Star / 3,764 Fork / 141 关注**；shields **46k / 3.8k Fork / 261 open Issue / 130 contributors / Apache-2.0**；创建 2026-04-13，2026-12-28 仍有推送；**597 项文件**（`.rs` 346），`crates/` 272、`vendor/` 141、`render-repros/` 101；**23 个 Release**，最新 `v0.3.0`（2026-12-27），此前 v0.2.9（12-10）、v0.2.8（11-30）。
- **生态与商业化**：README 有 Trendshift daily 徽章、文档站、官网 `obscura.sh` 与 “Obscura Cloud / Open Source Support” 标题；它是“开源核心 + 商业云/支持”的形态，徽章与 README 数据未独立核验。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [h4ckf0r0day/obscura](https://github.com/h4ckf0r0day/obscura) |
| GitHub 描述 | The headless browser for AI agents and web scraping |
| 许可 | **Apache-2.0**（根目录 `LICENSE`；`Cargo.toml` 的 workspace.package 也写 Apache-2.0） |
| 主语言 | Rust（`.rs` 346；shields 顶层语言 93.8%） |
| 统计（ungh） | **45,926 Star / 3,764 Fork / 141 关注**；shields：**46k Star / 3.8k Fork / 261 open Issue / 130 contributors** |
| 创建 / 更新 / 推送 | **2026-04-13T10:31:41Z / 2026-12-28T22:51:55Z / 2026-12-28T11:16:20Z** |
| 默认分支 / Release | `main`；**23 个 Release**，最新 `v0.3.0`（2026-12-27）；v0.2.9 与 v0.2.8 为前两版 |
| 文件清单 | **597 项（ungh 下界）**：`crates/`（272）、`vendor/`（141）、`render-repros/`（101）、`docs/`（24）、`assets/`（20）、根目录 13、`scripts/`（13）、`.github/`（9）、`tools/`（1） |
| Cargo workspace | 11 个 crate（见核心结论）；另 `exclude`：`vendor/taffy`、`vendor/cosmic-text`、`vendor/wreq-util`；workspace.package：version 0.1.0、edition 2021、license Apache-2.0 |
| 包信息 | 无 npm 主包信息；以 Rust workspace 与 Release 多平台二进制为主 |

## 功能与形态

**（一）抓取与渲染分层。** README 快速开始包含取页面、取标题、提取全部链接、渲染 JavaScript 并导出 HTML；安装章节给出“带渲染/带渲染+stealth/无渲染/无渲染+stealth”组合。对 Agent 来说，纯 HTTP 抓取最省资源，需要 JS/WebGL 的站点才走渲染路径。

**（二）Agent 接入与协议层。** workspace 明确拆出 `obscura-cdp`（Chrome DevTools Protocol）、`obscura-mcp`（Model Context Protocol server）和 `obscura-cli`，表明它不只给人类命令行用，还瞄准浏览器自动化框架与 Agent 工具调用。具体协议覆盖度未核查。

**（三）自研核心与安全模块。** `obscura-dom`、`obscura-net`、`obscura-js`、`obscura-render`、`obscura-webgl`、`obscura-ssrf` 独立成 crate，说明连接、SSRF 防护、脚本执行与渲染均为项目自有模块；`vendor/` 与 `render-repros/` 提示部分依赖被 vendoring、并保存渲染复现材料。网络栈非 Chromium 内核这一点对兼容性与指纹有重要影响，README 摘录未给出内核/JS 覆盖细节。

**（四）分发。** v0.3.0 的 Release 附件数量多（ungh 摘要截断），单个包约 4–74 MB，覆盖多个 OS/架构，另有文档站和官网；具体每个资产对应平台/渲染特性需去 Release 页面核对。Apache-2.0 允许商用与修改，但需保留 notices，且第三方 vendored 代码各自许可需核对。

## 使用前需要注意

- **⚠️ 抓取的合规边界**：抓取受登录、反爬、robots/ToS、个人数据与版权约束；`stealth`/防检测构建可能绕过站点 bot 防护，是否可用取决于网站条款与法律，不要用它规避访问控制或进行高频滥用。
- **⚠️ 自研浏览器内核的兼容性**：不是 Chromium；JS 新语法、WebGL/Canvas、字体、视频、复杂 SPA 与反爬指纹的表现需逐站验证。README 所列四种构建中，“带渲染”包体更大、依赖更多，CI/无头环境需配好系统库与 GPU/swiftshader。
- **⚠️ 供应链与体积**：597 文件、23 Release 且 12 月内三次发版，多平台二进制多；从 Release 下载要核对校验和与来源，不要把 `vendor/` 当成官方签名担保；商业云/支持与开源版功能边界需自查。
- **⚠️ SSRF/浏览器安全**：虽包含 `obscura-ssrf`，仍不应让 Agent 随意访问内网/云元数据/本地文件；不可信页面的 JS 与渲染进程需隔离，抓取到的内容也不应当作可信指令。
- **⚠️ 未实测**：未编译或运行，未验证 JS 覆盖率、CDP/MCP 协议完整性、`stealth` 是否真能过检测、抓取性能与 Release 安装包是否可用。

## 什么时候会再看

- 需要给 Agent 一个轻量、可嵌入（CLI/MCP/CDP）的抓取/浏览器工具，或对比 Playwright/Chromium 的资源占用时。
- 研究用 Rust 自研 DOM/JS/渲染/网络栈与 SSRF 防护的模块化架构时。
- 评估 scraping 工具“渲染 vs stealth vs 无渲染”构建取舍及合规风险时。

## 相关笔记

- [返回 GitHub 项目收藏索引](README.md)

## 参考来源

- [h4ckf0r0day/obscura（GitHub）](https://github.com/h4ckf0r0day/obscura)
- [项目 README](https://github.com/h4ckf0r0day/obscura/blob/main/README.md)
- [项目官网](https://obscura.sh)
- [ungh.cc 仓库元数据](https://ungh.cc/repos/h4ckf0r0day/obscura)

> 核验说明：以上基于 2026-12-29 的 README、Cargo.toml 摘录、Release 与 ungh / shields 快照；未下载、未编译、未抓取或渲染任何页面，功能、兼容性与 stealth 效果均未验证。
