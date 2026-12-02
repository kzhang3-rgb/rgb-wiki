# chrome-adblock（Shield）：从 Brave 默认列表编译的 Chrome 广告与威胁拦截扩展

> 记录一个很"小"的 Manifest V3 Chrome 扩展：仓库本身就是扩展，规则已编译提交、没有构建步骤；拦截名单由 Brave 默认启用的过滤列表编译而来，另在运行时每 12 小时拉一次 Peter Lowe、URLhaus 与钓鱼域名列表。它最值得先看清的是**项目自有代码没有 LICENSE**，以及 `declarativeNetRequest` + `scripting` + `webNavigation` + `<all_urls>` 这组权限面。

- 状态：草稿（扩展版本 **1.3.3**）
- 最近核验：2026-12-02（阅读 `main` 分支 `README.md`、`NOTICE.md`、`manifest.json`、`background.js`、`popup.js`、`tools/build-rules.mjs` 头部、文件清单 25 项与规则文件体积，以及 ungh.cc / shields.io 元数据；**未 clone、未在 Chrome 加载、未浏览任何网站、未复现拦截效果、未审计全部脚本**）
- 适用范围：**Chrome 121 及以上**；愿意用「开发者模式 → 加载已解压的扩展程序」手动安装、并接受 `git pull` + 手动重载来更新的用户

## 核心结论

**事实：它是一个"仓库即扩展"的 MV3 项目，没有发布包也没有构建步骤。** `manifest.json` 声明 `manifest_version: 3`、名称 **Shield – Ad & Threat Blocker**、版本 **1.3.3**、最低 Chrome **121**；README 明说"编译后的规则已提交，仓库文件夹就是扩展"，安装方式是 `git clone` 后在 `chrome://extensions` 打开开发者模式、点「加载已解压的扩展程序」选中该文件夹；更新是 `git pull` 后点扩展卡片上的重载图标。仓库**没有 Release**，也没有提到 Chrome 应用商店上架。

**事实：静态规则来自 Brave 默认启用的过滤列表。** `NOTICE.md` 说明 `rules/*.json` 与 `cosmetic/*` 由 `node tools/build-rules.mjs` 从 **Brave Shields 默认启用**的列表生成，来源包括 Brave 的列表与 URL 清理数据（MPL-2.0）、EasyList / EasyPrivacy（GPL-3.0 或 CC BY-SA 3.0）、Fanboy 的 cookie 提示与移动通知列表（GPL-3.0 或 CC BY-SA 3.0）、uBlock Origin 的 uAssets（GPL-3.0）；项目自己的补充规则在 `tools/custom-filters.txt`，编译时一并并入。核验时规则文件体积约为：`ads.json` 2.28 MB、`privacy.json` 2.25 MB、`clean-urls.json` 1.72 MB、`annoyances.json` 281 KB、`threats.json` 249 KB；外观规则为 `generic.css` 1.20 MB 与 `specific.json` 1.73 MB。

**事实：运行时还会自己下载三份名单。** `background.js` 里定义了三路 feed：**Peter Lowe 的广告服务器列表**、**URLhaus 恶意域名列表**、**钓鱼域名列表**；通过 `chrome.alarms` 每 **12 小时**更新一次，每份最多保留 **30,000** 个域名。内置一份 **16 个加密挖矿域名**的种子列表，保证首次安装、feed 还没下载时也有基本防护；另有 `NEVER_BLOCK_TREE` / `NEVER_BLOCK_EXACT` 保护 Google、Microsoft、Apple、Amazon、GitHub、Cloudflare、Wikipedia 等大域及其子域，防止威胁名单误伤把大半个网打挂。

**事实：默认对 YouTube 暂停，并带一套优先级。** 默认暂停站点为 `youtube.com` 与 `youtube-nocookie.com`（后者用于嵌入播放器），在弹窗里显示为"已暂停"、可手动恢复；规则优先级为静态广告规则 1、站点允许 20、威胁拦截 30、本次放行 40——**暂停站点能压过广告规则，但压不过威胁规则**。威胁命中时顶层导航会跳到扩展自带的 `blocked.html` 警告页，其他资源类型直接丢弃；只有警告页自身作为顶层标签时才能"继续前往"，并只对该主机加一条会话级放行规则。

