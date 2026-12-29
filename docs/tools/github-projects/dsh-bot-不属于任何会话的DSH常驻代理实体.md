# dsh-bot：不属于任何会话的 DSH 常驻代理实体

> 给 DeepSeek Harness 加一个“住在会话之外”的 bot：独立实例、可直接打开编辑的 Markdown 记忆树、任务队列和按单次动作审批的闸门，可选后台执行器；对外连接一律由用户配置。作者自己在仓库描述里写“好多bug啊，让我再修修吧”，且仅 1 位贡献者、2026-10 后无推送。

- 状态：草稿
- 最近核验：2026-12-29（读 `main` 分支 `README.md` 前段/目录、`README.en.md` 元信息、`package.json`、ungh 文件清单（30 项）、元数据；**未安装 DSH、未安装/运行 dsh-bot、未创建实例或授予任何工具权限**）
- 适用范围：DeepSeek Harness 插件；README 徽章标“Platform: Windows (verified)”，实际依赖 DSH 与 Node 版本需查下文（摘要未读完整环境要求）

## 核心结论

- **它是什么**：`wqty123/dsh-bot` 是给 DSH 用的“常驻代理实体”插件：bot **不属于任何会话**——会话关闭、上下文压缩、机器重启后，实例/记忆/任务队列仍在 `$DSH_HOME/bot/`；每个会话读写同一份。它把“临时对话”升级为有持久身份、记忆、队列与对外连接器的 bot。
- **记忆是可编辑文件**：不是向量库，而是 `$DSH_HOME/bot/memory/` 下 `.md` 文件树；`MEMORY.md`、`SOUL.md`、`USER.md`、`MEMORY-CORE.md` 根文件常驻上下文，子目录只向提示贡献目录名与一句话描述；在设置页可看、改、从磁盘重新导入。
- **队列、自主与审批**：一条任务队列 + 可选后台执行器。自主时间**默认关闭**；打开后只在可检查条件成立时动（队列有自己活、有未回应外部消息、到点日程）。需要动工作区外的东西时任务转 `awaiting`，把**工具名和完整参数**给你看，批准的是这一个动作而不是一类动作。
- **热度与维护**：ungh **1 Star / 0 Fork / 0 关注**；shields **1 / 0 open Issue / 1 contributor / license not identifiable**；创建 2026-09-30，更新 2026-10-19，最后推送 **2026-10-01**；**30 项文件**（`.md` 9、`.mjs` 6、`.js` 3、`.json` 3、`.yml` 2、`.png` 2、`.svg` 1），根目录 12、`docs/` 6、`scripts/` 5；**0 Release**；有 `LICENSE` 文件、`package.json` 声明 MIT 但 shields 无法识别；作者在描述末尾自注“好多bug啊，让我再修修吧。感兴趣的可以star一下”。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [wqty123/dsh-bot](https://github.com/wqty123/dsh-bot) |
| GitHub 描述 | Resident agent entity for DeepSeek Harness: bots that live outside any session, with file-based memory you can open and edit, a task queue, an approval gate, and an optional background executor. Ships no platform integrations. 好多bug啊，让我再修修吧。感兴趣的可以star一下 |
| 许可 | **仓库有 `LICENSE`，package 写 MIT；shields 显示 `not identifiable by github`（需以 LICENSE 原文为准）** |
| 主语言 | shields 顶层语言 100.0%（未显示名称）；代码以 `.mjs`/`.js` 为主，其余大量文档与资源 |
| 统计（ungh） | **1 Star / 0 Fork / 0 关注**；shields：**1 Star / 0 open Issue / 1 contributor** |
| 创建 / 更新 / 推送 | **2026-09-30T23:21:55Z / 2026-10-19T15:36:24Z / 2026-10-01T00:26:23Z** |
| 默认分支 / Release | `main`；**0 Release** |
| 文件清单 | **30 项（ungh 下界）**：根目录 12、`docs/` 6、`scripts/` 5、`assets/` 3、`locale/` 2、`.github/` 1、`tests/` 1；另 `.md` 9、`.mjs` 6、`.json` 3、`.yml` 2 |
| 包信息 | `dsh-bot` 1.0.0、MIT、ESM、main `entry.js`；描述同上；README.md 11,513 字符、README.en.md 20,263 字符；文档分 `why-bot.md`、`user-guide.md`、`tool-reference.md`、`architecture.md`、`feature-matrix.md`、`docs/README.md` |

## 功能与形态

**（一）常驻实例与多类型 bot。** 侧栏出现 `bot`，可按类型建实例（内置伴侣/助手/研究员/记录员，也可自定义），右上角设置页管记忆、任务、限额、连接、MCP 服务、头像、类型；实例、记忆与队列跨会话共享同一个 `$DSH_HOME/bot/`（README 文本重复 `$DSH_HOME$DSH_HOME` 是排版错误，但状态路径以 `bot/` 为核心）。

**（二）七个 `bot_*` 工具。** 表格列出：`bot_status`（实例/心跳/队列/当前模型与来源）、`bot_remember`（写自己的记忆文件并标来源）、`bot_recall`（按词检索，中文按双字切分）、`bot_task`（排队、定时、循环、续跑、另起）、`bot_connector`（经用户配置的 Telegram/HTTP 发消息）、`bot_secret`（值不进上下文，只送进虚拟桌面）、`bot_agenda`（到点经连接器提醒）。

**（三）审批与自主执行。** 默认自主时间关闭；开启后仍需可检查条件满足才行动，后台执行器可选。越出工作区任务进入 `awaiting`，展示完整工具名与参数，等你批准单个动作；这是安全设计，但审批 UI 的实现与绕过边界（Session/executor 交互、并发任务）未实测，源码仅 30 文件。

**（四）文档完备度与成熟度。** 对 1 Star 小项目来说文档相对完整（原因、安装、工具参数、架构、功能对照分工清楚），README 有中文/英文与 MIT/DSH/Windows 徽章；但“Ships no platform integrations”意味着 Telegram/HTTP 等连接器需用户自己配，项目本身不内置平台适配。

## 使用前需要注意

- **⚠️ 作者自认多 Bug + 长期未更新**：仓库描述直接写“好多bug啊，让我再修修吧”，仅 1 Star/1 贡献者、0 Issue、2026-10-01 后无推送；不要用于重要或无人值守流程。
- **⚠️ 持久记忆与自主任务的风险**：记忆是可写的 Markdown 文件，可能被外部内容/用户误编辑投毒并常驻上下文；自主执行与后台队列即使默认关闭，也需明确开启后才会工作——务必看清开关、范围与审批策略。
- **⚠️ 连接器、Secret 与 MCP 的暴露面**：`bot_connector` 能发 Telegram/HTTP、`bot_secret` 把凭据送进虚拟桌面、设置里有 MCP 服务；一旦外联/网页/消息内容被用于决定动作，可能触发凭据使用或数据外传。只配置最小权限凭据，隔离 bot 的账号与工作区。
- **⚠️ 审批“看参数”不等于安全**：README 只说明会展示工具名与完整参数并按单次批准；未审计其参数是否可被省略/歧义、是否存在 TOCTOU、虚拟桌面隔离是否足够。批准前仍需读完整参数与目标。
- **⚠️ 许可/平台仅元数据**：`LICENSE` 存在但 shields 无法识别；README 徽章标 Windows verified，不等同其他 OS 可用；未见正式 Release，安装依赖 DSH 插件机制与本地源码。
- **⚠️ 未实测**：未安装 DSH/插件，未建实例，未开启自主或后台执行，未配置连接器/Secret/MCP 或测试审批流。

## 什么时候会再看

- 想要“跨会话不丢记忆、可编辑记忆文件、任务队列 + 审批闸门”的 DSH bot/助手，或对比 digital-life-core 的常驻实体设计时。
- 参考怎样把 Agent 实例、文件记忆、任务、连接器、Secret 和 MCP 拆成简单插件架构时。
- 评估常驻自主 Agent 的审批粒度、记忆投毒与后台执行风险时。

## 相关笔记

- [digital-life-core：DSH 的数字生命内核与 Life-OS 器官宿主](digital-life-core-DSH的数字生命内核与Life-OS器官宿主.md)
- [awesome-dsh-plugin：DSH 插件精选列表与市场索引](awesome-dsh-plugin-DeepSeek-Harness插件精选列表与市场索引.md)
- [返回 GitHub 项目收藏索引](README.md)

## 参考来源

- [wqty123/dsh-bot（GitHub）](https://github.com/wqty123/dsh-bot)
- [项目 README（中文）](https://github.com/wqty123/dsh-bot/blob/main/README.md)
- [项目 README（English）](https://github.com/wqty123/dsh-bot/blob/main/README.en.md)
- [ungh.cc 仓库元数据](https://ungh.cc/repos/wqty123/dsh-bot)

> 核验说明：以上基于 2026-12-29 的 README 前段/目录、package.json、文件清单与 ungh / shields 快照；未安装或运行，功能、安全边界与稳定性均未验证。
