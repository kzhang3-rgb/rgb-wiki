# OneNAS：聚合 NAS 服务的移动客户端

> 记录它用 React Native + Expo 把 FileBrowser / WebDAV、Unraid / Portainer、Jellyfin / Emby 等一堆自建服务塞进一个安卓 App 的做法；也记下三个使用前要点：**MIT 许可**、**无独立后端（直连各服务 API）**、以及它是个**由单人用 AI 生成代码的 35★ 早期项目**。

- 状态：草稿
- 最近核验：2026-11-24（阅读 `master` 分支 `README.md`、`package.json`（1.8 KB）、根 `LICENSE`（MIT，1,065 字节）、文件清单（362 项）与顶层文件、ungh.cc / shields.io 元数据、Release 列表；**未 clone、未 `npm install`、未构建 APK、未在任何设备运行、未连接任何 NAS**）
- 适用范围：**Android**（README 仅给 Android 构建路径，`assembleRelease` 产物约 38 MB、仅 `arm64-v8a`）；开发态需 **Node.js 20+、JDK 17、Android SDK API 35+ / NDK 27.x**

## 核心结论

**项目自述（事实）**：描述为 `One NAS - 聚合多媒体/文件/NAS 管理的一体化客户端`。README 说明：作者为自建的 NAS（unraid）缺少统一 App 而"手搓的聚合 nas 服务，将常见开源服务统一打包进一个 app"，并明示"**所有代码均为 ai 手搓**"。

**四个最该记住的点：**

1. **双后端文件管理**：同一套界面下可切换 **FileBrowser**（默认）与 **WebDAV**；含文件夹 ZIP 打包下载、文本/代码在线编辑、图片/PDF/Office/音视频预览、带密码与过期的分享链接、流式搜索。
2. **NAS 系统管理（Unraid / Docker–Portainer 双后端）**：CPU / 内存 / 阵列仪表盘、磁盘温度与容量、Docker 容器与虚拟机启停、5 秒自动刷新；默认走 **Unraid GraphQL**（introspection 自动探测能力），可切 **Portainer REST**。
3. **一屏聚合多媒体服务**：Jellyfin / Emby / Navidrome / Audiobookshelf / Talebook / qBittorrent / OpenList / aria2 / Komga 各有专属页面与状态层，顶栏可固定常用服务；Jellyfin / Emby 支持 **DLNA 投屏**（由服务端推流、App 变遥控）。
4. **无独立后端**：App 直接对接 FileBrowser API / WebDAV / Unraid GraphQL / 各服务自身 REST；技术栈为 **React Native 0.86 + Expo SDK 57 + Zustand**，后台下载走**原生 Kotlin 模块**。

