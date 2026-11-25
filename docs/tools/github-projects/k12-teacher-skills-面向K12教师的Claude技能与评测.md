# k12-teacher-skills：面向 K-12 教师的 Claude 技能与评测

> 记录 Anthropic 官方发布的"**四个 K-12 教师技能 + 评测框架**"做法——备课、分层、授课准备、理解检查各一个技能，也记下三个使用前要点：**完整效果依赖 Learning Commons 知识图谱连接器**、**标准对齐以美国各州为准**、以及**产出的是教学草稿、需教师自行复核**。

- 状态：草稿
- 最近核验：2026-11-24（阅读 `main` 分支 `README.md`、根 `LICENSE`（Apache-2.0 全文 11,357 字节 / 202 行）、文件清单（71 项）、`plugin/skills/*` 与 `evals/` 结构、ungh.cc / shields.io 元数据；**未 clone、未安装插件、未运行任何技能或评测**）
- 适用范围：**Claude for Teachers**（账号内置，无需安装）；在**其它环境**（如 Claude Code）可手动加载插件 / 技能，但**完整效果依赖 Learning Commons 知识图谱连接器**

## 核心结论

**项目自述（事实）**：描述为 `Skills and eval rubrics for K-12 teachers, co-developed with Learning Commons`，README 自述是 `Claude for Teachers` 所包含技能的**源码与评测框架**。一句话——**面向 K-12 教师的官方 Agent 技能包 + 配套评测标尺**。

**四个最该记住的点：**

1. **共四个技能，各管一件事**：`k12-lesson-plan-creation`（生成课堂可用、对齐标准的教案，可选对齐教师既有课程）、`k12-lesson-differentiation`（把既有课程改成分层版：低于 / 达到 / 高于熟练度三档，保持核心内容一致）、`k12-lesson-prep`（已有课程的备课伙伴，陪教师走一遍关键学生任务并留一份"仅教师可见"的备课笔记）、`k12-check-for-understanding`（为数学标准做 1–3 题的形成性小测，干扰项取自**有据可查的常见误解**，并给出把每种回答路由到下一步的教师指南）。
2. **分为"技能"与"评测"两部分**：`plugin/` 是打包成插件的主技能内容（并含供教师启用的第三方 MCP 服务器），`evals/` 是评测框架与**rubric CSV**（按 ELA / math / science / social studies 分科）。
3. **由 Anthropic 与 Learning Commons 共同开发**：材料**面向对齐学术标准**，期望用好 **Learning Commons 知识图谱连接器**（覆盖美国 50 州学术标准及其进阶关系）；README 明说**若你的环境没有这些工具，需自行改造技能**。
4. **两条使用路径**：有 `Claude for Teachers` 账号则**已内置、无需安装**；其它环境在 Claude Code 里用 `claude plugin marketplace add` + `claude plugin install` 手动装。

