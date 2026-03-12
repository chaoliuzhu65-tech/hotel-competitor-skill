# 🏨 酒店竞争分析 SKILL - 完整体系说明

**创建时间**: 2026-03-12  
**版本**: 1.0.0  
**定位**: 面向 OpenClaw 生态的酒店行业垂直 SKILL

---

## 🎯 设计理念

### 核心原则

1. **梯次递进**: 兜底版 → 标准版 → 进阶版，逐步升级
2. **开箱即用**: 一键部署，自动检测，引导配置
3. **可复用性**: 模块化设计，参数化配置，易于复制
4. **环境适应**: 适配妙搭、ArkClaw 等不同 OpenClaw 实例

### 用户旅程

```
新用户
  ↓
环境检测 → 兜底版（零成本上手）
  ↓
引导配置 → 标准版（高德 API）
  ↓
深度使用 → 进阶版（完整能力）
  ↓
集团部署 → 多酒店集群
```

---

## 📦 项目结构

```
hotel-competitor-skill/
├── README.md                    # 完整部署指南
├── docs/
│   ├── usage_examples.md        # 使用示例
│   ├── api_reference.md         # API 参考
│   └── deployment.md            # 部署指南
├── scripts/
│   ├── env_check.py             # 环境检测
│   ├── setup_wizard.sh          # 配置向导
│   ├── deploy.sh                # 一键部署
│   ├── hotel_analysis.py        # 核心分析脚本
│   ├── ota_scraper.py           # OTA 价格抓取
│   ├── review_analyzer.py       # 网评分析
│   └── visualize.py             # 数据可视化
├── config/
│   ├── basic_config.json        # 兜底版配置
│   ├── standard_config.json     # 标准版配置
│   └── advanced_config.json     # 进阶版配置
├── templates/
│   ├── competitors.xlsx         # 竞争对手模板
│   └── report_template.md       # 报告模板
└── skills/
    ├── amap-poi-search/         # 高德 POI 搜索
    └── amap-lbs-skill/          # 高德 LBS 服务
```

---

## 🎯 三阶能力体系

### 兜底版（Basic）

**目标用户**: 零预算、临时使用、网络受限

**核心能力**:
- ✅ 手动输入竞争对手
- ✅ Excel 数据导入
- ✅ 基础数据分析
- ✅ Markdown 报告生成

**无需配置**:
- ❌ 无需 API Key
- ❌ 无需安装额外依赖
- ❌ 无需网络连接

**使用示例**:
```bash
python3 scripts/hotel_analysis.py \
  --mode basic \
  --hotel "天津瑞湾开元名都酒店" \
  --competitors "酒店 A，酒店 B，酒店 C"
```

---

### 标准版（Standard）

**目标用户**: 单体酒店、区域管理、妙搭部署

**核心能力**:
- ✅ 自动搜索周边酒店
- ✅ 精准距离计算
- ✅ 基础评分对比
- ✅ 地图可视化链接
- ✅ 定期监控（半自动）

**需要配置**:
- ✅ 高德地图 API Key（免费，5000 次/日）

**使用示例**:
```bash
python3 scripts/hotel_analysis.py \
  --mode standard \
  --hotel "天津瑞湾开元名都酒店" \
  --location "117.709941,39.001039" \
  --radius 3000
```

---

### 进阶版（Advanced）

**目标用户**: 酒店集团、专业分析、ArkClaw 部署

**核心能力**:
- ✅ 标准版所有功能
- ✅ OTA 实时价格抓取（携程/美团）
- ✅ 网评详细分析（NLP+ 情感分析）
- ✅ 自定义地图可视化
- ✅ 自动监控告警
- ✅ 趋势预测

**需要配置**:
- ✅ 高德地图 API Key
- ✅ Scrapling（OTA 抓取）
- ✅ Brave API（网络搜索，可选）

**使用示例**:
```bash
python3 scripts/hotel_analysis.py \
  --mode advanced \
  --hotel "天津瑞湾开元名都酒店" \
  --fetch-ota-prices \
  --analyze-reviews \
  --generate-charts
```

---

## 🔍 环境检测与引导

### 自动检测

```bash
python3 scripts/env_check.py
```

**检测内容**:
- ✅ Python/Node.js 版本
- ✅ 高德 API Key 配置
- ✅ Scrapling 安装状态
- ✅ Brave API 配置
- ✅ 飞书集成状态

**能力评估**:
- Score ≥ 80: 进阶版
- Score ≥ 40: 标准版
- Score < 40: 兜底版

### 交互式配置向导

```bash
./scripts/setup_wizard.sh
```

**引导流程**:
1. 选择能力等级
2. 配置 API Key（如需要）
3. 安装依赖（如需要）
4. 验证配置
5. 给出下一步建议

---

## 🏢 部署方案

### 妙搭部署（单体酒店）

**特点**:
- 单点位部署
- 配置简单
- 资源占用少

**部署方式**:
```bash
./scripts/deploy.sh
# 按提示输入酒店信息
# 自动完成部署
```

**配置文件**:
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

**特点**:
- 多酒店集群
- 统一管理
- 数据汇总

