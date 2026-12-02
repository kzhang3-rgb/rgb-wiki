# FluentRead：开源浏览器双语翻译扩展

> 记录它"在原文旁并排给出译文"的定位与它叠加上去的第二层——**划词翻译、AI 阅读卡、学习中心、图片/文档翻译、YouTube 与 X 的双语字幕**；并必须先看清两条边界：**译文由你配置的引擎产出（内置免费服务 + DeepL + AI + 本地 Ollama）**，以及**只要走联网翻译，页面文本就会发往你所选的那家服务**（隐私面）。

- 状态：草稿
- 最近核验：2026-11-24（阅读 `main` 分支 README 全文、根目录 `LICENSE`（GPL-3.0 全文）、完整文件清单与 ungh.cc / shields.io 元数据、Release 列表；**未安装扩展、未连接任何翻译服务、未审计源码、未打开隐私政策全文**）
- 适用范围：**浏览器扩展**（Chrome / Edge / Firefox，另有 userscript 版），主打**双语网页翻译**与配套的 AI 阅读、文档翻译与视频字幕；后端能力取决于**你自行配置的翻译引擎**

## 核心结论

**项目自述（事实）**：FluentRead 官方一句话是"**An open-source browser extension for bilingual translation**（一款开源的浏览器双语翻译插件）"，口号 "**Closer languages. A bigger world.**"。核心行为是**在原始网页旁边并排显示译文**，并在此基础上提供**划词翻译、AI 阅读辅助、图片与文档翻译、双语视频字幕**；其"**阅读卡**"给出上下文解释与追问。README 称"**我们从 2024 年 1 月开始开发 FluentRead，此后一直开源且免费使用**"。

**三条最值得记的点：**

1. **引擎由你选，因此"数据发给谁"也由你定。** 功能表里"服务与设置"一栏写明：**内置免费翻译服务、DeepL、AI providers，以及本地 Ollama 模型**，并支持术语表、翻译风格、快捷键与菜单布局。也就是说**译文质量、费用与数据流向随你所选的引擎而变**。
2. **隐私默认在本地，但联网翻译必然外发文本。** README"License and privacy"段：**设置与学习记录默认留本地**；**云端翻译使用你所选的 provider**；可选的**云配置备份支持 Google Drive 与 WebDAV**——README 称其"**包含服务凭据，但排除词书、对话与用量统计**"。**是否外发、发给谁，取决于你是否开启联网翻译与所选的 provider。**
3. **一个扩展，外加一条 userscript 路线。** 安装方式为 **Chrome 应用商店、Edge 加载项、Firefox 加载项，以及 Userscript（Greasyfork）**；README 提示"**商店更新可能到达时间不一**"，且 **userscript 只提供核心网页翻译功能**。技术上是 **TypeScript + WXT 扩展框架**，`main` 分支 **7,637 个文件**（含庞大的 `docs/`、`tests/` 与 `userscript/` 语言包）。

