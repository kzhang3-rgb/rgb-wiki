# Sure：面向所有人（也由所有人共建）的开源自托管个人财务应用

> 它是把"管钱"这件事搬回自己服务器上的开源个人财务应用：账户/交易/预算/资产/负债 + 银行聚合 + AI 助手，一个 Docker 就能起。值得记住的是它的**出身与授权**：它是已归档的 Maybe Finance 的**社区 fork**（原版由官方开源、托管版商业尝试失败后停更），沿用 **AGPL-3.0**——所以"能不能商用/二次分发"和"数据到底在谁手里"，是使用前必须先看清的两件事。

- 状态：草稿
- 最近核验：2026-11-24（阅读 README 全文、`LICENSE` 全文、`docs/` 文件清单、仓库文件树与顶层目录分布、`Gemfile`、`.ruby-version`、官网 `sure.am`、ungh.cc 元数据与 Release 镜像、shields.io 徽章；**未 clone、未部署、未 `docker run`、未运行任何命令、未接任何银行或聚合服务、未实测 App 与 AI 功能**）
- 适用范围：自托管部署；后端为 **Ruby on Rails 8.1** 应用（页面/徽章口径主语言 Ruby **83.2%**），工程规范要求 **PostgreSQL + Redis**；自带 `Dockerfile` 与自托管文档 `docs/hosting/docker.md`；银行/证券数据可通过聚合服务（如 **Plaid**）对接，也支持**手动录入与 CSV 导入**。

## 核心结论

**一句话定位（README 自述）**："The personal finance app for everyone"——GitHub 描述为 **"The personal finance app for everyone (by everyone)"**（人人可用、也由人人共建的个人财务应用）。

**它是谁（事实/自述）**：README 明确写着"**This repository is a community fork of the now-abandoned Maybe Finance project**"。原 Maybe Finance 团队 2021–2022 做了完整的个人财务/财富管理应用（含付费的真人理财顾问功能），投入近 100 万美元后于 2023 年中停更，随后把代码开源、希望用户能免费自托管；官方托管版曾短暂上线又终止。现在的 `we-promise/sure` 是社区接手维护的 fork。

**三个最值得记的点：**

1. **定位是"自托管的个人财务全家桶"，不是小工具**：账户/交易/预算/目标/资产/负债/报表 + 多币种 + 银行聚合 + AI 助手，并且 README/官网列出可**浏览器、macOS 桌面端、移动端、API 客户端、LLM agents** 多端访问（详见 `docs/clients.md`）。
2. **数据主权是它的卖点，但"联网聚合"是可选项**：可以完全自托管、用手动录入或 CSV 导入；如果要自动同步银行流水，则要接第三方聚合服务（仓库内置 **Plaid** 等 provider，见 `docs/providers/`），这一步会把数据/授权交给聚合方——**"自托管"≠"不联网"**。
3. **授权是纯 AGPL-3.0，且带商标约束**：`LICENSE` 是标准 GNU AGPLv3 全文（仅 FSF 版权头，无仓库自定义署名）；README 的 Forking 一节额外要求：fork 必须**带上原 AGPLv3 许可、并在 README 声明与 Maybe Finance Inc. 无关联/未获背书**，且 **"Maybe" 是 Maybe Finance Inc. 的商标、不得出现在 fork 仓库或 logo 中**。

