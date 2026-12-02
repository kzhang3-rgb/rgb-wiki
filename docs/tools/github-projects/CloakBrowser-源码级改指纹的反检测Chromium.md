# CloakBrowser：源码级改指纹的反检测 Chromium

> CloakHQ 出品的"隐身 Chromium"：在 **C++ 源码层面**改写渲染、硬件与自动化信号指纹（自称 108 项补丁），对外表现为一台"普通浏览器"；同时提供 Python / JavaScript / .NET 包装，**可直接替换 Playwright / Puppeteer**，并配一个自托管的反检测浏览器 GUI（CloakBrowser Manager）。

- 状态：草稿
- 最近核验：2026-12-01（阅读 `main` 分支 `README.md`（约 72.5 KB）、`LICENSE`、`BINARY-LICENSE.md`、文件清单（249 项）、Release 列表（ungh 返回 30 条，为上限）及 ungh / shields 元数据；**未 clone、未安装、未下载二进制、未运行、未复现任何"通过检测"结果、未登录或取得任何 license key**）
- 适用范围：研究"源码级指纹改写"这一技术路线，或了解"包装代码开源 + 二进制专有订阅"这类商业形态。**本项目用途属反检测 / 绕过 bot 检测的灰色地带**，各站点 ToS 与当地法律边界由使用者自担；本篇只记录元数据与结构，不复述其绕过方法或使用步骤。

## 核心结论

**一句话定位（README 自述）**：`Stealth Chromium that passes every bot detection test.`；英文说明自称"**不是打补丁的配置、不是 JS 注入，而是一台在 C++ 源码层面改过指纹的真实 Chromium 二进制**"，`Drop-in Playwright/Puppeteer replacement`。

**事实：**

1. **技术路线：源码级改指纹**。README 称对 Chromium 做 **108 项 C++ 源码补丁**，覆盖 canvas、WebGL、audio、fonts、GPU、screen、WebRTC、网络时序、自动化信号与 CDP 输入行为；补丁**编译进二进制**，而非页面注入 JS 或改启动参数。项目立场是"配置级 / JS 注入式 stealth 会随 Chrome 更新失效，且注入本身会被识别"。

2. **交付形态是"多语言包装 + 专有二进制"**：包装代码分 **Python（PyPI）**、**JavaScript（npm，Playwright 与 Puppeteer 两条入口）**、**.NET / C#（NuGet，社区维护）**，另有 **Docker 镜像**；`pip install` / `npm install` 后**首次运行会自动下载本平台对应的 Chromium 二进制（约 200MB，本地缓存）**。仓库文件清单里包装部分是 `cloakbrowser/`（Python）与 `js/src/`（TypeScript），二进制本身不在仓库里。

3. **许可与商业模式是本项目最需要看清的一点**：仓库内 **`LICENSE` 为 MIT，只覆盖包装源码**；**浏览器二进制另有 `BINARY-LICENSE.md`（Version 1.3，2026-07）为专有许可**。要点：每次启动都需要 **license key**（免费 key 凭邮箱领取，对应**一个并发会话**）；**最新的 major 版本需付费订阅**；禁止**再分发、转售、逆向、修改**二进制；嵌入 / 托管 / OEM / SaaS（如把浏览器能力提供给第三方）**需单独许可**；责任上限为 **US$150**。项目还提示 license 校验与**并发会话数监控**会与 `cloakbrowser.dev` 通信（可用 `--license-route` 控制直连或走代理；README 称二进制**不内置遥测**）。

4. **作者另有一个 GUI 产品**：**CloakBrowser Manager**（独立仓库，README 称该 GUI **开源、MIT**）——自托管的"反检测浏览器"，对标 Multilogin / GoLogin / AdsPower；每个 profile 声称是"一台独立的机器"（独立指纹、GPU、屏幕、时区、代理、cookies、历史），运行中的 profile 暴露 **CDP 端点**可被 Playwright / Puppeteer 驱动。README 称同一把 key 在两个产品通用，免费额度为**一次一个 profile**。

5. **二进制基于 Chromium 与 ungoogled-chromium**：`BINARY-LICENSE.md` 说明二进制在 Chromium（BSD-3）基础上构建、并含 ungoogled-chromium 组件，但 CloakHQ 自己的构建配置、补丁与编译产物为**专有**。

