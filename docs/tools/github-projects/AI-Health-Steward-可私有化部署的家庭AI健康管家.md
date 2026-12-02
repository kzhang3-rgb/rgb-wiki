# AI-Health-Steward：可私有化部署的家庭 AI 健康管家

> 记录它"把全家人的健康数据搬回自己服务器"的主张，也记下它的**隐私边界到底画在哪**（健康记录留在本机、但报告图片与对话会发给你选的模型 API）以及它是个典型的**单人小项目**（75★、1 贡献者）。

- 状态：草稿
- 最近核验：2026-11-24（阅读 `main` 分支 `README.md` / `README_EN.md`、根 `LICENSE`、文件清单（181 项）与顶层文档、ungh.cc / shields.io 元数据、Release 列表；**未 clone、未 `docker compose up`、未部署、未配置任何模型 API、未上传任何报告、未安装手机端**）
- 适用范围：**自托管**（Docker 20.10+，官方称"2 核 2GB 即可"）；后端 Python 3.12 + FastAPI，前端 React 18，数据库 PostgreSQL 16 + pgvector；移动端为 **Capacitor** 打包的 iOS/Android

## 核心结论

**项目自述（事实）**：描述为 `Self-hosted, private family AI health steward. Multimodal AI structures health data into a person-centric profile with dashboard & AI consultation.`（开源可私有化部署的家庭 AI 健康管家：多模态大模型 + 健康画像看板 + AI 咨询 + 移动端）。README 的立论很直接：**"市面上的健康 App 都是黑盒……数据存在你自己的服务器上，AI 由你选择，手机也能用。"**

**四个最该记住的点：**

1. **核心是"多模态报告导入 → 人维度健康画像 → 基于画像的 AI 咨询"这条链**。拍照上传体检报告 / 化验单，**AI 自动结构化抽取关键指标**；画像覆盖基础信息 / 生理指标 / 诊断 / 用药 / 过敏 / 生活方式 / 家族史；咨询时**意图路由 + 工具调用**，回答基于你本人的画像数据。配套还有指标趋势（血压 / 血糖 / 血脂 / 心率 / 体重）+ **危急值预警**、**1+X+Y 个性化体检推荐**、**9 大风险自测量表**（PHQ-9 / GAD-7 / 糖尿病 / 心血管 / 失眠等）、主动巡检 Agent、周 / 月 / 年健康小结、报告的 **RAG 语义检索**、**飞书集成**（多 Bot 多成员）。
2. **"一个实例服务整个家庭"**：多成员数据隔离，**一人一套画像**；手机端用 **配对码绑定**（设置页生成，配对 Token 存手机 Keychain / Keystore，可随时吊销设备）；公网访问给出 **Cloudflare Tunnel / Caddy / Tailscale** 三种方案。
3. **AI 是 BYO（自带）**：接 **OpenAI 兼容 API**（如 DeepSeek / GPT-4o），**也可用 Ollama 完全离线**。也就是说"云端还是本地"由你决定。
4. **MIT，且明确"零成本、无订阅、无付费解锁"**。

