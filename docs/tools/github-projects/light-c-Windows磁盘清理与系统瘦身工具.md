# light-c：Windows 磁盘清理与系统瘦身工具

> 记录这个用 **React + TypeScript + Rust + Tauri** 做的 Windows 桌面清理工具（C 盘清理、大文件、社交/AI 缓存、驱动与注册表清理等）；也记下三个使用前要点：**授权是自撰的"源可见"许可（非 OSI 开源、限非商业）**、**部分功能会改注册表/驱动/系统组件且需管理员或重启**、以及**只有 1 位贡献者**。（本篇**只记元数据与结构**，不写任何注册表/驱动/系统改写步骤。）

- 状态：草稿
- 最近核验：2026-11-24（阅读 `main` 分支 `README.md`（含 Safety Notes）与文件清单（312 项）、根 `LICENSE`（LightC Source Available License v1.0 全文）、ungh.cc / shields.io 元数据、Release 列表；**未下载安装包、未安装、未运行、未执行任何清理/注册表/驱动操作**）
- 适用范围：**Windows 10 或更高**；开发态需 **Node.js 20.19+** 与 **Rust + Tauri 2 工具链**；支持便携模式

## 核心结论

**项目自述（事实）**：描述为 `A free, minimalist, lightweight, and high-performance C-drive cleanup tool.` 一句话——**面向 Windows 的 C 盘清理与系统瘦身工具**，把清理、分析、维护类模块收进一个桌面应用。

**五个最该记住的点：**

1. **模块覆盖广**：垃圾清理（临时文件、传递优化、缩略图、DirectX 着色器缓存、可重建的 Defender 缓存）、大文件查找、**社交 App 缓存**（微信 / QQ / 钉钉 / 飞书等）、**AI 工具缓存**（Claude Code / Codex / Cursor / Trae / Windsurf / 豆包等）、系统组件瘦身、旧驱动、卸载残留、注册表清理、右键菜单清理、目录分析、磁盘增长分析、Shell 图标管理、AI 模型存储分析。
2. **安全边界写得比较具体**（README "Safety Notes"）：**不扫描/删除 Defender 根目录、隔离区、定义更新等受保护数据**，Defender 清理仅限**可重建的 `LocalCopy` / `Support` 目录**；**System32 仅限明确支持的 DirectX 着色器缓存路径**。
3. **界面与本地化**：支持**简体中文 / 繁体中文 / 英文 / 日文**；模块页、扫描阶段、设置随语言切换。
4. **技术栈 + 便携模式**：**React + TypeScript + Rust + Tauri**；放 `LightC.portable.json` 到可执行文件旁即进入**便携模式**（配置、本地数据、WebView 数据写到程序旁，而非默认用户目录）。
5. **授权不是标准开源**：根 `LICENSE` 为 **"LightC Source Available License v1.0"**（**GitHub 无法识别其许可证**），允许查看/研究/个人·教育·安全审查·研究·评估·非商业开发用途，**限制商业化与再分发二进制**。

