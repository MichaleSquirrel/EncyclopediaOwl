#!/usr/bin/env bash
set -e

ROOT_DIR="GuanHao-PKM"

echo "========================================================"
echo "  正在初始化 GuanHao-PKM v2.1 (全栈工程 + 人生八大维度生活百科)"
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
  "$ROOT_DIR/80-89_Personal_Encyclopedia/81_Identity_and_Annual_Logs" \
  "$ROOT_DIR/80-89_Personal_Encyclopedia/82_Health_and_Medical" \
  "$ROOT_DIR/80-89_Personal_Encyclopedia/83_Finance_and_Assets" \
  "$ROOT_DIR/80-89_Personal_Encyclopedia/84_Career_Admin_and_WorkLife" \
  "$ROOT_DIR/80-89_Personal_Encyclopedia/85_Relationships_and_CRM" \
  "$ROOT_DIR/80-89_Personal_Encyclopedia/86_Travel_and_Geography" \
  "$ROOT_DIR/80-89_Personal_Encyclopedia/87_Hobbies_and_Culture" \
  "$ROOT_DIR/80-89_Personal_Encyclopedia/88_Digital_Vault_and_Backups"

cat << 'EOF' > "$ROOT_DIR/.gitignore"
.obsidian/workspace.json
.obsidian/workspace-mobile.json
.idea/
.DS_Store
Thumbs.db
EOF

cat << 'EOF' > "$ROOT_DIR/00-09_System_and_Inbox/01_MOC_Indexes/00_Home_MOC.md"
# GuanHao-PKM 全局知识库导航主页（v2.1）

> **架构规范**：基于 Johnny.Decimal（2位.2位编码）| 技术域融合 SWEBOK × CNCF × CSAPP，生活域采用“人生八大维度（Wheel of Life）”。严格限制 2 层目录，具体知识点全部作为独立 `.md` 笔记存放。

## 💻 技术与职业域（00-79）
* **00-09 系统与收集箱**：`00_Inbox`（每日草稿） | `01_MOC_Indexes`（导航字典） | `99_Templates`（标准模板）
* **10-19 工作项目归档**：`11_YinWang_Projects`（引望项目） | `12_Huawei_Archive`（华为归档） | `13_Career_and_Interviews`（求职面试）
* **20-29 Java 与后端架构**：`21_Java_Core_and_JVM` | `22_Spring_and_Frameworks` | `23_Middleware_and_Data` | `24_Software_Design`
* **30-39 AI 工程化**：`31_LLM_Core_and_RAG` | `32_Agent_and_MCP_Protocols` | `33_AI_Platforms_and_Tools`
* **40-49 计算机基础与安全**：`41_Algorithms_and_Math` | `42_OS_and_Networking` | `43_CyberSecurity`
* **50-59 开发工具链与脚本**：`51_IDE_Build_and_Git` | `52_Debug_Diag_and_Diagrams` | `53_Automation_Scripts`
* **60-69 扩展技术栈**：`61_Android_Development` | `62_Frontend_and_MiniApps`
* **70-79 成长与考试**：`71_English_and_Exams` | `72_Psychology_and_Reading`

## 🌱 个人生活百科域（80-89 人生八大维度）
* **81 自我与年鉴**：`81_Identity_and_Annual_Logs`（年度百科、日记、五年规划、生命之轮复盘）
* **82 身心与医疗**：`82_Health_and_Medical`（年度体检、牙科眼科、爬山羽毛球运动记录）
* **83 财务与资产**：`83_Finance_and_Assets`（大件保修台账、日常消费比价、脱敏账户索引）
* **84 职场与行政**：`84_Career_Admin_and_WorkLife`（考勤门禁、KPI 绩效、电脑外设清单）
* **85 人际与社交**：`85_Relationships_and_CRM`（家人亲戚、同学同事 CRM 档案与生日提醒）
* **86 出行与地理**：`86_Travel_and_Geography`（松山湖/银湖山徒步攻略、出国与地图标记）
* **87 兴趣与文化**：`87_Hobbies_and_Culture`（音乐歌单、文明7等游戏、影音书单）
* **88 数字与备份**：`88_Digital_Vault_and_Backups`（书签归档、微信/WeLink 备份路径索引）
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

