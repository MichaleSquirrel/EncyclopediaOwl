# Java 后端工程知识分类字典（SWEBOK × CNCF × CSAPP 融合版）

> **设计理念**：学术分类（如 OpenAlex）适合宏观文献统计，但对于 **Java 后端开发、架构设计与云原生运维**，按软件工程生命周期（**SWEBOK**）、计算机系统分层（**CSAPP**）与云原生基础设施全景图（**CNCF Landscape**）构建的**工程坐标系**更贴近一线研发心智。
> **核心原则**：**“扁平目录（管状态） + 五大工程域（定坐标） + 知识深度标签（管复用）”**。

---

## 一、 全局五大工程域坐标系（Engineering Domains）

在 Obsidian 笔记的 YAML 元数据中，使用 `domain` 字段替代学术分类，每篇笔记明确归属于以下 **5 大工程域** 之一（交叉技术可在 `related_domains` 中补充 1 个关联域）：

| 域编号与标准路径 | 理论/工业底座 | 核心定位与解决的问题 |
| :--- | :--- | :--- |
| **`01_Software_Design`** | **IEEE SWEBOK**（软件工程知识体系） | 关注代码结构、可维护性、领域建模与系统级高可用架构设计 |
| **`02_Language_Runtime`** | **CSAPP**（深入理解计算机系统） | 关注 Java 语言特性、JVM 底层执行引擎、内存管理与并发原语 |
| **`03_Distributed_Data`** | **DDIA**（数据密集型应用系统设计） | 关注数据持久化、缓存加速、异步解耦与分布式一致性协议 |
| **`04_Cloud_Native_Infra`** | **CNCF Landscape**（云原生全景图） | 关注容器运行时、K8s 编排调度、微服务流量治理与全链路可观测性 |
| **`05_AI_Engineering`** | **现代 AI 工程栈** | 关注大模型 API 集成（Spring AI / LangChain4j）、RAG 检索增强与 Agent 工作流 |

---

## 二、 详细二级与三级分类词表（可直接复制用于 YAML / MOC）

### 1. `01_Software_Design`（软件设计与架构 —— 源自 SWEBOK）
*适用于：设计模式、DDD、重构实战、企业级应用框架源码*
* **`01_Software_Design / Design_Patterns`（设计模式）**
  * 创建型（单例、工厂、建造者）、结构型（代理、适配器、装饰器、门面）、行为型（策略、责任链、模板方法、观察者、状态机）
* **`01_Software_Design / Domain_Driven_Design`（领域驱动设计 DDD）**
  * 限界上下文、聚合根、实体与值对象、领域事件、六边形架构 / 整洁架构（Clean Architecture）
* **`01_Software_Design / Code_Refactoring_Quality`（代码重构与质量）**
  * SOLID 原则、消除冗余 `if-else`、代码异味（Code Smells）、单元测试与 TDD
* **`01_Software_Design / Framework_Internals`（主流框架内核源码）**
  * Spring IoC 容器生命周期、AOP 动态代理原理、Spring Boot 自动装配、MyBatis 插件拦截器
* **`01_Software_Design / System_Architecture`（高并发系统设计）**
  * 限流降级熔断（Sentinel / Resilience4j）、幂等性设计、秒杀架构、分库分表路由策略

---

### 2. `02_Language_Runtime`（语言运行时与系统底层 —— 源自 CSAPP）
*适用于：JVM 原理、GC 调优、并发编程、Linux 与网络底层*
* **`02_Language_Runtime / JVM_Execution_Engine`（JVM 执行引擎与字节码）**
  * Class 文件结构、类加载双亲委派与打破机制、解释执行与 JIT 即时编译（C1/C2）、逃逸分析、GraalVM Native Image
* **`02_Language_Runtime / Memory_Management_GC`（内存模型与垃圾回收）**
  * JVM 运行时数据区、Java 内存模型（JMM / happens-before）、G1 / ZGC / Shenandoah 回收器原理、堆外内存（DirectByteBuffer）
* **`02_Language_Runtime / Concurrency_Multithreading`（并发与多线程编程）**
  * `synchronized` 锁升级、AQS 抽象队列同步器、`ReentrantLock`、`ConcurrentHashMap`、线程池参数与拒绝策略、JDK 21 虚拟线程（Virtual Threads）
* **`02_Language_Runtime / Java_Modern_Features`（现代 Java 演进）**
  * Record、Sealed Classes、Pattern Matching、Stream API、响应式编程（Project Reactor / WebFlux）
* **`02_Language_Runtime / OS_Network_Fundamentals`（操作系统与网络底层）**
  * Linux 进程/线程调度、虚拟内存与 PageCache、零拷贝（`sendfile`/`mmap`）、I/O 多路复用（`epoll`）、TCP 拥塞控制与 HTTP/2, HTTP/3

---

### 3. `03_Distributed_Data`（分布式数据与中间件 —— 源自 DDIA）
*适用于：MySQL、Redis、Elasticsearch、消息队列、分布式事务*
* **`03_Distributed_Data / Relational_Databases`（关系型数据库）**
  * MySQL InnoDB 存储引擎、B+ 树索引与执行计划（EXPLAIN）、事务隔离级别与 MVCC、间隙锁与死锁排查、PostgreSQL
* **`03_Distributed_Data / Caching_NoSQL`（缓存与 NoSQL）**
  * Redis 数据结构底层、持久化（RDB/AOF）、缓存穿透/击穿/雪崩、Redis Cluster 槽位分片、分布式锁（Redisson）
