# file-share：局域网内用浏览器传文件与文本的轻量共享工具

> 记录这个"桌面端一键起服务、其他设备用浏览器访问"的局域网文件 / 文本共享工具（`tri5m/file-share`，README 自述"一个面向局域网的轻量文件与文本共享工具"）。三条先记住：**不需要账号、公网服务器或第三方云盘，只要设备在同一局域网**；**桌面端用 Tauri（Rust）起一个内嵌 HTTP 服务，手机 / 平板扫码用浏览器当客户端**；**许可证 MIT、Rust + Tauri、默认分支 `main`**。

- 状态：草稿
- 最近核验：2026-11-27（阅读 `main` 分支 `README.md`、`LICENSE`、文件清单（108 项）与顶层文件、ungh.cc / shields.io 元数据、Release 列表；**未 clone、未安装、未运行、未在两台设备间实际发送或接收任何文件**）
- 适用范围：**同一局域网内**在 Windows / macOS 与手机 / 平板之间临时传文件、传文本、复制下载链接；开发态需 **Node.js + Rust / Cargo + Tauri 平台依赖**

## 核心结论

**项目自述（事实）**：README 自述"FileShare 是一个面向局域网的轻量文件与文本共享工具，用来解决手机、平板、电脑之间临时传文件、传文本、复制下载链接不方便的问题。它不需要账号、不需要公网服务器，也不需要把文件上传到第三方云盘，只要设备在同一个局域网内，就可以通过浏览器访问共享页面完成传输。"主要功能包括：桌面端一键启动 / 停止共享、自动生成局域网访问地址与二维码；管理端可直接共享本机文件（不复制内容）；Web 客户端可上传文件、发布文本、下载与复制链接；支持大文件下载、Range 断点 / 分段请求、多网卡地址选择、系统托盘后台运行与自动更新。

**四个最该记住的点：**

1. **它是"宿主服务 + 浏览器客户端"，不是"设备对设备"协议。** 桌面端（Tauri GUI）启动内嵌的 **Rust HTTP 服务**，浏览器打开的就是客户端页面；手机上**不用装任何 App**，扫码即用——这点与"两端都装客户端"的同类工具（如 LocalSend）路线不同。
2. **管理端共享本机文件只登记路径、不复制内容。** README 明确："管理端共享文件只登记本机路径，不复制文件内容，也不走上传接口"——等于把电脑上的（大）文件**直接开放**给局域网内可访问者下载；源文件被移动 / 删除后列表会标记失效。
3. **客户端上传落到服务端用户的 `Downloads` 目录。** 上传接口 body 限制 **10G**，重名自动追加序号；下载接口不做业务大小限制，支持 `Range` 与 `Accept-Ranges: bytes`。
4. **它是三层结构，前端静态资源被内嵌进应用。** README「开发介绍」：管理端 = Tauri 桌面 GUI；内嵌服务 = Rust HTTP 服务（客户端页面、接口、SSE、下载状态、Range 下载、上传保存、元数据持久化）；客户端 = 局域网 Web 页面。前端静态资源在 `public/`，Rust 服务用 `include_str!` 内嵌，改完 `public/` 需重启一次开发服务才生效。

