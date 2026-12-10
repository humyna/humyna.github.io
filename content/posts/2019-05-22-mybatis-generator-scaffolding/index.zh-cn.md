---
title: "开源 MyBatis Generator 脚手架项目"
date: 2019-05-22
summary: "为了让新项目少走弯路，把 MyBatis Generator 在 MySQL 和 Oracle 上的整合经验整理成两个开源脚手架。"
categories: ["Archive"]
tags: ["MyBatis", "MySQL", "Oracle", "Open Source"]
---

> **2026 年注**：本文写于 2019 年，脚手架基于当时的 MyBatis Generator 版本。

## 背景

最近因为业务发展，需要分别为几条业务线基于 Spring Boot 搭建新工程。为了提高团队开发效率，我们选择用 MyBatis Generator 自动生成 DAO 层的代码和配置文件（model、mapper、xml）。整合过程中遇到一些问题，最终都一一解决了。

## 开源项目

为了以后新建项目少走弯路，我整理了两个脚手架项目：`mybatis-generator-mysql` 和 `mybatis-generator-oracle`，分别对应 MySQL 和 Oracle 的代码自动生成。

项目已开源：[java-scaffolding](https://github.com/humyna/java-scaffolding)。使用方法见项目的 [README](https://github.com/humyna/java-scaffolding/blob/master/README.md)。
