---
title: "Finn"
description: "关于 Finn：资深后端工程师、技术负责人，做金融科技系统和 AI agent。"
showDate: false
showReadingTime: false
showWordCount: false
showAuthor: false
showTableOfContents: false
showTaxonomies: false
showPagination: false
showComments: false
---

{{< profile-card location="新加坡" role="资深后端工程师 / 技术负责人" focus="分布式系统 · 金融科技 · AI Agent" status="正在看新机会" >}}

你好，我是 Finn。我是一名资深 Java 后端工程师和技术负责人，工作 15 年以上，其中 12 年以上在金融科技行业。职业生涯的大部分时间，我都在做「数字不能错」的系统：资金撮合、支付、佣金计算，以及围绕它们的权限控制和审计记录。

最近我在把 AI agent 用到实际工作里，而且用得很谨慎。我把上一家公司第一个上线的 AI 应用从调研一路做到生产。现在我自己搭了一个多 agent 的「工厂」，由 agent 规划、写代码、测试、互相评审，人来批准合并。我最在意的是让 agent 在生产环境里值得信任的那些部分：隔离、审计日志和硬性的花费上限。

## 经历

### 金融科技：国内一家大型金融科技集团（12 年以上）

资深后端工程师、技术负责人、团队负责人（团队 5–10 人），覆盖财富管理、借贷和资金撮合业务。

- **资金撮合引擎。**从零搭建，累计撮合超过 900 亿元人民币，撮合耗时从一天缩短到几秒，资金零错配。
- **数据库迁移。**主导核心系统从 Oracle 迁到分库分表的 MySQL，35 个依赖系统全部切换，数据零丢失。
- **架构演进。**主导两次渐进式重构（单体 → Dubbo → Spring Cloud），期间业务发布没有停。
- **为审计而建的权限系统。**搭建统一 RBAC 服务，接入 6 个后台系统，之后全部通过 SOX 404 和等保三级审计。
- **API 网关和高可用。**为一条财富业务线搭建 API 网关，零停机迁移 3 个 App；在一次大型直播发布会上，吞吐量提升一倍以上，峰值 CPU 从 70% 降到 5% 以下。
- **规则引擎。**设计带版本管理的佣金引擎（LiteFlow + Groovy），服务 1000 多名理财师；与老系统并行跑了 3 个周期，确认没有任何无法解释的差异后才切换。
- **第一个生产环境 AI 应用。**基于 Spring Boot 和 LangChain4j 为理财师打造智能助手：一个入口承载 20 多个业务场景，流式返回，对话记录持久化、可审计，并配有 RAG 知识库。

### 电信软件（3 年以上）

为一家全国性电信运营商做业务支撑系统（BSS）的 Java 工程师：负责需求、设计、开发和现场部署，其中包括面向省级分公司的统一配置平台。

## 现在在做什么

- **agent 工厂。**协调、构建、QA、评审、合规几个 agent 按任务队列协作，由人来批准合并。六天里跑了 666 次，覆盖 46 个任务。
- **JD2CV。**按岗位描述定制简历的网页应用，用这个工厂五天做出来。

详见[项目]({{< relref "/projects" >}})页。

## 技术栈

- **后端：**Java（JVM 调优、并发）、Spring Boot、Spring Cloud、Dubbo、MyBatis、Groovy、LiteFlow
- **数据与消息：**MySQL（ShardingSphere 分库分表）、Oracle、Redis、Kafka、RocketMQ
- **稳定性：**API 网关、限流降级、SkyWalking、Arthas、JProfiler
- **AI 与 agent：**LangChain4j、RAG（Weaviate、Dify）、Claude Code、多 agent 工作流
- **基础设施：**Docker、Kubernetes、Jenkins、GitHub Actions、Linux

## 教育背景

哈尔滨工程大学，计算机科学与技术，工学学士。

## 关于这个博客

这里写怎样做出值得信任的 AI agent、后端架构，以及用 agent 交付软件的过程中学到的东西。
