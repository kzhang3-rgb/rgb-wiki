# Tailcat-Box：点对点直连两台电脑的桌面工具

> 记录这个基于 **Tailscale Tailcat**（WireGuard）的**跨平台桌面 P2P 直连工具**（聊天 / 传文件 / 端口隧道 / 远程 SSH，一个短地址即可连），也记下三个使用前要点：**许可为 PolyForm Noncommercial 1.0.0（禁止商业使用）**、**发行二进制未做代码签名（SmartScreen / Gatekeeper 会拦）**、以及**"谁拿到地址 / 取件码谁就能连"的安全前提**。

- 状态：草稿
- 最近核验：2026-11-24（阅读 `main` 分支 `README.md`、`README.zh-CN.md`、根 `LICENSE`（PolyForm Noncommercial 1.0.0，4,595 字节）、`go.mod`、`wails.json`、文件清单（471 项）与顶层结构、ungh.cc / shields.io 元数据、Release 列表；**未 clone、未 `wails build`、未安装、未运行、未建立任何连接**）
- 适用范围：**桌面端 Windows | macOS | Linux**（x64 与 ARM64）；Linux 构建需 **glibc ≥ 2.39**（Ubuntu 24.04+ / Debian 13+ / Fedora 40+）；从源码构建需 **Go 1.27.1+、Node.js 20.19+（或 22.12+）、Wails CLI v2.16**

## 核心结论

**项目自述（事实）**：描述为 `Full-featured Tailcat desktop client for macOS Windows linux(Wails + embedded github.com/tailscale/tailcat)`。README 定位——**"Private, peer-to-peer connections between your computers. No account, no server to run, no port forwarding."** 一句话——**让两台电脑跨越任意网络直接互相连通的桌面工具**。

**五个最该记住的点：**

1. **底层是 Tailscale Tailcat**：连接**经公共 DERP 中继撮合**，网络允许时**切换为直连**，因此**双方都不需要公网 IP、不需要配置路由器、不需要账号**；README 称隧道流量用 **WireGuard 加密**。
2. **四类能力一个窗口**：**沟通**（文本 / 语音消息 / 语音视频通话 / 屏幕共享）、**传文件（Mew Share，点对点、取件码 / 二维码）**、**端口隧道（Tunnel，把 TCP 服务跨网可达，可发布本机或局域网主机的端口）**、**远程 SSH（自带 shell，独立于系统 `sshd`）**。
3. **Mew Share 有细节**：一个取件码可供多人使用（可设下载次数上限，最多 10 人同时下载，其余排队）；可同时开多个分享、各自设过期；**大文件直接从原位置提供而不做拷贝**；重启后同一取件码可续传。
4. **跨平台 + 常驻托盘**：Windows / macOS / Linux 原生构建（x64 / ARM64），**关窗后仍驻系统托盘**，房间 / 分享 / 隧道继续工作；含**英文与简体中文**、明暗主题、应用内更新。
5. **默认安全取向**：**SSH 默认关闭**，只允许已保存设备与当前聊天对端接入；README 强调**任何拿到房间地址 / Tunnel 地址 / 取件码的人都能连**，因此**只应分享给信任的人，用完即停**。

