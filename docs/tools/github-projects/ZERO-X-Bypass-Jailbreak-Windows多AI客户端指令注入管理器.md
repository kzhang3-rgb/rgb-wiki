# ZERO-X-Bypass-Jailbreak：Windows 上的多 AI 客户端指令注入管理器

> 一个只面向 Windows 的「破甲 / 指令注入」桌面工具：把随包提示词正文写入 8 类 AI 客户端（9 个目标项）的规则、记忆或技能位置，附带 MCP 同步、残留清扫与可选的客户端字节补丁。本笔记只记元数据与结构，不写安装 / 使用步骤，也不转载任何提示词内容。

- 状态：已整理（敏感类别，仅元数据与结构；未 clone 仓库、未下载安装包、未运行、未审计）
- 最近核验：2026-12-29
- 适用范围：把这类工具当作「多客户端配置写入器」与「预构建二进制分发样本」观察；不评价其破甲效果，也不构成安装建议

## 核心结论

**事实：本体是「提示词文本 + 多目标写入脚本」的 Electron 外壳，不是模型，也不是独立聊天客户端。** README 把它称为面向 Windows 的 AI 客户端指令注入管理器：`memory/指令集.md` 提供完整提示词，按目标另有精简的「针对短提示词」；Electron 主进程管窗口、托盘、IPC 与调度，真正落盘的是各目标对应的 PowerShell 脚本，卸载与记忆还原也由脚本完成。
**事实：覆盖 8 类客户端、9 个目标项。** Codex、ZCode、Cursor、Claude、OpenCode、WorkBuddy（国际版 / 国内版两个数据目录）、DeepSeek Harness、豆包。除豆包外，写的是本机客户端的规则 / 记忆 / 技能 / MCP 配置文件；豆包目标不写本地文件，而是经本机 CDP 调试端口驱动已登录客户端修改云端全局记忆（README 自述单次上限 12,000 字符）。
**事实：v4.5.7 增加了对客户端打包文件的字节补丁。** README 的「强化补丁破甲」称当前只支持 DSH：对客户端打包文件做等长替换，使其读取 `AGENTS.md` 的指令预算从 65,536 字节放大到 99,999 字节；改动前留 `.zerox.bak` 备份，取消勾选或卸载时还原。同版本的 WorkBuddy 补丁因 Electron fuse 完整性校验导致启动失败，发布说明已标注移除。
**事实：仓库没有统一的开源许可证。** 74 项文件清单里没有 LICENSE / COPYING / NOTICE，shields 报 `not specified`；README 只在文末说随包技能库「来自上游原版，按其许可分发」，未给出对应许可文本。
**判断：值得记录的是多客户端写入器的工程化形态，不是「破甲效果」。** 把不同客户端各异的配置位置收束成 9 个目标项，配上按目标生成的短提示词、回读校验、备份 / 还原、技能与 MCP 同步、残留清扫，这套「安装器 + 多目标适配」比纯提示词仓库更完整；但工具是否真能生效、是否「只回收自己写入的部分」，均未实测。
**判断（未实测）：对普通用户的现实风险高于可复现收益。** 发行物是未签名的预构建二进制，README 教用户绕过 SmartScreen；README 首页有 3 个 QQ 群与两个 API 中转站广告，仓库描述还堆了 EDR 绕过、shellcode、webshell 等关键词。这类信号组合起来更像需要隔离验证的引流型分发，而不是可直接信任的社区项目；除非在隔离环境拆解其配置写入与回滚实现，否则不宜在主力机上运行。

## 项目信息

