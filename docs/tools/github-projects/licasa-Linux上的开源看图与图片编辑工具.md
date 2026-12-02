# licasa：Linux 上的开源看图与图片编辑工具

> 面向 Linux 桌面、以看图为主并附带简单编辑器的开源应用，灵感来自 Google 的 Picasa Photo Viewer，可在全屏或浮动窗口中打开照片，号称覆盖从 JPEG / PNG 到 HEIC / AVIF / JPEG XL / 相机 RAW / Motion Photos 的多种格式。真正的看点是**它把"快看图 + 多格式解码 + 多发行版打包"当成 Linux 原生项目认真做**；但也要记住三点：**项目 2026-09-27 才创建、只有 2 位贡献者**，**Release 端点本次失败、发行包属未核实**，以及**它自带的测试素材另有一份许可，不等于项目许可证**。

- 状态：草稿
- 最近核验：2026-11-27（阅读 `README.md`（11,790 字节）、根 `LICENSE`（BSD-2-Clause，1,303 字节）、`tests/test-assets/LICENSE.MIT` 与 `tests/test-assets/modern/heif/COPYING.libheif`、604 项文件清单与 GitHub API 元数据；**未 clone、未构建、未安装、未打开任何图片**；Release 接口本次请求失败）
- 适用范围：**Linux x86-64 桌面**上快速查看与轻量编辑图片（含 HEIC / AVIF / JPEG XL / 相机 RAW / Motion Photos）的场景；**不覆盖**跨平台需求、重度修图，或对成熟度、长期维护有硬性要求的场景

## 核心结论

**项目自述（事实）**：README 描述它是 "以图片为先的查看器，附带简单的编辑器"，面向 Linux 桌面，**灵感来自 Google 的 Picasa Photo Viewer**；可**从文件管理器以全屏或浮动窗口打开照片**，目标是快速显示照片，支持从 JPEG、PNG 一直到 **HEIC、JPEG XL、相机 RAW、Motion Photos** 的多种格式（仓库描述还点出 **AVIF**）。README 明确声明它是**独立开源项目，与 Google 无隶属或背书关系**。仓库默认分支 `main`，第一方源码许可为 **BSD-2-Clause**（根 `LICENSE` 1,303 字节，版权人 "Sanxchep Sharma"，年份 2026），README 同时说明**第三方组件与测试素材各有其保留的许可证**。核验时元数据：**153 Star / 3 Fork / 2 关注**，**2 开放 Issue**、**2 贡献者**，**2026-09-27 创建、最近推送 2026-11-22**，共 **604 文件**，shields.io 报主语言占比 **46.7%**。

