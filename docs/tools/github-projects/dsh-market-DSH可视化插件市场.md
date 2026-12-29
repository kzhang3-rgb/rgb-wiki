# dsh-market：把 1.2 万个插件装进 DSH 的可视化市场

> 一个「装进 DSH 里的插件市场」：浏览 1.2 万+ 社区插件、一键安装与更新，主题装完即热切换；**它本身只是客户端，目录来自外部策展仓 awesome-dsh-plugin**，安装源受目录约束、构建脚本默认拦截。本笔记未 clone、未运行、未复现。

- 状态：草稿
- 最近核验：2026-12-02（阅读 `main` 分支 `README.md`（34920 字节 / 34736 字符）、文件清单（490 项，ungh 下界）、`LICENSE`、ungh.cc / shields.io 元数据；**未 clone、未安装、未运行、未复现任何功能**）
- 适用范围：已经在用 `dsh web` 或 DSH 桌面端、想可视化浏览 / 安装 / 更新插件与主题的人；需要给团队做私有目录与策略管控的人

## 核心结论

**事实：**

- 官方描述（API 原文）："The plugin market inside DeepSeek Harness — browse, search, one-click install · DSH 可视化插件市场"；README 首句称"browse 12,000+ community plugins, install with one click, keep them updated"。
- **仓库是市场 app，不是目录本体**：README 明确插件列表来自策展仓 [awesome-dsh-plugin](https://github.com/awesome-dsh-plugin/awesome-dsh-plugin)，要向市场收录插件应去那里提 PR，而不是给本仓库提插件条目。
- 目录获取：每次打开都从 `awesome-dsh-plugin.com/plugins.json` 实时拉取（npm 映射与 star 数由 CI 每日刷新）；README 明确不内置快照，理由是「对每天增长的目录，过期答案不是降级而是错误」；中国下载区优先走 npm 镜像路由，可用 `DSHM_REGISTRY_URL` 指向自建镜像。
- 安装（README）：应用内 **Plugins → Add plugin**，输入包名 `dshmarket`（一个词、无连字符），安装后 Enable now，DSH Desktop 与纯 `dsh web` 都可用；命令行方式为 `dsh plugin --profile web add dshmarket` 后重启 `dsh web`；要求 **dsh web 0.1.0-rc.6 或更新**。
- 桌面端注意：README 明示在装有 DSH Desktop 的机器上跑 `dsh plugin --profile web add dshmarket` 可能「报成功」，但装进 `profiles/web` 而非桌面端使用的 profile，**不会在桌面端出现**；桌面端应走应用内 Plugins → Add plugin。
- 能力面（README）：AI 搜索、对话内 `/find-plugin`、AI 推荐、浏览 / 搜索 1.2 万+ 插件、宿主兼容性提示、截图、评论（经 giscus 接 GitHub Discussions）、收藏 / 分组 / 备注、主题一键装与热切换、插件一键安装、备份恢复（文件 / WebDAV / 私有 Gist）、单项或全量更新（含 What changed）、热启停、按需重启、启动失败恢复页、诊断页、加载顺序调整、AI fix、日志导出。
- 安全口径（README）：安装源限制在策展目录内；构建脚本默认被 pnpm ≥10 拦截，放行需逐包显式选择；终端 / CLI 面插件在装入 web profile 前会被标记；安装端点只接受同源 POST；每日一次匿名计数、可在设置关闭；备份可能含 profile 凭证，界面会警告；Gist 令牌从不发往公共加速服务；重启端点要求直连回环。
- 许可 **MIT**（`Copyright (c) 2026 fkysly and dsh-market contributors`）；主语言 TypeScript 81.5%；默认分支 `main`；README 末标注站点 <https://dshmarket.com>。

**判断（未经实测）：**

- 它的「市场」是客户端而非索引：发现广度取决于 awesome-dsh-plugin 的策展与每日 CI；目录维护与市场迭代是两条流水线，这点与自建索引的市场（如 dsh-plugins-store）路线不同。
- 它不只是货架，更像 DSH 的运维控制台：热启停写官方 `cordis.patch.yml`、宿主起不来时用恢复页挑插件、诊断页列加载顺序与残留目录——这些能力对「插件装多了起不来」的真实痛点更直接。
- 安全设计有层次（目录白名单、构建脚本门禁、静态权限扫描、同源 / 回环限制），但**静态扫描不是安全审计**，装进去的仍是第三方代码；README 自己也写「listing ≠ endorsement」。
- 命名容易混淆：本仓库站点是 `dshmarket.com`，而 DSH 生态里另有一个 `dsh-market.com`（dsh-web-ui 的创意工坊），两者不是同一项目。
- 可信度：README 对安装入口、安全边界、企业策略、恢复流程都写得具体；但本文**未 clone、未安装、未运行**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [dsh-market/dsh-market](https://github.com/dsh-market/dsh-market) |
| 描述（API） | The plugin market inside DeepSeek Harness — browse, search, one-click install · DSH 可视化插件市场 |
| 许可证 | **MIT**（`Copyright (c) 2026 fkysly and dsh-market contributors`） |
| 主语言 | **TypeScript 81.5%**（shields.io `languages/top`，2026-12-02） |
| 技术栈 | TypeScript 前端插件（宿主 DSH Web UI 设计 token 换肤）；目录来自外部 `plugins.json`；静态页 + 站点资源（据 README 与文件清单推断） |
| 关注度 | **13915 Star / 543 Fork / 16 关注**（ungh.cc，2026-12-02）；shields 徽章未逐字抓取，按此数应显示约 14k / 543 |
| 开放 Issue / 贡献者 | **23 开放 Issue**、**115 贡献者**（shields.io，2026-12-02） |
| 维护状态 | **2026-08-14 创建**；`pushedAt` 2026-11-30（ungh）；last-commit 徽章未逐字抓取，以 `pushedAt` 为准 |
| 默认分支 | `main` |
| 发行版 | **30 Release**（达 ungh 30 条上限，视为至少 30；最新 `v1.85.1` 2026-11-29） |
| 体积 | **490 文件**（ungh 文件清单，属下界）；顶层 tests:202、src:149、site:52、assets:32 |

## 功能与形态

- **安装与入口**：应用内 Plugins → Add plugin 输入 `dshmarket`；装好后在 dsh 0.2.1+ 的 Plugins 页用 Plugin Market 标签进入（0.2.0 及更早仅在 Settings → Plugin Market）；另可在侧边栏加自己的入口行。
- **发现**：分类 / star / 新上架排序、双语描述跟随界面语言、宿主兼容性提示（读 `engines.dsh` 或锁步 `@deepseek-ai/dsh-*` peers）、AppStore 式截图与评论、收藏 / 分组 / 备注。
- **AI 增强**：AI 搜索（默认关闭，仅在回车时花你的 Token）、对话内 `/find-plugin`（结果以卡片出现，不进入模型看到的对话）、按已装 / 收藏插件让 AI 推荐新插件。
- **安装与更新**：优先仓库验证过的 npm 包，其次作者预构建的 Release tarball，最后才回退全仓源码；按插件或全量更新，每行带 What changed；市场自身也用同一机制更新。
- **热启停与恢复**：开关写 profile 的 `cordis.patch.yml`（`- id: …` + `disabled: true|false`），DSH HMR 约 1 秒重组、无需重启；DSH 启动失败时提供 **Adjust plugins** 恢复页，由分离的重启助手在原地址提供服务。
- **运维与诊断**：诊断页汇总 bundle 栈、重复 loader 条目、依赖版本不匹配、多版本核心包、overrides、无效配置与残留目录；加载顺序可拖拽并按插件 before/after 规则给出建议；AI fix 复制诊断修复提示词。
- **备份与企业**：导出可读 JSON、WebDAV 每日自动备份、私有 Gist 同步；恢复先校验、失败回滚；企业侧支持私有目录、私有 npm、内部 Git、离线包与 `policy.json` 策略。
- **更新提醒**：自动检查默认关闭；开启后市场加载 30 秒起检、默认每 6 小时，运行期间持续，支持在 Plugins 图标上点标未读。

## 使用前需要注意

- **⚠️ 桌面端用 CLI 安装会「装错 profile」**：README 明确在装有 DSH Desktop 的机器上执行 `dsh plugin --profile web add dshmarket` 可能报成功，但装进 `profiles/web` 而非桌面端 profile，桌面端看不到；应改用应用内 Plugins → Add plugin。
- **⚠️ 宿主版本门槛与「静默禁用」**：要求 dsh web 0.1.0-rc.6+；更旧的宿主上市场会自行禁用并在浏览器控制台说明，Plugin Market 入口不出现通常就是这个原因（桌面端自带的 dsh 可能比 npm 版本旧）。
- **⚠️ 目录是外部策展，收录不等于背书**：插件列表来自 awesome-dsh-plugin；README 明示「listing ≠ endorsement」，装前应自行确认来源可信。
- **⚠️ 静态权限扫描不是安全审计**：市场会扫描文件访问、网络、运行命令等声明，并默认拦截构建脚本，但插件仍是第三方代码，扫描只降低盲装风险，不能证明安全。
- **⚠️ 备份可能含凭证**：profile 配置里的凭证可能随备份导出；WebDAV 仅 https 且拒绝私网目标，但上传前应看清界面警告，自行决定是否外传。
- **⚠️ AI 功能会花你的 Token**：AI 搜索、推荐与 `/find-plugin` 都调用你配置的模型；搜索默认关闭且只在回车时运行，推荐也只在点击时读取列表与消耗 Token。
- **⚠️ 热启停写的是官方补丁层，仍可能需重启**：无法热加载的改动会显示一键重启（仅限同源回环请求）；systemd 服务进程会自动隐藏该按钮，pm2 / launchd 需显式关闭 `allowRestart`。
- **⚠️ 本文未实测**：**未 clone、未安装、未运行、未审计源码**；功能描述来自 `main` 分支 README 与元数据，引用前请自行核对当前版本与站点行为。

## 什么时候会再看

- 想给 DSH 装插件但不想记包名与命令，希望可视化浏览、搜索、一键装与更新时。
- 插件装多了导致 DSH 起不来，需要恢复页 / 诊断页 / 加载顺序调整时。
- 需要给团队做私有目录、私有 npm 或安装策略管控时。
- 需要区分 `dshmarket.com` 与 `dsh-market.com` 两个相近名字的项目时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **必须对照的另一条市场路线**：[dsh-plugins-store：DSH 插件市场](dsh-plugins-store-DSH插件市场.md)——那篇是 **ZASENJC/dsh-plugins-store**，自动收录带 `dsh-plugin` + `deepseek-harness` 双 Topic 的仓库，自带固定 SHA 源码检查 + Linux 隔离沙箱验证与公开只读 API；本篇是 **dsh-market/dsh-market**，市场本体不建索引，目录取自外部策展仓 awesome-dsh-plugin，安装源受目录白名单约束。差异在「自建目录 + 沙箱验证」与「外部策展 + 客户端体验 / 热启停 / 恢复」。
- **它服务的宿主**：[deepseek-harness：DeepSeek 开源的 Agent 框架](deepseek-harness-DeepSeek开源Agent框架.md)——本篇是装进 DSH 的市场 app，那篇是宿主本体；理解 `cordis.patch.yml` 与 profile 才能理解它的热启停与安装路径。
- **最容易混淆的名字**：[dsh-web-ui：DSH Web 插件聚合生态](dsh-web-DeepSeek-Harness的Web插件聚合生态.md)——那篇自带创意工坊 `dsh-market.com`，本篇站点是 `dshmarket.com`；可对照「插件家族自带的资产工坊」与「独立的市场客户端」。
- **桌面端内置市场 vs 本篇**：[dsh-desktop：为 DeepSeek Harness 打造的插件化桌面端](dsh-desktop-为DeepSeek-Harness打造的插件化桌面端.md)——桌面端内置 DSH Community Market，本篇是按需装入 DSH 的市场 app；可对照「随桌面端出厂」与「用户自行加装」两条发现路径。
- **第三方精选列表对照**：[awesome-dsh-plugin：DeepSeek Harness 插件精选列表与市场索引](awesome-dsh-plugin-DeepSeek-Harness插件精选列表与市场索引.md)——那是按主题整理的外部 awesome 列表与索引，本篇是 DSH 内可安装的市场 app；可对照「文档索引」与「应用内市场」。

## 参考来源

- GitHub 仓库：<https://github.com/dsh-market/dsh-market>
- README / 许可：<https://github.com/dsh-market/dsh-market/blob/main/README.md>、<https://github.com/dsh-market/dsh-market/blob/main/LICENSE>
- 站点与目录：<https://dshmarket.com>、<https://awesome-dsh-plugin.com/plugins.json>
- 元数据来源：ungh.cc（`repos` / `releases` / `files`）与 shields.io 徽章，均于 2026-12-02 核验

以上信息核验于 2026-12-02：均按 `main` 分支 `README.md`、490 项文件清单与 `LICENSE`、ungh.cc / shields.io 元数据整理。**未 clone、未安装、未运行**；功能描述除 README 明确表述外为文件清单推断，未独立验证。
