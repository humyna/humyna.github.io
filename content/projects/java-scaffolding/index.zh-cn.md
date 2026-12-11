---
title: "java-scaffolding"
summary: "两个 MyBatis Generator 脚手架，分别对应 MySQL 和 Oracle，一键生成 DAO 层（model、mapper 和 XML），让新的 Spring Boot 服务更快起步。"
weight: 20
tags: ["Java", "MyBatis", "MySQL", "Oracle"]
showDate: false
showReadingTime: false
showWordCount: false
showAuthor: false
---

## 要解决的问题

几条业务线同时在建新的 Spring Boot 服务，各团队都用 MyBatis Generator 生成 DAO 层，也都踩到同样的集成问题。

## 里面有什么

- `mybatis-generator-mysql` 和 `mybatis-generator-oracle`，每种数据库一个脚手架。
- `generator.properties` 里配数据库连接，以及 model、mapper、XML 的输出路径；`generator-config.xml` 里列出要生成的表。
- 可以用 `mybatis-generator-maven-plugin` 运行，也可以用 MyBatis Generator 的 IDE 插件。

## 已经处理好的问题

- Oracle 用序列生成主键：在主键字段上加 `@KeySql(sql = "select seq_xxx.nextval from dual", order = ORDER.BEFORE)`。
- Oracle 里精度超过 18 的 `NUMBER` 字段会生成 `BigDecimal`；README 说明了怎么改成 `Long`、XML 类型改成 `BIGINT`，并建议设计表时 `NUMBER` 字段不要限定长度。

## 链接

- 源码：[github.com/humyna/java-scaffolding](https://github.com/humyna/java-scaffolding)
- 文章：[开源 MyBatis Generator 脚手架项目]({{< relref "/posts/2019-05-22-mybatis-generator-scaffolding" >}})

## 现状

2019 年针对当时的 MyBatis Generator 版本做的。
