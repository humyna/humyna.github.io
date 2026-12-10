---
title: "Finn"
description: "About Finn: senior backend engineer and tech lead working on FinTech systems and AI agents."
showDate: false
showReadingTime: false
showWordCount: false
showAuthor: false
showTableOfContents: false
showTaxonomies: false
showPagination: false
showComments: false
---

{{< profile-card location="Singapore" role="Senior Backend Engineer & Tech Lead" focus="Distributed systems · FinTech · AI agents" status="Open to new roles" >}}

Hi, I'm Finn. I'm a senior Java backend engineer and tech lead with 15+ years of experience, 12+ of them in FinTech. Most of my career has been spent on systems where a wrong number is not an option: fund matching, payments, commissions, and the access control and audit trails around them.

Lately I've been putting AI agents to work, carefully. I took my previous company's first production AI application from research to launch. On my own, I now run a small multi-agent "factory" that plans, writes, tests and reviews code under human approval. What I care about most are the parts that make agents trustworthy in production: isolation, audit logs and hard spending limits.

## Experience

### FinTech: a large Chinese FinTech group (12+ years)

Senior backend engineer, tech lead and team lead (teams of 5–10) across wealth management, lending and fund matching.

- **Fund-matching engine.** Built it from scratch. It matched more than RMB 90 billion and cut matching time from a day to seconds, with zero mismatched funds.
- **Database migration.** Led the move of the core systems from Oracle to sharded MySQL, switching over all 35 dependent systems with zero data loss.
- **Architecture evolution.** Led two incremental re-architectures (monolith → Dubbo → Spring Cloud) without pausing business releases.
- **Access control for audits.** Built a centralized RBAC service for 6 back-office systems, all of which then passed SOX 404 and China's MLPS Level 3 audits.
- **API gateway and high availability.** Built the API gateway for a wealth business line and moved 3 apps onto it with zero downtime. For a major live-streamed launch, more than doubled throughput and cut peak CPU from 70% to under 5%.
- **Rules engine.** Designed a versioned commission engine (LiteFlow + Groovy) for 1,000+ financial advisors. Ran it in parallel with the legacy system for 3 cycles and cut over only when there were zero unexplained discrepancies.
- **First production AI application.** Built an assistant for financial advisors on Spring Boot and LangChain4j: 20+ business scenarios behind one entry point, streamed responses, durable and auditable conversation history, and RAG knowledge bases.

### Telecom software (3+ years)

Java engineer on business support systems (BSS) for a national telecom carrier: requirements, design, development and on-site deployment, including a unified configuration platform for regional branches.

## What I'm building now

- **An agent factory.** Coordinator, builder, QA, reviewer and compliance agents work through a task queue, and a human approves what merges. Over six days it ran 666 times across 46 tasks.
- **JD2CV.** A web app that tailors a resume to a job description, built in five days with the factory.

More on the [Projects]({{< relref "/projects" >}}) page.

## Technologies

- **Backend:** Java (JVM tuning, concurrency), Spring Boot, Spring Cloud, Dubbo, MyBatis, Groovy, LiteFlow
- **Data & messaging:** MySQL (sharding with ShardingSphere), Oracle, Redis, Kafka, RocketMQ
- **Reliability:** API gateways, rate limiting and degradation, SkyWalking, Arthas, JProfiler
- **AI & agents:** LangChain4j, RAG (Weaviate, Dify), Claude Code, multi-agent workflows
- **Infrastructure:** Docker, Kubernetes, Jenkins, GitHub Actions, Linux

## Education

B.Eng. in Computer Science and Technology, Harbin Engineering University.

## This blog

I write about building AI agents you can trust, backend architecture, and what I learn shipping software with agents.
