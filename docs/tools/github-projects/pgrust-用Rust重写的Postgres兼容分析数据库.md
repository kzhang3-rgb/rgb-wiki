# pgrust：用 Rust 重写的 Postgres 兼容分析数据库

> 记录一个把 **PostgreSQL 用 Rust 重写**、面向 Postgres 数据上做快速分析的开源数据库项目 `malisper/pgrust`。三件最该先记住的事：① 它自称是 Postgres 的 **drop-in 替代**，**wire 兼容 + SQL 方言兼容 PostgreSQL 18**；② 所有性能宣称（比 PostgreSQL 最高快 **1,600×**、比 ClickHouse 最高快 **3×**）**全部是作者自述、未经独立复现**；③ 它处于 **beta**，作者自述 **目标 2027 Q1 才达到生产可用**，且许可为 **AGPL-3.0**，对网络服务 / 商用有较强约束。本笔记只阅读 `main` 分支的 `README.md`、`LICENSE`、文件清单与公开元数据；**未 clone、未构建、未安装、未运行、未做任何基准测试**。

- 状态：草稿
- 最近核验：2026-11-27（阅读 `main` 分支 `README.md`（21,325 B）、`LICENSE`（AGPL-3.0，32,387 B）、文件清单（32,867 项）与 ungh.cc / shields.io 元数据；**未 clone、未构建、未安装、未运行 `pgrust`、未复现任何性能数据**）
- 适用范围：想把「Postgres 数据直接做快速分析」「一个库同时扛事务与分析」的工程师 / 选型者；能接受 beta 阶段、单一作者依赖与 AGPL-3.0 义务的人。不适合现在放进生产。

## 核心结论

**项目自述（事实）**：

- **定位**：一个 Postgres 的 **drop-in 替代**，为快速分析而建；与 **PostgreSQL 18** 做到 **wire 兼容与 SQL 方言兼容**，现有驱动、ORM、`psql` 与工具**无需改动**。README 称「每一行都是 Rust」，写法上对齐 C 实现的行为。
- **架构与特性（README 自述）**：
  - **Gravity**：新的向量化、push-based、**JIT 编译**查询引擎；把每个计划编译成 **AArch64 / x86-64 机器码**，浏览器构建则编译成 **WebAssembly**，不划算时改为解释执行。它替代了此前引擎，跑所有查询与语句（含 DML 的 ON CONFLICT / RETURNING、触发器、行锁、游标、PL/pgSQL 与 SPI、COPY），对列式表与普通行存表都一样。
  - **基于线程的并发模型**：连接与并行查询都用**线程**而非进程；并行查询围绕 **work stealing** 重建，空闲线程被动态分配给已在执行的查询。
  - **查询调度器**：给查询定优先级，**长查询优先级被调低**，使重查询对快查询干扰更小。
  - **自动内存管理器**：**单一内存预算**（按机器大小定）统管 **buffer pool、列式缓存与运行中的查询**；接近上限时**取消最占内存的语句**，而不是让 OS 的 OOM killer 把整个数据库杀掉。
  - **流水线 fsync**：worker 在调用 `fsync` 之后、完成之前即释放锁；因为查询在 `fsync` 完成前不会被确认、其效果也不可见，所以安全。
