# help-you-find-job：面向中国求职者的 AI 求职助手

> 记录这个用 **Python + Streamlit + LangChain + DrissionPage + RAG + LLM** 串起"**用户画像 → 职业规划 → 岗位采集 → 人岗匹配 → 数据可视化**"全流程的求职助手；也记下三个使用前要点：**Apache-2.0**、**爬虫用自动化浏览器抓取招聘网站（官方自述有账号限制/封禁风险）**、以及**需自备 LLM 与 Embedding 的 API Key、依赖体量较大（自述约 2 GB）**。

- 状态：草稿
- 最近核验：2026-11-24（阅读 `main` 分支 `README.md`（约 34 KB）、根 `LICENSE`（Apache-2.0 全文 11,357 字节）、文件清单（68 项）、ungh.cc / shields.io 元数据；**未 clone、未 `pip install -r requirements.txt`、未运行 Streamlit、未采集任何岗位、未调用任何模型 API**）
- 适用范围：**网页应用**（Streamlit，本地或线上 demo 均可）；爬虫功能**必须本地运行**（依赖本地浏览器与 DrissionPage）；需 **Python 3** 环境

## 核心结论

**项目自述（事实）**：仓库描述为 `适合中国求职者的 AI 求职助手，基于 LangChain、DrissonPage、RAG、LLM 、Streamlit 等技术，纯 Python 项目，支持简历分析、职业规划、BOSS 直聘岗位采集、AI 人岗匹配、岗位打分与数据可视化，帮助求职者高效搜索、筛选和分析招聘岗位。`。README 自述目标是构建"用户画像—职业规划—岗位采集—人岗匹配—数据分析"一体化的 AI 求职助手，并称本项目是"目前检索到的较少见的覆盖完整流程的 Python 项目"。

**四个最该记住的点：**

1. **五个子系统串成一条链**：用户画像生成 → AI 职业规划助手 → 招聘岗位自动采集 → 人岗智能匹配评分 → 岗位数据可视化；以"用户画像"为核心、岗位采集为数据基础、LLM 做语义匹配、可视化形成闭环。
2. **界面是四个 Streamlit 页面**：`main.py`（工作喵：简历上传 / 偏好问答 / 画像与报告）、`pages/page_1.py`（爬虫喵：检索与采集）、`page_2.py`（分析喵：上传岗位与画像，普通 / RAG 两种打分模式）、`page_3.py`（工具喵：合并、可视化、单 / 全岗位分析）；README 提供了线上 demo 地址。
3. **抓取招聘网站靠自动化浏览器**：岗位采集用 **DrissionPage** 驱动本地浏览器完成登录与爬取，采集字段含公司、薪资、地址、学历、JD、投递网址、HR 活跃时间等；README 坦承"可能存在账号限制或封禁风险"，故**默认单线程**并建议控制采集频率。
4. **省 Token 的做法是"画像摘要 + RAG 分阶段"**：先用 LLM 把简历提炼成结构化画像，后续评分不再反复发送完整简历；RAG 模式先从岗位里检索出相关性最高的 50 条再交给 LLM 打分，岗位数量远大于 50 时才建议开启。

