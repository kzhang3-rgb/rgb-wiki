# antigravity2-cn：给 Antigravity 2.0 做零依赖中文汉化的注入包

> 记录这个"**把 Google 的 Antigravity 2.0（Electron 客户端）整体汉化成简繁中文**"的零依赖纯 Node.js 注入包；也记下四个使用前要点：**它会解包并重写官方 `app.asar`（可一键还原）**、**MIT 授权仅覆盖汉化包自身**、**Windows 官方更新会静默覆盖汉化**、以及**它未上架、只能从仓库脚本安装**。

- 状态：草稿
- 最近核验：2026-11-27（阅读 `main` 分支 `README.md`（全文，18,899 B）与文件清单（49 项）、根 `LICENSE`（MIT，1,063 B）、`package.json`、ungh.cc / shields.io 元数据；**未 clone、未安装 Antigravity、未运行任何安装 / 卸载脚本、未汉化任何客户端、未比对任何界面**）
- 适用范围：Windows / macOS / Linux 上**已安装 Antigravity 2.0+（自述适配 v2.35.1+）** 的用户；想参考"**零依赖原生 ASAR 重包 + 内容隔离 + 可逆注入**"这类做法的工具作者

## 核心结论

**项目自述（事实）**：自述为"**Antigravity 2.0 智能编程中文语言包 & 汉化引擎**"，一句话——**一个零依赖的纯 Node.js 注入器，把 Antigravity 2.0 的 Electron 客户端界面整体换成简繁中文，且可一键无损还原**。

**最该记住的几点：**

1. **零依赖 + 三端一键脚本**：纯 Node.js **原生解析并校验重包 `app.asar`**（无需 Python），Windows / macOS / Linux 各内置一键脚本（安装 + 卸载）；Windows 与 macOS 另有繁体版，Linux 可加 `--tw`。
2. **覆盖范围很广**：主界面、悬浮提示（Tooltip）、**Sidecar 伴生面板（含 Swarm 与 `plugin://` 子框架）**、顶部菜单、托盘与原生右键菜单、**主进程原生弹窗**（退出确认、WSL/SSH 提示、设备与 Passkey 选择等）、更新弹窗、加载动画、设置面板与登录引导页。
3. **严格内容隔离**：用 `WeakMap` / `WeakSet` + **Shadow DOM 穿透** + 微任务合批的 `MutationObserver`，在汉化 UI 的同时**隔离代码编辑器、终端输出与对话正文**——不误伤代码（自述）。
4. **安全可逆**：首次运行自动备份原始 `app.asar.bak`；候选包**逐文件通过 `node --check` 与完整性校验后才原子替换**，随时可一键还原官方英文。
5. **词典可改、可让 AI 补**：简繁各 6 个 JSON 词典模块（`common` / `menu_nav` / `page_main` / `page_agents` / `page_settings` / `page_mcp_knowledge`），既可直接改 JSON，也可把漏译截图丢给 Antigravity 里的 AI 让它改（README 给了整套提示词）。
6. **进阶：可联动免 TUN 代理**：可选联动第三方 `yuaotian/antigravity-proxy`——在根目录建 `proxy_config/`，安装汉化时**顺手把代理文件一起注入**；不建该目录即 100% 纯汉化。

