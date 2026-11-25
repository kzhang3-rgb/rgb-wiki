# EmbyProxy-VPS：VPS 上的 Emby 反代管理面板

> 记录这个**零依赖 Node 实现的 Emby 反代 / 转发管理面板**（把一个 Emby 前端域名反代并自动改写媒体地址）；也记下三个使用前要点：**仓库无 LICENSE 文件（README 末尾却自称 MIT）**、**内置"伪造请求头 / 订阅者分发 / Telegram 自动化"等灰色能力**、以及**本篇只记元数据与结构**。

- 状态：草稿
- 最近核验：2026-11-24（阅读 `main` 分支 `README.md`、文件清单（13 项）与元数据、Release 列表；**该仓库根目录无 `LICENSE` 文件**；**未 clone、未安装、未在服务器运行、未配置任何节点或账号**）
- 适用范围：**服务器端**（任意 Node.js ≥ 18 的 VPS，默认监听 3333，不占用 80/443）；**本篇只记元数据与结构**

## 核心结论

**项目自述（事实）**：描述为 `VPS反代Emby管理面板，支持前后端分离Emby`；README 称它由"Cloudflare Workers 版反代面板移植"而来，是**零依赖 Node、单文件 `server.js` + 单文件 `panel.html`** 的自托管管理面板，用于把 Emby 前端域名反代、并自动识别 / 改写 / 中转媒体地址。

**四个最该记住的点（仅描述结构，不含操作）：**

1. **它是"反代 / 转发 + 管理面板"的合体**：节点路由表把 `/前缀/**` 转发到目标 Emby 地址（多目标降级切换）；服务端可改写媒体 JSON 与 302，让媒体流经 VPS 中转或让客户端直连。技术上是**零依赖 Node 原生模块**（`server.js`）+ 单页前端（`panel.html`）。
2. **README 公开了大量"绕过 / 伪装"取向的能力**：每节点可选伪造 `Origin / Referer / X-Real-IP` 请求头（`strict` / `dual` / `realip_only` / `off`）、URL 多形式改写、`/emby` 前缀回退、门禁 + "宝贝抓到你了"跳转页、IP 白 / 黑名单与国家码封锁等——**这些明显服务于对源站访问控制的规避与抓取痕迹隐藏**。
3. **含"订阅者分发"与"Telegram 自动化"两块**：支持**订阅者密钥**分发给他人（订阅者看不到源站地址、无测速权限），并内置 **TG 签到 / Persona 自动化**（关键词自动回复、保号发言、抢注、抢红包、自定义多步任务、验证码识别、自动水群等），数据存 `data/` 下 JSON（session 加密、600 权限）。
4. **工程形态是"极简单文件 + systemd"**：`install.sh` 一键安装，`updater.js` 从 GitHub 固定 commit 备份 / 校验 / 替换更新；版本用 `VERSION` 记录、面板内检查更新。

