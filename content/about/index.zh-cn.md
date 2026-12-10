---
title: "Finn"
description: "关于 Finn：后端工程师、技术负责人，做金融科技系统和 AI agent。"
showDate: false
showReadingTime: false
showWordCount: false
showAuthor: false
showTableOfContents: false
showTaxonomies: false
showPagination: false
showComments: false
---

{{< profile-card location="新加坡" role="资深后端工程师 / 技术负责人" focus="金融科技系统 · AI Agent" status="正在看新机会" >}}

我是 Finn。我做的后端系统，算错一个数就是真金白银的损失：资金撮合、支付、佣金，还有让监管能签字放行的权限控制和审计记录。

最近我在琢磨，怎样让 AI agent 承担真实的工程工作，又不降低这条标准。我带着一小队 agent 规划、写代码、测试和评审，每一次合并都要我点头。我的大部分精力花在它们周围的东西上：隔离的运行环境、审计日志、硬性的花费上限，以及如实记下哪里失败了。

我最早做全国性电信运营商的业务支撑系统，后来转到金融科技，带后端团队做财富管理、借贷和资金撮合。我从零搭建的资金撮合引擎，累计撮合超过 900 亿元，把撮合时间从一天缩短到几秒，没有错配过一笔资金。我把核心系统从 Oracle 迁到分库分表的 MySQL，35 个依赖系统全部切换，数据零丢失；也在业务照常发布的同时，把架构从单体演进到 Dubbo，再到 Spring Cloud。

我的很多工作落在工程和合规的交界处。我搭的统一权限服务，让 6 个后台系统通过了 SOX 404 和等保三级审计。服务 1000 多名理财师的佣金引擎，和老系统并行跑了 3 个周期，每一处差异都查清楚了才切换。公司一场直播发布会前，我的团队把吞吐量提升了一倍以上，峰值 CPU 从 70% 降到 5% 以下。

我还主导了上一家公司第一个上线的 AI 应用：给理财师用的智能助手，一个入口承载 20 多个业务场景，流式返回答案，对话记录可审计，并用 RAG 接入内部知识。大部分代码是我自己写的。

这个博客写用 AI agent 做真实软件、后端架构，以及让两者都靠得住的做法。我正在做的东西在[项目]({{< relref "/projects" >}})页，以前写的 Java 文章在[归档](/zh-cn/categories/archive/)里。

我毕业于哈尔滨工程大学计算机专业。

## 技术栈

- **后端：**Java、Spring Boot、Spring Cloud、Dubbo、MyBatis、Groovy、LiteFlow
- **数据与消息：**MySQL（ShardingSphere 分库分表）、Oracle、Redis、Kafka、RocketMQ
- **生产运维：**SkyWalking、Arthas、JProfiler、Docker、Kubernetes、Jenkins、GitHub Actions
- **AI：**LangChain4j、RAG（Weaviate、Dify）、Claude Code、多 agent 工作流
