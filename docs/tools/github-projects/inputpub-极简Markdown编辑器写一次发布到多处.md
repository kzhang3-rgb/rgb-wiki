# inputpub：极简 Markdown 编辑器，写一次发布到多处

> 记录这个"写一次、发多处"的**纯前端 Markdown 发布器**（Milkdown 所见即所得 + X / Email / ChatGPT 等目标 + GitHub 仓库当 vault），也记下三个使用前要点：**仓库未声明任何许可证（无 LICENSE 文件）**、**凭据存在浏览器本地（无后端、无登录）**、以及它是个**体量很小、疑似停更**的个人项目。

- 状态：草稿
- 最近核验：2026-11-24（阅读 `main` 分支 `README.md`、`frontend/package.json`、文件清单（88 项）与顶层结构、ungh.cc / shields.io 元数据、Release 列表；**未 clone、未 `npm install`、未运行、未发布到任何平台、未接入任何账号**）
- 适用范围：**纯前端 Web**（在浏览器里编写与发布）；发布目标为 X / Email / ChatGPT / GitHub 仓库等；开发态需 Node.js + npm（Vite）

## 核心结论

**项目自述（事实）**：描述为 `Input here, publish anywhere`。README 一句话——**"a minimalist Markdown editor that publishes to X, Email, ChatGPT and more."** 一句话——**面向"写作 + 分发"的极简 Markdown 发布器**。

**四个最该记住的点：**

1. **极简写作**：基于 **Milkdown（Crepe）** 的所见即所得 Markdown 编辑器，**内容在本地自动保存**。
2. **一次写作、多处分发**：可发送到 **X、Email、ChatGPT 等**；也可把文件存进 **GitHub 仓库**当作 vault。
3. **插件化目标（destination）**：README 自述"新增一个发布目标 = 一个文件 + `frontend/src/destinations` 里的一行"。
4. **纯前端、无后端、无登录**：**API 目标使用你自己存在浏览器里的 token**；部署方式是 push 到 `main` 后由 GitHub Actions 自动发布到 **GitHub Pages**，自定义域名 `inputpub.com`。

**我的判断（未经实测）**：这是一条"**无后端 + 本地优先 + 插件式分发**"的轻量路线，优点是易部署（GitHub Pages）、无需服务端。但要留意：**仓库没有任何 LICENSE 文件**（shields.io 许可证徽章报 `not specified`），即默认"保留所有权利"，二次使用 / 分发 / 商用需自行确认授权；**体量小且维护疑似停滞**（19★、1 贡献者，最后 push 停在 2026-08-31，`last-commit` 徽章为 "august"）；**凭据存浏览器**意味着换浏览器 / 清缓存需重新配置，安全取决于本机与浏览器。所有功能与描述**均照录 README，我未 clone、未安装、未运行**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [inputpub/inputpub](https://github.com/inputpub/inputpub) |
| 描述 | `Input here, publish anywhere` |
| 官网 | <https://inputpub.com>（自定义域名，由 GitHub Pages 托管） |
| 许可证 | **未声明**（顶层无 `LICENSE` 文件；shields.io `license` 徽章为 `not specified`） |
| 主语言 | **TypeScript**（shields.io `languages/top`，2026-11-24）；文件构成 88 项中 `.ts` 31、`.tsx` 20、`.md` 8、`.json` 7、`.css` 4 |
| 技术栈 | 前端 **React 19 + TypeScript 6 + Vite 8 + Tailwind CSS 4**；编辑器 **@milkdown/crepe 7**；Markdown 解析 **micromark**（GFM）；纯前端（另有 `oauth-proxy/` 目录，作用我未核验） |
| 关注度 | **19 Star / 2 Fork / 1 关注**（ungh.cc，2026-11-24）；shields 报 20 Star / 2 Fork |
| 开放 Issue / 贡献者 | **9 开放 Issue**、**1 贡献者**（shields.io，2026-11-24） |
| 维护状态 | **2026-06-19 创建**；`pushedAt` 2026-08-31、`updatedAt` 2026-11-10（ungh）；`last-commit` 徽章 "august" |
| 默认分支 | `main` |
| 发行版 | **0 Release**（仓库未发布 Release） |
| 体积 | **88 文件**（ungh 文件清单，属下界）；顶层仅 `.gitignore` 与 `README.md`，主体在 `frontend/`（74 文件） |

## 使用前需要注意

- **⚠️ 未声明许可证**：仓库**没有 LICENSE 文件**（shields 报 `not specified`），默认即"保留所有权利"；若你要复用其代码做二次分发 / 商用，**需先向作者确认授权**。
- **⚠️ 小项目、疑似停更**：**19★、1 贡献者、9 开放 Issue**，且**最后 push 停在 2026-08-31**（`last-commit` 徽章 "august"）；长期维护与可用性**无承诺**。
- **⚠️ 无后端 = 凭据自理**：它是纯前端，**API 目标用你自己存在浏览器里的 token**；换浏览器 / 清缓存 / 换设备需重新配置，且**凭据安全取决于本机与浏览器**（我未核验其存储方式与加密）。
- **⚠️ 发布即"交出内容"**：向 X / Email / ChatGPT 等目标发布，意味着**你的文稿会发送给对应第三方服务**；涉及隐私或敏感内容前请自行评估各平台条款。
- **⚠️ 仓库含 `oauth-proxy/` 目录**：README 自述"无后端"，但文件清单里存在 `oauth-proxy/`（6 文件），**其用途与是否真"无后端"我未核验**。
- **⚠️ 功能描述未实测**：README 与 `package.json` 里的能力**均照录，我未 clone、未安装、未运行、未做过任何一次真实发布**。

## 什么时候会再看

- 想找一个"**无后端、本地优先、可一处写作多处分发**"的极简 Markdown 发布器时
- 想参考"**插件式发布目标（destination = 一个文件 + 一行注册）**"这种可扩展设计时
- 想对照其他 Markdown 编辑器 / 写作工具时（见"相关笔记"）

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [MarkDew](MarkDew-Typora风格的桌面Markdown编辑器.md)：同为 **Markdown 编辑器**，那是 **Typora 风格的桌面编辑器**（重编辑体验），本篇是**重"分发"的浏览器发布器**——可对照"编辑"与"发布"两种侧重点。
- [wiwme](wiwme-轻量级本地Markdown编辑器.md)：同为**轻量本地 Markdown 工具**，可对照两者的定位（本地编辑 vs 多平台发布）与实现复杂度。
- [mdldm-maitian](mdldm-maitian-自媒体多平台发布中控与数据看板.md)：同为"**一份工程描述驱动多平台交付**"，但那篇是**带浏览器自动化与账号后台操作的本机中控**，本篇是**纯前端 Markdown 发布器**（无后端、无账号自动化）。可对照"重账号运营自动化"与"轻量文本分发"。

## 参考来源

- GitHub 仓库：<https://github.com/inputpub/inputpub>
- README：<https://github.com/inputpub/inputpub/blob/main/README.md>
- 官网：<https://inputpub.com>
- 元数据来源：ungh.cc（`repos` / `releases` / `files`）与 shields.io 徽章，均于 2026-11-24 核验
