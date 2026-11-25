# address：自托管的真实地址与测试资料生成器

> 记录它"**不编造、只取自官方登记与开放地图数据**"的做法——自托管生成 27 个国家和地区的真实地址与合成测试资料，也记下三个使用前要点：**默认生成"真实存在"的地址、易被滥用**、**上游数据有各自的许可证**、以及**初始管理员口令为 `admin`、必须首登即改**。**本篇只记元数据与结构**。

- 状态：草稿
- 最近核验：2026-11-24（阅读 `main` 分支 `README.md`、根 `LICENSE`（MIT 全文 1,063 字节）、文件清单（607 项）与顶层文件、Release 列表、ungh.cc / shields.io 元数据；**未 clone、未 `docker compose up`、未导入任何数据、未调用任何 API**）
- 适用范围：**自托管服务**（Linux AMD64 / ARM64 + **Docker Engine 24+ / Compose v2**，建议 ≥4 GB 内存）；浏览器 Web UI 与 **OpenAPI 3.1 JSON API**；**本篇只记元数据与结构**

## 核心结论

**项目自述（事实）**：描述为 `A self-hosted address and synthetic test-profile generator for 27 countries and regions, built from real open-data streets, administrative areas, coordinates, and postcodes...` 一句话——**基于真实开放数据的自托管地址与合成测试资料生成器**，覆盖 27 个国家和地区。

**四个最该记住的点：**

1. **它返回"真的存在"的地址**：README 强调每条记录都来自**官方地址登记、开放地图数据或已验证的地理编码**，并**附带来源、精度与坐标**；缺的字段就留空、**不编造**（"Missing fields stay empty; nothing is invented"）。
2. **27 国 / 地区 + 可追溯来源**：按各国**真实行政区层级**过滤地区 / 城市 / 区 / 邮编；**中国到小区（residential community）级，其它地区到 premises / street 级**，并标注精度与住宅证据。
3. **管理台 + 开放 API**：含 Dashboard、国家工作区、同步历史、地图密钥、翻译路由、访问控制、**API Token**；对外提供 **Bearer 鉴权的 JSON API**（单条 / 批量生成、地点检索、覆盖率、地址翻译）与 **OpenAPI 3.1 文档**。
4. **单文件 Docker 部署**：一个 `docker-compose.yml` 跑起应用、**PostgreSQL 16**、迁移与同步服务；**内部密钥自动生成并持久化**，首次启动即建库、迁移、启动 API 与同步服务。

