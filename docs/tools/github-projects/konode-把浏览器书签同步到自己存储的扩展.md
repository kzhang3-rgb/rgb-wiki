# konode：把浏览器书签同步到自己存储的扩展

> 记录这个"把书签 / 打开的标签 / 历史 / 扩展清单同步到你自己的存储（Google Drive / GitHub / WebDAV）"的浏览器扩展；也记下三个使用前要点：**MPL-2.0 许可证**、**无中间服务器、凭据只存本地（可选端到端加密）**、以及**它是 2026 年的新项目、用 AI 辅助编码、体量尚小**。

- 状态：草稿
- 最近核验：2026-11-24（阅读 `main` 分支 `README.md`、根 `LICENSE`（MPL-2.0 全文）、文件清单（218 项）与顶层文件、ungh.cc / shields.io 元数据、Release 列表；**未安装扩展、未创建任何 OAuth / Token、未连接任何存储后端、未运行 `npm run build`**）
- 适用范围：**浏览器扩展**——任何 **Chromium 浏览器**（Chrome / Edge / Brave / ungoogled-chromium 等）、**Firefox / Waterfox / Zen**、**Firefox for Android**（仅同步打开的标签与扩展清单）；源码构建需 **Node.js + npm**

## 核心结论

**项目自述（事实）**：描述为 `Sync your browser to storage you own. No middleman, no account, no tracking`。README 一句话——**"把浏览器同步到你自己拥有的存储：没有中间人、没有账号、没有追踪"**，把**书签 / 打开的标签 / 历史 / 已安装扩展清单**同步到 **Google Drive、GitHub 仓库或任意 WebDAV 服务器**。

**五个最该记住的点：**

