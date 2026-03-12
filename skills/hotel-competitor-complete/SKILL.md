---
name: hotel-competitor
description: 酒店竞争分析 SKILL - 自动搜索周边酒店，生成竞争分析报告
version: 1.1.0
author: OpenClaw Team
license: MIT
---

# 酒店竞争分析 SKILL

自动搜索周边酒店，生成竞争分析报告。

## 🚀 快速开始

### 方式 1: 从 GitHub 安装（推荐）

```bash
git clone https://github.com/chaoliuzhu65-tech/hotel-competitor-skill.git
cd hotel-competitor-skill
pip install -r requirements.txt
python3 scripts/hotel_analysis.py --hotel "你的酒店名称"
```

### 方式 2: 从 ClawHub 安装

```bash
clawhub install hotel-competitor
cd hotel-competitor
pip install -r requirements.txt
python3 scripts/hotel_analysis.py --hotel "你的酒店名称"
```

## 📊 功能特性

- ✅ 自动搜索周边酒店（1-10 公里可配置）
- ✅ 生成竞争分析报告
- ✅ 三阶能力体系（兜底/标准/进阶）
- ✅ 地图可视化
- ✅ 环境检测工具

## 🛠️ 核心脚本

| 脚本 | 功能 |
|------|------|
| `scripts/env_check.py` | 环境检测 |
| `scripts/hotel_analysis.py` | 竞争分析 |
| `scripts/deploy.sh` | 一键部署 |

## 📖 完整文档

- **GitHub**: https://github.com/chaoliuzhu65-tech/hotel-competitor-skill
- **使用指南**: README.md
- **场景示例**: docs/scenarios.md
- **API 文档**: docs/overview.md

## ⚙️ 配置

标准版和进阶版需要高德 API Key：
1. 获取：https://lbs.amap.com/
2. 配置：运行 `./scripts/setup_wizard.sh`

## 📞 支持

- GitHub Issues: https://github.com/chaoliuzhu65-tech/hotel-competitor-skill/issues
- 邮箱：support@hotel-skill.com