**部署方式**:
```yaml
# config/arkclaw_cluster.yaml
cluster:
  name: "hotel-group"
  mode: advanced

hotels:
  - id: "hotel_001"
    name: "酒店 A"
    config: standard
  - id: "hotel_002"
    name: "酒店 B"
    config: advanced
```

**集团分析**:
```bash
python3 scripts/group_analysis.py \
  --config "config/arkclaw_cluster.yaml"
```

---

## 🔄 梯次升级路径

### 兜底版 → 标准版

**触发条件**:
- 用户需要自动搜索功能
- 用户需要地图可视化
- 用户需要更准确数据

**升级步骤**:
```bash
# 1. 获取高德 API Key
访问：https://lbs.amap.com/

# 2. 运行配置向导
./scripts/setup_wizard.sh

# 3. 验证升级
python3 scripts/env_check.py
```

**新增能力**:
- ✅ 自动搜索周边酒店
- ✅ 精准距离计算
- ✅ 地图可视化链接

---

### 标准版 → 进阶版

**触发条件**:
- 需要实时价格数据
- 需要网评深度分析
- 需要自动监控告警

**升级步骤**:
```bash
# 1. 安装 Scrapling
pip install scrapling

# 2. 配置 Brave API（可选）
export BRAVE_API_KEY=your_key

# 3. 更新配置
./scripts/setup_wizard.sh
```

**新增能力**:
- ✅ OTA 实时价格抓取
- ✅ 网评情感分析
- ✅ 自动监控告警
- ✅ 数据可视化图表

---

## 📊 典型用户场景

### 场景 1: 单体酒店总经理

**需求**: 每月了解周边竞争态势

**推荐方案**: 标准版

**使用流程**:
```
1. 部署：./scripts/deploy.sh
2. 配置：输入酒店信息 + 高德 API Key
3. 执行：python3 scripts/hotel_analysis.py --auto
4. 查看：reports/analysis.md
5. 分享：发送到管理层微信群
```

**时间成本**: 
- 首次部署：10 分钟
- 每月执行：5 分钟

---

### 场景 2: 区域运营总监（管理 10 家酒店）

**需求**: 统一管理区域内所有酒店竞争分析

**推荐方案**: 标准版 + 批量分析

**使用流程**:
```
1. 准备酒店列表：data/hotel_list.csv
2. 批量执行：python3 scripts/hotel_analysis.py --batch
3. 汇总报告：reports/region_summary.md
4. 对比分析：各酒店数据对比
```

**时间成本**:
- 首次部署：30 分钟
- 每月执行：20 分钟

---

### 场景 3: 酒店集团收益管理部

**需求**: 实时监控、价格对比、网评分析

**推荐方案**: 进阶版 + ArkClaw 集群

**使用流程**:
```
1. 部署 ArkClaw 集群
2. 配置所有酒店信息
3. 设置自动监控（每日）
4. 接收告警通知
5. 生成集团报告（每月）
```

**时间成本**:
- 首次部署：2 小时
- 日常监控：自动
- 月度报告：30 分钟

---

## 🎯 核心竞争力

### 1. 零门槛上手

- ✅ 兜底版无需任何配置
- ✅ 交互式引导
- ✅ 详细文档和示例

### 2. 灵活扩展

- ✅ 模块化设计
- ✅ 插件式架构
- ✅ 支持自定义数据源

### 3. 环境适应

- ✅ 适配不同 OpenClaw 实例
- ✅ 支持多种部署模式
- ✅ 自动检测与降级

### 4. 专业分析

- ✅ 酒店行业专用模型
- ✅ 竞争矩阵分析
- ✅ 价格策略建议
- ✅ 网评深度分析

---

## 📈 发展路线

### v1.0（当前版本）

- ✅ 三阶能力体系
- ✅ 环境检测与引导
- ✅ 妙搭/ArkClaw 部署
- ✅ 基础分析功能

### v1.1（计划中）

- 🔲 OTA 价格抓取优化
- 🔲 网评情感分析
- 🔲 数据可视化图表
- 🔲 自动监控告警

### v2.0（规划中）

- 🔲 机器学习预测
- 🔲 多平台数据整合
- 🔲 移动端支持
- 🔲 API 开放平台

---

## 📞 支持与贡献

### 文档资源

- 📖 [部署指南](README.md)
- 📖 [使用示例](docs/usage_examples.md)
- 📖 [API 参考](docs/api_reference.md)
- 📖 [常见问题](docs/faq.md)

### 联系方式

- 💬 问题反馈：GitHub Issues
- 📧 技术咨询：support@hotel-skill.com
- 👥 用户社区：Discord/微信群

### 贡献指南

欢迎贡献代码、文档、用例：

```bash
# Fork 项目
git fork https://github.com/openclaw/hotel-competitor-skill

# 创建分支
git checkout -b feature/your-feature

# 提交代码
git commit -m "Add: your feature"

# 推送并创建 PR
git push origin feature/your-feature
```

---

## 📄 License

MIT License

---

**版本**: 1.0.0  
**最后更新**: 2026-03-12  
**维护者**: OpenClaw Hotel Skill Team

*让每一家酒店都拥有专业的竞争分析能力*
