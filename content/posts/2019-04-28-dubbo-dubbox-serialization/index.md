---
title: "Fixing Dubbo vs. Dubbox serialization in Spring Boot, plus multi-registry config"
date: 2019-04-28
summary: "A Spring Boot service exposed with the official Dubbo starter failed when Dubbox clients called it. Why it happened, how I tracked it down, and the open-source starter that fixed it."
categories: ["Archive"]
tags: ["Dubbo", "Spring Boot", "Java"]
---

> **Archive note (2026):** I wrote this in Chinese in 2019; this is a translation. Dubbo has since moved to the Apache Software Foundation and kept evolving, while Dubbox is no longer maintained, so the approach applies to the library versions of that time.

This post fixes a serialization incompatibility: a Spring Boot service exposed with the official Dubbo starter could not be called by Dubbox clients. The fix is open source: [spring-boot-starter-dubbox](https://github.com/humyna/spring-boot-starter-dubbox).

## Background

We needed a new Spring Boot project. To stay compatible with the existing stack it had to expose Dubbo services, so we added the official Dubbo starter. In testing, calls from existing clients failed with serialization errors. The cause: Dubbox had changed Dubbo's underlying serialization, so the payload could not be deserialized.

My first attempt was to import the Dubbox XML configuration with `@ImportResource`, but property placeholders were not resolved at startup. The XML used `AnnotationBean`, which is a `BeanFactoryPostProcessor` and initializes some Dubbo configuration early. Because XML configuration takes precedence over annotations, `AnnotationBean` ran before `PropertyPlaceholderConfigurer` had taken effect, so the Dubbox configuration failed to initialize with its placeholders unresolved.

Native Dubbo turns on annotation configuration with `<dubbo:annotation />`, registers services with `@com.alibaba.dubbo.config.annotation.Service` and injects them with `@com.alibaba.dubbo.config.annotation.Reference`. Since Dubbo also supports Java-based configuration for exposing and calling services, that became the way in. The approach follows [this post](https://my.oschina.net/roccn/blog/847635); the project source has the implementation.

## Using spring-boot-starter-dubbox

### 1. Publish the jar to your Maven repository

1. Download the project.
2. Add your private repository settings to `pom.xml`.
3. Run `mvn deploy`.

### 2. Expose and call Dubbo services from Spring Boot

1. Add the dependency:

```xml
<dependency>
    <groupId>info.zoio.spring</groupId>
    <artifactId>spring-boot-starter-dubbox</artifactId>
    <version>1.0.0</version>
</dependency>
```

2. Configure it in YAML:

```yaml
spring:
  dubbo:
    application:
      name: app-demo
    registry:
      address: zookeeper://127.0.0.1:2181 # your ZooKeeper address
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

If `spring.dubbo.registry` is not set, services register with `127.0.0.1:2181` by default.

3. Call a service:

```java
@org.springframework.stereotype.Component
@org.springframework.context.annotation.Profile({"dev", "test", "online"})
public class DubboReference {
    // registry refers to the id in the multi-registry configuration
    @com.alibaba.dubbo.config.annotation.Reference(group = "demo", version = "1.0.0", timeout = 60000, retries = 0, registry = {"0"})
    public DemoFacade demoFacade;
}
```

The profiles `dev`, `test` and `online` map to `application-dev.yml`, `application-test.yml` and `application-online.yml`.

In business code:

```java
@javax.annotation.Resource
private DubboReference dubboReference;

dubboReference.demoFacade.methodXXX();
```

4. Expose a service:

```java
@org.springframework.stereotype.Component
@Service(version = "1.0.0", timeout = 10000, interfaceClass = ExportDemoFacade.class, group = "demo")
public class ExportDemoFacadeImpl implements ExportDemoFacade {
    // TODO
}
```

### 3. Multiple registries and protocols

All of the configurations below were tested.

1. A single registry:

```yaml
spring:
  dubbo:
    registry:
      address: zookeeper://127.0.0.1:2181 # your ZooKeeper address
```

2. Multiple registries:

```yaml
spring:
  dubbo:
    registry[0]:
      id: provider # id is required
      address: zookeeper://127.0.0.1:2181 # registry for the services you expose
    registry[1]:
      id: consumer1
      address: zookeeper://127.0.0.1:2181 # registry of provider 1
    registry[2]:
      id: consumer2
      address: zookeeper://127.0.0.1:2181 # registry of provider 2
    registry[3]:
      id: consumer3
      address: zookeeper://127.0.0.1:2181 # registry of provider 3
```

Then pass the ids as JVM arguments, comma-separated:

```bash
-Dspring.dubbo.provider.registry.ids=provider
-Dspring.dubbo.consumer.registry.ids=consumer1,consumer2,consumer3
```

3. Multiple protocols for providers work the same way:

```yaml
spring:
  dubbo:
    protocol[0]:
      id: dubbo # id is required
```

```bash
-Dspring.dubbo.provider.protocol.ids=dubbo
```
