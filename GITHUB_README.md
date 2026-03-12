# 🏨 酒店竞争分析 SKILL

> 让每一家酒店都拥有专业的竞争分析能力

[![ClawHub](https://img.shields.io/badge/ClawHub-skill-blue)](https://clawhub.com)
[![License](https://img.shields.io/badge/license-MIT-green)](LICENSE)
[![Python](https://img.shields.io/badge/python-3.8+-blue)](https://python.org)
[![Version](https://img.shields.io/badge/version-1.0.0-orange)](https://github.com/openclaw/hotel-competitor-skill)

---

## 📋 快速导航

- [✨ 特性](#-特性)
- [🚀 快速开始](#-快速开始)
- [📊 三阶能力](#-三阶能力)
- [🏢 部署方案](#-部署方案)
- [📖 使用场景](#-使用场景)
- [📚 文档](#-文档)
- [🤝 贡献](#-贡献)

---

## ✨ 特性

### 🎯 核心优势

- **零门槛上手** - 兜底版无需任何配置，开箱即用
- **梯次递进** - 兜底版 → 标准版 → 进阶版，按需升级
- **环境适应** - 适配妙搭、ArkClaw 等不同 OpenClaw 实例
- **可复用性** - 模块化设计，其他 OpenClaw 可直接复制

### 🔍 功能亮点

- ✅ 自动搜索周边酒店（1-10 公里可配置）
- ✅ 精准距离计算和评分对比
- ✅ 地图可视化链接生成
- ✅ OTA 实时价格抓取（携程/美团）
- ✅ 网评情感分析和关键词提取
- ✅ 自动监控告警（每日/每周）
- ✅ 集团级批量分析和汇总

---

## 🚀 快速开始

### 方式 1: ClawHub 安装（推荐）

```bash
# 安装 ClawHub CLI
npm install -g clawhub

# 安装酒店竞争分析 SKILL
clawhub install hotel-competitor-skill

# 进入目录
cd hotel-competitor-skill
```

### 方式 2: 手动安装

```bash
# 克隆仓库
git clone https://github.com/openclaw/hotel-competitor-skill.git
cd hotel-competitor-skill

# 安装依赖
pip install -r requirements.txt
```

### 方式 3: Docker 安装

```bash
# 拉取镜像
docker pull openclaw/hotel-competitor-skill:latest

# 运行
docker run --rm -v $(pwd)/reports:/workspace/reports \
  openclaw/hotel-competitor-skill:latest \
  python3 scripts/hotel_analysis.py --auto
```

### 环境检测

```bash
# 运行环境检测
python3 scripts/env_check.py

# 输出示例：
# ✅ Python 3.9.0
# ✅ Node.js v16.0.0
# ❌ 高德 API Key 未配置
# 🎯 能力等级：兜底版 (Score: 0/100)
```

### 首次使用

```bash
# 兜底版 - 无需配置
python3 scripts/hotel_analysis.py \
  --mode basic \
  --hotel "天津瑞湾开元名都酒店" \
  --competitors "竞品 A，竞品 B，竞品 C" \
  --output "reports/basic_analysis.md"

# 查看报告
cat reports/basic_analysis.md
```

---

## 📊 三阶能力

### 🛡️ 兜底版（Basic）

**零成本，无需 API**

| 功能 | 说明 |
|------|------|
| 手动输入 | 手动录入竞争对手 |
| Excel 导入 | 从模板文件导入数据 |
| 基础分析 | 数量统计、简单对比 |
| 报告生成 | Markdown 格式报告 |

**适用场景**: 临时使用、预算有限、网络受限

```bash
python3 scripts/hotel_analysis.py \
  --mode basic \
  --hotel "酒店名称" \
  --competitors "竞品 A，竞品 B"
```

---

### 📍 标准版（Standard）⭐ 推荐

**高德 API（免费 5000 次/日）**

| 功能 | 说明 |
|------|------|
| 自动搜索 | 周边酒店自动抓取 |
| 精准距离 | 基于坐标精准计算 |
| 评分对比 | 实时获取评分数据 |
| 地图链接 | 高德地图可视化 |
| 定期监控 | 半自动执行 |

**适用场景**: 单体酒店、区域管理、妙搭部署

```bash
python3 scripts/hotel_analysis.py \
  --mode standard \
  --hotel "酒店名称" \
  --location "经度，纬度" \
  --radius 3000
```

**配置高德 API Key**:
```bash
./scripts/setup_wizard.sh
# 按提示输入 API Key
```

---

### 🚀 进阶版（Advanced）

**完整能力，专业分析**

| 功能 | 说明 |
|------|------|
| 标准版所有功能 | ✅ |
| OTA 价格抓取 | 携程/美团实时价格 |
| 网评分析 | NLP+ 情感分析 |
| 自定义地图 | Folium 可视化 |
| 自动监控 | 告警通知 |
| 趋势预测 | 机器学习模型 |

**适用场景**: 酒店集团、专业分析、ArkClaw 部署

```bash
python3 scripts/hotel_analysis.py \
  --mode advanced \
  --hotel "酒店名称" \
  --fetch-ota-prices \
  --analyze-reviews \
  --generate-charts
```

---

## 🏢 部署方案

### 妙搭部署（单体酒店）

```bash
# 一键部署
./scripts/deploy.sh

# 按提示输入：
# - 酒店名称
# - 经纬度
# - 高德 API Key（可选）
```

**配置文件**: `config/miaoda_config.yaml`

```yaml
deployment:
  environment: miaoda
  mode: standard

hotel:
  name: "${HOTEL_NAME}"
  location:
    latitude: ${HOTEL_LAT}
    longitude: ${HOTEL_LNG}

api_keys:
  amap: "${AMAP_KEY}"
```

---

### ArkClaw 部署（酒店集团）

**配置文件**: `config/arkclaw_cluster.yaml`

```yaml
cluster:
  name: "kaiyuan-hotels"
  mode: advanced

hotels:
  - id: "tj_ruiwan"
    name: "天津瑞湾开元名都酒店"
    location:
      latitude: 39.001039
      longitude: 117.709941
    config: standard

  - id: "bj_kaiyuan"
    name: "北京开元名都大酒店"
    location:
      latitude: 39.9042
      longitude: 116.4074
    config: advanced

monitoring:
  enabled: true
  schedule: "0 9 * * *"
```

```bash
# 执行集团分析
python3 scripts/group_analysis.py \
  --config "config/arkclaw_cluster.yaml"
```

---

## 📖 使用场景

### 场景 1: 单体酒店总经理

**需求**: 每月了解周边竞争态势

```bash
# 每月执行一次
python3 scripts/hotel_analysis.py \
  --mode standard \
  --hotel "天津瑞湾开元名都酒店" \
  --location "117.709941,39.001039" \
  --radius 3000
```

**时间成本**: 首次 10 分钟，每月 5 分钟

---

### 场景 2: 区域运营总监

**需求**: 统一管理 10 家酒店

```bash
# 准备酒店列表
cat > data/hotel_list.csv << EOF
hotel_name,latitude,longitude
酒店 A,39.001,117.709
酒店 B,39.904,116.407
...
EOF

# 批量分析
python3 scripts/hotel_analysis.py \
  --mode standard \
  --input "data/hotel_list.csv" \
  --output-dir "reports/batch/"
```

**时间成本**: 首次 30 分钟，每月 20 分钟

---

### 场景 3: 酒店集团收益管理部

**需求**: 实时监控全国 50+ 酒店

```bash
# 设置自动监控
python3 scripts/setup_monitoring.py \
  --config "config/arkclaw_cluster.yaml" \
  --cluster-mode
```

**时间成本**: 首次 2 小时，日常自动

---

### 更多场景

详见 [docs/scenarios.md](docs/scenarios.md)

- 场景 4: 新开业酒店 - 定价策略
- 场景 5: 淡季营销 - 促销分析
- 场景 6: 竞争应对 - 快速响应

---

## 📚 文档

| 文档 | 说明 |
|------|------|
| [README.md](README.md) | 本文件，快速开始 |
| [docs/overview.md](docs/overview.md) | 完整体系说明 |
| [docs/usage_examples.md](docs/usage_examples.md) | 详细使用示例 |
| [docs/scenarios.md](docs/scenarios.md) | 6 大实战场景 |
| [docs/video_script.md](docs/video_script.md) | 视频教程脚本 |
| [docs/api_reference.md](docs/api_reference.md) | API 参考文档 |
| [docs/faq.md](docs/faq.md) | 常见问题 |

---

## 🔧 配置参考

### 环境变量

```bash
# 高德 API Key（标准版/进阶版）
export AMAP_KEY="your_amap_key"

# Brave API（进阶版，可选）
export BRAVE_API_KEY="your_brave_key"
```

### 配置文件

```json
// config/standard_config.json
{
  "mode": "standard",
  "amap": {
    "enabled": true,
    "key_source": "config/amap_key.json",
    "daily_limit": 5000
  },
  "search": {
    "default_radius": 3000,
    "max_radius": 10000
  }
}
```

---

## 🤝 贡献

### 开发环境

```bash
# Fork 项目
git fork https://github.com/openclaw/hotel-competitor-skill

# 克隆到本地
git clone https://github.com/YOUR_USERNAME/hotel-competitor-skill.git

# 创建分支
git checkout -b feature/your-feature

# 安装开发依赖
pip install -r requirements-dev.txt
```

### 提交代码

```bash
# 提交更改
git commit -m "Add: your feature"

# 推送
git push origin feature/your-feature

# 创建 Pull Request
```

### 贡献类型

- 🐛 Bug 修复
- ✨ 新功能
- 📖 文档改进
- 🎨 代码优化
- 🧪 测试用例

---

## 📞 支持

### 联系方式

- 📧 Email: support@hotel-skill.com
- 💬 Discord: https://discord.gg/openclaw
- 🐛 Issues: https://github.com/openclaw/hotel-competitor-skill/issues

### 社区

- 👥 用户微信群（扫码加入）
- 📢 定期线上分享
- 📝 最佳实践征集

---

## 📄 License

MIT License - 详见 [LICENSE](LICENSE) 文件

---

## 🌟 Star History

[![Star History Chart](https://api.star-history.com/svg?repos=openclaw/hotel-competitor-skill&type=Date)](https://star-history.com/#openclaw/hotel-competitor-skill&Date)

---

## 🙏 致谢

感谢以下开源项目：

- [高德地图 API](https://lbs.amap.com/)
- [OpenClaw](https://github.com/openclaw/openclaw)
- [Scrapling](https://github.com/scrapling/scrapling)
- [Pandas](https://pandas.pydata.org/)

---

<div align="center">

**让每一家酒店都拥有专业的竞争分析能力**

Made with ❤️ by OpenClaw Hotel Skill Team

</div>
