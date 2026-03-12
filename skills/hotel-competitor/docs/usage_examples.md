# 🏨 酒店竞争分析 SKILL - 使用示例

本文档提供不同能力等级的使用示例，帮助你快速上手。

---

## 📋 目录

- [兜底版示例](#兜底版示例)
- [标准版示例](#标准版示例)
- [进阶版示例](#进阶版示例)
- [妙搭/ArkClaw 部署示例](#妙搭 arkclaw-部署示例)
- [常见问题](#常见问题)

---

## 🛡️ 兜底版示例

### 场景 1: 手动输入竞争对手

```bash
# 基础分析
python3 scripts/hotel_analysis.py \
  --mode basic \
  --hotel "天津瑞湾开元名都酒店" \
  --competitors "天津瑞湾开元大酒店，今天国际酒店，全季酒店" \
  --output "reports/basic_manual.md"
```

**输出示例**:
```markdown
# 酒店竞争分析报告（兜底版）

## 目标酒店
- 名称：天津瑞湾开元名都酒店

## 竞争对手（手动录入）
| 酒店名称 | 距离 | 评分 | 价格 |
|---------|------|------|------|
| 天津瑞湾开元大酒店 | - | - | - |
| 今天国际酒店 | - | - | - |
| 全季酒店 | - | - | - |

## 基础分析
- 竞争对手数量：3 家

---
*报告由酒店竞争分析 SKILL 生成（兜底版）*
```

### 场景 2: Excel 导入

```bash
# 准备 Excel 文件（模板见 templates/competitors.xlsx）
# 包含字段：酒店名称、地址、距离、评分、价格区间

python3 scripts/hotel_analysis.py \
  --mode basic \
  --input "data/competitors.xlsx" \
  --output "reports/basic_excel.md"
```

### 场景 3: 公开数据抓取

```bash
# 使用免费公开数据（无需 API Key）
python3 scripts/hotel_analysis.py \
  --mode basic \
  --hotel "天津瑞湾开元名都酒店" \
  --auto-fetch \
  --output "reports/basic_auto.md"
```

---

## 📍 标准版示例

### 场景 1: 基础周边搜索

```bash
# 搜索周边 3 公里酒店
python3 scripts/hotel_analysis.py \
  --mode standard \
  --hotel "天津瑞湾开元名都酒店" \
  --location "117.709941,39.001039" \
  --output "reports/standard_basic.md"
```

### 场景 2: 自定义搜索范围

```bash
# 搜索周边 5 公里酒店
python3 scripts/hotel_analysis.py \
  --mode standard \
  --hotel "天津瑞湾开元名都酒店" \
  --location "117.709941,39.001039" \
  --radius 5000 \
  --output "reports/standard_5km.md"
```

### 场景 3: 批量分析

```bash
# 准备酒店列表 CSV
# 字段：hotel_name,latitude,longitude

python3 scripts/hotel_analysis.py \
  --mode standard \
  --input "data/hotel_list.csv" \
  --output-dir "reports/batch/"
```

### 场景 4: 生成地图链接

```bash
# 生成高德地图可视化链接
python3 scripts/hotel_analysis.py \
  --mode standard \
  --hotel "天津瑞湾开元名都酒店" \
  --location "117.709941,39.001039" \
  --generate-map-links \
  --output "reports/standard_map.md"
```

**输出包含**:
```markdown
## 地图可视化

- **目标酒店**: [查看位置](https://www.amap.com/search?query=xxx)
- **周边酒店**: [查看分布](https://ditu.amap.com/search?query=酒店&longitude=xxx&latitude=xxx&range=3000)
```

---

## 🚀 进阶版示例

### 场景 1: 完整分析

```bash
# 执行所有分析功能
python3 scripts/hotel_analysis.py \
  --mode advanced \
  --hotel "天津瑞湾开元名都酒店" \
  --location "117.709941,39.001039" \
  --radius 5000 \
  --fetch-ota-prices \
  --analyze-reviews \
  --generate-charts \
  --output "reports/advanced_full.md"
```

### 场景 2: 仅抓取 OTA 价格

```bash
# 抓取携程/美团价格
python3 scripts/ota_scraper.py \
  --hotels "data/competitor_list.csv" \
  --platforms ctrip,meituan \
  --output "data/ota_prices.json" \
  --interval 3600
```

### 场景 3: 网评详细分析

```bash
# 分析多平台评论
python3 scripts/review_analyzer.py \
  --hotel "天津瑞湾开元名都酒店" \
  --platforms ctrip,meituan,dianping \
  --sentiment \
  --keywords \
  --output "reports/review_analysis.md"
```

**输出包含**:
```markdown
## 网评分析

### 情感分布
- 正面：85%
- 中性：10%
- 负面：5%

### 关键词 TOP10
1. 服务好 (32%)
2. 设施齐全 (27%)
3. 位置便利 (23%)
...

### 差评分析
主要问题:
- 价格偏高 (35%)
- 设施老化 (25%)
- 响应速度慢 (17%)
```

### 场景 4: 设置自动监控

```bash
# 设置每日监控
python3 scripts/setup_monitoring.py \
  --schedule "daily" \
  --time "09:00" \
  --alert-email "manager@hotel.com" \
  --alert-wechat "webhook_url" \
  --alert-feishu "feishu_webhook"
```

### 场景 5: 生成可视化图表

```bash
# 生成竞争分析图表
python3 scripts/visualize.py \
  --input "reports/advanced_full.md" \
  --output "charts/" \
  --types "price_comparison,rating_distribution,distance_map"
```

---

## 🏢 妙搭/ArkClaw 部署示例

### 妙搭 - 单体酒店部署

```bash
# 1. 运行部署脚本
./scripts/deploy.sh

# 2. 按提示输入酒店信息
请输入酒店名称：天津瑞湾开元名都酒店
请输入酒店纬度：39.001039
请输入酒店经度：117.709941
请输入酒店地址：滨海新区新港一号路 2527 号
高德 API Key: your_amap_key

# 3. 部署完成后执行分析
docker exec hotel-competitor python3 scripts/hotel_analysis.py --auto

# 4. 查看报告
docker exec hotel-competitor ls -lh reports/
```

### ArkClaw - 酒店集团部署

```yaml
# config/arkclaw_cluster.yaml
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

  - id: "sh_kaiyuan"
    name: "上海开元名都大酒店"
    location:
      latitude: 31.2304
      longitude: 121.4737
    config: advanced

monitoring:
  enabled: true
  schedule: "0 9 * * *"
  report_recipients:
    - "analysis@kaiyuanhotels.com"
```

```bash
# 执行集团分析
python3 scripts/group_analysis.py \
  --config "config/arkclaw_cluster.yaml" \
  --output "reports/group_analysis.md"

# 设置集团监控
python3 scripts/setup_monitoring.py \
  --config "config/arkclaw_cluster.yaml" \
  --cluster-mode
```

---

## ❓ 常见问题

### Q1: 如何查看当前能力等级？

```bash
python3 scripts/env_check.py
```

### Q2: 如何从兜底版升级到标准版？

```bash
# 运行配置向导
./scripts/setup_wizard.sh

# 或一键配置
./scripts/quick_setup.sh amap
```

### Q3: 如何修改搜索半径？

```bash
python3 scripts/hotel_analysis.py \
  --radius 5000  # 5 公里
```

### Q4: 如何导出 Excel 报告？

```bash
python3 scripts/hotel_analysis.py \
  --mode standard \
  --hotel "酒店名称" \
  --export-excel \
  --output "reports/analysis.xlsx"
```

### Q5: 如何设置中文输出？

```bash
export LANG=zh_CN.UTF-8
python3 scripts/hotel_analysis.py --locale zh_CN
```

---

## 📞 更多帮助

```bash
# 查看完整帮助
python3 scripts/hotel_analysis.py --help

# 查看示例
python3 scripts/hotel_analysis.py --examples

# 查看文档
cat docs/usage.md
```

---

**版本**: 1.0.0  
**最后更新**: 2026-03-12

*让每一家酒店都拥有专业的竞争分析能力*
