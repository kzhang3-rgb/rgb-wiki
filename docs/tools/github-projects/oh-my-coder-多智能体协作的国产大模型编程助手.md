# oh-my-coder：多智能体协作的国产大模型编程助手

> 记录这个主打"**31 个专业 Agent + 国产大模型 + 中文交互 + 免费开源**"的**多智能体协作编程框架**（CLI / Web / VS Code 三态，`pip install` 即用），也记下三个使用前要点：**README 内多处数量口径不一致（31 Agent / 12 家 / 7 模型混用）**、**代码推送停在 2026-09-24（`last-commit` 徽章 "september"）**、以及**"完全免费"仅指框架本体，模型侧仍需你自备各家 API Key**。

- 状态：草稿
- 最近核验：2026-11-24（阅读 `main` 分支 `README.md`、根 `LICENSE`（MIT，1,081 字节）、`pyproject.toml`、文件清单（732 项）与顶层结构、ungh.cc / shields.io 元数据、Release 列表；**未 clone、未 `pip install`、未运行、未接入任何模型、未执行任何任务**）
- 适用范围：**CLI + Web + VS Code 扩展**三态；运行需 **Python 3.9+**；需**自备国产大模型 API Key**（或本地 Ollama）

## 核心结论

**项目自述（事实）**：描述为 `Multi-Agent AI Coding Assistant - 支持 DeepSeek / GLM / MiMo 等 12+ 国产大模型，多智能体协作编程`。README 自称"**国产首个多 Agent 编程框架**"，核心卖点是**多智能体协作 + 国产模型直连 + 中文优先 + 零成本起步**。

**五个最该记住的点：**

1. **多 Agent 编排**：README 称内置 **31 个专业 Agent**，按"**构建 / 审查 / 领域 / 协调 / 安全**"等通道协作（如 Explore → Analyst → Planner → Architect → Executor → Verifier），并给出 mermaid 流程图。
2. **三态使用**：**CLI**（`omc run/explore/agents/…`）、**Web 界面**（`omc server start`，FastAPI + SSE）、**VS Code 扩展**（侧边栏任务 / 历史 / Agents 三视图）。
3. **国产模型优先**：宣称支持 **DeepSeek、智谱 GLM、Kimi、豆包、百川、通义、MiniMax、文心、混元** 等多家（`src/models/` 下有对应适配器），并有**三层模型路由**按任务类型挑性价比最高的模型；主推**免费的 GLM-4.7-Flash**。
4. **自进化 / 技能沉淀**：README 提到**自动 Skills 生成**（任务完成后按条件沉淀为 `SKILL.md`）、**分层记忆 / 决策记忆**（`omc agent decisions`）、**Quest Mode 异步自主编程**、以及**工作目录上下文感知**（`omc context scan/summary/browser`）。
5. **工程化配置**：`pyproject.toml` 显示 **Python ≥ 3.9**，依赖 FastAPI / uvicorn / pydantic / httpx / typer / redis / websockets；入口 `omc = "src.commands.cli:app"`；配置存 `~/.omc/config.json`；仓库带 **Dockerfile / mkdocs / pre-commit / ruff / black / pytest** 等工程配套。

