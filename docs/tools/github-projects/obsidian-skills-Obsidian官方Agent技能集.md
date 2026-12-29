# obsidian-skills：让 Agent 按开放格式读写 Obsidian 的官方技能集

> Obsidian 官方维护的 Agent Skills 集合。对已经用 Obsidian 管知识库的人，它的价值是让 Agent 按 **Markdown / Bases / JSON Canvas** 等开放格式工作，而不是把笔记锁进某个专有 API；真正要权衡的是给 Agent 的 Vault 写权限和云端同步边界。

- 状态：草稿
- 最近核验：2026-12-29（读 `main` 分支 `README.md`、ungh 文件清单（30 项）、Release 与 ungh / shields 元数据；**未安装到任何 Agent、未连接 Vault**）
- 适用范围：任何支持 Agent Skills 规范的客户端（README 列举 Claude Code、Claude、ChatGPT/Codex、Antigravity、Cursor、GitHub Copilot、Grok Bot、Hermes、Kiro、Muse、OpenClaw、OpenCode 等）
- 入库备注：旧地址 `https://github.com/kepano/obsidian-skills` 现重定向到规范仓库 `obsidianmd/obsidian-skills`（ungh 返回的 `repo` 字段已为规范名）；本库以规范名为准，旧地址仅作别名

## 核心结论

- **它是什么**：`obsidianmd/obsidian-skills` 是 Obsidian 官方的 Agent Skills 仓库，仓库自述“教你的 Agent 使用 Obsidian 与开放格式，包括 Markdown、Bases、JSON Canvas”，遵循 agentskills.io 规范，因此可跨多个支持 Skills 的 Agent 使用。
- **分发渠道**：Obsidian 已作为官方插件进入 Claude、ChatGPT、Dots、Antigravity、Cursor、Grok Bot、Hermes、Kiro、OpenClaw 等目录；其他客户端可从该 GitHub 仓库安装。仓库同时提供插件市场元数据（`plugins/` 20 项）与更新/发布脚本。
- **维护状态**：ungh 显示 **60,140 Star / 4,170 Fork / 255 关注**，29 位 shields 贡献者，MIT 许可；最新 Release 为 **1.2.4（2026-12-14）**，此前为 1.2.3、1.2.2（2026-11-25），共 6 个 Release。
- **定位判断**：它是“接入层 + 技能说明”，不是 Obsidian 本体，也不是一个独立的笔记服务。适合已有 Vault、想让编码/聊天 Agent 读笔记、建 Bases、画 Canvas 的人；不适合没有 Obsidian 或想让 Agent 替你管理全部云同步的人。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [obsidianmd/obsidian-skills](https://github.com/obsidianmd/obsidian-skills) |
| GitHub 描述 | Teach your agent to use Obsidian and open formats including Markdown, Bases, JSON Canvas. |
| 许可 | **MIT**（根目录 `LICENSE`） |
| 主语言 | shields 顶层语言 **100.0%**（未显示名称；文件以 `.md` 14、`.json` 8 为主，另有 `.sh`、`.yml`） |
| 统计（ungh） | **60,140 Star / 4,170 Fork / 255 关注**；shields：**60k Star / 4.2k Fork / 3 open Issue / 29 contributors** |
| 创建 / 更新 / 推送 | **2026-01-02T21:45:11Z / 2026-12-28T18:11:40Z / 2026-12-14T17:54:00Z** |
| 默认分支 / Release | `main`；**6 个 Release**，最新 `1.2.4`（2026-12-14） |
| 文件清单 | **30 项（ungh 下界）**：`plugins/`（20）、根目录 3、`.github/`（2）、`scripts/`（2）、`.agents/`、`.claude-plugin/`、`.cursor-plugin/` 各 1 |
| 组成 | 技能说明（Markdown）、插件清单与 JSON、展示图片、Shell 维护脚本；根目录 `LICENSE` |

## 功能与形态

**（一）技能而非模型。** 仓库以 `SKILL.md` 与插件目录向 Agent 注入操作知识：何时读、何时写、怎样使用 Obsidian 的开放文件格式，以及 CLI 类技能的调用约束。具体技能清单见 README 的 “Skills” 小节与 `plugins/` 目录，本笔记不逐个复述。

**（二）开放格式优先。** 强调 Markdown、Bases（`.base`）与 JSON Canvas（`.canvas`）这些可用普通文本工具与 Git 管理的格式。对已有 Vault 的人来说，Agent 可以直接围绕文件工作，无需把内容上传到 Obsidian 的专有索引。

**（三）跨 Agent 安装。** README 为 Claude、ChatGPT、Codex、Antigravity、Cursor、Hermes、Kiro、OpenClaw、Copilot/OpenCode 等分别给出插件市场或命令行安装入口，并提示多数升级由市场管理；本笔记只记录渠道，不复制安装命令。

## 使用前需要注意

- **⚠️ Vault 写权限与误改风险**：Skills 的最终权限由宿主 Agent 决定。让 Agent 批量重命名、重构 Canvas/Bases 或在 Vault 内跑脚本前，应先在 Git 仓库或有备份的副本上使用，并限制可写目录。
- **⚠️ 云端/同步边界**：README 明确说 **Muse 运行在 Meta 云端，`obsidian-cli` 技能在那里不可用**；若使用 Obsidian Headless，需要在 Meta 云端登录并同步 Vault。把 Vault 交给云端 Agent 前要确认同步与隐私策略。
- **⚠️ 客户端行为不等于仓库保证**：该仓库提供说明与插件配置，但各 Agent 对 Skills 的加载、工具调用与权限实现不同；“支持 Skills 规范”不代表每个客户端行为完全一致。
- **⚠️ 项目增长快、贡献者多**：60k Star 与 29 贡献者说明生态热度高，也意味着 Releases 更新频繁；生产 Vault 应固定版本、查看 Release 差异并先备份。
- **⚠️ 未实测**：未安装任何市场的 Obsidian 插件、未让 Agent 连接 Vault、未验证 README 宣称的全部客户端兼容性。

## 什么时候会再看

- 想让 Claude Code / Codex / Cursor 等直接读写自己的 Obsidian Vault，而不是手工复制笔记时。
- 想参考“官方如何写跨客户端 Agent Skills 与插件清单”的仓库结构时。
- 需要确认 Obsidian 的 Bases、Canvas 与 Markdown 是否已有官方 Agent 操作规范时。

## 相关笔记

- [research-workbench：本地离线的 AI 论文写作工作台](research-workbench-本地离线的AI论文写作工作台.md)
- [DeepWrite：本地优先的 AI 写作 Harness 工作台](deepwrite-本地优先的AI写作Harness工作台.md)
- [返回 GitHub 项目收藏索引](README.md)

## 参考来源

- [obsidianmd/obsidian-skills（GitHub）](https://github.com/obsidianmd/obsidian-skills)
- [项目 README](https://github.com/obsidianmd/obsidian-skills/blob/main/README.md)
- [Agent Skills 规范](https://agentskills.io/specification)
- [ungh.cc 仓库元数据](https://ungh.cc/repos/obsidianmd/obsidian-skills)

> 核验说明：以上基于 2026-12-29 的 README、Release 与 ungh / shields 快照；未加载任何 Skill、未验证各客户端的实际兼容性与权限行为。
