# Clipy：把屏幕录制、语音与操作关键时刻交给 AI Agent 的开源录屏工具

> 把“你看屏幕演示一遍、嘴上说清楚，然后让 Agent 照做”变成工作流：Clipy 录屏并生成带字幕、语音转写、关键点击/按键时刻与截图的 AREC 资产，再交给 Claude Code、Codex、Cursor 等 Agent。它有本地无账号模式与账号/云连接模式，安装会改动 Agent 集成，需关注屏幕内容与权限边界。

- 状态：草稿
- 最近核验：2026-12-29（读 `main` 分支 `README.md` 前段/标题、`package.json`、ungh 文件清单（759 项）、Release 与元数据；**未安装、未录屏、未连接任何 Agent、未上传或生成任何视频**）
- 适用范围：README 标注 Mac / Windows / Linux；需屏幕录制与麦克风权限；Agent 集成具体支持取决于安装时检测到的工具

## 核心结论

- **它是什么**：`clipy-recorder/clipy` 自称开源、AI-native 屏幕录制器（Loom 替代品）：你录屏并讲解，它产出 **AREC**（项目定义的录制格式）、转写、关键时刻和截图，供 Claude Code、Codex、Cursor 等 Agent 读取；也支持让 Agent 把操作过程录给用户看（“Let your agent show you what it did”）。
- **工作流与安装形态**：README 用一条 `npx` 命令做 setup，会安装 Clipy App、`clipy` CLI、ffmpeg、端侧语音能力，并给 Claude Code 加 `/record`、`/watch` 与 Record 按钮，给 Codex、Cursor、Windsurf、OpenCode 安装 Clipy skill；再次运行可用 `--undo` 撤销。本地录制“不需要账号”，带登录的 `setup claude`/云连接会登录并配置 plugins、skill 与 MCP。
- **工程构成**：ungh **6,312 Star / 5,310 Fork / 7 关注**；shields **6.4k / 5.3k Fork / 73 open Issue / 233 contributors / Apache-2.0**；创建 2026-11-22，最后推送 2026-12-28；**759 项文件**：`.rs` 239、`.ts` 191、`.tsx` 84、`.json` 72，`desktop/` 563（Rust/Tauri 类桌面端）、`packages/` 112、`.github/` 25、`plugins/` 22、`docs/` 13；有 `.claude-plugin/`。
- **发布节奏**：**7 个 Release**，最新 `v1.1.121`（2026-12-25），此前 `v1.1.120`（12-24）、`v1.1.103`（12-10）；ungh 显示这些 Release 无直接附件，预计通过 npm/CLI 安装（README 未在摘要中展开所有分发方式）。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [clipy-recorder/clipy](https://github.com/clipy-recorder/clipy) |
| GitHub 描述 | Open-source AI screen recorder and Loom alternative for Mac, Windows and Linux. Record your screen and talk: AI agents like Claude Code, Codex and Cursor get the transcript, key moments and screenshots. |
| 许可 | **Apache-2.0**（根目录 `LICENSE` 与 package 一致） |
| 主语言 | Rust + TypeScript（`.rs` 239、`.ts` 191、`.tsx` 84；shields 顶层语言 67.6%） |
| 统计（ungh） | **6,312 Star / 5,310 Fork / 7 关注**；shields：**6.4k Star / 5.3k Fork / 73 open Issue / 233 contributors** |
| 创建 / 更新 / 推送 | **2026-11-22T16:08:49Z / 2026-12-28T16:50:13Z / 2026-12-28T04:04:24Z** |
| 默认分支 / Release | `main`；**7 个 Release**，最新 `v1.1.121`（2026-12-25）；v1.1.120、v1.1.103 在前 |
| 文件清单 | **759 项（ungh 下界）**：`desktop/`（563）、`packages/`（112）、`.github/`（25）、`plugins/`（22）、`docs/`（13）、根目录 10、`scripts/`（7）、`.devcontainer/`（3）、`examples/`（3）、`.claude-plugin/`（1） |
| 包信息 | `clipy-local`（私有、Apache-2.0、ESM），描述“Clipy local edition: record your screen, build an AREC on your machine, hand it to an AI agent.”；README 另涉及 npm 包 `@clipy/cli` |
| 生态链接 | README 指向 `clipy.online`、`clipy.online/docs/clipy-local`、AREC 格式规范 `arecformat.org/spec`、GitHub Discussions |

## 功能与形态

**（一）录屏 → 结构化上下文。** 录屏同时收音并说话，生成本地 AREC 文件（转写、关键点击/按键时刻、截图），让不会读屏看视频的编码 Agent 获得“操作演示”而非只有 MP4；README 示例是演示一次发票重命名规则，让 Claude 读语音、点击和截图后处理其余文件。

**（二）多 Agent 集成。** setup 会在本机检测并配置 Claude Code 的 `/record`、`/watch` 与 Record 按钮、Claude Code 的 MCP server/插件，以及 Codex、Cursor、Windsurf、OpenCode 的 Clipy skill；有 `--no-app`、只装 CLI 等选项。它改的是宿主 Agent 的插件/技能/配置，卸载/回滚可用 `--undo`，但未实测算干净程度。

**（三）本地优先与可选账号。** 本地录制、本机生成 AREC、不登录账号是主推路径；README 同时区分“Claude Code 连接你的 Clipy 账号：plugins/skill/MCP”的登录模式与 Clipy Cloud 线上服务。两种模式的数据流、保存位置、保留期限不同，摘要未给出完整隐私条款。

**（四）桌面端与开放格式。** `desktop/` 体量最大、Rust + TSX 技术栈；`plugins/`、`.claude-plugin/` 与 AREC 规范链接表明它想做成“录制格式 + Agent 插件”的开放生态，而非只有自家剪辑器。具体录制画质、编码/轨道内容与平台限制未核查。

## 使用前需要注意

- **⚠️ 屏幕与音频高度敏感**：录屏会捕获密码、验证码、私信、客户资料、源代码、API Key 与桌面通知；麦克风会录到旁人声音。录制前清理桌面与通知，只录任务窗口，分享 AREC/视频/转写前逐项检查。
- **⚠️ 安装脚本会改本机工具**：setup 会下载/安装 ffmpeg、端侧语音与 App，并向多个编码 Agent 写入插件/技能/MCP 配置；属于供应链与配置风险，需核对包来源、脚本权限与 `--undo` 是否恢复；公司设备先走变更审批。
- **⚠️ 云端/账号模式与数据流向**：涉及账号连接、Clipy Cloud、视频分享或第三方模型时，录制内容、转写与截图可能离开本机；对隐私/合规要求高的内容优先确认是否纯本地，绝不把客户素材默认交给云。
- **⚠️ 让 Agent“看视频/录屏”的权限**：Clipy 把屏幕与语音变成 Agent 可读输入，可能被屏幕里的诱导文字/提示注入影响；给 Agent 的截图、转写和操作能力应最小权限隔离，关键步骤保留人工确认。
- **⚠️ 项目非常年轻且迭代猛**：创建不到 6 周（截至 2026-12-29）、7 个 Release、233 贡献者、73 open Issue；功能与集成配置可能快速变动，未签名/未审计的安装链路需谨慎。
- **⚠️ 未实测**：未安装、未录屏、未授予屏幕/麦克风权限、未验证 AREC 内容、未连接任何 Agent 或账号，也未验证 `--undo` 清理效果。

## 什么时候会再看

- 想用“演示一遍 + 口述规则”让编码 Agent 自动重复 GUI 步骤，或对比 Loom/手工写规格说明时。
- 需要给 Agent 提供“带时间轴的录屏、转写与关键事件”多模态输入，或制定 AREC 类录制格式时。
- 评估屏幕录制工具的本地/云数据边界、Agent 插件安装与隐私风险时。

## 相关笔记

- [Agent Desktop：给 AI Agent 用的桌面操作 CLI](agent-desktop-给AI-Agent用的桌面操作CLI.md)
- [返回 GitHub 项目收藏索引](README.md)

## 参考来源

- [clipy-recorder/clipy（GitHub）](https://github.com/clipy-recorder/clipy)
- [项目 README](https://github.com/clipy-recorder/clipy/blob/main/README.md)
- [Clipy Local 文档](https://clipy.online/docs/clipy-local)
- [AREC format 规范](https://arecformat.org/spec)
- [ungh.cc 仓库元数据](https://ungh.cc/repos/clipy-recorder/clipy)

> 核验说明：以上基于 2026-12-29 的 README 前段、package.json、Release 与 ungh / shields 快照；未安装或运行，录制、转写、Agent 集成、数据流向与卸载行为均未验证。