* **`03_Distributed_Data / Search_Vector_Engines`（搜索与向量数据库）**
  * Elasticsearch 倒排索引与分词、Milvus / Qdrant / pgvector 向量检索（HNSW 索引）
* **`03_Distributed_Data / Messaging_Streaming`（消息队列与流计算）**
  * Kafka 分区副本与零拷贝吞吐、RocketMQ 事务消息与顺序消息、消息积压与重复消费治理
* **`03_Distributed_Data / Distributed_Consensus_Tx`（分布式共识与事务）**
  * CAP / BASE 理论、Raft / Paxos 共识算法、Seata（AT/TCC 模式）、本地消息表与最终一致性

---

### 4. `04_Cloud_Native_Infra`（云原生与基础设施 —— 源自 CNCF）
*适用于：K8s、Docker、微服务治理、CI/CD、可观测性*
* **`04_Cloud_Native_Infra / Container_Runtime`（容器运行时与镜像）**
  * Docker Namespace / Cgroups 隔离原理、Containerd、多阶段构建与镜像瘦身（Distroless）
* **`04_Cloud_Native_Infra / Orchestration_Scheduling`（K8s 编排与调度）**
  * Pod 生命周期与探针（Liveness/Readiness）、Deployment / StatefulSet、HPA 自动扩缩容、调度器亲和性与污点容忍、Operator 模式
* **`04_Cloud_Native_Infra / Service_Mesh_Networking`（服务网格与云原生网络）**
  * K8s Service / Ingress / Gateway API、CNI 网络插件（Calico / Cilium eBPF）、Istio 与 Envoy Sidecar 流量治理
* **`04_Cloud_Native_Infra / Observability_Analysis`（全链路可观测性）**
  * Metrics（Prometheus + Grafana）、Logging（ELK / Loki）、Tracing（OpenTelemetry + SkyWalking / Jaeger）、Arthas 线上诊断
* **`04_Cloud_Native_Infra / DevOps_GitOps`（持续交付与基础设施即代码）**
  * Helm Chart 包管理、ArgoCD GitOps 流水线、Jenkins / GitHub Actions、Terraform

---

### 5. `05_AI_Engineering`（AI 工程化与智能体 —— 源自前沿实战）
*适用于：Java 接入大模型、RAG、Agent 开发*
* **`05_AI_Engineering / LLM_Integration_Frameworks`（Java 大模型接入框架）**
  * Spring AI、LangChain4j、Function Calling（工具调用）、结构化输出（Structured Outputs）
* **`05_AI_Engineering / RAG_Knowledge_Retrieval`（检索增强生成 RAG）**
  * 文档切片（Chunking）、Embedding 向量化、混合检索（关键词 + 向量）、重排序（Rerank）
* **`05_AI_Engineering / Agentic_Workflows`（智能体与协议标准）**
  * Model Context Protocol（MCP）、多智能体编排、Agent 记忆管理、大模型推理网关与 Token 限流

---

## 三、 正交维度：知识类型与成熟度标签（`tags`）

为了避免同一目录下笔记混杂（比如把“入门概念”和“线上故障排查手册”混在一起），每篇笔记在 `tags` 中必须搭配以下**知识形态标签**：

| 标签类别 | 标准标签（直接复制） | 使用场景说明 |
| :--- | :--- | :--- |
| **知识形态（必选 1 个）** | `#概念原理` | 解释“是什么、为什么这样设计”（如：G1 GC 的 Region 划分原理） |
| | `#模式套路` | 可复用的设计范式与选型对比（如：策略模式 + 工厂模式消除业务分支） |
| | `#源码拆解` | 逐行追踪框架或 JDK 底层源码调用链（如：Spring 解决循环依赖的三级缓存） |
| | `#排障调优` | 线上事故复盘、OOM/CPU 飙高排查命令、压测调优参数（Runbook） |
| | `#实战手记` | 具体的组件搭建步骤、配置模板与踩坑记录（如：K8s 部署 Spring Boot 优雅停机） |
| **工程状态（必选 1 个）** | `#待消化` | 刚剪藏或初步记录，尚未整理成自己的语言 |
| | `#已内化` | 已用费曼学习法梳理解析，逻辑闭环 |
| | `#生产验证` | 已在真实业务环境或压测中验证通过的方案 |
| **具体技术栈（自由补充）** | `#java` `#jvm` `#k8s` `#设计模式` `#spring-boot` `#mysql` `#redis` `#rag` | 用于跨工程域横向检索特定技术 |

---

## 四、 开箱即用的 Obsidian 笔记 YAML 模板

每次在 Obsidian 中新建工程笔记时，直接套用以下头部规范：

```yaml
---
title: 使用策略模式与 Spring 注解消除复杂订单分支逻辑
created: 2026-12-19
domain: "01_Software_Design / Design_Patterns"
related_domains:
  - "01_Software_Design / Framework_Internals"
tags: [模式套路, 生产验证, java, 设计模式, spring-boot]
status: active
---

## 1. 业务痛点 / 核心问题
（用一句话说明为什么需要这个技术或模式）

## 2. 架构图 / 核心原理
（使用 Mermaid 绘制类图、时序图或状态流转图）

## 3. 核心实现代码 / 关键配置
```java
// 贴出最核心的骨架代码，完整 Demo 链接至本地 Git 仓库
```

## 4. 边界条件与生产踩坑
* 注意事项 1（如：Spring Bean 的作用域与线程安全问题）
* 注意事项 2（如：策略路由兜底处理）

## 5. 关联知识卡片（MOC）
* 上游概念：[[01_Software_Design_MOC]]
* 关联技术：[[Spring_IoC_Bean_Lifecycle]]
```
