# sunshine-send（阳光快传）：把文件从手机或电脑传到安卓电视的局域网工具

> 记录这个把"手机或电脑上的文件经局域网传到安卓电视"的电视端工具（`diduweiwu/sunshine-send`，应用名"阳光快传"，README 自述"一款简洁高效的 Android TV 文件传输工具，让您通过局域网快速将手机或电脑上的文件传送到智能电视"）。三条先记住：**电视端启动后自建一个 HTTP 服务并显示二维码，手机 / 电脑用浏览器扫码即可上传**（零配置、不限格式）；**MIT 许可、主语言 Kotlin、默认分支 `master`**；**项目很小（18 Star / 1 位贡献者 / 56 文件）且推送停在 2026-09-18**。**未 clone、未编译、未安装、未在电视上运行、未实际传过文件。**

- 状态：草稿
- 最近核验：2026-11-27（阅读 `master` 分支 `README.md`（2,915 字节）、`LICENSE`（MIT，1,061 字节）、文件清单（56 项）、ungh.cc / shields.io 元数据与 Release 列表；**未 clone、未编译、未安装 APK、未在电视上运行、未实际发送或接收任何文件**）
- 适用范围：想在**同一局域网内**把手机 / 电脑上的文件（视频 / 图片 / 文档 / APK 等）快速传到**安卓电视 / 电视盒**、又不想用 U 盘或配置共享的个人；也可参考"**安卓端内嵌 HTTP 服务 + 浏览器当客户端 + 二维码接入**"的落地形态

## 核心结论

**项目自述（事实）**：README 自述"阳光快传（SunshineSend）是一款简洁高效的 Android TV 文件传输工具，让您通过局域网快速将手机或电脑上的文件传送到智能电视"；背景为"在智能电视使用场景中，经常需要将手机或电脑上的文件（视频、图片、文档等）传送到电视上查看。传统方式往往需要 U 盘拷贝或复杂的网络配置。阳光快传提供了一个零配置、开箱即用的解决方案——只需在同一局域网内，通过浏览器即可轻松上传文件到电视"。README 功能特性列有：零配置启动（启动后自动生成服务）、扫码即传、任意格式（不限文件类型）、实时进度（Web 与 TV 端同步）、在线升级、APK 自动安装、文件管理（打开 / 删除）、持久化存储（重启后仍显示）、遥控器支持（D-pad 导航）、打赏支持（内置支付宝与微信收款码）。README 技术架构表列出：平台 Android TV（minSdk 21，Android 5.0+）、HTTP 服务器 **NanoHTTPD 2.3.1**、二维码生成 **ZXing 3.5.3**、数据持久化 **SharedPreferences + Gson**、文件共享 **FileProvider**。

**我的判断（未经实测）**：这是一个**很小、单人维护、形态清晰**的安卓电视传文件工具——它把"接收端"放在**电视**这一侧：电视端 App 一启动就内嵌一个 HTTP 服务并展示二维码，手机 / 电脑**不必装任何客户端**，用浏览器扫码即可上传，与 LocalSend 那类"两端都装 App、走自有协议"的路线相反，反而与桌面端 `file-share`（宿主起 HTTP 服务、对端用浏览器）的取舍一致，只是宿主从电脑换成了电视。使用前要特别留意三点：① **README 未描述任何访问鉴权 / 密码**，能访问到该地址的人即可上传，**只适合可信局域网**（此点按 README 未提及推断，**未实测**）；② 项目**推送已停两月余**（`pushedAt` 2026-09-18）、**1 位贡献者**，长期维护与安全支持的确定性有限；③ 电视端需**自行解决 APK 安装渠道**（README 未给应用商店链接）。所有功能与描述**均照录 README 与元数据，我未 clone、未编译、未安装、未在电视上运行、未实际传输**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | `diduweiwu/sunshine-send`（应用名"阳光快传 / SunshineSend"） |
| 描述 | 阳光快传-一款简洁高效的 Android TV 文件传输工具，让您通过局域网快速将手机或电脑上的文件传送到智能电视。 |
| 官网 | **无独立官网**（README 未给官网） |
| 许可证 | **MIT**（根 `LICENSE`，1,061 字节，Copyright (c) 2026 纯白约定） |
| 主语言 | **Kotlin 87.6%**（shields.io `languages/top`，2026-11-27） |
| 技术栈 | **Kotlin / Android TV** · **NanoHTTPD 2.3.1**（HTTP 服务）· **ZXing 3.5.3**（二维码）· **SharedPreferences + Gson**（持久化）· **FileProvider**（文件共享）· GitHub Actions（`.github/workflows/build.yml`） |
| 关注度 | **18 Star / 2 Fork / 1 关注**（ungh，2026-11-27）/ **18 Star / 2 Fork**（shields.io） |
| 开放 Issue / 贡献者 | **2 开放 Issue**、**1 贡献者**（shields.io，2026-11-27） |
| 维护状态 | **2026-07-28 创建**；`pushedAt` 2026-09-18、`updatedAt` 2026-11-25（ungh）；shields.io 记最近提交为 september、创建为 july；**推送已停两月余** |
| 默认分支 | **`master`** |
| 发行版 | **6 Release**；最新 **`v1.1.2`**（ungh，2026-11-27；**各 Release 的具体日期未核实**） |
| 体积 | **56 文件** |
| 仓库根目录要点 | `README.md`、`LICENSE`、`.github/workflows/build.yml`、`build.gradle.kts` / `settings.gradle.kts` / `gradle.properties`、`gradle/`（wrapper）、`app/`（`build.gradle.kts`、`keystore.properties.example`、`src/main/java/com/sunshinesend/app/`、`src/main/res/`）、`screenshots/` |

