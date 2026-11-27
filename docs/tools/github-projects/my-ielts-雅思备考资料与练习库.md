# my-ielts：雅思备考资料与词汇练习库

> 一个**雅思备考资料 + 词汇练习的在线站点**（托管在 GitHub Pages）：把**雅思词汇真经、新东方雅思语法、听力 179 考点词、阅读 538 同义替换、顾家北 100 句写作**整理成**可练习 / 可检索的 Vue 单页应用**。使用前注意四点：**仓库没有 `LICENSE`**（默认保留版权、不可随意再分发，README 还明确写明"禁止将本项目用于任何商业目的"）、**内容是第三方书籍 / 课程资料的整理**（版权归原作者 / 出版社）、**口语栏目仍是 TODO**、本笔记**未 clone、未安装、未运行**（形态照录 README 与文件清单）。

- 状态：草稿
- 最近核验：2026-11-27（阅读 `master` 分支 `README.md` 与文件清单（3,977 项）、`package.json`、ungh.cc / shields.io 元数据；**未 clone、未安装、未运行**）
- 适用范围：备考雅思、想找**在线词汇 / 听力 / 阅读练习**的读者，以及想参考"**把备考资料做成在线练习站点**"的开发者；成品是**在线站点**（也可本地用 `pnpm` 构建），技术栈 **Vue3 + Vite + UnoCSS**

## 核心结论

**项目自述（事实）**：仓库描述为 `雅思词汇真经、雅思语法、听力 179、阅读 538  同义替换等。Everything during preparing for my IELTS exam.`。README 自述是"**雅思备考资料，包含词汇、语法、听说读写最出名的一些内容**"，并给出**在线地址** `https://hefengxian.github.io/my-ielts/#/`，首页口号为 **"Salvation lies within IELTS"**。栏目（README 原文）：**词汇** = 雅思词汇真经（刘洪波橙色的那本），含**雅思核心词汇、逻辑词群记忆法、原书音频**及**词列表 / 练习模式**（README 提到 **2026-03 新增打字练习模式**，感谢贡献者 `@Tommy1109255`）；**语法** = 新东方雅思语法，含**视频、讲义、思维导图**；**听力** = 基本概念与应试技巧、**听力 179 考点词**、`[WIP]` 雅思听力王语料库；**口语** = `TODO`（未开始）；**阅读** = **538 考点词同义替换**；**写作** = 顾家北手把手教你雅思写作 V6.0 —— **100 句翻译练习**。开发上，README 声明本项目**以 `Vitesse Lite` 为模板开发**、样式参照 `Flowbite` 与 `Flowbite Admin Dashboard`，需了解 **Vue3、TailWindCSS** 才能二次开发，命令为 `pnpm i` / `pnpm run dev` / `pnpm run build`，并**明确"禁止将本项目用于任何商业目的"**。