**我的判断（未经实测）**：这是个**很新的项目**（2026-09-27 创建，核验时约两个月），153 Star 却只有 2 位贡献者，热度与人力不匹配，**成熟度、长期维护与社区兜底都要自行评估**。工程形态上它是一套 **Qt / QML + C++** 的桌面应用（`qml/` 管界面、`src/` 管解码 / 编辑 / 导出 / 平台），打包覆盖 **AppImage、Ubuntu / Debian DEB、Fedora RPM、Arch、Snap** 多条 Linux 渠道，并内置对 **libavif / libheif / libjxl / libraw / Qt / rawspeed3** 等上游库的补丁与锁定文件（`packaging/patches/`、`packaging/*.lock.json`），看起来更偏"认真的 Linux 原生项目"，而不是玩具。但**发行包与版本号我未能核实**——Release 接口本次请求失败，README 正文里出现的 `0.9.8` 只是示例文案，不能当作我已确认的正式版本。**以上全部来自静态阅读，我没有 clone、构建、安装或实际打开任何图片。** 文档与元数据都指向一个功能面很宽的工具，但"能不能稳定跑、格式兼容到什么程度、编辑效果如何"都不在本次核验范围内。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [sanxchep/licasa](https://github.com/sanxchep/licasa) |
| 描述 | `Open-source image viewer and editor for Linux. View HEIC, AVIF, JPEG XL, RAW previews, and Motion Photos in fullscreen or floating windows.` |
| 许可证 | **BSD-2-Clause**（根 `LICENSE`，1,303 字节，版权人 "Sanxchep Sharma"，2026）；第三方组件与测试素材另有许可（见下） |
| 技术栈 | Qt / QML 界面 + C++（据 `qml/`、`src/`、`CMakeLists.txt` 判断）；shields.io `languages/top` 报 **46.7%**（语言名本次未记录） |
| 关注度 | **153 Star / 3 Fork / 2 关注**（GitHub API，2026-11-27） |
| 开放 Issue / 贡献者 | **2 开放 Issue**、**2 贡献者**（shields.io，2026-11-27） |
| 创建 / 最近推送 | **2026-09-27** 创建；**最近推送 2026-11-22**（`updatedAt` 2026-11-24） |
| 默认分支 | `main` |
| 发行版 | **未核实**（Release 端点本次请求失败）；README 安装示例中的版本为 `0.9.8`，`packaging/release-notes/` 收录到 `v0.9.8.md` |
| 体积 | **604 文件**（文件清单，属下界） |
| 测试素材授权 | `tests/test-assets/` 内含第三方测试素材及**独立**许可（`LICENSE.MIT` 1,072 字节、`modern/heif/COPYING.libheif` 44,366 字节），**不等于项目许可证** |

> 口径提醒：`sh_last-commit` 徽章显示 "last sunday"，`created-at` 显示 "september"，与 API 的 2026-11-22 / 2026-09-27 一致。Star / Fork / Issue / 贡献者均为**易变信息**，以 2026-11-27 为准。

## 功能与形态

- **看图为主、编辑为辅**：README 定位是"图片为先的查看器 + 简单编辑器"。核验到的 `qml/` 下有 `Main.qml`、`ImageViewport.qml`、`FullscreenSideMenu.qml`、`OpenDialog.qml`，以及编辑器面板 `EditorSession.qml`、`EditorCropContent.qml`、`EditorAdjustContent.qml`、`EditorExportContent.qml` 等。
- **两种查看形态、可多窗口**：README 用三段演示 GIF（纯文本描述：`assets/demos/open-photo.gif`、`floating-resize.gif`、`multiple-windows.gif`）展示"全屏打开照片""移动 / 缩放浮动窗口""同时开多个窗口并排列"；源码侧有 `WindowedMoveController.qml`、`WindowedZoomController.qml`、`window_manager.cpp`。
- **格式覆盖广**：README 自述支持 JPEG、PNG、HEIC、JPEG XL、相机 RAW、Motion Photos、AVIF。`src/plugins/` 的插件描述文件还列出 **apng、avif、heif、jp2（JPEG 2000）、jxl、qoi、raw**；`src/imaging/` 另有 PNG / PNM / TIFF / WebP / XPM / SVGZ 预览与**渐进式 JPEG** 解码。
- **动态照片与配对**：`src/media/` 含 `android_motion_photo.cpp`、`live_photo_pairing.cpp`、`motion_photo_playback.cpp`、`motion_photo_session.cpp` 等，针对 Motion Photo / Android 动态照片的播放与配对。
- **导出与 GPU 编辑**：`src/export/` 处理图片保存、动画导出、Motion Photo 帧导出；`src/imaging/compute/` 含 **CUDA** 与 **OpenCL** 两个编辑后端的设备实现（另有 `generate_cuda_edit_ptx.cpp` 生成 PTX）。
- **打包覆盖主流 Linux 发行版**：README 安装表列出 **AppImage、Ubuntu DEB（24.04）、Debian DEB（13 Trixie，实验性）、Fedora RPM（44）、Arch `.pkg.tar.zst`、Snap Store**；`packaging/` 提供对应 Dockerfile、spec、PKGBUILD 模板与安装脚本 `install-licasa-appimage.sh`。
- **构建与 CI 偏工程化**：根目录 `CMakeLists.txt` / `CMakePresets.json`，README 给出用 Docker 构建 DEB / AppImage 的流程；`.github/workflows/` 下有 `ci.yml`、`build-native.yml`、`publish-release.yml`、`snapcraft-build.yml`、`qualify-candidate.yml` 等大批工作流，`tools/`、`tests/` 下大量 Python 验证脚本。
- **界面多语言（Qt Linguist）**：`translations/licasa_sv.ts` 为瑞典语目录；README 说明 Settings → Language 提供 **System default / English / Svenska**，瑞典语基于贡献者 yeager 的 PR #7。

## 使用前需要注意

- **⚠️ 项目很新、贡献者少**：2026-09-27 创建，核验时约两个月，**仅 2 贡献者 / 2 开放 Issue**（2026-11-27），长期维护、迭代速度与社区兜底都有限；把它当作"值得关注的新工具"，而不是"久经考验的默认选择"。
- **⚠️ 发行包属未核实**：Release 端点本次请求失败，**无法确认是否存在正式发行包或最新版本号**；README 正文出现的 `0.9.8` 只是安装示例文案，不代表我已确认该 Release。
- **⚠️ 测试素材许可 ≠ 项目许可**：`tests/test-assets/` 内是**第三方测试素材**，带各自独立的许可文件（`LICENSE.MIT`、`COPYING.libheif` 等），**这些是测试资源的许可，不是 licasa 项目本身的许可证**。第一方源码的许可是根 `LICENSE` 的 **BSD-2-Clause**；再分发时第三方素材按各自条款处理。
- **⚠️ 只面向 Linux x86-64**：README 安装表全部是 Linux 发行版与 snapd，**未承诺 macOS / Windows 或其他架构**。
- **⚠️ 事实均为静态阅读所得，未实测**：**没有 clone、构建、安装或打开任何图片**，格式兼容性、解码性能、编辑与导出效果都未验证。
- **⚠️ 自建链条较重**：仓库对多个上游库打了补丁并锁定版本（`packaging/patches/` 覆盖 libavif、libheif、libjxl、libraw、Qt、rawspeed3、weston 等，另有多份 `*.lock.json`、`support-matrix.json`），自己构建需处理这些补丁与依赖，工作量不小。
- **⚠️ 易变信息只代表核验当天**：Star / Fork / 关注 / 开放 Issue / 贡献者 / 推送时间均为 **2026-11-27** 的快照，会随时间变化。

## 什么时候会再看

- 需要在 **Linux 桌面上快速查看** HEIC / AVIF / JPEG XL / 相机 RAW / Motion Photos 时。
- 想参考"**Qt / QML + C++ 的 Linux 原生看图 / 编辑器 + 多发行版打包（AppImage / DEB / RPM / Arch / Snap）**"的工程组织方式时。
- 想找"**给 libheif / libjxl / libraw / Qt 等编解码库打补丁并锁定版本**"的样板（一条少见的、把上游补丁收进仓库的做法）时。
- 复盘"**新仓库高 Star + 极少贡献者 + Release 未明**"这类信号的判读时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [squoosh](squoosh-浏览器内的图片压缩工具.md)：同为图像处理工具，那篇是**浏览器内**用 WASM 压缩图片，本篇是 **Linux 桌面端**看图与轻量编辑，可对照"云端 / 浏览器内处理"与"本地原生应用"两条路线。
- [slimdeer](slimdeer-自动调质的PNG与WebP图片压缩工具.md)：两者都围绕**现代图片格式**（PNG / WebP / JPEG / AVIF 等），那篇专注"自动调质压缩"，本篇专注"多格式查看与编辑"，可对照"压缩"与"查看"两类工具。
- [ai-image-manager](ai-image-manager-本地优先的AI照片管理器.md)：同为"图片相关应用"，那篇是 **Windows 上的本地优先照片管理 + AI 检索**，本篇是 **Linux 上的看图 + 编辑**，可对照"管理 / 检索"与"查看 / 编辑"两种定位。
- **相关对照**：[Hyprland：不依赖 wlroots、把平铺与外观一起自研的 Wayland 合成器](Hyprland-独立可定制的动态平铺Wayland合成器.md)——一句话记住它的取舍：Hyprland 是一个 **100% 独立**的动态平铺 Wayland 合成器，README 明确它**不用 wlroots、libweston、kwin、mutter**，而是自己实现合成、动画…。

## 参考来源

- 仓库主页与 README（核验日期 2026-11-27）：https://github.com/sanxchep/licasa
- 许可证文件（BSD-2-Clause，1,303 字节）：https://github.com/sanxchep/licasa/blob/main/LICENSE
- README 原始文件（11,790 字节）与根目录文件清单：https://github.com/sanxchep/licasa
- 测试素材许可（属测试资源、非项目许可）：`tests/test-assets/LICENSE.MIT`、`tests/test-assets/modern/heif/COPYING.libheif`
- 元数据（Star / Fork / 关注 / 贡献者 / 开放 Issue / 创建与推送时间 / 默认分支 / 文件数；`/releases` 请求失败）：GitHub REST API 与 shields.io，2026-11-27

以上信息核验于 2026-11-27：阅读了 `main` 分支的 `README.md`、根 `LICENSE`、测试素材许可文件与 604 项文件清单，并核对了 GitHub API 与 shields.io 元数据。**未 clone、未构建、未安装、未打开任何图片**；Release 端点请求失败，发行包与最新版本号属**未核实**。
