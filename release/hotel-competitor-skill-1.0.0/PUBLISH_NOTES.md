# 📤 发布说明

**技能名称**: hotel-competitor-skill  
**版本**: 1.0.0  
**发布日期**: 2026-03-12T10:30:41+08:00

## 快速开始

### 安装后运行

======================================
🏨 酒店竞争分析 SKILL - 环境检测
======================================

✅ Python 3.12.3
✅ Node.js v24.14.0
❌ 高德 API Key 未配置
⚠️ Scrapling 未安装（可选，用于 OTA 价格抓取）
❌ Brave API 未配置
⚠️ 飞书集成未安装（可选，用于报告分享）

======================================
📊 能力等级评估
======================================

🎯 能力等级：兜底版 (Score: 0/100)
📊 可用功能：手动数据 + 基础报告

======================================
💡 推荐配置方案
======================================

📝 当前为兜底版配置

升级到标准版（推荐）:
  1. 获取高德 API Key: https://lbs.amap.com/
  2. 运行配置向导：./scripts/setup_wizard.sh
  3. 或使用一键配置：./scripts/quick_setup.sh amap

零成本使用:
  可以直接运行基础分析功能
  python3 scripts/hotel_analysis.py --hotel '酒店名称'

======================================

### 配置标准版

1. 获取高德 API Key: https://lbs.amap.com/
2. 运行配置向导: `./scripts/setup_wizard.sh`
3. 执行分析: `python3 scripts/hotel_analysis.py --mode standard --location "经度，纬度"`

## 文档

- README.md - 完整使用指南
- docs/overview.md - 体系说明
- docs/usage_examples.md - 使用示例
- docs/scenarios.md - 实战场景

## 支持

- GitHub: https://github.com/openclaw/hotel-competitor-skill
- Email: support@hotel-skill.com
- Discord: https://discord.gg/openclaw

---

**感谢使用！** 🎉