**事实：它把外观拦截拆成"通用样式表 + 按站点选择器"两层。** 通用元素隐藏以**注册的 content script CSS** 形式在 `document_start` 注入，暂停站点与名单豁免站点被排除；站点特定选择器在每次顶层导航提交后按 hostname 与逐级父域查表，再用 `chrome.scripting.insertCSS` 注入。`content/adshield.js` 是针对 `fandom.com` 上 Ad-Shield 反拦截的定点处理。

**判断：它更像"把 Brave 的默认防护搬进一个可读的 MV3 扩展"，而不是通用广告拦截器。** 没有元素选择器、没有订阅管理 UI、没有 Web Store 分发、没有多浏览器打包；优点是**规则生成链路可复现**（`tools/build-rules.mjs` + 已提交的产物）、代码量小（25 个文件）、运行时逻辑集中在一个 `background.js` 里，适合当 MV3 `declarativeNetRequest` 的阅读样本。对普通用户，它的安装与更新成本明显高于商店扩展。

**判断：许可与权限是两处必须先看清的边界。** 仓库**没有 `LICENSE` 文件**（shields 报 `not specified`），`NOTICE.md` 只说明生成文件带有上游列表的许可；这意味着**项目自有代码默认保留所有权利**，不能因为"在 GitHub 上"就当成可自由复用的开源代码。权限侧则拿到 `declarativeNetRequest`、`declarativeNetRequestFeedback`、`storage`、`alarms`、`scripting`、`webNavigation` 与 `<all_urls>`，能对所有 http/https 页面注入 CSS / 注册脚本并观察导航——**这是扩展形态里相当宽的一档**。

## 项目信息

