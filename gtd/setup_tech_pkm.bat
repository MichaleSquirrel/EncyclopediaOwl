@echo off
chcp 65001 >nul
set ROOT_DIR=Tech-PKM

echo 正在初始化个人技术知识管理系统: %ROOT_DIR% ...

mkdir "%ROOT_DIR%\00_Inbox" 2>nul
mkdir "%ROOT_DIR%\10_Projects" 2>nul
mkdir "%ROOT_DIR%\20_Areas_TechStack\21_Java_Core" 2>nul
mkdir "%ROOT_DIR%\20_Areas_TechStack\22_Architecture" 2>nul
mkdir "%ROOT_DIR%\20_Areas_TechStack\23_Data_Storage" 2>nul
mkdir "%ROOT_DIR%\20_Areas_TechStack\24_Cloud_DevOps" 2>nul
mkdir "%ROOT_DIR%\20_Areas_TechStack\25_Frontier_AI" 2>nul
mkdir "%ROOT_DIR%\30_Snippets_Runbooks\SQL" 2>nul
mkdir "%ROOT_DIR%\30_Snippets_Runbooks\Shell_Linux" 2>nul
mkdir "%ROOT_DIR%\30_Snippets_Runbooks\Docker_K8s" 2>nul
mkdir "%ROOT_DIR%\30_Snippets_Runbooks\Java_Utils" 2>nul
mkdir "%ROOT_DIR%\40_Resources_Links" 2>nul
mkdir "%ROOT_DIR%\90_Archive" 2>nul
mkdir "%ROOT_DIR%\99_Templates" 2>nul

(
echo .obsidian/workspace.json
echo .obsidian/workspace-mobile.json
echo .obsidian/cache
echo .trash/
echo .DS_Store
echo Thumbs.db
) > "%ROOT_DIR%\.gitignore"

(
echo # Tech-PKM 个人技术知识管理系统
echo.
echo ## 目录结构说明
echo - `00_Inbox/`: 碎片链接、临时剪藏，每周定期清理
echo - `10_Projects/`: 当前实战与调研项目
echo - `20_Areas_TechStack/`: 核心技术栈长期沉淀（严格控制在 2 层目录）
echo - `30_Snippets_Runbooks/`: 高频复用代码片段与线上故障排查手册
echo - `40_Resources_Links/`: 优质网址导航、开源项目清单、电子书索引
echo - `90_Archive/`: 已结题项目或已过时技术栈归档
echo - `99_Templates/`: Obsidian 标准笔记模板库
) > "%ROOT_DIR%\README.md"

(
echo ---
echo title: "{{title}}"
echo created: {{date:YYYY-MM-DD}}
echo tags: [java, 原理剖析]
echo version: JDK 21 / Spring Boot 3.x
echo repo_path: /tech-playground/
echo status: active
echo ---
echo.
echo ## 1. 核心解决什么问题？（一句话总结）
echo.
echo ## 2. 核心原理与架构流转
echo.
echo ## 3. 关键代码 / 配置片段
echo ```java
echo // 只保留最核心的 20-30 行逻辑，完整可运行工程放入 Git 仓库
echo ```
echo.
echo ## 4. 踩坑记录与生产红线
echo.
echo ## 5. 参考资料与关联概念
echo * 官方文档/原文：[标题]^(URL^)
echo * 关联笔记：[[]]
) > "%ROOT_DIR%\99_Templates\TPL_技术深度笔记.md"

(
echo ---
echo title: "{{title}}"
echo created: {{date:YYYY-MM-DD}}
echo tags: [踩坑排查, 生产验证]
echo severity: P1
echo env: Production
echo status: active
echo ---
echo.
echo ## 1. 故障现象与报错日志
echo.
echo ## 2. 排查命令与定位过程
echo.
echo ## 3. 根本原因分析 ^(Root Cause^)
echo.
echo ## 4. 解决方案与止血步骤
echo.
echo ## 5. 长期预防措施
) > "%ROOT_DIR%\99_Templates\TPL_故障排查与踩坑手册.md"

(
echo ---
echo title: "{{title}}"
echo created: {{date:YYYY-MM-DD}}
echo tags: [2026前沿, 技术调研]
echo maturity: experimental
echo repo_path: /tech-playground/frontier-demo
echo ---
echo.
echo ## 1. 技术定位与核心亮点
echo * **解决了什么痛点**：
echo * **与现有方案对比**：
echo.
echo ## 2. 最小可用验证 ^(MVP^) 记录
echo * **环境依赖**：
echo * **核心跑通步骤**：
echo.
echo ## 3. 工程落地评估
echo * **优势**：
echo * **局限性与风险**：
echo * **结论**：[ ] 引入生产  [ ] 持续观察  [ ] 放弃归档
) > "%ROOT_DIR%\99_Templates\TPL_前沿技术雷达评估.md"

echo 初始化完成！目录结构已生成至 .\%ROOT_DIR%
pause
