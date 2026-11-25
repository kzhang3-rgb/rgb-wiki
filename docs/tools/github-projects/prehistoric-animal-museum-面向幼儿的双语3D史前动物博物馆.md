# prehistoric-animal-museum：面向幼儿的双语 3D 史前动物博物馆

> 记录这个**免费、开源、面向 2–6 岁儿童与其家长的双语 3D 史前动物博物馆**（React + three.js 的静态站点，覆盖陆地 / 天空 / 海洋），也记下三个使用前要点：**许可分层（代码 AGPL-3.0-only、原创内容 CC BY-NC-SA 4.0、品牌与商标独立保留）**、**无账号 / 无广告 / 静态资源、无运行时 AI 调用**、以及它是个**单人维护但热度很高**的项目。

- 状态：草稿
- 最近核验：2026-11-24（阅读 `main` 分支 `README.md`、`README.zh-CN.md`、根 `LICENSE`（AGPL-3.0 全文 34,523 字节）、`LICENSING.md`、根 `package.json`、文件清单（2,198 项）与顶层结构、ungh.cc / shields.io 元数据、Release 列表；**未 clone、未 `npm ci`、未运行、未访问线上站点**）
- 适用范围：**浏览器 Web**（静态站点，响应式适配手机 / 平板 / 桌面）；官方托管站见官网；本地开发需 **Node.js 20.19+**

## 核心结论

**项目自述（事实）**：描述为 `A free, open-source bilingual 3D museum where young children and their grown-ups explore prehistoric animals across land, sea, and sky.` README 定位——**"For curious children and the grown-ups willing to sit beside them."** 一句话——**面向幼儿与家长、可一起参观的免费 3D 史前动物博物馆**。

**五个最该记住的点：**

1. **"平静地观察"是设计初衷**：作者自述是因三岁女儿被电视里"追逐 / 打斗"的恐龙内容吓到，于是做一个**没有输赢、没有惊吓**、可自由转动模型、听**短介绍**的地方；手机 / 平板上可拖动旋转、捏合缩放。
2. **双语与"家长指南"**：首访跟随设备语言，**英文与简体中文**可随时切换且各自有可分享链接；旁白**永不自动播放**；"家长指南"覆盖**年代、化石发现地区、体型、食性、分类、参考来源**。
3. **覆盖海陆空三大类群**：README 列出**陆地 23 种、天空 8 种、海洋 14 种**展品（如霸王龙、剑龙、沧龙、风神翼龙等）；并说明**鱼龙、蛇颈龙等按"类群"呈现**，颜色 / 软组织 / 部分动作是"**基于证据的艺术重建**，非精确复原"。
4. **隐私取向明确**：**无需登录**、不问姓名与联系方式、**无广告 / 无会员 / 无付费墙**；模型 / 图片 / 旁白都是**预制静态资源**，README 称**无运行时对 AI 或广告服务的调用**（官方托管站另用 Cloudflare 统计）；"Compare with me" 里的**三项设置只存本地浏览器**，不上传、不入 URL。
5. **开源 + 内容许可 + 品牌保留分层**：**软件代码 AGPL-3.0-only**；**原创科普文字 / 旁白 / 展陈背景等原创内容 CC BY-NC-SA 4.0**（**不授予商业使用**）；**"Leon 做了个 / Leon Made This" 等品牌元素独立保留**（防冒充，但不妨碍改名 Fork）；第三方素材各依其原许可。

