---
title: "Open-sourcing my MyBatis Generator scaffolding"
date: 2019-05-22
summary: "Two small open-source scaffolds that package what I learned wiring MyBatis Generator into MySQL and Oracle projects, so new services start faster."
categories: ["Archive"]
tags: ["MyBatis", "MySQL", "Oracle", "Open Source"]
---

> **Archive note (2026):** I wrote this in Chinese in 2019; this is a translation. The scaffolds target the MyBatis Generator version of that time.

## Background

We were setting up new Spring Boot projects for several business lines. To speed the team up, we used MyBatis Generator to produce the DAO layer (models, mappers and XML), and worked through a few integration problems along the way.

## The scaffolds

So that future projects would not hit the same problems, I packaged two scaffolding projects: `mybatis-generator-mysql` and `mybatis-generator-oracle`, for MySQL and Oracle code generation respectively.

The source is on GitHub: [java-scaffolding](https://github.com/humyna/java-scaffolding). See its [README](https://github.com/humyna/java-scaffolding/blob/master/README.md) for usage.
