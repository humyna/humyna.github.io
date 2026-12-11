---
title: "Agent Factory"
draft: true
summary: "A multi-agent pipeline that plans, writes, tests and reviews code under human approval. 666 runs of real data, including what didn't work."
weight: 20
tags: ["AI Agents", "Claude Code", "Engineering Practice"]
showDate: false
showReadingTime: false
showWordCount: false
showAuthor: false
---

## What it is

Five agent roles (coordinator, builder, QA, reviewer and compliance) pick up tasks from a queue, open pull requests and check each other's work. A change merges on its own only if it passes every automatic gate; everything else waits for my approval.

## Six days of data (26 Nov – 1 Dec 2026)

| Outcome | Runs |
|---|---|
| Passed | 451 (68%) |
| Failed | 135 (20%) |
| Escalated to a human | 31 |
| Needed human input | 30 |
| Merged automatically | 19 |
| **Total** | **666 runs across 46 tasks** |

At API list prices the six days would have cost about US$272, or roughly US$5.90 per task. I ran it on a subscription.

## What hasn't worked yet

My target was for at least half of eligible changes to merge without me. My 7-day measure for that stood at 0 of 3. I'm writing up why, because the misses taught me more than the passes.

## Why a compliance role

Working in FinTech taught me that "who changed what, and was it allowed?" is a first-class requirement, not an afterthought. So one agent's only job is to ask that question.
