---
name: hotel-competitor
description: 酒店竞争分析 SKILL - 三阶能力体系，自动搜索周边酒店，生成竞争分析报告
version: 1.0.0
author: OpenClaw Hotel Skill Team
license: MIT
homepage: https://github.com/openclaw/hotel-competitor-skill
tags:
  - hotel
  - competitor-analysis
  - openclaw
  - business
---

# 酒店竞争分析 SKILL

让每一家酒店都拥有专业的竞争分析能力

## 快速开始

```bash
# 环境检测
python3 scripts/env_check.py

# 运行分析（兜底版）
python3 scripts/hotel_analysis.py --hotel "你的酒店名称" --competitors "竞品 A，竞品 B"

# 查看报告
cat reports/basic_analysis.md
```

## 功能

- 🎯 三阶能力体系（兜底/标准/进阶）
- 🔍 自动搜索周边酒店（1-10 公里）
- 📊 竞争数据分析
- 🗺️ 地图可视化
- 📈 监控告警

## 配置

标准版和进阶版需要高德 API Key：
1. 获取：https://lbs.amap.com/
2. 运行：`./scripts/setup_wizard.sh`

## 文档

- README.md - 完整指南
- docs/ - 详细文档

## 支持

GitHub: https://github.com/openclaw/hotel-competitor-skill
