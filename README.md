<p align="center">
  <img src="assets/brand/logo.jpg" width="132" alt="研页精读 Logo">
</p>

<h1 align="center">研页精读</h1>

<p align="center"><strong>把论文变成可检索、可追问、可复现的研究资产</strong></p>

<p align="center">
  PDF 全文精读 · 证据溯源问答 · 图表理解 · 复现建议 · 组会汇报
</p>

<p align="center">
  <a href="https://github.com/mybrain-naozi/yanyejingdu-showcase/releases/latest"><img src="https://img.shields.io/github/v/release/mybrain-naozi/yanyejingdu-showcase?style=flat-square&color=3b66dc" alt="Latest release"></a>
  <img src="https://img.shields.io/badge/platform-WeChat_Mini_Program-07c160?style=flat-square" alt="WeChat Mini Program">
  <img src="https://img.shields.io/badge/backend-FastAPI-009688?style=flat-square" alt="FastAPI">
  <img src="https://img.shields.io/badge/retrieval-Hybrid_RAG-2f9b83?style=flat-square" alt="Hybrid RAG">
  <a href="https://github.com/mybrain-naozi/yanyejingdu-showcase/issues"><img src="https://img.shields.io/github/issues/mybrain-naozi/yanyejingdu-showcase?style=flat-square&color=e0bc55" alt="GitHub issues"></a>
</p>

<p align="center">
  <a href="#产品预览">产品预览</a> ·
  <a href="#从-pdf-到研究资产">工作流</a> ·
  <a href="#技术架构">技术架构</a> ·
  <a href="#版本演进">版本演进</a> ·
  <a href="#隐私与安全">隐私安全</a>
</p>

<p align="center"><strong>微信内搜索「研页精读」即可使用</strong></p>

---

## 为什么做研页精读

通用大模型能回答问题，但科研阅读需要更严格的上下文：答案来自哪一页、图表表达了什么、实验如何复现、证据是否真的存在于原文。

研页精读不是简单地“把 PDF 丢进聊天框”，而是围绕研究生的完整阅读流程设计：

- **读得完整**：按页面、章节和段落处理全文，而不是只读摘要。
- **问得有据**：回答附带页码、章节和原文片段，方便回到论文核验。
- **看懂图表**：选择论文原文页，由多模态模型结合图、表、公式与页面文字解读。
- **落到行动**：把阅读结果整理成复现建议、局限性分析和组会汇报提纲。

> 这个项目由一名研究生从需求、产品设计、前后端开发、云部署、备案到 iPhone 真机测试独立推进，持续用真实论文和真实用户反馈迭代。

## 产品预览

<p align="center">
  <img src="assets/screenshots/home.png" width="29%" alt="研页精读首页">
  &nbsp;
  <img src="assets/screenshots/upload.png" width="29%" alt="论文上传与精读">
  &nbsp;
  <img src="assets/screenshots/profile.png" width="29%" alt="个人工作台">
</p>

<p align="center">
  <sub>首页与研究额度 · PDF 上传和后台精读 · 模型服务与个人工作台</sub>
</p>

## 从 PDF 到研究资产

| 阶段 | 系统行为 | 用户得到什么 |
| --- | --- | --- |
| **01 导入** | 从微信文件、arXiv 链接或手动摘要创建论文 | 统一的论文条目与来源记录 |
| **02 传输** | 大文件分片上传，查询已接收分片并支持断点恢复 | iPhone 网络波动后可以继续 |
| **03 解析** | 提取页面文本、章节结构、标题和页面质量 | 可检索的全文与可靠元数据 |
| **04 精读** | DeepSeek 分段阅读全文，Qwen 按需处理视觉页面 | 摘要、创新点、方法、实验与局限性 |
| **05 追问** | 混合召回、结果融合、去重与模型重排 | 带页码、章节和原文证据的回答 |
| **06 输出** | 组织复现雷达、图表解读和汇报结构 | 可继续研究与汇报的行动材料 |

## 能力地图

| 阅读与理解 | 检索与证据 | 研究管理 |
| --- | --- | --- |
| PDF 全文分段精读 | BM25 + 向量混合召回 | 阅读状态、收藏与标签 |
| 图表、公式和页面解读 | RRF 融合与 MMR 去重 | 导入时间与来源管理 |
| 结构化摘要与创新点 | Flash 模型证据重排 | 历史论文与问答记录 |
| 训练设置与指标提取 | 证据不足时明确拒答 | 组会提纲与汇报文本 |
| 复现条件与风险检查 | 页码、章节、片段可追溯 | 多论文对比持续规划 |

## 双模型协作

研页精读不让单一模型处理所有任务，而是根据内容类型进行路由。

| 模型通道 | 主要职责 | 设计目的 |
| --- | --- | --- |
| **DeepSeek** | 全文分段理解、结构化总结、普通问答和综合判断 | 保持文本推理质量与处理效率 |
| **Qwen 多模态** | 图表、公式、扫描页和低质量文本页的视觉理解 | 补足纯文本解析丢失的视觉信息 |

## 可靠性不是一句口号

