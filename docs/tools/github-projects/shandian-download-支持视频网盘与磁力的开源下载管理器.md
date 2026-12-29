# 闪电全能下载：支持视频站点、网盘、BT 与网页嗅探的跨平台下载器

> 功能覆盖面很广的开源下载管理器：把视频站、网盘直链、磁力/BT/ed2k、Hugging Face 模型仓库与网页隐藏媒体集中到一个桌面应用，还带浏览器扩展与双语字幕。收藏它主要是记录功能边界与合规风险，不复制下载/安装步骤。

- 状态：草稿
- 最近核验：2026-12-29（读 `master` 分支 `README.md` 前段、ungh 文件清单（514 项）、Release 与元数据；**未下载、未安装、未用任何链接测试下载**）
- 适用范围：README 标注 macOS 14+ 与 Windows 10/11（Windows 版为 Tauri，独立仓库由 `@cgeek-dev` 维护）；浏览器扩展支持 Chrome / Edge

## 核心结论

- **它是什么**：`chenmozhe008/shandian-download`（闪电全能下载）是 GPL-3.0 的跨平台下载工具：把链接交给它管理、显示进度；macOS 版还提供外语视频双语字幕、导出 SRT、网页音视频嗅探、自动分类资料库与定时下载。
- **覆盖来源**：HTTP 直链、磁力、BT 种子、ed2k；YouTube、X、Vimeo、新片场、B 站、抖音、Facebook、Instagram、小红书（宣称无水印）、微信视频号；百度/阿里/夸克/UC 网盘直下；Hugging Face 公开仓库批量下载；飞书与轻雀文档音视频、音效站与网页播放中的隐藏媒体。README 注明实际能否获取取决于访问权限与站点支持。
- **传输与增强**：HTTP 分段与 YouTube 4 路分片并发；GitHub/Hugging Face 公开文件测速选镜像并断点续传；磁力合并公开 tracker，冷门 BT 可交给本机迅雷或 PikPak 离线（第三方依赖）；浏览器扩展支持页面嗅探、波形试听、批量抓链与网盘/文档一键保存。以上均为 README 自述。
- **状态**：ungh **101 Star / 13 Fork / 0 关注**；shields **102 / 13 Fork / 0 open Issue / 2 contributors / GPL-3.0**；创建 2026-10-28，最后推送 2026-12-25；23 个 Release，最新 `v0.22.55`（2026-12-06），迭代频繁。代码有 Swift（macOS）、Rust/JS/TS（Windows 与扩展）两条技术线。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [chenmozhe008/shandian-download](https://github.com/chenmozhe008/shandian-download) |
| GitHub 描述 | 快速、全能、免费无广告的开源下载工具；支持 YouTube、X、新片场、B 站、抖音、Facebook、Instagram、Vimeo、小红书、视频号，以及百度/阿里/夸克网盘、磁力、音效与飞书文档视频；支持 macOS 与 Windows |
| 许可 | **GPL-3.0**（根目录 `LICENSE`） |
| 主语言 | shields 顶层语言 **35.1%**（未显示名）；`.swift` 161、`.js` 86、`.rs` 68、`.cjs` 39 |
| 统计（ungh） | **101 Star / 13 Fork / 0 关注**；shields：**102 Star / 13 Fork / 0 open Issue / 2 contributors** |
| 创建 / 更新 / 推送 | **2026-10-28T14:37:08Z / 2026-12-27T17:30:24Z / 2026-12-25T15:18:40Z** |
| 默认分支 / Release | `master`；**23 个 Release**，最新 `v0.22.55`（2026-12-06），此前 `v0.22.32`（12-04）、`v0.22.20`（12-01） |
| 文件清单 | **514 项（ungh 下界）**：`windows/`（212）、`Tests/`（108）、`Sources/`（76）、`docs/`（41）、`browser-extension/`（29）、`script/`（15）、`browser-extension-store/`（10）、`Resources/`（9） |

## 功能与形态

**（一）双平台客户端。** macOS 版为 SwiftUI 原生应用；Windows 版为 Tauri 应用，由另一贡献者独立开发维护在独立仓库（README 提供 Windows 下载入口）。这意味着两个平台的同一版本号不一定代码同源，macOS 特有的双语字幕/嗅探等功能是否在 Windows 提供需看平台差异。

**（二）下载引擎与救援流程。** 支持分段并发、分片、镜像测速与断点续传；BT 会合并公开 tracker，冷门资源可自动转交本机迅雷/PikPak 离线下载并在完成后清理云端副本。第三方网盘/离线服务会引入账号登录、限速与隐私边界。

**（三）字幕与 AI 加工。** 宣称外语视频最高 4K 或仅音频下载、自动生成中英双语字幕、AI 模式重排碎片断句并统一术语、输出 `.ass`；下载时会自动补齐 FFmpeg 与 Deno（运行时下载二进制，需关注来源校验）。

**（四）浏览器扩展与资料库。** Chrome/Edge 完整版扩展可识别网页音视频、波形试听、批量抓链并发送到客户端；客户端提供电影/视频/网盘/其他分类、定时下载、边下边播与合集抽屉。

## 使用前需要注意

- **⚠️ 版权与站点条款**：下载 YouTube/抖音/小红书/网盘/视频号内容，尤其是去水印或批量下载，可能违反站点条款与当地版权法；只应用于你有权保存的内容，不要把功能可用性当合法授权。
- **⚠️ 第三方服务与凭证**：迅雷/PikPak 离线、网盘登录、浏览器扩展与第三方解析脚本会涉及账号、Cookie 或付费服务；README 也说明“能否获取取决于访问权限与站点支持”，不要向不可信脚本交出主账号。
- **⚠️ 运行时下载组件与扩展权限**：macOS 版会自动下载 FFmpeg/Deno，扩展需读取网页媒体与页面数据；应检查下载源、签名与扩展权限，企业/高敏环境慎用。
- **⚠️ Windows 版本独立维护**：仓库目录与 README 都把 Windows 版指向 `cgeek-dev/shandian-download`；版本、功能、许可证与供应链需分别核验。
- **⚠️ 未实测**：未下载安装、未解析任何站点、未生成字幕、未验证“无水印/4K/不限速”等自述。

## 什么时候会再看

- 需要统一管理 HTTP、BT、magnet 与多站点视频下载，或参考下载器如何做分段、镜像测速与扩展联动时。
- 想评估视频双语字幕工作流（转写、重排断句、术语统一、ASS 输出）的实现思路时。
- 需要记录这类“全来源下载器”的合规边界、第三方服务依赖与双平台维护结构时。

## 相关笔记

- [返回 GitHub 项目收藏索引](README.md)

## 参考来源

- [chenmozhe008/shandian-download（GitHub）](https://github.com/chenmozhe008/shandian-download)
- [项目 README](https://github.com/chenmozhe008/shandian-download/blob/master/README.md)
- [ungh.cc 仓库元数据](https://ungh.cc/repos/chenmozhe008/shandian-download)

> 核验说明：以上基于 2026-12-29 的 README、Release 与元数据快照；未安装运行，下载、字幕、嗅探与第三方离线功能均未验证。
