# OpenAlex 计算机科学（Field 17）四级分类体系与后端速查表

> **体系说明**：[OpenAlex Topics](https://help.openalex.org/data/topics/) 是 OpenAlex 与荷兰莱顿大学 CWTS 团队联合构建的现代学术四级分类体系（`4 Domains → 26 Fields → 252 Subfields → 4,516 Topics`）。
> **使用规则**：每篇技术笔记严格遵循 **“1 个主主题（`primary_topic`） + 最多 2 个辅助主题（`topics`）”**，避免标签泛滥。

---

## 一、 计算机科学一级学科与二级子领域（Field 17 Subfields）

在 OpenAlex 体系中，计算机科学归属于 **`Domain 3: Physical Sciences`（自然科学与工程）** 下的 **`Field 17: Computer Science`**，下辖以下核心二级子领域（Subfields）：

| Subfield ID | 英文标准名称 | 中文对照 | Java 后端与前沿学习关联度 |
| :--- | :--- | :--- | :--- |
| **1701** | `General Computer Science` | 综合计算机科学 | ⭐⭐ |
| **1702** | `Artificial Intelligence` | 人工智能 | ⭐⭐⭐⭐⭐（LLM、Agent、RAG 核心归属） |
| **1703** | `Computational Theory and Mathematics` | 计算理论与数学 | ⭐⭐⭐（算法复杂度、密码学数学基础） |
| **1704** | `Computer Graphics and Computer-Aided Design` | 计算机图形学与 CAD | ⭐ |
| **1705** | `Computer Networks and Communications` | 计算机网络与通信 | ⭐⭐⭐⭐⭐（Netty、RPC、分布式与并行系统、HTTP/3） |
| **1706** | `Computer Science Applications` | 计算机科学应用 | ⭐⭐⭐（跨行业工程落地） |
| **1707** | `Computer Vision and Pattern Recognition` | 计算机视觉与模式识别 | ⭐⭐⭐（多模态模型接入） |
| **1708** | `Hardware and Architecture` | 硬件与体系结构 | ⭐⭐⭐⭐（CPU 缓存行、内存屏障、JMM 底层、GPU 推理） |
| **1709** | `Human-Computer Interaction` | 人机交互 | ⭐⭐ |
| **1710** | `Information Systems` | 信息系统 | ⭐⭐⭐⭐⭐（数据库、搜索引擎、云计算、分布式存储、推荐系统） |
| **1711** | `Signal Processing` | 信号处理 | ⭐ |
| **1712** | `Software` | 软件工程与系统软件 | ⭐⭐⭐⭐⭐（JVM 运行时、编译器、并发编程、微服务架构、测试） |

---

## 二、 Java 后端与 AI 工程化高频 Topics 映射对照表

以下整理了后端日常开发与前沿追踪中最常用的标准 `Field / Subfield / Topic` 路径（包含官方 Topic ID），可直接复制到 Obsidian YAML 头部：

### 1. 信息系统与数据存储（Subfield 1710: Information Systems）
* **分布式数据库与存储引擎**：`Computer Science / Information Systems / Database Systems and Query Optimization`
* **云计算与资源调度（K8s/容器）**：`Computer Science / Information Systems / Cloud Computing and Resource Management`
* **信息检索与向量搜索（ES / RAG）**：`Computer Science / Information Systems / Information Retrieval and Search`
* **大数据流处理与消息队列**：`Computer Science / Information Systems / Big Data and Data Mining`

### 2. 网络通信与分布式计算（Subfield 1705: Computer Networks and Communications）
* **分布式与并行计算系统**：`Computer Science / Computer Networks and Communications / Distributed and Parallel Computing Systems`（官方 ID: `T10715`）
* **网络协议与高性能网关**：`Computer Science / Computer Networks and Communications / Software-Defined Networking and Network Virtualization`
* **网络安全与身份认证**：`Computer Science / Computer Networks and Communications / Network Security and Intrusion Detection`

### 3. 软件工程与运行时系统（Subfield 1712: Software）
* **编译器、虚拟机与程序分析（JVM）**：`Computer Science / Software / Compiler Design and Optimization`
* **软件架构与微服务演化**：`Computer Science / Software / Software Architecture and Design`
* **自动化测试与可观测性**：`Computer Science / Software / Software Testing and Quality Assurance`

### 4. 人工智能与大模型工程（Subfield 1702: Artificial Intelligence）
* **大语言模型与自然语言处理**：`Computer Science / Artificial Intelligence / Natural Language Processing and Text Mining`
* **多智能体系统与工具调用（Agent / MCP）**：`Computer Science / Artificial Intelligence / Multi-Agent Systems and Coordination`
* **知识图谱与语义推理**：`Computer Science / Artificial Intelligence / Semantic Web and Ontology Development`

---

## 三、 配套自动化查询脚本使用指南

随附的 `openalex_topic_lookup.py`（纯 Python 标准库编写，无需 `pip install` 任何第三方依赖）可直接联网查询任意前沿技术的最新 OpenAlex 四级分类：

```bash
# 1. 查询大模型检索增强相关标准分类
python openalex_topic_lookup.py "retrieval augmented generation"

# 2. 查询分布式共识算法标准分类
python openalex_topic_lookup.py "distributed consensus raft"

# 3. 查询 Java 垃圾回收/虚拟机相关分类
python openalex_topic_lookup.py "garbage collection virtual machine"
```

脚本运行后会自动输出：
1. 匹配度最高的前 5 个 OpenAlex Topic 及其官方 ID、文献量、四级层级路径和核心词表；
2. 自动生成符合 **“1 主 2 辅”** 规范的 YAML 元数据代码块，直接复制粘贴到你的 Obsidian 笔记顶部即可。
