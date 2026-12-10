---
title: "关于我"
description: "关于 Finn：后端架构师、技术负责人，做金融级后端系统和 AI Agent 工程。"
showDate: false
showReadingTime: false
showWordCount: false
showAuthor: false
showTableOfContents: false
showTaxonomies: false
showPagination: false
showComments: false
---

{{< profile-card location="新加坡" role="后端架构师 / 技术负责人" focus="金融科技系统 · AI Agent 工程" status="正在看新机会" >}}

你好，我是 Finn，后端架构师和技术负责人。一个系统，我最在意两件事：数算得对，出了问题能查清楚。

我做过的系统大多容不得错。资金撮合、支付、佣金核算，算错一个数就是真金白银的损失；权限控制和全链路审计，决定了审计和监管能不能签字。我现在把这套工程习惯用在两类工作上：高可靠的后端系统，和真正能上线的 AI 应用。

最近我把大部分时间投在 AI Agent 的工程化上，让 agent 承担真实的研发工作，同时不降低质量标准。我搭了一支由 agent 组成的小研发组，分工规划、写代码、测试和评审。架构决策由我来定；每一处改动都要先过我设下的检查，检查之外的改动要等我批准才能合入。六天里它们跑了 [666 次]({{< relref "/projects/agent-factory" >}})，覆盖 46 个任务，其中 451 次通过；我用它五天做出了一个按岗位定制简历的网页应用 [JD2CV]({{< relref "/projects/jd2cv" >}})。我的大部分精力花在约束它们的基础设施上：隔离的运行环境、审计日志、硬性的花费上限，以及把每一次失败如实记下来的复盘。

在此之前，我在一家金融科技公司做后端技术负责人，带团队交付财富管理、借贷和资金撮合的核心系统：

- **资金撮合与架构演进**。我从零搭建资金撮合引擎，累计撮合超过 900 亿元，撮合耗时从一天缩短到几秒，资金零错配。业务照常发布的同时，我主导核心库从 Oracle 迁到分库分表的 MySQL，35 个依赖系统全部切换，数据零丢失；也主导了架构从单体到 Dubbo、再到 Spring Cloud 的演进。
- **工程与合规的交界**。我搭建的统一权限服务，让 6 个后台系统通过了 SOX 404 和等保三级审计。重构服务 1000 多名理财师的佣金引擎时，新老系统并行核对了 3 个完整周期，每一处差异都查清后才切换。公司大型直播发布会前，我带团队做全链路调优，吞吐量提升一倍以上，峰值 CPU 从 70% 降到 5% 以下。
- **金融场景的 AI 落地**。我主导了公司第一个上线的生产级 AI 应用：理财师智能助手。金融行业对数据和回答的准确性要求极严，把产品信息或客户数据答错，比不回答更糟，所以准确性是整个设计的出发点：通过 RAG 让回答以内部知识库为依据；一个入口承载 20 多个业务场景，每个场景单独编写和调校 Prompt；不同用户、不同场景的上下文相互隔离；所有对话持久化保存，随时可以审计。回答流式返回，大部分代码由我编写。

更早之前，我做过全国性电信运营商的业务支撑系统。我毕业于哈尔滨工程大学计算机专业。

这个博客主要写三件事：怎样让 AI Agent 交付生产级软件，高可靠后端架构的演进，以及让两者在真实业务里靠得住的工程做法。我正在做的项目在[项目]({{< relref "/projects" >}})页，以前写的 Java 和分布式系统文章在[归档](/zh-cn/categories/archive/)里。

## 技术栈

- 🤖 **AI 与 Agent 工程**：多 agent 协作（Claude Code）、RAG（LangChain4j、Dify、Weaviate）、Prompt 设计、沙箱隔离、审计与花费护栏、流式接口
- 🏗 **后端与分布式系统**：Java、Spring Boot、Spring Cloud、Dubbo、MyBatis、MySQL（ShardingSphere 分库分表）、Oracle、Redis、Kafka、RocketMQ、JVM 与高并发调优
- 🛡 **安全、合规与基础设施**：RBAC 统一权限、全链路审计、SOX 404 与等保三级合规、Docker、Kubernetes、Jenkins CI/CD、SkyWalking、Arthas
