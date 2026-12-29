# MiniMax-M4：2.74T 总参多模态 MoE 技术报告与待发权重

> 目前这个仓库**只有 README、技术报告 PDF 和三张图**：MiniMax 宣布将发布“开放权重、原生多模态 MoE”的 M4，宣称 2.74T 总参/66B 激活/1M 上下文与多项系统创新，但权重“soon”未上线、无代码、无 LICENSE，不能把它当作已经可用的开源模型。

- 状态：草稿
- 最近核验：2026-12-29（读 `main` 分支 `README.md`（3,358 字符）、ungh 文件清单（5 项）、元数据；**未下载/打开技术报告 PDF 以外的模型文件、未获取权重、未复现任何指标**）
- 适用范围：模型发布/技术报告仓库；README 仅提供官网、API、ModelScope、Discord 等入口，未给出可下载权重

## 核心结论

- **它是什么**：`MiniMax-AI/MiniMax-M4` 是 M4 的发布页/技术报告仓，README 标题 “MiniMax M4 — Scaling Model Intelligence Under Compute Constraints”；`Release Status` 明写 **“We will release the weights soon.”**，即权重尚未发布。仓库仅 5 个文件：README、`docs/MiniMax_M4_Technical_Report.pdf`、`figures/`（PNG/JPEG/SVG），**没有模型代码、推理框架、权重、评测脚本、`LICENSE` 或 Release**。
- **自述模型规格**：README 宣称 MiniMax-M4 是**开放权重、原生多模态 Mixture-of-Experts（MoE）**，**总参 2.74T、每 token 激活 66B、上下文窗口 1M token**。以上是厂商自述，仓库当前无法独立验证。
- **自述技术点**：通过深入的模型—系统协同设计、跨越更多加速卡扩大可用算力、按硬件功耗墙做硬件感知设计；用 **MiniMax Sparse Attention 2（MSA2）+ MFlashKV** 把运行时 KV cache 直接卸载到 SSD 且不牺牲延迟；RL 阶段采用 **scale-out-then-scale-in** 策略扩大再收缩算力。
- **热度与元数据**：ungh **1,376 Star / 65 Fork / 10 关注**；shields **1.4k / 65 Fork / 4 open Issue / 1 contributor / license not specified**；创建 2026-12-03，2026-12-27 元数据更新，最后推送 2026-12-04；shields 顶层语言 `none`、last-commit `december`。README 内链指向平台 API、MiniMax 官网、ModelScope、微信、Discord 与 GitHub 自身。

## 项目信息

| 项目 | 内容 |
| --- | --- |
| 仓库 | [MiniMax-AI/MiniMax-M4](https://github.com/MiniMax-AI/MiniMax-M4) |
| GitHub 描述 | （无描述） |
| 许可 | **无 LICENSE 文件；shields 显示 `not specified`**（权重发布后需另行确认模型/代码许可） |
| 主语言 | shields `none`；仓库只有 Markdown、PDF 与图片 |
| 统计（ungh） | **1,376 Star / 65 Fork / 10 关注**；shields：**1.4k Star / 65 Fork / 4 open Issue / 1 contributor** |
| 创建 / 更新 / 推送 | **2026-12-03T07:05:26Z / 2026-12-27T17:02:08Z / 2026-12-04T07:22:21Z** |
| 默认分支 / Release | `main`；**0 Release** |
| 文件清单 | **5 项（ungh 下界）**：`figures/` 3（`.png`/`.jpeg`/`.svg`）、根目录 `README.md`、`docs/` 1（技术报告 PDF） |
| 文档 | `README.md` 3,358 字符；`docs/MiniMax_M4_Technical_Report.pdf`；README 指向平台 API、MiniMax 官网、ModelScope 组织、微信与 Discord |

## 功能与形态

**（一）发布状态页 + 技术报告入口。** README 结构很简单：品牌横幅/徽章、`## Release Status`、`## Introducing MiniMax M4.`、`## Contact Us`；把技术报告 PDF 放在 `docs/`，没有可执行产物。当前更像“公告 + 报告预发布”，而不是模型仓库。

**（二）自述架构与系统创新。** 文字版摘要给出 2.74T/66B/1M、原生多模态 MoE、MSA2、MFlashKV、SSD KV cache 卸载、RL 的 scale-out-then-scale-in；这些是厂商在 README 中的自述，PDF 是否存在完整实验、消融与外部复现需自行读报告与等权重/代码。

**（三）生态链接。** README 顶部（徽章）链接 MiniMax Code、平台文本生成文档、官网、ModelScope 组织、微信与 Discord（邀请码具体值未在本笔记记录）；它把用户导向已有云 API/社区，而非本地权重下载。

**（四）为什么值得记录。** 如果后续真的放出开放权重与代码，2.74T/66B 的稀疏 MoE + 1M 上下文 + SSD KV cache 会是重要发布；但现在只有声明，时间点、许可证、量化/硬件需求、真实评测都未知。

## 使用前需要注意

- **⚠️ “开放权重”尚未兑现**：README 只说 will release weights soon；当前无权重、无推理代码、无 Release、无 LICENSE，不能用于本地部署、微调、评测或商业集成。不要根据新闻/徽章把 M4 当成已开源模型。
- **⚠️ 厂商自述未经独立验证**：2.74T/66B/1M、MSA2、MFlashKV 无延迟损失、SSD KV cache 卸载与 RL 策略均为 README 自述；未读报告全文/未复现，不代表已达到 SOTA 或推理成本低。
- **⚠️ SSD KV cache 的隐含门槛**：把 KV cache 卸载到 SSD 涉及高速盘、驱动/内核、延迟/带宽与数据安全；即便实现发布，也不等于普通单机/消费级 GPU 可轻松跑。
- **⚠️ 无许可 = 默认不可自由使用**：仓库与未来权重都应等明确许可；当前只有图文报告，引用/转载也要注意厂商材料版权。
- **⚠️ 元数据活跃≠产品就绪**：Star 1,376 来自 12 月初发布；最后推送 2026-12-04、0 Release、1 contributor、仅 5 文件；后续是否开放、何时开放均无承诺日期。
- **⚠️ 未实测**：未打开报告全文、未运行任何代码、未获取权重或调用 API，所有规格与结论均为 README 自述。

## 什么时候会再看

- 跟进 MiniMax M4 是否真正发布开放权重/代码/许可证，以及 2.74T MoE 的硬件与推理成本时。
- 研究 1M 上下文下稀疏注意力（MSA2）与 SSD KV cache 卸载的系统设计时。
- 需要一条“只有公告与技术报告、权重未发”的模型仓库案例，区分热度与可用性时。

## 相关笔记

- [返回 GitHub 项目收藏索引](README.md)

## 参考来源

- [MiniMax-AI/MiniMax-M4（GitHub）](https://github.com/MiniMax-AI/MiniMax-M4)
- [项目 README](https://github.com/MiniMax-AI/MiniMax-M4/blob/main/README.md)
- [技术报告 PDF（仓库内）](https://github.com/MiniMax-AI/MiniMax-M4/blob/main/docs/MiniMax_M4_Technical_Report.pdf)
- [ungh.cc 仓库元数据](https://ungh.cc/repos/MiniMax-AI/MiniMax-M4)

> 核验说明：以上基于 2026-12-29 的 README、文件清单与 ungh / shields 快照；未读报告全文、未获取权重或运行模型，所有模型规格与性能均为厂商自述，未独立验证。
