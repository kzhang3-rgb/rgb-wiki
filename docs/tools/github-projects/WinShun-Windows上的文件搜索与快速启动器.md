# WinShun：Windows 上的文件搜索与快速启动器

> 记录这个 **Windows 文件搜索 + 快速启动器（Win顺）**：**双击 Ctrl** 打开搜索框，边打字边出结果，文件、文件里的字、应用、系统设置、剪贴板历史都在一个框里找；也记下三个使用前要点：**MIT**、**尚未代码签名（安装时会提示"仍要运行"）**、以及**内容索引 / 剪贴板历史 / 对话框搜索等默认关闭，需自行开启**。

- 状态：草稿
- 最近核验：2026-11-24（阅读 `main` 分支 `README.md`、根 `LICENSE`（MIT 全文 1,065 字节）、文件清单（3701 项）与元数据、Release 列表；**未 clone、未安装、未运行、未建立索引**）
- 适用范围：**Windows 10 / 11 x64**（直接读 **NTFS 主文件表**建索引）；含插件系统与 **MCP / 命令行（`ws`）**；**本篇只记元数据与结构**

## 核心结论

**项目自述（事实）**：描述为"**Win顺：免费开源的 Windows 快速搜索启动器。双击 Ctrl，拼音秒搜文件、全文搜索 Word/Excel/PDF、剪贴板历史（代替 Win+V）、对话框搜索、任务栏搜索、插件、AI 助手 MCP。Free Windows search launcher: pinyin file search, full-text search, clipboard history, MCP server. Everything/Listary alternative.**"

**四个最该记住的点：**

1. **搜索是核心**：**直接读 NTFS 主文件表建索引**（README 称三百多万文件几秒建好、搜一次几毫秒，新建 / 改名 / 删除马上可搜，**不用装 Everything**）；支持**拼音全拼 / 首字母 / 同音字**；可搜本机磁盘、U盘、**NAS 与共享文件夹、WSL**。
2. **全文搜索与筛选**：搜 **Word / Excel / PPT / PDF / WPS / 文本 / 代码**里的字并显示命中行（支持正则）；`Ctrl+E` 展开**搜索面板**按类型 / 时间 / 大小 / 位置筛选、存快捷筛选、按列排序、大图浏览；`Alt+P` 预览。
3. **一堆日常工具的"13 合 1"**：剪贴板历史（代替 `Win+V`，含图片 / 文件）、**"打开 / 另存为"对话框旁搜索框**、资源管理器增强（双击空白、列表内直接打字搜索）、**任务栏搜索框**（Win11）、收藏夹（可自定义命令 / 进右键菜单）、**约 1200 个系统设置页**查找、应用图标网格与窗口切换。
4. **插件 + AI 助手**：插件系统（**零代码 `plugin.json` 或任意语言脚本**，附 Python / PowerShell / C++ SDK），一部分随包、其余在**插件库**安装（截图录屏、图片文字搜索 / OCR、翻译、网页搜索、浏览器书签、局域网传输、剪贴板跨机同步、鼠标手势、缩写展开等）；对外提供 **MCP** 让 **Claude / Cursor 等 AI 助手检索文件（默认只读）**，并提供 `ws` 命令行与三个 Skill（`npx skills add LingCore/WinShun`）。