**我的判断（未经实测）**：这是"**把个人乃至家人的敏感数据从 SaaS 搬回自有硬件**"这条路线在**健康**场景的一次典型尝试，思路完整（多模态抽取 + 画像 + 咨询 + 趋势 + 量表 + 巡检）。但有一点**必须看清它的隐私边界**：README 自己的表格写明——**健康记录 / 报告 / 画像留在你的服务器**，**对话内容与报告图片会发给你选择的模型 API**（只有用 Ollama 才全离线）。因此"数据从不上云"这句话**只对结构化的健康记录成立**，对"喂给多模态模型的报告图片"不成立。所有功能与承诺**均照录 README，我未 clone、未部署、未上传任何报告**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [wangzhengpengjay/AI-Health-Steward](https://github.com/wangzhengpengjay/AI-Health-Steward) |
| 描述 | `Self-hosted, private family AI health steward. ...` / 中文："开源可私有化部署的家庭 AI 健康管家：多模态大模型 + 健康画像看板 + AI 咨询 + 移动端" |
| 官网 / 在线介绍 | <https://wangzhengpengjay.github.io/AI-Health-Steward/> |
| 许可证 | **MIT**（根 `LICENSE`，1,087 字节，`Copyright (c) 2026 AI Health Steward Contributors`） |
| 主语言 | **Python 66.2%**（shields.io `languages/top`，2026-11-24）；文件构成 181 项中 `.py` 117、`.tsx` 21、`.ts` 7 |
| 技术栈 | 后端 Python 3.12 + FastAPI + Alembic（迁移）· 前端 React 18 + Vite + TypeScript + TailwindCSS · 数据库 PostgreSQL 16 + pgvector · 移动端 Capacitor · AI 走 OpenAI 兼容 API + Ollama |
| 关注度 | **75 Star / 10 Fork / 0 关注**（ungh.cc，2026-11-24）；shields 报 76 Star |
| 开放 Issue / 贡献者 | **1 开放 Issue**、**1 贡献者**（shields.io，2026-11-24） |
| 维护状态 | **2026-07-22 创建**；`pushedAt` 2026-11-11、`updatedAt` 2026-11-11（ungh）；`last-commit` 徽章 "november" |
| 默认分支 | `main` |
| 发行版 | **3 Release**（最新 `v1.5.0`，2026-10-22；另 `v1.0.0-beta.2` 2026-08-13、`v1.0.0-beta.1` 2026-08-11） |
| 体积 | **181 文件**（ungh 文件清单，属下界）。顶层文档含 `OVERVIEW.md`(25 KB) / `DEPLOYMENT.md` / `DEVELOPMENT.md` / `PRIVACY.md` / `CONTRIBUTING.md` / `README.md` / `README_EN.md` 及两套 `docker-compose*.yml` |

## 快速开始（照录 README）

```bash
git clone https://github.com/wangzhengpengjay/AI-Health-Steward.git
cd AI-Health-Steward
cp .env.example .env          # 填入你的 API Key
cp .env backend/.env
mkdir -p userdata
docker compose -f docker-compose.prod.yml up -d
# 打开 http://localhost:5173 开始使用
```

## 使用前需要注意

- **⚠️ 隐私边界要看清**（本轮最该记的一条）：README 表格自述——**健康记录 / 报告 / 画像 → 你的服务器**（可控）；**对话内容 / 报告图片 → 你选择的模型 API**（**只有用 Ollama 才全离线**）；配对 Token → 手机 Keychain / Keystore。**"数据从不上云"只对结构化健康记录成立**；一旦用云模型 API，报告图片与提问会离开你的机器。
- **⚠️ 自托管 = 安全责任自负**：部署后若按 README 的 Cloudflare Tunnel / Caddy / Tailscale 暴露到公网，**鉴权、限流、备份、JDK/依赖更新都要你自己负责**；配对码机制只是绑定手段，不等于整体安全加固。
- **⚠️ 典型单人小项目**：**75★、1 贡献者、1 开放 Issue**——社区兜底几乎没有，遇到问题大概率只能等作者。最新 Release `v1.5.0`（2026-10-22）**落后于代码（推到 2026-11-11）**，别以 Release 版本当功能边界。
- **⚠️ 医疗责任与合规**：AI 对报告的"解读"、危急值预警与体检推荐**不构成医疗建议**，不能替代医生；把家人的健康数据集中到一个自建服务上，**保管与合规风险由部署者承担**。
- **⚠️ 需要自备模型 API Key 与 Docker**：前置为 Docker 20.10+、一个 OpenAI 兼容的模型 Key；飞书集成还需另行配置多 Bot / WebSocket。
- **⚠️ 文档大量为项目自述**：`OVERVIEW.md`(25 KB) / `DEPLOYMENT.md` / `PRIVACY.md` 我**未逐篇核验**，功能清单与"零成本、无订阅"承诺均按 README 照录。

## 什么时候会再看

- 想做一个"**自家人的健康档案 + AI 解读**"、且坚持数据自持的方案时
- 想参考"**多模态报告抽取 → 结构化画像 → 基于画像的 RAG 咨询**"这条链该怎么串时
- 想对照其他"**把个人数据搬回自己机器**"的自托管应用时（见"相关笔记"）

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [openGym](openGym-开源健身与体重训练记录App.md)：同为"**把个人健康 / 训练数据搬回自己盒子**"的自托管应用（`docker compose up` 起服务、数据在自己的文件夹里），可对照两者在数据归属与移动端形态上的做法。
- [Sure](sure-面向所有人的开源个人财务应用.md)：同为"**自托管 + 数据自持**"的个人应用（一个 Docker 起服务），可对照"开源免费 vs 商家 SaaS"的分界。
- [wealthfolio](wealthfolio-本地优先个人财务追踪器.md)：**本地优先**（数据在本机、无需账号）+ 自托管 Web 的形态，与"单一实例服务全家"是近邻思路。
- **同为"自托管 + AI 解读个人健康数据"**：[ironm：看得到你全部数据的 AI 健身教练（Powered by Mirobody）](ironm-看得到你全部数据的AI健身教练.md)——那篇是**本地自托管、让 AI 读取你全部健康数据**的健身教练（Powered by Mirobody、BYO 模型）；本篇是**自托管 + AI 解读的家庭健康档案**。可对照两者在"数据归属 + 自带模型 + 多成员"上的做法。

## 参考来源

- GitHub 仓库：<https://github.com/wangzhengpengjay/AI-Health-Steward>
- 在线介绍：<https://wangzhengpengjay.github.io/AI-Health-Steward/>
- 元数据来源：ungh.cc（`repos` / `releases` / `files`）与 shields.io 徽章，均于 2026-11-24 核验