1. **"没有自己的服务器"是核心卖点**：README 称"**No Konode servers exist**"，数据只发往**你自己配置的后端**，凭据（access token / GitHub token / WebDAV 密码 / 加密口令）**只存于浏览器扩展的本地存储（`storage.local`）**、从不上传。
2. **可选端到端加密（E2EE）**：AES-256-GCM + PBKDF2-SHA256（60 万次迭代），**默认关闭、在引导时显式选择**；README 给了"诚实的威胁模型"——加密文件放在他人可读的存储上，**口令可被离线猜测**，因此要求新口令 12+ 字符、并推荐使用工具生成密钥。
3. **同步的内容不止书签**：书签双向同步（保留文件夹结构与删除）、打开的标签 / 会话（含标签组名称与颜色）、历史（去重）、**已安装扩展清单**（能一眼看出哪台设备缺了哪些扩展）；冲突时可选"最新优先 / 始终用本机 / 始终用对方 / 手动解决"。
4. **跨浏览器家族**：同一套同步文件夹 / 文件可让 **Chromium 与 Firefox 混用**；README 明确对比了它与浏览器自带同步、[floccus](https://github.com/floccusaddon/floccus) 的差异。
5. **明确的工程与"诚实披露"**：README 说明**定时轮询（默认 60 秒）+ 书签变更即时上传**、**可复现构建 + 构建指纹（`npm run checksum`）**，并**披露"大量代码在 AI 编码助手（Claude Code）协助下编写"**、每次变更跑 **900+ 自动化测试**。

**我的判断（未经实测）**：它填的是"**浏览器自带同步跨不了浏览器家族、且数据在厂商服务器**"这块空缺，把"**数据落到你自己选择的存储**"讲得很清楚，隐私设计（无服务器 + 可选 E2EE + 最小权限 + 完整性校验）也写得比较克制。需要自己权衡的点：**其一，E2EE 是可选的、默认关**，若不开，**存储后端（Google / GitHub / WebDAV 提供方）理论上能读到内容**；其二，它是个 **2026 年（5 月创建）的新项目、`MPL-2.0`、体量小（约 500★、6 贡献者）**，且**大量代码由 AI 辅助生成**——长期可用性宜保守看待。所有功能与描述**均照录 README，我未安装、未运行、未连接任何存储后端**。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [konabe-studio/konode](https://github.com/konabe-studio/konode) |
| 描述 | `Sync your browser to storage you own. No middleman, no account, no tracking` |
| 上架渠道 | Chrome Web Store · Microsoft Edge Add-ons · Firefox Add-ons（README 自述，含 Firefox for Android） |
| 许可证 | **MPL-2.0**（根 `LICENSE`，Mozilla Public License 2.0 全文 16,726 字节） |
| 主语言 | **TypeScript 93.8%**（shields.io `languages/top`，2026-11-24）；文件构成 218 项中 `.ts` 118、`.png` 22、`.json` 16、`.mjs` 16、`.tsx` 11 |
| 技术栈 | **TypeScript + Vite**（`vite.config.ts` / `vite.sw.config.ts`）；浏览器扩展（Manifest V3，Chromium 与 Firefox 分别构建）；测试用 Vitest；加密 AES-256-GCM + PBKDF2-SHA256 |
| 关注度 | **459 Star / 15 Fork / 0 关注**（ungh.cc，2026-11-24）；shields 报 505 Star / 15 Fork |
| 开放 Issue / 贡献者 | **7 开放 Issue**、**6 贡献者**（shields.io，2026-11-24） |
| 维护状态 | **2026-05-12 创建**；`pushedAt` 2026-11-09、`updatedAt` 2026-11-11（ungh）；`last-commit` 徽章 "yesterday" |
| 默认分支 | `main` |
| 发行版 | **13 Release**（未达 ungh 30 条上限，视为较完整；最新 **`v1.6.0`**，2026-11-19；`v1.5.1` 2026-11-02、`v1.5.0` 2026-11-01 …） |
| 体积 | **218 文件**（ungh 文件清单，属下界）。顶层含 `README.md` / `LICENSE` / `CHANGELOG.md` / `GETTING_STARTED.md` / `PRIVACY.md` / `ROADMAP.md` / `TROUBLESHOOTING.md` / `package.json` / `tsconfig.json` |

## 使用前需要注意

- **⚠️ E2EE 默认关闭**：端到端加密是**可选、默认关**的显式选项；不开启时，**存储后端（Google Drive / GitHub / WebDAV 提供方）理论上能读到同步内容**。对隐私敏感者应在引导时**主动开启 E2EE**。
- **⚠️ 凭据只存本地、但本地存储未加密**：README 自述 access token / GitHub token / WebDAV 密码 / 加密口令存于扩展的 `storage.local`（**该存储并非静态加密**）；建议用**细粒度 GitHub token**与**专用的 WebDAV 应用密码**。
- **⚠️ SHA-256 校验保护完整性、非保密**：每个 payload 带 SHA-256 校验和并在导入前验证，但**校验只防篡改、不防读取**（除非开启 E2EE）。
- **⚠️ 与浏览器自带同步并用属"未测试"**：README 称可以与 Chrome / Brave 自带同步并用，但属**未测试而非已知可用**——两者会让同一变更"走两遍"，甚至把不同设备集合"桥接"到一起（含删除），**官方建议书签只选一套系统**。
- **⚠️ 是 2026 年的新项目、体量小**：**约 459★、6 贡献者、7 开放 Issue**；长期可用性与兼容性无承诺（浏览器 API 与各家存储接口都可能变化）。
- **⚠️ 大量代码由 AI 辅助生成**：README **主动披露**"much of the code is written with an AI coding assistant (Claude Code)"，并称设计、发布前复核与测试仍由项目方负责、每次变更跑 900+ 测试——**阅读 / 审计源码时宜把这一点纳入考量**。

## 什么时候会再看

- 想**跨浏览器家族（Chromium ↔ Firefox）同步书签 / 标签 / 历史**、又不愿把数据交给厂商服务器时
- 想参考"**无自建服务器、把数据落到用户自有存储 + 可选 E2EE + 可复现构建**"的浏览器扩展工程做法时
- 想对照其他"跨设备 / 自托管 / 数据自持"类项目时（见"相关笔记"）

## 相关笔记

- 索引位置：[GitHub 项目收藏](README.md)。
- [Sunshine](Sunshine-自托管的Moonlight游戏串流主机.md)：两者都体现"**自托管 / 数据自己掌控**"的思路——konode 把浏览器数据同步到**你自己的存储**，Sunshine 是**自托管的串流主机**，可对照"**把服务 / 数据放在自己手里**"的不同落地形态。
- [localsend](localsend-局域网内跨设备传文件的开源AirDrop替代.md)：同为"**跨设备数据流转**"的工具（那边是局域网内直接传文件、无云无账号），可对照"**点对点直传**"与"**经自有云存储同步**"两条路径。

## 参考来源

- GitHub 仓库：<https://github.com/konabe-studio/konode>
- 发布页：<https://github.com/konabe-studio/konode/releases>
- 元数据来源：ungh.cc（`repos` / `releases` / `files`）与 shields.io 徽章，均于 2026-11-24 核验
