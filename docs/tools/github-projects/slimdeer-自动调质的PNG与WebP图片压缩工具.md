# slimdeer：自动调质的 PNG / WebP 图片压缩工具

> 用 Rust 写的图片压缩工具：不设质量滑块，而是**为每张图自动搜索**"达到目标感知分数（SSIMULACRA2）的最小文件"，**输出 PNG 或 WebP**（也支持 JPEG / AVIF），**命令行与浏览器跑同一份代码**，浏览器端**图片不上传、在本机压缩**。使用前要点：**压缩率对比全部来自作者自述，本次未独立复现**；**浏览器版依赖 WASM 与内存，分辨率与单张耗时都有上限**；**仓库由 `heydeer/pngdeer` 改名而来**；**`pushedAt` 停在 2026-11-04**。

- 状态：草稿
- 最近核验：2026-11-27（阅读 `main` 分支 `README.md` 与文件清单（1,262 项）、`LICENSE`、`Cargo.toml`、ungh.cc / shields.io 元数据；**未 clone、未构建、未运行**）
- 适用范围：需要"自动选质量"把 PNG 或照片压到网页可发体积、且希望在本机或浏览器内处理、不把素材交给第三方在线服务的场景；**不是**要求逐像素无损、或需要覆盖冷门格式的场景

## 核心结论

**项目自述（事实）**：README 说明它为每张图**搜索"最小的、感知分数仍达到该图目标"的文件**，因此**没有质量滑块**。PNG 的输出是调色板 PNG（调色板大小 2 到 256 色，含与不含抖动），作者自述在等质量下**中位图比 TinyPNG 小 8–12%**，并附一张对 TinyPNG 与 8 个开源量化器的排行榜（180 张 PNG，用 SSIMULACRA2 打分，90 分表示 1:1 下不可分辨）。README 还称命令行（macOS / Linux）与浏览器（WebAssembly、多核）**跑同一份 Rust 代码、写出相同字节**；浏览器端**最多 40 兆像素**，命令行更多。除 PNG / WebP 外，还支持 JPEG（用 mozjpeg 重编码）、AVIF（libaom）、以及保持动画的 APNG（仍存 PNG）。项目**原名 pngdeer，自 0.3.0 起改名 slimdeer**，许可证 MIT。