**我的判断（未经实测）**：这是一条"**自建 Emby 反代 + 订阅分发**"的实用路线，工程上把反代、改写、访问控制、更新塞进两个文件，做到了零依赖可读。但**它的重心在"绕过源站风控 + 面向订阅者的分发"**：伪造请求头、门禁跳转页、IP / 国家封锁、Telegram 批量自动化等，常见于影视资源站的灰色运维；同时**仓库根目录并无 `LICENSE` 文件，而 README 末尾单方面写 "MIT"**，授权状态不清晰。**本篇只记元数据与结构，不含任何部署 / 配置 / 破解步骤；也未在服务器上运行或实测**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [MakkaPakka518/EmbyProxy-VPS](https://github.com/MakkaPakka518/EmbyProxy-VPS) |
| 描述 | `VPS反代Emby管理面板，支持前后端分离Emby` |
| 许可证 | **仓库无 `LICENSE` 文件**（文件清单与 raw 拉取 `LICENSE` / `LICENSE.md` / `LICENSE.txt` / `LICENCE` / `COPYING` 均未找到；shields 报 `not specified`）；**README 末尾仅以一行 `MIT` 自称**，未见许可全文 |
| 主语言 | **JavaScript 52.6%**（shields.io `languages/top`，2026-11-24）；13 项文件中 `.js` 6、`.html` 1、`.sh` 1、`.md` 1、`.yml` 1、`.apk` 1 |
| 技术栈 | **纯 Node.js 原生模块**（零第三方依赖，≥18）；单页 HTML 前端；`install.sh`（bash）+ **systemd**；自研 MTProto 客户端（TG 部分）；Chart.js（统计图，走 CDN） |
| 关注度 | **114 Star / 24 Fork / 0 关注**（ungh.cc，2026-11-24）；shields 报 117 Star / 26 Fork |
| 开放 Issue / 贡献者 | **0 开放 Issue**、**1 贡献者**（shields.io，2026-11-24） |
| 维护状态 | **2026-10-05 创建**；`pushedAt` 2026-11-02、`updatedAt` 2026-11-12（ungh）；`last-commit` 徽章 "october" |
| 默认分支 | `main` |
| 发行版 | **3 Release**（未达上限；最新 **`v2.3.0`**，2026-11-02） |
| 体积 | **13 文件**（ungh 文件清单，属下界）；顶层含 `README.md` / `VERSION` / `install.sh` / `server.js` / `panel.html` / `updater.js` / `tg-persona.js` / 3 个 `test-*.js` / 一个 `.apk` |

## 使用前需要注意

- **⚠️ 授权不清晰**：仓库**没有 `LICENSE` 文件**，仅 README 末尾写 "MIT"；**闭源 / 再分发前请先确认授权**。
- **⚠️ 功能取向偏"绕过与分发"**：README 内置**伪造 `Origin / Referer / X-Real-IP`**、门禁跳转页、IP / 国家封锁、**订阅者分发**等能力，主要服务于对源站访问控制的规避与资源分发，**使用涉及合规与版权风险，请自行判断**。
- **⚠️ 含 Telegram 批量自动化**：内置签到 / 保号发言 / 抢注 / 抢红包 / 自动水群 / 验证码识别等（原版为 Python/Telethon 移植），**可能违反 Telegram 使用条款**；账号 session 存于 `data/` 下 JSON。
- **⚠️ 单人项目、体量小**：**114★ / 1 贡献者 / 0 开放 Issue**，社区兜底有限；最新版本仅 `v2.3.0`。
- **⚠️ 无签名 / 来源需自证**：README 提供 `curl … | bash` 式一键安装；顶层还有一个 `.apk` 文件来源与用途我**未核实**，**请勿盲跑远程脚本或侧载未知包**。
- **⚠️ 本篇只记元数据与结构**：不含部署、配置、反代或自动化的任何操作步骤，**也未在服务器上运行或实测**。

## 什么时候会再看

- 需要参考"**零依赖 Node 单文件反代面板 + URL 改写 + 一键更新**"的工程组织时
- 研究"**影视媒体站反代 + 订阅分发**"这类灰色运维的常见功能结构（作风险识别样本）时
- 对照其他"自托管服务器面板"类项目时（见"相关笔记"）

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [VisInkAndroidTVRelease](VisInkAndroidTVRelease-面向安卓TV的Emby客户端.md)：同属 **Emby 生态**——本篇是**服务端反代 / 管理面板**，那篇是**电视端客户端**；可对照"服务端"与"客户端"两侧。
- [Linux-Router](Linux-Router-把Debian设备变成路由器的Web控制台.md)：同为"**自托管服务器 + Web 管理控制台**"的形态，可对照两者的面板设计与部署模型。
- [boxplayer](boxplayer-聚合网盘与影视的全平台播放器.md)：同处"**影视媒体分发 / 播放**"场景，可对照"**服务端反代**"与"**客户端聚合播放**"的分工。
- [vyline](vyline-LINE的非官方开源客户端.md)：两者都属本库按敏感类别**只记元数据与结构**的项目——那篇是**非官方客户端 / 协议逆向**，本篇是**服务端反代 / 管理面板**；可放在一起作"非官方 / 反代类"的风险识别样本，**均不作使用建议**。

## 参考来源

- GitHub 仓库：<https://github.com/MakkaPakka518/EmbyProxy-VPS>
- Release 列表：<https://github.com/MakkaPakka518/EmbyProxy-VPS/releases>
- 元数据来源：ungh.cc（`repos` / `releases` / `files`）与 shields.io 徽章，均于 2026-11-24 核验
