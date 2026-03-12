---
name: hotel-competitor-pro
description: 酒店竞争分析 SKILL - 专业版（完整文档和工具）
version: 1.0.0
author: OpenClaw Team
license: MIT
---

# 酒店竞争分析 SKILL - 专业版

自动搜索周边酒店，生成竞争分析报告。

## 使用方法

```bash
# 环境检测
python3 scripts/env_check.py

# 运行分析（兜底版）
python3 scripts/hotel_analysis.py --hotel "你的酒店名称"

# 标准版（需要高德 API）
python3 scripts/hotel_analysis.py --mode standard --location "经度，纬度"
```

## 功能

- 自动搜索周边酒店（1-10 公里可配置）
- 生成竞争分析报告
- 三阶能力体系（兜底/标准/进阶）

## 配置

标准版和进阶版需要高德 API Key：
1. 获取：https://lbs.amap.com/
2. 运行：`./scripts/setup_wizard.sh`

## 文档

- README.md - 完整使用指南
- docs/ - 详细文档

## 支持

GitHub: https://github.com/openclaw/hotel-competitor-skill
