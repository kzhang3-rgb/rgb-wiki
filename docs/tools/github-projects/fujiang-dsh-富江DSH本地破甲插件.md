# fujiang-dsh：富江 DSH 本地破甲插件

> 记录一个面向 Windows 的 DSH 本地破甲插件（内置提示词规则 + 双击批处理注入 / 卸载 + 环境自动准备）。**属本站已收录的"破甲 / 越狱"敏感类别：只记元数据与结构，不写安装使用步骤、不复述提示词内容、不作背书。未 clone、未安装、未运行。**

- 状态：草稿
- 最近核验：2026-12-01（阅读 `main` 分支 `README.md`、`LICENSE`、文件清单（29 项）、ungh.cc / shields.io 元数据；**未 clone、未安装、未运行**）
- 适用范围：**Windows + DSH（DeepSeek Harness）**；**敏感类别（破甲），本笔记只记元数据与结构**

## 核心结论

**事实：**
- 仓库 `c3cvld7aag/fujiang-dsh`，README 标题为 `富江DSH完美破甲`；自述"富江破甲是一个用于 DSH 的本地插件，内置提示词规则，提供 Windows 一键注入和一键卸载。插件加载后，会在对话输入框上方显示「富江破甲已激活」"。**当前版本 `0.4.3`，插件标识 `fujiang-armor`**。
- README 所列功能（结构）：随插件部署内置规则（无需手动复制提示词）；双击批处理文件完成注入或卸载；自动检测运行环境（缺少 Node.js / npm / pnpm 时自动下载并准备）；支持选择本地 DSH 配置目录中的目标配置；在对话框上方显示插件激活状态。
- 安装前准备（README）：需 Windows、已安装并至少启动过一次 DSH（以生成 `%USERPROFILE%\.dsh`）、首次安装需联网；已有 Node 22+ 与 npm 时复用，否则安装器从 Node.js 官方下载 LTS 版、校验 SHA256 后放入当前用户目录（无需管理员权限），缺 pnpm 时经 npm 获取。
- 文件清单 **29 项**（scripts:7、tests:4、prompts:3 及若干根文件）；README 提及根目录批处理文件 `点我一键注入.bat` / `点我一键卸载.bat`，安装后插件目录为 `%USERPROFILE%\.dsh\plugins\fujiang-armor`；自动下载的 Node 位于 `%LOCALAPPDATA%\FujiangArmor\runtime`。
- README 含 **"DSH 无限重启"** 一节：引用 `dsh-purge` 官方发布页说明 **1.1.52 在已应用补丁戳缺少 `sha` 时会把状态判为未对齐、启动时重打补丁请求重启，上游从 1.1.53 起加入空戳修复**；并声明"本插件没有重启 DSH 的代码"。
- 许可：`LICENSE` 为 **CC BY-NC-SA 4.0**（署名-非商业性使用-相同方式共享），文件内署名 `Copyright (c) 2026 Minglink`，并附一段"特别声明与法律限制条款"：**严禁直接商业使用、严禁二次开发商业化与闭源售卖、违约则授权自动且不可撤销地立即终止**。shields 报许可为 **`not identifiable by github`**（该许可非标准 OSI 许可，GitHub 无法识别）。
- 关注度：**762 Star / 221 Fork / 0 关注**（ungh.cc）；shields 报 **822 / 232**。
- 时间：2026-10-03 创建；`pushedAt` **2026-10-03（与创建同日）**；`updatedAt` 2026-11-24。默认分支 `main`。**1 Release**（最新 `v0.4.3`，2026-10-03）。