**我的判断（未经实测）**：这是一个"把一堆自建服务的分散 App 收拢到一个入口"的实用思路，痛点真实（自建 NAS 往往没有统一 App）。但要留意：**资料极薄**（35★ / 1 fork / 0 关注 / 1 贡献者 / 0 开放 Issue），README 自述**代码由 AI 生成**，长期可用性与数据格式无承诺；**默认分支是 `master`**；授权为宽松的 **MIT**。因为无独立后端，**你的 NAS 服务地址与账号 / token 会直接配置在手机客户端里**，安全边界需自评。所有功能与描述**均照录 README，我未 clone、未安装、未运行、未连接任何 NAS**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [yangjian1412/OneNAS](https://github.com/yangjian1412/OneNAS) |
| 描述 | `One NAS - 聚合多媒体/文件/NAS 管理的一体化客户端` |
| 许可证 | **MIT**（根 `LICENSE`，1,065 字节；Copyright (c) 2026 六分仪） |
| 主语言 | **TypeScript 92.0%**（shields.io `languages/top`，2026-11-24）；文件构成 362 项中 `.svg` 116、`.tsx` 78、`.ts` 64、`.png` 21、`.webp` 20、`.xml` 16、`.kt` 14 |
| 技术栈 | **React Native 0.86 + Expo SDK 57**（React 19.2.3）· 状态 **Zustand 5** · 导航 `@react-navigation` · 音视频 `expo-video` / `expo-audio`（Media3 / ExoPlayer）· 原生 Kotlin 模块（后台 DownloadManager）；**无独立后端**（直连 FileBrowser API / WebDAV / Unraid GraphQL / 各服务 REST） |
| 关注度 | **35 Star / 1 Fork / 0 关注**（ungh.cc，2026-11-24）；shields 报 35 Star / 1 Fork |
| 开放 Issue / 贡献者 | **0 开放 Issue**、**1 贡献者**（shields.io，2026-11-24） |
| 维护状态 | **2026-08-06 创建**；`pushedAt` 2026-10-11、`updatedAt` 2026-11-22（ungh）；`last-commit` 徽章 "october" |
| 默认分支 | **`master`**（注意：不是 `main`） |
| 发行版 | **20 Release**（最新 `v1.0.6`，2026-10-11；`v1.0.5-aria2(1.0.1)` 2026-10-07、`v1.0.5beta2` 2026-09-24、`v1.0.5` 2026-09-24 …） |
| 体积 | **362 文件**（ungh 文件清单，属下界）。顶层含 `README.md` / `LICENSE` / `AGENTS.md` / `package.json` / `package-lock.json` / `app.json` / `fix-android-env.ps1` |

## 使用前需要注意

- **⚠️ 单人项目 + 社区几乎为零 + AI 生成代码**：35★ / 1 fork / 1 贡献者 / 0 开放 Issue；README 自述"所有代码均为 ai 手搓"，**长期可用性与数据格式无承诺**。
- **⚠️ 无独立后端 = 你的凭证直接交给各服务**：App 直连 FileBrowser / WebDAV / Unraid / Portainer 及各媒体服务 API，配置里含服务地址与账号 / token（README 称配置可用 AES 加密导出 / 导入）。把 NAS 管理凭证放进手机客户端的**安全边界请自行评估**。
- **⚠️ 默认分支是 `master`**：与常见 `main` 不同，阅读源码 / 提交 PR 时注意。
- **⚠️ 仅 Android、产物仅 `arm64-v8a`**：README 只给 Android 构建路径；APK 约 38 MB、仅 `arm64-v8a`，32 位或 x86 设备不适用；仓库含 `ios` 相关配置但 README 未提 iOS 构建。
- **⚠️ 依赖你已有的第三方服务**：Jellyfin / Emby / Navidrome / qBittorrent 等均需你自建并在线；README 的 v1.0.3 记录专门适配 Jellyfin v12 的鉴权头变更，说明**上游接口变动会持续影响可用性**。
- **⚠️ release 复用 debug 签名**：README 说明 release APK"复用 debug.keystore 签名，可直接覆盖安装"——这意味着它**不是面向终端用户的正式分发签名**，来源与完整性请自行确认。

## 什么时候会再看

- 你自建了 NAS（尤其 unraid / FileBrowser / Jellyfin 这套），想找一个能统一入口的安卓客户端时
- 想参考"用 React Native + Expo 直连多个自建服务 API"的工程组织（Store 单例、缓存层、原生模块）时
- 想对照其他"聚合型播放 / 管理客户端"时（见"相关笔记"）

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [iPhoneMirror](iPhoneMirror-Windows上投屏并反控iPhone.md)：同为"把外部设备 / 服务的内容在本机聚合呈现"的客户端，且都强调**本地 / 局域网、不经项目云端**——可对照两者在"聚合对象"与"平台"上的取舍。
- [boxplayer](boxplayer-聚合网盘与影视的全平台播放器.md)：同为**聚合多个网盘 / 影视源到一个播放器**的思路，可对照"聚合服务"与"聚合播放"两种形态。

## 参考来源

- GitHub 仓库：<https://github.com/yangjian1412/OneNAS>
- 元数据来源：ungh.cc（`repos` / `releases` / `files`）与 shields.io 徽章，均于 2026-11-24 核验
