# Scrapling：把一个请求到整站爬取的链路收进一个 Python 库

> 一句话记住它的取舍：Scrapling 把**快速 HTTP 请求、隐身浏览器、解析提取、并发爬虫**四层塞进同一个 Python 库，既能在终端 `extract`、也能通过 MCP / Agent Skill 交给 AI Agent；三条关键点：**基础 `pip install scrapling` 只装解析器，抓取器与浏览器依赖要另装 extras 并执行 `scrapling install`**；**它自带 Cloudflare Turnstile/Interstitial 处理与大量反爬能力，README 明确限定"仅供教育与研究"、要求遵守当地法律与网站 ToS / robots.txt**；**自述性能与 92% 覆盖率为 README 口径，本笔记未复跑 benchmark**。本笔记未 clone、未运行、未复现。

- 状态：草稿
- 最近核验：2026-12-02（阅读 `main` 分支 `README.md`（37,807 字节）、文件清单（721 项，ungh 下界）、`LICENSE`、ungh.cc / shields.io 元数据；**未 clone、未 pip install、未抓取任何网页、未运行任何爬虫或 MCP 服务、未复现任何功能**）
- 适用范围：需要"单请求抓取 → 浏览器渲染 → 全站爬取 → 结构化导出"一条链的 Python 开发者；想把网页抓取能力以 **MCP / Agent Skill** 交给 Claude Code、Cursor 等 Agent 的用户；运行时 **Python 3.10+**，浏览器抓取需要额外下载 Chromium / Chrome 及系统依赖，另提供 Docker 镜像。

## 核心结论

**事实：**

- 官方描述（API 原文）：`🕷️ The BEST Web Scraping framework that handles everything from a single request to a full-scale crawl!`（原文另附 Discord 与 X 账号引导）。
- README 定位：`Effortless Web Scraping for the Modern Web`；正文称它是"a Python Web Scraping framework that brings **fast HTTP requests, stealth browsers, powerful parsing, and concurrent crawling** into one library"。
- 四类能力（README 分节）：**Fetch & interact**（HTTP、隐身浏览器、JS 渲染、Cloudflare Turnstile/Interstitial、持久会话、后台 API 捕获）；**Parse & extract**（CSS / XPath / 文本 / 正则、自适应元素追踪、相似元素匹配、Markdown 输出）；**Crawl & export**（并发爬虫、代理轮换、重试、AutoThrottle、暂停/恢复、流式、模板、JSON/JSONL/CSV/XML 导出）；**AI / 终端**（MCP 服务器、Agent Skill、CLI、交互式 shell）。
- 抓取器（README 原文）：`Fetcher` 可伪装浏览器 **TLS 指纹、headers 与 HTTP/3**；`StealthyFetcher` 用 Playwright 的 Chromium 或 Google Chrome 做完整浏览器自动化，自称可绕过 Cloudflare Turnstile/Interstitial；`FetcherSession` / `StealthySession` / `AsyncStealthySession` 管理 cookie 与状态。
- 进阶抓取：`ProxyRotator` 循环或自定义轮换、按请求覆盖代理；可按域名（含子域）封禁请求或启用约 **3,500 个广告/追踪域名**拦截；可选 **DoH（DNS-over-HTTPS）** 防 DNS 泄露；支持经 CDP 连接**远程浏览器**（`cdp_url`）或用 `SCRAPLING_EXECUTABLE_PATH` 指定自有 Chromium；`record_requests=True` 后可用 `session.network.search(...)` 回查后台 API 响应。
- 爬虫框架：Scrapy 风格 `Spider`（`start_urls`、异步 `parse`、`Request` / `Response`）、并发与分域限速、多会话路由（`sid`）、`crawldir` 断点续爬、`stream()` 流式产出、被拦检测与重试、`AutoThrottle`、可选 `robots_txt_obey`、开发模式响应缓存；内置 `CrawlSpider` / `SitemapSpider` / `XMLFeedSpider` / `CSVFeedSpider` / `ShopifySpider` 模板与独立 `LinkExtractor`。
- AI 能力：**MCP 服务器**（HTTP 请求、浏览器动作、截图、登录态、后台 API 响应；自称用多种方法减少送入模型的内容、拦截广告并防 Prompt-Injection）；**Agent Skill**（ZIP 随仓库 `agent-skill/` 发布）；`page.markdown()` 把任意页面转成清洗后的 LLM-ready Markdown，`ContentSpider` 可把整站抓成 Markdown 语料。
- CLI：`scrapling shell` 交互式 IPython 抓取 shell；`scrapling extract get|fetch <url> <out>` 支持 `--css-selector`、`--ai-targeted`、`.txt` / `.md` / `.html` 输出与 `--solve-cloudflare`。
- 安装与分发：**Python 3.10+**；基础包只有解析器，抓取器需 `pip install "scrapling[fetchers]"` 再跑 `scrapling install`；另有 `[ai]` / `[rag]` / `[shell]` / `[all]`；提供 Docker 镜像 `pyd4vinci/scrapling` 与 `ghcr.io/d4vinci/scrapling:latest`。
- README 自述指标：解析器文本提取 1.99 ms（对比 BS4+Lxml 1562.1 ms 等）；相似元素 / 文本搜索比 AutoScraper 快 5.47x；**92% 测试覆盖率、完整类型标注**，代码库随改动跑 PyRight / MyPy。
- 免责声明（README 原文）：库"provided for educational and research purposes only"，使用者需遵守当地与国际数据抓取及隐私法律，尊重网站 ToS 与 robots.txt。

