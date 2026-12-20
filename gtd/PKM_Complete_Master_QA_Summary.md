# 个人知识管理系统（PKM）全套架构与分类体系完整问答汇总

> **文档说明**：本文档完整汇总了围绕**《中图法》评估与替代方案**、**现代学术分类体系（OpenAlex / ACM CCS）**、**Java 后端工程分类体系（SWEBOK × CNCF × CSAPP / roadmap.sh / GitHub Tags / 开发工具链）**、**个人生活八大维度（Wheel of Life）**、**现有 6 位编码目录诊断重构（Johnny.Decimal v2.1）**、**PARA × GTD 六层高度流转模型**，以及 **Obsidian + Ollama 本地私有 AI 知识库部署**的全部核心问答与落地方案。

---

## 目录
1. [《中图法》综合评价与替代分类法](#1-中图法综合评价与替代分类法)
2. [电子文献与科研笔记的三层轻量架构](#2-电子文献与科研笔记的三层轻量架构)
3. [Java 后端程序员的个人知识管理系统（PKM）整体架构](#3-java-后端程序员的个人知识管理系统pkm整体架构)
4. [现代学术分类体系（ACM CCS / OpenAlex Topics）及学科边界](#4-现代学术分类体系acm-ccs--openalex-topics及学科边界)
5. [JVM、Kubernetes、设计模式在学术体系与工程体系中的分类](#5-jvmkubernetes设计模式在学术体系与工程体系中的分类)
6. [程序员现成的工业界技能分类系统与标签规范](#6-程序员现成的工业界技能分类系统与标签规范)
7. [编程工具（IDE / Git / Maven / Arthas 等）的分类方法](#7-编程工具ide--git--maven--arthas-等的分类方法)
8. [现有 6 位数字编号目录诊断与 Johnny.Decimal（v2.1）重构方案](#8-现有-6-位数字编号目录诊断与-johnnydecimalv21重构方案)
9. [个人生活全景分类法：人生八大维度（Wheel of Life）与 OKR 坐标系](#9-个人生活全景分类法人生八大维度wheel-of-life与-okr-坐标系)
10. [PARA 动态流转与 GTD 六层高度模型的日常融合工作流](#10-para-动态流转与-gtd-六层高度模型的日常融合工作流)
11. [现代 PKM 先进经验与 Obsidian + Ollama 本地 AI 问答部署方案](#11-现代-pkm-先进经验与-obsidian--ollama-本地-ai-问答部署方案)

---

## 1. 《中图法》综合评价与替代分类法

### 核心问题
* 中图法评价？有没有更好的替代方法？

### 核心结论
* **《中图法》评价**：作为中文文献基础设施地位稳固、本土化程度高，但存在**更新节奏偏慢（难以跟上大模型、前沿科技）、树状结构对交叉学科表达吃力、数字化检索场景边际减弱**等局限。
* **替代方案选型**：
  * **实体馆藏与书目编目**：中小型馆用 **DDC（杜威十进分类法）**；大学与前沿学术馆藏用 **LCC（美国国会图书馆分类法）**；科技情报交叉文献用 **UDC（国际十进分类法）**。
  * **数字资源与个人知识库**：放弃单棵树分类，采用 **“极简大类目录 ＋ 多维受控标签 ＋ 全文/语义检索”**（如 PARA 方法 + 主题词表）。

---

## 2. 电子文献与科研笔记的三层轻量架构

### 核心问题
* 电子文献与科研笔记如何高效管理？

### 核心结论
推荐 **Zotero（管理文献与元数据） + Obsidian（撰写笔记与双链网络）**，采用三层架构：
1. **极简项目文件夹（不超过 2 层）**：`01_在研项目`、`02_长期关注领域`、`03_待读与泛读`、`04_已结题归档`。
2. **多维标签体系**：按**主题领域**（`#NLP`、`#知识图谱`）、**方法技术**（`#对比学习`、`#实验数据集`）、**阅读状态**（`#精读`、`#核心基线`）打标，彻底解决跨学科归类纠结。
3. **文献笔记 + 概念笔记双链沉淀**：每篇精读文献提炼问题、方法、结论与局限；跨论文的共性概念抽离为独立主题卡片，通过 `[[双向链接]]` 串联。

---

## 3. Java 后端程序员的个人知识管理系统（PKM）整体架构

### 核心问题
* 作为一名 Java 后端程序员，面对海量新技术、链接、文档、代码、脚本及高时效性要求，如何搭建高效的个人知识管理系统？

### 核心结论
采用 **“Obsidian（本地 Markdown） + Git/GitHub（可运行代码与脚本） + 浏览器剪藏（资源入口）”** 工程化组合：
* **目录只按生命周期与资料性质划分（2 层以内）**：收集箱（`Inbox`）、活跃项目（`Projects`）、常青技术栈（`Areas`）、高频代码片段与排障手册（`Snippets & Runbooks`）、历史归档（`Archive`）。
* **异构资源分流存放**：长文与原理放 Obsidian；可编译 Demo 放 Git 私有 Monorepo（笔记里只放核心片段 + 相对路径）；高频 Linux/SQL 命令放速查表或启动器；网页文章一键剪藏为 Markdown 防 404 失效。
* **时效性控制**：在 YAML 元数据中标注 `created` 与 `status: active | experimental | deprecated`，过时技术打上 `#已过时` 移入归档。

---

## 4. 现代学术分类体系（ACM CCS / OpenAlex Topics）及学科边界

### 核心问题
* 如何把现代学术分类体系应用到 PKM？什么是 OpenAlex Topics？Life Sciences 与 Health Sciences 有什么区别？

### 核心结论
1. **PKM 落地方式**：不要把学术树做成深层文件夹，而是将其转化为**YAML 元数据字段（`primary_topic` + `concepts`）**与**概念导航主页（MOC）**，利用 Dataview 插件跨目录自动聚合。
2. **OpenAlex Topics 四级结构（4 → 26 → 252 → 4,516）**：
   * `Domain（4 大域）` → `Field（26 一级学科）` → `Subfield（252 二级子领域）` → `Topic（4,516 三级具体主题）`。
   * 相比旧版 Concepts，新版 Topics 严格限制每篇文献绑定 **1 个主主题 + 最多 2 个辅助主题（1 主 2 辅）**，精度大幅提升。
3. **Life Sciences vs. Health Sciences**：
   * **Life Sciences（生命科学 / Domain 1）**：基础机理研究（涵盖微生物、动植物与人类，包括生物化学、遗传与分子生物学、神经科学、药理学等）。
   * **Health Sciences（健康科学 / Domain 4）**：临床应用与健康服务（聚焦人类与动物疾病诊疗、护理、公共卫生与医学影像等）。
   * **交叉判断**：看分子靶点与机理归入 Life Sciences；看临床试验疗效与医院诊疗归入 Health Sciences。

---

## 5. JVM、Kubernetes、设计模式在学术体系与工程体系中的分类

### 核心问题
* JVM、K8s、设计模式在 OpenAlex 中属于哪个 Topic？有没有更适合学习这些工程技能的分类系统？

### 核心结论
* **在 OpenAlex 中的映射（均位于 `Field: Computer Science` 下）**：
  * **JVM**：字节码与 JIT 编译归入 `Software / Compiler Design and Optimization`；GC 与内存模型归入 `Hardware and Architecture / Memory Systems and Cache Management`。
  * **Kubernetes**：集群编排与调度归入 `Information Systems / Cloud Computing and Resource Management`；容器运行时归入 `Virtualization and Cloud Computing`。
  * **设计模式**：归入 `Software / Software Architecture and Design`。
* **更贴近工程实战的三合一融合分类（SWEBOK × CNCF × CSAPP）**：
  * `01_Software_Design`（参照 **IEEE SWEBOK**：设计模式、DDD、重构、框架内核）
  * `02_Language_Runtime`（参照 **CSAPP 分层模型**：Java 核心、JVM 原理、并发编程、OS 与网络）
  * `03_Distributed_Data`（MySQL、Redis、ES/向量库、消息队列、分布式事务）
  * `04_Cloud_Native_Infra`（参照 **CNCF Landscape**：Docker、K8s、微服务治理、可观测性）
  * `05_AI_Engineering`（Spring AI / LangChain4j、RAG、Agent / MCP）

---

## 6. 程序员现成的工业界技能分类系统与标签规范

### 核心问题
* 针对程序员，有没有已有的技能分类系统？如何统一标签拼写规范？

### 核心结论
* **四大现成工业界技能体系**：
  1. **SFIA（信息时代技能框架）**：6 大板块、140+ 项技能及 Level 1–7 能力等级，适合标注能力深度。
  2. **Developer Roadmaps（roadmap.sh）**：开源后端/Java/K8s 技能树，最接地气，可直接作为 Obsidian 学习进度追踪与目录导航。
  3. **IEEE SWEBOK v4.0**：18 个软件工程标准知识域，结构严谨、不易过时。
  4. **Stack Overflow Tags / GitHub Topics**：事实标签标准，统一采用**全小写 + 短横线连接（kebab-case）**，如锁定 `#spring-boot`、`#design-patterns`、`#kubernetes`、`#jvm`、`#postgresql`，杜绝同义词混乱。

---

## 7. 编程工具（IDE / Git / Maven / Arthas 等）的分类方法

### 核心问题
* 编程工具的使用应该如何分类？

### 核心结论
拒绝按“软件名称”建几十个零散文件夹，统一归入 **`06_Dev_Tooling`（开发工程效能与工具链）**，按 **6 大开发生命周期场景** 分类：
1. `IDE_and_Editors`（IDEA、VS Code、Cursor 快捷键与调试）
2. `Build_and_Dependency`（Maven、Gradle 依赖冲突与镜像配置）
3. `Version_Control`（Git 变基、回滚与分支协作）
4. `API_and_Network_Debug`（Postman、Apifox、curl、Wireshark、Charles）
5. `Terminal_and_Shell`（Windows Terminal、Zsh、tmux、jq、SSH 配置）
6. `Profiling_and_Diagnostics`（Arthas、JProfiler、VisualVM、MAT 内存分析）

* **工具笔记三分法标签**：只记 `#环境配置`（核心参数与配置文件路径）、`#命令速查`（场景→命令对照表）与 `#排障调优`（报错解决）。

---

## 8. 现有 6 位数字编号目录诊断与 Johnny.Decimal（v2.1）重构方案

### 核心问题
* 审视现有 `PersonalKnowledgeManagement` 的 6 位编号目录（`100000`–`955200`），提供更好的分类与初始化架构。

### 核心结论
* **原有目录诊断**：出现“一笔记一文件夹”（如 `620005java无效的源发行版21`）、同号冲突（`620000` 重复）、同主题碎片化（`AgentGateway/MCPGateway` 建了 15 个以上重复文件夹）、工作业务与纯技术原理混杂等痛点。
* **升级方案（Johnny.Decimal 2位.2位编码，`GuanHao-PKM v2.1`）**：
  * 严格限制 **2 层目录**，具体知识点全部降维为独立 `.md` 笔记，通过 YAML `legacy_id` 保留旧 6 位编号追溯能力：
  * `00-09_System_and_Inbox`（收集箱、MOC 导航、模板）
  * `10-19_Work_Projects`（引望项目、华为归档、求职面试）
  * `20-29_Java_and_Architecture`（Java/JVM、Spring 生态、中间件与数据、软件设计）
  * `30-39_AI_Engineering`（LLM/RAG、Agent/MCP 协议、AI 平台工具）
  * `40-49_CS_Algo_and_Security`（算法数学、OS 与网络、网络安全）
  * `50-59_Dev_Tooling_and_Scripts`（IDE/构建/Git、诊断抓包、自动化脚本）
  * `60-69_Other_Tech_Stacks`（Android、前端与小程序）
  * `70-79_Growth_and_Learning`（英语与考试、心理学与阅读）
  * `80-89_Personal_Encyclopedia`（个人生活百科八大维度）

---

## 9. 个人生活全景分类法：人生八大维度（Wheel of Life）与 OKR 坐标系

### 核心问题
* 个人生活方面有没有比较全面的分类方法？OKR 和 PKM 中最常用的全景生活坐标系有哪些？

### 核心结论
1. **人生八大维度（生命之轮 / Wheel of Life，保罗·J·迈耶提出）**：
   * 对应 `81`–`88` 生活百科目录：`81_自我与年鉴`、`82_身心与医疗`、`83_财务与资产`、`84_职场与行政`、`85_人际与社交`、`86_出行与地理`、`87_兴趣与文化`、`88_数字与备份`。
   * **8–3–1 季度复盘法**：每季度对 8 个维度直觉打分（1–10 分），识别最低分木桶短板，聚焦最关键的 3 个领域制定 1 个可落地微习惯。
2. **四大全景坐标系组合**：
   * **GTD 六层高度模型**（50,000 英尺宗旨 → 40,000 五年愿景 → 30,000 年度 OKR → 20,000 责任领域 → 10,000 活跃项目 → 跑道每日行动）。
   * **PERMA 积极心理学模型**（积极情绪、心流投入、人际关系、意义感、成就感）用于评估主观幸福感与能量续航。

---

## 10. PARA 动态流转与 GTD 六层高度模型的日常融合工作流

### 核心问题
* 如何理解 PARA 与生命之轮的配合？工作与技术项目如何流转？GTD 六层高度模型如何融入日常工作流？

### 核心结论
1. **横向切块（生命之轮）× 纵向分层（PARA）**：
   * 信息按紧迫度在四层间流动：**`Resources`（广泛收集） → `Projects`（实战攻坚，并行上限 ≤ 3 个） → `Areas`（结项后抽提脱敏通用原理沉淀） → `Archive`（历史项目封存）**。
   * 例如将原有 15 个分散的 `MCP/AgentGateway` 文件夹合并为 1 个活跃项目 `PRJ_MCP-and-Agent-Gateway`，结项后将通用协议原理抽提至 `32_Agent_and_MCP_Protocols`，业务杂物归档。
2. **GTD 三级运转节奏**：
   * **每日（跑道层）**：15 秒内碎片进 `00_Inbox`，推进当日项目下一步行动。
   * **每周日（25 分钟 Weekly Review SOP）**：清空桌面与 `00_Inbox` → 检视活跃项目与 Git 同步 → 巡检生命之轮健康/财务/人际平衡 → 锁定下周 Big 3。
   * **每季/每年**：校准生命之轮打分、年度 OKR 与五年愿景。

---

## 11. 现代 PKM 先进经验与 Obsidian + Ollama 本地 AI 问答部署方案

### 核心问题
* 个人知识管理系统有哪些先进的经验和成熟的做法？如何配置本地 AI 知识库问答方案？

### 核心结论
1. **五大现代 PKM 先进实践**：
   * **三层混合架构**：PARA 管流转 + MOC 索引页代深层目录 + YAML 元数据聚合。
   * **渐进式总结（Progressive Summarization）**：按复用频率分层加粗与提炼摘要，拒绝一次性过度排版。
   * **本地纯文本与双轨存储**：Markdown 仓库保持轻量（接入 Git），大体积源码/视频/微信备份放加密盘并记录索引路径。
   * **以输出倒逼输入**与**警惕工具折腾症**。
2. **Obsidian + Ollama 本地零泄露 RAG 方案**：
   * **模型组合**：向量模型 **`bge-m3`**（中英文与代码检索极强） + 对话模型 **`qwen2.5:7b`**（16GB 内存推荐）或 **`qwen2.5-coder:14b`**（32GB+ 内存推荐）。
   * **隐私隔离**：在 Obsidian Copilot 插件的 `Excluded Folders` 中排除 `83_Finance_and_Assets`（财务资产）与 `88_Digital_Vault_and_Backups`（账号与聊天备份）。
   * **环境变量优化**：设置 `OLLAMA_KEEP_ALIVE=5m` 自动释放内存，`OLLAMA_NUM_CTX=8192` 支持长篇源码笔记上下文。