**我的判断（未经实测）**：它把"**Tailscale 的 P2P 网络能力**"包成了一个更好上手的桌面 GUI（Wails + React），把**聊天 / 传文件 / 端口隧道 / SSH**四种场景收进一个入口，思路接近"本地优先的点对点协作工具"。要注意三处：**许可证是 PolyForm Noncommercial 1.0.0（非商业）**，商用需另行授权；**发行二进制未做代码签名**，Windows SmartScreen / macOS Gatekeeper 会拦，且 README 强调**只从本仓库下载**；**安全模型建立在"地址即凭据"之上**——地址 / 取件码泄露即等于别人能连。所有功能与描述**均照录 README，我未 clone、未构建、未安装、未运行、未建立任何连接**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [mushroom11s/Tailcat-Box](https://github.com/mushroom11s/Tailcat-Box) |
| 描述 | `Full-featured Tailcat desktop client for macOS Windows linux(Wails + embedded github.com/tailscale/tailcat)` |
| 产品名 | **Tailcat Box（猫砂盆）**；下载页见仓库 Releases |
| 许可证 | **PolyForm Noncommercial License 1.0.0**（根 `LICENSE`，4,595 字节）；**商业使用需另行授权**；第三方组件（含 `github.com/tailscale/tailcat`）各依其原许可 |
| 主语言 | **TypeScript**（shields.io `languages/top`，2026-11-24）；文件构成 471 项中 `.go` 181、`.ts` 85、`.tsx` 76、`.md` 51 |
| 技术栈 | **Go 1.27.1 + Wails v2.16（React 前端）**；核心依赖 **`github.com/tailscale/tailcat` v0.7.0** 与 **`tailscale.com` v1.103.0-pre**（WireGuard）；前端另用 React / WebKitGTK |
| 关注度 | **96 Star / 6 Fork / 1 关注**（ungh.cc，2026-11-24）；shields 报 96 Star / 6 Fork |
| 开放 Issue / 贡献者 | **0 开放 Issue**、**2 贡献者**（shields.io，2026-11-24） |
| 维护状态 | **2026-09-21 创建**；`pushedAt` / `updatedAt` 2026-11-24（ungh）；`last-commit` 徽章 "last saturday" |
| 默认分支 | `main` |
| 发行版 | **25 Release**（未达 ungh 30 条上限，视为较完整；最新 **`v1.3.2-beta.4`**，2026-11-21；另有 `v1.3.2-beta.3` 2026-11-21、`v1.3.1` 2026-10-16 …） |
| 体积 | **471 文件**（ungh 文件清单，属下界）；主体在 `frontend/`（191）与 `internal/`（176）；顶层含 `README.md` / `README.zh-CN.md` / `LICENSE` / `SECURITY.md` / `go.mod` / `wails.json` |

## 使用前需要注意

- **⚠️ 非商业许可**：**PolyForm Noncommercial License 1.0.0**——个人 / 非商业用途可用，**商业使用需从版权持有者另行取得授权**；企业内部商业场景请先确认。
- **⚠️ 发行二进制未签名**：README 明确"Release builds are not code-signed"，**Windows SmartScreen 与 macOS Gatekeeper 会在首次启动时要求确认**，并强调**只应从此仓库下载**；安装包完整性 / 公证情况**我未核验**。
- **⚠️ "地址即凭据"的安全模型**：任何拿到**房间地址 / Tunnel 地址 / 取件码**的人都能连接；README 建议只分享给信任的人、用完即停。**这不是我在实测后给出的结论，而是照录其自述的风险提示**。
- **⚠️ 依赖上游 Tailcat / Tailscale**：底层用 **`github.com/tailscale/tailcat`** 与 `tailscale.com` 模块，连接撮合经**公共 DERP 中继**；其可用性、隐私边界与条款**取决于上游**，我未核验。
- **⚠️ 平台限制**：仅 Windows / macOS / Linux；**Linux 需 glibc ≥ 2.39**，x64 上语音 / 视频通话需用 `-full.tar.gz` 包；Windows / macOS 的 ARM64 覆盖情况以 Release 为准。
- **⚠️ 功能描述未实测**：README、`go.mod`、`wails.json` 里的能力**均照录，我未 clone、未构建、未安装、未运行、未建立任何连接**。

## 什么时候会再看

- 想在两台电脑间（跨网络、无公网 IP）**快速建立点对点直连**来传文件 / 开服务 / 远程协助时
- 想参考"**用 Wails + Go 把网络能力包成桌面 GUI**"，或"**DERP 中继 → 直连**"这种连接撮合思路时
- 想对照其他"**局域网 / 点对点传文件与远程访问**"工具时（见"相关笔记"）

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [localsend](localsend-局域网内跨设备传文件的开源AirDrop替代.md)：同为"**跨设备点对点传文件**"，但 localsend 面向**同局域网**，本篇用 **Tailscale 撮合跨网络直连**——可对照两者的可达范围与前提。
- [cloudflared](cloudflared-Cloudflare隧道客户端.md)：同为"**把服务安全地暴露 / 打通**"的隧道类工具，可对照"**Cloudflare 隧道**"与"**Tailscale 点对点**"两条路线。

## 参考来源

- GitHub 仓库：<https://github.com/mushroom11s/Tailcat-Box>
- README：<https://github.com/mushroom11s/Tailcat-Box/blob/main/README.md>（中文版 `README.zh-CN.md`）
- 许可证：<https://github.com/mushroom11s/Tailcat-Box/blob/main/LICENSE>
- Releases：<https://github.com/mushroom11s/Tailcat-Box/releases>
- 上游依赖：<https://github.com/tailscale/tailcat>
- 元数据来源：ungh.cc（`repos` / `releases` / `files`）与 shields.io 徽章，均于 2026-11-24 核验
