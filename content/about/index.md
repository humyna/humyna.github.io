---
title: "About me"
description: "About Finn: backend engineer and tech lead working on FinTech systems and AI agents."
showDate: false
showReadingTime: false
showWordCount: false
showAuthor: false
showTableOfContents: false
showTaxonomies: false
showPagination: false
showComments: false
---

{{< profile-card location="Singapore" role="Senior backend engineer & tech lead" focus="FinTech systems · AI agents" status="Open to new roles" >}}

I'm Finn. I build backend systems where a wrong number costs real money: fund matching, payments, commissions, and the access controls and audit trails that let a regulator sign off on them.

These days I'm working out how to put AI agents on real engineering work without lowering that bar. I run a small crew of agents that plan, write, test and review code, and nothing merges until I approve it. Most of my effort goes into what surrounds them: isolated runtimes, audit logs, hard spending limits, and an honest record of what fails.

I started out on support systems for a national telecom carrier, then moved into FinTech, where I led backend teams across wealth management, lending and fund matching. I built a fund-matching engine from scratch that has matched more than RMB 90 billion. It cut matching from a day to seconds without a single misallocated fund. I moved the core systems from Oracle to sharded MySQL, switching over 35 dependent systems with no data lost, and took the architecture from a monolith to Dubbo to Spring Cloud while releases kept shipping.

Much of my work has sat where engineering meets compliance. A central access-control service I built let six back-office systems pass SOX 404 and China's MLPS Level 3 audits. A commission engine for more than 1,000 financial advisors ran next to the old system for three cycles, and we switched only when every difference had an explanation. For a live-streamed company launch, my team more than doubled throughput and brought peak CPU down from 70% to under 5%.

I also led my last company's first AI application in production: an assistant for financial advisors that put more than 20 business scenarios behind one entry point, with streamed answers, conversation history you can audit, and RAG over internal knowledge. I wrote most of its code myself.

On this blog I write about running AI agents on real software, backend architecture, and the habits that keep both trustworthy. What I'm building now is on the [Projects]({{< relref "/projects" >}}) page, and older Java posts are in the [archive](/categories/archive/).

I studied computer science at Harbin Engineering University.

## Technologies

- **Backend:** Java, Spring Boot, Spring Cloud, Dubbo, MyBatis, Groovy, LiteFlow
- **Data and messaging:** MySQL with ShardingSphere, Oracle, Redis, Kafka, RocketMQ
- **Production:** SkyWalking, Arthas, JProfiler, Docker, Kubernetes, Jenkins, GitHub Actions
- **AI:** LangChain4j, RAG with Weaviate and Dify, Claude Code, multi-agent workflows
