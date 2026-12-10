---
title: "关于我"
description: "关于 Finn：资深后端工程师，做金融科技系统和 AI Agent 工程。"
showDate: false
showReadingTime: false
showWordCount: false
showAuthor: false
showTableOfContents: false
showTaxonomies: false
showPagination: false
showComments: false
---

{{< profile-card location="新加坡" role="资深后端工程师" focus="金融科技系统 · AI Agent 工程" status="正在看新机会" >}}

我是 Finn，资深后端工程师。我做的大多是金融系统：资金撮合、支付、佣金核算，还有围绕它们的权限控制和审计。这类系统数字错不得，出了问题也必须查得清原因，所以我习惯先把校验、对账和审计记录做扎实。

最近我在用 AI agent 写代码。几个 agent 分工做规划、写代码、测试和评审，技术方案由我来定；改动先过我设好的自动检查，通过了才能合入，过不了的等我人工审。六天里它们跑了 [666 次]({{< relref "/projects/agent-factory" >}})，覆盖 46 个任务，其中 451 次通过；我也用这套做法，五天做出了按岗位定制简历的网页应用 [JD2CV]({{< relref "/projects/jd2cv" >}})。我的大部分精力花在约束它们的规则上：隔离的运行环境、审计日志、花费上限，以及失败之后的复盘记录。

在此之前，我在一家金融科技公司做资深后端工程师和技术负责人，带 5 到 10 人的团队，交付财富管理、借贷和资金撮合的核心系统：

- **资金撮合与架构演进**。我从零搭建资金撮合引擎，累计撮合超过 900 亿元，撮合耗时从一天缩短到几秒，资金零错配。业务照常发布的同时，我主导核心库从 Oracle 迁到分库分表的 MySQL，35 个依赖系统全部切换，数据零丢失；也主导了架构从单体到 Dubbo、再到 Spring Cloud 的演进。
- **工程与合规的交界**。我搭建的统一权限服务，让 6 个后台系统通过了 SOX 404 和等保三级审计。重构服务 1000 多名理财师的佣金引擎时，新老系统并行核对了 3 个完整周期，每一处差异都查清后才切换。公司大型直播发布会前，我带团队做全链路调优，吞吐量提升一倍以上，峰值 CPU 从 70% 降到 5% 以下。
- **金融场景的 AI 落地**。我主导了公司第一个上线的生产级 AI 应用：理财师智能助手。金融行业对数据和回答的准确性要求极严，把产品信息或客户数据答错，比不回答更糟，所以准确性是整个设计的出发点：通过 RAG 让回答以内部知识库为依据；一个入口承载 20 多个业务场景，每个场景单独编写和调校 Prompt；不同用户、不同场景的上下文相互隔离；所有对话持久化保存，随时可以审计。回答流式返回，大部分代码由我编写。

更早之前，我做过全国性电信运营商的业务支撑系统。我毕业于哈尔滨工程大学计算机专业。

这个博客主要写三件事：怎样让 AI Agent 交付生产级软件，高可靠后端架构的演进，以及让两者在真实业务里靠得住的工程做法。我正在做的项目在[项目]({{< relref "/projects" >}})页，以前写的 Java 和分布式系统文章在[归档](/zh-cn/categories/archive/)里。

## 技术栈

- **AI 与 Agent 工程**：多 agent 协作（Claude Code）、RAG（LangChain4j、Dify、Weaviate）、Prompt 设计、沙箱隔离、审计与花费护栏、流式接口
- **后端与分布式系统**：Java、Spring Boot、Spring Cloud、Dubbo、MyBatis、MySQL（ShardingSphere 分库分表）、Oracle、Redis、Kafka、RocketMQ、JVM 与高并发调优
- **安全、合规与基础设施**：RBAC 统一权限、全链路审计、SOX 404 与等保三级合规、Docker、Kubernetes、Jenkins CI/CD、SkyWalking、Arthas
