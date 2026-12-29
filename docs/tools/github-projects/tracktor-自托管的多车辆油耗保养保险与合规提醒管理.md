# Tracktor：自托管的多车辆油耗、保养、保险与合规提醒管理

> 给有多辆车的家庭/小团队用的自托管车辆台账：油耗与里程趋势、保养记录、保险和污染/合规证书到期提醒、车队仪表盘，SvelteKit + SQLite，可跑在树莓派/家用服务器/$5 VPS。MIT、1.1k★、26 贡献者；README 醒目警告仍在活跃开发、务必备份，默认分支是 `dev`。

- 状态：草稿
- 最近核验：2026-12-29（读 `dev` 分支 `README.md` 前段（5,065 字符）、`package.json`、ungh 文件清单（707 项）、Release 与元数据；**未克隆、未安装、未创建车辆/加油/保险数据，未测试 Docker/VPS 部署、提醒邮件或迁移备份**）
- 适用范围：自托管 Web 应用（SvelteKit + SQLite/LibSQL、Node），面向个人或小车队；managed hosting 选项由第三方 Werkstatt 提供

## 核心结论

- **它是什么**：`javedh-dev/tracktor` 是自托管车辆管理应用，把多辆车的加油票、保养记录、保险与污染/合规证书、到期提醒和车队概览集中管理；目标是替代抽屉里的票据、邮箱里的 PDF 与“改天记下来”的保养日期。
- **做哪些事（README 摘录）**：Garage 多车辆与各自燃料类型/历史；Fuel tracking 每次加油与里程/油耗效率趋势；Maintenance log 每车完整保养历史与下一次保养；Compliance 管理保险/污染证书等到期提醒；还有仪表盘/Fleet 总览、费用/统计、CSV、定时提醒邮件等（由文件与依赖可见，README 前段未逐一截图验证）。
- **热度与工程**：ungh **1,057 Star / 88 Fork / 6 关注**；shields **1.1k Star / 89 Fork / 48 open Issue / 26 contributors / MIT / 顶层语言 58.7% / last_commit=last friday**；创建 2025-07-20，2026-12-20 更新与推送；**707 项文件**（`.svelte` 346、`.ts` 230、`.json` 42、`.md` 25、`.sql` 23、`.png` 11、无扩展名 9、`.yml` 6），`src/` 620、`docs/` 28、根 18、`i18n/` 18、`static/` 13、`.github/` 7、`site/` 2、`.claude/` 1；**16 个 Release**，最新 `2.2.0`（2026-12-09，“v2.2.x”），其前 `2.2.0-rc.1`（12-09，prerelease）、`2.1.0`（2026-08-07）。
- **包与分支**：`package.json` 版本 **2.2.1**、private、ESM、SvelteKit/Svelte 5、Tailwind、`@libsql/client`、bcrypt、nodemailer、pdfkit、zod、node-cron 等；默认分支 **`dev`**（非 main）；有 `LICENSE`（MIT）、CI 徽章、Docker tag 徽章与文档目录。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [javedh-dev/tracktor](https://github.com/javedh-dev/tracktor) |
| GitHub 描述 | Self-hosted vehicle management: fuel logs, maintenance, insurance, pollution certificates and reminders. SvelteKit + SQLite. |
| 许可 | **MIT**（根 `LICENSE`、README 徽章一致） |
| 主语言 | Svelte + TypeScript（`.svelte` 346、`.ts` 230；shields 顶层语言 58.7%） |
| 统计（ungh） | **1,057 Star / 88 Fork / 6 关注**；shields：**1.1k Star / 89 Fork / 48 open Issue / 26 contributors** |
| 创建 / 更新 / 推送 | **2025-07-20T03:13:13Z / 2026-12-20T13:22:28Z / 2026-12-20T13:36:35Z** |
| 默认分支 / Release | **`dev`**；**16 个 Release**，最新 `2.2.0`（2026-12-09，名为 v2.2.x），2.2.0-rc.1 同日、2.1.0（2026-08-07）在前 |
| 文件清单 | **707 项（ungh 下界）**：`src/`（620）、`docs/`（28）、根 18、`i18n/`（18）、`static/`（13）、`.github/`（7）、`site/`（2）、`.claude/`（1）；`.sql` 23 |
| 包信息 | `tracktor` **2.2.1**，private，type module；依赖含 `@libsql/client`、`bcrypt`、`csv-parse`、`node-cron`、`nodemailer`、`pdfkit`、`svelte-dnd-action`、`zod` 等；docs 28 项 |

## 功能与形态

**（一）多车台账。** Garage 添加/管理多辆车及燃料类型，Fuel 记录每次加油与里程/效率趋势，Maintenance 记录保养项目与下次到期，Compliance 追踪保险与污染证书等法定/合规文件，Dashboard 跨车队看费用与提醒；适合个人多车或家庭小车队。

**（二）自托管 + 多部署。** README 说可跑在 Raspberry Pi、家用服务器或 $5 VPS，“Your data stays yours”；devDeps 有 SvelteKit adapter-node/Svelte 构建链，CI 徽章有 GitHub Actions；根目录 18 项+ docs 28 项（可能含 Docker/升级/部署）；本笔记未实测部署。

**（三）提醒与导出。** 依赖含 `node-cron`、`nodemailer`，说明可定时任务与邮件到期提醒；`pdfkit` 可生成 PDF（保险/保养/证书导出或报表），`csv-parse` 支持导入/导出加油或车辆数据。README 前段未列出全部功能，具体提醒通道/模板需读 docs 与设置页。

**（四）商业化/托管链接。** README 给第三方托管 Werkstatt 的推广链接（带 `ref=tracktor&utm_source=github`，注明部分收入支持项目），并有 GitHub Sponsor 徽章；自托管是默认，是否用托管是可选。`site/` 2 项与 `.claude/` 1 项是附属站点/工具目录，与核心应用无关。

## 使用前需要注意

- **⚠️ 仍在活跃开发，作者要求常备份**：README 顶部就有 WARNING “Tracktor is under active development. Please keep regular backups of your data!”；48 open Issue、版本从 2025 年到 2.2.x 仍在快速演进，升级/迁移可能破坏数据库兼容，生产数据必须先备份。
- **⚠️ 默认分支是 `dev`**：克隆/部署默认得到开发分支而非 main；Release 2.2.0 与 package.json 2.2.1 也不一致（dev 已领先一版）。自托管应锁 Release tag 或明确 commit，不要盲拉 dev 上的未测变更。
- **⚠️ 敏感数据与自托管安全**：车辆、保险、住址/里程、邮箱及登录密码（bcrypt）都在自己数据库里；公网暴露需 HTTPS、反代、强口令、备份加密与及时更新，别把 SQLite/LibSQL 文件暴露或提交到 Git。截图里的车牌/保单号也算个人信息。
- **⚠️ 提醒与第三方服务**：邮件提醒走 SMTP/nodemailer，填写的服务器/账号密码可能被本地应用读取；托管选项 Werkstatt 是第三方并带推广分成，数据会到对方服务器；PDF/CSV 导出含敏感车辆/保险信息，分享需脱敏。
- **⚠️ 许可证与商业使用**：MIT 允许商用/修改/分发，需保留版权与许可声明；但项目仍活跃开发、无 SLA/安全审计，车队生产使用需自测与备份策略。
- **⚠️ 未实测**：未安装/启动/Docker 部署、未测试提醒邮件/PDF/CSV、未验证多语言与浏览器兼容；所有功能依据 README 前段与依赖推断。

## 什么时候会再看

- 自托管家庭/小车队的加油、保养、保险与合规到期管理，或替代纸质票据抽屉时。
- 参考 SvelteKit + SQLite/LibSQL 的全栈自托管 CRUD、定时提醒、PDF/CSV 导出与多语言设计时。
- 评估多车台账的隐私、备份、默认 dev 分支发布风险时。

## 相关笔记

- [返回 GitHub 项目收藏索引](README.md)

## 参考来源

- [javedh-dev/tracktor（GitHub）](https://github.com/javedh-dev/tracktor)
- [项目 README（dev 分支）](https://github.com/javedh-dev/tracktor/blob/dev/README.md)
- [项目官网/托管入口](https://tracktor.werkstatt.site/)
- [ungh.cc 仓库元数据](https://ungh.cc/repos/javedh-dev/tracktor)

> 核验说明：以上基于 2026-12-29 的 README 前段、package.json、文件清单、Release 与 ungh / shields 快照；未部署、未导入数据、未测试功能，稳定性、隐私与费用均未独立验证。