**我的判断（未经实测）**：这是个**轻、小、单人维护**的局域网传文件工具（60 Star、1 位贡献者），卖点是"**手机免装客户端、扫码即用**"，与 LocalSend 那类"两端都装 App、走自有协议"的方案是两种取舍：**它更省客户端、但把文件经由宿主这台机器的 HTTP 服务暴露**。使用前要特别留意两点：① **无账号无鉴权**——局域网内能访问到该地址的人即可下载管理端登记的本机文件、上传文件或发布文本，**只适合可信局域网**；② macOS 包**未签名 / 未公证**，README 直接给出 `xattr -dr com.apple.quarantine` 的**去掉隔离属性**做法绕过 Gatekeeper。所有功能与描述**均照录 README 与元数据，我未 clone、未安装、未运行、未在两台设备间实际传输**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [tri5m/file-share](https://github.com/tri5m/file-share) |
| 描述 | 一个 web 局域网文件共享工具 |
| 官网 | **无独立官网**（README 未给官网；使用请前往 Releases 下载打包好的安装包） |
| 许可证 | **MIT**（根 `LICENSE`，1,098 字节，Copyright (c) 2026 Trifolium Wang） |
| 主语言 | **Rust 49.0%**（shields.io `languages/top`，2026-11-27） |
| 技术栈 | **Tauri**（桌面端 / 打包 / 自动更新）· **Rust**（`src-tauri/` 内嵌 HTTP 服务）· 原生 JS / HTML / CSS（`public/` 客户端页面，经 `include_str!` 内嵌）· SSE（下载状态推送）· GitHub Actions（多平台打包） |
| 关注度 | **60 Star / 2 Fork / 2 关注**（ungh.cc，2026-11-27）/ **约 60 Star / 约 2 Fork**（shields.io） |
| 开放 Issue / 贡献者 | **2 开放 Issue**、**1 贡献者**（shields.io，2026-11-27） |
| 维护状态 | **2026-04-25 创建**；`pushedAt` 2026-11-05、`updatedAt` 2026-11-16（ungh）；**活跃** |
| 默认分支 | **`main`** |
| 发行版 | **16 Release**（ungh 上限约 30，按下界看待）；最新 **`v1.0.14`**（2026-11-05），前序 `v1.0.13` 2026-09-12、`v1.0.12` 2026-09-12、`v1.0.11` 2026-09-08 …（含 `-rc.1` 预发布） |
| 体积 | **108 文件**（ungh 文件清单，属下界） |
| 仓库根目录要点 | `README.md`、`LICENSE`、`AGENTS.md`、`package.json` / `package-lock.json`、`public/`（`client.html` / `admin.html` / `app*.js` / `styles.css` / `i18n.js`）、`src-tauri/`（`Cargo.toml` / `tauri.conf.json` / `Info.plist` / `build.rs`）、`docs/`（截图与 `changelists/`）、`scripts/`（macOS dmg、updater json 生成脚本） |

## 功能与形态

**三层结构（README「开发介绍」）：**

| 层 | 实现 | 职责 |
| --- | --- | --- |
| 管理端 | Tauri 桌面 GUI | 启动 / 停止局域网共享、选择与查看本机文件、移除共享条目、托盘控制 |
| 内嵌服务 | Rust HTTP 服务 | 客户端页面、接口、SSE、下载状态、Range 文件下载、上传保存、元数据持久化 |
| 客户端 | 局域网 Web 页面 | 上传文本 / 文件、下载文件、复制文本与复制下载链接 |

**接口（README「接口说明」，仅作结构留档）**：`/` 与 `/client.html` 返回客户端页；`/api/share-info` 返回访问链接 / 二维码 / 可用地址列表；`/api/download-events` 经 SSE 推送下载中文件与速率；`/api/items/:id/download` 支持普通与 Range 下载；管理端登记本机文件、发布文本、移除条目走 Tauri command，**不暴露对应的 HTTP 管理接口**。

**分发与更新**：GitHub Actions 在推送 `v*` 标签时自动构建 macOS（Apple Silicon / Intel `.dmg`）、Windows x64 安装包与自动更新包；桌面应用经系统托盘"检查更新"获取新版本；自动更新依赖 **Tauri updater 签名私钥**（README 说明私钥在 `.updater/` 且已 `.gitignore`，发布时以 `TAURI_SIGNING_PRIVATE_KEY` 等 Secrets 注入）。

## 使用前需要注意

- **⚠️ 无账号、无鉴权，只适合可信局域网。** 局域网内能访问到服务地址的人即可下载管理端登记的本机文件、上传文件或发布文本；**不要在有不可信设备的网络里开启**。
- **⚠️ "共享本机文件"等于把该文件直接开放下载。** 管理端只登记路径、不复制内容，源文件权限与内容即被暴露给局域网；**共享前确认目录与文件范围**（源文件被移动 / 删除会标记失效）。
- **⚠️ macOS 包未签名 / 未公证，README 给出去隔离属性的做法。** README 提供 `xattr -dr com.apple.quarantine /Applications/FileShare.app`（以及 dmg 内"损坏修复"文件）来绕过 Gatekeeper 的"已损坏"提示——**这等价于关闭该 App 的隔离检查，请自行判断是否接受**。
- **⚠️ 上传落到服务端用户的 `Downloads` 目录。** 客户端上传保存到服务端当前用户的 `Downloads`，重名追加序号；上传接口 body **限制 10G**，下载接口不做业务大小限制。
- **⚠️ 自动更新依赖签名私钥。** 自行打包启用自动更新时需提供 Tauri updater 签名私钥；**私钥泄露或丢失会影响更新链**（README 强调私钥目录不入库）。
- **⚠️ 单人维护、体量小。** 仅 1 位贡献者、108 个文件、2 个开放 Issue；长期维护与安全支持的确定性有限。
- **⚠️ 本笔记只读 `README.md` / `LICENSE` / 文件清单 / 元数据与 Release**；Star / Fork / Issue / 贡献者等数字为 2026-11-27 快照，会随时间变化。

## 什么时候会再看

- 想**在同一局域网内临时在手机 / 平板与电脑之间传文件或文本**、又不想给手机装客户端时；
- 想参考"**桌面端内嵌 HTTP 服务 + 浏览器当客户端 + 二维码接入**"这种"手机免安装"的传文件形态时；
- 想参考一个**轻量 Tauri 应用如何做多网卡地址选择、Range 大文件下载、SSE 状态推送与自动更新签名**的落地写法时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [localsend](localsend-局域网内跨设备传文件的开源AirDrop替代.md)：那是"**两端各装客户端、走自有协议**"的局域网互传（REST over HTTPS + 即时自签证书）；本篇是"**宿主起 HTTP 服务、对端用浏览器**"的形态——**一个要装两端、一个手机免装**，可对照"对等协议"与"宿主中转"两种取舍。
- [Tailcat-Box](Tailcat-Box-点对点直连两台电脑的桌面工具.md)：那是"**点对点直连两台电脑**"的桌面工具；本篇是"**一台机器对外提供浏览器可访问的共享页**"，可对照"直连对等"与"单点托管"两种局域网互联做法。

- **同为"文件相关"的 Windows 工具，环节不同**：[Files：Windows 现代文件管理器](Files-Windows现代文件管理器.md)——那是 Windows 资源管理器的现代替代（**文件管理**）；本篇是局域网内**传文件与文本**的共享工具。可对照"管理本机文件"与"把文件递给对端"两个环节。
- **同为"宿主起 HTTP 服务、对端用浏览器"的路子**：[sunshine-send：把文件从手机或电脑传到安卓电视的局域网工具](sunshine-send-把文件从手机电脑传到安卓电视的局域网工具.md)——那是把接收端放在**安卓电视**上、启动即自建 HTTP 服务并显示二维码供手机 / 电脑浏览器扫码上传；本篇把同一形态放在**电脑**上、供同一局域网的对端用浏览器上传文件与文本。可对照两者在"宿主是谁"与"接收端是否免装 App"上的取舍。

## 参考来源

- 项目仓库与 README：https://github.com/tri5m/file-share ；README 原始文件：https://raw.githubusercontent.com/tri5m/file-share/main/README.md
- 许可证（MIT）：https://raw.githubusercontent.com/tri5m/file-share/main/LICENSE
- 下载（Releases）：https://github.com/tri5m/file-share/releases
- 元数据 / Release / 文件清单（ungh.cc 镜像）：https://ungh.cc/repos/tri5m/file-share 、https://ungh.cc/repos/tri5m/file-share/releases 、https://ungh.cc/repos/tri5m/file-share/files/main
- 徽章（许可 / Star / Fork / Issue / 贡献者 / 主语言 / 创建时间）：https://img.shields.io/github/license/tri5m/file-share.json 等

以上信息核验于 2026-11-27。未 clone / 未安装 / 未运行。