cat << 'EOF' > "$ROOT_DIR/00-09_System_and_Inbox/99_Templates/TPL_Life_Annual_Encyclopedia.md"
---
title: "{{date:YYYY}} 年度个人百科（Encyclopedia GuanHao）"
year: {{date:YYYY}}
created: {{date}}
domain: "81_Identity_and_Annual_Logs"
tags: [年度复盘, 个人百科, 生命之轮]
status: active
---

# {{date:YYYY}} 年度个人百科与复盘（Encyclopedia GuanHao）

## 一、 生命之轮（Wheel of Life）八大维度自评（1-10分）
| 维度 | 本期评分 | 核心现状与改进动作（8-3-1 原则） |
| :--- | :---: | :--- |
| 1. 职业与事业 | /10 | |
| 2. 财务与财富 | /10 | |
| 3. 健康与体能 | /10 | |
| 4. 家庭与亲情 | /10 | |
| 5. 人际与社交 | /10 | |
| 6. 个人成长与学习 | /10 | |
| 7. 娱乐与休闲 | /10 | |
| 8. 环境与精神使命 | /10 | |

## 二、 年度高光时刻（Top 5 Highlights）
1. 
2. 
3. 

## 三、 下一年核心目标（OKR）
* [ ] 
EOF

cat << 'EOF' > "$ROOT_DIR/00-09_System_and_Inbox/99_Templates/TPL_Life_CRM_Person.md"
---
title: ""
name: ""
relationship: "同事"
company_or_school: ""
city: ""
birthday: ""
domain: "85_Relationships_and_CRM"
tags: [人际档案, crm]
status: active
---

# 人物档案：{{title}}

## 一、 基础画像与沟通偏好
* **认识契机**：
* **专长与领域**：
* **喜好与忌口**：

## 二、 互动与人情往来记录
| 日期 | 互动场景 | 关键事项 | 备注 |
| :--- | :--- | :--- | :--- |
| {{date}} | 初次建档 | | |
EOF

cat << 'EOF' > "$ROOT_DIR/00-09_System_and_Inbox/99_Templates/TPL_Life_Health_and_Sports.md"
---
title: "个人健康、体检与运动追踪总表"
updated: {{date}}
domain: "82_Health_and_Medical"
tags: [健康档案, 体检记录, 运动打卡]
status: active
---

# 个人健康、体检与运动追踪总表

## 一、 年度体检异常指标追踪
| 体检日期 | 体检机构 | 关注指标与结论 | 复查计划 |
| :--- | :--- | :--- | :--- |
| {{date}} | | | |

## 二、 专科就诊记录（牙科 / 眼科 / 门诊）
| 就诊日期 | 科室与医院 | 诊断与治疗方案 | 费用备注 |
| :--- | :--- | :--- | :--- |
| {{date}} | | | |

## 三、 运动打卡记录（爬山 / 羽毛球）
| 日期 | 运动类型 | 地点路线 | 时长与体感备注 |
| :--- | :--- | :--- | :--- |
| {{date}} | | | |

---
*This is for informational purposes only. For medical advice or diagnosis, consult a professional. AI responses may include mistakes.*
EOF

cat << 'EOF' > "$ROOT_DIR/00-09_System_and_Inbox/99_Templates/TPL_Life_Finance_and_Price.md"
---
title: "{{date:YYYY}} 消费比价与大额资产清单"
year: {{date:YYYY}}
updated: {{date}}
domain: "83_Finance_and_Assets"
tags: [财务管理, 消费比价, 资产清单]
status: active
---

# {{date:YYYY}} 消费比价与大额资产清单

## 一、 大额耐用品与保修台账
| 购买日期 | 物品型号 | 实付价格 | 渠道 | 保修截止 | 评价 |
| :--- | :--- | :--- | :--- | :--- | :--- |
| {{date}} | | | | | |

## 二、 高频品类比价表
| 日期 | 品类 | 品牌名称 | 单价 | 渠道地点 | 评分 |
| :--- | :--- | :--- | :--- | :--- | :--- |
| {{date}} | | | | | ⭐⭐⭐⭐ |
EOF

echo "✅ GuanHao-PKM v2.1 初始化完成！目录结构与 5 套内置模板已生成在 ./$ROOT_DIR/"
