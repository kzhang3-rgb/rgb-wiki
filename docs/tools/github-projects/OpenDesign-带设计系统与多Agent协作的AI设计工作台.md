# OpenDesign：带设计系统、模板、插件与多 Agent 协作的 AI 设计工作台

> 体量很大的“本地优先”AI 设计工作区：让已安装的代码 Agent 调用设计技能与设计系统，在受沙箱保护的预览里流式产出网站、App、仪表盘、幻灯片、图片和视频。仓库很热、模块很全，但 README 顶部满是 Cloud、套餐与推广链接，桌面包已达数百 MB 且最新为 beta。

- 状态：草稿
- 最近核验：2026-12-29（读 `main` 分支 `README.md` 前段/标题、`package.json`、ungh 文件清单（14,324 项）、Release 与元数据；**未下载桌面端、未打开云服务、未运行任何设计任务**）
- 适用范围：README 主打桌面端（beta）与 OpenDesign Cloud；本地运行依赖用户已安装的代码 Agent CLI、设计技能与可用的模型/API

## 核心结论

- **它是什么**：`nexu-io/open-design`（OpenDesign）自述为“第 1 个协作式 AI 设计 Agent 工作区”，定位 local-first、开源；用已安装的 code-agent CLI 驱动设计技能（skills）与设计系统（design systems），把产物流式推入受沙箱保护的预览。
- **能做的东西**：README 把产品范围分为 Studio、Web/桌面/移动原型、实时仪表盘、杂志风演示文稿/周报/路演、图片（`gpt-image-2`、ImageRouter、自定义 API）、OpenMotion 视频，以及 3D/游戏等展示；仓库内有大量 `design-systems/`、`design-templates/`、`plugins/`、`skills/` 与 `prompt-templates/`。
- **体量与热度**：ungh **113,756 Star / 12,705 Fork / 313 关注**；shields **114k / 13k Fork / 570 open Issue / 441 contributors / Apache-2.0**；创建 2026-04-28，2026-12-28 仍有推送；**14,324 项文件**（`.ts` 4,228、`.html` 2,494、`.md` 2,398、`.tsx` 1,180），`apps/` 4,642、`design-systems/` 4,015、`plugins/` 2,191。
- **版本与发布**：`package.json` 版本 **0.27.4**、`private: true`、Apache-2.0、ESM，bin 为 `od`；ungh 展示 30 个 Release（截断），最新 `desktop-next-v1.0.0-beta.4`（2026-12-27，prerelease），附件约 **135.5 MB / 144.6 MB / 395.1 MB**；beta.3、beta.2 在 12-25/26 连续发布。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [nexu-io/open-design](https://github.com/nexu-io/open-design) |
| GitHub 描述 | The 1st Collaborative AI Design Agent Workspace. Local-first and open source. Create motion, prototypes, websites, apps, dashboards, presentations, images, and videos with your team and AI agents. |
| 许可 | **Apache-2.0**（根目录 `LICENSE`；`package.json` 声明一致） |
| 主语言 | TypeScript / React（`.ts` 4,228、`.tsx` 1,180；shields 顶层语言 71.9%） |
| 统计（ungh） | **113,756 Star / 12,705 Fork / 313 关注**；shields：**114k Star / 13k Fork / 570 open Issue / 441 contributors** |
| 创建 / 更新 / 推送 | **2026-04-28T04:25:20Z / 2026-12-28T03:58:17Z / 2026-12-28T03:58:34Z** |
| 默认分支 / Release | `main`；**30 个 Release（ungh 截断）**，最新 `desktop-next-v1.0.0-beta.4` 为 prerelease（2026-12-27） |
| 文件清单 | **14,324 项（ungh 下界）**：`apps/`（4,642）、`design-systems/`（4,015）、`plugins/`（2,191）、`design-templates/`（754）、`packages/`（518）、`skills/`（456）、`e2e/`（394）、`docs/`（342）、`tools/`（298） |
| 包信息 | `open-design` 0.27.4；private；ESM；`bin.od`；devDependencies 含 `@open-design/*` 工具、`tsx`、`yaml` 等 |

## 功能与形态

**（一）Agent 驱动的设计工作台。** `package.json` 描述：探测本机已安装的 code-agent CLI，运行 design skills + design systems，把产物流式输出到沙箱预览。工作区把“团队协作、交换反馈、多轮迭代”与“原型/仪表盘/幻灯片/图片/视频”放在同一项目里，区别于单次生成图片或网页的对话工具。

**（二）设计系统与模板资产库。** `design-systems/` 与 `design-templates/` 是仓库最大的两部分之一，提供可复用视觉语言、组件与场景模板；`plugins/`、`skills/`、`prompt-templates/` 定义扩展与 Agent 能力包，`e2e/` 与 `specs/` 提供验证与规格。具体每个设计系统是否可直接商用，需要逐项核对其来源与许可，Apache-2.0 只覆盖仓库原创部分。

**（三）多种产物格式。** README 展示原型、实时产品页面/仪表盘、杂志风 deck、图片生成和 OpenMotion 视频；`images — gpt-image-2, ImageRouter, custom API` 表明图像功能依赖外部模型供应商。生成式视频/图片涉及云端额度、定价与内容政策，不是纯本地免费能力。

**（四）桌面端与云端两条交付。** 桌面端 `desktop-next` 处于 1.0.0 beta 阶段，附件 135–395 MB；README 顶部同时推广 OpenDesign Cloud（浏览器直接用）、订阅套餐、Seedance 2.6 限时折扣、年度套餐优惠与 OpenDesign Go 额度。仓库开源不等于云服务/模型调用免费。

## 使用前需要注意

- **⚠️ 强商业化与推广内容**：README 前部大量 Cloud、pricing、限时活动与带 UTM 的推广链接，并标注“100K stars”促销；应区分开源代码、付费云服务、模型额度与推荐营销，不要默认所有展示功能都本地可用或免费。
- **⚠️ 多供应商与密钥风险**：生成图片/视频、调用远程模型或 code-agent CLI 需要 API Key、账号或额度；把本地项目交给 Agent 与云预览可能上传源代码、设计稿、素材与提示词，涉及客户素材时先确认数据边界。
- **⚠️ 沙箱预览不是绝对安全**：项目描述称“sandboxed preview”，但生成产物可包含 HTML/JS、依赖与外链；预览、导出、再分享前仍要审查内容与隔离策略，不能把“沙箱”当作免审。
- **⚠️ 高频迭代与 beta**：创建不到 9 个月已 14k 文件、441 贡献者、30+ Release、桌面端仍在 1.0.0-beta；文件/进程/依赖面大，安装与升级前核对签名、权限与磁盘/内存开销。
- **⚠️ 资产许可与原创归属**：大量 design-systems/plugins/templates 来自社区，需逐项确认许可与归属；README 的“开源”不等于可任意商用全部模板、图标、字体或生成内容。
- **⚠️ 未实测**：未下载桌面端、未运行 `od`、未连接到任何 Agent/模型，也未验证其产物质量、沙箱隔离、协作功能或云套餐。

## 什么时候会再看

- 需要“设计系统 + 代码 Agent + 原型/幻灯片/图片/视频”统一工作区，或对比 Lovable/v0 类产品的开源/本地方案时。
- 研究如何把一个本地设计应用拆成多 App、设计系统、插件、技能、模板与 e2e 工程时。
- 评估 AI 设计工具的云/本地边界、供应商绑定、推广风险和团队协作流程时。

## 相关笔记

- [返回 GitHub 项目收藏索引](README.md)

## 参考来源

- [nexu-io/open-design（GitHub）](https://github.com/nexu-io/open-design)
- [项目 README](https://github.com/nexu-io/open-design/blob/main/README.md)
- [项目官网](https://open-design.ai/)
- [ungh.cc 仓库元数据](https://ungh.cc/repos/nexu-io/open-design)

> 核验说明：以上基于 2026-12-29 的 README、package.json、Release 与 ungh / shields 快照；未下载或运行，功能、沙箱、数据流与套餐条款均未独立验证。