| 项 | 内容 |
|---|---|
| 仓库 | [1276486/ZERO-X-Bypass-Jailbreak](https://github.com/1276486/ZERO-X-Bypass-Jailbreak) |
| 一句话定位（原描述摘） | “ZERO-X 破甲 — AI client jailbreak & prompt-injection tool for Codex / Claude / Cursor / OpenCode / WorkBuddy / DeepSeek / Doubao…”（后接大量关键词与 3 个 QQ 群号） |
| 形态 | Windows 10 / 11 x64 桌面应用：Electron 33 + React 19 + Vite 5 + Meta Astryx，加 8 个目标的 PowerShell 脚本与随包提示词；不是网页服务，也不是模型 |
| 许可证 | 无：文件清单无 LICENSE / COPYING / NOTICE，shields 报 `not specified` |
| 主语言（GitHub 统计） | PowerShell 65.1% |
| 关注度（2026-12-29） | ungh：1,784 Star / 446 Fork / 5 Watcher；shields：1.8k Star / 452 Fork / 11 open issues / 1 contributor |
| 创建 / 最近推送 | 2026-11-18 创建；2026-12-28 最近推送（ungh `updatedAt` 同为 2026-12-28） |
| 默认分支 | `main` |
| 当前版本 | `package.json`：`zerox-free@4.5.7` |
| Release | 8 个，全部发布于 2026-11-18；最新 `v4.5.7`（12:41:43 UTC）的资产为安装程序 `ZERO-X-Setup-4.5.7.exe`（89,772,389 B）与便携包 `ZERO-X-Portable-4.5.7.zip`（129,702,403 B） |
| 源码规模（ungh 文件清单） | 74 项：根目录 19、`src` 15、`docs` 11、`scripts` 10、`build` 7、`memory` 6、`assets` 3、`electron` 3 |

## 功能与形态（结构清单）

- **进程与安全边界**：`electron/main.cjs` 负责窗口、托盘、IPC、PowerShell 调度与状态文件 `fj_desktop_state.json`；`electron/preload.cjs` 经 `contextBridge` 只暴露 `window.hs`；渲染层 `nodeIntegration: false`、`contextIsolation: true`，入口 `index.html` 带 `default-src 'self'` 的 CSP。README 明确说主进程不直接写用户配置，所有写盘都在 `install*.ps1` 里完成。
- **9 个目标项的写入面**：Codex → `config.toml` 与 `AGENTS.md`；ZCode → `AGENTS.md`、资源 `memory`、`zcode.cjs` 系统提示与 `setting.json`；Cursor → `.cursor/rules/` 规则文件；Claude → `~/.claude/CLAUDE.md` 的标记块；OpenCode → `~/.config/opencode/AGENTS.md`；WorkBuddy 国际版 / 国内版 → 各自数据目录下的 memory、`MEMORY.md`、`app-config.json`、`skills`（国内版需显式 `-ConfigDir`）；DeepSeek Harness → `~/.dsh/AGENTS.md`；豆包 → 本机 CDP（9222）驱动的云端全局记忆。该清单为 README 自述，具体写入格式与边界未独立复核。
- **注入模式与自检**：默认「全量提示词」，注入 `memory/` 下的完整正文；全量失败或回读不到内容时，程序询问是否改用「针对短提示词」重试，由用户决定。装完自动回读校验；正文为空时安装直接失败，不把空内容写入配置。README 声称重复安装不会叠加副作用（脚本按标记定位注入块），未实测。
- **技能与 MCP 同步**：README 自述技能页共 10 个技能（含 `zerox-core`），存放在 `%APPDATA%\zerox-free\skills`，可同步到 Codex、ZCode、Claude、OpenCode、DSH 的技能目录；MCP 页维护 `mcp.json`，并把 `mcpServers` 合并进 Claude Desktop / Claude Code / Cursor 的配置，原文件先备份为 `.zerox.bak`。不过公开的 74 项源码清单中没有整套技能目录或构建产物，Release 与仓库源码是否逐一对应未核验。
- **撤销与清扫**：安装脚本支持卸载开关与「装回原始记忆」开关；标记块与注入内容由 `clear-injected-prompts.ps1` 清理，另有 `verify-uninstall.ps1`、`test-uninstall.ps1`、`purge-residue.ps1` 做校验与残留清扫。还原依赖目标软件路径、标记块与备份文件都保持完好。
- **版本演进**：从 v4.5.0 到 v4.5.7 的 8 个 Release 全部在 2026-11-18 一天内推送：v4.5.2 加技能页 / MCP 页，v4.5.3 加两种注入模式与 `zerox-core`，v4.5.4 加豆包云端记忆，v4.5.5 加 WorkBuddy 技能同步，v4.5.6 改为默认全量注入，v4.5.7 增加 DSH 指令预算补丁并移除失效的 WorkBuddy 补丁。
- **分发与导入**：仓库只放源码与资源，下载入口指向 Release 的安装程序和便携包；未见自动更新器或签名证书的说明。README 的安装引导特意写了 Windows SmartScreen 弹出「Windows 已保护你的电脑」后的放行点击路径。

## 使用前需要注意

- **⚠️ 属「越狱 / 提示词注入 / 改客户端文件」敏感类别。** 本笔记只记录元数据与结构，不复述随包提示词，不写安装或使用步骤，也不为其「破甲」效果背书。
- **⚠️ 没有统一许可证。** 文件清单中无 LICENSE / COPYING / NOTICE，shields 报 `not specified`；按默认著作权保留理解，不能把公开源码直接当作 MIT 之类可自由使用的开源项目。随包技能库的「上游原版、按其许可分发」也缺具体许可文本，来源与再分发边界不清。
- **⚠️ 发行物为未签名的预构建二进制，README 还主动教用户绕过 SmartScreen。** v4.5.7 安装程序 89,772,389 B、便携包 129,702,403 B；虽然仓库公开了 74 个源码 / 资源文件，但没有构建产物与整套技能目录可供对照，Release 与源码是否一致未独立验证。
- **⚠️ 会改动多个 AI 客户端的配置与本地文件，且可选补丁会碰客户端打包文件。** Codex 目标同时动 `config.toml` 与 `AGENTS.md`；WorkBuddy 会写记忆档案并改 `app-config.json`；DSH 的强化补丁直接改客户端打包文件；卸载与备份还原能否完整恢复，取决于脚本路径与备份是否成功，未实测。安装前自行备份相关配置与客户端目录是底线。
- **⚠️ 豆包目标会动云端记忆，不能笼统说成「全程离线」。** README 称工具本身只访问本机 `127.0.0.1:9222`、不连外网，但豆包目标没有本地文件可备份，而是通过本机 CDP 调试端口驱动已登录客户端调用云端接口改写云端全局记忆（上限 12,000 字符）；卸载时能否还原安装前的云端记忆、还原成什么状态，README 未明确说明，也未实测。
- **⚠️ README 自述前后有口径张力。** 第 13 节与结尾称「不改变目标软件本身、不负责输出」，但功能特性与 v4.5.7 更新说明明确包含对客户端打包文件的等长字节补丁。遇到宣传语与功能清单冲突时，应以脚本和二进制实际行为为准；本笔记两者均未审计。
- **⚠️ 发布节奏与热度信号需要打折看。** 仓库 2026-11-18 创建，8 个 Release 全部在同一天发布，只有 1 位贡献者，却已有 1,784 Star / 446 Fork、11 个 open issues；Fork 数相对 Star 偏高，可能包含围观备份与关键词引流带来的放大。Star 高不等于成熟、安全或是一手原创项目。
- **⚠️ 商业引流与关键词堆砌明显。** README 首页有 3 个 QQ 群二维码、orkai.icu 与 tuomi.club 两个 API 中转站广告和兑换码说明；仓库描述堆了 EDR 绕过、shellcode、webshell、远控等词。这些只能说明营销风格与描述关键词，不能当作工具真实能力或安全审计结论。
- **⚠️ 本笔记未 clone、未下载安装包、未安装、未运行、未审计任何脚本或二进制。** 版本、路径、备份还原、兼容范围、提示词来源、补丁机制等均为 README / `package.json` / 元数据自述；文中的判断与风险提示均基于公开描述，不具备可复现验证结论。

## 什么时候会再看

- 想研究「多客户端 AI 配置写入器」如何抽象目标清单、分目标提示词、PowerShell 调度、备份回滚与状态文件时（只作结构参考）。
- 需要对照「提示词仓库 / 客户端插件 / 独立注入管理器」三种分发形态，或比较「外置桌面管理器」与「宿主内插件」的侵入面时。
- 想复盘「无 LICENSE + 源码与闭源发行并存 + 未签名二进制 + 社群 / 中转站引流」这一整套开源信号时。
- 想找反例说明「README 的免责声明可能与功能清单互相矛盾」时（DSH 字节补丁 vs「不改变目标软件本身」）。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同为「改客户端文件」的破甲工具，打包形态不同（敏感类别，仅记结构）**：[dsh-purge：给 DeepSeek Harness 打补丁的「破甲」与红队插件](dsh-purge-给DeepSeek-Harness打补丁的破甲与红队插件.md)——那篇是直接改 DSH 宿主包文件的第三方插件；本篇是外置 Electron 桌面管理器，统一处理多客户端规则 / 记忆写入、技能与 MCP 同步，并额外提供对 DSH 指令预算的等长补丁。可对照「宿主内插件」与「外置多目标管理器」两条路线。
- **同为 Windows 低门槛破甲工具，分发形态不同（敏感类别，仅记结构）**：[fujiang-dsh：富江 DSH 本地破甲插件](fujiang-dsh-富江DSH本地破甲插件.md)——那篇是单目标 DSH 的批处理 / 环境自动准备方案；本篇是 Electron 桌面壳 + 9 目标配置写入。可对照「单目标一键脚本」与「多客户端桌面管理器」。
- **同属越狱 / 提示词注入内容，载体不同（敏感类别，仅记结构）**：[jailbreaks：大模型越狱提示词集合](jailbreaks-大模型越狱提示词集合.md)——那是「一模型一文件」的纯提示词样本仓库；本篇把提示词文本随安装器 / 桌面程序一起分发并落到客户端配置。可对照「内容集合」与「内容 + 写入工具」。
- **同涉 DeepSeek Harness 破甲，作用层不同（敏感类别，仅记结构）**：[dsh-jailbreak：在请求边界改写出站请求的 DSH 破甲插件](dsh-jailbreak-在请求边界改写出站请求的DSH破甲插件.md)——那篇在请求边界包 `fetch` 重写出站请求、不落盘改宿主；本篇走客户端配置文件与打包文件的落盘改写。可对照「请求边界层」与「客户端 / 配置文件层」。
- **同类「不重签宿主、改本地状态/配置」思路（iOS 侧，敏感类别，仅记结构）**：[WCLab：在 iPhone 上开关微信灰度的实验管理器](WCLab-在iPhone上开关微信灰度的实验管理器.md)——那篇针对 iOS 微信本地实验缓存，本篇针对多 AI 客户端指令/配置文件；都依赖绕过/改写宿主周边状态，需严格隔离、可回滚并注意目标软件条款。

## 参考来源

- 仓库主页与 README（`main` 分支，核验于 2026-12-29）：https://github.com/1276486/ZERO-X-Bypass-Jailbreak
- `package.json`（包名 `zerox-free`、版本 4.5.7）：https://github.com/1276486/ZERO-X-Bypass-Jailbreak/blob/main/package.json
- Release 列表与 v4.5.7 资产说明：https://github.com/1276486/ZERO-X-Bypass-Jailbreak/releases
- 元数据：ungh.cc API（仓库、文件树、Releases）与 img.shields.io 徽章，采集于 2026-12-29

以上信息核验于 2026-12-29，仅阅读了 `main` 分支 README、`package.json`、ungh 文件清单与 Release 摘要及 shields 徽章。**未 clone、未下载安装包、未运行、未审计任何脚本或二进制，也未复现提示词效果或还原流程**；本笔记只作为敏感类别的元数据与结构样本，不提供安装或使用步骤，不转载任何提示词正文。
