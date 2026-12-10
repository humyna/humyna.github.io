---
title: "About me"
description: "About Finn: senior backend engineer working on FinTech systems and AI agent engineering."
showDate: false
showReadingTime: false
showWordCount: false
showAuthor: false
showTableOfContents: false
showTaxonomies: false
showPagination: false
showComments: false
---

{{< profile-card location="Singapore" role="Senior backend engineer" focus="FinTech systems · AI agent engineering" status="Open to new roles" >}}

I'm Finn, a senior backend engineer. Most of my work has been on financial systems: fund matching, payments, commission calculation, and the access control and audit trails around them. In those systems the numbers can't be wrong, and when something does go wrong you have to be able to trace why, so I get validation, reconciliation and audit records right first.

Lately I've been writing code with AI agents. A few agents split the planning, coding, testing and review, and I make the technical calls. A change merges only after it passes the automatic checks I set up; anything that doesn't pass waits for me to review it. Over six days they made [666 runs]({{< relref "/projects/agent-factory" >}}) across 46 tasks, 451 of which passed, and I used the same setup to build [JD2CV]({{< relref "/projects/jd2cv" >}}), a resume-tailoring web app, in five days. Most of my effort goes into the rules around them: isolated runtimes, audit logs, spending caps, and notes on what failed.

Before this I was a senior backend engineer and tech lead at a FinTech company, leading teams of 5 to 10 that delivered core systems for wealth management, lending and fund matching:

- **Fund matching and architecture evolution.** I built the fund-matching engine from scratch. It has matched more than RMB 90 billion and cut matching from a day to seconds with zero misallocated funds. While releases kept shipping, I led the move of the core database from Oracle to sharded MySQL, switching over 35 dependent systems with no data lost, and took the architecture from a monolith to Dubbo to Spring Cloud.
- **Where engineering meets compliance.** The central access-control service I built let 6 back-office systems pass SOX 404 and China's MLPS Level 3 audits. When we rebuilt the commission engine for more than 1,000 financial advisors, old and new ran side by side for 3 full cycles, and we switched only after every difference was explained. Before a major live-streamed company launch, I led end-to-end tuning that more than doubled throughput and cut peak CPU from 70% to under 5%.
- **AI in a financial setting.** I led the company's first production AI application, an assistant for financial advisors. In finance, a confident wrong answer about a product or a client's data is worse than no answer, so accuracy drove the design. Answers are grounded in internal knowledge through RAG. Each of the 20+ business scenarios behind its single entry point has its own prompts, written and tuned for that scenario. Each user's and each scenario's context is kept separate, and every conversation is stored so it can be audited. Answers stream in real time. I wrote most of the code.

Earlier, I built business support systems for a national telecom carrier. I studied computer science at Harbin Engineering University.

On this blog I write about three things: getting AI agents to ship production software, evolving reliable backend architecture, and the engineering practices that keep both trustworthy in real business. What I'm building is on the [Projects]({{< relref "/projects" >}}) page, and older Java and distributed-systems posts are in the [archive](/categories/archive/).

## Technologies

- **AI & agent engineering:** multi-agent workflows (Claude Code), RAG (LangChain4j, Dify, Weaviate), prompt design, sandbox isolation, audit and spend guardrails, streaming APIs
- **Backend & distributed systems:** Java, Spring Boot, Spring Cloud, Dubbo, MyBatis, MySQL (sharding with ShardingSphere), Oracle, Redis, Kafka, RocketMQ, JVM and high-concurrency tuning
- **Security, compliance & infrastructure:** RBAC, end-to-end audit trails, SOX 404 and MLPS Level 3 compliance, Docker, Kubernetes, Jenkins CI/CD, SkyWalking, Arthas