**我的判断（未经实测）**：这是一条"**把 LLM / RAG 用在垂直工作流**"的务实路线——用 Streamlit 快速搭出可观察、可下载每一步中间结果（画像、检索词、报告、评分 JSON/Excel）的工具，方向清晰。要留意三点：**爬虫抓招聘平台可能触及平台服务条款**（README 自述有封禁风险，采集结果里含 HR 活跃时间等字段）；**能力完全取决于你自备的模型 Key**（画像/报告用较新模型，RAG 还需一个可用的向量化 API）；以及**这是单人项目**（约 97★、**1 贡献者、0 开放 Issue**）。所有功能与描述**均照录 README，我未安装、未运行**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [zhishabai-web/help-you-find-job](https://github.com/zhishabai-web/help-you-find-job) |
| 描述 | `适合中国求职者的 AI 求职助手，基于 LangChain、DrissonPage、RAG、LLM 、Streamlit 等技术，纯 Python 项目，支持简历分析、职业规划、BOSS 直聘岗位采集、AI 人岗匹配、岗位打分与数据可视化，帮助求职者高效搜索、筛选和分析招聘岗位。` |
| 线上 demo | <https://app-you-find-job-sszicd3jn6vphnuuhtm84a.streamlit.app/>（README 给出；线上不支持 OCR 与爬虫功能） |
| 许可证 | **Apache-2.0**（根 `LICENSE`，Apache License 2.0 全文 11,357 字节） |
| 主语言 | **Python 100.0%**（shields.io `languages/top`，2026-11-24）；文件构成 68 项中 `.png` 54、`.py` 8、`.md` 1、`.txt` 1、`.ttc` 1、`.jpg` 1 |
| 技术栈 | **Python + Streamlit**（界面）· **LangChain**（LLM/RAG 编排）· **DrissionPage**（浏览器自动化爬虫）· **Pandas / NumPy** 数据处理 · **Matplotlib / Seaborn** 可视化 · **PyMuPDF** 提取 PDF 文本 + 可选 **EasyOCR** 识别扫描件 |
| 关注度 | **97 Star / 4 Fork / 0 关注**（ungh.cc，2026-11-24）；shields 报 97 Star / 4 Fork |
| 开放 Issue / 贡献者 | **0 开放 Issue**、**1 贡献者**（shields.io，2026-11-24） |
| 维护状态 | **2026-07-20 创建**；`pushedAt` 2026-10-03、`updatedAt` 2026-11-24（ungh）；`last-commit` 徽章 "october" |
| 默认分支 | `main` |
| 发行版 | **0 Release**（ungh 无 Release 记录） |
| 体积 | **68 文件**（ungh 文件清单）。顶层含 `main.py`、`requirements.txt`、`msyh.ttc`（字体）、`resume_portrait_keywords_ai.py` / `scores_info.py` / `scrapy_info.py` / `tools_info.py`，以及 `assets/`（截图）、`pages/` 子目录 |

## 使用前需要注意

- **⚠️ 爬虫抓招聘平台，存在账号与合规风险**：README 自述自动化采集"可能存在账号限制或封禁风险"，建议单线程、控制频率；**采集招聘网站数据是否符合其服务条款、是否能用于你想要的用途，由使用者自行判断**，本笔记不对用途合规性背书。
- **⚠️ 能力完全依赖你自备的模型 API**：简历精炼、画像生成、报告、岗位打分、聊天都需在侧边栏填写 LLM 的 Key 与 URL；RAG 模式还需额外的向量（Embedding）API。**你的简历与岗位内容会发送给所选模型服务**，隐私/合规需自评。
- **⚠️ 依赖体量较大、安装慢**：README 自述 `requirements.txt` 第三方库约 **2 GB**、下载慢；若只用爬虫，可只装 DrissionPage 与 Streamlit 并单独运行 `page_1.py`。
- **⚠️ 线上 demo 功能不全**：官方 demo 环境**不支持 OCR**、**爬虫不可用**（爬虫需本地浏览器），线上只能体验画像/评分等文本类功能。
- **⚠️ OCR 默认关闭**：默认只提取 PDF 文本块；要识别扫描件（图片型简历）需手动改注释、装 EasyOCR 并改函数调用，属**手改源码**的操作。
- **⚠️ 单人项目、无 Release**：约 97★、**1 贡献者、0 开放 Issue、0 Release**，近期 `pushedAt` 停在 2026-10-03，长期维护无承诺。

## 什么时候会再看

- 想找一个"**能从简历一路走到岗位打分与可视化**"的完整 AI 求职流水线参考实现时
- 想参考"**LLM 画像摘要 + RAG 先检索后打分**"这种降 Token 成本的做法时
- 想对照"**脚本自动化 + Agent 工作流**"等其它求职/效率落地路径时（见"相关笔记"）

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [computer-repair-skill](computer-repair-skill-让Agent当电脑维修助手的技能包.md)：两者都是"**用 LLM 解决某个垂直场景**"的项目——本篇是带 GUI 的 **Streamlit 应用**（求职），那是面向编码 Agent 的 **Skill 包**（电脑维修），可对照"**应用形态**"与"**Agent 技能形态**"两条路线。
- [jobflow-for-codex](jobflow-for-codex-面向Codex的本地求职工作流.md)：同为"**面向求职的本地工作流**"，可对照"**Python/Streamlit 全流程应用**"与"**编码 Agent 工作流**"两种实现。

## 参考来源

- GitHub 仓库：<https://github.com/zhishabai-web/help-you-find-job>
- 线上 demo：<https://app-you-find-job-sszicd3jn6vphnuuhtm84a.streamlit.app/>
- 元数据来源：ungh.cc（`repos` / `files`）与 shields.io（`stars` / `forks` / `issues` / `contributors` / `license` / `languages/top` / `last-commit`）徽章，均于 2026-11-24 核验
- README 与 `LICENSE` 原文：`raw.githubusercontent.com/zhishabai-web/help-you-find-job/main/`（2026-11-24 读取）