## 功能与形态

**形态：电视端 App + 其他设备用浏览器。** README 使用方式：在 Android TV 上安装并启动应用后，**屏幕左侧显示服务地址二维码，右侧显示已接收文件列表**；手机 / 电脑浏览器扫描该二维码打开 Web 上传页，选择或拖拽文件上传，**上传过程中电视端与 Web 端同步显示进度**。

**文件管理**：遥控器选择文件后点"打开"（调用系统默认应用）或"删除"（从列表和存储中移除）；文件列表自动保存，重启后依然显示。

**在线升级**：点击标题栏右侧"检查更新"按钮，应用从 GitHub 检查是否有新版本，发现更新后可下载安装。

**端口转发（开发者调试）**：README 给出 `adb forward tcp:9527 tcp:9527`，随后浏览器访问 `http://localhost:9527` 调试 Web 页面。

**代码结构（据文件清单，仅列文件名）**：`app/src/main/java/com/sunshinesend/app/` 下有 `MainActivity.kt`（主界面）、`server/SimpleServer.kt`（HTTP 服务器）、`ui/FileAdapter.kt`（文件列表适配器）、`util/QrCodeUtil.kt`（二维码生成）、`util/PortUtil.kt`（获取局域网 IP）、`util/ApkInstaller.kt`（APK 安装）、`data/FileRepository.kt` / `data/SavedFile.kt`（数据）、`update/UpdateManager.kt`（更新）；Web 上传页为 `app/src/main/res/raw/index.html`；构建由 `.github/workflows/build.yml` 执行。

**分发**：README 未给应用商店链接；`.github/workflows/build.yml` 为 GitHub Actions 构建配置。仓库 `screenshots/` 内含 `banner.webp`、`logo.webp`、`1.png`～`3.png` 及 `alipay.png` / `wechat.png`（打赏收款码）等图片（README 以相对路径引用，本笔记不内嵌）。

## 使用前需要注意

- **⚠️ 项目小、单人维护、推送已停两月余。** 仅 **1 位贡献者**、**56 文件**、**2 开放 Issue**；`pushedAt` 2026-09-18 距核验约两月余无新推送（`updatedAt` 2026-11-25 可能含元数据变动）——长期维护与安全支持的确定性有限。
- **⚠️ README 未描述任何访问鉴权 / 密码。** 功能与使用方式只提到"同一局域网内用浏览器扫码即可上传"，未见访问口令等控制；按此推断**只适合可信局域网**（**未实测**）。
- **⚠️ 电视端安装需自行解决渠道。** README 第一步即要求在 Android TV 上安装并启动应用，但**未提供应用商店链接**；需自行下载 APK 或用其它方式装入电视。
- **⚠️ 在线升级依赖从 GitHub 检查更新。** README 说明应用"从 GitHub 检查是否有新版本"；若电视所在网络访问 GitHub 受限，在线升级可能不可用（**未实测**）。
- **⚠️ 内置打赏收款码。** README 含支付宝 / 微信收款码图片（`screenshots/alipay.png`、`screenshots/wechat.png`）并说明"支持开发者"，属作者内置内容。
- **⚠️ 本笔记只读 `README.md` / `LICENSE` / 文件清单 / 元数据与 Release。** Star / Fork / Issue / 贡献者等数字为 2026-11-27 快照，会随时间变化；**传输速度、实际安全性、电视端兼容性均未核实**。

## 什么时候会再看

- 想**在同一局域网把手机 / 电脑上的文件快速丢到安卓电视**、又不想插 U 盘或用 SMB / DLNA 共享时；
- 想参考"**安卓端内嵌 HTTP 服务 + 二维码 + 浏览器当客户端**"这种轻量传文件形态的实现时；
- 想评估一个**单人维护小项目**是否值得长期使用、或关注其后续维护与更新时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [file-share](file-share-局域网内用浏览器传文件与文本的轻量共享工具.md)：那同样是"**宿主起 HTTP 服务、对端用浏览器**"的局域网共享工具，只是宿主是**桌面 Tauri 应用**；本篇把同一形态搬到**电视端**（电视自建服务、手机 / 电脑扫码上传）——可对照"桌面宿主"与"电视宿主"两种落点。
- [LocalSend](localsend-局域网内跨设备传文件的开源AirDrop替代.md)：那是"**两端各装客户端、走自有协议（REST over HTTPS）**"的跨平台互传；本篇是"**电视端一个 App、对端免装用浏览器**"，可对照"对等协议"与"单点托管"两种取舍。
- [android-airplay-server](android-airplay-server-把安卓设备变成AirPlay接收端.md)：那是把**安卓 / Android TV 变成 AirPlay 接收端**（接收 iOS / macOS 的投屏）；本篇是把**安卓电视变成文件接收端**（接收手机 / 电脑上传的文件）——可对照"投屏接收"与"文件接收"两类"把内容送进电视"的做法。

## 参考来源

- README 原始文件：https://raw.githubusercontent.com/diduweiwu/sunshine-send/master/README.md
- 许可证（MIT）：https://raw.githubusercontent.com/diduweiwu/sunshine-send/master/LICENSE
- 元数据 / 文件清单（ungh.cc 镜像）：https://ungh.cc/repos/diduweiwu/sunshine-send 、https://ungh.cc/repos/diduweiwu/sunshine-send/files/master
- 徽章（许可 / Star / Fork / Issue / 贡献者 / 主语言 / 最近提交 / 创建时间）：https://img.shields.io/github/license/diduweiwu/sunshine-send.json 等

以上信息核验于 2026-11-27。