**我的判断（未经实测）**：这是"**Windows 本地文件搜索 / 启动器**"赛道上功能密度很高的一个（把搜索、全文、剪贴板、对话框搜索、任务栏搜索、插件、MCP 都收进一个常驻应用），且**强调本地索引、不上传、MIT 开源**。三点提醒：**它尚未代码签名**（README 自述安装时 Windows 会提示"已保护你的电脑"，需点"更多信息 → 仍要运行"）；**内容索引、剪贴板历史、对话框搜索、任务栏搜索、MCP 等不少能力默认关闭**，需要你在设置里按需开启（涉及隐私，README 称索引与历史只存本机）；它是**较年轻的项目**（2026-10 创建、1182★、7 贡献者、40 开放 Issue）。所有功能与描述**均照录 README，我未 clone、未安装、未运行、未建索引实测**。**本篇只记元数据与结构。**

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [LingCore/WinShun](https://github.com/LingCore/WinShun) |
| 描述 | `Win顺：免费开源的 Windows 快速搜索启动器。双击 Ctrl，拼音秒搜文件、全文搜索 Word/Excel/PDF、剪贴板历史（代替 Win+V）、对话框搜索、任务栏搜索、插件、AI 助手 MCP。Free Windows search launcher: pinyin file search, full-text search, clipboard history, MCP server. Everything/Listary alternative.` |
| 许可证 | **MIT**（根 `LICENSE`，MIT 全文 1,065 字节）；README 徽章亦标 MIT |
| 主语言 | **C++ 84.4%**（shields.io `languages/top`，2026-11-24） |
| 技术栈 | **原生 C++ Windows 应用**（读 NTFS 主文件表建索引）；**插件系统**（`plugin.json` / 任意语言脚本，含 Python / PowerShell / C++ SDK）；**MCP 服务器** + `ws` 命令行；配套 Agent Skill |
| 关注度 | **1182 Star / 81 Fork / 2 关注**（ungh.cc，2026-11-24）；shields 报 1.2k Star / 81 Fork |
| 开放 Issue / 贡献者 | **40 开放 Issue**、**7 贡献者**（shields.io，2026-11-24） |
| 维护状态 | **2026-10-08 创建**；`pushedAt` 2026-11-21、`updatedAt` 2026-11-23（ungh） |
| 默认分支 | `main` |
| 发行版 | **≥30 Release**（ungh 上限，属下界）；最新 **`v0.44.0`**（2026-11-21）；`shields v/release` 亦报 `v0.44.0` |
| 体积 | **3701 文件**（ungh 文件清单，属下界）；顶层含 `README.md` / `LICENSE` / `docs/`（使用说明 / 截图 / 插件文档）/ `src/`（含插件源码） |

## 使用前需要注意

- **⚠️ 尚未代码签名**：README 自述"还没有代码签名证书"，安装时 Windows SmartScreen 会提示"已保护你的电脑"，需**更多信息 → 仍要运行**；**请自行确认安装包来源与完整性**。
- **⚠️ 授权是 MIT**：代码可自由使用 / 修改 / 分发；注意 README 提到的第三方（如 LocalSend 插件）各有其许可。
- **⚠️ 不少能力默认关闭、涉及隐私**：**内容（全文）索引、剪贴板历史、对话框搜索、资源管理器增强、任务栏搜索、MCP** 等默认关闭，需你在设置 / 引导里开启；README 称**索引与历史只存本机、不上传**，但仍建议按需开启并留意本机数据。
- **⚠️ AI 助手可检索文件**：内置 **MCP** 让 Claude / Cursor 等助手搜索你的文件（README 称**默认只读**）；插件安装时会**弹窗询问权限**，启用前请确认。
- **⚠️ 项目较年轻、Issue 多**：**1182★ / 7 贡献者 / 40 开放 Issue**，2026-10 创建；功能多（13 合 1 + 插件库），迭代快。
- **⚠️ 只记元数据与结构**：**未 clone、未安装、未运行、未建索引**，不含任何安装 / 配置步骤。

## 什么时候会再看

- 想在 **Windows 上找 Everything / Listary 的开源替代**、并希望**搜索 + 全文 + 剪贴板 + 启动器**合一时
- 想参考"**读 NTFS 主文件表建本地索引 + 插件系统 + 对外 MCP**"这种把**桌面能力开放给 AI 助手**的架构时
- 想对照其他"**桌面搜索 / 启动器**"或"**AI 助手接入本机**"项目时（见"相关笔记"）

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [Lertaro](Lertaro-Windows本地文件搜索与效率启动器.md)：同为"**Windows 本地文件搜索 / 效率启动器**"，可对照两者在**索引方式、全文搜索与插件化**上的取舍。
- [codex-mobile-bridge](codex-mobile-bridge-在手机上续接电脑的编码会话.md)：同处"**提升桌面工作效率 + 接入 AI 助手**"的取向——本篇**给 AI 提供本机文件检索（MCP）**，那篇**让 AI 编码会话延伸到手机**。
- [Onin](Onin-命令优先的可扩展启动器.md)：同为"**可扩展的启动器**"，可对照"**键盘 / 命令优先**"与"**搜索优先 + 插件 + MCP**"两种启动器思路。

## 参考来源

- GitHub 仓库：<https://github.com/LingCore/WinShun>
- 插件库：<https://github.com/LingCore/WinShun-plugins>
- Release 列表：<https://github.com/LingCore/WinShun/releases>
- 元数据来源：ungh.cc（`repos` / `releases` / `files`）与 shields.io 徽章，均于 2026-11-24 核验
