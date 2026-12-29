# XianyuAutoAgent：闲鱼智能客服机器人与多专家议价系统

> 闲鱼 7×24 AI 值守：按意图把回复路由给议价/技术/客服专家，使用对话历史与阶梯降价策略，GPL-3.0、1 万★。它是典型的平台账号自动化/自动客服项目，本笔记只记元数据、结构与风险，不写部署、Cookie 获取、运行或提示词步骤。

- 状态：草稿
- 最近核验：2026-12-29（读 `main` 分支 `README.md`（4,144 字符）、ungh 文件清单（65 项）、元数据；**未克隆、未安装、未配置模型 Key 或 Cookie、未运行机器人、未发送任何消息**）
- 分类：敏感类别（平台账号自动化 / 自动客服与议价）；仅记录元数据、结构与风险

## 核心结论

- **它是什么**：`shaxiu/XianyuAutoAgent`（Xianyu AutoAgent）自称“专为闲鱼平台打造的 AI 值守解决方案”，实现 7×24 小时自动化值守，支持多专家协同决策、智能议价和上下文感知对话。
- **机制（README 自述）**：上下文感知——轻量级会话历史存储，把完整对话历史作为 LLM 上下文；专家路由——LLM prompt + 规则路由，基于提示工程的意图识别把议价/技术/客服等场景分发给不同专家 Agent；议价系统支持阶梯降价策略；技术支持整合网络搜索；运维仅基础日志。
- **规划与未实现**：README 业务功能矩阵把情感分析增强、市场比价、RAG 知识库增强、钉钉集成、Web 管理界面列为“规划中”；不能把规划当现有功能。
- **热度与工程**：ungh **10,149 Star / 1,755 Fork / 50 关注**；shields **10k Star / 1.8k Fork / 40 open Issue / 3 contributors / GPL-3.0 / 顶层语言 97.9% / last_commit=june**；创建 2025-03-14，2026-12-28 元数据更新、最后推送 2026-06-10；**65 项文件**（`.png` 42、`.py` 6、无扩展名 5、`.jpg` 5、`.txt` 5、`.md` 1、`.yml` 1），`images/` 47、根 12、`prompts/` 4、`utils/` 2；**0 Release**；有 `LICENSE`（GPL-3.0）与 `requirements.txt`，无独立 docs 目录。
- **环境与配置形态**：README 写 Python 3.8+、默认模型为通义千问、通过模型 API Key/Base URL/模型名配置；登录态以闲鱼网页端 Cookie 字符串提供（本笔记不复述获取方式）；使用 `prompts/` 下分类/价格/技术/默认四个提示词文件；可选模拟人工打字延迟与人工接管切换关键词；无 Web 后台（README 仅展示终端/聊天与后台日志截图）。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [shaxiu/XianyuAutoAgent](https://github.com/shaxiu/XianyuAutoAgent) |
| GitHub 描述 | 智能闲鱼客服机器人系统：专为闲鱼平台打造的 AI 值守解决方案，7×24 小时自动化值守，多专家协同决策、智能议价和上下文感知对话 |
| 许可 | **GPL-3.0**（根 `LICENSE`、README 徽章一致；分发修改版需 copyleft 合规） |
| 主语言 | Python（`.py` 6；shields 顶层语言 97.9%）；其余多为图片截图（`.png` 42、`.jpg` 5） |
| 统计（ungh） | **10,149 Star / 1,755 Fork / 50 关注**；shields：**10k Star / 1.8k Fork / 40 open Issue / 3 contributors** |
| 创建 / 更新 / 推送 | **2025-03-14T18:22:25Z / 2026-12-28T15:44:14Z / 2026-06-10T00:01:09Z** |
| 默认分支 / Release | `main`；**0 Release** |
| 文件清单 | **65 项（ungh 下界）**：`images/`（47）、根 12、`prompts/`（4）、`utils/`（2）；`.py` 6、`.md` 1、`.txt` 5、无扩展名 5、`.yml` 1 |
| 文档/清单 | `README.md` 4,144 字符；`LICENSE`；`requirements.txt`；飞书“保姆级教学文档”外链；README 内有“注意事项/交流群/寻找机会/请喝咖啡/Star 趋势”等章节 |

## 功能与形态

**（一）LLM 客服与专家路由。** 用提示词分类意图，再分发给价格/技术/默认专家；议价专家按阶梯降价策略回复砍价，技术专家整合网络搜索回答产品问题；支持对话历史记忆、可选模拟人工打字延迟、关键词切回人工接管。未提供独立 Web 管理界面，依赖终端运行与日志观察（README 截图展示对话与日志）。

**（二）模型与登录态。** Python 3.8+；默认使用通义千问（DashScope/OpenAI 兼容？README 只写模型地址/名称/API Key 配置，未在此展开）；运行需闲鱼网页端 Cookie（自动回复的账号登录态）与可调用 LLM 的 API Key；Cookie 与模型 Key 属于高敏凭据，均放在本地环境配置；本项目不做多账号 Web 池。

**（三）业务边界。** README 只声称自动回复、上下文、议价、网络搜索与基础日志；“自动发货/订单管理/多账号/后台 UI/通知渠道”不在已实现矩阵内；规划项（情感分析、市场比价、RAG、钉钉、Web 管理）尚未实现。第三方项目 `cv-cat/XianYuApis` 被列为参考。

## 使用前需要注意

- **⚠️ 平台规则与账号风险**：让 LLM 以登录态长期自动值守并自动议价/回复，属于账号自动化，可能违反闲鱼规则、触发风控/封号或消费者权益争议；本笔记不提供任何运行、Cookie 获取、提示词或规避风控步骤。
- **⚠️ 自动承诺与议价风险**：阶梯降价、商品描述、发货/售后承诺均由模型生成，可能幻觉、口径不一致、被买家诱导作出超范围承诺；真实交易/资金/售后责任仍在账号所有者，应设置人工接管与审核。
- **⚠️ 凭据与模型数据外发**：闲鱼 Cookie 可完全接管账号；模型 API Key 可能产生费用；对话内容（含买家个人信息、地址/订单讨论）会发给模型供应商与搜索服务，需评估隐私与合规，禁止把 Cookie/Key 上传到 Git、截图或 issue。
- **⚠️ 维护停滞与单薄工程**：最后推送 2026-06-10，核验时已约 6.5 个月未更新；3 位贡献者、40 open Issue、0 Release、仅 6 个 Python 文件、无测试/CI 证据；依赖的闲鱼网页接口或模型接口变化可能令其失效。
- **⚠️ 规划 ≠ 功能**：README 的 Web 后台、钉钉、RAG、市场比价、情感分析均在“规划中”；README 还含赞助/交流群/求职与 Star 趋势等营销内容，不是技术特性。
- **⚠️ 未实测**：未安装、未配置任何 Key/Cookie、未运行或验证回复质量、议价、人工接管、搜索或风控表现；以上仅依据 README 与文件结构。

## 什么时候会再看

- 研究“提示词意图路由 + 多专家 Agent + 阶梯议价 + 人工接管关键词”的客服机器人教学方法时。
- 对比闲鱼自动化方案（ai-goofish-monitor 偏监控抓取、xianyu-auto-reply-fix 偏多账号 Web 管理系统）时。
- 评估自动客服的承诺/议价风险、Cookie 凭据与平台规则时。

## 相关笔记

- [返回 GitHub 项目收藏索引](README.md)
- [ai-goofish-monitor：Playwright 与 AI 驱动的闲鱼多任务商品监控系统](ai-goofish-monitor-Playwright与AI驱动的闲鱼多任务商品监控系统.md)
- [xianyu-auto-reply-fix：多账号闲鱼客服自动回复与自动发货管理系统](xianyu-auto-reply-fix-多账号闲鱼客服自动回复与自动发货管理系统.md)

## 参考来源

- [shaxiu/XianyuAutoAgent（GitHub）](https://github.com/shaxiu/XianyuAutoAgent)
- [项目 README](https://github.com/shaxiu/XianyuAutoAgent/blob/main/README.md)
- [ungh.cc 仓库元数据](https://ungh.cc/repos/shaxiu/XianyuAutoAgent)

> 核验说明：以上基于 2026-12-29 的 README、文件清单、Release 与 ungh / shields 快照；未安装运行、未发送任何消息，亦未记录部署、Cookie 获取或运行步骤。
