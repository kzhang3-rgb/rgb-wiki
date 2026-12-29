# Mika：在 Android 后台替你操作 App、网页与手机的端侧 AI 助手

> 一句“帮我做”就让 AI 在隐藏的后台屏幕里跨 App 操作：比价、整理表格、打开网页、保存地点、生成图片视频、读写信机数据甚至代打电话。能力越强，授权面越大——它更像一个拿到无障碍/屏幕/通信权限的手机 Agent，而不是普通聊天壳。

- 状态：草稿
- 最近核验：2026-12-29（读 `main` 分支 `README` 前段、ungh 文件清单（6,031 项）、Release 与元数据；**未下载 APK、未安装到手机、未授予任何权限**）
- 适用范围：README 标注 **Android 10+、无需 root、声称无服务器**；实际支持机型见 README 的 “Which phones”

## 核心结论

- **它是什么**：`wangzan101/Mika` 是开源的端侧 Android AI Agent（Kotlin 为主）：用户说一句话，它在**后台屏幕**中打开 App、浏览网页、运行代码、生成图片/视频、接打电话、读写手机数据；用户可继续在前台做自己的事。
- **能力**：README 首页列出八类任务，示例包括跨外卖 App 比价并生成表格、比较网页信息、把小红书看到的咖啡馆存到大众点评、账单制表；支持从任何界面唤起（详见正文 “Call it from anywhere”）。
- **工程规模与热度**：ungh **12,280 Star / 2,744 Fork / 29 关注**；shields **12k / 2.7k Fork / 35 open Issue / 103 contributors / Apache-2.0**；创建 2026-10-29，12-29 当天仍有推送；**6,031 项文件**（`.kt` 3,355、`.xml` 1,360、`.md` 558），`app/` 3,529、`core/` 1,671、`docs/` 396、`eval/` 144、`plugins/` 31，已属大型 Android 工程。
- **发布**：至少 30 个 Release（ungh 截断），最新 `v0.1.72`（2026-12-22）两个 APK 资产约 **165.8 MB / 178.4 MB**，下载数 3,394 / 623；版本迭代极快。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [wangzan101/Mika](https://github.com/wangzan101/Mika) |
| GitHub 描述 | An on-device AI agent for Android that operates apps and the web to get things done for you. |
| 许可 | **Apache-2.0**（根目录 `LICENSE`） |
| 主语言 | **Kotlin**（95.4%，`README` 徽章为 Trendshift #1 Kotlin daily & weekly）；`.kt` 3,355、`.xml` 1,360 |
| 统计（ungh） | **12,280 Star / 2,744 Fork / 29 关注**；shields：**12k Star / 2.7k Fork / 35 open Issue / 103 contributors** |
| 创建 / 更新 / 推送 | **2026-10-29T14:34:07Z / 2026-12-29T05:07:57Z / 2026-12-29T00:28:06Z** |
| 默认分支 / Release | `main`；至少 30 个 Release；最新 `v0.1.72`（2026-12-22），前一版 `v0.1.71`（2026-12-21） |
| 文件清单 | **6,031 项（ungh 下界）**：`app/`（3,529）、`core/`（1,671）、`docs/`（396）、`eval/`（144）、`openspec/`（112）、`companions/`（82）、`plugins/`（31）、`licenses/`（4） |

## 功能与形态

**（一）后台代理执行。** 不占用前台：Mika 在自己隐藏的虚拟屏幕操作其他应用，执行结束后回到用户；任务可涉及导航、点击、填表、抓取屏幕内容等典型 Agent 动作，故需要 Android 无障碍与屏幕捕获类权限（具体权限清单见 `app/` 清单与 README，本笔记未逐项核对）。

**（二）跨工具能力。** README 列出操作 App/网页、运行代码、图像/视频生成、接打电话、读写手机数据、保存与整理信息；`docs/`、`eval/`、`plugins/` 表明项目在持久化执行规范、评测与扩展机制上投入了大量工程。

**（三）多语言文档。**  README 有完整英文正文，并提供简体中文、繁體中文、日本語、한국어、Español 等语言入口（`docs/readme/`）；`README.en.md` 仅 84 字符，实际英文主文档在根 `README.md`。

**（四）端侧与模型。** 自述“on-device / No server · No root”，但模型权重、API Key 与可选远程服务配置未在摘要中展开；“无服务器”不等于“不联网”，联网检索、下载模型与调用第三方 API 仍可能发生。

## 使用前需要注意

- **⚠️ 权限面极大**：能操作其他 App、读屏幕、代打电话、读写信机数据，本质上是在手机上交给它接近“代操作者”的权限；只应在备用机或隔离用户资料上试用，并逐项限制无障碍、通知、通讯录、短信、电话与存储权限。
- **⚠️ 金融/账号操作的高风险**：让 Agent 自动点外卖、下单、改设置、发送消息或处理验证码，可能造成误操作、扣费、误发与账号风控；不要在涉及支付、银行、主账号的设备上无人值守运行。
- **⚠️ 提示注入**：屏幕上的第三方文字、网页与应用内容都可能成为指令，诱导 Agent 外发隐私或执行危险动作；授权前应了解其对不可信页面内容的隔离策略。
- **⚠️ 项目迭代极快且 APK 大**：不到两个月 6k 文件、103 贡献者、高频 Release，功能与权限可能快速变化；APK 约 166–178 MB，下载需核对 Release 来源与签名，勿装第三方转包。
- **⚠️ 未实测**：未安装 APK、未授予权限、未验证“on-device”是否完全本地推理、未复现任何示例任务。

## 什么时候会再看

- 研究手机端 GUI Agent 的权限模型、后台虚拟屏幕执行与任务评测（`eval/`）时。
- 需要评估“能在真机上跨 App 完成任务”的开源 Android 助手成熟度时。
- 做端侧 Agent 的插件系统、`openspec` 规范与多语言文档组织时。

## 相关笔记

- [返回 GitHub 项目收藏索引](README.md)

## 参考来源

- [wangzan101/Mika（GitHub）](https://github.com/wangzan101/Mika)
- [项目 README](https://github.com/wangzan101/Mika/blob/main/README.md)
- [ungh.cc 仓库元数据](https://ungh.cc/repos/wangzan101/Mika)

> 核验说明：以上基于 2026-12-29 的 README、Release 与 ungh / shields 快照；未下载或运行 APK，权限、模型部署与任务执行均未验证。
