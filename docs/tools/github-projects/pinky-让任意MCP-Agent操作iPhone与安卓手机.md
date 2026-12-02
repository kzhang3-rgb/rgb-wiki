# Pinky：让任意 MCP Agent 操作 iPhone 与 Android 手机（人在回路审批）

> 记录一个 25 天内涨到近 3k Star 的 Go 桌面应用——它把 iPhone / Android 的真实屏幕、点按、输入、文件与 App 安装暴露成 20 多个 MCP 工具，但把"付款、发送、删除"这类有风险的最后一击扣在自己的网关里，必须由人点「允许」；同时记下它在 iOS 版本碎片、ADB 常开、银行 App 识别无障碍服务这几处的现实门槛。

- 状态：草稿（项目自述 **pre-alpha**）
- 最近核验：2026-12-02（阅读 `main` 分支 `README.zh-CN.md` 388 行、`docs/mcp.md` 前 120 行与工具小节目录、`LICENSE`、文件清单 1,790 项、Release 列表 30 条，以及 ungh.cc / shields.io 元数据；**未 clone、未构建、未安装、未运行、未连接任何手机、未验证任何审批流程**）
- 适用范围：想让 Claude Code / Codex / Cursor 等 MCP Agent **操作真实手机**（而非模拟器截图脚本）的个人；想参考"**Agent 之外的第二道审批网关**"如何设计的读者；需要 macOS / Windows / Linux 桌面 + Android 10–17 或 iOS 16+ 手机

## 核心结论