**我的判断（未经实测）**：README 里所有体积与画质对比（含 8–12%、"比 TinyPNG 小 X%"）**都是作者自测、在作者自选的基准集上、TinyPNG 经由其 API 跑出**，属于**项目自述**，本次**没有独立复现**，不能当作中立结论。项目**极新**（2026-10-25 创建，核验时约一个月），却已有 581 Star，热度与年龄不匹配，值得当作"被推上台面的新工具"而非"久经考验的默认选择"。文件清单 1,262 项里**大量是 `vendor/` 下内置的 C/C++ 依赖**（libaom、libwebp、mozjpeg、simde、fast-ssim2 等），仓库偏重；**改名 / 转移**这件事本身也说明项目仍在快速定位期。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [heydeer/slimdeer](https://github.com/heydeer/slimdeer)（**原名 `heydeer/pngdeer`，已改名**） |
| 描述 | `Smaller images, same picture. Compress PNGs to PNG or WebP with automatic quality. PNG output is 8–12% smaller than TinyPNG at equal quality on the median image. Command line and browser.` |
| 许可证 | **MIT**（`LICENSE`，1,069 B） |
| 主语言 | **Rust 50.8%**（shields.io `languages/top`，2026-11-27） |
| 技术栈 | Rust + WebAssembly（浏览器版）+ CLI（据 README / `Cargo.toml` 归纳）；`vendor/` 内置 libaom、libwebp、mozjpeg、simde、fast-ssim2 等 C/C++ 依赖 |
| 关注度 | **581 Star / 49 Fork / 2 关注**（ungh.cc，2026-11-27）/ **589 Star / 49 Fork**（shields.io） |
| 开放 Issue / 贡献者 | **2 开放 Issue**、**2 贡献者**（shields.io，2026-11-27） |
| 维护状态 | **2026-10-25 创建**；`pushedAt` 2026-11-04（ungh）；`updatedAt` 2026-11-23 |
| 默认分支 | `main` |
| 发行版 | **未核实**（ungh `/releases` 请求失败） |
| 体积 | **1,262 文件**（ungh 文件清单，属下界） |

> 口径提醒：ungh 与 shields.io 的 Star 数**不一致**（581 vs 589），两源都记；Fork 数一致（49）。`LICENSE` 版权行为 "The slimdeer contributors"，未标注具体个人或组织。

## 功能与形态

- **自动质量搜索，无质量滑块**：README 说它按 SSIMULACRA2（90 分即 1:1 下不可分辨）对每张图搜索目标分数，取"达到目标的最小文件"；命令行可用 `--target 90` 手动指定分数。
- **PNG / WebP 两种主要输出，另有 JPEG / AVIF**：PNG 输出为调色板 PNG（2–256 色，含 / 不含抖动）；输出名以 `.webp` 结尾或加 `--format webp` 即写 WebP；`photo.jpg` 用 mozjpeg 重编码；`.avif` 用 libaom 编码；`.png` 动图（APNG）保持动画并保持时序。
- **命令行与浏览器同一份实现**：`brew install heydeer/tap/slimdeer` 安装，或从源码 `cargo build --release`（产物为 `target/release/slimdeer`）；浏览器版由同一 Rust 代码编译为 WASM，本地运行、图片不上传，代价是首次要加载 WASM 模块。
- **与 TinyPNG 的对比口径**：README 用一张 180 张 PNG 的排行榜（对 TinyPNG 与 pngquant / quantizr / exoquant / NeuQuant / FFmpeg / quantette / ImageMagick / Pillow 等）给出"同体积下高 / 低多少分"与"能追上 TinyPNG 画质的张数"，WebP / JPEG / AVIF 各有一段单独对比表。
- **浏览器演示与本地运行**：在线试用入口 https://heydeer.ai/open-source/slimdeer ；本地跑 Web 版为 `sh web/build.sh` 后 `python3 web/serve.py`（http://localhost:8770）。
- **许可证 MIT**，JPEG 输出基于 mozjpeg、AVIF 输出基于 libaom（README 附了 IJG 相关声明）。

## 使用前需要注意

- **⚠️ 压缩率对比全部来自作者自述、未独立复现**：8–12%、"比 TinyPNG 小 X%"等数字出自 README 自带的基准与排行榜（TinyPNG 经其 API 在 2026-10 跑出），本次**未 clone、未运行、未用任何图片验证**，不能当作中立第三方结论。
- **⚠️ 项目极新（2026-10-25 创建），改名未久**：原名 `pngdeer`、0.3.0 起改名为 `slimdeer`，仓库仍在快速定位期；`pushedAt` 停在 2026-11-04，截至核验已约三周无推送，成熟度与稳定性都需自行评估。
- **⚠️ 输出不是一律无损**：PNG 走调色板（2–256 色）路线，本身是**有损 / 减色**的取舍；WebP 会在"无损调色板图"与"满足目标的最低有损质量"之间取更小者；JPEG / AVIF 更是有损重编码。追求逐像素无损的场景不适合直接套用默认行为。
- **⚠️ 浏览器版受 WASM 与内存限制**：README 自述浏览器端上限约 40 兆像素（命令行更高），AVIF 是独立构建、按需加载（额外约 1.8 MB gzip），在 14 核 Mac 上单张可能要 10 秒到近一分钟——大批量、大分辨率并不适合走浏览器。
- **⚠️ 仓库偏重、含大量内置 C/C++ 依赖**：`vendor/` 下打包 libaom、libwebp、mozjpeg、simde 等，1,262 个文件大多来自此，首次 clone / 构建会明显偏慢。
- **⚠️ 元数据有两处不确定**：发行版**未核实**（ungh `/releases` 请求失败）；文件数为 ungh 文件清单结果，**只是下界**，实际可能更多。

## 什么时候会再看

- 需要**不手动调质量**就把一批 PNG / 照片压到网页可发体积时，参考它"自动搜目标感知分数"的思路。
- 想对比"**同一份 Rust 代码同时产出 CLI 与浏览器 WASM 版**"的工程组织方式（含 `vendor/` 内置编解码库、`web/wasm` 目标）。
- 想要一份**把压缩率对比、基准集构造、评分口径都摊开写**的工具说明（哪怕结论需自行复核）时。
- 复盘"**新仓库高 Star + 改名 / 快速迭代**"这类信号的判读时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。

## 参考来源

- 仓库主页与 README（核验日期 2026-11-27）：https://github.com/heydeer/slimdeer
- 浏览器演示入口（README 指向）：https://heydeer.ai/open-source/slimdeer
- 许可证文件：`LICENSE`
- 仓库元数据（Star / Fork / 关注 / 贡献者 / 开放 Issue / 创建与推送时间 / 默认分支 / 文件数；`/releases` 请求失败；**仓库由 `heydeer/pngdeer` 改名而来**）：https://ungh.cc/repos/heydeer/slimdeer 与 shields.io，2026-11-27

以上信息核验于 2026-11-27：阅读了 `main` 分支的 `README.md`、`LICENSE`、`Cargo.toml` 与 ungh.cc 文件清单（1,262 项），并核对了 ungh.cc / shields.io 元数据。**未 clone、未构建、未运行、未独立复现任何压缩率数据**；README 中的体积 / 画质对比均为项目自述，浏览器版性能与内存表现未实测。