**我的判断（未经实测）**：它是"**对标 oh-my-claudecode、面向国内开发者做国产模型替代**"的一条路线，把"多 Agent 编排 + 国产模型 + 中文 + 免费"四个卖点捆在一起，方向明确、上手门槛低（`pip install`）。但有三处需自行核实：**README 里的数量口径前后矛盾**（标题"31 个 Agent / 12 家大模型"，正文又出现"共 7 个模型 / 6 个生产就绪 / 12 个模型 / 31 Agents"等不同说法），**这些数字我未逐项验证**；**代码推送停在 2026-09-24**（`last-commit` 徽章 "september"，`pushedAt` 2026-09-24），虽 `updatedAt` 为 2026-11-21，但**是否仍在积极开发存疑**；**"完全免费"指的是框架本体**，实际调用模型要**自备各平台 API Key**，免额度由对应平台规则决定。所有功能与描述**均照录 README，我未 clone、未安装、未运行、未执行任何任务**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [vobc/oh-my-coder](https://github.com/vobc/oh-my-coder) |
| 描述 | `Multi-Agent AI Coding Assistant - 支持 DeepSeek / GLM / MiMo 等 12+ 国产大模型，多智能体协作编程` |
| 分发 | PyPI 包 `oh-my-coder`；README 另称提供 Docker 与 VS Code 扩展（VSIX / Marketplace） |
| 许可证 | **MIT**（根 `LICENSE`，1,081 字节；`pyproject.toml` 亦标 `MIT`） |
| 主语言 | **Python**（shields.io `languages/top`，2026-11-24）；文件构成 732 项中 `.py` 445、`.md` 113、`.tsx` 16、`.ts` 16、`.yml` 14 |
| 技术栈 | **Python 3.9+**（`pyproject.toml`：setuptools）；**FastAPI + uvicorn + pydantic + httpx + typer**（Web / CLI），依赖含 redis / websockets / jinja2；入口 `omc`；VS Code 扩展为 TypeScript；配置存 `~/.omc/config.json` |
| 关注度 | **201 Star / 34 Fork / 3 关注**（ungh.cc，2026-11-24）；shields 报 201 Star / 34 Fork |
| 开放 Issue / 贡献者 | **0 开放 Issue**、**2 贡献者**（shields.io，2026-11-24） |
| 维护状态 | **2026-04-04 创建**；`pushedAt` 2026-09-24、`updatedAt` 2026-11-21（ungh）；`last-commit` 徽章 "september" |
| 默认分支 | `main` |
| 发行版 | **1 Release**（`v0.2.0`，2026-04-29）；仓库 `pyproject.toml` 版本为 `0.3.0` |
| 体积 | **732 文件**（ungh 文件清单，属下界）；主体在 `tests/`（226）、`src/`（220）、`docs/`（127）；顶层含 `README.md` / `LICENSE` / `pyproject.toml` / `Dockerfile` / `mkdocs.yml` / `CONTRIBUTING.md` / `REPO_WIKI.md` |

## 使用前需要注意

- **⚠️ README 数量口径不一致**：同一篇 README 里对"Agent 数量 / 模型数量"给出**多种说法**（31 个 Agent、12 家模型、"共 7 个模型 / 6 个生产就绪"、"12 个模型（7 生产 + 5 Beta）"等），**我未逐项核实**，实际能力请以源码 / 运行结果为准。
- **⚠️ 更新疑似放缓**：`pushedAt` 停在 **2026-09-24**（`last-commit` 徽章 "september"），虽有 Issue 活动（`updatedAt` 2026-11-21），**是否仍在积极开发存疑**；**0 开放 Issue、2 贡献者**也说明社区兜底有限。
- **⚠️ "免费"只指本体**：调用国产模型**需自备各家 API Key**，免额度 / 计费由对应平台规则决定；README 中的价格 / 免费额度信息（注有"数据来源：2026-04-20"）**会变动，我未验证**。
- **⚠️ 会自动改你的代码 / 文件**：多 Agent 工作流会**生成、修改、清理**工作区文件（含 `omc clean --aggressive` 会**自动删除空文件**）；**在受版本控制的项目里使用并先备份**。
- **⚠️ 需要模型与网络**：除 Ollama 本地模型外，多数路径依赖**外部模型 API 与网络连通**；README 自称"无需翻墙"，但**连通性与稳定性未核验**。
- **⚠️ 功能描述未实测**：README、`pyproject.toml` 与 Release 说明里的能力**均照录，我未 clone、未安装、未运行、未执行任何任务**。

## 什么时候会再看

- 想找一个"**面向国产大模型、中文优先、可私有部署的多 Agent 编程框架**"（Claude Code / 国际工具的国产替代思路）时
- 想参考"**31 Agent 分通道编排 + 三层模型路由 + 技能自动沉淀（SKILL.md）**"的工程组织时
- 想对照其他"**编码 Agent / Agent 编排**"项目时（见"相关笔记"）

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [hypit](hypit-给AI编程智能体的克隆爆款视频工作流.md)：同为"**围绕编码 Agent / 技能**"的项目——oh-my-coder 是**自带多 Agent 与技能沉淀（SKILL.md）的编程框架**，hypit 是**装给 Agent 的视频技能**，可对照"**自建 Agent 框架**"与"**给 Agent 加技能**"两条路径。
- [OpenBitFun](OpenBitFun-Rust运行时与桌面端的智能体工作台.md)：同为"**多 Agent / 智能体工作台**"方向（都强调不止写代码的通用能力），可对照两者在**运行时语言**（Python vs Rust）与**形态**（CLI/Web/插件 vs Rust + Tauri 桌面）上的差异。
- [opencode](opencode-开源终端编码Agent.md)：同为**开源编码 Agent**，可对照"**终端编码 Agent**"与"**多 Agent 编排框架**"的定位区别。

## 参考来源

- GitHub 仓库：<https://github.com/vobc/oh-my-coder>
- README：<https://github.com/vobc/oh-my-coder/blob/main/README.md>
- 许可证：<https://github.com/vobc/oh-my-coder/blob/main/LICENSE>
- Releases：<https://github.com/vobc/oh-my-coder/releases>
- PyPI：<https://pypi.org/project/oh-my-coder/>
- 元数据来源：ungh.cc（`repos` / `releases` / `files`）与 shields.io 徽章，均于 2026-11-24 核验
