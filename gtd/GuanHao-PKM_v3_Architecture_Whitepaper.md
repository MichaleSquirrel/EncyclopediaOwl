---
title: "GuanHao-PKM v3.0 架构白皮书：个人数字孪生操作系统（Agentic & Self-Evolving OS）"
version: "3.0.0"
created: 2026-12-19
updated: 2026-12-19
domain: "01_MOC_Indexes"
tags: [pkm-v3, architecture, mcp, llm-os, digital-twin]
status: active
---

# GuanHao-PKM v3.0 架构白皮书：个人数字孪生操作系统

> **系统愿景**：从“人找信息的静态仓库（v1.0–v2.1）”全面进化为**“AI Agent 主动协作、知识自演进的个人数字孪生操作系统（Agentic & Self-Evolving OS）”**。
> **核心哲学**：人类只负责**高价值决策、架构权衡与创造性输出**；将**捕获、清洗、打标、图谱编织、半衰期巡检与上下文注入**全部外包给本地 AI Agent。

---

## 一、 演进历程与范式转移（v1.0 → v3.0）

| 架构代际 | 核心隐喻 | 组织核心 | 维护驱动力 | 检索与交互模式 |
| :--- | :--- | :--- | :--- | :--- |
| **v1.0** | 6 位数字编码图书馆 | 深层树状文件夹（`100000`–`955200`） | 纯人工建夹与归档 | 层层点击目录查找 |
| **v2.1** | 现代工程流水线 | Johnny.Decimal（2层目录）+ PARA + 生命之轮 + 标准化标签 | 每周 25 分钟 GTD SOP 人工分拣 | 全局搜索 + Dataview 看板 + 双链 |
| **v3.0** | **个人数字孪生 OS** | **MCP 协议总线 + 混合检索（向量+图谱）+ 知识新陈代谢引擎** | **本地 Agent 守护进程 + 人机协同闭环** | **IDE/终端自然语言多跳推理 + 主动上下文注入** |

---

## 二、 理论底座（四大支柱融合）

GuanHao-PKM v3.0 并非空中楼阁，而是融合了计算机系统架构与认知科学的四大成熟理论：

1. **LLM OS 架构（Andrej Karpathy）**：
   * **Kernel（内核）**：本地推理大模型（Ollama `qwen2.5:7b` / `qwen2.5-coder:14b`）与云端编程助手（Claude Code / OpenCode / Cursor）。
   * **RAM（工作内存）**：Agent 当前对话的 Context Window（上下文窗口）。
   * **Disk（持久化硬盘）**：本地纯文本 Markdown 知识库（`GuanHao-PKM`）与 Git 代码仓库。
   * **I/O 总线（外设接口）**：**Model Context Protocol（MCP）**。
2. **虚拟内存与分层记忆管理（MemGPT 论文思想）**：
   * 模拟操作系统的分页（Paging）与换入换出（Swapping）机制：Agent 通过 MCP 按需将相关的长期硬盘笔记（`Areas`）动态换入当前上下文窗口，任务结束后提炼摘要写回硬盘，防止上下文污染与Token浪费。
3. **第二大脑与卡片盒涌现（PARA + CODE + Zettelkasten）**：
   * 用 **PARA** 划分信息紧迫度（`Projects` 热数据 → `Areas` 温数据 → `Resources` 冷参考 → `Archive` 冻结仓）；用 **原子化卡片 + 双向链接** 构建高质量语义图谱，为 Agent 提供精准的多跳推理路径。
4. **全息生活平衡与目标对齐（GTD 六层高度 + 生命之轮 + PERMA）**：
   * 通过 GTD（50,000 英尺宗旨 → 跑道每日行动）与生命之轮八大维度，确保数字孪生系统不仅服务于 Java 后端与 AI 工程技术，同时持续感知与守护身心健康、财务秩序与人际关系。

---

## 三、 v3.0 五层技术架构全景图

```text
+-----------------------------------------------------------------------------------+
|  第五层：人机交互与主动输出层 (Interaction & Active Output Layer)                   |
|  • IDE 协同: Claude Code / OpenCode / Cursor (写代码时自动调用私有知识库上下文)     |
|  • 知识工作台: Obsidian (MOC 导航、Dataview 看板、Copilot Vault QA 对话)           |
|  • 主动产出: 每周简报、架构权衡(ADR)文档、年度个人白皮书自动编纂                   |
+-----------------------------------------------------------------------------------+
                                         ▲
                                         │ Model Context Protocol (stdio / SSE)
                                         ▼
+-----------------------------------------------------------------------------------+
|  第四层：MCP 协议总线与安全防火墙层 (MCP Bus & Privacy Firewall)                   |
|  • 核心服务: guanhao_pkm_mcp_server.py                                             |
|  • 标准工具: list_pkm_domains / create_standard_note / search_pkm_notes / append   |
|  • 安全隔离: 硬编码阻断 83_Finance_and_Assets 与 88_Digital_Vault_and_Backups     |
|  • 契约校验: 强制注入 YAML (domain, kebab-case tags, ttl_months, status)          |
+-----------------------------------------------------------------------------------+
                                         ▲
                                         │ 读写 / 向量化 / 定时巡检
                                         ▼
+-----------------------------------------------------------------------------------+
|  第三层：双引擎检索与新陈代谢层 (Hybrid Retrieval & Metabolism Engine)             |
|  • 语义向量引擎: Ollama (bge-m3) + Obsidian Copilot / Smart Connections (本地 RAG) |
|  • 关系图谱引擎: YAML 语义三元组 (depends_on / solves / supersedes) + [[双链]]      |
|  • 新陈代谢引擎: pkm_ttl_audit.py (按领域半衰期 TTL 自动巡检并插旗 [!WARNING])     |
+-----------------------------------------------------------------------------------+
                                         ▲
                                         │ 生命周期流转 (Inbox -> Projects -> Areas)
                                         ▼
+-----------------------------------------------------------------------------------+
|  第二层：Johnny.Decimal (00-89) 双域数据存储层 (Local-First Storage)               |
|  • [00-09] 系统收集箱与 MOC 导航   • [50-59] 开发工具链与自动化脚本 (SDLC 分类)    |
|  • [10-19] 活跃工作项目与求职归档   • [60-69] 扩展技术栈 (Android / 小程序)         |
|  • [20-49] Java/架构/AI/算法安全    • [70-89] 成长考试与个人生活百科 (生命之轮)     |
+-----------------------------------------------------------------------------------+
                                         ▲
                                         │ 自动化备份与大文件分流
                                         ▼
+-----------------------------------------------------------------------------------+
|  第一层：基础设施与双轨容灾层 (Infrastructure & Disaster Recovery)                 |
|  • 纯文本仓库: Git 私有仓库定时同步 (仅存 Markdown 与轻量架构图，秒级跨端)          |
|  • 重资产仓库: 本地加密盘 / NAS (存放可编译代码 Monorepo、视频、PDF、微信原始备份)   |
+-----------------------------------------------------------------------------------+
```