**我的判断（未经实测）**：这是一个"**面向低龄儿童、克制且隐私友好**"的开源 3D 科普项目，设计取舍（无自动播放、无输赢、家长指南、本地设置）相当清晰，且热度很高（1.2k★、被 HelloGitHub 推荐）。要注意的是**许可分层**：代码可商用（AGPL，但**网络服务需按 GPLv3 第 13 条提供对应源码**），而**原创内容 CC BY-NC-SA 4.0 明确不可商用**——想二次加工内容要先看清用哪一层。它还是**单人维护**（1 贡献者、0 开放 Issue），且**没有任何 Release**。所有功能与描述**均照录 README，我未 clone、未安装、未运行、未访问其线上站**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [s010s/prehistoric-animal-museum](https://github.com/s010s/prehistoric-animal-museum) |
| 描述 | `A free, open-source bilingual 3D museum where young children and their grown-ups explore prehistoric animals across land, sea, and sky.` |
| 官网 | <https://leon-made-this.work/museum/en/>（作者站 <https://leon-made-this.work/>）；中国大陆镜像 AtomGit：`leonleung/prehistoric-animal-museum` |
| 许可证 | **分层**：代码 **AGPL-3.0-only**（根 `LICENSE`，34,523 字节）；原创内容 **CC BY-NC-SA 4.0**（`LICENSES/CC-BY-NC-SA-4.0.txt`）；品牌元素独立保留（`BRAND_POLICY.md`）；第三方素材各依原许可（`THIRD_PARTY_NOTICES.md`） |
| 主语言 | **TypeScript**（shields.io `languages/top`，2026-11-24）；文件构成 2,198 项中 `.ts` 634、`.webp` 593、`.mp3` 340、`.txt` 231、`.json` 95、`.glb` 63、`.tsx` 46 |
| 技术栈 | 前端 **React 19 + TypeScript 6 + Vite 8 + three.js 0.185**；`tsx` 脚本做**静态站点构建与资源校验**；测试 **Vitest + Playwright**；资源为 **webp / mp3 / glb**；部署面向 **Cloudflare Pages** |
| 关注度 | **1,244 Star / 152 Fork / 4 关注**（ungh.cc，2026-11-24）；shields 报 1.2k Star / 153 Fork |
| 开放 Issue / 贡献者 | **0 开放 Issue**、**1 贡献者**（shields.io，2026-11-24） |
| 维护状态 | **2026-08-04 创建**；`pushedAt` 2026-11-22、`updatedAt` 2026-11-21（ungh）；`last-commit` 徽章 "november" |
| 默认分支 | `main` |
| 发行版 | **0 Release**（仓库未发布 Release） |
| 体积 | **2,198 文件**（ungh 文件清单，属下界），主体在 `src/`（1,946 文件）；顶层含 `README.md` / `README.zh-CN.md` / `LICENSE` / `LICENSING.md` / `BRAND_POLICY.md` / `CONTRIBUTING.md` / `THIRD_PARTY_NOTICES.md` / `ANIMAL_AUTHORING_GUIDE.md` / `package.json` |

## 使用前需要注意

- **⚠️ 许可分层，别混用**：**代码**是 AGPL-3.0-only（允许商用，但**经网络提供服务须按 AGPL 第 13 条提供对应源码**）；**原创科普文字 / 旁白 / 展陈背景等原创内容**是 **CC BY-NC-SA 4.0**，**不授予商业使用**；**品牌 / 商标独立保留**。二次使用前先确认落在哪一层，详见 `LICENSING.md`。
- **⚠️ 展品是"艺术重建"而非精确复原**：README 明示桑皮组织、颜色、部分动作是**基于证据的重建**，鱼龙 / 蛇颈龙等按**类群**呈现；**不宜当作精确科学资料引用**。
- **⚠️ 单人项目、无 Release**：**1 贡献者、0 开放 Issue、0 Release**；虽有很高星数，但**长期维护与版本发布无承诺**。
- **⚠️ 我的核验未触达运行**：我**只读了仓库文本与元数据，未 clone、未安装、未运行、未访问其线上站**；模型加载、性能、"无运行时 AI 调用"等均**未实测**。
- **⚠️ 多镜像 / 多入口**：GitHub 为主仓库，另有 **AtomGit 中国大陆镜像**，官方托管站在作者自有域名下；**各入口是否为同一版本我未逐一比对**。
- **⚠️ 素材体量较大**：仓库含大量 `webp`（593）、`mp3`（340）、`glb`（63）资源，**克隆 / 构建的磁盘与带宽开销需预留**。

## 什么时候会再看

- 想做一个"**面向低龄儿童、隐私友好、可家长陪同**"的开源互动科普 / 3D 展陈时
- 想参考"**代码 / 内容 / 品牌分层许可**"的写法（`LICENSING.md` + `BRAND_POLICY.md` + `THIRD_PARTY_NOTICES.md`）时
- 想对照其他"**交互式 Web 科普 / 教育内容**"项目时（见"相关笔记"）

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [dioramas](dioramas-用AI生成素材做电影感3D网站.md)：同为"**用 Web 技术做 3D 体验**"（three.js / 3D 网站），可对照两者在**素材来源**（人工重建 vs AI 生成）与**目标受众**上的差异。
- [jiangshan-map](jiangshan-map-中国历史交互地图时间轴.md)：同为**面向公众的交互式 Web 科普 / 教育内容**（一个是史前动物 3D，一个是中国历史地图时间轴），可对照"交互式科普"的不同题材与实现。

## 参考来源

- GitHub 仓库：<https://github.com/s010s/prehistoric-animal-museum>
- README：<https://github.com/s010s/prehistoric-animal-museum/blob/main/README.md>（中文版 `README.zh-CN.md`）
- 许可说明：<https://github.com/s010s/prehistoric-animal-museum/blob/main/LICENSING.md>
- 官网：<https://leon-made-this.work/museum/en/>
- 元数据来源：ungh.cc（`repos` / `releases` / `files`）与 shields.io 徽章，均于 2026-11-24 核验
