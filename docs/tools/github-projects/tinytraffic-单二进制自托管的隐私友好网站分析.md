# tinytraffic：单二进制自托管的隐私友好网站分析

> 记录这个由 `egoist` 写的自托管网站分析工具（`egoist/tinytraffic`）：**Go + DuckDB 后端、前端 TanStack Start（Solid）打进二进制，一个 ~1 KB 的埋点脚本、无 Cookie、按"每日盐 + 站点 + IP + UA"哈希识别访客**；可换成 ClickHouse 以支持多进程与不停机部署；**AGPL-3.0**、**247 Star**、**0 GitHub Release**（目前只经 GHCR 的 `:main` 镜像分发）。三件先记住：**隐私承诺来自 README 自述、未审计**；**DuckDB 单文件只允许单进程打开，部署顺序不当会锁库**；**AGPL 的网络服务条款对二次部署有传染性**。

- 状态：草稿
- 最近核验：2026-12-02（阅读 `main` 分支 `README.md` 全文、`LICENSE` 全文（AGPL-3.0）、文件清单（约 104 项）、ungh.cc 元数据与 Release 列表（**0 条**）；**未 clone、未用 Go / Bun 构建、未运行 Docker 镜像、未部署、未导入任何站点、未验证任何隐私或性能声明、未审计源码**）
- 适用范围：**自托管的网站分析服务**——Go 1.26+ / Bun 1.4+ / C 编译器（DuckDB 走 cgo）；或直接用 Docker 镜像；数据默认落 `./data` 下的单个 DuckDB 文件，也可改用 ClickHouse

## 核心结论

**项目自述（事实）**：仓库描述为 `self-host web analytics in a single binary`；README 称「Simple, privacy-friendly web analytics for personal use. One binary, one DuckDB file, no cookies.」

**六个最该记住的点：**

1. **它是"单二进制 + 单 DuckDB 文件"的自托管分析服务。** 后端 Go + DuckDB，前端用 **TanStack Start（SPA 模式）+ Solid + shadcn 风格组件**，构建产物嵌入二进制；埋点脚本 gzip 后约 **1 KB**，接受 **Plausible 的事件格式**，因此已有的 Plausible 集成可直接复用。
2. **隐私设计写得很具体。** 不用 Cookie / 本地存储；访客标识为 `hash(每日盐, 站点, IP, UA)`，**盐按站点时区在午夜轮换、IP 从不落库**；referrer 只保留域名与路径、**丢弃 query string**；localhost 与自动化浏览器流量默认忽略。
3. **仪表盘功能覆盖常见分析维度。** 访客 / 访问 / 浏览量 / 跳出率 / 访问时长的时间序列，以及来源、referrer、页面、地区、设备、目标的分解；**点任意行即筛选**；支持深色 / 浅色与移动端；可把某站点设为**公开仪表盘**（无需登录，按 IP 限速 300 次 / 分钟）。
4. **两种存储后端：DuckDB 与 ClickHouse。** 默认单文件 DuckDB（**单进程独占**，内存默认上限 1 GB）；可选 ClickHouse（**单机、非集群**，建的是普通 `MergeTree` 表，不做复制 / 分片），换来**多进程共存与不停机部署**，并自带 `migrate-clickhouse` 迁移子命令（可重跑、断点续传、不重复拷贝事件）。
5. **许可证是 AGPL-3.0。** `LICENSE`（34,523 字节）为 **GNU Affero GPL v3** 全文；README 未另写授权说明——**作为网络服务对外提供时，AGPL 第 13 条要求向使用者提供修改后的源码**。
6. **没有 GitHub Release，靠容器镜像分发。** Release 列表为空，**tag 亦未确认**；README 说 Docker 镜像由 `.github/workflows/docker.yml` 推到 GHCR（amd64 / arm64），推 `main` 发布 `:main`，打 `v1.2.3` 这类 tag 才发布 `:1.2.3` / `:1.2` / `:latest`——**当前仓库看不到版本化发行，等于只有滚动更新的 `:main`**。

