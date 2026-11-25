# linuxdo-idea-ui：把网站伪装成办公软件的油猴脚本集

> 记录这套把 **Linux DO / X（Twitter）/ 小红书 / 知乎** 整页"换皮"成**飞书 / 钉钉 / 企业微信 / JetBrains IDE / 终端 TUI / Codex 桌面 app** 外观的 **Tampermonkey 油猴脚本合集**；也记下三个使用前要点：**MIT**、**纯前端改样式（自述"只换皮不碰数据"）**、以及**它没有任何 Release，只能从仓库根目录的 `*.user.js` 源码安装**。

- 状态：草稿
- 最近核验：2026-11-24（阅读 `main` 分支 `README.md`（约 21 KB）、根 `LICENSE`（MIT 全文 1,075 字节）、文件清单（229 项）与顶层 `*.user.js` 文件名、ungh.cc / shields.io 元数据；**未 clone、未安装任何用户脚本、未在浏览器中运行、未访问任何被"换皮"的站点**）
- 适用范围：**浏览器用户脚本**（需 Tampermonkey 或 Violentmonkey），作用域为 `linux.do`、`x.com`/`twitter.com`、`xiaohongshu.com`、`zhihu.com` 等站点

## 核心结论

**项目自述（事实）**：仓库描述为 `给 linux.do 换装的油猴脚本合集：JetBrains/Darcula IDE 风格、飞书 IM、钉钉 IM 三种外观，仅换皮不碰数据`。README 进一步说明它为 **Linux DO / X / 小红书 / 知乎** 定制"办公界面伪装外观脚本"，支持钉钉 PC 端、飞书 IM、企业微信 5.x、JetBrains IDE、终端 TUI 等多种风格，"只换皮，不碰数据——内容、链接、按钮与交互全部保留"。

**四个最该记住的点：**

1. **本质是"外观伪装"**：把非工作类信息流（论坛、微博、小红书、知乎）在视觉上重排成工作软件的聊天/IDE/终端界面，并含"防窥脱敏"（把真实头像/标题替换为随机工作群名、真标题下沉到消息行）。
2. **一片一脚本、同站互斥**：README 明确说明"同一站点内的不同外观脚本互斥，同一时刻对同一网站只启用一个外观"；包含 `linuxdo-im.user.js`（钉钉/飞书/企业微信三合一）、`linuxdo-idea.user.js`（JetBrains/Darcula）、`linuxdo-terminal.user.js`（Claude Code / Codex CLI TUI 外观）、`linuxdo-codex.user.js`（Codex 桌面 app 外观）、`x-im.user.js`、`xhs-im.user.js`、`zhihu-im.user.js` 与全站通用的 `doc-select.user.js`（按快捷键把页面圈选成飞书/Word 文档视图）等。
3. **大量依赖站点私有 API 与 DOM 重排**：中栏会话列表、右栏气泡详情、点赞/收藏/评论等"保留原生行为"，实现上要靠捕获/调用目标站点的接口并重写 `localStorage` 偏好——**站点改版即可能失效**。
4. **与 AI 编码工具有交集**：它单独做了 **Claude Code / Codex CLI 终端 TUI 皮肤**与 **Codex 桌面 app 皮肤**，可与其他"把编码 Agent 界面搬进别处/搬进别处"的项目对照（见"相关笔记"）。