---

## 四、 核心运行机制与数据契约

### 1. 标准 YAML 元数据契约（每篇笔记的“基因序列”）
所有进入 `GuanHao-PKM` 的技术与领域笔记，均遵循以下机器可读的元数据规范：

```yaml
---
title: "笔记标准标题"
created: 2026-12-19
updated: 2026-12-19
domain: "32_Agent_and_MCP_Protocols"    # 严格对齐 00-89 二级领域代码
legacy_id: ""                           # 兼容 v1.0 历史 6 位编号追溯
tags: [实战手记, mcp, spring-ai]         # 强制全小写 kebab-case（对齐 GitHub/SO）
ttl_months: 6                           # 知识半衰期（AI前沿6月 / 框架18月 / 底层36月）
status: active                          # active | experimental | deprecated | archived
depends_on: ["[[Netty_and_NIO]]"]       # 图谱依赖关系（可选）
---
```

### 2. 三大自动化闭环
1. **IDE ↔ 知识库双向闭环（开发即沉淀）**：
   * **写前检索**：在引望项目或个人项目中开发新模块前，通过 MCP 让 Agent 检索历史同类架构与排障记录作为 Context。
   * **写后归档**：解决复杂 Bug 或完成技术调研后，直接指令 Agent 调用 `create_standard_note` 自动按模板生成笔记并挂载双链。
2. **知识新陈代谢闭环（防腐败机制）**：
   * 守护脚本 `pkm_ttl_audit.py` 每月自动扫描全库 `updated + ttl_months`，对过期技术笔记自动在正文顶部插入 Obsidian `> [!WARNING]` 提示横幅，并在 `00_Inbox` 生成巡检报告，确保 RAG 检索时不会被过时方案误导。
3. **GTD 周度校准闭环（人机对齐）**：
   * 每周日晚执行 25 分钟 `TPL_Weekly_Review_SOP.md`，清空 `00_Inbox`、将结项的 `Projects` 抽提通用原理沉淀进 `Areas`、检查生命之轮八大维度平衡。

---

## 五、 v3.0 演进路线图（分阶段落地清单）

*   **Phase 1：骨架与迁移（已完成设计）**
    *   运行 `init_guanhao_pkm_v2.bat/.sh` 建立 `00-89` 干净目录与模板库。
    *   部署 `00_Life_and_OKR_Dashboard.md` 确立年度战略锚点。
*   **Phase 2：MCP 总线与本地 RAG 接入（当前核心）**
    *   部署 `guanhao_pkm_mcp_server.py` 并接入 Claude Code / Cursor / OpenCode。
    *   安装 Ollama（`bge-m3` + `qwen2.5:7b`）与 Obsidian Copilot，完成全库向量化（排除隐私黑名单目录）。
*   **Phase 3：自动化新陈代谢与情报流水线（进阶自动化）**
    *   配置系统定时任务每月运行 `pkm_ttl_audit.py --auto-warn`。
    *   接入 `FireCrawl` + 本地 LLM 脚本，实现前沿技术周报自动抓取、摘要生成与入库。
*   **Phase 4：数字孪生跨域洞察（终极形态）**
    *   打通 Git 代码提交统计、运动健康打卡（`82_Health`）与年度个人百科（`81_Annual_Logs`），年底由 Agent 自动编纂《年度个人数字白皮书》。

---

## 六、 核心理论与参考索引
*   **LLM OS 概念**：Andrej Karpathy — *Intro to Large Language Models (LLM OS)*
*   **Agent 虚拟内存管理**：Packer et al. — *MemGPT: Towards LLMs as Operating Systems*
*   **上下文工程与协议标准**：Anthropic / [Model Context Protocol (MCP) Official Docs](https://modelcontextprotocol.io/)
*   **个人知识管理与时间管理**：Tiago Forte《打造第二大脑》、Sönke Ahrens《卡片笔记写作法》、David Allen《搞定（GTD）》