**我的判断（未经实测）**：这是**教育垂类里较规范的官方技能包**——**把"技能"和"评测 rubric"一起开源**，是它与多数"提示词合集"拉开差距之处。但要留意：它的**完整能力绑定在 Learning Commons 知识图谱连接器上**，脱离该连接器（以及美国各州标准体系）后**技能需自行改造**，中文 / 非美课标场景适用性有限；其产出本质是**教学草稿**，**任何教案 / 小测都应经教师复核后再进课堂**，不能把 AI 输出当成已认证的课程材料。所有功能描述**均照录 README，我未 clone、未安装、未运行**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [anthropics/k12-teacher-skills](https://github.com/anthropics/k12-teacher-skills) |
| 描述 | `Skills and eval rubrics for K-12 teachers, co-developed with Learning Commons` |
| 许可证 | **Apache-2.0**（根 `LICENSE`，全文 11,357 字节 / 202 行）；另有根 `NOTICE`，且各技能目录内另附 `LICENSE` / `NOTICE` |
| 主语言 | **Python 91.6%**（shields.io `languages/top`，2026-11-24）；文件构成 71 项中 `.md` 33、`.csv` 9、`.py` 8、`.json` 5 |
| 技术栈 | **Markdown 技能定义（`SKILL.md`）+ Python 脚本**（`render_all.sh` / `render_documents.py` / `render_lesson_docx.py` / `render_lesson_html.py`，用于渲染 docx / HTML）+ **Claude 插件格式**（`.claude-plugin/plugin.json`、`.mcp.json`） |
| 关注度 | **641 Star / 113 Fork / 13 关注**（ungh.cc，2026-11-24）；shields 报 644 Star、113 Fork |
| 开放 Issue / 贡献者 | **2 开放 Issue**、**2 贡献者**（shields.io，2026-11-24） |
| 维护状态 | **2026-07-10 创建**；`pushedAt` 2026-11-21、`updatedAt` 2026-11-23（ungh）；`last-commit` 徽章 "october" |
| 默认分支 | `main` |
| 发行版 | **0 Release**（ungh 返回空）；经 Claude 插件市场 / 目录分发 |
| 体积 | **71 文件**（ungh 文件清单，属下界）；顶层含 `README.md` / `LICENSE` / `NOTICE` / `CONTRIBUTING.md` / `SECURITY.md` / `CODE_OF_CONDUCT.md` / `CLA.md` |

## 使用前需要注意

- **⚠️ 完整效果依赖外部连接器**：技能是**为 Learning Commons 知识图谱连接器（覆盖美国 50 州学术标准）写的**；README 明说**若环境没有这些工具需自行改造技能**。脱离该连接器，标准对齐能力会大打折扣。
- **⚠️ 标准对齐以美国 K-12 为准**：技能与评测 rubric 围绕**美国各州标准与 ELA / math / science / social studies 分科**设计；**中文课标 / 其它国家课程体系需自行适配**，不能直接套用。
- **⚠️ 产出是教学草稿，必须人工复核**：教案、分层、小测均由模型生成，**正确性、课标对齐与适龄性都要教师亲自核对**后再进课堂；不要把它当成"已认证课程材料"。
- **⚠️ 依赖 Claude 生态与账号**：完整能力来自 **`Claude for Teachers`**（账号内置）；在其它环境虽可手动安装插件，但**能否用上全部技能与连接器取决于你的 Claude 环境**。
- **⚠️ 贡献需签 CLA**：仓库含 `CLA.md` 与 `.github/workflows/cla.yaml`，**提交贡献需签署贡献者许可协议**。

## 什么时候会再看

- 想参考"**技能 + 评测 rubric 一起开源**"这种更严谨的技能库组织方式时
- 要为自己的教育 / 培训场景**借鉴备课、分层、形成性评价**这几类工作流时
- 想对照其它技能库的授权与结构时（见"相关笔记"）

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [z-skills](z-skills-一组可复用的中文Agent技能库.md)：同为"**技能合集 + 内置评测**"的组织方式——那条是**中文通用工作流、无统一根许可证**，本篇是**美国 K-12 教育垂类的官方技能包（Apache-2.0）**，可对照两种技能库在"授权与垂类"上的差别。
- [cn-math-taxonomy](cn-math-taxonomy-对齐课标的中小学知识图谱与前置诊断.md)：同样面向**中小学教育 + 课程标准 + 知识图谱**，可对照"美国各州标准"与"中国课标"两条教育知识组织路径。

## 参考来源

- GitHub 仓库：<https://github.com/anthropics/k12-teacher-skills>
- README：<https://github.com/anthropics/k12-teacher-skills/blob/main/README.md>
- Claude for Teachers：<https://claude.com/solutions/teachers>
- Learning Commons 知识图谱连接器：<https://claude.com/connectors/learning-commons-knowledge-graph>
- 元数据来源：ungh.cc（`repos` / `files`）与 shields.io 徽章，均于 2026-11-24 核验；许可证原文取自 `raw.githubusercontent.com` 根 `LICENSE`
