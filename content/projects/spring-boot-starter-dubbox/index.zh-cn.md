---
title: "spring-boot-starter-dubbox"
summary: "让新的 Spring Boot 应用发布和调用 Dubbox 服务的 starter：用 YAML 配置，支持多注册中心和多协议。2019 年开源。"
weight: 10
tags: ["Java", "Spring Boot", "Dubbo"]
showDate: false
showReadingTime: false
showWordCount: false
showAuthor: false
---

## 要解决的问题

一个新的 Spring Boot 服务要给现有的 Dubbox 系统提供服务。用官方 Dubbo starter 发布后，现有的 Dubbox 客户端一调用就报序列化错误，原因是 Dubbox 改过 Dubbo 底层的序列化。直接导入原来的 Dubbox XML 配置也不行：启动时属性占位符没有被解析。

## 它做了什么

- 从 YAML 里的 `spring.dubbo.*` 自动配置 Dubbox，包括 application、registry、consumer、provider 和 protocol。
- 用 Dubbo 的 `@Service` 发布服务、`@Reference` 注入服务，和原生 Dubbo 的注解一样。
- 支持多注册中心和多协议，`@Reference` 按 id 选注册中心。
- 没有配置注册中心时，默认用本机 `127.0.0.1:2181` 的 ZooKeeper。

## 怎么用

先用 `mvn deploy` 把 jar 发布到你的 Maven 仓库，再加依赖：

```xml
<dependency>
    <groupId>info.zoio.spring</groupId>
    <artifactId>spring-boot-starter-dubbox</artifactId>
    <version>1.0.0</version>
</dependency>
```

完整步骤和多注册中心的配置见文章：[彻底解决 Dubbo 与 Dubbox 默认序列化不兼容的问题和多注册中心配置]({{< relref "/posts/2019-04-28-dubbo-dubbox-serialization" >}})。

## 链接

- 源码：[github.com/humyna/spring-boot-starter-dubbox](https://github.com/humyna/spring-boot-starter-dubbox)

## 现状

2019 年针对当时的 Dubbox 版本做的。Dubbo 后来进了 Apache 软件基金会，Dubbox 已经不再维护，所以这一页是做过的工作的记录，不建议新项目使用。