**个人判断（未验证）**：热度高（约 1.74 万 Star）、迭代非常快（alpha 版几乎按天发）。**真正决定能不能用的是 AGPL 的传染性 + 财务数据的敏感性 + 自托管的长期维护成本**——功能不是门槛，合规与运维才是。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [we-promise/sure](https://github.com/we-promise/sure) |
| 描述 | "The personal finance app for everyone (by everyone)" |
| 归属 | 账号 `we-promise`（社区组织）；README 自述为 Maybe Finance 的**社区 fork** |
| 许可证 | **AGPL-3.0**（`LICENSE` 为 GNU AGPLv3 标准全文，仅含 FSF 版权头，**未见仓库自定义署名行**；README 写明 "Maybe and Sure are both distributed under an AGPLv3 license"） |
| 主语言 | **Ruby 83.2%**（shields.io `languages/top`，2026-11-24；未取得完整语言占比明细） |
| 技术栈 | **Ruby 3.4.13 + Rails ~> 8.1.0**（`.ruby-version`、`Gemfile` 所见）；**PostgreSQL**（`pg`）、**Redis ~> 5.4**、**Sidekiq**（含 `sidekiq-cron`/`sidekiq-unique-jobs`）、**Puma ≥ 7.2.1**；前端 **Hotwire（turbo-rails + stimulus-rails）+ importmap-rails + propshaft + tailwindcss-rails + lucide-rails**；依赖含 `plaid`（银行聚合）、`stripe`（支付）、`sentry-rails`/`sentry-sidekiq`（错误监控）；测试用 **RSpec** 与 `test/` 下大量系统测试；另有 `mobile/`、`desktop/` 目录（移动端/桌面端） |
| 关注度 | **17,390 Star / 1,529 Fork / 46 Watcher / 578 开放 Issue / 451 贡献者**（Star/Fork/Watcher 来自 ungh.cc 与 shields，Issue 与贡献者来自 shields.io，2026-11-24） |
| 维护状态 | **2025-07-23 创建**；ungh `updatedAt` **2026-11-23**、`pushedAt` **2026-11-23**；shields `last-commit` 显示 **yesterday**（**非常活跃**） |
| 默认分支 | `main` |
| 版本 | **27 个 Release**（ungh）；最新为预发布 **v2026.11.20-alpha（v0.7.7-alpha.8，2026-11-21 发布）**；此前有 v0.6.3 / v0.6.2 / v0.6.1 / v0.6.0（v0.6.0 自述为"克隆 Maybe Finance 最后一个版本"）。**tag 总数未单独取得** |
| 体积 | `main` 文件树约 **8,617 个文件**（ungh.cc files API，**可能不完整，仅当下界**）；顶层分布：`config` 3,199、`app` 2,664、`test` 1,540、`db` 521、`mobile` 265、`lib` 74、`docs` 70、`desktop` 55、`vendor` 43、`spec` 39、`charts` 38、`.github` 23、`public` 19、`bin` 16 |
| 官网 / 演示 | <https://sure.am>；官网提供"Try it (sample data!)"入口：<https://app.sure.am/sessions/new>；本地可用 `rake demo_data:default` 载入演示数据（演示账号 `user@example.com` / `Password1!`） |

## 功能特性（README / 官网 / 仓库文档自述）

| 能力 | 说明 |
| --- | --- |
| 账户与资产 | 银行账户、股票、加密货币、房产/其他资产统一记录，多币种，资产与负债图表化（净资产、现金流、Sankey 流向图等） |
| 交易管理 | 收入/支出/转账、分类/商户/标签、过滤与规则自动归类、交易关联、CSV 导入 |
| 预算与目标 | 分类预算、智能分配、超额监控；储蓄/理财目标 |
| 数据接入 | 手动录入、CSV 导入；自动同步走第三方聚合 provider——仓库 `docs/providers/` 下见 **Plaid、SimpleFIN、TrueLayer、Fio、Monobank、Redbark、FinanceKit、onchain-wallets（链上钱包）** 等 |
| AI 助手 | 内置 AI（可配置 OpenAI 等），并支持外接助手/Harness；渲染模板提供"No AI / Simple AI / External AI"三档；有 `docs/hosting/mcp.md`（**MCP 支持**） |
| 多端 | 浏览器、macOS 桌面端、移动端、API 客户端、LLM agents（`docs/clients.md`）；仓库含 `docs/api/openapi.yaml` |
| 认证与安全 | 相关文档见 `docs/hosting/`：`encryption.md`、`oidc.md`、`webauthn.md`、`pipelock.md`（安全扫描）等 |

**未核实之处**：README 未给出"开源核心 / 付费版"这样的功能分层，也**未说明当前是否有商业托管版及其收费**；官网 `sure.am` 存在、并有一个 `app.sure.am` 入口（标注为 sample data 试用），**其性质（社区演示 vs 付费托管）我未核实**。移动端/桌面端 App 的实现程度与发布状态（仓库有 `mobile/`、`desktop/` 目录，Release 含 `-alpha` 预发布）**我未逐一验证**。

## 部署方式（README 自述）

| 方式 | 命令 / 入口 |
| --- | --- |
| Docker（自托管首选） | 见自托管指南 `docs/hosting/docker.md`（README 首推） |
| 一键模板 | **Render** 三个模板（No AI / Simple AI / External AI；分别对应无 AI、OpenAI、外接助手）；另有 **PikaPods**、**Hostim** 一键部署按钮 |
| 云主机向导 | `docs/hosting/` 含 `hetzner.md`、`hostim.md`、`pethost.md` 等托管指引 |
| 本地开发 | `cp .env.local.example .env.local` → `bin/setup` → `bin/dev`（需 PostgreSQL >9.3、Redis >5.4）；`rake demo_data:default` 可选载入演示数据 |

## 使用前需要注意

- **⚠️ AGPL-3.0 有强传染性，会影响二次分发/商用**：AGPL 是强 copyleft，**通过网络对外提供服务也算"分发"，须向使用者提供完整对应源码**。若要基于 Sure 改造成对外经营的产品，几乎必然要把你的修改版源码以 AGPL 放出；**本笔记不构成法律意见**，落地前请读 `LICENSE` 并咨询专业意见。
- **⚠️ 另有商标约束，fork 不是"随便改"**：README 要求 fork 必须保留原 AGPLv3 许可、在 README 声明与 Maybe Finance Inc. 无关联/未获背书，且 **"Maybe" 商标与 logo 不得在 fork 中使用**。想二次品牌化（白标）需自行确认商标边界。
- **⚠️ 财务数据高度敏感，接银行聚合等于把授权交给第三方**：自托管能让数据存在**你自己的 PostgreSQL**里；但一旦开启 Plaid/SimpleFIN/TrueLayer 等自动同步，就涉及**把银行登录授权与账户数据交由聚合服务方**——这带来授权风险、token 保管责任与合规问题。**不想联网就用手动录入 / CSV 导入**（官网明确支持）。
- **⚠️ "开源版 / 商业版"边界不清**：本仓库是社区 fork（原 Maybe 官方已停更），README **未声明当前存在付费版**；但官网 `sure.am` 与 `app.sure.am` 入口的运营性质（免费演示还是托管收费）**我未核实**——引用"是否免费/是否有商业版"时请以官方为准。
- **⚠️ 自托管有实打实的维护成本**：它是 Rails Web 应用，**需要常驻 Postgres + Redis + Sidekiq 后台 worker，需要域名/HTTPS 与备份**；迭代极快（27 个 Release、大量 `-alpha` 预发布），**升级需留意数据库迁移与破坏性变更**（官方 Release 反复提示"备份数据、谨慎升级"）。
- **⚠️ 我未做任何运行验证**：**未 clone、未部署、未运行、未接任何银行或聚合服务**；上述功能、部署方式与授权结论均**来自 README、`LICENSE`、`Gemfile`、`docs/` 文件清单、官网与仓库自述**，未实测任一功能。

## 什么时候会再看

- 需要一个**可 Docker 自托管、数据存在自己库里的个人财务/记账全家桶**时（比纯记账工具多了资产/负债/预算/AI）。
- 想研究**"官方放弃 → 社区 fork 接手"**这类开源项目的续命模式与治理（本项目的 Backstory 是很好的样本）。
- 想对照**"自托管 vs 银行聚合"的数据主权取舍**：什么时候适合只用 CSV/手动，什么时候才值得引入 Plaid 之类的授权链路。
- 对比同类**开源个人财务 / Maybe Finance 后继**项目时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。

- **同属"自托管 + 数据自持"的个人应用**：[AI-Health-Steward：可私有化部署的家庭 AI 健康管家](AI-Health-Steward-可私有化部署的家庭AI健康管家.md)——那是**把全家健康数据放在自己服务器**的自托管 AI 健康管家（Docker 起服务、BYO 模型，但报告图片会发往所选模型 API）；本篇是把**管钱**搬回自己服务器。可对照"开源免费 vs 商家 SaaS"的分界与数据自持的边界。

## 参考来源

- 项目仓库与 README：https://github.com/we-promise/sure
- 许可（AGPL-3.0）：https://github.com/we-promise/sure/blob/main/LICENSE
- 自托管指南：https://github.com/we-promise/sure/blob/main/docs/hosting/docker.md ・ 客户端概览：https://github.com/we-promise/sure/blob/main/docs/clients.md
- 数据接入 provider 文档目录：https://github.com/we-promise/sure/tree/main/docs/providers
- 技术栈依据：https://github.com/we-promise/sure/blob/main/Gemfile ・ https://github.com/we-promise/sure/blob/main/.ruby-version
- 上游 Maybe Finance（已归档）与 v0.6.0 说明：https://github.com/maybe-finance/maybe/releases/tag/v0.6.0
- 官网与试用入口：https://sure.am ・ https://app.sure.am/sessions/new
- 元数据（Star / Fork / Watcher / 创建与推送时间 / 默认分支 / Release）：ungh.cc 镜像（`ungh.cc/repos/we-promise/sure`、`/releases`、`/files/main`），2026-11-24；Issue 数、贡献者数、主语言、最后提交取自 shields.io，2026-11-24

以上信息核验于 2026-11-24。未 clone / 未部署 / 未运行 / 未接任何银行或聚合服务。