**我的判断（未经实测）**：这是"**汉化包 / 注入器**"这一品类里做得相当工程化的一份——**零依赖、有备份与原子替换、有回归测试（jsdom）与 CI**，比"覆盖式改文件"的同类脚本稳。但要留意三点：**① 它改的是官方闭源客户端的安装包**（汉化包自身 MIT，但被注入的 Antigravity 是 Google 的闭源产品，注入 / 重分发需自行确认授权边界）；**② Windows 上官方更新会在退出时静默覆盖回英文**，需用自检启动器维持；**③ 强绑定 Antigravity 版本（自述 v2.35.1+）**，上游改版可能失效。所有功能与描述**均照录 README，我未安装、未运行、未汉化任何客户端**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [qqxpee/antigravity2-cn](https://github.com/qqxpee/antigravity2-cn) |
| 描述 | 🚀 Antigravity 2.0 Chinese Localization Suite & Injector.（专为 2.0 新版 Electron 架构量身定制的零依赖中文汉化包） |
| 许可证 | **MIT**（根 `LICENSE`，1,063 B，`Copyright (c) 2026 qqxpee`） |
| 主语言 | **JavaScript 96.6%**（shields.io `languages/top`，2026-11-27） |
| 技术栈 | **纯 Node.js（零运行时依赖）**；前端为 ES + `MutationObserver` / Shadow DOM 穿透；测试用 Node 原生 test runner + `jsdom`；CI 为 GitHub Actions（Windows + Linux） |
| 关注度 | **2,398 Star / 120 Fork / 3 关注**（ungh.cc，2026-11-27）/ **2.8k Star / 130 Fork**（shields，两源略有差异） |
| 开放 Issue / 贡献者 | **0 开放 Issue**、**12 贡献者**（shields.io，2026-11-27） |
| 维护状态 | **2026-05-29 创建**；`pushedAt` 2026-11-25（ungh）、`last-commit` 徽章 "today" |
| 默认分支 | `main` |
| 发行版 | **未核实**（ungh `/releases` 请求失败；README 未提 Release） |
| 体积 | **49 文件**（ungh 文件清单）。顶层含 `README.md` / `README_TW.md` / `LICENSE` / `package.json` / `localization_engine.js` / `dicts/` `dicts_tw/` / `src/` / `scripts/` / `tests/` / `showimg/` 及三端 `.bat` `.command` `.sh` 脚本 |

## 功能与形态

- **安装形态**：按系统双击 / 运行对应脚本（Windows `双击安装中文汉化.bat`、macOS `双击安装中文汉化.command`、Linux `./install_linux.sh`）；卸载同理（`双击卸载还原官方英文.bat` 等）。
- **品牌名三选一**：安装时可选左上角品牌显示——`english`（默认，保留 `Antigravity`）/ `hidden`（隐藏）/ `translated`（显示"反重力智能编程"），也可命令行传 `--brand-title`。
- **防更新覆盖（Windows）**：`启动Antigravity(自动检查汉化).bat` 作启动器，底层 `node scripts/ensure_localized.js --fix --launch`，启动前检查 `app.asar` 是否有汉化标记，被官方覆盖且客户端未运行时自动重新注入再拉起。
- **注入点（源码结构）**：`src/preload_runtime.js`（DOM 动态隔离 + 表驱动正则）、`src/main_patches.js`（主进程补丁：`preload.js` / `utils.js` / `menu.js` / `tray.js` / `loadingOverlay.js` / `updater.js` 及原生弹窗模块）、`src/asar_patcher.js`（零依赖纯 Node.js ASAR 读写与校验）。
- **开发工具链**：`scripts/dev_tool.js`（`scan-ui` 扫界面差异、`dump-mcp` 扫官方 MCP 目录变更、`port` / `search` / `slice` 等诊断）、`scripts/compare_dicts.js`（简繁对齐 + 禁词校验）、`scripts/ensure_localized.js`（自检启动）。
- **平台机制差异（README 自述）**：**Windows** 内置 `electron-updater`（NSIS，`autoDownload` / `autoInstallOnAppQuit`）会在退出时静默覆盖 `resources/app.asar` → 变回英文；**macOS** 汉化后经本地 ad-hoc 重签名（`codesign --sign -`），自动更新校验失败会拦截覆盖 → 停留旧版（需手动下载 DMG 覆盖安装再重新汉化）。

## 使用前需要注意

- **⚠️ 它改的是官方闭源客户端的安装包**：安装即解包并重写 Antigravity 的 `resources/app.asar`（改前有 `app.asar.bak` 备份、可一键还原），但**这既动了官方应用完整性，也可能触碰其服务条款**；汉化包自身 MIT **不代表**被注入的 Antigravity 允许被改 / 被再分发，请自行确认授权边界。
- **⚠️ Windows 官方更新会静默覆盖汉化**：Antigravity 退出时可能后台升级并覆盖回英文；README 建议把自检启动器放到桌面当快捷方式。（macOS 则是"更新被拦截、停留旧版"的相反表现。）
- **⚠️ macOS 需要额外系统授权**：从 macOS 13 起改 `/Applications` 受 TCC"App 管理"限制，**仅 `sudo` 无法绕过**——须给执行脚本的终端 App 开"App 管理"（必要时再加"完全磁盘访问"）权限并完全退出终端重开；若被拦"已损坏"，需在"隐私与安全性"里点"仍要打开"。
- **⚠️ 进阶代理注入来自第三方且零侵入性有限**：`proxy_config/` 方案会把该目录下**所有文件**复制进安装目录，且所注入的 `.dll` 劫持模块来自第三方 `yuaotian/antigravity-proxy`（本项目仅致谢、不随仓分发）；README 亦警告勿在该目录放无关文件或压缩包。
- **⚠️ 强绑定 Antigravity 版本**：自述适配 **v2.35.1+**；README 的界面截图录制于 **v2.0.10（2026-05）** 早期版本、仅作风格参考，最新版 UI 已多次变化；上游客户端改版可能使汉化失效或漏译。
- **⚠️ 未实测**：本笔记仅据 README / 文件清单 / 元数据整理，**未安装 Antigravity、未运行任何脚本、未汉化任何客户端、未比对任何界面**；内容隔离、原子替换、自检启动等**均为 README 自述，未独立验证**。

## 什么时候会再看

- 想把 **Antigravity 2.0 客户端整体汉化**、且希望**可一键还原**时
- 想参考"**零依赖原生 ASAR 解析 / 重包 + 内容隔离（不误伤代码）+ 原子替换 + 备份回滚**"这类给 Electron 闭源应用做本地化的工程做法时
- 想对照"**给现成 AI 编码客户端做界面层定制**"的两条路（换皮 vs 汉化）时（见"相关笔记"）

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同为"对闭源应用做可逆的解包 / 重打包改造"，平台相对**：[Apktool：Android APK 反编译与打包工具](Apktool-AndroidAPK反编译与打包工具.md)——那是 **Android** 侧把 APK 反编译 / 重打包（smali + 资源）；本篇是 **桌面 Electron** 侧把 `app.asar` 解包 / 重包并注入汉化运行时。两者都"先备份、改完能还原"，可对照移动端与桌面端在"打包—签名—改动"上的差异。
- **同为"给现成 AI 编码客户端做界面层定制"**：[dsh-client-ui-skin-claude：给 DSH Web 界面换上 Claude 风格皮肤](dsh-client-ui-skin-claude-给DSH-Web界面换上Claude风格皮肤.md)——那是给 DeepSeek Harness **换"外观"（重映射设计 token 的皮肤）**、不改宿主源码；本篇是给 Antigravity **换"语言"（解包重写 `app.asar` 的汉化）**、直接改安装包。可对照"**插件式换皮**"与"**注入式汉化**"两类客户端定制的侵入性差异。

- **同为"给 Antigravity 2.0 客户端做定制"，路径不同**：[agy-powertools：给 Antigravity 2.0 做界面增强与汉化的插件](agy-powertools-给Antigravity-2.0做界面增强与汉化的插件.md)——那是**挂载式插件**（只读本地 SQLite / JSONL 会话记录、自述不改客户端安装文件）；本篇是**注入式汉化**（解包重写 `app.asar`、可一键还原）。可对照"**挂载增强**"与"**改包汉化**"两类定制对宿主安装包的侵入性差异。
- **同为"给现成 AI 编码客户端做界面层定制"但侵入性不同**：[WorkDaddy：给 WorkBuddy / CodeBuddy 桌面端做增强与多账号管理的本地注入助手](WorkDaddy-WorkBuddy与CodeBuddy桌面端增强助手.md)——那是**不动官方二进制与签名、运行时 CDP 注入面板**（还接管登录态与多账号，面向 WorkBuddy / CodeBuddy）；本篇是**解包重写官方 `app.asar` 的注入式汉化**（改安装包、可一键还原）。可对照"**运行时注入**"与"**改包汉化**"两类定制对宿主安装包的侵入性差异。

## 参考来源

- 仓库主页与 README（核验日期 2026-11-27）：https://github.com/qqxpee/antigravity2-cn/blob/main/README.md
- 繁体说明：`README_TW.md`
- 许可证：`LICENSE`（MIT，Copyright (c) 2026 qqxpee）
- 包描述：`package.json`（`antigravity2-cn`、`private: true`、仅 devDependency `jsdom 30.1.3`）
- 元数据（Star / Fork / 关注 / 贡献者 / 开放 Issue / 创建与推送时间 / 默认分支 / 文件数；`/releases` 请求失败）：ungh.cc 镜像与 shields.io，2026-11-27
- 相关第三方：`yuaotian/antigravity-proxy`（免 TUN 代理）、`yiheng8023/antigravity-chinese`（词典成果，MIT）

以上信息核验于 2026-11-27：Star / 版本可能变化。**未安装 Antigravity、未 clone、未运行任何安装 / 卸载 / 自检脚本、未汉化任何客户端、未比对任何界面或截图原图、未审计源码**；**覆盖范围、内容隔离、原子替换、可逆还原、代理联动与跨平台机制均为 README 自述，本笔记未独立验证**；汉化包自身为 MIT，但**被注入的 Antigravity 客户端为 Google 闭源产品，授权边界需自行确认**；shields 报语言为 javascript 96.6%，Release 数因 ungh 请求失败**未核实**。
