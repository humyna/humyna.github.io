---
title: "彻底解决 Dubbo 与 Dubbox 默认序列化不兼容的问题和多注册中心配置"
date: 2019-04-28
summary: "Spring Boot 项目用官方 Dubbo starter 暴露的服务，被 Dubbox 客户端调用时反序列化失败。记录原因、排查过程和一个开源的解决方案。"
categories: ["Archive"]
tags: ["Dubbo", "Spring Boot", "Java"]
---

> **2026 年注**：本文写于 2019 年。Dubbo 后来已移交 Apache 基金会并持续演进，Dubbox 也早已不再更新，文中做法只适用于当时的版本组合。

本文主要解决 Spring Boot 项目引入 Dubbo 官方提供的 starter 暴露服务、被 Dubbox 客户端调用时出现序列化不兼容的问题。项目已开源：[spring-boot-starter-dubbox](https://github.com/humyna/spring-boot-starter-dubbox)。

## 背景

近期因为业务发展，需要基于 Spring Boot 搭建一个新项目。为了兼容公司的旧技术栈，项目需要对外暴露 Dubbo 服务，所以引入了 Dubbo 的原生 starter。测试中发现，暴露的服务被现有客户端调用时出现序列化问题。经查，是 Dubbox 修改了 Dubbo 底层通讯的序列化实现，导致无法反序列化。

先尝试用 `@ImportResource` 引入 Dubbox 配置，但因为项目启动时无法替换占位符而放弃。原因是 XML 配置文件中使用了 `AnnotationBean`，它的类型是 `BeanFactoryPostProcessor`，会提前初始化 Dubbo 的一些其他配置；又因为 XML 的优先级比注解高，`AnnotationBean` 初始化时 `PropertyPlaceholderConfigurer` 还没生效，最终导致 `AnnotationBean` 初始化 Dubbox 配置失败，占位符没有被替换。

我们知道，原生 Dubbo 用 XML 配置 `<dubbo:annotation />` 开启注解配置，提供 `com.alibaba.dubbo.config.annotation.Service` 注解注册服务、`com.alibaba.dubbo.config.annotation.Reference` 注解注入服务。既然 Dubbo 支持用 JavaConfig 的方式注册、暴露和调用服务，就可以从这里入手解决序列化兼容问题。实现思路参考了[这篇文章](https://my.oschina.net/roccn/blog/847635)，具体实现见项目源码。

## spring-boot-starter-dubbox 使用方法

### 一、发布 jar 到 Maven 私服

1. 下载工程代码。
2. 在 `pom.xml` 中添加你的私服配置。
3. 执行 `mvn deploy`，发布到仓库。

### 二、Spring Boot 工程暴露和调用 Dubbo 服务

1. 在工程的 `pom.xml` 中引入：

```xml
<dependency>
    <groupId>info.zoio.spring</groupId>
    <artifactId>spring-boot-starter-dubbox</artifactId>
    <version>1.0.0</version>
</dependency>
```

2. 配置（yml）：

```yaml
spring:
  dubbo:
    application:
      name: app-demo
    registry:
      address: zookeeper://127.0.0.1:2181 # 改成你的 zk 配置
    consumer:
      check: false
    provider:
      timeout: 90000
      token: false
      retries: 0
      actives: 30
      accepts: 1000
    protocol:
      id: dubbo
      name: dubbo
      payload: 83886080
      port: 0
      dispatcher: all
      threadpool: fixed
      threads: 1000
```

如果没有配置 `spring.dubbo.registry`，默认注册到 `127.0.0.1:2181`。

3. 服务调用：

```java
@org.springframework.stereotype.Component
@org.springframework.context.annotation.Profile({"dev", "test", "online"})
public class DubboReference {
    // registry 对应多注册中心配置的 id
    @com.alibaba.dubbo.config.annotation.Reference(group = "demo", version = "1.0.0", timeout = 60000, retries = 0, registry = {"0"})
    public DemoFacade demoFacade;
}
```

其中 dev、test、online 分别对应 `application-dev.yml`、`application-test.yml`、`application-online.yml`。

业务代码中调用：

```java
@javax.annotation.Resource
private DubboReference dubboReference;

dubboReference.demoFacade.methodXXX();
```

4. 暴露服务：

```java
@org.springframework.stereotype.Component
@Service(version = "1.0.0", timeout = 10000, interfaceClass = ExportDemoFacade.class, group = "demo")
public class ExportDemoFacadeImpl implements ExportDemoFacade {
    // TODO
}
```

### 三、多注册中心和多协议配置

以下配置均经过测试。

1. 单注册中心：

```yaml
spring:
  dubbo:
    registry:
      address: zookeeper://127.0.0.1:2181 # 改成你的 zk 配置
```

2. 多注册中心：

```yaml
spring:
  dubbo:
    registry[0]:
      id: provider # id 必填
      address: zookeeper://127.0.0.1:2181 # 改成你的服务注册 zk 地址
    registry[1]:
      id: consumer1
      address: zookeeper://127.0.0.1:2181 # 改成服务提供者 1 的 zk 地址
    registry[2]:
      id: consumer2
      address: zookeeper://127.0.0.1:2181 # 改成服务提供者 2 的 zk 地址
    registry[3]:
      id: consumer3
      address: zookeeper://127.0.0.1:2181 # 改成服务提供者 3 的 zk 地址
```

在启动参数中添加，多个用逗号隔开：

```bash
-Dspring.dubbo.provider.registry.ids=provider
-Dspring.dubbo.consumer.registry.ids=consumer1,consumer2,consumer3
```

3. provider 多协议，配置方式同多注册中心：

```yaml
spring:
  dubbo:
    protocol[0]:
      id: dubbo # id 必填
```

在启动参数中添加，多个用逗号隔开：

```bash
-Dspring.dubbo.provider.protocol.ids=dubbo
```