6. **测试结果均为项目自述**：README 列出对 reCAPTCHA v3（称 Pro 稳定版得 0.9）、Cloudflare Turnstile、ShieldSquare、FingerprintJS、BrowserScan 等的对比表，并称"针对 50+ 检测站点测试"。**本篇未复现任何一项。**

**判断（个人看法，未验证）**：把"反检测"从"运行时注入 JS"改到"编译期改二进制"是有技术含量的路线，`BINARY-LICENSE.md` 也把商业边界（免费额度、付费订阅、OEM/SaaS、可接受使用）写得相当清楚——**它本质是一个商业产品，本仓库开源的是外层包装与 GUI**。是否值得用，取决于你对"绕过目标站点检测"这件事在 ToS / 法律上的判断，以及是否接受"**最新版本要按订阅付费、二进制不可再分发 / 逆向**"这套约束。

## 项目信息

| 项 | 值 |
| --- | --- |
| 仓库 | [CloakHQ/CloakBrowser](https://github.com/CloakHQ/CloakBrowser) |
| 描述 | Stealth Chromium that passes every bot detection test. Drop-in Playwright replacement with source-level fingerprint patches. |
| 许可 | **双轨**：包装源码 **MIT**（`LICENSE`）＋ 浏览器二进制 **专有**（`BINARY-LICENSE.md` Version 1.3） |
| 主语言 | **Python**（shields `languages/top` 35.6%；实际为 Python / TypeScript / C# 多语言包装） |
| 关注度 | ungh **34295 Star / 140 关注 / 2897 Fork**；shields **35k / 3k**、**150 open Issue、28 贡献者**（2026-12-01 快照） |
| 时间 | **2026-02-22 创建**；`pushedAt` **2026-11-29**；`updatedAt` **2026-11-30** |
| 默认分支 | `main` |
| Release | **≥30**（ungh 返回 30 条上限），最新 tag **`chromium-v156.0.8078.47.8-pro`** |
| 文件数 | **249** |
| 官网 / 定价 | <https://cloakbrowser.dev>（免费 key / Pro 订阅 / Manager 均在此） |
| 关联仓库 | [CloakBrowser-Manager](https://github.com/CloakHQ/CloakBrowser-Manager)（自托管反检测浏览器 GUI，MIT） |

## 功能与形态

- **包装语言**：Python（PyPI `cloakbrowser`）· JavaScript（npm，Playwright / Puppeteer）· .NET（NuGet `CloakBrowser`，社区维护）· Docker 镜像 `cloakhq/cloakbrowser`。
- **替换方式**：宣称可作为 **Playwright / Puppeteer 的 drop-in 替代**（改一行 import）。
- **行为层**：提供"类人化"输入选项（鼠标曲线、键盘节奏、滚动模式）与代理 / GeoIP 相关选项（具体用法本篇不复述）。
- **持久化**：支持持久化 profile（跨会话保留 cookies / localStorage）。
- **GUI 产品**：CloakBrowser Manager（多 profile、独立指纹、CDP 端点、可 Docker + 浏览器流式访问）。
- **许可与计费**：免费 key（邮箱领取，1 并发会话）；Pro 订阅支持更多并发；OEM / SaaS 需单独许可。

## 使用前需要注意

- **⚠️ 用途属反检测 / 绕过 bot 检测的灰色地带**：项目目标是"让自动化流量看起来像真人并绕过检测"。即使 `BINARY-LICENSE.md` 的《Acceptable Use》明确禁止凭证填充、暴力登录、绕过未授权系统的认证、欺诈与身份盗用等，**"绕过检测"本身仍可能违反目标站点的服务条款与当地法律**，风险由使用者自担。本篇不提供任何绕过方法或使用步骤。
- **⚠️ 二进制是专有软件，不是开源**：仓库 MIT 只覆盖包装源码；`BINARY-LICENSE.md` 禁止再分发 / 转售 / 逆向 / 修改，且**最新 major 版本需付费订阅**、**每次启动都需 license key**（免费额度为**一个并发会话**）。
- **⚠️ 商用 / 嵌入要看清许可边界**：把二进制打包、嵌入、经 API 暴露或作为"browser-as-a-service"提供给第三方，需**单独的 OEM / SaaS 许可**；普通"自用抓取 / 自动化"在特定条件下被视为内部使用。
- **⚠️ 每次启动都会联系厂商服务**：license 校验与并发会话监控会与 `cloakbrowser.dev` 通信（可用 `--license-route` 选择直连 / 走代理）；README 称二进制本身不含遥测。
- **⚠️ 不解决 CAPTCHA、不内置代理轮换**：README 称其做法是"使 CAPTCHA 不出现"而非解答；且需要你**自备（住宅）代理**。
- **⚠️ 首次运行自动下载约 200MB 二进制**：来源为官方渠道，需联网并消耗流量。
- **⚠️ "通过检测"结论均为项目自述**：reCAPTCHA 得分、Turnstile / FingerprintJS / BrowserScan 通过率等**均未复现**，检测服务也可能随时调整。
- **⚠️ 关注度高但为商业项目**：ungh 34295 Star / shields 35k，两源一致度较高；**150 open Issue** 数量偏多；本项目**未 clone、未安装、未下载二进制、未运行**。

## 什么时候会再看

- 需要了解"**源码级（编译期）改指纹 vs 运行时 JS 注入**"两条隐身浏览器技术路线的差异时。
- 想参考一种"**外层包装开源 + 核心二进制专有订阅**"的商业与许可结构时（`BINARY-LICENSE.md` 是一份写得相当细的样例）。
- 评估"把反检测浏览器接到 Playwright / Puppeteer / 各类爬取框架"时，需要知道它的能力边界、许可与计费方式。
- 研究"反检测工具在《可接受使用》里如何自划红线"的写法时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同为"给 Agent / 自动化用的浏览器"，一个走 Playwright、一个走源码级隐身**：[playwright-mcp：给 LLM 用的浏览器自动化 MCP 服务器](playwright-mcp-给LLM用的浏览器自动化MCP服务器.md)——那是把 **Playwright** 封成 MCP 供 LLM 调用；本篇是**替换 Playwright 底层**的隐身 Chromium。可对照"**自动化协议层**"与"**浏览器本体改动层**"。
- **同为面向 Agent 的无头浏览器，路线不同**：[moli：为 AI Agent 打造的 Rust 无头浏览器](moli-为AI-Agent打造的Rust无头浏览器.md)——那是**用 Rust 自研**的无头浏览器；本篇是**改 Chromium 源码**的隐body方案。可对照"**另起炉灶自研引擎**"与"**在成熟引擎上做源码补丁**"。
- **同样服务于 Agent / 爬取，侧重不同**：[browser-use：给 AI 用的浏览器自动化 Python 库](browser-use-给AI用的浏览器自动化Python库.md)——本篇 README 明确把 **browser-use** 列为可直接接入的框架之一；可对照"**面向 Agent 的高层自动化库**"与"**它底下的浏览器如何规避检测**"两者的分工。
- **同属"浏览器环境 / 指纹"这条线**：[CCBaga：Claude 身份与浏览器环境管理工具](CCBaga-Claude身份与浏览器环境管理工具.md)——那是管理本地 Claude 身份与**校验本机浏览器环境读数**；本篇是**从二进制层面改写浏览器指纹**。可对照"**检测 / 核对环境读数**"与"**改写环境读数**"的对立两端。
- **同为"把网页变成可用数据"，层级不同**：[firecrawl：把网站转成 LLM 可用数据的抓取 API](firecrawl-把网站转成LLM可用数据的抓取API.md)——那是**抓取 / 解析服务**；本篇是**它底层可能用的反检测浏览器**。可对照"**数据抓取与解析层**"与"**浏览器执行 / 规避检测层**"。

## 参考来源

- 项目仓库与 README（英文，约 72.5 KB）：https://github.com/CloakHQ/CloakBrowser
- 包装源码许可（MIT）：https://github.com/CloakHQ/CloakBrowser/blob/main/LICENSE
- 二进制专有许可（Version 1.3）：https://github.com/CloakHQ/CloakBrowser/blob/main/BINARY-LICENSE.md
- 变更日志：https://github.com/CloakHQ/CloakBrowser/blob/main/CHANGELOG.md
- 官网 / 定价 / 免费 key：https://cloakbrowser.dev
- Manager GUI 仓库：https://github.com/CloakHQ/CloakBrowser-Manager
- 元数据（Star / Fork / Watcher / 创建与推送时间 / 默认分支 / Release 列表 / 文件清单）：ungh.cc `repos`、`releases`、`files` 接口，2026-12-01

以上信息核验于 2026-12-01，仅阅读仓库文档与元数据，未安装运行、未下载二进制、未复现任何"通过检测"结果或性能宣称。