**我的判断（未经实测）**：技术上它把"**开放数据 → 校验 → 事务化发布**"做成了一条可自托管的流水线，工程质量看描述不错（CI / Docker 发布 / 多语言文档齐全，已迭代到 `v2.5.0`）。但它是**双刃的"真实数据"工具**：生成的是**真实存在的地址**，叠加"**合成测试资料**"这一能力，**极易被用于伪造收货 / 注册资料等滥用场景**，**仅供合法测试用途、且使用者自负合规责任**。此外 README 明说"**上游数据集保留各自的许可证与署名要求**"，**二次分发 / 商用前必须逐个核对**。所有功能描述**均照录 README，我未 clone、未部署、未运行**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [daimon3332/address](https://github.com/daimon3332/address) |
| 描述 | `A self-hosted address and synthetic test-profile generator for 27 countries and regions, built from real open-data streets, administrative areas, coordinates, and postcodes. Supports multilingual output, IP-nearby generation, map previews, and API access. 基于真实开放数据的自托管地址与合成测试资料生成器，覆盖 27 个国家和地区，支持多语言地址、IP 附近生成、地图预览与 API 调用` |
| 官网 / 演示 | <https://address.333186.xyz>（README 标注的 demo） |
| 许可证 | **MIT**（根 `LICENSE`，全文 1,063 字节）；**上游数据集各自持有许可证与署名要求**（另有 `public/flags/LICENSE`） |
| 主语言 | **JavaScript 45.8%**（shields.io `languages/top`，2026-11-24）；文件构成 607 项中 `.mjs` 176、`.ts` 126、`.geojson` 52、`.md` 48、`.py` 40、`.svg` 28 |
| 技术栈 | **Node.js 24 + PostgreSQL 16** · 前端 **Astro + React** · API **Hono** · 部署 **Docker Compose**（含 `Dockerfile`、`docker-compose.yml`、CI / 发布工作流）· 同步源含官方登记 / **OpenStreetMap / Overture** / 地图平台 |
| 关注度 | **2,302 Star / 340 Fork / 3 关注**（ungh.cc，2026-11-24）；shields 报 2.3k Star、348 Fork |
| 开放 Issue / 贡献者 | **0 开放 Issue**、**2 贡献者**（shields.io，2026-11-24） |
| 维护状态 | **2026-07-15 创建**；`pushedAt` 2026-11-11、`updatedAt` 2026-11-12（ungh）；`last-commit` 徽章 "last sunday" |
| 默认分支 | `main` |
| 发行版 | **17 Release**（未达上限）；最新 `v2.5.0`（2026-11-11），此前 `v2.4.2`（2026-11-09）、`v2.4.1`（2026-11-04）、`v2.4.0`（2026-10-27） |
| 体积 | **607 文件**（ungh 文件清单，属下界）；顶层含 `README.md` / `README.zh-CN.md` / `README.zh-TW.md` / `LICENSE` / `Dockerfile` / `docker-compose.yml` / `docs/`（含 API / 部署 / 数据源 / 各国策略） |

## 使用前需要注意

- **⚠️ 它生成"真实存在"的地址，滥用风险高**：产物是**可核验的真实地址**，叠加"合成测试资料"能力，**很容易被用于伪造收货 / 注册资料等欺诈场景**。**仅限合法测试用途**（表单 / 结账 / 地址格式验证、物流演示等），**使用者自负全部合规责任**；本笔记**不提供任何可用于滥用的操作指引**。
- **⚠️ 上游数据有各自的许可证**：README 明说"**Upstream datasets keep their own licenses and attribution requirements**"；**再分发 / 商用前须逐个数据源核对授权与署名**，源码 MIT **不覆盖上游数据**。
- **⚠️ 初始管理员口令是 `admin`**：README 写明首次登录用初始口令 `admin`，**并提示立即修改**；可在首次启动前用 `ADMIN_INITIAL_PASSWORD` 预设。**暴露到公网前必须先改口令并设好访问控制**。
- **⚠️ 公网化需自行加固反代与 Cookie 策略**：API 默认只听 `127.0.0.1:8787`；要对外需自行置于 **HTTPS 反代**之后，并按 README 设置 `ALLOWED_ORIGINS` / `TRUST_PROXY` / `COOKIE_SECURE`。**反向代理、证书与网络暴露面由使用者负责**。
- **⚠️ 第三方地图 / 地理编码是可选项**：服务**无需任何第三方 Key 即可运行**（用免授权开放源）；中国地图平台、Google Geocoding、翻译服务**仅用于扩展特定国家数据或在线翻译**，需在管理台自行配置密钥。**这些密钥的保管与配额消耗由使用者负责**。
- **⚠️ 本篇只记元数据与结构**：为避免提供可操作细节，这里不展开部署、初始化、API 调用的具体步骤与命令。

## 什么时候会再看

- 要在**测试 / 演示环境**里生成"**看起来真实、且确实存在**"的地址（表单、结账、地址格式校验、物流演示）时
- 想参考"**开放数据 → 校验 → 事务化发布**"这类**数据流水线 + 自托管管理台**的工程做法时
- 想对照其它"自托管、单文件 Docker 部署"的开源服务时（见"相关笔记"）

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [tymeslot](tymeslot-开源自托管的日程预约平台.md)：同为"**开源自托管 + 容器化部署**"的服务，可对照两者在"部署形态与运维面"上的异同。
- [docuseal](docuseal-开源自托管电子签名与PDF表单平台.md)：同为"**可自托管、以容器部署的开源服务**"，可对照两者在"对外 API 与访问控制"上的做法。

## 参考来源

- GitHub 仓库：<https://github.com/daimon3332/address>
- README：<https://github.com/daimon3332/address/blob/main/README.md>
- Releases：<https://github.com/daimon3332/address/releases>
- 演示站：<https://address.333186.xyz>
- 元数据来源：ungh.cc（`repos` / `releases` / `files`）与 shields.io 徽章，均于 2026-11-24 核验
