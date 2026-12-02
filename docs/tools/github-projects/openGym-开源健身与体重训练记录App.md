# openGym：开源的健身与体重训练记录 App

> 它是把"记录训练 + 看进步 + 体重管理"整套搬回自己盒子上的开源健身记录器：**一条 `docker compose up` 起服务，数据全在你自己的 `./data` 文件夹里**，还能装到手机主屏、离线用、跨设备同步。最需要记住的是它的**授权边界**：**openGym 自己的代码是 AGPL-3.0**，但**动作演示的图片与动画不在这个许可里**（© Aliaksandr Makatserchyk / Gym visual，**仅授权在 openGym 内使用**，非商业 fork 可原样保留并附署名，其它用途得自己找 gymvisual.com 授权）；另外它**公开承认整个项目是用 Claude Code 开发的**，且 **AI 教练与 MCP 服务器都是可选、默认关闭**。

- 状态：草稿
- 最近核验：2026-11-24（阅读 `main` 分支 README 全文（399 行）、根目录 `LICENSE` 首部（GNU AGPL v3 全文）、文件清单与顶层目录分布、ungh.cc 元数据与 Release 列表、shields.io 徽章；**未 clone、未 `docker compose up`、未部署、未建号、未安装 App、未跑同步、未启用 AI 教练或 MCP**）
- 适用范围：**自托管**（需 Docker + Compose，镜像发布在 `ghcr.io` 与 GitLab registry，amd64 + arm64）；客户端是**浏览器应用 + Capacitor 手机 App**（iPhone / iPad / Apple Watch / Android / Wear OS）；后端是 `node:http`，数据以 **JSON** 存在宿主机的 `./data`

## 核心结论

**一句话定位（README 自述）**：标题即"**the gym tracker you host yourself**"；"Why openGym"一节原话："**Most workout apps keep your data on their servers, push you towards a subscription, or vanish when the company does. openGym runs on your own box, keeps your data in a folder you control, and is yours to fork.**"并强调"**No account on someone else's server, no subscription, no ads, no telemetry. One `docker compose up` and it's running.**"

**三条最值得记的点：**

1. **"自持数据"是它全部定位的锚点**：数据存在宿主机的 `./data`（`db.json` / `state-<user>.json` / `audit.log` / `secret` 等），README 说"**Back up `./data` and you've backed up everything**"，且"**Passkey private keys never reach the server**"。它仍保留现代 App 的体验：可装到主屏、**Passkey（WebAuthn）**登录、离线可用、手机与电脑双向同步。**默认 `ALLOW_GUEST` 打开**（可"Continue without account"），注册模式、邀请制、密码登录都在 `.env` 里开关。
2. **开源功能很宽，但被清晰切成"核心 / 可选"两层**：核心是**训练计划 + 记录 + 进步分析 + 体重管理**（含 **5,632 个动作**的动作库、4 套起始计划、线性 / Greyskull / 双进阶 / 三进阶等进阶规则、估算 1RM、肌肉热图、体重曲线与对比照、从 FitNotes / Strong / Hevy / Apple Health 导入、**26 种语言**）；可选层是**AI 教练**（默认关，跑在你自己的服务器或手机上，**用你自己的 provider key**：Anthropic / OpenAI / Gemini / 任意 OpenAI 兼容端点 / Ollama）与 **MCP 服务器**（本地、**不属于 Docker 构建**）、以及各类集成（Apple Health、Health Connect、签名 webhook 到 Home Assistant / n8n / ntfy）。README 另设 **Modules**，可整块关掉不用模块（Body / Health / Motivation / Coach / 主题等）。
3. **它公开承认"用 Claude Code 开发"**：README 有"**How openGym is built**"整节，"**openGym is developed with Claude Code**……A large share of the code, tests and documentation is drafted in Claude Code sessions"，仓库里带一份 `CLAUDE.md`；同时说明"**A person decides and ships**（由人决定与发布）""**Tests hold the logic in place**""**The app itself doesn't need an LLM**"（默认安装不调用任何 AI 服务）。

