# 研页精读

> 面向研究生与科研人员的 AI 论文阅读微信小程序

![Version](https://img.shields.io/badge/version-1.4.0-2f9b83)
![Platform](https://img.shields.io/badge/platform-WeChat%20Mini%20Program-07c160)
![Backend](https://img.shields.io/badge/backend-FastAPI-009688)
![RAG](https://img.shields.io/badge/retrieval-Hybrid%20RAG-3b66dc)
![Status](https://img.shields.io/badge/status-active-e0bc55)

研页精读把论文从一份静态 PDF 变成可检索、可追问、可复现的研究资料。用户可以上传 PDF 或通过 arXiv 链接导入论文，获得全文精读、证据溯源问答、图表解读、复现建议和组会汇报材料。

本仓库用于公开展示产品、架构与版本演进。**完整业务源码、部署配置和模型密钥均不在本仓库中。**

## 产品预览

<p align="center">
  <img src="assets/screenshots/home.png" width="30%" alt="研页精读首页">
  <img src="assets/screenshots/upload.png" width="30%" alt="论文上传与精读">
  <img src="assets/screenshots/profile.png" width="30%" alt="个人工作台">
</p>

## 核心能力

| 能力 | 说明 |
| --- | --- |
| PDF 与 arXiv 导入 | 支持 PDF 分片上传、断点续传和 arXiv 链接导入 |
| AI 全文精读 | 按页面、章节和段落处理全文，输出结构化研究笔记 |
| 混合 RAG 问答 | 结合 BM25、向量检索、RRF、MMR 与模型重排返回来源证据 |
| 图表与页面解读 | 选择原文页码，由多模态模型理解图、表、公式及页面上下文 |
| 复现辅助 | 提取数据集、训练设置、指标、硬件环境、代码线索和复现风险 |
| 研究资产管理 | 管理论文状态、标签、导入时间、收藏和历史问答 |
| 汇报生成 | 生成摘要、创新点、局限性、复现建议和组会提纲 |

## 技术架构

```mermaid
flowchart LR
    A["微信小程序"] --> B["HTTPS API / 上传会话"]
    B --> C["FastAPI 服务"]
    C --> D["后台分析任务"]
    D --> E["PDF 文本与版面解析"]
    D --> F["DeepSeek 文本推理"]
    D --> G["Qwen 多模态回退"]
    E --> H["混合 RAG 索引"]
    F --> I["结构化精读结果"]
    G --> I
    H --> J["证据溯源问答"]
    I --> A
    J --> A
```

更完整的设计说明见 [系统架构](docs/architecture.md)。

## 工程重点

- 大文件采用 512KB 分片传输，支持上传会话查询与断点恢复。
- PDF 解析执行页面质量检测，仅对乱码、扫描页或图表密集页使用多模态回退。
- 问答优先返回论文内证据；证据不足时明确拒答，降低模型臆测。
- API Key 只保存在服务器环境变量中，不进入小程序包、日志和展示仓库。
- 后端覆盖 105 项自动化测试，并执行语法检查、敏感信息扫描和接口冒烟测试。

<p align="center">
  <img src="assets/screenshots/progress.png" width="82%" alt="后台精读任务进度与阶段反馈">
</p>

## 版本演进

| 版本 | 重点改进 |
| --- | --- |
| 1.0 | PDF 精读、论文问答与论文库 MVP |
| 1.1 | 真机上传诊断、错误恢复、结果导出和用户反馈入口 |
| 1.2 | 大文件分片上传、后台任务与更清晰的处理进度 |
| 1.3 | 混合 RAG、证据重排、复杂 PDF 质量检测与多模态回退 |
| 1.4 | 原文页面选择、图表上下文解读与视觉阅读工作流 |

详细记录见 [CHANGELOG.md](CHANGELOG.md)。

## 隐私与安全

- 用户仅应上传本人有权使用的论文文件。
- 论文内容只用于完成用户主动发起的解析、检索和问答任务。
- 小程序端不保存模型服务商密钥，也不允许用户直接接触服务端凭据。
- AI 生成内容可能存在偏差，关键结论应回到论文原文核验。

安全说明见 [SECURITY.md](SECURITY.md)。

## 反馈

产品建议、兼容性问题和使用体验可以通过 [GitHub Issues](https://github.com/mybrain-naozi/yanyejingdu-showcase/issues) 提交。提交问题时请勿附带未公开论文、API Key、手机号或其他敏感信息。

## 仓库说明

这是产品展示仓库，不包含可部署源码，也不代表项目采用开源许可证。未经授权，请勿复制产品名称、视觉资产或完整产品实现。

Copyright (c) 2026 mybrain-naozi. All rights reserved.
