---
title: "java-scaffolding"
summary: "Two MyBatis Generator scaffolds, for MySQL and Oracle, that generate the DAO layer (models, mappers and XML) so new Spring Boot services start faster."
weight: 20
tags: ["Java", "MyBatis", "MySQL", "Oracle"]
showDate: false
showReadingTime: false
showWordCount: false
showAuthor: false
---

## The problem

Several business lines were starting new Spring Boot services at the same time. Each team used MyBatis Generator to produce the DAO layer and ran into the same integration problems.

## What's in it

- `mybatis-generator-mysql` and `mybatis-generator-oracle`, one scaffold per database.
- `generator.properties` holds the database connection and the output paths for models, mappers and XML; `generator-config.xml` lists the tables to generate.
- Run it with `mybatis-generator-maven-plugin` or with the MyBatis Generator IDE plugin.

## Problems it already handles

- Oracle primary keys that come from a sequence: annotate the key with `@KeySql(sql = "select seq_xxx.nextval from dual", order = ORDER.BEFORE)`.
- Oracle `NUMBER` columns with a precision above 18 are generated as `BigDecimal`; the README explains changing them to `Long` with the XML type `BIGINT`, and recommends not fixing a length on `NUMBER` columns at design time.

## Links

- Source: [github.com/humyna/java-scaffolding](https://github.com/humyna/java-scaffolding)
- Write-up: [Open-sourcing my MyBatis Generator scaffolding]({{< relref "/posts/2019-05-22-mybatis-generator-scaffolding" >}})

## Status

Built in 2019 for the MyBatis Generator version of that time.