| 项 | 内容 |
| --- | --- |
| 仓库 | [livid/chrome-adblock](https://github.com/livid/chrome-adblock) |
| 产品名 | **Shield – Ad & Threat Blocker**（`manifest.json` 的 `name`） |
| 归属 | 个人账号 livid（GitHub 仓库 `description` 为空，未写作者信息） |
| 许可证 | **未指定**：仓库无 `LICENSE`；`NOTICE.md` 仅说明 `rules/*` 与 `cosmetic/*` 的生成文件沿用上游列表许可（Brave MPL-2.0、EasyList 系 GPL-3.0 / CC BY-SA 3.0、uBO uAssets GPL-3.0 等） |
| 主语言 | **JavaScript 96.3%**（shields `languages/top`） |
| 技术栈 | **Manifest V3** + `declarativeNetRequest` 静态 / 动态 / 会话规则 + `chrome.scripting` 注册 content script 与注入 CSS + `chrome.alarms` 定时拉取 + `chrome.storage.local`；规则构建为 **Node 脚本**（`tools/build-rules.mjs`） |
| 关注度 | ungh **23 Star / 0 Fork / 0 watchers**；shields **23 Star / 0 Fork / 0 open Issue / 1 contributor**（2026-12-02 快照） |
| 活跃度 | **2026-11-11 创建**；`updatedAt` 2026-11-26T13:54Z；`pushedAt` 2026-11-26T04:49Z；默认分支 **`main`**；shields `last-commit` 显示 `last thursday` |
| Release | **0 条**（ungh 返回 0）；分发形态是"仓库即扩展"，无打包产物 |
| 文件规模 | **25 项**（ungh 文件清单） |
| 权限 | `declarativeNetRequest`、`declarativeNetRequestFeedback`、`storage`、`alarms`、`scripting`、`webNavigation`；`host_permissions: <all_urls>` |
| 规则集 | `ads` / `privacy` / `annoyances` / `threats` / `clean-urls` 五个静态规则集，默认全部启用 |
| 运行时 feed | Peter Lowe 广告服务器列表；URLhaus 恶意域名；钓鱼域名；每 **12 小时**更新、每份上限 **30,000** 域名 |
| 系统要求 | **Chrome 121+**；需手动加载已解压扩展 |

## 功能与形态

- **静态拦截**：广告、跟踪器、隐私侵入、烦扰元素、URL 清理、已知恶意 / 钓鱼站点，分别对应五个规则集，可在设置里按类别开关（`ads` 开关同时控制 `ads` / `privacy` / `annoyances`）。
- **威胁防护**：顶层导航命中威胁域名时重定向到 `blocked.html` 警告页；子资源直接 block；警告页可"本次继续"，只对当前主机加会话级允许规则。
- **动态 feed**：每 12 小时拉 Peter Lowe、URLhaus、钓鱼名单；内置 16 个加密挖矿域名种子；feed 失败时保留上一份可用副本。
- **误伤保护**：威胁名单写入规则前会过滤 `NEVER_BLOCK_TREE` / `NEVER_BLOCK_EXACT` 里的核心域名；默认暂停 `youtube.com` / `youtube-nocookie.com`。
- **外观拦截**：通用 CSS 在 `document_start` 注册注入；站点特定选择器按 hostname 与父域查表后按导航注入；对 `fandom.com` 的 Ad-Shield 有定点脚本。
- **站点级控制**：弹窗可暂停 / 恢复当前站点；暂停写入 allowlist，作用于主框架与子框架。
- **统计**：弹窗显示累计拦截数与"节省流量"估算；但 `onRuleMatchedDebug` 只在**未打包安装**时可用，其他安装方式不保留统计。
- **零构建安装**：仓库文件夹直接加载；更新靠 `git pull` + 手动重载；`node tools/build-rules.mjs` 仅在需要刷新内置列表时运行。

## 使用前需要注意

- **⚠️ 项目自有代码没有 LICENSE。** 仓库没有 `LICENSE` 文件，shields 报 `not specified`；`NOTICE.md` 只覆盖生成规则文件的上游许可。**默认按"保留所有权利"理解**，想复用代码 / 二次分发前应先向作者确认，不能因为有 `NOTICE.md` 就当开源。
- **⚠️ 权限面很宽。** `<all_urls>` + `scripting` + `webNavigation` + `declarativeNetRequestFeedback` 意味着扩展能对所有网页注册脚本、注入 CSS、观察导航，并读取规则命中的调试事件。**"广告拦截器需要这些权限"不等于"每个广告拦截器都该拿这么多"**——装前应接受这个信任边界。
- **⚠️ 规则会在运行时从第三方拉取。** 每 12 小时访问 `pgl.yoyo.org` 与 `malware-filter.gitlab.io`，名单内容由第三方维护，**可能在你不更新仓库的情况下改变拦截行为**；feed 只做域名格式校验与每份 30k 上限，**没有看到签名 / 校验和机制**。对"规则来源可审计"有要求的环境要单独评估。
- **⚠️ 没有商店分发，更新靠手动。** 需要开发者模式加载已解压扩展；`git pull` 后还必须点重载。**不会像商店扩展那样自动更新**，长期不同步会让规则与代码都停在旧版本。
- **⚠️ 误拦截与站点破坏风险仍在。** 项目用核心域名保护与默认暂停 YouTube 降低误伤，但过滤列表本身会随上游变化；`clean-urls` 会改写 URL，可能影响依赖 query 参数的站点。**出问题时先在弹窗暂停该站点，再判断是规则还是代码问题。**
- **⚠️ 统计只在"未打包安装"时有效。** 代码注释明确 `onRuleMatchedDebug` 仅对 unpacked 安装可用；换一种安装方式，弹窗里的累计拦截数与流量估算就不会更新。**不要把统计数字当准确计量。**
- **⚠️ 规则文件体积不小，Chrome 静态规则上限未验证。** 五个规则集合计约 6.3 MB，外观规则约 2.9 MB；Chrome 对静态规则数量与内存有上限，**本笔记未在浏览器里验证是否会触及上限或明显增加启动开销**。
- **⚠️ 项目很新且只有 1 位贡献者。** 2026-11-11 创建、23 Star、0 Fork、0 Issue、0 Release；**没有外部使用反馈可参考**，成熟度应按"个人新项目"评估。
- **⚠️ 本笔记未做任何实测。** 没有 clone、没有在 Chrome 加载、没有浏览任何网站、没有复现拦截或误拦截、也没有审计全部 JS；行为描述来自 `README.md`、`NOTICE.md`、`manifest.json`、`background.js` 与公开元数据。

## 什么时候会再看

- 想读一个**规则已编译提交、无构建步骤**的 MV3 `declarativeNetRequest` 扩展示例时。
- 想参考"**静态规则集 + 运行时域名 feed + 会话级放行 + 通用 / 站点特定外观拦截**"如何组合时。
- 想对照"**Brave 默认列表**"被单独打包成一个扩展后的覆盖范围与取舍时。
- 想研究"**威胁名单误伤保护**"（核心域名永不拦截、顶层导航警告页、会话放行）的写法时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- **同为"开源浏览器扩展"，但一个做翻译、一个做拦截**：[FluentRead](FluentRead-开源浏览器双语翻译扩展.md)——那篇是**开源（GPL-3.0）**的双语翻译扩展，有 WXT 工程、构建与多浏览器分发；本篇是**无构建步骤、仓库即扩展**的广告 / 威胁拦截器，且**自有代码未声明许可**。可对照"工程化扩展"与"小体积可读扩展"两种形态，以及数据流向（页面文本外发 vs 规则名单外拉）。
- **同为"GitHub 上的浏览器扩展"，代码开放程度相反**：[1zimu](1zimu-一字幕浏览器扩展.md)——那篇仓库只放安装包与 Issue 入口、**明确不是开源**；本篇仓库里就是完整扩展代码，**但没有 LICENSE**。可对照"仓库在 GitHub"的两种含义：有代码 ≠ 有许可。
- **同为"Chrome 扩展改变网页行为"，作用面不同**：[google-qr-sms-helper](google-qr-sms-helper-把Google扫码验证降级回短信验证的Chrome扩展.md)——那篇针对**一个特定验证流程**做降级改写；本篇是**全局请求拦截 + 外观隐藏**。可对照"单点改流程"与"全局拦截"两类扩展的权限面与误伤风险。

## 参考来源

- 仓库主页：<https://github.com/livid/chrome-adblock>（默认分支 `main`）
- README：<https://github.com/livid/chrome-adblock/blob/main/README.md>
- 第三方数据来源与许可：<https://github.com/livid/chrome-adblock/blob/main/NOTICE.md>
- 扩展清单：<https://github.com/livid/chrome-adblock/blob/main/manifest.json>
- 后台逻辑：<https://github.com/livid/chrome-adblock/blob/main/background.js>
- 规则构建脚本：<https://github.com/livid/chrome-adblock/blob/main/tools/build-rules.mjs>
- 自定义规则：<https://github.com/livid/chrome-adblock/blob/main/tools/custom-filters.txt>
- 规则与外观目录：`rules/`（`ads.json` / `privacy.json` / `annoyances.json` / `threats.json` / `clean-urls.json`）、`cosmetic/`（`generic.css` / `specific.json` / `no-generic.json`）
- 元数据来源：ungh.cc `repos/livid/chrome-adblock`、`files/main`、`releases`，以及 shields.io 徽章（`stars` / `forks` / `license` / `languages/top` / `last-commit` / `created-at` / `contributors` / `issues`）
- 核验时间：2026-12-02

以上信息核验于 2026-12-02；未 clone、未在 Chrome 加载、未浏览网站、未复现拦截效果、未审计全部脚本，行为描述均来自仓库文件与公开元数据。
