---
name: hotel-competitor-full
description: 酒店竞争分析 SKILL - 完整版（含完整文档和工具）
version: 1.1.0
author: OpenClaw Team
license: MIT
homepage: https://github.com/openclaw/hotel-competitor-skill
tags:
  - hotel
  - competitor-analysis
  - openclaw
  - business
  - full-version
---

# 酒店竞争分析 SKILL - 完整版

让每一家酒店都拥有专业的竞争分析能力

## 快速开始

```bash
# 环境检测
python3 scripts/env_check.py

# 运行分析（兜底版）
python3 scripts/hotel_analysis.py --hotel "你的酒店名称"

# 标准版（需要高德 API）
python3 scripts/hotel_analysis.py --mode standard --location "经度，纬度"
```

## 功能特性

- 🎯 **三阶能力体系**: 兜底版→标准版→进阶版
- 🔍 **自动搜索**: 周边酒店自动抓取（1-10 公里可配置）
- 📊 **数据分析**: 评分对比、价格分析、竞争格局
- 🗺️ **地图可视化**: 高德地图链接生成
- 📈 **监控告警**: 定期监控、自动告警
- 🏢 **多场景**: 单体酒店/区域管理/酒店集团

## 完整文档

- README.md - 完整使用指南（24KB）
- docs/overview.md - 体系说明
- docs/usage_examples.md - 使用示例
- docs/scenarios.md - 6 大实战场景
- docs/video_script.md - 视频教程脚本

## 工具脚本

- env_check.py - 环境检测
- hotel_analysis.py - 核心分析
- deploy.sh - 一键部署
- install.sh - ClawHub 安装
- setup_wizard.sh - 配置向导

## 配置

标准版和进阶版需要高德 API Key：
1. 获取：https://lbs.amap.com/
2. 运行：`./scripts/setup_wizard.sh`

## 使用场景

1. **单体酒店总经理** - 月度竞争监控
2. **区域运营总监** - 批量分析多家酒店
3. **酒店集团** - 实时监控全国酒店
4. **新开业酒店** - 制定价格策略
5. **淡季营销** - 监控竞争对手促销
6. **竞争应对** - 快速响应新对手

## 支持

- GitHub: https://github.com/openclaw/hotel-competitor-skill
- 文档：查看 README.md
