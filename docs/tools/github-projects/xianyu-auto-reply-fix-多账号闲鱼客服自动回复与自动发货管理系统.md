# xianyu-auto-reply-fix：多账号闲鱼客服自动回复与自动发货管理系统

> FastAPI + SQLite + Playwright 的闲鱼管理系统：多用户/多账号、关键词与 AI 回复、自动发货、商品/订单/通知与 VNC 远程浏览器，AGPL-3.0、3.3k★、30 Release。属账号自动化敏感类别，仅记元数据、结构与安全边界，不写部署/运行步骤；README 自己也列出默认管理员密码、JWT、VNC/noVNC 暴露等红线。

- 状态：草稿
- 最近核验：2026-12-29（读 `main` 分支 `README.md` 前段（9,319 字符）、ungh 文件清单（198 项）、Release 与元数据；**未克隆、未安装、未启动容器、未配置账号/Cookie/支付或发货，未测试任何自动回复与发货**）
- 分类：敏感类别（平台账号自动化 / 自动发货 / 多用户 Web 系统）；仅记录元数据、结构与风险

## 核心结论

- **它是什么**：`GuDong2003/xianyu-auto-reply-fix`（README 标题“闲鱼管理系统”）是基于 **FastAPI + SQLite + Playwright** 的闲鱼管理系统，支持多用户、多账号管理、关键词/AI 回复、自动发货、商品管理、订单/通知/在线客服、日志监控与容器化部署。
- **功能面（README 自述）**：多用户注册登录/邮箱验证/图形验证码/权限与数据隔离；每用户多个闲鱼账号独立启停、状态与 Cookie 维护；关键词/默认/指定商品/图片关键词/AI 自动回复；文本、批量数据、API、图片等自动发货并防重复；自动采集商品信息与规格、数据去重；订单、通知渠道、消息通知、在线客服；实时日志/健康检查/安全统计/日志轮转；Docker Compose、多架构镜像与 nginx。
- **热度与发布**：ungh **3,290 Star / 648 Fork / 10 关注**；shields **3.3k Star / 648 Fork / 3 open Issue / 14 contributors / AGPL-3.0 / 顶层语言 68.7% / last_commit=yesterday / created=january**；创建 2026-01-24，2026-12-28 推送、2026-12-29 元数据更新；**198 项文件**（`.py` 130、`.css` 14、`.yml` 11、`.js` 9、`.md` 8、无扩展名 6、`.sh` 6、`.txt` 3），`tests/` 69、根 46、`utils/` 36、`static/` 29、`.github/` 9、`docs/` 8、`nginx/` 1；**30 个 Release（ungh 截断）**，最新 `v2.2.0`（2026-12-17，附件 34,808 B，591 次下载）、`v2.1.1`（12-14）、`v2.1.0`（12-11）；根 `LICENSE`、`requirements.txt`、`.github` Docker 工作流。
- **文档与许可口径**：README 标注 **AGPL-3.0**（“仅供学习研究使用，请勿用于违法违规场景”“Usage: 仅供学习”），另有“版权声明与使用条款”；这两句是项目方使用声明，不等于 AGPL 之外的额外许可条款，商用/对外服务前需读 LICENSE 与条款并评估网络 copyleft 义务。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [GuDong2003/xianyu-auto-reply-fix](https://github.com/GuDong2003/xianyu-auto-reply-fix) |
| GitHub 描述 | 闲鱼智能客服系统，支持多账号管理、AI 自动回复、自动发货确认、多渠道消息通知，提供完整 Web 管理后台 |
| 许可 | **AGPL-3.0**（根 `LICENSE`、README 徽章一致）；README 另标“仅供学习研究/请勿违法违规”的使用声明 |
| 主语言 | Python（`.py` 130；shields 顶层语言 68.7%），另有 CSS/JS/YAML/Shell 与静态前端 |
| 统计（ungh） | **3,290 Star / 648 Fork / 10 关注**；shields：**3.3k Star / 648 Fork / 3 open Issue / 14 contributors** |
| 创建 / 更新 / 推送 | **2026-01-24T17:42:19Z / 2026-12-29T00:43:45Z / 2026-12-28T07:25:38Z** |
| 默认分支 / Release | `main`；**30 个 Release（ungh 截断）**，最新 `v2.2.0`（2026-12-17），v2.1.1 / v2.1.0（2026-12-14/11）在前 |
| 文件清单 | **198 项（ungh 下界）**：`tests/`（69）、根 46、`utils/`（36）、`static/`（29）、`.github/`（9）、`docs/`（8）、`nginx/`（1） |
| 文档/清单 | `README.md` 9,319 字符；`LICENSE`；`requirements.txt`；`.github/workflows`（Docker 镜像/构建）；`docker-compose`、`.env` 配置说明；`docs/` 8 项；静态前端 |

## 功能与形态

**（一）多用户 + 多账号 SaaS 式后台。** 用户注册登录（邮箱验证、图形验证码、权限、数据隔离），每个用户管理多个闲鱼账号（独立启停/Cookie/状态）；适合一台服务器托管多个经营者，但也会放大凭据、隔离与合规风险。

**（二）消息与交易自动化。** 关键词/默认/指定商品/图片关键词/AI 自动回复；文本、批量数据、API、图片等发货方式与防重复处理；商品信息采集/规格/去重；订单、通知、在线客服。自动发货涉及真实数字商品/卡密/订单履约，模型或规则错误可能导致误发货/重复发货/超卖/资金损失。

**（三）浏览器与运维。** Playwright 驱动登录态浏览器，Docker Compose 部署，带 VNC（5900）与 noVNC（6080）用于远程查看浏览器，nginx 反代，健康检查、安全统计、日志轮转；`.github/` 有 Docker 动作与多架构构建。测试目录 69 项、8 个文档项，工程质量比同批多数更大，但未运行验证。

**（四）商业与推广。** README 有腾讯云国内/国际站 CPS 推广链接（带推广 key）、赞助合作联系方式；部署内容与商业推广混排。14 位贡献者、3 个 open Issue、30 Release 显示活跃维护，但版本更新极快（12 月 11/14/17 连续发版）。

## 使用前需要注意

- **⚠️ 平台规则与法律风险**：多账号自动回复、自动发货、浏览自动化可能违反闲鱼/淘宝规则，触发封号、资金冻结、消费者纠纷；README 自称“仅供学习研究”，但又提供完整交易自动化与商业赞助入口，实际使用场景需自行确认合法合规；本笔记不写安装/运行/配置步骤。
- **⚠️ 凭据、Cookie 与 JWT 安全**：README 明确 `data/`、`logs/`、`backups/`、`global_config.yml` 可能含敏感数据；Cookie/Token/账号密码/数据库凭据需严格保护；`docker-compose.yml` 默认管理员密码与 JWT 密钥仅限本地体验，正式/联网前必须覆盖；公网部署需 HTTPS 反代与访问来源限制。
- **⚠️ VNC/noVNC 暴露红线**：README 明确不要把 **5900（VNC）** 与 **6080（noVNC）** 直接暴露公网；若暴露，攻击者可接管浏览器会话（含闲鱼登录态）并查看/操作交易；远程访问应走防火墙、访问控制与可信网络。
- **⚠️ 默认管理员、多用户隔离与供应链**：默认管理员密码、Docker 多架构镜像、GitHub Actions 构建、第三方依赖/前端静态资源均需审计；多用户系统若隔离不严，可能跨用户读取 Cookie/订单/商品数据；不要直接使用未改默认配置的公网实例。
- **⚠️ AI 回复与自动发货风险**：AI 可幻觉错误承诺/价格/售后，自动发货 API/卡密/批量数据可能被规则误触发；需人工兜底、金额上限、幂等/对账与测试环境；模型调用会将对话发给第三方并产生费用。
- **⚠️ 许可证与使用声明**：AGPL-3.0 网络 copyleft 要求向网络用户提供修改版对应源码；README 的“仅供学习”使用徽章/声明与 AGPL 的关系需法律评估；商用、分发、闭源集成前读 LICENSE 与“版权声明与使用条款”。
- **⚠️ 未实测**：未克隆/部署/启动 Docker、未打开 Web/VNC、未配置任何账号，自动回复、自动发货、隔离与安全声明均未验证。

## 什么时候会再看

- 研究“多用户 SaaS 后台 + 多平台账号池 + Playwright + 自动回复/自动发货 + Docker/nohup 运维”的完整形态与安全红线时（只看架构）。
- 需要对比闲鱼自动化三项目（监控 / 单账号客服 / 多账号管理系统）的差异时。
- 评估 AGPL 网络服务义务、VNC 暴露、默认管理员密码、自动交易风险时。

## 相关笔记

- [返回 GitHub 项目收藏索引](README.md)
- [ai-goofish-monitor：Playwright 与 AI 驱动的闲鱼多任务商品监控系统](ai-goofish-monitor-Playwright与AI驱动的闲鱼多任务商品监控系统.md)
- [XianyuAutoAgent：闲鱼 7×24 AI 客服机器人与多专家议价](XianyuAutoAgent-闲鱼智能客服机器人与多专家议价系统.md)

## 参考来源

- [GuDong2003/xianyu-auto-reply-fix（GitHub）](https://github.com/GuDong2003/xianyu-auto-reply-fix)
- [项目 README](https://github.com/GuDong2003/xianyu-auto-reply-fix/blob/main/README.md)
- [ungh.cc 仓库元数据](https://ungh.cc/repos/GuDong2003/xianyu-auto-reply-fix)

> 核验说明：以上基于 2026-12-29 的 README 前段、文件清单、Release 与 ungh / shields 快照；未部署运行，未配置或测试任何账号、自动回复或发货功能，亦未记录安装/使用步骤。
