---
title: "spring-boot-starter-dubbox"
summary: "A Spring Boot starter for exposing and calling Dubbox services from new Spring Boot apps, configured in YAML, with multiple registries and protocols. Open source since 2019."
weight: 10
tags: ["Java", "Spring Boot", "Dubbo"]
showDate: false
showReadingTime: false
showWordCount: false
showAuthor: false
---

## The problem

A new Spring Boot service had to expose services to an existing Dubbox-based stack. With the official Dubbo starter, calls from the existing Dubbox clients failed with serialization errors, because Dubbox had changed Dubbo's underlying serialization. Importing the old Dubbox XML configuration did not work either: property placeholders were not resolved at startup.

## What it does

- Auto-configures Dubbox for Spring Boot from `spring.dubbo.*` properties in YAML: application, registry, consumer, provider and protocol.
- Exposes services with Dubbo's `@Service` and injects them with `@Reference`, the same annotations as native Dubbo.
- Supports multiple registries and protocols; a `@Reference` picks its registry by id.
- Falls back to a local ZooKeeper registry at `127.0.0.1:2181` when none is configured.

## How to use it

Publish the jar to your Maven repository with `mvn deploy`, then add the dependency:

```xml
<dependency>
    <groupId>info.zoio.spring</groupId>
    <artifactId>spring-boot-starter-dubbox</artifactId>
    <version>1.0.0</version>
</dependency>
```

The full walkthrough, including the multi-registry configuration, is in the write-up: [Fixing Dubbo vs. Dubbox serialization in Spring Boot, plus multi-registry config]({{< relref "/posts/2019-04-28-dubbo-dubbox-serialization" >}}).

## Links

- Source: [github.com/humyna/spring-boot-starter-dubbox](https://github.com/humyna/spring-boot-starter-dubbox)

## Status

Built in 2019 for the Dubbox versions of that time. Dubbo has since moved to the Apache Software Foundation and Dubbox is no longer maintained, so this page is a record of the work rather than a recommendation for new projects.