**判断（未经实测）：**

- **"全链路一个库"是它的核心卖点**：从单页 HTTP 到整站爬虫、再到 Markdown 语料与 MCP，覆盖了通常要拼多个库（requests + Playwright + parsel + Scrapy）才能凑齐的工作流；代价是依赖面广、安装分层多，基础包与全功能包的体验差异明显。
- **反爬是能力也是合规风险**：Cloudflare 绕过、TLS 指纹伪装、代理轮换都面向"抓取受保护站点"；README 的免责声明把合规责任完全交给使用者，实际使用需先确认目标站点条款与当地法律。
- **0.x 版本、迭代快**：最新 `v0.5.1`（2026-11-04）、30 个 Release（达 ungh 上限），API 仍可能变动；README 反复强调 Agent Skill 与当前 API 对齐，反过来说明版本间存在差异，生产使用宜锁版本。
- **热度极高但 Issue 面很窄**：10.7 万 Star、56 贡献者、仅 4 个开放 Issue；更像"作者主导 + 社区贡献"的项目，不能把低 Issue 数直接当成质量结论。
- 可信度：README 结构完整、示例多，但性能数字均为作者自测口径，本文**未 clone、未安装、未运行**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [D4Vinci/Scrapling](https://github.com/D4Vinci/Scrapling) |
| 描述（API） | `🕷️ The BEST Web Scraping framework that handles everything from a single request to a full-scale crawl!`（原文另附 Discord / X 链接） |
| 许可证 | **BSD-3-Clause** |
| 主语言 | **Python 99.7%**（shields.io `languages/top`，2026-12-02） |
| 技术栈 | Python · HTTP 客户端（TLS 指纹伪装 / HTTP/3）· Playwright Chromium / Chrome · Scrapy 风格 Spider · SQLite/文件式断点 · MCP 服务器 · Docker（含浏览器） |
| 关注度 | **107405 Star / 11300 Fork / 358 关注**（ungh.cc，2026-12-02）；shields 报 **107k Star / 11k Fork** |
| 开放 Issue / 贡献者 | **4 开放 Issue**、**56 贡献者**（shields.io，2026-12-02） |
| 维护状态 | **2024-10-13 创建**；`pushedAt` 2026-12-01（ungh） |
| 默认分支 | `main` |
| 发行版 | **30 Release**（达 ungh 30 条上限，视为至少 30；最新 `v0.5.1` 2026-11-04） |
| 体积 | **721 文件**（ungh 文件清单，属下界）；顶层 `docs:460`、`tests:107`、`scrapling:63`、`agent-skill:27`、`images:19` |

## 功能与形态

- **抓取层**：`Fetcher`（快速 HTTP、TLS 指纹、HTTP/3）、`StealthyFetcher`（浏览器渲染 + Cloudflare 处理）、会话与异步会话、代理轮换、域名/广告拦截、DoH、CDP 远程浏览器。
- **解析层**：CSS / XPath / `find_all` / `find_by_text` / 正则；链式选择、父子兄弟导航、`find_similar` 相似元素；可脱离抓取单独用 `Selector` 解析 HTML。
- **爬虫层**：Scrapy 风格 Spider、并发与 AutoThrottle、多会话、断点续爬、流式输出、模板与 `LinkExtractor`、JSON/JSONL/CSV/XML 导出。
- **Agent 层**：MCP 服务器（浏览、动作、截图、登录态、后台 API 捕获）、Agent Skill ZIP、RAG 用 Markdown 输出。
- **终端层**：交互式 `scrapling shell` 与免写代码的 `scrapling extract`。
- **分发层**：PyPI 分层 extras、GitHub Releases、DockerHub / GHCR 镜像。

## 使用前需要注意

- **⚠️ 反爬能力伴随合规责任**：项目明确"仅供教育与研究"，并声明作者不对滥用负责；用 Cloudflare 绕过、指纹伪装或代理轮换抓取前，需自行确认目标站点 ToS、robots.txt 与当地法律。
- **⚠️ 基础安装不等于能抓网页**：`pip install scrapling` 只有解析器，`import scrapling.fetchers` 会报 `ModuleNotFoundError`；浏览器抓取还要 `scrapling install` 下载浏览器与系统依赖，Docker 镜像才开箱齐全。
- **⚠️ README 含大量第三方赞助商与代理广告**：页面上有多家代理 / 反爬服务商横幅与折扣链接，属赞助内容，不代表项目背书；使用第三方代理会把目标流量交给外部服务。
- **⚠️ 0.x 版本、接口与默认值可能变**：`v0.5.1`、30 个 Release，Agent Skill 与 API 强绑定，说明版本间存在差异；依赖前建议锁精确版本并核对对应文档。
- **⚠️ 性能与覆盖率均为 README 自述**：benchmark 由作者提供、未在本机复跑；"10x 更快 JSON 序列化""92% 覆盖率"等数字不宜直接用于选型结论。
- **⚠️ 本文未做任何实测**：**未 clone、未安装、未运行**，未验证反爬成功率、MCP 行为、Docker 镜像或任何性能数字。
- **⚠️ README 的封面、徽章、多语言入口与赞助商图片已改写为纯文本**：未嵌入任何图片。

## 什么时候会再看

- 需要在一套代码里同时做"HTTP 快抓 + JS 渲染 + 全站爬取 + 结构化导出"时。
- 想把网页抓取能力以 MCP / Agent Skill 接给编码 Agent 时。
- 想对比"自建抓取框架（Scrapling）"与"托管抓取 API（Firecrawl）"的成本与合规边界时。
- 需要评估反爬 / Cloudflare 处理的合法使用范围时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同为"给 LLM / Agent 喂网页"，形态是开源自建 vs 托管 API**：[firecrawl：把网站转成 LLM 可用数据的抓取 API](firecrawl-把网站转成LLM可用数据的抓取API.md)——那篇把 Search / Scrape / Crawl / Map 做成端点，主仓库 **AGPL-3.0** 且偏托管服务；本篇是 **BSD-3 的 Python 库**，抓取、爬虫与会话都跑在自己进程里。可对照"端点化服务"与"可编程框架"的取舍。
- **同做浏览器自动化，但一个让模型写代码、一个只提供抓取原语**：[browser-use：给 AI 用的浏览器自动化 Python 库](browser-use-给AI用的浏览器自动化Python库.md)——那篇是让 LLM 在真实浏览器里写 Python 完成任务的 Agent；本篇不内置模型，只提供抓取 / 解析 / 爬取能力，AI 入口是 MCP 与 Skill。可对照"Agent 本体"与"工具层"。
- **同是面向 Agent 的浏览 / 抓取，一个有独立浏览器内核**：[moli：为 AI Agent 打造的 Rust 无头浏览器](moli-为AI-Agent打造的Rust无头浏览器.md)——那篇从零写浏览器内核、默认 DOM-first；本篇复用 Playwright / Chrome，把重点放在抓取流程与反爬。可对照"自研运行时"与"封装既有浏览器"。

## 参考来源

- GitHub 仓库：<https://github.com/D4Vinci/Scrapling>
- README / 许可：<https://github.com/D4Vinci/Scrapling/blob/main/README.md>、<https://github.com/D4Vinci/Scrapling/blob/main/LICENSE>
- 元数据来源：ungh.cc（`repos` / `releases` / `files`）与 shields.io 徽章，均于 2026-12-02 核验

以上信息核验于 2026-12-02：均按 `main` 分支 `README.md`、721 项文件清单与 `LICENSE`、ungh.cc / shields.io 元数据整理。**未 clone、未安装、未运行**；功能描述除 README 明确表述外为文件清单推断，未独立验证。