**我的判断（未经实测）**：这类"**Windows 一站式清理/瘦身**"工具的实际价值在于**模块覆盖面与安全边界**，而该项目在 README 里**明确划出了不动 Defender 受保护数据、System32 仅碰支持的着色器缓存**的边界，这点比"随手清"更克制。但必须注意：**它包含注册表清理、旧驱动处理、系统组件瘦身、Shell 图标管理等会改动系统配置的功能**（README 说明部分操作**需管理员权限或系统重启**，且可能残留"未完成"），**使用前应逐项确认并有备份**；授权是**自撰的"源可见"许可（非 OSI 开源、限非商业）**，与 MIT/Apache 系不同；且**仅 1 位贡献者**、体量小。按本仓库规则，**本篇只记元数据与结构，不记录任何注册表/驱动/系统改写的可操作步骤**。所有功能与描述**均照录 README，我未下载、未安装、未运行**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [Chunyu33/light-c](https://github.com/Chunyu33/light-c) |
| 描述 | `A free, minimalist, lightweight, and high-performance C-drive cleanup tool.` |
| 许可证 | **LightC Source Available License v1.0**（根 `LICENSE`，5,935 字节；**非 OSI 开源**，shields 报 "not identifiable by github"） |
| 主语言 | **Rust 51.6%**（shields.io `languages/top`，2026-11-24）；文件构成 312 项中 `.rs` 98、`.tsx` 77、`.ts` 39、`.json` 35、`.md` 6 |
| 技术栈 | **React + TypeScript（前端）+ Rust（后端）+ Tauri 2（桌面）**；支持便携模式；含中/繁/英/日多语言 |
| 关注度 | **3,452 Star / 146 Fork / 5 关注**（ungh.cc，2026-11-24）；shields 报 4.1k Star / 170 Fork |
| 开放 Issue / 贡献者 | **5 开放 Issue**、**1 贡献者**（shields.io，2026-11-24） |
| 维护状态 | **2026-01-26 创建**；`pushedAt` 2026-11-10、`updatedAt` 2026-11-13（ungh）；`last-commit` 徽章 "november" |
| 默认分支 | `main` |
| 发行版 | **≥30 Release**（ungh 上限，属下界；最新 **`v2.19.0`**，2026-11-17；`v2.18.4` 2026-11-16、`v2.18.3` 2026-11-10 …） |
| 体积 | **312 文件**（ungh 文件清单，属下界）。顶层含 `README.md` / `README.zh-CN.md` / `LICENSE` / `AGENTS.md` / `CHANGELOG.md` / `CHANGELOG-zh.md` / `package.json` / `vite.config.ts` / `index.html` / `pack.ps1` |

## 使用前需要注意

- **⚠️ 授权是自撰"源可见"许可（非开源、限非商业）**：**GitHub 无法识别该许可证**；条款允许查看/研究/个人·教育·安全审查·研究·评估·非商业开发与修改，但**限制商业化与再分发编译产物/安装包**；**二次分发或商用前务必先读 `LICENSE`**。
- **⚠️ 部分功能会改动系统配置**：包含**注册表清理、旧驱动处理、系统组件瘦身、Shell 图标管理**等模块；README 注明**部分操作需管理员权限或系统重启**，且可能仍显示"未完成"。**使用前逐项确认、先做备份**（本篇不记录操作步骤）。
- **⚠️ 涉及社交/AI 工具的缓存目录**：会**审查微信 / QQ / 钉钉 / 飞书，以及 Claude Code / Codex / Cursor / Trae / Windsurf / 豆包等**留下的缓存目录后再清理——**误删可能影响对应应用的正常使用**，请先看清列表。
- **⚠️ 单人项目、体量小**：**仅 1 位贡献者、5 个开放 Issue**；虽已有 ≥30 个 Release 迭代（最新 `v2.19.0`），但**长期维护与社区兜底有限**。
- **⚠️ 发行包签名/来源未核验**：我**未下载安装包**，Release 产物的**签名 / 校验情况未核实**；请自 GitHub Release 获取并自行确认完整性（README 提供 `pack.ps1` 打包脚本）。
- **⚠️ README 含赞助二维码**：README 内嵌微信/支付宝收款二维码，自述"免费使用、赞助不影响功能"，但属**个人收款**，与项目使用无关，仅作提示。

## 什么时候会再看

- 需要一份"**Windows C 盘清理 + 分析 + 系统瘦身**"的桌面工具，且想先看它的**安全边界**是否靠谱时
- 想参考"**Tauri + Rust 做 Windows 系统工具**"的工程组织（多模块 + 便携模式 + 多语言）时
- 想对照其他"**清理 / 磁盘工具**"类项目时（见"相关笔记"）

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [wechat-local-viewer](wechat-local-viewer-本地查看微信聊天记录的工具.md)：两者都是**面向 Windows 的本地桌面工具**且都**触及微信相关数据**——本篇是**清理缓存**，那篇是**查看聊天记录**，可对照两者对同一数据域的不同用途与风险。
- [SubFlow](SubFlow-语幕本地AI字幕翻译与配音工具.md)：两者都是**本地优先、Python/Rust 混栈的桌面工具**（一个是 Windows 系统清理，一个是音视频字幕/配音），可对照各自"本地运行 + 可选联网"的边界设定。
- [tubatools](tubatools-图吧工具箱的WinUI3现代化重制版.md)：同属**面向 Windows 的系统维护 / 工具箱**——本篇聚焦**磁盘清理与系统瘦身**，那是把验机、跑分、驱动与清理维护聚进一个 WinUI 3 工具箱；可对照"单一清理工具"与"全功能工具箱"的取舍。
- [viap](viap-把Windows应用与数据迁到其他盘.md)：同为**面向 Windows 系统盘管理**的工具——本篇清理缓存 / 瘦身，那篇用 NTFS 目录联接把应用与数据**迁到其他盘且原路径仍可用**；一个"清"、一个"搬"，都需管理员权限并面对文件系统级风险。

## 参考来源

- GitHub 仓库：<https://github.com/Chunyu33/light-c>
- 元数据来源：ungh.cc（`repos` / `releases` / `files`）与 shields.io 徽章，均于 2026-11-24 核验