<table>
  <tr>
    <td align="center"><strong>20 MB</strong><br><sub>单篇 PDF 上限</sub></td>
    <td align="center"><strong>200 页</strong><br><sub>单篇页数上限</sub></td>
    <td align="center"><strong>512 KB</strong><br><sub>上传分片大小</sub></td>
    <td align="center"><strong>105 项</strong><br><sub>后端自动化测试</sub></td>
  </tr>
</table>

### 当前免费体验额度

<table>
  <tr>
    <td align="center"><strong>5 篇 / 天</strong><br><sub>PDF 全文精读</sub></td>
    <td align="center"><strong>50 次 / 天</strong><br><sub>论文证据问答</sub></td>
    <td align="center"><strong>10 次 / 天</strong><br><sub>原文页面与图表解读</sub></td>
  </tr>
</table>

额度按服务端自然日重置，实际使用情况和剩余额度以小程序「我的」工作台显示为准。

- 上传、完成与后台分析任务保持幂等，重复请求不会重复创建论文。
- 分片传输避免一次把整份 PDF 放进手机或服务器内存。
- 模型重排和多模态解析均有超时回退，不阻断基础文本阅读。
- 后台任务返回处理阶段、进度、错误码、可重试状态和阶段耗时。
- PDF 解析先做页面质量检测，只把异常页交给多模态通道。

<details>
  <summary><strong>查看后台任务的阶段进度</strong></summary>
  <br>
  <p align="center">
    <img src="assets/screenshots/progress.png" width="82%" alt="后台精读任务进度与阶段反馈">
  </p>
</details>

## 技术架构

```mermaid
flowchart LR
    A["微信小程序"] --> B["HTTPS API / 上传会话"]
    B --> C["FastAPI 服务"]
    C --> D["后台分析任务"]
    D --> E["PDF 文本与版面解析"]
    D --> F["DeepSeek 文本推理"]
    D --> G["Qwen 多模态回退"]
    E --> H["章节与页面感知分块"]
    H --> I["BM25 + 向量索引"]
    I --> J["RRF + MMR + 重排"]
    F --> K["结构化精读结果"]
    G --> K
    J --> L["证据溯源问答"]
    K --> A
    L --> A
```

架构采用“轻量文本主路径 + 低质量页面按需增强”，适配个人服务器资源，不在 2 核 4GB 服务器上直接运行整套重型文档模型。

[查看完整系统架构](docs/architecture.md)

## 版本演进

> **当前版本：1.4.0 · 视觉阅读**
> 论文中的图片不再是精读盲区。用户可以选择原文页码，让多模态模型结合图表、公式和页面上下文进行解读。

| 版本 | 迭代重点 |
| --- | --- |
| **1.4** | 原文页面选择、图表上下文解读与视觉阅读工作流 |
| **1.3** | 混合 RAG、证据重排、复杂 PDF 质量检测与多模态回退 |
| **1.2** | 大文件分片上传、后台任务与细粒度处理进度 |
| **1.1** | 真机上传诊断、错误恢复、结果导出和用户反馈入口 |
| **1.0** | PDF 精读、论文问答和论文库 MVP |

[查看完整更新日志](CHANGELOG.md) · [查看 1.4.0 Release](https://github.com/mybrain-naozi/yanyejingdu-showcase/releases/tag/v1.4.0) · [查看后续路线图](docs/roadmap.md)

## 隐私与安全

- 用户仅应上传本人有权使用的论文文件。
- 论文内容只用于完成用户主动发起的解析、检索和问答任务。
- 小程序端不保存模型服务商密钥，也不允许用户直接接触服务端凭据。
- API Key 只存在于服务器环境变量，不进入小程序包、日志或本展示仓库。
- AI 生成内容可能存在偏差，关键结论应回到论文原文核验。

[查看安全说明](SECURITY.md)

## 反馈与项目资料

| 入口 | 用途 |
| --- | --- |
| [问题反馈](https://github.com/mybrain-naozi/yanyejingdu-showcase/issues/new?template=bug_report.yml) | 上传、精读、问答、图表解读和真机兼容问题 |
| [功能建议](https://github.com/mybrain-naozi/yanyejingdu-showcase/issues/new?template=feature_request.yml) | 提交科研阅读工作流与产品建议 |
| [系统架构](docs/architecture.md) | 查看上传、解析、模型路由和 RAG 链路 |
| [更新日志](CHANGELOG.md) | 查看各版本对用户可见的改进 |
| [产品路线图](docs/roadmap.md) | 查看近期与后续规划 |

反馈截图请先脱敏，不要附带未公开论文、API Key、手机号或其他敏感信息。

## 仓库边界

这是研页精读的**公开产品展示仓库**，用于记录产品、架构和版本演进。完整业务源码、生产部署配置、用户数据和模型密钥均不在本仓库中。

本仓库不代表项目采用开源许可证。未经授权，请勿复制产品名称、视觉资产或完整产品实现。

<p align="center">
  <strong>研页精读 · 让每一次论文阅读都沉淀为研究资产</strong>
</p>

<p align="center">
  Copyright (c) 2026 mybrain-naozi. All rights reserved.
</p>
