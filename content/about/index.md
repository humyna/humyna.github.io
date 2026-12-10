---
title: "About me"
description: "About Finn: senior backend engineer and tech lead building finance-grade backend systems and AI agent engineering."
showDate: false
showReadingTime: false
showWordCount: false
showAuthor: false
showTableOfContents: false
showTaxonomies: false
showPagination: false
showComments: false
---

{{< profile-card location="Singapore" role="Senior backend engineer & tech lead" focus="FinTech systems · AI agent engineering" status="Open to new roles" >}}

I'm Finn, a senior backend engineer and tech lead. I care about two things in a system: that it gets the numbers right, and that when something goes wrong you can find out exactly why.

Most of what I've built had very little room for error. In fund matching, payments and commission calculations, a wrong number is real money lost, and access control and end-to-end audit trails decide whether auditors and regulators sign off. I now bring that discipline to two kinds of work: reliable backend systems, and AI applications that actually make it to production.

Lately most of my time goes into engineering with AI agents, getting them to do real software work without lowering the bar. I run a small team of agents that plan, write code, test and review. I make the architecture calls. Every change has to pass the checks I set, and anything outside them waits for my approval before it merges. Over six days they made [666 runs]({{< relref "/projects/agent-factory" >}}) across 46 tasks, 451 of which passed, and I used them to ship [JD2CV]({{< relref "/projects/jd2cv" >}}), a resume-tailoring web app, in five days. Most of my effort goes into the infrastructure that keeps them in line: isolated runtimes, audit logs, hard spending limits, and an honest record of every failure.

Before this I was a backend tech lead at a FinTech company, leading teams that delivered core systems for wealth management, lending and fund matching:

- **Fund matching and architecture evolution.** I built the fund-matching engine from scratch. It has matched more than RMB 90 billion and cut matching from a day to seconds with zero misallocated funds. While releases kept shipping, I led the move of the core database from Oracle to sharded MySQL, switching over 35 dependent systems with no data lost, and took the architecture from a monolith to Dubbo to Spring Cloud.
- **Where engineering meets compliance.** The central access-control service I built let 6 back-office systems pass SOX 404 and China's MLPS Level 3 audits. When we rebuilt the commission engine for more than 1,000 financial advisors, old and new ran side by side for 3 full cycles, and we switched only after every difference was explained. Before a major live-streamed company launch, I led end-to-end tuning that more than doubled throughput and cut peak CPU from 70% to under 5%.
- **AI in a financial setting.** I led the company's first production AI application, an assistant for financial advisors. In finance, a confident wrong answer about a product or a client's data is worse than no answer, so accuracy drove the design. Answers are grounded in internal knowledge through RAG. Each of the 20+ business scenarios behind its single entry point has its own prompts, written and tuned for that scenario. Each user's and each scenario's context is kept separate, and every conversation is stored so it can be audited. Answers stream in real time. I wrote most of the code.

Earlier, I built business support systems for a national telecom carrier. I studied computer science at Harbin Engineering University.

On this blog I write about three things: getting AI agents to ship production software, evolving reliable backend architecture, and the engineering practices that keep both trustworthy in real business. What I'm building is on the [Projects]({{< relref "/projects" >}}) page, and older Java and distributed-systems posts are in the [archive](/categories/archive/).

## Technologies

- **AI & agent engineering:** multi-agent workflows (Claude Code), RAG (LangChain4j, Dify, Weaviate), prompt design, sandbox isolation, audit and spend guardrails, streaming APIs
- **Backend & distributed systems:** Java, Spring Boot, Spring Cloud, Dubbo, MyBatis, MySQL (sharding with ShardingSphere), Oracle, Redis, Kafka, RocketMQ, JVM and high-concurrency tuning
- **Security, compliance & infrastructure:** RBAC, end-to-end audit trails, SOX 404 and MLPS Level 3 compliance, Docker, Kubernetes, Jenkins CI/CD, SkyWalking, Arthas
