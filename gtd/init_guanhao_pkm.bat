@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion

set "ROOT_DIR=GuanHao-PKM"

echo ========================================================
echo   正在初始化 GuanHao-PKM (Johnny.Decimal 2位.2位编码架构)
echo ========================================================

mkdir "%ROOT_DIR%" 2>nul

:: 00-09 系统与收集箱
mkdir "%ROOT_DIR%\00-09_System_and_Inbox\00_Inbox" 2>nul
mkdir "%ROOT_DIR%\00-09_System_and_Inbox\01_MOC_Indexes" 2>nul
mkdir "%ROOT_DIR%\00-09_System_and_Inbox\99_Templates" 2>nul

:: 10-19 工作项目与实战归档
mkdir "%ROOT_DIR%\10-19_Work_Projects\11_YinWang_Projects" 2>nul
mkdir "%ROOT_DIR%\10-19_Work_Projects\12_Huawei_Archive" 2>nul
mkdir "%ROOT_DIR%\10-19_Work_Projects\13_Career_and_Interviews" 2>nul

:: 20-29 Java 核心与后端架构
mkdir "%ROOT_DIR%\20-29_Java_and_Architecture\21_Java_Core_and_JVM" 2>nul
mkdir "%ROOT_DIR%\20-29_Java_and_Architecture\22_Spring_and_Frameworks" 2>nul
mkdir "%ROOT_DIR%\20-29_Java_and_Architecture\23_Middleware_and_Data" 2>nul
mkdir "%ROOT_DIR%\20-29_Java_and_Architecture\24_Software_Design" 2>nul

:: 30-39 AI 大模型工程化
mkdir "%ROOT_DIR%\30-39_AI_Engineering\31_LLM_Core_and_RAG" 2>nul
mkdir "%ROOT_DIR%\30-39_AI_Engineering\32_Agent_and_MCP_Protocols" 2>nul
mkdir "%ROOT_DIR%\30-39_AI_Engineering\33_AI_Platforms_and_Tools" 2>nul

:: 40-49 计算机基础、算法与安全
mkdir "%ROOT_DIR%\40-49_CS_Algo_and_Security\41_Algorithms_and_Math" 2>nul
mkdir "%ROOT_DIR%\40-49_CS_Algo_and_Security\42_OS_and_Networking" 2>nul
mkdir "%ROOT_DIR%\40-49_CS_Algo_and_Security\43_CyberSecurity" 2>nul

:: 50-59 开发工具链与脚本库
mkdir "%ROOT_DIR%\50-59_Dev_Tooling_and_Scripts\51_IDE_Build_and_Git" 2>nul
mkdir "%ROOT_DIR%\50-59_Dev_Tooling_and_Scripts\52_Debug_Diag_and_Diagrams" 2>nul
mkdir "%ROOT_DIR%\50-59_Dev_Tooling_and_Scripts\53_Automation_Scripts" 2>nul

:: 60-69 扩展技术栈
mkdir "%ROOT_DIR%\60-69_Other_Tech_Stacks\61_Android_Development" 2>nul
mkdir "%ROOT_DIR%\60-69_Other_Tech_Stacks\62_Frontend_and_MiniApps" 2>nul

:: 70-79 个人成长、英语与考试
mkdir "%ROOT_DIR%\70-79_Growth_and_Learning\71_English_and_Exams" 2>nul
mkdir "%ROOT_DIR%\70-79_Growth_and_Learning\72_Psychology_and_Reading" 2>nul

:: 80-89 个人生活百科与 CRM
mkdir "%ROOT_DIR%\80-89_Personal_Encyclopedia\81_Annual_Logs_and_Diary" 2>nul
mkdir "%ROOT_DIR%\80-89_Personal_Encyclopedia\82_Life_Finance_and_Health" 2>nul
mkdir "%ROOT_DIR%\80-89_Personal_Encyclopedia\83_Relationships_CRM" 2>nul
mkdir "%ROOT_DIR%\80-89_Personal_Encyclopedia\84_Travel_and_Hobbies" 2>nul

:: 生成 .gitignore
(
echo .obsidian/workspace.json
echo .obsidian/workspace-mobile.json
echo .idea/
echo .DS_Store
echo Thumbs.db
) > "%ROOT_DIR%\.gitignore"

:: 生成全局首页索引 00_Home_MOC.md
(
echo # GuanHao-PKM 全局知识库导航主页
echo.
echo ^> **架构规范**：基于 Johnny.Decimal（2位.2位编码）^| 严格限制 2 层目录，具体知识点全部作为独立 `.md` 笔记存放，拒绝一笔记一文件夹。
echo.
echo ## 📑 十大领域快速导航
echo * **00-09 系统与收集箱**：`00_Inbox`（每日草稿） ^| `01_MOC_Indexes`（导航字典）
echo * **10-19 工作项目归档**：`11_YinWang_Projects`（引望项目） ^| `12_Huawei_Archive`（华为归档） ^| `13_Career_and_Interviews`（求职面试）
echo * **20-29 Java 与后端架构**：`21_Java_Core_and_JVM` ^| `22_Spring_and_Frameworks` ^| `23_Middleware_and_Data` ^| `24_Software_Design`
echo * **30-39 AI 工程化**：`31_LLM_Core_and_RAG` ^| `32_Agent_and_MCP_Protocols` ^| `33_AI_Platforms_and_Tools`
echo * **40-49 计算机基础与安全**：`41_Algorithms_and_Math` ^| `42_OS_and_Networking` ^| `43_CyberSecurity`
echo * **50-59 开发工具链与脚本**：`51_IDE_Build_and_Git` ^| `52_Debug_Diag_and_Diagrams` ^| `53_Automation_Scripts`
echo * **60-69 扩展技术栈**：`61_Android_Development` ^| `62_Frontend_and_MiniApps`
echo * **70-79 成长与考试**：`71_English_and_Exams` ^| `72_Psychology_and_Reading`
echo * **80-89 个人生活百科**：`81_Annual_Logs_and_Diary` ^| `82_Life_Finance_and_Health` ^| `83_Relationships_CRM` ^| `84_Travel_and_Hobbies`
) > "%ROOT_DIR%\00-09_System_and_Inbox\01_MOC_Indexes\00_Home_MOC.md"

:: 生成标准技术笔记模板
(
echo ---
echo title: 
echo created: {{date}}
echo legacy_id: ""
echo domain: "21_Java_Core_and_JVM"
echo tags: [概念原理, java]
echo status: active
echo ---
echo.
echo ## 1. 核心问题与一句话总结
echo.
echo ## 2. 原理剖析 / 架构图
echo.
echo ## 3. 核心代码 / 命令片段
echo ```java
echo.
echo ```
echo.
echo ## 4. 生产踩坑与注意事项
echo.
echo ## 5. 关联笔记
echo * 所属导航：[[00_Home_MOC]]
) > "%ROOT_DIR%\00-09_System_and_Inbox\99_Templates\TPL_Standard_Tech_Note.md"

echo.
echo [完成] 目录结构与基础模板已成功生成在当前路径下的 %ROOT_DIR%\ 文件夹中！
echo [提示] 请用 Obsidian 打开 %ROOT_DIR% 文件夹，并将 00-09_System_and_Inbox\99_Templates 设为模板目录。
pause
