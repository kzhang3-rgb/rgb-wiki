# workbuddy-auto-signin：自动签到领积分的本机 Python 脚本

> 记录这两个自包含 Python 脚本如何每天自动领取 **WorkBuddy 签到积分**与 **Qoder CN 每日 100 Universal Credits**；也记下三个使用前要点：**MIT**、**其签到/领取接口系从桌面端 `app.asar` 逆向得到（非官方，服务端一改版就可能失效）**、以及**脚本只读取运行者本机登录态、仓库自述不含内置密钥**。**本篇只记元数据与结构**。

- 状态：草稿
- 最近核验：2026-11-24（阅读 `main` 分支 `README.md`（约 42 KB）、根 `LICENSE`（MIT 全文 1,062 字节）、文件清单（27 项）、Release 列表（14 条）、ungh.cc / shields.io 元数据；**未 clone、未安装、未运行任何脚本、未注册任何定时任务、未读取或使用任何登录凭据**）
- 适用范围：**本机脚本**（Windows / macOS / Linux 视命令而定）；定时自动化依赖 **Windows 任务计划程序**或 **macOS launchd**；需本机已安装并登录过对应桌面端（Linux 侧为 CodeBuddy CLI）

## 核心结论

**项目自述（事实）**：仓库描述为 `自动领取 WorkBuddy / Qoder CN 每日签到积分与成长中心全部奖励 —— Buddy 旅行礼物、派 Buddy、开盲盒、领任务、连登兑换、断登补签全覆盖。无需额外安装依赖，一句话让 AI 自动配好 Windows / macOS 定时任务，零 Token 静默运行。`。README 明确：**它是"非官方"工具，与腾讯或 WorkBuddy 无隶属关系，签到接口系从桌面端 `app.asar` 逆向得到，使用风险自负，请遵守相关服务条款**。

**四个最该记住的点：**

1. **它是"本机凭据 + 官方端点"的自动化**：脚本**不内嵌密钥**，只读取运行者**自己机器上**已登录客户端的会话文件，再调用官方客户端所用的同一服务端点完成查询与领取；README 强调"可安全 fork、分享、在自己机器上运行——它只作用于你自己的登录态"。
2. **两种定时模式**：**模式 A（AI 自动化）**由 AI 模型定时触发跑脚本再汇报（跨平台，每次消耗一次模型调用）；**模式 B（系统级静默）**用 Windows 任务计划程序 / macOS launchd 直接跑脚本（零 Token、无窗口、写日志文件）。README 推荐模式 B。
3. **"成长中心"逻辑较复杂**：除签到外还按顺序处理旅行礼物、派 Buddy、领取新任务、领任务奖、断登补登、连登奖励兑换、开盲盒等；README 说明其**每日派出名额有限**（服务端只放行一次），故用"轮询"来及时领取礼物并兜底补签。
4. **多账号靠脚本自管的"凭据快照"**：因桌面端同一时刻只保存一个账号的登录态，脚本用 `bind` 把当时凭据**原样复制**一份存到脚本目录的 `accounts/` 下，之后按快照请求；README 反复提醒 **`accounts/` 是本机登录凭据副本，不要提交到 git、不要同步到网盘或分享**。