**我的判断（未经实测）**：这是一个把**备考资料做成在线练习站点**的"内容 + 前端"型项目——文件清单显示形态为 **Vue3 单页应用**（`src/` 仅 37 个文件：`App.vue`、`main.ts`、按栏目分的 `src/pages/`（`ielts` / `grammar` / `listening` / `reading` / `speaking` / `vocabulary` / `writing`）、若干 `*.json` / `*.js` 数据与 `parser.py` 脚本），大量体积其实是**媒体资源**（`public/` 共 3,919 项，其中 `public/vocabulary/audio/` **3,717 项**、`public/179_audios/` **179 个 mp3**）。价值主要在**资料整理与练习交互**，而非代码本身（自述基于 `Vitesse Lite` 模板）。三点需自行判断：**① 仓库没有 `LICENSE` 文件**，shields 报 `not specified`，意味着**默认保留版权、不可随意再分发**，README 还额外禁止商用；**② 内容是第三方备考资料的整理**（刘洪波词汇真经、新东方语法课、顾家北写作书等），**版权归原作者 / 出版社**，README 未声明来源与授权；**③ 站点已约 3 个月未推送**（`pushedAt` 2026-08-17），栏目里**口语为 TODO、听力语料库仍标 WIP**，属**部分未完成**的状态。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [hefengxian/my-ielts](https://github.com/hefengxian/my-ielts) |
| 描述 | `雅思词汇真经、雅思语法、听力 179、阅读 538  同义替换等。Everything during preparing for my IELTS exam.` |
| 许可证 | **未提供**（无 `LICENSE` 文件，shields 报 `not specified`） |
| 主语言 | **Vue 86.9%**（shields.io `languages/top`，2026-11-27） |
| 技术栈 | **Vue3 + Vite + UnoCSS**（据 `package.json`：`vue ^3.3.4` / `vue-router ^4.2.2` / `@vueuse/core`；`vite ^4.3.9` / `unocss ^0.53.0` / `typescript` / `vitest`；模板 `Vitesse Lite`，样式参照 `Flowbite`） |
| 关注度 | **4,424 Star / 488 Fork / 12 关注**（ungh.cc，2026-11-27）/ **4.4k Star / 488 Fork**（shields.io） |
| 开放 Issue / 贡献者 | **13 开放 Issue**、**7 贡献者**（shields.io，2026-11-27） |
| 维护状态 | **2023-07-15 创建**；`pushedAt` **2026-08-17**（ungh，已约 3 个月未推送）、`updatedAt` 2026-11-26（ungh） |
| 默认分支 | **`master`** |
| 发行版 | **未核实**（ungh `/releases` 请求失败） |
| 体积 | **3,977 文件**（ungh 文件清单，属下界） |

## 功能与形态

- **在线站点**：README 给出在线地址 `https://hefengxian.github.io/my-ielts/#/`（GitHub Pages 托管）；首页口号 **"Salvation lies within IELTS"**（README 用 `public/` 下的 light / dark 双主题 SVG 呈现，本笔记不引用图片）。
- **词汇（README 自述 + 文件清单）**：雅思词汇真经（刘洪波橙色的那本）——**雅思核心词汇、逻辑词群记忆法、原书音频**，含**词列表**与**练习模式**；README 提到 **2026-03 新增打字练习模式**（贡献者 `@Tommy1109255`）。文件清单显示词汇音频按**主题归类**（`public/vocabulary/audio/` 下从 `01_自然地理` 到 `22_时间日期` 共 22 类，合计 3,717 个文件）。
- **语法（README）**：新东方雅思语法，含**视频、讲义、思维导图**；文件清单中 `public/grammar/` 含《雅思基础语法配套课程讲义.pdf》与一张 `雅思语法.svg`。
- **听力（README）**：了解雅思听力与考试基本原则、技巧——**基本概念和应试技巧**、**听力 179 考点词**、`[WIP]` 雅思听力王语料库；`public/179_audios/` 有 **179 个 mp3**（对应 179 考点词）。
- **口语（README）**：标注 **`TODO`**（尚未开工）。
- **阅读（README）**：**538 考点词同义替换**；对应 `src/pages/reading/`（含 `538keyword.md`、`reading538words.js`）。
- **写作（README）**：顾家北手把手教你雅思写作 V6.0 —— **100 句翻译练习**；对应 `src/pages/writing/`（含 `100sentences.js`）。
- **站点形态（据文件清单 / `package.json`）**：**Vue3 单页应用**（`vue-router` 路由 + `unplugin-auto-import` / `unplugin-vue-components` 自动导入 + UnoCSS 样式），ESLint 用 `@antfu` 配置、测试用 `vitest`；部署侧有 `.github/workflows/deploy.yml`（GitHub Actions）与 `netlify.toml`（Netlify 配置）。

## 使用前需要注意

- **⚠️ 个人学习资料库 + 无许可证**：内容多为作者备考期间整理的资料，**版权 / 来源复杂**（词汇书、听力音频、课程讲义等第三方内容），**无 `LICENSE`** 意味着默认保留版权、不可随意再分发 / 商用——README 末尾更直接写明"**禁止将本项目用于任何商业目的！！！**"。**"能在线使用"不等于"可自由复制 / 再发布"**。
- **⚠️ 内容是第三方书籍 / 课程资料的整理**：如**雅思词汇真经（刘洪波）、新东方雅思语法、顾家北写作书**等，**版权归原作者 / 出版社**；README **未声明这些素材的来源与授权**，音频（`public/vocabulary/audio/` 3,717 项、`public/179_audios/` 179 个）是否获得授权**未核实**。
- **⚠️ 栏目未全部完成**：README 中**口语为 `TODO`**、听力语料库标 **`[WIP]`**；站点**部分栏目仍是占位状态**，功能并非全量可用。
- **⚠️ 默认分支为 `master`、且已数月未推送**：默认分支是 **`master`**（不是 `main`）；`pushedAt` 停在 **2026-08-17**（截至核验约 3 个月未提交），README 里提到的打字练习等更新也止于此前版本。
- **⚠️ 资料时效性跟随特定教材版本**：词汇、写作等栏目绑定**具体教材 / 课程版本**（如顾家北 V6.0、雅思词汇真经），**教材改版后内容未必同步**；雅思考试形式（如机考）变化也可能影响适用性。
- **⚠️ 本笔记未做任何验证**：**未 clone、未安装、未运行站点、未审计任何源码或资料内容**；文中栏目、规模与命令均**来自 README、文件清单与 `package.json` 本身**，词汇 / 音频 / 解析的准确性与完整性**未核实**。

## 什么时候会再看

- 想找一个**在线做雅思词汇 / 听力 / 阅读练习**的免费站点（尤其是**雅思词汇真经词表 + 原书音频 + 打字练习**）时。
- 想参考"**把备考资料整理成在线练习站点**"的组织方式（按栏目分页 + 音频资源 + 练习模式）时。
- 想对照"**无许可证的内容型学习仓库**"该如何**标注版权与取用边界**时（见下方互链对象）。
- 需要在自己的 Vue3 / Vite 项目里复用"**资料 + 练习 UI**"结构时（注意先自行判断授权）。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。

## 参考来源

- 仓库主页与 README（核验日期 2026-11-27）：https://github.com/hefengxian/my-ielts
- 许可证：**仓库无 `LICENSE` 文件**（shields 报 `not specified`）
- 仓库元数据（Star / Fork / 关注 / 贡献者 / 开放 Issue / 创建与推送时间 / 默认分支 / 文件数）：https://ungh.cc/repos/hefengxian/my-ielts 与 shields.io，2026-11-27

以上信息核验于 2026-11-27：Star 数与文件数可能变化；**"词汇 / 语法 / 听力 / 阅读 / 写作"栏目范围为 README 自述，文件数 3,977 为 ungh 镜像的下界**；`releases` 因 ungh 请求失败**未核实**。**未 clone、未安装、未运行、未审计内容版权**；资料准确性、音频完整性与授权状态均**未核实**。**⚠️ 仓库无 `LICENSE` 文件，默认保留版权且 README 禁止商用；资料版权归各原作者 / 出版社，再分发前须自行判断。**
