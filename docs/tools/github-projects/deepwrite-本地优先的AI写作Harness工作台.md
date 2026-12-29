# DeepWrite：本地优先、可审阅改稿的 AI 写作 Harness 工作台

> 面向小说与长文创作的三栏桌面工作台：左侧项目/素材/技能库，中间 Agent 对话与工具执行，右侧人物、情节、大纲、正文。它把“模型、提示词、写作技能、素材、手稿与工具”放在本地工程里，并强制把 Agent 的每次修改先做成 diff 供人审阅——这是它比普通聊天写作更值得收藏的地方。

- 状态：草稿
- 最近核验：2026-12-29（读 `main` 分支 `README.md`、`package.json`、ungh 文件清单（4,417 项）、Release 与元数据；**未 clone、未安装、未运行**）
- 适用范围：桌面应用（README 提供安装包与源码运行两种方式）；本地优先，数据为 `deepwrite.json` + UTF-8 Markdown；模型可自带

## 核心结论

- **它是什么**：`swjybky/deepwrite` 自述为“source-available, local-first AI writing agent workbench for creators”，把模型、提示词、写作技能、参考资料、手稿与工具组织进同一桌面应用；受 Codex 工作流启发，采用三栏布局。
- **专用写作 Agent**：按角色、情节、大纲、手稿、章节写作等职责拆分 Agent；可绑定素材库、技能库与子 Agent 组成团队；支持分析整本书、学习修订、比较写作风格并沉淀为可复用材料或技能。
- **审阅与本地数据**：Agent 通过受控工具改真实文档，保存前展示每次 diff，避免静默覆盖；作品存储为 `deepwrite.json` 与 UTF-8 Markdown，可用 Git、同步盘和普通文本工具继续处理。
- **热度与成熟度**：ungh **885 Star / 116 Fork / 3 关注**；shields **885 / 116 Fork / 16 open Issue / 5 contributors**；创建 2026-07-17，最近推送 2026-12-27，最新 Release v2.1.2（2026-12-27）；文件 4,417 项（apps 3,344、packages 930），技术栈以 TypeScript（3,749）与 Vue（387）为主，桌面壳为 Electron。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [swjybky/deepwrite](https://github.com/swjybky/deepwrite) |
| GitHub 描述 | 深度专门用于写作的 Harness 智能体 |
| 许可 | 根目录 `LICENSE`；`package.json` 标 `SEE LICENSE IN LICENSE`，shields 显示**不可识别标准许可证**。README 称 **source-available**，不要默认等同 OSI 开源；商用/分发/修改前读原条款 |
| 主语言 | shields 顶层语言 **85.5%**（未显示名）；文件以 `.ts` 3,749、`.vue` 387、`.css` 83 为主 |
| 统计（ungh） | **885 Star / 116 Fork / 3 关注**；shields：**885 Star / 116 Fork / 16 open Issue / 5 contributors** |
| 创建 / 更新 / 推送 | **2026-07-17T07:41:41Z / 2026-12-28T09:11:05Z / 2026-12-27T16:25:42Z** |
| 默认分支 / Release | `main`；ungh 返回 **30 个（上限截断）**，列最新 8 个；最新 `v2.1.2`（2026-12-27），此前 `v2.1.0`（12-25）、`v2.0.8`（12-22） |
| 版本 | `package.json` **2.1.2**（与最新 tag 一致，`private: true`） |
| 文件清单 | **4,417 项（ungh 下界）**：`apps/`（3,344）、`packages/`（930）、`tools/`（69）、`.agents/`（42）、根目录 19、`.github/`（6）、`docs/`（3） |

## 功能与形态

**（一）三栏式创作空间。** 项目/章节/素材/技能库在左，Agent 对话、推理、工具执行与修改建议在中，人物/情节/大纲/正文/素材在右；切换章节或写作阶段时会切到匹配的 Agent 与上下文，章节可独立标签页打开。

**（二）专用 Agent 与技能。** README 列出 Character、Plot 等专职 Agent，分别负责人设关系、主线/开篇钩子/伏笔等；素材库与技能库可按作品绑定，也可组合子 Agent 完成复杂任务。

**（三）受控改稿。** 所有手稿改动先展示 diff，确认后才写入磁盘；比“Agent 直接重写整章”更容易发现人设漂移、伏笔丢失与未经授权的改写。

**（四）自带模型。** 用户配置模型服务，按 Agent 或任务切模型与思考强度；因此模型费用、限流、内容政策与数据是否出本机取决于所接服务，而不是仓库本身。

## 使用前需要注意

- **⚠️ 许可不是标准开源**：README 明示 source-available，package.json 指向自定义 LICENSE，shields 无法识别；二次分发、商用、托管服务或修改源码前必须逐条读许可证，不能按 MIT 假设。
- **⚠️ AI 写作的版权与署名**：生成/改写文本可能受训练数据版权、平台 AI 内容规则与出版/投稿规范约束；AI 参与程度应按要求披露，作者需对事实、引用与最终文本负责。
- **⚠️ 本地优先 ≠ 数据不出本机**：调用外部模型时，上下文、素材、角色设定与手稿会发送给模型服务；敏感未发表作品应在模型服务与网络层做隐私确认。
- **⚠️ 安装包与供应链**：Release 资产多为约 **90–135 MB**，下载量仅十位数；开源仓库近期迭代快（16 个 open Issue），应核对签名/哈希、备份作品并固定版本。
- **⚠️ 未实测**：未安装桌面应用、未接模型、未验证 diff 审阅、工具调用权限与自动保存行为。

## 什么时候会再看

- 需要长篇小说/非虚构项目的“角色、情节、大纲、正文与素材库”一体化写作工程时。
- 想参考 Agent 改稿前强制 diff、按写作阶段切换上下文、素材/技能库按作品绑定的产品设计时。
- 对比通用写作 Agent（如 research-workbench）与本地桌面写作工作台时。

## 相关笔记

- [research-workbench：本地离线的 AI 论文写作工作台](research-workbench-本地离线的AI论文写作工作台.md)
- [Obsidian Skills：Obsidian 官方 Agent 技能集](obsidian-skills-Obsidian官方Agent技能集.md)
- [返回 GitHub 项目收藏索引](README.md)
- [ElyOffice：用 Rust 与 GPUI 写的离线优先七合一办公套件](ElyOffice-用Rust与GPUI写的离线优先七合一办公套件.md)——那篇是离线优先的通用办公套件（文档/表格/PDF/邮件等），本篇是本地优先的 AI 写作工作台；可对照「通用本地办公」与「AI 辅助写作 Harness」。

## 参考来源

- [swjybky/deepwrite（GitHub）](https://github.com/swjybky/deepwrite)
- [项目 README](https://github.com/swjybky/deepwrite/blob/main/README.md)
- [ungh.cc 仓库元数据](https://ungh.cc/repos/swjybky/deepwrite)

> 核验说明：以上基于 2026-12-29 的 README、package.json、Release 与仓库元数据快照；未安装、未接模型、未验证任何写作或磁盘写入行为。
