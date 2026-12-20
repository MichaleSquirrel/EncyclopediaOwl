#!/usr/bin/env bash
set -e

ROOT_DIR="Tech-PKM"

echo "正在初始化个人技术知识管理系统: $ROOT_DIR ..."

mkdir -p "$ROOT_DIR"/{00_Inbox,10_Projects,20_Areas_TechStack/{21_Java_Core,22_Architecture,23_Data_Storage,24_Cloud_DevOps,25_Frontier_AI},30_Snippets_Runbooks/{SQL,Shell_Linux,Docker_K8s,Java_Utils},40_Resources_Links,90_Archive,99_Templates}

# Create .gitignore
cat << 'EOF' > "$ROOT_DIR/.gitignore"
.obsidian/workspace.json
.obsidian/workspace-mobile.json
.obsidian/cache
.trash/
.DS_Store
Thumbs.db
EOF

# Create README.md
cat << 'EOF' > "$ROOT_DIR/README.md"
# Tech-PKM 个人技术知识管理系统

## 目录结构说明
- `00_Inbox/`: 碎片链接、临时剪藏，每周定期清理
- `10_Projects/`: 当前实战与调研项目（如 `2026_秒杀系统重构`）
- `20_Areas_TechStack/`: 核心技术栈长期沉淀（严格控制在 2 层目录）
- `30_Snippets_Runbooks/`: 高频复用代码片段与线上故障排查手册
- `40_Resources_Links/`: 优质网址导航、开源项目清单、电子书索引
- `90_Archive/`: 已结题项目或已过时技术栈归档
- `99_Templates/`: Obsidian 标准笔记模板库
EOF

# Template 1: Tech Deep Dive Note
cat << 'EOF' > "$ROOT_DIR/99_Templates/TPL_技术深度笔记.md"
---
title: "{{title}}"
created: {{date:YYYY-MM-DD}}
updated: {{date:YYYY-MM-DD}}
tags: [java, 原理剖析]
version: JDK 21 / Spring Boot 3.x
repo_path: /tech-playground/
status: active # active | experimental | deprecated
---

## 1. 核心解决什么问题？（一句话总结）

## 2. 核心原理与架构流转

## 3. 关键代码 / 配置片段
```java
// 只保留最核心的 20-30 行逻辑，完整可运行工程放入 Git 仓库
```

## 4. 踩坑记录与生产红线

## 5. 参考资料与关联概念
* 官方文档/原文：[标题](URL)
* 关联笔记：[[]]
EOF

# Template 2: Incident & Troubleshooting Runbook
cat << 'EOF' > "$ROOT_DIR/99_Templates/TPL_故障排查与踩坑手册.md"
---
title: "{{title}}"
created: {{date:YYYY-MM-DD}}
tags: [踩坑排查, 生产验证]
severity: P1 # P0 | P1 | P2
env: Production
status: active
---

## 1. 故障现象与报错日志
```text
粘贴关键异常堆栈或监控告警指标
```

## 2. 排查命令与定位过程
```bash
# 排查使用的 Linux / JVM / SQL 命令
```

## 3. 根本原因分析 (Root Cause)

## 4. 解决方案与止血步骤

## 5. 长期预防措施（代码/配置/监控改进）
EOF

# Template 3: Frontier Tech MVP Evaluation
cat << 'EOF' > "$ROOT_DIR/99_Templates/TPL_前沿技术雷达评估.md"
---
title: "{{title}}"
created: {{date:YYYY-MM-DD}}
tags: [2026前沿, 技术调研]
maturity: experimental # experimental | adopting | hold | deprecated
repo_path: /tech-playground/ai-or-frontier-demo
---

## 1. 技术定位与核心亮点
* **解决了什么痛点**：
* **与现有方案对比**：

## 2. 最小可用验证 (MVP) 记录
* **环境依赖**：
* **核心跑通步骤**：

## 3. 工程落地评估
* **优势**：
* **局限性与风险（性能/成本/生态）**：
* **结论**：[ ] 引入生产  [ ] 持续观察  [ ] 放弃归档
EOF

# Create initial Resource Index
cat << 'EOF' > "$ROOT_DIR/40_Resources_Links/常用开发工具与导航索引.md"
---
title: 常用开发工具与导航索引
created: 2026-12-19
tags: [资源导航]
---

## 官方文档与基准规范
* OpenJDK 官方文档
* Spring Framework Reference
* CNCF Cloud Native Landscape

## 排查与性能分析工具
* Arthas（阿里开源 Java 诊断工具）
* VisualVM / JProfiler / Async-Profiler
EOF

echo "✅ 初始化完成！目录结构已生成至 ./$ROOT_DIR"
echo "💡 提示：可直接用 Obsidian 打开 $ROOT_DIR 文件夹，并将 99_Templates 设为模板目录。"