**我的判断（未经实测）**：这是"**用用户脚本改写页面表现层**"这一路线的典型作品——**只动 CSS/DOM/`localStorage`，不改目标站数据**，因此风险面主要是"站点改版导致脚本失效"与"安装第三方脚本本身的信任问题"，而非数据安全。但它**没有任何 Release**（0 个），安装方式是打开仓库里的 `*.user.js` 点 Raw 后装进油猴，**脚本更新需要手动重装或依赖油猴的更新检查**；仓库热度不低（约 699★），却是**单人主导（2 贡献者）**的小项目。所有功能与描述**均照录 README，我未安装、未运行**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [czm15053/linuxdo-idea-ui](https://github.com/czm15053/linuxdo-idea-ui) |
| 描述 | `给 linux.do 换装的油猴脚本合集：JetBrains/Darcula IDE 风格、飞书 IM、钉钉 IM 三种外观，仅换皮不碰数据` |
| 许可证 | **MIT**（根 `LICENSE`，MIT 全文 1,075 字节；README 尾部亦标 `MIT © czm15053`） |
| 主语言 | **JavaScript 100.0%**（shields.io `languages/top`，2026-11-24）；文件构成 229 项中 `.js` 161、`.png` 55、`.md` 4、`.json` 3、`.yaml` 3 |
| 技术栈 | 纯前端 **用户脚本（UserScript）**，无构建工具；产物为仓库根目录 `*.user.js`（`linuxdo-im` / `linuxdo-idea` / `linuxdo-terminal` / `linuxdo-codex` / `x-im` / `xhs-im` / `zhihu-im` / `doc-select` 等） |
| 关注度 | **699 Star / 43 Fork / 0 关注**（ungh.cc，2026-11-24）；shields 报 741 Star / 49 Fork |
| 开放 Issue / 贡献者 | **5 开放 Issue**、**2 贡献者**（shields.io，2026-11-24） |
| 维护状态 | **2026-08-24 创建**；`pushedAt` 2026-11-13、`updatedAt` 2026-11-13（ungh）；`last-commit` 徽章 "today" |
| 默认分支 | `main` |
| 发行版 | **0 Release**（ungh 无 Release 记录） |
| 体积 | **229 文件**（ungh 文件清单）。顶层含 `README.md`、`LICENSE`、`.gitignore` 与多个 `*.user.js`；含 `snapshot/` 截图与各站子目录 |

## 使用前需要注意

- **⚠️ 没有任何 Release，安装依赖仓库源码**：仓库 0 个 Release/tag，只能打开对应 `*.user.js` 的 Raw 链接装进油猴；**升级不会自动发生**（除非油猴配置了脚本更新 URL），换新版本要重新安装。
- **⚠️ 它是"改写页面外观"的用户脚本，不是浏览器的隔离插件**：脚本运行在被伪装页面的上下文里，理论上可读写该页面的 DOM 与 `localStorage`；README 自述"不碰数据"，但**脚本代码本身的信任需你自行审查**（尤其涉及登录态站点）。
- **⚠️ 强依赖目标站点的私有接口与 DOM 结构**：列表/详情/点赞等"保留原生行为"靠抓取站内 API 实现，**站点一改版脚本就可能失效**；README 也提示"脚本更新后请硬刷新一次"。
- **⚠️ 用途涉及"办公伪装/防窥"**：其定位是让非工作页面看起来像工作软件。**是否符合你所在环境的设备/网络使用政策，由使用者自行判断**，本笔记不对用途合规性背书。
- **⚠️ 存在商标与非官方声明**：README 声明与 JetBrains、字节跳动（飞书）、阿里巴巴（钉钉）、OpenAI（Codex）等**无隶属关系**，均为其各自商标。
- **⚠️ 小项目 + 单人主导**：约 699★、**2 贡献者、5 开放 Issue**，长期维护无承诺；脚本数量多、覆盖站点多，回归测试成本高。

## 什么时候会再看

- 想找"**把网页整页换成办公软件外观**"的用户脚本，或想参考"**同一份数据、多套皮肤互斥切换**"的实现思路时
- 想参考"**用用户脚本重排站点 DOM + 捕获站内 API 来复刻 IM/IDE 交互**"的做法时
- 想对照"**把编码 Agent（Claude Code / Codex）界面搬进其他场景**"的皮肤类项目时（见"相关笔记"）

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [codex-chatgpt-web](codex-chatgpt-web-在Codex里用ChatGPT网页模型.md)：本篇包含 **Codex 桌面 app 外观**与 **Claude Code / Codex CLI 终端 TUI 外观**两套皮肤，那是**把 ChatGPT 网页模型接进 Codex 本体**的工具——可对照"**给编码 Agent 换界面**"与"**给编码 Agent 换模型来源**"两种不同玩法。
- [FluentRead](FluentRead-开源浏览器双语翻译扩展.md)：同为"**在浏览器里改写页面呈现**"的扩展/用户脚本，可对照"**改外观/伪装**"（本篇）与"**改内容/双语翻译**"两条路线的技术取舍。

## 参考来源

- GitHub 仓库：<https://github.com/czm15053/linuxdo-idea-ui>
- 元数据来源：ungh.cc（`repos` / `files`）与 shields.io（`stars` / `forks` / `issues` / `contributors` / `license` / `languages/top` / `last-commit`）徽章，均于 2026-11-24 核验
- README 与 `LICENSE` 原文：`raw.githubusercontent.com/czm15053/linuxdo-idea-ui/main/`（2026-11-24 读取）
