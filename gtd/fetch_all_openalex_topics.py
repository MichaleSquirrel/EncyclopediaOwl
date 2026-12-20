#!/usr/bin/env python3
"""
OpenAlex 全量 Topics (4,516 个) 自动化拉取与 Markdown 生成器
说明：
    OpenAlex Topics 共包含 4 Domains -> 26 Fields -> 252 Subfields -> 4,516 Topics。
    在您的本地电脑运行此脚本，它会自动通过 OpenAlex 官方免费 API 分页拉取全部 4,516 个 Topic，
    并按 Domain -> Field -> Subfield 层级生成结构化的 Markdown 文件。

用法:
    python fetch_all_openalex_topics.py
"""

import json
import time
import urllib.request
from collections import defaultdict


def fetch_all_topics():
    base_url = "https://api.openalex.org/topics"
    per_page = 200
    cursor = "*"
    all_topics = []

    print("🚀 开始从 OpenAlex 官方 API 拉取全量 Topics (约 4,516 条)...")

    page = 1
    while cursor:
        url = f"{base_url}?per-page={per_page}&cursor={cursor}"
        req = urllib.request.Request(
            url,
            headers={
                "User-Agent": "TechPKM-FullTopicExporter/1.0 (mailto:research@example.com)"
            },
        )
        try:
            with urllib.request.urlopen(req, timeout=30) as resp:
                data = json.loads(resp.read().decode("utf-8"))
        except Exception as e:
            print(f"[错误] 第 {page} 页请求失败: {e}")
            break

        results = data.get("results", [])
        if not results:
            break

        all_topics.extend(results)
        meta = data.get("meta", {})
        total_count = meta.get("count", 0)
        cursor = meta.get("next_cursor")

        print(f"  已拉取第 {page} 页 | 累计: {len(all_topics)} / {total_count}")
        page += 1
        time.sleep(0.15)

    return all_topics


def build_markdown(topics, output_file="OpenAlex_All_4516_Topics.md"):
    tree = defaultdict(lambda: defaultdict(lambda: defaultdict(list)))

    for t in topics:
        topic_id = t.get("id", "").split("/")[-1]
        topic_name = t.get("display_name", "Unknown")
        subfield = t.get("subfield", {}).get("display_name", "Unknown")
        field = t.get("field", {}).get("display_name", "Unknown")
        domain = t.get("domain", {}).get("display_name", "Unknown")
        keywords = ", ".join(t.get("keywords", [])[:6])
        works_count = t.get("works_count", 0)

        tree[domain][field][subfield].append({
            "id": topic_id,
            "name": topic_name,
            "keywords": keywords,
            "works_count": works_count
        })

    print(f"📝 正在生成全量层级 Markdown 文档: {output_file} ...")

    with open(output_file, "w", encoding="utf-8") as f:
        f.write("# OpenAlex 全量四级学科主题目录（All 4,516 Topics）\n\n")
        f.write(f"> **统计概览**：共收录 **{len(topics)}** 个标准 Topic，按 `Domain（4大域） → Field（26一级学科） → Subfield（252二级子领域） → Topic` 树状结构排列。\n")
        f.write("> **Obsidian 复用提示**：可直接复制任意 `Field / Subfield / Topic` 路径作为 YAML 中的 `primary_topic` 或 `topics` 值。\n\n---\n\n")

        f.write("## 📑 全局学科导航（4 Domains & 26 Fields）\n\n")
        for domain in sorted(tree.keys()):
            f.write(f"- **{domain}**\n")
            for field in sorted(tree[domain].keys()):
                sub_count = len(tree[domain][field])
                top_count = sum(len(v) for v in tree[domain][field].values())
                f.write(f"  - {field}（{sub_count} 个子领域，{top_count} 个 Topics）\n")
        f.write("\n---\n\n")

        for domain in sorted(tree.keys()):
            f.write(f"# Domain: {domain}\n\n")
            for field in sorted(tree[domain].keys()):
                f.write(f"## Field: {field}\n\n")
                for subfield in sorted(tree[domain][field].keys()):
                    topic_list = sorted(tree[domain][field][subfield], key=lambda x: x["name"])
                    f.write(f"### Subfield: {subfield} ({len(topic_list)} Topics)\n\n")
                    f.write("| Topic ID | Topic 标准名称 | 常用 YAML 完整路径 | 核心关键词 | 文献量 |\n")
                    f.write("| :--- | :--- | :--- | :--- | :--- |\n")
                    for item in topic_list:
                        yaml_path = f"{field} / {subfield} / {item['name']}"
                        f.write(f"| `{item['id']}` | **{item['name']}** | `{yaml_path}` | {item['keywords']} | {item['works_count']:,} |\n")
                    f.write("\n")

    print(f"✅ 导出完成！文件已保存至: {output_file}")


if __name__ == "__main__":
    topics_data = fetch_all_topics()
    if topics_data:
        build_markdown(topics_data)
