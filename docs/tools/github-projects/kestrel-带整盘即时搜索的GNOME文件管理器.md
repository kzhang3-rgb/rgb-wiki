# Kestrel：带整盘即时搜索的 GNOME 文件管理器

> 记录一个**面向 Linux / GNOME 的文件管理器**（`Stolly345/kestrel`），把 **Everything 风格的整盘即时搜索**做进 GTK4 文件管理器。三件最该先记住的事：**索引服务 `kestrel-indexd` 以 root 运行、用 fanotify 监听整个文件系统**（自述结果按调用者 uid / groups / ACL 过滤可见性，权限与隐私仍需自行评估）；**项目极新**（`master` 分支、2026-10-26 创建、2026-11-04 推送、1 位贡献者、20 Star），且 **Release 未核实**；**许可证与平台口径都存在不一致**——README 写 MIT OR Apache-2.0 双许可、但只抓到 `LICENSE-MIT`、shields.io 又报 `Apache-2.0`，而 README 正文列了多个发行版、"Limitations" 段却写"仅 Ubuntu 26.04 amd64 `.deb`"。（**未 clone、未构建、未安装、未运行**）

- 状态：草稿
- 最近核验：2026-11-27（阅读 `master` 分支 `README.md`（24,004 B）、`LICENSE-MIT`（1,067 B）、文件清单（206 项）与 ungh.cc / shields.io 元数据；**首抓 META/FILES/RELEASES 全失败，补抓成功**；**未 clone、未构建、未安装、未运行 `kestrel`、未验证任何功能**）
- 适用范围：想了解"**Linux 上 Everything 式整盘即时搜索 + 文件管理器**"这一方向的读者；以及愿意使用较新发行版、接受以 root 运行的索引服务、并自行评估系统权限与隐私的进阶用户。

## 核心结论

**项目自述（事实）**：Kestrel 自称是"**Instant whole-disk search, built into a file manager that feels at home on GNOME**"（内置在 GNOME 文件管理器里的整盘即时搜索），口号是"Everything-style search for Linux: every file on every local disk, found as you type, kept live by the kernel, and filtered to what you're allowed to see"。README 用一段"Why Kestrel"说明动机：Windows 上 Everything 可以打字即找到文件，Linux 只有零散的替代（`locate` 快但会过期、桌面搜索索引内容但回答"那个叫……的文件在哪"很慢），且**从未长在你已在用的文件管理器里**。核心机制上，README 自述：一个小型 **root 服务索引"每个本地文件系统"**（约 210 万文件 5 秒、约 230 MB 内存），用 **fanotify** 保持实时更新，配一个 GTK4 文件管理器，搜索框向该服务提问，整盘搜索"数十毫秒内返回"，且结果**只会包含你自己也能找到的文件**。隐私与安全上，README 自述：**任何用户都能查，但每个答案都按提问者自己的 uid、groups 与 ACL 过滤**（内核为连接报告这些）；他人私有目录里的文件永不出现；`content:` 以提问用户身份打开文件，由内核执行权限；每个用户有连接数与请求大小上限，服务运行在 systemd 的内存与任务限额下；**不可信文件在 bubblewrap 沙箱中打开**（归档解压与文档渲染：无网络、隐藏家目录、只有输出目录可写）；**内置 7-Zip**（官方 26.05 build，按公布的 SHA-256 校验）。构建与许可上，README 自述用 **Rust**（crates 分为 `crates/kestrel` GTK 应用、`crates/kestrel-indexd` 索引服务、`crates/kestrel-index` 索引/扫描/查询语言、`crates/ks` 命令行），**GTK4 + libadwaita**，libgit2 编译内置，构建需 **Rust 1.88+**；License 段写 "**MIT OR Apache-2.0**"（二选一）。

