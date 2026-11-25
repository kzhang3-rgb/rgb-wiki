# ai-image-manager：本地优先的 AI 照片管理器

> 记录这个面向 Windows 的本地优先 AI 相册工具（自然语言搜索 / 去重 / 人脸聚类 / 专业选片）；也记下三个使用前要点：**MIT 许可**、**仅 Windows 10/11**、以及**发布包内置 AI 模型（SigLIP / OPUS-MT / YuNet / SFace）并可选 DirectML GPU 加速**。

- 状态：草稿
- 最近核验：2026-11-24（阅读 `main` 分支 `README.md`、根 `LICENSE`（MIT 全文 1,067 字节）、文件清单（1,573 项）与顶层文档（含 `GUIDE.md`、`THIRD_PARTY_MODEL_NOTICES.md`、`licenses/`）、ungh.cc / shields.io 元数据、Release 列表；**未 clone、未安装、未导入任何照片、未启用任何云存储**）
- 适用范围：**桌面端 Windows 10 / 11（64 位）**；需 x64 处理器、建议 8 GB 内存（大型图库 16 GB+）、SSD；GPU 可选（支持 DirectML 的 NVIDIA / AMD / Intel）

## 核心结论

**项目自述（事实）**：描述为 `100% 本地 AI 图片管理器 — 自然语言搜索、智能去重、自动标签、人脸识别`。一句话——**围绕本地文件夹工作的"就地索引 + AI 检索 + 摄影工作流"桌面应用**。

**五个最该记住的点：**

1. **本地优先、就地索引**：照片、缩略图、EXIF、AI 向量与人脸特征**默认在本机处理与保存**；应用**读取你选定的照片文件夹，不要求先复制 / 迁移原片**，派生数据（数据库、缩略图、向量索引、模型）放在你指定的"应用数据目录"。
2. **四类本地 AI 模型分工明确**（见 `THIRD_PARTY_MODEL_NOTICES.md` / `licenses/`）：**SigLIP Base Patch16-224**（图像 + 文本嵌入，768 维，Apache-2.0）负责语义搜图 / 以图搜图 / 标签建议 / 视觉重复；**OPUS-MT zh→en**（CC BY 4.0）把中文查询本地译英；**YuNet**（MIT）做人脸检测与关键点；**SFace**（Apache-2.0）做 128 维人脸特征与人物聚类。
3. **AI 有助于 GPU 加速**：可用 **DirectML** 加速图像嵌入与人脸识别；探测或运行失败时**自动回退 CPU**。
4. **摄影工作流很集中**：浏览 / 筛选 / 人物整理 / 重复检测 / **PK·Duel + 甄选（Curate）专业选片** / 数据仪表盘 / 批量转换水印 / **生成单文件 HTML 分享页** / WebDAV、S3·R2·MinIO 云存储，都在同一个 App 内。
5. **发布包自带模型**：README 称正常安装后**首次使用无需额外下载模型**；安装形态有 `Setup.exe`、`.msi`（可选目录 + 系统级）与便携 `.zip` 三种（`Setup.exe` 与 `.msi` **请勿同机并存**）。