**我的判断（未经实测）**：这类"**读本机登录态 → 调服务端接口**"脚本的可用性**完全押在逆向出来的接口上**：README 自己就说"签到接口是从桌面端逆向来的，腾讯改一版它就可能失效"。因此它更像一个"**跟随客户端版本漂移、需要作者持续修复**"的工具，而不是一次配置长期稳定。**合规层面**：自动签到/领取是否触犯对应服务的使用条款，需要使用者自行判断；**本篇只记元数据与结构，不复述其可操作步骤与接口细节**。所有机制与描述**均照录 README，我未安装、未运行、未使用任何凭据**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [88lin/workbuddy-auto-signin](https://github.com/88lin/workbuddy-auto-signin) |
| 描述 | `自动领取 WorkBuddy / Qoder CN 每日签到积分与成长中心全部奖励 —— Buddy 旅行礼物、派 Buddy、开盲盒、领任务、连登兑换、断登补签全覆盖。无需额外安装依赖，一句话让 AI 自动配好 Windows / macOS 定时任务，零 Token 静默运行。` |
| 许可证 | **MIT**（根 `LICENSE`，MIT 全文 1,062 字节；README 标 `MIT © 2026 88lin`） |
| 主语言 | **Python 92.1%**（shields.io `languages/top`，2026-11-24）；文件构成 27 项中 `.py` 12、`.md` 3、`.ps1` 2、`.sh` 2、`.json` 2、`.yml` 2、`.jpg` 1 |
| 技术栈 | **Python 标准库**（自述"无需额外安装依赖 / 不用 `pip install`"）；加密凭据的解密交给**本机客户端自带运行时**；定时用 **Windows 任务计划程序**或 **macOS launchd**（也支持 AI 自动化触发） |
| 关注度 | **2,632 Star / 231 Fork / 3 关注**（ungh.cc，2026-11-24）；shields 报 2.7k Star / 231 Fork |
| 开放 Issue / 贡献者 | **3 开放 Issue**、**6 贡献者**（shields.io，2026-11-24） |
| 维护状态 | **2026-08-18 创建**；`pushedAt` 2026-11-23、`updatedAt` 2026-11-23（ungh）；`last-commit` 徽章 "november" |
| 默认分支 | `main` |
| 发行版 | **14 Release**（未达 ungh 30 条上限，视为较完整；最新 `v1.8.3`，2026-11-13；另有 `v1.8.2` 2026-10-28、`v1.8.1` 2026-10-22、`v1.8.0` 2026-10-19 …） |
| 体积 | **27 文件**（ungh 文件清单）。顶层含 `README.md` / `LICENSE` / `signin.py` / `qoder_signin.py` / `install-windows.ps1` / `install-qoder-windows.ps1` / `install-qoder-macos.sh` / `uninstall-qoder-macos.sh` / `workbuddy-auto-signin.plist.example` 等 |

## 使用前需要注意

- **⚠️ 非官方、接口逆向而来，随时可能失效**：README 明确签到接口系从桌面端 `app.asar` 逆向得到，**腾讯/服务端改一版它就可能失灵**；可靠性不承诺，需跟随客户端版本更新。
- **⚠️ 涉及第三方服务条款**：自动签到与批量领取奖励属"自动化代操作"，**是否触犯对应服务的使用条款、是否有封号风险，由使用者自行判断**；本笔记不对其合规性背书。
- **⚠️ 依赖本机登录态与客户端**：脚本靠本机已登录桌面端写出的会话文件鉴权（加密格式需用本机客户端运行时解密），**未登录或格式不被支持时会直接报错**。
- **⚠️ 凭据副本高度敏感**：多账号模式会在脚本目录的 `accounts/` 保存**本机登录凭据副本**；README 强调"不要提交到 git、不要同步到网盘或分享"，应放在仅自己可访问的位置。
- **⚠️ 定时任务以本机账号运行**：Windows 上注册任务需以管理员身份、macOS launchd 受隐私目录（TCC）与钥匙串授权约束；README 给出对应排错项，说明**配置本身也有失败面**。
- **⚠️ 单人主导 + 依赖账号活动**：约 2,632★、**6 贡献者、3 开放 Issue**；且功能围绕特定产品的活动规则展开，**活动/接口变动会直接影响可用性**。

## 什么时候会再看

- 想研究"**读取本机桌面端登录态 → 调用同一服务端点做自动化**"这类**本机凭据型脚本**的工程做法（加密凭据处理、多账号快照、幂等）时
- 想参考"**Windows 任务计划程序 / macOS launchd 静默定时**"的跨平台落地方式时
- 想对照其它"**AI 编码助手额度/账号自动化**"项目时（见"相关笔记"）

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [computer-repair-skill](computer-repair-skill-让Agent当电脑维修助手的技能包.md)：**两个仓库同为作者 [88lin](https://github.com/88lin)**——本篇是依赖本机登录态的**签到自动化脚本**，那是面向编码 Agent 的**维修 Skill**，可对照同一作者在"本机脚本"与"Agent 技能"上的两种产出。
- [codex-chatgpt-web](codex-chatgpt-web-在Codex里用ChatGPT网页模型.md)：两者都围绕"**AI 编码助手的账号/额度**"做文章——本篇是**自动化领取第三方签到积分/Credits**，那是**把 ChatGPT 网页模型接进 Codex 本体**；可对照"**额度获取**"与"**额度/模型来源替换**"两种不同目标。

## 参考来源

- GitHub 仓库：<https://github.com/88lin/workbuddy-auto-signin>
- Release 列表：<https://github.com/88lin/workbuddy-auto-signin/releases>
- 元数据来源：ungh.cc（`repos` / `releases` / `files`）与 shields.io（`stars` / `forks` / `issues` / `contributors` / `license` / `languages/top` / `last-commit`）徽章，均于 2026-11-24 核验
- README 与 `LICENSE` 原文：`raw.githubusercontent.com/88lin/workbuddy-auto-signin/main/`（2026-11-24 读取）