**我的判断（未经实测）**：这是一个**目标明确、单点做强、但非常年轻**的项目（**未经实测**其功能是否如其自述般工作）。亮点在于把"整盘即时搜索"这一在 Windows 上由 Everything 定义、在 Linux 上长期缺位的体验，**直接塞进文件管理器本体**，并用 fanotify + 内存索引 + 内核级权限过滤的组合来处理"快"与"安全"两个矛盾点；内置并校验 7-Zip、解压与渲染走 bubblewrap 沙箱、提供 `ks` 命令行等细节，透露出作者对边界（安全、可测试性）有意识。技术选型（Rust + GTK4/libadwaita + systemd root 服务）决定了它**天然绑定较新的 GNOME / glibc 生态，且无法容器化分发**。风险侧同样明显：**2026-10-26 才创建、2026-11-04 才推送、仅 1 位贡献者、20 Star、4 个开放 Issue**，属于**典型"单人 / 早期"项目**，其"整盘 root 索引 + fanotify"的设计在成熟度、长期维护与攻击面大小上都值得保持观望（**未核实任何代码质量或安全审计**）。此外 README 自身在**支持平台与打包形式**上前后矛盾、"许可口径三处不一致"，说明文档仍在快速迭代期，引用时需谨慎核对。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [Stolly345/kestrel](https://github.com/Stolly345/kestrel) |
| 描述 | （ungh 首抓失败未取到描述；README 自述为 GNOME 上带整盘即时搜索的文件管理器） |
| 许可证 | **MIT OR Apache-2.0**（README 双许可）；仅抓到 `LICENSE-MIT`；shields 报 `Apache-2.0`（口径不一致，并存） |
| 主语言 | **Rust**（README 自述；shields.io `languages/top` 为 87.7%，2026-11-27） |
| 技术栈 | **Rust**（`crates/kestrel` GTK 应用 · `crates/kestrel-indexd` 索引服务 · `crates/kestrel-index` 索引/扫描/查询语言 · `crates/ks` 命令行）· **GTK4 + libadwaita** · libgit2 编译内置 · **bubblewrap** 沙箱 · GStreamer 播放 · 构建需 Rust 1.88+（均据 README 自述） |
| 关注度 | **20 Star / 1 Fork / 1 关注**（ungh.cc 补抓，2026-11-27）；shields.io 报 20 Star / 1 Fork |
| 开放 Issue / 贡献者 | **4 开放 Issue**、**1 贡献者**（shields.io，2026-11-27） |
| 维护状态 | **2026-10-26 创建**；`pushedAt` **2026-11-04**（ungh 补抓）——**非常新** |
| 默认分支 | `master` |
| 发行版 | **未核实**（ungh `/releases` 失败 `RELEASES_FAIL`；README 含 latest release 下载说明） |
| 体积 | **206 文件**（ungh 补抓文件清单，**属下界**） |

## 功能与形态

以下均为 **README 自述**口径（未经实测）：

- **搜索**：打字即出结果、覆盖每个本地磁盘（USB 插入即纳入）；支持 **Everything 查询语言**（通配符、用 `|` 表示 OR、用 `!` 表示 NOT、`<groups>` 分组，以及 `regex:`、`size:`、`dm:`、`ext:`、`dupe:`、`content:` 等）；**Best Match 排序**（整名命中 > 开头命中 > 词首命中 > 任意位置命中，自己的 Desktop/Documents/Downloads/projects 上浮，cache、`node_modules`、构建产物、隐藏目录下沉，本周文件略靠前；点列头可改按列排序）；**学习你打开过的结果**（存在 `~/.config/kestrel/picks.json`，不上传）；**输字逐键收窄**（`repo` 变 `repor` 时复用上次结果而非重扫整盘，自述每次按键快 5–7 倍）；**也能搜应用**（按名字、词、首字母或关键词，结果排在文件上方一行）；类型感知（`.deb` 优先列 .deb，`pdf`/`word`/`excel`/`powerpoint` 也能找到对应类型）；范围切换（Everywhere / This folder / This folder only）、过滤 chip、命中高亮、最近与已保存搜索、菜单里的语法速查；命令行版 `ks`（类比 Everything 的 `es.exe`）。
- **Quick Search**（`kestrel --quick`，Preferences › Quick Search 里开快捷键，默认 **Ctrl+Alt+Space**）：类似启动器的小窗，应用 / 整盘索引文件 / GNOME 设置页（`bluetooth`、`dark`、`display`）合成一个 Best Match 列表；支持计算（`2^10 * 3`、`sqrt(2)/2`、`15% * 80`，回车复制答案）；Web 搜索（`g`、`ddg`、`yt`、`gh`、`wiki`，也可在 `settings.json` 自定义）；系统动作（`lock`、`sleep`、`log out`、`restart`、`shut down`、`bios`，会结束会话的动作需二次回车）；输入前显示置顶项（可拖拽排序）与最近项；`?` 列出语法与前缀；首次使用后常驻后台，快捷键即时唤起。
- **文件管理器**：类似 Windows Explorer 的命令栏（New/Open/Undo/Redo/Pin/Cut/Copy/Paste/Rename/Compress/Extract/Delete/View 等图标按钮，随窗口伸缩保持单行）；**Select 模式**（每个文件带复选框，含 All / None / Invert）；标签页、**双窗格（F3）**、details / grid / column 视图、会话恢复；可编辑路径栏（Ctrl+L）、与 GNOME Files 共享书签、Trash 可还原；Network 页（已连共享、用过的服务器、网络可见内容、Connect to Server）；新建真正的空白文档（Folder/Shortcut/Text/Markdown/Word/Excel/PowerPoint/PDF）；Open With 与 Set Default App（保存在 GNOME Files 同位置）；**双击安装 `.deb` / `.rpm` / AppImage**（点选式安装向导，经 apt/dnf/zypper 装依赖；AppImage 免密装到 `~/Applications`）；搜索结果的 Open File Location；每天检查一次 GitHub 最新版本（可关）；复制/移动/改名/撤销/重做、Paste as Link（符号链接）、剪贴板兼容 GNOME Files、拖放；命名冲突 Skip / Keep Both / Replace；**批量重命名**（查找替换或正则、大小写、编号、实时预览）；**颜色标签**（可命名，如红色改叫 Taxes，`tag:taxes` 可搜）、git 状态列与分支、符号链接徽章、磁盘剩余空间条；**命令面板（Ctrl+Shift+P）**、跟随目录的**终端面板（Ctrl+\\`）**；属性页含校验和（MD5/SHA-1/SHA-256）与粘贴校验、文件夹大小（instant，来自索引，也可对网络共享按需 Calculate）；来自 `~/.local/share/nautilus/scripts` 的右键脚本；可设为默认文件管理器（含其它应用的 "Show in Folder"）。
- **归档**：Extract Here / Extract To… 支持 **70 种格式**（zip、7z、rar、tarball、cab、iso、dmg、vhd(x)、qcow2、deb、rpm、msi、wim、squashfs 等）；分卷/多卷（`.001`、`.z01`、`.part1.rar`、`.r00`）、密码提示、带剩余时间的进度、取消；双击 zip/rar/tarball 可当文件夹浏览；**每个格式都有自动化测试**。
- **预览**：系统能解的所有图片格式（PNG/JPEG/WebP/AVIF/HEIC/JPEG XL/SVG/BMP/TIFF/GIF/ICO/TGA/QOI 等）；常见编码的音视频（MP3/WAV/FLAC/AAC/Opus 等，音乐显示封面/标题/艺人/专辑并支持上一首下一首、进度条、循环）；文本，以及像 PDF 一样渲染的 Markdown；**Kiwix `.zim`** 归档（离线维基等，显示标题/简介/条目数）；**Nextcloud Whiteboard 与 Excalidraw** 绘图（`.whiteboard`、`.excalidraw`）；各视图下 PDF/文档/图片/视频缩略图；PDF/Word/Excel/PowerPoint/OpenDocument 逐页预览；归档内容与文件夹合计（instant，来自索引）。
- **形态与分发**：README 给 Ubuntu 26.04+ / Debian 13 / Fedora 41+ / openSUSE Tumbleweed 提供 `.deb` / `.rpm`，Arch 用 `packaging/aur` 的 PKGBUILD 重打包（不编译）；并提供 `cargo build --release` + `cargo deb` / `cargo generate-rpm` 的自建流程。**但 "Limitations" 段又写 "Ubuntu 26.04, amd64, `.deb` only for now"（README 内部自相矛盾，照实记录）**。
- **开发与测试（README 自述）**：`every_format_extracts`（解压全部 70 种归档格式并校验内容）、`scripts/ui-check.sh`（虚拟显示下驱动真实应用的 37 个界面）、`scripts/feature-test.py`（经无障碍层操作真实应用，65 项，如点击/输入/快捷键并核对磁盘与屏幕结果）、`scripts/screenshots.sh`、`scripts/smoke-live.sh`（检查实时更新、权限过滤、排除目录、挂载/卸载）；第三方许可收集在 `packaging/THIRD-PARTY-LICENSES.txt`，字体 Geologica（OFL 1.1），内置 7-Zip（LGPL + unRAR 限制）。

## 使用前需要注意

- **⚠️ 整体非常新、维护面极窄**：**2026-10-26 创建、2026-11-04 推送、仅 1 位贡献者、20 Star、4 个开放 Issue**，且 **Release 未核实**（ungh `/releases` 失败 `RELEASES_FAIL`）。作为单一贡献者的早期项目，长期维护、代码成熟度和更新节奏都需自行判断（本笔记未 clone、未构建、未审计源码）。
- **⚠️ 索引服务以 root 运行并 fanotify 监听整盘，权限与隐私需自行评估**：`kestrel-indexd` 需 root（fanotify 监听整个文件系统），索引存于仅 root 可读的 `/var/lib/kestrel`。README 自述结果按调用者 uid / groups / ACL 过滤、`content:` 以提问用户身份打开，但这一"整盘内核级索引"的设计本身意味着**较大的攻击面与隐私敏感面**，是否接受应由使用者在自己环境评估（本笔记**未验证**其权限过滤是否如其自述般有效）。
- **⚠️ README 内部对支持平台 / 打包形式自相矛盾**：正文 "Install" 段给出 Ubuntu 26.04+、Debian 13、Fedora 41+、openSUSE Tumbleweed、Arch 等多个平台与 `.deb`/`.rpm`/AUR 多种打包，而 "Limitations" 段却写 "**Ubuntu 26.04, amd64, `.deb` only for now**"。两处口径并存，实际可用的发行版组合请以真实 Release 为准（本次未核实）。
- **⚠️ 只面向较新发行版**：README 明确**不支持** Debian 12 与 Ubuntu < 26.04、Fedora 40 及更旧、RHEL/Rocky/Alma 9、以及 **Arm**（RHEL 10 未测试）。这意味着大量仍在 Debian 12 / Ubuntu 24.04 等系统上的用户**无法直接使用**。
- **⚠️ 不能做成 Flatpak / Snap**：因索引服务需 root + fanotify 监听整个文件系统，README 明确其无法以 Flatpak 或 Snap 形式分发，只能以系统包（`.deb`/`.rpm`/AUR）安装，这会增加依赖管理与发行版适配负担。
- **⚠️ 许可证口径三处不一致**：README 徽章与 License 段写 **MIT OR Apache-2.0（双许可，二选一）**，但**本次抓到的文件只有 `LICENSE-MIT`（1,067 B）**（README 正文引用的 `LICENSE-APACHE` 未抓到），而 shields.io `license` 徽章报 **Apache-2.0**。三处口径并存，二次分发 / 引用前请自行确认。
- **⚠️ 功能边界**：README 自述**仅英文、无翻译**；**非 UTF-8 文件名显示为替换字符**；网络共享（SMB/NFS）无变更事件，需通过 `/etc/fstab` 显式 opt-in 且每 3 小时重列；`content:` 全文搜索较慢。这些均据 README 自述，未经实测。

## 什么时候会再看

- 项目出现**第一个 Release 或版本号趋于稳定**时，回来核对"发行版 / 打包形式"矛盾是否已消解。
- **贡献者从 1 位增长、Star 明显上涨**，或出现第三方评测 / 安全审计时。
- 需要对比"**Linux 上的 Everything 式整盘搜索方案**"（如 `locate`、`recoll`、桌面搜索与本文的 fanotify 方案）时。
- 其"**root 索引服务 + 内核级权限过滤 + bubblewrap 沙箱**"的组合，若被讨论为一种可复用的 Linux 搜索架构时。

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- 同类对照：[Files](Files-Windows现代文件管理器.md)——同为"**比系统自带更现代的文件管理器**"，但 Files 面向 **Windows（C# / WinUI）**，Kestrel 面向 **Linux/GNOME（Rust / GTK4）**，可对照"**跨平台文件管理器的两种技术栈与分发方式**"。
- **相关对照**：[Hyprland：不依赖 wlroots、把平铺与外观一起自研的 Wayland 合成器](Hyprland-独立可定制的动态平铺Wayland合成器.md)——一句话记住它的取舍：Hyprland 是一个 **100% 独立**的动态平铺 Wayland 合成器，README 明确它**不用 wlroots、libweston、kwin、mutter**，而是自己实现合成、动画…。

## 参考来源

- GitHub 仓库：<https://github.com/Stolly345/kestrel>
- 原文：`README.md`（24,004 B）、`LICENSE-MIT`（1,067 B）
- 元数据来源：ungh.cc（`repos` / `releases` / `files`，首抓失败后补抓）与 shields.io 徽章（`stars` / `forks` / `issues` / `contributors` / `license` / `languages/top` / `last-commit` / `created-at`），均于 2026-11-27 核验

以上信息核验于 2026-11-27。
