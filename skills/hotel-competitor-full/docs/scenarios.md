# 🏨 酒店竞争分析 SKILL - 实战场景集

本文档收录真实使用场景，帮助你快速找到适合自己的用法。

---

## 📋 场景分类

- [单体酒店总经理](#场景 1-单体酒店总经理)
- [区域运营总监](#场景 2-区域运营总监)
- [酒店集团收益管理部](#场景 3-酒店集团收益管理部)
- [新开业酒店](#场景 4-新开业酒店)
- [淡季营销](#场景 5-淡季营销)
- [竞争对手调价应对](#场景 6-竞争对手调价应对)

---

## 场景 1: 单体酒店总经理

### 背景

张总是天津瑞湾开元名都酒店的总经理，每月需要了解周边竞争态势，向管理层汇报。

### 需求

- 每月了解周边 3 公里竞争对手
- 关注新开业酒店
- 对比价格变化
- 生成简单报告

### 使用方案：标准版

```bash
# 步骤 1: 部署（首次）
./scripts/deploy.sh
# 输入酒店信息和高德 API Key

# 步骤 2: 执行分析（每月）
python3 scripts/hotel_analysis.py \
  --mode standard \
  --hotel "天津瑞湾开元名都酒店" \
  --location "117.709941,39.001039" \
  --radius 3000 \
  --output "reports/monthly_analysis.md"

# 步骤 3: 查看报告
cat reports/monthly_analysis.md

# 步骤 4: 发送到管理层微信群
# 复制报告内容或使用飞书集成
```

### 时间成本

- 首次部署：10 分钟
- 每月执行：5 分钟

### 报告内容

- 周边酒店列表（自动搜索）
- 距离排序
- 评分对比
- 地图可视化链接
- 基础竞争建议

---

## 场景 2: 区域运营总监

### 背景

李总管理华北区 10 家开元酒店，需要统一监控各店竞争情况。

### 需求

- 批量分析 10 家酒店
- 区域数据汇总
- 城市间对比
- 统一报告格式

### 使用方案：标准版 + 批量分析

```bash
# 步骤 1: 准备酒店列表
cat > data/hotel_list.csv << EOF
hotel_name,latitude,longitude,city
天津瑞湾开元名都酒店，39.001039,117.709941，天津
北京开元名都大酒店，39.9042,116.4074，北京
石家庄开元名都大酒店，38.0428,114.5149，石家庄
...
EOF

# 步骤 2: 批量执行
python3 scripts/hotel_analysis.py \
  --mode standard \
  --input "data/hotel_list.csv" \
  --output-dir "reports/batch/" \
  --generate-summary

# 步骤 3: 查看汇总报告
cat reports/batch/region_summary.md
```

### 汇总报告内容

```markdown
# 华北区竞争分析汇总

## 整体情况
- 分析酒店：10 家
- 覆盖城市：5 个
- 竞争对手总数：380 家

## 城市对比

| 城市 | 酒店数 | 平均竞争密度 | 平均评分 |
|------|--------|-------------|---------|
| 北京 | 3 | 150 家/店 | 4.5 |
| 天津 | 2 | 98 家/店 | 4.4 |
| 石家庄 | 2 | 75 家/店 | 4.3 |

## 重点关注
- 北京竞争最激烈（150 家/店）
- 天津评分最高（4.4 分）
- 建议加强石家庄市场推广
```

### 时间成本

- 首次部署：30 分钟
- 每月执行：20 分钟

---

## 场景 3: 酒店集团收益管理部

### 背景

开元酒店集团收益管理部，需要实时监控全国 50+ 酒店价格体系。

### 需求

- 实时 OTA 价格监控
- 网评情感分析
- 自动告警
- 趋势预测

### 使用方案：进阶版 + ArkClaw 集群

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
    monitoring: daily

  - id: "bj_kaiyuan"
    name: "北京开元名都大酒店"
    location:
      latitude: 39.9042
      longitude: 116.4074
    config: advanced
    monitoring: daily

# 更多酒店...

monitoring:
  enabled: true
  schedule: "0 9 * * *"
  alert_channels:
    - email: "revenue@kaiyuanhotels.com"
    - wechat: "webhook_url"
    - feishu: "feishu_webhook"
```

```bash
# 执行集团分析
python3 scripts/group_analysis.py \
  --config "config/arkclaw_cluster.yaml" \
  --output "reports/group_analysis.md"

# 设置自动监控
python3 scripts/setup_monitoring.py \
  --config "config/arkclaw_cluster.yaml" \
  --cluster-mode
```

### 监控告警

```
【价格告警】
天津瑞湾开元名都酒店
竞争对手：天津瑞湾开元大酒店
原价：450 元 → 现价：380 元（-15%）
建议：关注是否持续降价
```

### 时间成本

- 首次部署：2 小时
- 日常监控：自动
- 月度报告：30 分钟

---

## 场景 4: 新开业酒店

### 背景

新开业的上海开元名都大酒店，需要了解周边竞争格局，制定开业价格策略。

### 需求

- 快速了解周边酒店
- 找到价格空白点
- 制定开业促销策略

### 使用方案：标准版 + 价格分析

```bash
# 步骤 1: 搜索周边酒店
python3 scripts/hotel_analysis.py \
  --mode standard \
  --hotel "上海开元名都大酒店" \
  --location "121.4737,31.2304" \
  --radius 5000 \
  --output "reports/shanghai_pre_opening.md"

# 步骤 2: 分析价格分布
python3 scripts/price_analyzer.py \
  --input "reports/shanghai_pre_opening.md" \
  --output "reports/price_analysis.md"
```

### 价格分析结果

```markdown
## 价格分布

| 价格区间 | 酒店数量 | 占比 | 代表酒店 |
|---------|---------|------|---------|
| 200-300 元 | 15 | 30% | 全季酒店 |
| 300-400 元 | 20 | 40% | 丽枫酒店 |
| 400-500 元 | 10 | 20% | 维也纳酒店 |
| 500-800 元 | 5 | 10% | 希尔顿欢朋 |

## 建议定价

- 开业促销价：350-400 元（切入 300-400 区间）
- 正常价格：450-550 元（略高于平均，强调品质）
- 周末价格：500-600 元（休闲客源价格弹性大）
```

### 时间成本

- 分析执行：10 分钟
- 策略制定：1 小时

---

## 场景 5: 淡季营销

### 背景

每年 11 月 -2 月是北方酒店淡季，需要制定促销策略。

### 需求

- 监控竞争对手促销
- 分析价格弹性
- 制定差异化策略

### 使用方案：进阶版 + 价格监控

```bash
# 步骤 1: 设置淡季监控
python3 scripts/setup_monitoring.py \
  --schedule "daily" \
  --time "10:00" \
  --alert-threshold "price_change:0.1" \
  --output "reports/low_season_monitoring.md"

# 步骤 2: 抓取 OTA 促销信息
python3 scripts/ota_scraper.py \
  --hotels "data/competitors.csv" \
  --platforms ctrip,meituan \
  --promotion-only \
  --output "data/promotions.json"

# 步骤 3: 分析促销效果
python3 scripts/promotion_analyzer.py \
  --input "data/promotions.json" \
  --output "reports/promotion_analysis.md"
```

### 促销分析结果

```markdown
## 竞争对手促销策略

| 酒店 | 促销类型 | 折扣 | 效果预估 |
|------|---------|------|---------|
| 全季酒店 | 连住优惠 | 85 折 | ⭐⭐⭐⭐ |
| 丽枫酒店 | 提前预订 | 88 折 | ⭐⭐⭐ |
| 维也纳酒店 | 会员专享 | 9 折 | ⭐⭐ |

## 建议策略

1. 推出"暖冬套餐"（住宿 + 餐饮）
2. 针对商务客：连住 3 晚 85 折
3. 针对休闲客：周末亲子套餐
4. 避免直接价格战，强调价值
```

### 时间成本

- 监控设置：10 分钟
- 每周分析：30 分钟

---

## 场景 6: 竞争对手调价应对

### 背景

周边新开业一家酒店，以低价策略抢夺客源。

### 需求

- 快速了解新竞争对手
- 评估影响
- 制定应对策略

### 使用方案：标准版 + 快速响应

```bash
# 步骤 1: 快速分析新竞争对手
python3 scripts/hotel_analysis.py \
  --mode standard \
  --hotel "天津瑞湾开元名都酒店" \
  --location "117.709941,39.001039" \
  --radius 1000 \
  --focus-new \
  --output "reports/competitor_alert.md"

# 步骤 2: 发送告警
python3 scripts/send_alert.py \
  --input "reports/competitor_alert.md" \
  --channel wechat,feishu \
  --to "management_team"
```

### 告警内容

```
【竞争告警】新开业酒店

名称：XX 国际酒店
距离：200 米
价格：280-350 元（比我们低 30%）
评分：暂无
影响评估：中等

建议应对:
1. 强调五星品质差异
2. 推出会员专享价
3. 加强协议客户维护
4. 暂不跟进价格战
```

### 时间成本

- 分析执行：5 分钟
- 策略制定：30 分钟

---

## 📊 场景对比总结

| 场景 | 推荐版本 | 执行频率 | 时间成本 | 核心价值 |
|------|---------|---------|---------|---------|
| 单体酒店总经理 | 标准版 | 每月 | 5 分钟 | 定期监控 |
| 区域运营总监 | 标准版 + 批量 | 每月 | 20 分钟 | 统一管理 |
| 酒店集团 | 进阶版 + 集群 | 每日自动 | 30 分钟/月 | 实时监控 |
| 新开业酒店 | 标准版 + 价格 | 一次性 | 1 小时 | 定价策略 |
| 淡季营销 | 进阶版 + 监控 | 每周 | 30 分钟 | 促销分析 |
| 竞争应对 | 标准版 + 告警 | 按需 | 30 分钟 | 快速响应 |

---

## 🎯 选择你的场景

根据你的角色和需求，选择最适合的使用方案：

- **单体酒店**: 场景 1
- **区域管理**: 场景 2
- **酒店集团**: 场景 3
- **新开业**: 场景 4
- **营销推广**: 场景 5
- **竞争应对**: 场景 6

---

**版本**: 1.0.0  
**最后更新**: 2026-03-12

*让每一家酒店都拥有专业的竞争分析能力*
