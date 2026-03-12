---
name: hotel-competitor
description: 酒店竞争分析 SKILL - 三阶能力体系（兜底/标准/进阶），自动搜索周边酒店，生成竞争分析报告
version: 1.0.0
author: OpenClaw Hotel Skill Team
license: MIT
metadata:
  openclaw:
    requires:
      bins: ["python3"]
      env: ["AMAP_KEY"]
    emoji: "🏨"
    homepage: "https://github.com/openclaw/hotel-competitor-skill"
---

# 酒店竞争分析 SKILL

让每一家酒店都拥有专业的竞争分析能力

## 功能特性

- 🎯 **三阶能力体系**: 兜底版→标准版→进阶版
- 🔍 **自动搜索**: 周边酒店自动抓取（1-10 公里可配置）
- 📊 **数据分析**: 评分对比、价格分析、竞争格局
- 🗺️ **地图可视化**: 高德地图链接生成
- 📈 **监控告警**: 定期监控、自动告警
- 🏢 **多场景**: 单体酒店/区域管理/酒店集团

## 使用方法

### 兜底版（无需配置）

```bash
python3 scripts/hotel_analysis.py \
  --mode basic \
  --hotel "天津瑞湾开元名都酒店" \
  --competitors "竞品 A，竞品 B，竞品 C"
```

### 标准版（需要高德 API）

```bash
python3 scripts/hotel_analysis.py \
  --mode standard \
  --hotel "酒店名称" \
  --location "经度，纬度" \
  --radius 3000
```

### 进阶版（完整功能）

```bash
python3 scripts/hotel_analysis.py \
  --mode advanced \
  --fetch-ota-prices \
  --analyze-reviews
```

## 安装后

1. **环境检测**: `python3 scripts/env_check.py`
2. **运行分析**: `python3 scripts/hotel_analysis.py --hotel "你的酒店"`
3. **查看报告**: `cat reports/basic_analysis.md`

## 配置

### 高德 API Key（标准版/进阶版）

1. 获取：https://lbs.amap.com/
2. 配置：`./scripts/setup_wizard.sh`
3. 或设置环境变量：`export AMAP_KEY="your_key"`

## 文档

- README.md - 完整使用指南
- docs/overview.md - 体系说明
- docs/usage_examples.md - 使用示例
- docs/scenarios.md - 6 大实战场景

## 支持

- GitHub: https://github.com/openclaw/hotel-competitor-skill
- Email: support@hotel-skill.com
- Discord: https://discord.gg/openclaw