- **`pgrcolumnar`（列式表访问方法）**：面向列的格式，**字典编码**等多种压缩方案；存**压缩、不可变的 part**，带 **zone maps、delete vectors 与后台 compaction**；读看到 **PostgreSQL MVCC 快照**，写是**事务性**的（随事务回滚）；小插入先进行存前端、后台折叠进列式 part，UPDATE / DELETE 在 delete vectors 里标记行而不重写 part（列式表上暂不支持 ON CONFLICT 与 MERGE）；列式表可建非唯一 B-tree / hash / GiST / SP-GiST / GIN 索引，**写 WAL**（因此可扛崩溃、可复制到 standby），支持行锁与 `sorted_by` 表选项。
- **性能（README 自述）**：在 `c8g.4xlarge`（AWS Graviton4）上跑 **ClickBench**，pgrust + `pgrcolumnar` 的每查询、冷运行结果，对比 **PostgreSQL 官方在同机型公布的结果**，**最高快 1,600×**；v0.4 的 Gravity 跑分析查询**比 ClickHouse 最高快 3×**。
- **状态（README 自述）**：与**少量早期设计伙伴**合作，**目标 2027 Q1 达到生产可用**；作者**内部已在用 pgrust**；**v0.4-beta 是 beta**（展示 v0.4 的方向，同时继续稳定其余部分）。
- **测试（README 自述）**：**3,400 个面向用户的 Postgres 函数中，1,397 个用 Kani 形式化验证**与 Postgres 行为一致，另有 **466 个用测试**对比 Postgres（账本为仓库内 `proofs/USER_FACING_FUNCTIONS.tsv`）；与 **Antithesis** 合作做仿真测试；在做**激进的差分模糊测试**。
- **扩展（README 自述）**：内置最常用扩展——pgvector、pg_cron、pg_stat_statements、pg_trgm、hstore、pgcrypto、postgres_fdw 及多数 contrib，用 `CREATE EXTENSION` 安装；**不加载为 Postgres 编译的 C 扩展二进制**；**PL/Python、PL/Perl、PL/Tcl 暂不支持**。
- **形态（README 自述）**：浏览器可直接试（`https://pgrust.com`，是**编译成 WebAssembly 的完整 pgrust 服务器**）；提供预编译自包含 tarball（自带 `bin/postgres`、`bin/initdb`、`bin/psql` 及 `share` 文件，无需另装 PostgreSQL），从 `https://pgrust.com/downloads/v0.4-beta/` 获取；提供 Docker 镜像 `malisper/pgrust`（`malisper/pgrust:latest` 仍指向 v0.3，取 `v0.4-beta` 用新版本）。
- **升级 / 编码（README 自述）**：v0.3 的列式表需 **dump / restore** 升级到 v0.4-beta；**UTF8 是唯一服务器编码**。
- **开发方式（README 自述）**：到 v0.3 为止是私下开发、按大月度发布；**从 v0.4-beta 起改在本仓库公开开发**。
- **贡献（README 自述）**：**暂不主动接受 pull request**，想参与去 Discord；出问题仍欢迎开 issue。
- **前言中还给出的一些链接（按原文照录）**：Michael 在 PlanetScale 关于 pgrust 的演讲视频（`https://www.youtube.com/watch?v=7L_nG3EBjck`）、博客文章「How AI Changes the Economics of JIT Compilers」（`https://malisper.me/how-ai-changes-the-economics-of-jit-compilers/`）、v0.4-beta 发布帖（`https://pgrust.com/blog/pgrust-v0-4-beta/`）、仓库 issue 页（`https://github.com/malisper/pgrust/issues`）、Discord（`https://discord.gg/FZZ4dbdvwU`）、联系邮箱 `maintainers@pgrust.com`、Twitter/X `@pgrustdb`、更新页 `https://pgrust.com/#updates`。

**我的判断（未经实测）**：