**我的判断（未经实测）**：FluentRead 是"**沉浸式双语阅读类扩展**"这条赛道里**体量大、功能叠得很满**的一个：不止翻译，还把**学习（保存词句+上下文）、AI 阅读卡、OCR 图片翻译、PDF/ePub/DOCX 文档翻译与视频字幕**都做进来，因此**它同时是翻译工具与学习工具**。项目**由个人主导、社区活跃**（贡献者 40、开放 Issue 48），README 也坦白"**目前主要靠自掏腰包，每月数百美元维护**"。风险集中在**隐私面**（页面文本会外发到你选的引擎）与**引擎自配**（AI 阅读卡等需要你填 AI 服务）。所有功能与数字**均照录 README / 元数据，我未安装、未运行、未审计源码**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [FluentRead/FluentRead](https://github.com/FluentRead/FluentRead) |
| 描述 | "An open-source browser extension for bilingual translation. 一款开源的浏览器双语翻译插件。" |
| 归属 | 组织 `FluentRead`（作者署名 **thinkstu** / `Bistutu` 等，联系 `a1914493943@gmail.com`）；站点 `read.thinkstu.com`；社区 **LINUX DO** |
| 许可证 | **GPL-3.0**（shields 徽章 `GPL-3.0`；`LICENSE` 为 **GNU GPL v3 全文**，约 35 KB；README "License and privacy" 段写明 released under GPL-3.0，第三方组件许可见 `public/third-party-notices/`）。属 **copyleft**，见"使用前需要注意"⑤ |
| 主语言 | **TypeScript 75.9%**（shields.io `languages/top`，2026-11-24） |
| 技术栈 | **TypeScript + WXT（浏览器扩展框架，`wxt.config.ts`）** · Vue / Element Plus（`vueElementPlusBridge.v1.js`）· Vite · pnpm（`pnpm-workspace.yaml`）· **userscript 构建**（`userscript/`，供 Tampermonkey 等）· Vitest 测试（多个 `vitest.*.config.ts`）· 站点适配（`integrations/`、`docs/contributing/site-adaptation.md`）· 本地 AI 可接 **Ollama** |
| 关注度 | **11,071 Star / 641 Fork / 24 Watcher**（ungh.cc，2026-11-24；shields 同日显示 stars "11k"、forks "649"，因口径/时点略有差异）；开放 Issue **48**、贡献者 **40**（shields.io，2026-11-24） |
| 维护状态 | **2023-12-22 创建**；ungh 报 `pushedAt` 2026-11-19、`updatedAt` 2026-11-21，`last-commit` 徽章 "today"（**活跃**）；README 称 **2024 年 1 月**开始开发，**首发赞助为 bilibili Index-Translate** |
| 默认分支 | `main` |
| 发行版 | **7 个 Release**（ungh.cc，2026-11-24；**未达 ungh 的 30 条上限，故视为完整**）：最新 **`v0.0.41`（2026-11-08 建）**，此前 `v0.0.40`（2026-11-03）、`v0.0.37`、`v0.0.35`、`v0.0.34`、`v0.0.33`……**ungh 未返回资产文件名**（各版本显示若干资产但名称为空），**实际安装主渠道为各浏览器商店与 userscript**，资产命名未核实 |
| 体积 / 目录 | `main` 分支 **7,637 个文件**；顶层 `docs`（3,163）、`src`（1,423）、`tests`（1,346）、`userscript`（938）、`scripts`（394）、`public`（237）、`assets`（51）、`integrations`（33）、`entrypoints`（29）、`misc`（6）；根目录含 `README.md`、`PRIVACY.md`、`LICENSE`、`wxt.config.ts`、`AGENTS.md`、`.nvmrc` |
| 官网 / 文档 | 官网 <https://read.thinkstu.com/>（含 `/guide/`、`/guide/getting-started`、**隐私政策 `/guide/privacy`**、`/docs/`）；仓库内 `PRIVACY.md`、`docs/` |

## 它怎么用（README 自述）

**安装**（任选其一）：从 **[Chrome 应用商店](https://chromewebstore.google.com/detail/djnlaiohfaaifbibleebjggkghlmcpcj)** / **[Edge 加载项](https://microsoftedge.microsoft.com/addons/detail/kakgmllfpjldjhcnkghpplmlbnmcoflp)** / **[Firefox 加载项](https://addons.mozilla.org/en-US/firefox/addon/流畅阅读/)**，或 **[Userscript（Greasyfork）](https://greasyfork.org/en/scripts/482986)**；装好后**刷新页面**，打开 FluentRead 选目标语言（源语言默认自动检测，也可手动选），点"翻译页面"；划词翻译等工具在设置里开启。README 提示**商店更新到达时间不一**，且 **userscript 仅含核心网页翻译功能**。

**功能表（README 摘录）：**

- **网页翻译**：双语整页翻译、悬停与划词翻译、原文还原、自动翻译规则；
- **AI 阅读卡**：释义、句法分析、用法讲解与练习，带段落上下文与追问（README 注明 **AI 解释需配置 AI 服务**）；
- **学习中心**：把词、短语、句子连同原始上下文保存，供复习；
- **图片与区域翻译**：识别网页图片或所选屏幕区域中的文字并给出可复制译文；
- **文档翻译**：双语阅读 **PDF、ePub、DOCX** 等格式，可编辑译文并导出；
- **视频字幕**：**YouTube 与 X** 上的双语字幕（可只显原文/只显译文），**部分 X 视频**还能用**本地 AI 转写**；
- **服务与设置**：**免费翻译服务、DeepL、AI providers、本地 Ollama**，含术语表、翻译风格、快捷键与菜单布局。

**本地开发**：用 `.nvmrc` 指定的 Node 版本、经 Corepack 跑 pnpm；`corepack pnpm dev` 起开发，`corepack pnpm zip` 打包 Chrome 扩展。

## 使用前需要注意

**① 隐私面：联网翻译会把页面文本发往你选的服务。** README 明说"**云端翻译使用你所选的 provider**"；"**免费翻译服务**"的**具体上游与数据流向 README 未展开**（需看隐私政策 `/guide/privacy` 与 `PRIVACY.md`）。**在含敏感信息的页面上开启整页翻译前，请先想清楚：文本会经过谁、是否留存。**

**② 引擎需自配，能力随配置而变。** **AI 阅读卡、AI 转写等需要你配置 AI 服务（API Key）**；免费服务与第三方（DeepL 等）的**质量、可用性与定价由各家决定**——README 明确"**第三方定价与可用性取决于供应商**"。**内置"免费服务"不保证长期稳定或准确。**

**③ 云配置备份会带走"服务凭据"。** 可选的 **Google Drive / WebDAV 备份**，README 称**包含服务凭据**（虽排除词书、对话与用量统计）。**开启前请权衡：把翻译/AI 的凭据上传到第三方云是否可接受**（加密与删除说明见隐私政策）。

**④ 商店更新不同步、userscript 是精简版。** 各商店的版本到达时间不一；**userscript 只提供核心网页翻译**，AI 阅读卡、文档翻译等**在 userscript 下不可用**。

**⑤ 许可证是 GPL-3.0。** `LICENSE` 为 **GNU GPL v3 全文**，属 **copyleft**：修改再分发须按 GPL 开源；**若你要把它并入闭源产品，需自行确认合规**。第三方组件许可见 `public/third-party-notices/`。

**⑥ 未安装、未运行、未审计。** 以上功能、平台与隐私描述全部来自 README、文件清单与元数据；我**没有安装扩展、没有连接任何翻译/AI 服务、没有审计源码、没有通读隐私政策全文**，不保证在特定环境可用或行为一致。

## 什么时候会再看

- 想找**开源、可自配引擎（免费服务 / DeepL / AI / 本地 Ollama）的浏览器双语翻译扩展**时，先来查它的引擎矩阵与安装方式。
- 想对照"**翻译工具把内容发给谁**"这条隐私面时（免费服务 vs 商业 API vs 本地模型）。
- 想给**学习场景**（划词 + 保存词句 + 上下文复习 + 视频字幕）找一体化工具时。
- 想研究"**同一份翻译能力如何同时以浏览器扩展与 userscript 分发**"（以及两者功能的取舍）时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同为"浏览器扩展 + 双语/字幕"**：[1zimu：一字幕浏览器扩展](1zimu-一字幕浏览器扩展.md)——同样以**浏览器扩展**形态做双语文案/字幕；本篇同一形态但覆盖**整页翻译 + 阅读 + 文档 + 视频字幕**。可对照两者在**沉浸式双语**上的做法与边界。
- **同为"英语学习场景"**：[everyone-can-use-english：人人都能用英语](everyone-can-use-english-人人都能用英语.md)——那是**英语学习方法与素材**；本篇把**学习中心（保存词句+上下文）**内置进翻译扩展。可对照"**学材**"与"**工具内建学习闭环**"。
- **同为"翻译"取向**：[translate-book：用并行子代理翻译整本书](translate-book-用并行子代理翻译整本书.md)——那是**离线批量翻译整本书**；本篇是**实时双语阅读网页/文档/视频**。可对照"**批量离线**"与"**实时在线**"。
- **同为"词汇/背词"主题**：[word-atlas：带插画与发音的雅思背词应用与开放词库](word-atlas-带插画与发音的雅思背词应用与开放词库.md)——那是**专门背词应用**；本篇的"学习中心"是**翻译过程中的副产物**。可对照"**专门学习**"与"**顺手积累**"。
- **同为"触碰浏览器内数据"、隐私面可合看**：[ego lite：给 AI Agent 用的、与用户并行的浏览器](ego-lite-给AI-Agent用的共享浏览器.md)——那是**浏览器本体与 Agent 共享登录数据**；本篇是**扩展把页面文本外发给翻译服务**。两者的"**数据流出本机**"风险点可并读。
- **同为"翻译"能力，但一个在浏览器内、一个在系统全局**：[kitty-tools：原生 macOS 与 Windows 的菜单栏效率工具箱](kitty-tools-原生macOS与Windows的菜单栏效率工具箱.md)——它内建**划词 / 截图 / 大模型流式翻译**（桌面全局），本篇则是**浏览器扩展的整页双语翻译**。可对照"**浏览器内**"与"**系统全局**"两种翻译入口，以及共同的风险面：**文本都会发往你所选的第三方翻译服务**。
- **同为"开源浏览器扩展"，一个做翻译、一个做拦截**：[chrome-adblock](chrome-adblock-从Brave默认列表编译的Chrome拦截扩展.md)——那篇是**无构建步骤、仓库即扩展**的 MV3 广告 / 威胁拦截器（**自有代码未声明许可**，规则从 Brave 默认列表编译）；本篇是有 WXT 工程与多浏览器分发的 GPL-3.0 翻译扩展。可对照"工程化扩展"与"小体积可读扩展"，以及数据流向（页面文本外发 vs 规则名单外拉）。

## 参考来源

- 仓库主页与 README 全文（核验日期 2026-11-24）：https://github.com/FluentRead/FluentRead
- 许可证：https://raw.githubusercontent.com/FluentRead/FluentRead/main/LICENSE（GNU GPL v3 全文，约 35 KB）；README "License and privacy" 段（GPL-3.0、第三方组件通知）
- 元数据（Star / Fork / Watcher / 创建与推送时间 / 默认分支 / Release 列表 / 文件清单）：ungh.cc `repos`、`releases`、`files` 接口，2026-11-24
- 徽章值（license / stars / forks / issues / contributors / languages·top / last-commit / created-at）：shields.io，2026-11-24
- 官网与文档（README 指向）：https://read.thinkstu.com/ 与 `/guide/`、`/guide/privacy`；仓库内 `PRIVACY.md`、`docs/`