**我的判断（未经实测）**：这是"**本地优先照片管理 + 本地 AI 检索**"的一个功能相当完整实现，把"**就地索引**"和"**模型全本地**"这两点做成了核心卖点，对"长期照片库"这一真实场景是贴合的。需注意：**仅 Windows**，**89★ / 3 贡献者 / 11 开放 Issue** 的量级不算大；**自动更新依赖 `api.github.com` 等 GitHub 域名**（国内网络需自备代理，且浏览器扩展代理不会传给更新器）；人脸识别属**敏感性较强的处理**，隐私边界需自行评估。所有功能与描述**均照录 README，我未 clone、未安装、未运行**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [Uyoung666/ai-image-manager](https://github.com/Uyoung666/ai-image-manager) |
| 描述 | `100% 本地 AI 图片管理器 — 自然语言搜索、智能去重、自动标签、人脸识别` |
| 官网 / 下载 | <https://ai-image-manager.uyoungvision.cn>（README 提供官方网站入口） |
| 许可证 | **MIT**（根 `LICENSE`，MIT 全文 1,067 字节）；第三方模型见 `THIRD_PARTY_MODEL_NOTICES.md` 与 `licenses/` |
| 主语言 | **TypeScript 85.8%**（shields.io `languages/top`，2026-11-24）；文件构成 1,573 项中 `.ts` 782、`.tsx` 380、`.mjs` 150、`.sql` 70、`.json` 64、`.png` 38、`.md` 22 |
| 技术栈 | 桌面 **Electron 41 + Electron Forge** · 渲染 **React 19 + TanStack Router/Query** · UI **Tailwind 4 + Radix + shadcn/ui** · 数据 **SQLite + better-sqlite3 + Drizzle + LanceDB** · 图片 **Sharp / ExifTool / exifr** · AI **Transformers.js + ONNX Runtime + DirectML** |
| 关注度 | **89 Star / 10 Fork / 1 关注**（ungh.cc，2026-11-24）；shields 报 89 Star / 10 Fork |
| 开放 Issue / 贡献者 | **11 开放 Issue**、**3 贡献者**（shields.io，2026-11-24） |
| 维护状态 | **2026-05-15 创建**；`pushedAt` 2026-11-04、`updatedAt` 2026-11-09（ungh）；`last-commit` 徽章 "last saturday" |
| 默认分支 | `main` |
| 发行版 | **15 Release**（未达 ungh 30 条上限，视为完整；最新 **`v2.2.12`**，2026-11-21；`v2.2.11` 2026-11-18、`v2.2.10` 2026-11-17 …） |
| 体积 | **1,573 文件**（ungh 文件清单，属下界）。顶层含 `README.md` / `README.en.md` / `GUIDE.md` / `GUIDE.en.md`、`THIRD_PARTY_MODEL_NOTICES.md`、`licenses/`、`drizzle/`、`src/`、`scripts/`、`external-plugins/` |

## 使用前需要注意

- **⚠️ 仅支持 Windows 10 / 11（64 位）**：README 未承诺 macOS / Linux；本地开发需能编译 `better-sqlite3`、LanceDB、Sharp、ONNX Runtime 等原生依赖的 Windows C++ 构建环境。
- **⚠️ 自动更新依赖 GitHub 域名**：README 明确从 v2.2.1 起**以 GitHub Releases 为唯一长期来源**，更新器会访问 `api.github.com`、`github.com` 及 GitHub 附件域名；**浏览器扩展代理不会传给更新器**——国内网络下更新可能失败，需检查系统代理或手动下载。
- **⚠️ 人脸识别 / 视觉索引的隐私边界**：内置 **YuNet + SFace** 做本机人脸检测与特征，属**敏感生物特征处理**；README 声明默认本地、不上传照片、诊断包不包含照片 / 人脸 / 向量数据，**但诊断与云存储的边界请务必自行复核**（本笔记只记元数据与结构，不验证其行为）。
- **⚠️ 安装形态互斥 + 应用内更新差异**：`Setup.exe` 与 `.msi` **不能同机同时安装**；禁用更新器的 MSI 与便携 `.zip` **只能手动升级**；早期红叉自动更新的 MSI 需先用新版 MSI 覆盖安装一次。
- **⚠️ 第三方模型许可各自独立**：SigLIP（Apache-2.0）、OPUS-MT（CC BY 4.0）、YuNet（MIT）、SFace（Apache-2.0）**不因代码 MIT 而统一**；发布包内置模型，再分发需同时遵守各模型条款。
- **⚠️ 社区规模有限**：**89★ / 3 贡献者 / 11 开放 Issue**，热度与社区兜底有限；另有"官网"渠道下载，**安装包签名 / 公证情况我未核验**。

## 什么时候会再看

- 想给**本地长期照片库**找一个"**就地索引 + 自然语言搜图 + 人脸整理 + 选片**"都在一个 App 里的 Windows 工具时
- 想参考"**Electron + SQLite/LanceDB + Transformers.js/ONNX 本地推理**"的桌面端本地 AI 检索工程组织时
- 想对照其他"本地 AI 图像工具 / 照片管理"时（见"相关笔记"）

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [goku-image-to-svg-tool](goku-image-to-svg-tool-位图转SVG的Streamlit工具.md)：同为"**图像处理 + 本地引擎**"工具（本篇是照片管理与检索，那篇是位图矢量化），可对照"Electron 桌面"与"Streamlit Web"两种形态。
- [nowen-note](nowen-note-开源自托管的笔记与知识库.md)：都在讲"**数据留在自己手里**"——本篇是"桌面端本地优先"，那篇是"服务端自托管"，可对照两条数据自持路径。
- [qwen-image-local](qwen-image-local-在8GB显卡上本地跑Qwen-Image的桌面工具.md)：同为"**本地跑的 AI 图像桌面工具**"，可对照"检索/管理"与"生成"两类本地 AI 图像应用。

## 参考来源

- GitHub 仓库：<https://github.com/Uyoung666/ai-image-manager>
- README：<https://github.com/Uyoung666/ai-image-manager/blob/main/README.md>
- 最新 Release：<https://github.com/Uyoung666/ai-image-manager/releases/tag/v2.2.12>
- 元数据来源：ungh.cc（`repos` / `releases` / `files`）与 shields.io 徽章，均于 2026-11-24 核验