**我的判断（未经实测）**：这是**一个"把自托管分析做到极简"的工程样本**——没有账号体系、没有多租户、没有庞大前端，重点放在"隐私哈希 + 单文件数据库 + 可嵌入二进制的前端"；README 对性能也给了可核对的口径（作者在 Apple Silicon 上以 2,500 万事件实测库 555 MB、30 天查询 10–100 ms），并解释了为什么用整数运算代替 DuckDB 的时区函数。**但要把三件事分清**：一是**隐私与性能数字都是作者自述、本笔记未复现**；二是**DuckDB 单写者模型会直接影响部署与备份方式**（README 甚至点名 Dokploy / Swarm 默认的 start-first 会撞锁），这不是"跑起来就完事"的服务；三是**AGPL 的强 copyleft**，闭源二次部署前需先读许可全文。**本笔记只读 README、`LICENSE`、文件清单与元数据**；**我未 clone、未构建、未跑镜像、未部署、未审计源码**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [egoist/tinytraffic](https://github.com/egoist/tinytraffic) |
| 描述 | `self-host web analytics in a single binary` |
| 许可证 | **AGPL-3.0**（`LICENSE` 34,523 字节，AGPL v3 全文） |
| 主语言 | **Go**（后端）+ **TypeScript**（仪表盘 / 埋点）；shields 本环境超时未取到，按文件清单判定 |
| 技术栈 | Go 1.26+、DuckDB（cgo，C）或 ClickHouse；前端 TanStack Start（SPA）+ Solid + shadcn 风格组件，构建后嵌入二进制；包管理 **Bun 1.4+**；GeoIP 用 **DB-IP 免费城市库（CC BY 4.0）**，经 npm 包 `@ip-location-db/dbip-city-mmdb` 安装 |
| 关注度 | **247 Star / 12 Fork / 0 Watcher**（ungh.cc，2026-12-02 抓取）；shields 未取到，Issue / 贡献者数缺 |
| 维护状态 | **2026-11-10 创建**；`pushedAt` **2026-11-12**、`updatedAt` **2026-11-28**（晚于最后一次推送，可能是描述 / 设置类变更）；**很新** |
| 默认分支 | **`main`** |
| 发行版 | **0 个 GitHub Release**；分发走 **GHCR 容器镜像**（README：推 `main` → `:main`，版本 tag → `:1.2.3` / `:1.2` / `:latest`；**当前仓库未见版本 tag**） |
| 体积 / 文件 | 文件清单约 **104 项**（ungh 清单计数，仅当下界）：`cmd/`、`internal/`（ingest / store / stats / server / seed）、`apps/dashboard/`、`packages/tracker/`、`web/`、`scripts/`、`docs/api.md`、Docker 与 CI 配置 |
| 运行形态 | 默认 `:8080`；数据目录默认 `./data`（`tinytraffic.duckdb`）；DuckDB 内存上限默认 `1GB`；可切 ClickHouse；支持 `-trust-proxy` 读 `CF-Connecting-IP` / `X-Real-IP` / `X-Forwarded-For` |
| 子命令（结构记录） | `password`（改密码）、`seed`（灌演示流量）、`migrate-clickhouse`（迁到 ClickHouse）——**本笔记不转述操作步骤** |

> 口径说明：Release 列表经 ungh 返回空数组，故"0 Release"；README 描述的版本 tag 分发规则是**约定**，仓库当前未体现版本化发行。`pushedAt` 与 `updatedAt` 的差异照录，未进一步核实。关注度为 2026-12-02 的 ungh 快照，核验日未直接调用 api.github.com，shields.io 徽章因本环境请求超时未取到。

## 功能与形态

README 列出的能力（**仅作结构记录，不转述部署命令**）：

- **埋点**：页面浏览（含 SPA 路由跳转）、出站链接点击、自定义事件（归入 Goals）；脚本属性含 `data-domain`、`data-api`、`data-hash`（把 `#/routes` 计为独立页面）、`data-outbound="false"`；兼容 Plausible 事件格式。
- **隐私**：无 Cookie / 存储；`hash(每日盐, 站点, IP, UA)` 识别访客；盐按站点时区午夜轮换；IP 不落库；referrer 去 query；localhost 与自动化浏览器忽略；可用 `localStorage` 标记排除自己的访问。
- **仪表盘**：核心指标 + 来源 / referrer / 页面 / 地区 / 设备 / 目标分解；行点击筛选；深浅主题；移动端；公开仪表盘（按 IP 限速）；中英双语（`locales/en` / `zh`）。
- **API**：API key 管理；读统计、管站点、从服务端发事件（`docs/api.md` 为公开 API 参考）。
- **存储与扩展**：DuckDB（单文件、单进程、默认 1 GB 内存上限）或 ClickHouse（单机 `MergeTree`、支持多进程共存与滚动部署）；含数据迁移与切换回退说明。
- **部署要点**：TLS 反代（示例为 Caddy）+ `TT_TRUST_PROXY=true` 才能拿到真实 IP；Docker / Swarm 下 DuckDB 锁库对更新顺序的约束；备份方式为停服复制数据目录或导出 Parquet（ClickHouse 则备份其数据库）。
- **开发**：`bun dev` 起三进程（tracker 热重建、Go 服务 :8080、Vite 仪表盘 :3000）；`bun run demo` 生成 90 天假流量；有 Go 测试并可选跑 ClickHouse 测试。

## 使用前需要注意

- **⚠️ 许可证是 AGPL-3.0，网络部署有源码义务。** 修改后对外提供网络服务时，第 13 条要求向使用者提供对应源码；**闭源托管或二次分发前先读 `LICENSE` 全文**。
- **⚠️ DuckDB 单文件只允许一个进程打开。** README 明确这一点，并点名 **Dokploy / Swarm 默认 start-first 会让新容器撞锁、而平台仍报部署成功**；要么改成 stop-first（有短暂中断），要么改用 ClickHouse。**备份也必须先停服或走导出**。
- **⚠️ 隐私与性能数字均为作者自述、本笔记未复现。** "无 Cookie / IP 不落库 / 每日盐轮换"是设计声明，**未审计实现**；2,500 万事件 / 555 MB / 查询耗时也是单机实测口径，不能直接外推到你的数据量与 VPS。
- **⚠️ 当前没有版本化发行。** 0 GitHub Release，镜像按 README 规则目前主要是 `:main` **滚动标签**；**生产部署要么自行固定 digest，要么等版本 tag 出现**，否则升级不可追溯。
- **⚠️ ClickHouse 路线是"单机假设"。** 建表不带 `ON CLUSTER`、不做复制与分片；多进程共存时**访问会话仍在进程内存**，README 建议按 IP 做粘性路由。
- **⚠️ 从源码构建需要 cgo 与 C 编译器。** DuckDB 是 C++ 库，Go 构建链因此依赖 cgo；同时需要 Go 1.26+、Bun 1.4+、GeoIP 数据库下载，**构建环境比"纯 Go"项目重**。
- **⚠️ GeoIP 库另有许可。** 位置数据来自 **DB-IP 免费城市库（CC BY 4.0）**，README 要求在 Locations 卡片显示其署名；换库（如 MaxMind）需自行处理许可与更新。
- **⚠️ 反代配置影响数据正确性。** 不设 `TT_TRUST_PROXY=true` 时所有访客都会显示为代理 IP（"Unknown"），公开仪表盘的限速也会被合并计算。
- **⚠️ 本笔记只读 README、`LICENSE`、文件清单、Release 与 ungh 元数据**；未 clone、未构建、未运行、未部署、未导入站点、未审计源码；Star / Fork 为 2026-12-02 快照。

## 什么时候会再看

- 想参考"**单二进制 + 嵌入式前端 + 单文件数据库**"这种极简自托管形态时。
- 想对照"**隐私友好分析**"的具体取数边界（每日盐、IP 不落库、referrer 去 query）时。
- 想研究"**DuckDB 单写者模型如何影响部署 / 备份 / 迁移**"以及迁往 ClickHouse 的路径时。
- 想复盘"**AGPL 网络服务条款**"对自托管部署的实际约束时。
- 想观察"**很新的项目不发 GitHub Release、只推 GHCR `:main`**"这种分发方式的取舍时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [monitor：用 Rust 写的轻量服务器探针](monitor-用Rust写的轻量服务器探针.md)：那篇是**自托管的服务器资源探针**（看主机 CPU / 内存 / 网络等基础指标）；本篇是**自托管的网站访问分析**（看访客、来源、页面与目标）。可对照"基础设施指标"与"业务访问指标"两类监控。
- [codeburn：本地追踪 AI 编码 Token 用量与成本](codeburn-本地追踪AI编码Token用量与成本.md)：那篇把用量统计**留在本机**（隐私优先的本地追踪）；本篇是**服务端收集访客数据**但用哈希 / 每日盐做去标识。可对照"完全本地"与"自托管但去标识"两种隐私路线。

## 参考来源

- 仓库主页与 README：https://github.com/egoist/tinytraffic
- README 原始文件（jsDelivr 镜像读取）：https://cdn.jsdelivr.net/gh/egoist/tinytraffic@main/README.md
- 许可证 `LICENSE`（AGPL-3.0，34,523 字节）：https://cdn.jsdelivr.net/gh/egoist/tinytraffic@main/LICENSE
- 公开 API 文档（仓库内）：https://github.com/egoist/tinytraffic/blob/main/docs/api.md
- 元数据 / Release / 文件清单（ungh.cc 镜像）：https://ungh.cc/repos/egoist/tinytraffic 、https://ungh.cc/repos/egoist/tinytraffic/releases 、https://ungh.cc/repos/egoist/tinytraffic/files/main

以上信息核验于 2026-12-02。**未 clone、未构建、未运行镜像、未部署、未导入站点、未审计源码**；隐私设计、性能数字与部署约束均为 README 自述，许可状态以 `LICENSE` 全文为准。