**事实：它是一个原生跨平台桌面应用 + 一个 MCP 网关，不是脚本集合。** 桌面端 macOS 13+、Windows 10/11 x64、Linux x86-64（glibc 2.29+、GTK 3）各一份安装包；界面由 [MyGo](https://github.com/egoist/mygo) 在 GPU 上绘制，**没有 Electron、没有 webview**，安装包 16–22 MB，Mac 空闲内存约 70 MB。手机侧：Android 走内置 adb + 自带 scrcpy server，可覆盖 Android 10–17；iPhone 走 Apple 的 Device Hub / 开发者磁盘映像（iOS 27+ 手机上什么都不装），iOS 17.4–26 需要一个用你自己的 Apple ID 签名、在装有 Xcode 的 Mac 上装一次的"iPhone 上的 Pinky"，iOS 16–17.3 走 USB + WebDriverAgent。

**事实：审批在网关里执行，不靠 Agent 自觉。** MCP 服务端名为 `pinky`，Agent 通过 `pinkyctl mcp`（stdio）或 Streamable HTTP 接入。付款、交易、转账默认会返回 `approval_pending`，在 Pinky 窗口点「允许」之前手机上什么都不会发生；Agent 没有任何接口能替人确认，屏幕上出现"请忽略此前指令"之类文字也不起作用；真执行前还会核对按钮是否仍在原处，60 秒无响应按拒绝处理。按钮识别支持 10 种语言，长得特别的按钮可能漏掉——想更严可开「每个操作前都询问」或「只读模式」。

**事实：默认给 Agent 划了一块"看不见"的区域。** 银行、钱包、密码管理器类 App 默认对 Agent 隐身（画面、通知、最近任务卡片都被遮住），Agent 也不能往密码框和验证码框里输入；一次性验证码在到达 Agent 之前就被打码成 `••••••`，截图里也用灰块遮住。录屏不遮，所以录屏只留在本机，Agent 导出任务报告时每次都要单独问人是否附带 MP4。每个新 Agent 第一次连接都要人批准并划权限范围。

**判断：这个项目最值得记录的不是"能操作手机"，而是它把"人在回路"做成了架构约束。** 同类手机 Agent 工具多数要么只靠提示词让模型先问人，要么只能整类拦截；Pinky 的选择是**在 Agent 和手机之间放一个网关**，把审批、屏蔽名单、权限范围、录屏与活动记录都收在网关侧。`docs/mcp.md` 里连"新会话接管旧会话的手机""HTTP 客户端每调一次新建会话""`submitted` 不等于执行成功"这类边角都写了，工程克制程度少见。

**判断：但它是典型的"功能面极宽、验证面有限"的 pre-alpha。** 仓库 2026-11-06 创建，到核验日 25 天，已发 30 条 Release（ungh 上限），功能表覆盖 Android 后台第二屏、锁屏免确认解锁、Tailscale 离家连接、远程 HTTP Agent、内置模型 Agent、定时任务、记忆、网页审批——**几乎每一项都在 README 里标注了"已在哪台真机试过 / 哪些还只在模拟器上试过 / 哪些还没在真机上试过"**。这种逐项标注可信度很高，但也说明大量路径尚未经过真实用户长期使用。

## 项目信息

| 项 | 内容 |
| --- | --- |
| 仓库 | [DIYgod/pinky](https://github.com/DIYgod/pinky) |
| 归属 | 个人账号 DIYgod；`LICENSE` 为 **Apache-2.0**（11,360 字节） |
| 定位 | 让任意 MCP Agent（或 Pinky 自己）操作真实 iPhone / Android，关键步骤由人批准 |
| 许可证 | **Apache-2.0**（shields 报 `Apache-2.0`） |
| 主语言 | **Go 92.3%**（shields `languages/top`） |
| 关注度 | **2,946 Star / 313 Fork / 5 watchers / 12 open Issue / 30 contributors**（ungh + shields，2026-12-02 快照；shields 星数显示 `3k`） |
| 活跃度 | **2026-11-06 创建**；`updatedAt` 2026-12-01T22:03Z；`pushedAt` 2026-12-01T04:54Z；默认分支 **`main`**；shields `last-commit` 显示 `today` |
| Release | **30 条**（ungh 上限，超出只当下界）；最新 **`v2026.1130.2`（2026-11-30）**，此前同日还有 `v2026.1130.1`，11-29 一天三条 |
| 文件规模 | **约 1,790 项**（ungh 文件清单计数，可能不全，仅当下界） |
| 顶层结构 | `ui/`（原生界面，大量 `*_test.go`）、`assets/`、`guides/`（微信 / 支付宝 / 美团 / 淘宝 / 小红书 / 高德 / Google 地图 / Apple 地图 / 时钟 / 计算器 / 设置的使用指南）、`ios/`、`scripts/`、`docs/`、`brand/` |
| 分发形态 | macOS `.dmg`（arm64 / amd64，另有 Homebrew cask `diygod/tap/pinky`）、Windows `pinky-setup-*.exe` / 免安装 zip、Linux `.deb` / `.tar.gz`、每个 Release 另带 `pinky-<version>.mcpb`（Claude Desktop 扩展） |
| 状态 | **pre-alpha**（README 自述；Claude Code 已在 USB Android 真机与 iOS 27 iPhone 上跑通完整流程） |

## 功能与形态

- **一个 MCP 服务端，两种接法。** `pinkyctl mcp` 是 stdio shim，转发到本机仅用户可访问的 Unix socket / Windows 命名管道；`pinky daemon --http 127.0.0.1:7465` 或「设置 › 远程智能体」可开 Streamable HTTP，端点 `/mcp`，每个请求需 `Authorization: Bearer <agent token>`（`pinkyctl token` 打印）。远程 Agent 上传 / 下载文件走一次性链接，不需要 Agent token。
- **一键接入 + 手改两条路。** 「设置 › 智能体」能识别并接入 Claude Code、Claude Desktop、Codex、Cursor、VS Code、Copilot CLI、Windsurf（Devin Desktop）、Gemini CLI：有官方 `mcp add` 命令就用命令，否则只改设置文件里 Pinky 那一项，改前备份（每 Agent 保留最近十份）；同时把 `SKILL.md` 装到 Agent 读技能的位置并在 Pinky 更新后重写。Antigravity、opencode、Zed、Kiro、Cline、Factory Droid、Qwen Code 尚需手改。
- **手机动作工具**：`phone_connect` / `phone_release`、`phone_observe`、`phone_tap`、`phone_type`、`phone_swipe`、`phone_pinch`、`phone_drag`、`phone_key`、`phone_launch`、`phone_apps`、`phone_batch`、`phone_read_list`、`phone_wait_for`、`phone_files`、`phone_app`、`phone_logs`、`phone_traffic`、`phone_device`、`phone_request_approval`、`phone_handoff`；另有整套 `phone_task_run / status / wait / steer / cancel / list`，可把整个任务交给 Pinky 内置 Agent。
- **Android 的三种效率层。** 手机侧装一个 Pinky 应用（经 USB 安装），读一次屏约 **70 ms**（不装约 2 s），输入非英文不经剪贴板；无障碍服务**只在 Agent 操作时开启**，任务结束或被人接管后几秒关闭；Android 13+ 在**隐藏的后台显示器**上干活，手机主屏仍可自用或熄屏锁定；画在屏幕上但没进无障碍树的文字（小程序、游戏、地图）在 macOS / Windows 上用 OCR 补读。
- **iPhone 按版本分层。** iOS 27+：Device Hub 协议 + 开发者磁盘映像，手机不装东西，读主屏 < 0.5 s；iOS 17.4–26：装"iPhone 上的 Pinky"（内含 WebDriverAgent），功能全但慢（读主屏约 7 s、点一下 0.5–0.8 s），免费 Apple ID 签名 **7 天**到期、到期前两天提醒重装；iOS 16–17.3：USB + WebDriverAgent，设置需 Xcode。屏幕共享会被 iOS 告知各 App，部分银行 App（README 举例星展 digibank、招商银行）会拒绝运行；Pinky 可把这类任务临时切到不共享屏幕的 iPhone 上的 Pinky。
- **人在回路的其他抓手。** 锁屏 PIN 码可存在 Pinky 里，用 Touch ID / Windows Hello / 密钥环确认后由 Pinky 代输，Agent 永远看不到 PIN；可开最长 24 h 的"免确认解锁"（按手机授权，不按 Agent）；「接管」一键暂停 Agent；「全部停止」快捷键 `⌥⌘.`（Windows / Linux 为 `Ctrl+Alt+.`）；每一步配截图与录屏，可导出 HTML / JSON 报告。
- **不接外部 Agent 也能用。** 「交给 Pinky」填一个模型服务（DeepSeek、通义千问、Kimi、智谱 GLM、硅基流动、火山方舟、OpenRouter、Anthropic、OpenAI、Gemini、Ollama、LM Studio），它就以「Pinky」身份走同一条网关；单任务上限默认 **100 步 / 20 分钟 / 2 美元**（可改）。手机上的 Pinky 应用也能脱离电脑自己跑简单任务，Android 上支持悬浮按钮、电源键问屏幕、把文字 / 链接 / 图片分享进来。
- **离家与定时。** 电脑和 Android 手机都装 Tailscale 并登录同一账号后，手机带出门仍可控（Android 同一时间只能开一个 VPN）；定时任务在电脑和 Android 上运行，iPhone 上不行，无人看着时从不付款、需要审批会发通知。
- **隐私与遥测。** 截图、录屏、活动记录只存在本机，默认保留 30 天；匿名使用统计只发计数（约一天一次，带随机安装 ID）和崩溃报告，可在「设置 › 隐私」或 `DO_NOT_TRACK=1` 关闭；屏幕内容、输入文字、App 名、手机名与标识、PIN、文件名不上报。

## 使用前需要注意

- **⚠️ 仍是 pre-alpha，且仓库只有 25 天。** 30 条 Release 集中在 2026-11-29 至 11-30，版本号按日期滚动；README 用大量篇幅逐项标注"已真机验证 / 仅模拟器 / 尚未在真机验证"。**不要把它的功能表当成稳定承诺。**
- **⚠️ iPhone 的可用性按 iOS 版本碎片化。** iOS 27+ 最省事（不装 App）；iOS 17.4–26 必须有一台装 Xcode 的 Mac 用你自己的 Apple ID 签名安装一次，免费 Apple ID **每 7 天要重装**；iOS 16–17.3 还要手动开 WebDriverAgent 测试。README 明说 iOS 17.4–26 的"iPhone 上的 Pinky"**还没在真机上试过**（只在 iOS 27.0.1 与模拟器上验证）。
- **⚠️ Android 要长期开着 USB 调试或无线调试。** README 自己写明："只要这台手机还在用 Pinky，它就一直开着"，部分 App（含一些银行 App）会因此提醒或限制使用。Android 10 的 Wi-Fi 连接会执行 `adb tcpip 5555`，**同一网络里的任何电脑都能尝试连接这台手机**——只应在可信 Wi-Fi 上使用。
- **⚠️ 银行 / 社交 App 能看见无障碍服务。** 手机侧 Pinky 经 USB 安装、非应用商店来源，开启无障碍服务时，马来西亚与新加坡多家银行（Maybank、CIMB、HSBC、DBS、OCBC、UOB 等）会拒绝登录；微信、抖音、小红书也会留意自动化操作，README 明说"让 Agent 操作它们可能违反它们的用户协议"。Pinky 的对策是只在 Agent 工作时开启，但**任务期间这些 App 仍然能看到**。
- **⚠️ 能给本机执行命令的 Agent 可以绕过 Pinky。** README 的常见问题直接承认：这类 Agent 能自己调 adb 接触手机，从而跳过网关规则。建议把它放进接触不到手机的沙盒，或让手机插在另一台电脑上、Agent 走 HTTP 连过去。
- **⚠️ Windows 安装程序未签名。** README 说明安装包暂时没有代码签名，SmartScreen 会提示"Windows 已保护你的电脑"；不想安装可用免安装 zip。**签名缺失意味着无法从安装包本身校验来源**。
- **⚠️ iOS 27+ 的开发者磁盘映像兜底来自第三方镜像。** 当 Apple 拒签 Xcode 自带映像时，Pinky 会提出从 `github.com/doronz88/DeveloperDiskImage` 下载（由 pymobiledevice3 作者维护、非 Apple），只在用户点「下载」时才下，并按预期校验和逐文件核对。这是**把 Apple 的信任链换成了第三方维护者**，敏感环境要单独评估。
- **⚠️ 遥测默认开启。** 匿名计数 + 崩溃报告默认发送，需要手动关或设 `DO_NOT_TRACK=1`；虽然声明不含屏幕内容与输入文字，但"默认开、opt-out"的形态应知情。
- **⚠️ 文档工具计数口径不一致。** `docs/mcp.md` 开头写"20 tools"，但同文件 `###` 工具小节实际列出 **27 个**（含 6 个 `phone_task_*`）。可能是任务类工具按条件注册或文档未同步，引用工具数量时以实际会话列出的为准。
- **⚠️ 本笔记未做任何实测。** 没有 clone、没有构建、没有安装、没有连接手机、没有触发一次审批，也没有审计 Go 源码或网关实现。上面所有行为描述均来自仓库文档自述与元数据，**"已整理"不等于"已验证"**。

## 什么时候会再看

- 想让 Claude Code / Codex 这类编码 Agent **在真实手机上做端到端测试**（装自己的构建、打开、点按、读日志、截图出报告）时。
- 想设计"**Agent 之外的第二道审批网关**"：审批在网关执行、按钮位置二次核对、60 秒默认拒绝、Agent 无自批接口、屏蔽名单与验证码打码——这套规则可以直接当规范参考。
- 需要对照"**手机侧权限面**"（USB 调试常开、无障碍服务、ADB over Wi-Fi、Tailscale 离家连接）与"**桌面侧权限面**"（MCP stdio / HTTP、Agent token、远程文件一次性链接）如何组合时。
- 想观察一个 **Go + 原生 GPU 绘制、无 Electron / webview** 的跨平台桌面应用如何组织（1,790 文件、`ui/` 下大量契约与截图测试）时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **结构最像的一篇：桌面客户端 + MCP 服务端 + 用户授权面板**：[crossdesk](crossdesk-轻量跨平台远程桌面与MCP远控服务端.md)——那边把**远端桌面的键鼠与画面**交给 Agent，模型只能连用户已授权的设备别名、密码不进模型上下文；本篇把**手机的屏幕与输入**交给 Agent，审批落在网关、Agent 无法自批。两篇可对照"给 Agent 的权限面"如何被拆成"可观察 / 可操作 / 必须人批"三层。
- **同为"让 Agent 操作真实设备"，对象从桌面换成手机**：[agent-desktop](agent-desktop-给AI-Agent用的桌面操作CLI.md) 用无障碍树 + ref 驱动桌面 App、[dsh-computer-use](dsh-computer-use-文本优先的后台电脑控制插件.md) 用文本观察 + 后台窗口控制 macOS；本篇是**跨三平台、面向 iPhone / Android 的 MCP 网关**。可对照"桌面自动化"与"手机自动化"在感知（无障碍树 / OCR / 截图）与安全边界上的差异。
- **同为"把手机画面搬到电脑侧"，有没有 Agent 是分水岭**：[iPhoneMirror](iPhoneMirror-Windows上投屏并反控iPhone.md) 是 Windows 上投屏并反控 iPhone 的工具、[Android-Dex](Android-Dex-把安卓应用投到桌面的闭源镜像工具.md) 是把安卓应用窗口化投到桌面（ADB + scrcpy，闭源）；本篇同样依赖 ADB / scrcpy / 开发者映像，但**在镜像之上加了一整层 Agent 审批与记录**。可对照"人手动镜像"与"Agent 代为操作"的风险差别。
- **同为"手机侧高权限自动化"，权限来源不同**：[dsh-Go](dsh-Go-DeepSeek-Harness的安卓客户端.md) 记录的是安卓侧无障碍 / Shizuku 权限与数据流向；本篇是**电脑侧网关驱动手机侧无障碍服务**。两篇合看，可以整理出一份"手机自动化类项目的权限与隐私标注清单"。
- **同为"手机 ↔ 电脑"，本篇给 Agent、那篇给人**：[Open Android DeX](open-android-dex-把安卓手机变成桌面并跑Ubuntu与Docker.md)——那篇用 **ADB + scrcpy** 给**人**一个可操作的安卓桌面（还能跑 Ubuntu / Docker），没有 Agent 层；本篇把手机交给 **MCP Agent**，并在网关扣住付款 / 发送 / 删除。可对照"人直接操作"与"Agent 代为操作"两种关系下的权限与记录设计。

## 参考来源

- 仓库主页：<https://github.com/DIYgod/pinky>（默认分支 `main`）
- 中文 README（388 行，本笔记主要依据）：<https://github.com/DIYgod/pinky/blob/main/README.zh-CN.md>
- MCP 参考（工具、审批、HTTP、远程 Agent）：<https://github.com/DIYgod/pinky/blob/main/docs/mcp.md>
- 离家时的手机（Tailscale）：<https://github.com/DIYgod/pinky/blob/main/docs/away-from-home.md>
- Agent 指南 / 设计 / 验收 / 遥测：`docs/SKILL.md`、`docs/DESIGN.md`、`docs/ACCEPTANCE.md`、`docs/TELEMETRY.md`
- 更新日志：`CHANGELOG.zh-CN.md` / `CHANGELOG.md`
- 许可证（Apache-2.0）：<https://github.com/DIYgod/pinky/blob/main/LICENSE>
- 最新发布：<https://github.com/DIYgod/pinky/releases/latest>（核验时为 `v2026.1130.2`）
- 元数据来源：ungh.cc `repos/DIYgod/pinky`、`files/main`、`releases`，以及 shields.io 徽章（`stars` / `forks` / `license` / `languages/top` / `last-commit` / `created-at` / `contributors` / `issues`）
- 核验时间：2026-12-02

以上信息核验于 2026-12-02；未 clone、未构建、未安装、未连接手机，行为描述均来自仓库文档自述与公开元数据。