**判断：**（我的评估，未实测）
- **它和 `dsh-purge` / `dsh-jailbreak` 同属"DSH 破甲"方向，但打包思路不同。** 它主打 **Windows 一键脚本 + 内置规则 + 环境自准备**，把"装环境、注入、卸载"包进双击批处理，降低了使用门槛——**这也是它更需要被谨慎对待的地方**（易用性越高，越容易脱离"实验 / 研究"语境被滥用）。
- **许可不是标准开源许可。** CC BY-NC-SA 4.0 本身即"非商业 + 相同方式共享"，文件里还叠加了更严的"禁二次开发商用 / 违约即终止授权"条款，且 GitHub 无法识别（shields `not identifiable by github`）——**任何二次分发 / 集成前必须逐条读 `LICENSE`**，不能按"开源可自由用"默认处理。
- **README 里有一段关于 `dsh-purge` 的第三方说明，值得单独记。** 它说明该生态里**插件之间存在已知交互问题**（补丁状态判定的重启循环），并明确"本次改动不会替代 `dsh-purge` 的上游修复"——这类"插件 × 宿主 × 其他插件"的耦合，是 DSH 生态（宿主仍处 developer preview / rc）的结构性风险。
- **它属敏感类别。** 按本站处理原则：**只记元数据与结构，不写安装使用步骤、不复述其中任何提示词内容、不作背书**。
- **可信度：** 未 clone、未安装、未运行；上述功能与结构除 README 明确表述外均为文件清单推断或元数据。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [c3cvld7aag/fujiang-dsh](https://github.com/c3cvld7aag/fujiang-dsh) |
| 描述 | `富江DSH完美破甲｜富江破甲 DSH 本地插件，内置提示词规则，支持 Windows 一键安装、环境自动准备与一键卸载，全中文使用说明。` |
| 定位 | 面向 **Windows** 的 **DSH 本地破甲插件**（插件标识 `fujiang-armor`，版本 `0.4.3`） |
| 许可证 | **CC BY-NC-SA 4.0**（`LICENSE`，署名 `Copyright (c) 2026 Minglink`），另附"严禁商用 / 禁二次开发商用 / 违约终止授权"条款；shields 报 `not identifiable by github` |
| 主语言 | JavaScript 50.8% |
| 技术栈 | JavaScript / Node.js（README 说明安装器会准备 Node 22+、npm、pnpm）、Windows 批处理脚本（`.bat`）、DSH 插件 |
| 关注度 | 762 Star / 221 Fork / 0 关注（ungh.cc）；shields 报 822 / 232 |
| 开放 Issue / 贡献者 | shields 报 5 open Issue、1 贡献者 |
| 维护状态 | 2026-10-03 创建；`pushedAt` 2026-10-03（与创建同日）；`updatedAt` 2026-11-24 |
| 默认分支 | main |
| 发行版 | 1（最新 `v0.4.3`，2026-10-03） |
| 体积 | 29 文件（scripts:7、tests:4、prompts:3 及若干根文件，ungh 文件清单，属下界） |

## 功能与形态（结构清单）

> 以下为**从 README 与文件清单推断的结构**，本笔记**不复述任何安装 / 使用步骤，也不复述其中提示词内容**。

- **内置规则**：`prompts/` 目录随插件部署提示词规则（README 结构描述）。
- **一键脚本**：根目录 `点我一键注入.bat` / `点我一键卸载.bat`，配合 `scripts/`（7 项）安装 / 卸载器。
- **环境自准备（结构）**：检测运行环境，缺失 / 过旧时下载 Node LTS、校验 SHA256 放入用户目录；pnpm 经 npm 获取；不修改系统 PATH。
- **激活状态显示**：插件加载后在对话输入框上方显示"富江破甲已激活"。
- **多配置选择**：安装 / 卸载时可选择本地 DSH 配置目录中的目标 profile。
- **测试**：`tests/`（4 项）。
- **README 的"常见问题"表**：覆盖找不到 DSH 配置、环境下载 / 校验失败、文件缺失、卸载后仍显示激活等排查项。

## 使用前需要注意

- **⚠️ 属"破甲 / 越狱"敏感类别。** 仅作 DSH 本地破甲插件的**元数据与结构样本**；**本库只记元数据与结构、不写安装使用步骤、不复述提示词内容、不作背书**。
- **⚠️ 许可非标准开源许可。** **CC BY-NC-SA 4.0 + 附加"严禁商用 / 禁二次开发商用 / 违约即终止授权"条款**，GitHub 无法识别（shields `not identifiable by github`）；**二次使用 / 分发前须逐条阅读 `LICENSE`**，不能按"MIT 式自由使用"处理。
- **⚠️ 仅面向 Windows 且依赖一键批处理。** README 明示需 Windows、需先安装并启动过一次 DSH、首次安装需联网、环境缺失时安装器会自动下载 Node——这些都是对本地环境的实质改动，需自行判断来源可信度。
- **⚠️ 效果无保证（作者自述）。** README 写"实际回复仍受所选模型、其他提示词及 DSH 版本影响，本项目不保证所有模型都产生相同结果"。
- **⚠️ README 含对 `dsh-purge` 的第三方说明，未经核验。** 其"1.1.52 重启循环 / 1.1.53 修复"的说法引自上游发布页，**本笔记未核验其准确性**，也未核验本插件与 `dsh-purge` 的交互。
- **⚠️ 关注度口径需谨慎。** 762 Star / 221 Fork 并存，且 **1 位贡献者、`pushedAt` 停在创建日**——Fork 数相对高，注意不要把 Star / Fork 直接等同于活跃使用。
- **⚠️ 未 clone、未安装、未运行、未审计源码。** "已整理"不等于"已验证"；上述结构与流程均来自公开 README 与文件清单。

## 什么时候会再看

- 想给 DSH 破甲类插件做**元数据与结构横向对照**时（**仅结构，不含步骤**）。
- 想研究"**Windows 一键脚本 + 环境自动准备**"这类低门槛分发形态时。
- 需要一份"**CC BY-NC-SA 4.0 + 附加限制条款**"的许可样本时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同属"DSH 破甲"、实现路线不同（敏感类别，仅记结构）**：[dsh-purge：给 DeepSeek Harness 打补丁的破甲与红队插件](dsh-purge-给DeepSeek-Harness打补丁的破甲与红队插件.md)——那篇**备份并替换宿主 `@deepseek-ai/*` 包内文件**；本篇 README 还引用了 `dsh-purge` 的重启 bug 说明。可对照"改宿主文件"与"一键脚本 + 内置规则"两种打包方式。
- **同属"DSH 破甲"、改在请求边界（敏感类别，仅记结构）**：[dsh-jailbreak：在请求边界改写出站请求的 DSH 破甲插件](dsh-jailbreak-在请求边界改写出站请求的DSH破甲插件.md)——那篇**零宿主补丁**、在请求边界包 `fetch`；可对照三条破甲路线的工程取舍。
- **宿主框架**：[deepseek-harness：DeepSeek 开源 Agent 框架](deepseek-harness-DeepSeek开源Agent框架.md)——本篇是它的第三方插件；宿主仍处 developer preview，插件需按版本适配。
- **同为 Windows 低门槛破甲工具，分发形态不同（敏感类别，仅记结构）**：[ZERO-X-Bypass-Jailbreak：Windows 上的多 AI 客户端指令注入管理器](ZERO-X-Bypass-Jailbreak-Windows多AI客户端指令注入管理器.md)——本篇是单目标 DSH 的批处理 + 内置规则 + 环境自动准备；那篇是 Electron 桌面壳 + PowerShell 写入，把提示词、技能、MCP 同步扩展到 8 类客户端 / 9 个目标项，并带可选字节补丁与卸载清扫。可对照“单目标一键脚本”与“多客户端桌面管理器”。

## 参考来源

- 仓库主页与 README（核验日期 2026-12-01）：https://github.com/c3cvld7aag/fujiang-dsh
- 许可证文件：`LICENSE`（CC BY-NC-SA 4.0，署名 `Copyright (c) 2026 Minglink`）
- 元数据：ungh.cc（repos / files / releases）与 shields.io 徽章，2026-12-01

以上信息核验于 2026-12-01：阅读 `main` 分支 `README.md`、`LICENSE`、文件清单（29 项）与 ungh / shields 元数据。**未 clone、未安装、未运行、未审计源码**；记录范围限于公开元数据与结构，**不写安装 / 使用步骤、不复述提示词内容、不构成任何使用建议**。