- **它现在不是能上生产的东西**：README 自己写「beta」、写「目标 2027 Q1 生产可用」，还写「与少量早期设计伙伴合作」。**把它当"尝鲜 / 观察项目"而非"选型候选"更合适**。
- **性能数字全部为作者自述、未经独立复现**：1,600×（对比 PostgreSQL）与 3×（对比 ClickHouse）都来自作者自己的口径——冷运行、per query、且是拿 PostgreSQL **官方公布的结果**做对比。**这类对比对硬件、数据、SQL、冷热条件极敏感，引用时必须带"作者自述、未经独立复现"**。本笔记**未做任何基准测试**。
- **AGPL-3.0 是实打实的约束**：即便只是**通过网络对外提供**基于 pgrust 的服务，AGPL 通常也要求向使用者提供对应源码。**自托管 / 集成 / 商用前请先弄清许可义务**；派生自 PostgreSQL 的部分仍是 PostgreSQL License，JIT 代码生成器另有来源（见「项目信息」）。
- **贡献者口径异常、项目高度依赖单一作者**：shields 只报 **1 名贡献者**，与 **32,867 文件、3,400 个函数、4 个 Release** 的体量**明显不匹配**（README 用「we」，作者署名为 Michael / `malisper`）。**这可能是 shields 的统计口径问题，也可能确实是一人主导**；照实记录，**不要据此断言"一个人写了三万个文件"**。要点是：**bus factor 与社区支持面需要谨慎评估**。
- **不接受 PR + 支持走 Discord**，意味着**外部很难直接贡献代码**，使用中冒出的问题主要靠 issue 与 Discord 反馈解决。
- **迁移 / 兼容面有硬边界**：不加载为 Postgres 编译的 C 扩展二进制、PL/Python 等不支持、服务器编码只有 UTF8、v0.3→v0.4 需 dump/restore。**"兼容 Postgres 18"是指 wire 与 SQL 方言层面，不等于"DBA 现有的一切都照搬可用"。**

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [malisper/pgrust](https://github.com/malisper/pgrust) |
| 描述 | `Postgres rewritten in Rust, now faster than Postgres and Clickhouse` |
| 许可证 | **AGPL-3.0**（`LICENSE` 32,387 B）；派生自 PostgreSQL 的部分为 PostgreSQL License；JIT 代码生成器（`crates/tpde/`）移植自 TPDE（Apache-2.0 WITH LLVM-exception）与 Fadec/Disarm（BSD-3-Clause），见 NOTICE |
| 主语言 | **Rust**（README 自述「每一行都是 Rust」；shields `languages/top` 报 **64.5%**，**未核实该统计对应的具体语言名**） |
| 技术栈 | Rust；JIT 把查询计划编译成 **AArch64 / x86-64 机器码**（浏览器构建编译成 **WebAssembly**）；**基于线程的并发模型**；列式存储 **`pgrcolumnar`**；兼容 **PostgreSQL 18** |
| 关注度 | **6,100 Star / 249 Fork / 49 关注**（ungh.cc）；shields 报 **6.1k / 249**（并存，2026-11-27） |
| 开放 Issue / 贡献者 | **67 开放 Issue**（shields）；**贡献者 shields 报 1**——与 32,867 文件、3,400 函数的体量**不匹配**，**照实记录并注明这是 shields 口径**；README 自述用「we」，作者署名 Michael（`malisper`） |
| 维护状态 | **2026-04-20 创建**、**2026-11-18 pushed**（ungh）；README 称与少量早期设计伙伴合作、**目标 2027 Q1 生产可用**；**暂不接受 PR**、支持走 Discord；最新版本 **v0.4-beta**（README 明标为 beta） |
| 默认分支 | main |
| 发行版 | **4 Release**，最新 **v0.4-beta** |
| 体积 | **32,867 文件**（ungh 文件清单，**属下界**） |

## 功能与形态

以下均为 **README 自述**口径，未经实测：

- **定位与兼容**：Postgres 的 drop-in 替代，面向快速分析；wire 兼容 + SQL 方言兼容 **PostgreSQL 18**，驱动 / ORM / `psql` / 工具不改。`select version()` 会打印 `PostgreSQL 18.6 (pgrust 0.4-beta, build <commit>) on ...`。
- **Gravity 查询引擎**：向量化、push-based、JIT 编译；编译到 AArch64 / x86-64 机器码，浏览器构建编译到 WebAssembly，否则解释执行。跑所有查询与语句种类，对列式表与行存表一致。
- **并发与调度**：连接与并行查询用**线程**；**查询调度器**按优先级排布、调低长查询优先级；并行查询围绕 work stealing。README 把调度器与内存管理器称作针对「Postgres 停机四大元凶」其中两个。
- **自动内存管理器**：单一内存预算统管 buffer pool、列式缓存与运行中的查询；接近上限时**取消最占内存的语句**而非让 OS 杀库。
- **`pgrcolumnar` 列式表访问方法**：字典编码等多种压缩、zone maps、delete vectors、后台 compaction；MVCC 快照读、事务性写、WAL 记录（可崩溃恢复与复制到 standby）；支持行锁与 `sorted_by` 选项。
- **存储细节**：**流水线 fsync**（worker 在 fsync 完成前释放锁，因未确认前效果不可见而安全）。
- **扩展**：内置 pgvector、pg_cron、pg_stat_statements、pg_trgm、hstore、pgcrypto、postgres_fdw 及多数 contrib，用 `CREATE EXTENSION` 装；**不加载为 Postgres 编译的 C 扩展二进制**；PL/Python、PL/Perl、PL/Tcl 暂不支持。
- **分发形态**：浏览器版（`https://pgrust.com`，WebAssembly）；预编译自包含 tarball（自带 `bin/postgres`、`bin/initdb`、`bin/psql` 与 `share`，含 x86-64 / aarch64 / znver3 / neoverse-v2 / macOS 多种；Linux 需 glibc 2.34+，macOS 需 11+）；Docker 镜像 `malisper/pgrust`（与官方 `postgres` 镜像同 env / 同 data 卷形态）。**所有 tarball 均附 `.sha256`**。
- **v0.4-beta 新增（README 自述）**：Gravity 引擎；`pgrcolumnar` 成熟化；单一内存预算；`jsonb` 统计（`ANALYZE` 收集 jsonb 键值统计，planner 用其估算 `->`、`->>`、`#>`、`#>>`、`?`、`?|`、`?&` 过滤，默认开）；**condition cache**（列式表过滤结果在同批不可变数据上跨语句复用，`full` 为默认）；pgrust 自己的 `initdb` 与 `pg_cron` 1.6。
- **路线图（README 自述）**：instant forking、autoscaling（含 scale to zero）、planner 支持 JSON、undo log 的无 vacuum 设计、防坏计划的 adaptive planner、面向测试与嵌入的 pgrust mini 版。

## 使用前需要注意

- **⚠️ beta 阶段，别用于生产**：README 明标 v0.4-beta 是 beta，且自述**目标 2027 Q1 才达到生产可用**、目前只与少量早期设计伙伴合作。现在拿它护生产数据风险自担。
- **⚠️ 性能数字（1,600× 快于 PostgreSQL、3× 快于 ClickHouse）全部是作者自述、未经独立复现**：来自作者自己的博客 / 对比口径（冷运行、per query，且是拿 PostgreSQL 公布的结果做对比）。**本笔记未做任何基准测试，也未复现任何数字**；引用时务必带「作者自述，未经独立复现」。
- **⚠️ AGPL-3.0 对网络服务 / 商用有较强约束**：即便只是通过网络对外提供基于 pgrust 的服务，AGPL 通常也要求向使用者提供对应源码。**自托管或集成前，请先理解许可义务**；派生自 PostgreSQL 的部分仍是 PostgreSQL License。
- **⚠️ 贡献者口径异常，要警惕单一作者依赖**：shields 只报 **1 名贡献者**，与 **32,867 文件、3,400 个函数、4 个 Release** 的体量不符（可能只是统计口径问题）。无论如何，**社区支持面窄、bus factor 需要评估**。
- **⚠️ 不接受 PR、社区支持走 Discord**：README 明写**暂不主动接受 pull request**，想参与去 Discord；出了问题主要靠 issue 反馈。
- **⚠️ 兼容面有硬边界**：**不加载为 Postgres 编译的 C 扩展二进制**（需将扩展移植到 pgrust）、**PL/Python / PL/Perl / PL/Tcl 暂不支持**、**UTF8 是唯一服务器编码**、**v0.3→v0.4 的列式表需 dump/restore**。「兼容 Postgres 18」是 wire 与 SQL 方言层面，不等于现有一切照搬可用。
- **⚠️ 早先版本 README 曾出现 blog / Discord / email 等外部链接，且 README 含大量安装命令**：**本笔记一律不含任何安装、配置或使用步骤**，只做事实与判断的记录。
- **⚠️ 元数据存在多来源差异**：Star / Fork / Issue / 贡献者等来自 ungh.cc 与 shields.io，两处数值可能并存（如 6,100 与 6.1k），易变信息请以核验日期 **2026-11-27** 为界。

## 什么时候会再看

- **临近 2027 Q1、或它发布 v0.4 正式版 / v1.0 时**：看它是否兑现「生产可用」目标、release 说明里稳定性与兼容面有何变化。
- **需要独立、可复现的性能对比时**：回到 ClickBench 等公开基准，自己在同一机型上用同一数据与 SQL 复跑，**而不是引用作者的 1,600× / 3×**。
- **想做「一个库同时扛事务与分析」的技术选型时**：把 pgrust 与 DuckDB、ClickHouse、以及 Postgres 原生 + 列式扩展等方案放在一起按许可、运维成本、迁移成本对比。
- **需要确认许可可用性时**：AGPL-3.0 的合规边界（尤其网络服务场景）会直接影响能否落地。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [LakeDB：本地优先的多数据库桌面客户端](LakeDB-本地优先的多数据库桌面客户端.md)：同为数据库方向但形态相反——LakeDB 是「本地优先、连别人数据库的桌面客户端」，本篇是「服务端数据库引擎本身」；可对照「我们只是客户端 / 我们自己就是数据库」两种角色。

## 参考来源

- GitHub 仓库：<https://github.com/malisper/pgrust>
- 项目站点：<https://pgrust.com>
- 原文：`README.md`（21,325 B）、`LICENSE`（32,387 B，AGPL-3.0）
- 元数据来源：ungh.cc（`repos` / `releases` / `files`）与 shields.io 徽章（`stars` / `forks` / `issues` / `contributors` / `license` / `languages/top` / `last-commit` / `created-at`），均于 2026-11-27 核验

以上信息核验于 2026-11-27。
