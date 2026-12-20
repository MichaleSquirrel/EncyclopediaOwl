#!/usr/bin/env bash
set -e

ROOT_DIR="GuanHao-PKM"

echo "========================================================"
echo "  正在初始化 GuanHao-PKM (Johnny.Decimal 2位.2位编码架构)"
echo "========================================================"

mkdir -p \
  "$ROOT_DIR/00-09_System_and_Inbox/00_Inbox" \
  "$ROOT_DIR/00-09_System_and_Inbox/01_MOC_Indexes" \
  "$ROOT_DIR/00-09_System_and_Inbox/99_Templates" \
  "$ROOT_DIR/10-19_Work_Projects/11_YinWang_Projects" \
  "$ROOT_DIR/10-19_Work_Projects/12_Huawei_Archive" \
  "$ROOT_DIR/10-19_Work_Projects/13_Career_and_Interviews" \
  "$ROOT_DIR/20-29_Java_and_Architecture/21_Java_Core_and_JVM" \
  "$ROOT_DIR/20-29_Java_and_Architecture/22_Spring_and_Frameworks" \
  "$ROOT_DIR/20-29_Java_and_Architecture/23_Middleware_and_Data" \
  "$ROOT_DIR/20-29_Java_and_Architecture/24_Software_Design" \
  "$ROOT_DIR/30-39_AI_Engineering/31_LLM_Core_and_RAG" \
  "$ROOT_DIR/30-39_AI_Engineering/32_Agent_and_MCP_Protocols" \
  "$ROOT_DIR/30-39_AI_Engineering/33_AI_Platforms_and_Tools" \
  "$ROOT_DIR/40-49_CS_Algo_and_Security/41_Algorithms_and_Math" \
  "$ROOT_DIR/40-49_CS_Algo_and_Security/42_OS_and_Networking" \
  "$ROOT_DIR/40-49_CS_Algo_and_Security/43_CyberSecurity" \
  "$ROOT_DIR/50-59_Dev_Tooling_and_Scripts/51_IDE_Build_and_Git" \
  "$ROOT_DIR/50-59_Dev_Tooling_and_Scripts/52_Debug_Diag_and_Diagrams" \
  "$ROOT_DIR/50-59_Dev_Tooling_and_Scripts/53_Automation_Scripts" \
  "$ROOT_DIR/60-69_Other_Tech_Stacks/61_Android_Development" \
  "$ROOT_DIR/60-69_Other_Tech_Stacks/62_Frontend_and_MiniApps" \
  "$ROOT_DIR/70-79_Growth_and_Learning/71_English_and_Exams" \
  "$ROOT_DIR/70-79_Growth_and_Learning/72_Psychology_and_Reading" \
  "$ROOT_DIR/80-89_Personal_Encyclopedia/81_Annual_Logs_and_Diary" \
  "$ROOT_DIR/80-89_Personal_Encyclopedia/82_Life_Finance_and_Health" \
  "$ROOT_DIR/80-89_Personal_Encyclopedia/83_Relationships_CRM" \
  "$ROOT_DIR/80-89_Personal_Encyclopedia/84_Travel_and_Hobbies"

cat << 'EOF' > "$ROOT_DIR/.gitignore"
.obsidian/workspace.json
.obsidian/workspace-mobile.json
.idea/
.DS_Store
Thumbs.db
EOF

cat << 'EOF' > "$ROOT_DIR/00-09_System_and_Inbox/01_MOC_Indexes/00_Home_MOC.md"
# GuanHao-PKM 全局知识库导航主页

> **架构规范**：基于 Johnny.Decimal（2位.2位编码）| 严格限制 2 层目录，具体知识点全部作为独立 `.md` 笔记存放，拒绝一笔记一文件夹。

## 📑 十大领域快速导航
* **00-09 系统与收集箱**：`00_Inbox`（每日草稿） | `01_MOC_Indexes`（导航字典）
* **10-19 工作项目归档**：`11_YinWang_Projects`（引望项目） | `12_Huawei_Archive`（华为归档） | `13_Career_and_Interviews`（求职面试）
* **20-29 Java 与后端架构**：`21_Java_Core_and_JVM` | `22_Spring_and_Frameworks` | `23_Middleware_and_Data` | `24_Software_Design`
* **30-39 AI 工程化**：`31_LLM_Core_and_RAG` | `32_Agent_and_MCP_Protocols` | `33_AI_Platforms_and_Tools`
* **40-49 计算机基础与安全**：`41_Algorithms_and_Math` | `42_OS_and_Networking` | `43_CyberSecurity`
* **50-59 开发工具链与脚本**：`51_IDE_Build_and_Git` | `52_Debug_Diag_and_Diagrams` | `53_Automation_Scripts`
* **60-69 扩展技术栈**：`61_Android_Development` | `62_Frontend_and_MiniApps`
* **70-79 成长与考试**：`71_English_and_Exams` | `72_Psychology_and_Reading`
* **80-89 个人生活百科**：`81_Annual_Logs_and_Diary` | `82_Life_Finance_and_Health` | `83_Relationships_CRM` | `84_Travel_and_Hobbies`
EOF

cat << 'EOF' > "$ROOT_DIR/00-09_System_and_Inbox/99_Templates/TPL_Standard_Tech_Note.md"
---
title: 
created: {{date}}
legacy_id: ""
domain: "21_Java_Core_and_JVM"
tags: [概念原理, java]
status: active
---

## 1. 核心问题与一句话总结

## 2. 原理剖析 / 架构图

## 3. 核心代码 / 命令片段
```java

```

## 4. 生产踩坑与注意事项

## 5. 关联笔记
* 所属导航：[[00_Home_MOC]]
EOF

echo "✅ 初始化完成！目录结构已生成在 ./$ROOT_DIR/"
