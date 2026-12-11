---
title: "JobCrew"
draft: true
summary: "A local multi-agent job-search pipeline: analyse a job description, tailor the resume, verify every claim, and stop for human approval before anything is sent."
weight: 30
tags: ["AI Agents", "Engineering Practice"]
showDate: false
showReadingTime: false
showWordCount: false
showAuthor: false
---

## The pipeline

Job description → scout → analyst → tailor → verifier → review desk → **human approval** → form-filling script. It also produces an interview-prep pack.

## Engineering choices

- **A deterministic coordinator, not an LLM, decides what runs next.**
- **A budget fuse, an audit log, and resume after interruption.**
- **Built as an MVP in three days.**

## What it taught me

Each of these became a story I tell in interviews:

- A guard can fail silently, and you only find out later.
- An exit code is a poor signal that an agent actually succeeded.
- A strict verifier can trap a writer agent in a rewrite loop.
- After `kill -9`, a stale lock can block every later run.
- A second model reviewing the code found 3 real issues and 1 false alarm.
- A model refusing a task is not the same as your guard blocking it.

## Status

MVP, kept as a reference design. Its ideas carried into JD2CV.