**我的判断（未经实测）**：它是一个**功能面异常完整、且维护节奏很快**的开源健身 App（README 的 Roadmap 自述"**A release roughly every one to two weeks**"），把"自持数据"与"现代 App 体验"这两件通常矛盾的事放在了一起——代价是**你得像维护一台小服务器那样维护它**（Docker、HTTPS、passkey 的 `RP_ID`/`ORIGIN` 绑定、备份 `./data`）。**真正需要先看清的是授权**：AGPL 覆盖代码，但**动作媒体另有一层单独授权（且入站只有 180px 版本）**，这决定了"fork 后能不能商用 / 能不能换成自己的素材"。**我没有 clone、没有部署、没有建号、没有跑同步、没有装 App**，功能与体积口径全部来自 README 与元数据。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [DuarteSantos8/openGym](https://github.com/DuarteSantos8/openGym) |
| 描述 | "**The gym tracker you host yourself**"（README hero 口径）；GitHub 侧为健身 / 体重训练记录 App |
| 归属 | 账号 `DuarteSantos8`（**个人**，单作者主导）；Discord、Discussions、赞助（Buy Me a Coffee / Ko-fi / GitHub Sponsors）齐全；有赞助商 **ElfHosted**（代管托管） |
| 许可证 | **AGPL-3.0**（根 `LICENSE` 为 GNU AGPL v3 全文；README 徽章 `AGPL-3.0` 与 License 节均确认）。**但动作媒体不在此许可内**（见"使用前需要注意"①）；**贡献 PR 需签 CLA**（见②） |
| 主语言 | **JavaScript 87.8%**（shields.io `languages/top`，2026-11-24） |
| 技术栈 | **前端**：React 19 + Vite（React Router、Zustand），Docker 内构建为静态文件 · **后端**：纯 `node:http`，仅 3 个依赖（`@simplewebauthn/server` 做 passkey、`web-push` 做通知、`undici` 做 AI 教练的 provider 调用）· **`web/`**：nginx 托管前端并反代 `/api`（passkey 需同源）· **手机端**：同一套代码用 **Capacitor** 构建 · 数据全存 `./data` 下的 JSON |
| 关注度 | **23,692 Star / 3,174 Fork / 50 Watcher**（ungh.cc，2026-11-24）；shields.io 同日报 **24k Star / 3.2k Fork**（**两源一致**）。开放 Issue **224**、贡献者 **135**（shields.io，2026-11-24）。**关注度数据为 2026-11-24 快照** |
| 维护状态 | **2026-07-18 创建**；ungh 报 `pushedAt` **2026-11-23**（距核验日约 1 天，**非常活跃**）；README 自述"**roughly every one to two weeks** 一个版本" |
| 默认分支 | `main`（另有 GitLab 镜像 `gitlab.com/DuarteSantos8/opengym`，由 Actions 每次 push/发版同步，**只用于 CI 构建多架构镜像与 SBOM**） |
| 发行版 | **30 个 Release**（ungh.cc，触及约 30 条上限，属**下界**，可能更多），最新 **`v1.4.5`（2026-11-14）**；Roadmap 列出 v1.4.0–v1.4.5 已发（2026-10 / 11 月）、**v1.4.6 计划于 2026-12**。Android 另发 `.apk` + 同名 `.sha256` |
| 体积 / 目录 | `main` 分支 **22,793 个文件**；顶层分布：`catalogue` 19,699（动作数据与文本）、`frontend` 2,336、`api` 260、`fastlane` 100、`website` 93（其余为 `docs/`、`mcp/`、`assets/` 等） |
| 官网 / 文档 | 官网 <https://opengym.ch> ・在线 Demo <https://opengym.ch/demo/> ・API 文档 <https://opengym.ch/api.html>（`api/openapi.yaml`）・文档索引 `docs/README.md`（Self-hosting / Mobile / AI coach / Modules / Integrations / Wear OS 等） |

## 它能做什么（README 自述）

- **规划**：按星期编排的训练日程，动作库**超过 5,600 个**（Roadmap 口径 **5,632**）、带动画演示、可按肌肉在人体图上检索、可按你拥有的器械过滤；4 套起始计划（PPL / Upper-Lower / Full Body / 5×5）；超级组、热身组、递减组、rest-pause、计时动作、每动作休息时间、计划减载；也支持"**轮转（rotation）**"（A, B, C, A…）而不必绑定星期几；可加**自己的动作**（自己的图 / GIF / 短视频，**上传前在设备端剥离位置数据**）。
- **训练**：引导式训练（自动开练、按上次预填重量、组间休息计时、实时破纪录检测）；安静的训练屏（每动作一个菜单、组号即菜单，卡 / 列表视图）；可选 RIR / RPE 努力列；**杠铃/弯举杆/六角杆/Smith 机的算片器**（按你拥有的片重算，并可分"健身房"各自维护器械）；自重动作、单侧次数、屏幕常亮、休息提醒闪屏；左滑删组（可撤销）/ 右滑复制；金字塔组；机器被占时**一键换计划内备用动作并保留组次**；训练量实时显示在进度条末端。
- **进步**：按日程或按动作设**进阶规则**（线性、Greyskull LP、双进阶、三进阶、加时间），每条目标都会解释"为什么是这个数"，**漏掉的次数不加重量、停滞会触发减载**；估算 1RM 曲线、结构平衡比（Poliquin / Thibaudeau / ATG）、**一年活动热图**；三种肌肉图（训练量去向 / 仍在恢复 / 未被训练）；**体重曲线 + 目标线**（周变化率、可选减 / 增 / 保持区间）+ 时间线对比照（before/after 滑杆）；可事后编辑任何已存训练、补录纸面记录、改到正确日期（记录会按修正后的历史重算）。
- **账户与数据**：**Passkey（Face ID / Touch ID / 指纹）** + 每 profile 数据跨设备同步，密码登录可按实例开关，新设备用一次性验证码或二维码配对；两台设备同时编辑时**逐字段合并而非覆盖**；可从 FitNotes / Strong / Hevy（CSV 或 API key）与 Apple Health 体重导出**导入**，可导出为一份 JSON 或工作表格 CSV；可把计划分享成小文件或打印成 PDF；可选 **admin 面板**（邀请制注册 + 活动日志）；**26 种语言**（含从右到左的阿拉伯语 / 波斯语与繁体中文）。
- **手机与手表**：iPhone / iPad / Android App（**可独立使用——全部留在手机、无需服务器与账号**，也可连到你的服务器同步）；通知栏休息计时、提醒、与 Health Connect / Apple Health **双向**交换（训练写出、体重与每组心率读回）；可选"到健身房提醒"（默认关）；**Apple Watch App**（数码表冠打勾、手腕上 RIR/RPE、全屏休息倒计时、每组心率）；iPhone 小组件与 Live Activity；Android APK 分**三档**（Standard `openGym-X.Y.Z.apk` 动画 180px 约 **315 MB** / Plus 240px 约 **424 MB** / HD 360px 约 **760 MB**），**每个 APK 旁附 `.sha256`**，**APK 与 Play 版共用同一签名密钥**（可互换而不丢数据）。

## 怎么用（README 自述）

**自托管（核心路径，需要 Docker + Compose）：**

```bash
git clone https://github.com/DuarteSantos8/openGym
cd openGym
cp .env.example .env
docker compose pull      # 拉预构建镜像，amd64 + arm64（跳过则从源码构建）
docker compose up -d
```

打开 `http://localhost:8080`，点 **Create profile** 即可；**动作动画已打包进镜像，无需另下**。README 提示：**要在手机上用 passkey，需要一个域名上的 HTTPS**，那是 `.env` 里两行的事——`docs/SELF_HOSTING.md` 覆了 Cloudflare Tunnel / Caddy / Traefik / nginx，另有局域网 HTTPS、Mac + Tailscale、Kubernetes 的单独指南。镜像同时发布到 `ghcr.io/duartesantos8/opengym-{api,web}`（`docker-compose.yml` 默认拉这里）与 `registry.gitlab.com/duartesantos8/opengym/{api,web}`。

**关键 `.env` 项（README 配置参考表，节选）**：`RP_ID` / `ORIGIN`（passkey 绑定的域名与完整 URL）、`WEB_PORT`（默认 8080）、`SESSION_DAYS`（默认 90）、`ADMIN_UIDS` / `FIRST_USER_ADMIN` / `INVITE_ONLY` / `ALLOW_GUEST`（默认开）/ `PASSWORD_LOGIN`（默认关）、`AUDIT_LOG`（默认开）/ `AUDIT_IP`（默认 `off`）、`API_TARGET`（`default` 或带 Claude Agent SDK 与 Codex CLI 的 `coach`）、`COACH_DISABLED`。

**数据存放**：全部在宿主机 `./data`——`db.json`（profiles 与公开 passkey 数据）、`db.json.bak`、`state-<user>.json`（每个用户的计划 / 训练 / 体重 / 设置）、`audit.log`、`secret`（会话 cookie 签名键）。

## 使用前需要注意

**① AGPL-3.0 覆盖"openGym 自己的代码"，但动作媒体是另一层授权。** README 的 License 节用 `[!IMPORTANT]` 明写："**The exercise media is not covered by that license.** The stills and animations are © Aliaksandr Makatserchyk, **Gym visual** (gymvisual.com), **licensed for use in openGym only**: **180 px in this repository and on self-hosted servers, larger only inside the app packages**. **A non-commercial fork may keep them unmodified with the notice; anything else needs your own licence from gymvisual.com**"，并补一句"`catalogue/` 里的**动作文本**是 openGym 的、欢迎贡献"。**个人判断**：这条边界直接决定 fork 的用途——**自用 / 非商业 fork 可以原样留着（附署名）；一旦要商用或换素材，就要么自己找 Gym visual 授权、要么整体替换动作媒体**。别只看"AGPL 开源"这一个标签。

**② 贡献代码要签 CLA，且 AGPL 属于强网络传染性许可。** README 写明"pull requests are signed off once with the **Contributor License Agreement**（`CLA.md`）：**你保留自己作品的版权，openGym 可使用并 relicense 它**（好让 App 能长期留在 App Store 与 Google Play），**而每个以 AGPL 发布的版本始终保持 AGPL**"。**个人判断**：AGPL 意味着**你若把改版作为网络服务对外提供，须以同许可开放该版本的源码**；而 CLA 给了作者在你贡献内容上的再授权空间——**想深度参与或据以商用时，这两条要一起看清**。

**③ 默认关的 AI 教练与 MCP，是"可选但会触达外部"的功能。** AI 教练默认关闭，README 说它"**runs on your server, or on the phone alone, with your own provider key**（Anthropic / OpenAI / Gemini / 任意 OpenAI 兼容端点 / Ollama）"，且"**You approve every change**"；**MCP 服务器是本地、不属于 Docker 构建**（`mcp/README.md`），让 Claude Desktop 一类助手查询你的训练史、或把你口述的一次训练记下来。**个人判断**：默认安装不调用任何 AI 服务（README 也强调这点），但**一旦开启 AI 教练，训练数据会按你配置的 provider 发出去**（若选云端 provider，数据就离开你的盒子）——自持数据的前提是"你自己决定发不发、发给谁"。

**④ "自持数据"的另一面是"自担运维"。** 你要自己跑 Docker、配 HTTPS（passkey 依赖域名与 `RP_ID`/`ORIGIN` 一致，README 说"Login trouble is almost always an `RP_ID`/`ORIGIN` mismatch"）、并**定期备份 `./data`**。README 把"数据就是 `./data` 文件夹"当作卖点，但也意味着**丢了这个文件夹就等于丢了全部历史**；`db.json.bak` 只是"上次可读副本"的兜底。

**⑤ 手机 App 的三档体积不小，且 Google Play / Wear OS 仍在测试中。** Android APK 按动画分辨率分三档（约 **315 / 424 / 760 MB**），README 明确"**Every APK sits next to its `.sha256`**"、APK 与 Play 版**共用同一签名密钥**。Google Play 处于 **closed testing**（README 说"Google wants 12 testers for 14 days"），**Wear OS 仍是 beta**（随 Play 测试走）。这些"渠道 / 体积 / 签名"细节请以官方页面与 release 页为准；**我未下载、未安装、未校验任何 APK 哈希**。

**⑥ 项目公开承认用 Claude Code 开发——这既不是缺点，也不等于"代码没被验证"。** README 的专门一节把边界写清了：**由人决定与发布**、**训练逻辑有单元测试 / PR 跑前端·API·MCP 三套 CI**、**默认安装不依赖 LLM**。引用"AI 写的"这一事实时，请连同它也说明的三条边界一起引用。

**⑦ 未 clone、未部署、未运行、未审计。** 以上功能、体积、授权与配置全部来自 README、`LICENSE` 与元数据；我**没有 clone、没有 `docker compose up`、没有建号、没有安装 App、没有跑同步、没有启用 AI 教练或 MCP、没有审计源码**，不保证在特定环境可用或行为一致。

## 什么时候会再看

- 想**自持一份自己的训练 / 体重记录**（不交给订阅制 SaaS）时，先来查它的自托管步骤、`.env` 开关与 `./data` 结构。
- 想对照"**个人数据类应用，自己托管 vs 本地优先 vs 云**"三条路线时（见"相关笔记"）。
- 想研究"**AGPL-3.0 + 媒体素材另授权 + CLA 贡献**"这套组合怎么落到一个具体项目上时。
- 想看看"**用 Claude Code 开发、但由人把关并靠 CI 测试兜底**"这类项目的自我说明方式时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同为"AGPL-3.0 + 自托管 + 内置 MCP"**：[DocuSeal：自托管的开源电子签名与 PDF 表单平台](docuseal-开源自托管电子签名与PDF表单平台.md)——那同样是 **AGPL-3.0**（还叠了 Section 7(b) 附加署名条款）、**一条 `docker run` 自托管**、并**内置一个 MCP 服务器**把能力接给 AI Agent；本篇是 **AGPL-3.0**、`docker compose up`、可选 MCP。两篇的"**AGPL 到底开到哪一层**"（DocuSeal 是开源 / Pro 分层，本篇是代码 / 媒体分层）标注可合看。
- **同为"AGPL 自托管的个人数据应用"**：[Sure：面向所有人（也由所有人共建）的开源自托管个人财务应用](sure-面向所有人的开源个人财务应用.md)——那是把"**管钱**"搬回自己服务器（AGPL-3.0、Docker 自托管）；本篇把"**管训练与体重**"搬回自己服务器。两者在"**数据归谁、许可怎么定**"上是同一类问题。
- **同为"把个人数据握在自己手里"，但形态是本地优先 / 自托管对照**：[wealthfolio：本地优先的个人财务追踪器](wealthfolio-本地优先个人财务追踪器.md)——它是**本地优先**（数据存本机、桌面 + iOS + 自托管 Web）；[travel-roamradar：自托管的个人旅行中心](travel-roamradar-自托管的个人旅行中心.md)——它是**自托管到自己的 Cloudflare 账号**（且许可证是**非商业**的 PolyForm）。三篇可对照"**本地优先 / 自托管 / 自托管且在别人平台**"三种数据归属，以及各自许可（AGPL / 非商业）对使用范围的约束。
- **同为"自托管个人中心"的家庭服务器语境**：[travel-roamradar](travel-roamradar-自托管的个人旅行中心.md)（个人旅行）与 [Sure](sure-面向所有人的开源个人财务应用.md)（个人财务）与本篇（个人健身）——都属"**给一台自己管的服务器装上的一类个人数据应用**"，可合看它们**部署门槛、备份方式与隐私边界**的异同。

- **同属"把个人数据搬回自己盒子"的自托管应用**：[AI-Health-Steward：可私有化部署的家庭 AI 健康管家](AI-Health-Steward-可私有化部署的家庭AI健康管家.md)——那篇是**自托管 + AI 解读的家庭健康档案**（`docker compose` 起服务、多成员画像、手机端配对绑定、BYO 模型）；本篇是**自托管的健身 / 体重训练记录**。可对照两者在"数据归属 + 移动端 + 自带模型"上的做法。
- **同为"自托管 + AI 解读健身 / 健康数据"**：[ironm：看得到你全部数据的 AI 健身教练（Powered by Mirobody）](ironm-看得到你全部数据的AI健身教练.md)——那篇是**把你的健康数据交给 AI 解读、给出训练 / 饮食建议**的自托管教练（Powered by Mirobody）；本篇是**自托管的健身 / 体重训练记录**。可对照两者在"数据归属 + 移动端 + 自带模型"上的做法。

## 参考来源

- 仓库主页与 README 全文（399 行，核验日期 2026-11-24）：https://github.com/DuarteSantos8/openGym
- 许可证：https://raw.githubusercontent.com/DuarteSantos8/openGym/main/LICENSE（GNU AGPL v3.0 全文）；README "License" 节说明**动作媒体不在该许可内**（© Aliaksandr Makatserchyk / Gym visual），以及 CLA（`CLA.md`）与第三方声明（`NOTICE.md`）
- 元数据（Star / Fork / Watcher / 创建与推送时间 / 默认分支 / Release 列表 / 文件清单）：ungh.cc `repos`、`releases`、`files` 接口，2026-11-24
- 徽章值（stars / forks / issues / contributors / languages·top / license）：shields.io，2026-11-24
- 仓库内文档（README 指向）：`docs/SELF_HOSTING.md`、`docs/MOBILE.md`、`docs/AI_COACH.md`、`docs/MODULES.md`、`docs/INTEGRATIONS.md`、`docs/DATA_IMPORTS.md`、`api/openapi.yaml`、`mcp/README.md`、`CLAUDE.md`
- 官网与演示：<https://opengym.ch> ・ <https://opengym.ch/demo/> ・ <https://opengym.ch/api.html>
