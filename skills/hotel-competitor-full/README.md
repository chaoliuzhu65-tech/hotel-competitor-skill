# 🏨 酒店竞争分析 SKILL - 完整部署指南

**版本**: 1.0.0  
**适用场景**: 单体酒店、酒店集团、管理公司  
**部署模式**: 兜底版 → 标准版 → 进阶版

---

## 📋 目录

- [快速开始](#快速开始)
- [三阶能力体系](#三阶能力体系)
- [环境检测与引导](#环境检测与引导)
- [兜底方案](#兜底方案)
- [标准方案](#标准方案)
- [进阶方案](#进阶方案)
- [妙搭/ArkClaw 部署](#妙搭 arkclaw-部署)
- [常见问题](#常见问题)

---

## 🚀 快速开始

### 一键安装（推荐）

```bash
# 克隆技能仓库
git clone https://github.com/openclaw/hotel-competitor-skill.git
cd hotel-competitor-skill

# 运行安装向导
./install.sh
```

### 自动检测与引导

```bash
# 运行环境检测
python3 scripts/env_check.py

# 根据检测结果，系统会提示你：
# 1. 当前可用能力等级
# 2. 推荐配置方案
# 3. 一键配置命令
```

### 立即使用

```bash
# 执行基础分析（无需 API Key）
python3 scripts/hotel_analysis.py --hotel "天津瑞湾开元名都酒店"

# 执行完整分析（需要配置）
python3 scripts/hotel_analysis.py --hotel "天津瑞湾开元名都酒店" --radius 5000 --api-key "your_key"
```

---

## 🎯 三阶能力体系

### 能力对比矩阵

| 功能模块 | 兜底版 | 标准版 | 进阶版 |
|---------|:---:|:---:|:---:|
| **数据源** | 手动输入/公开数据 | 高德地图 API | 高德 + 携程 + 美团 |
| **搜索范围** | 固定 3 公里 | 可配置 1-10 公里 | 可配置 + 多点位 |
| **数据量** | ~50 家 | ~200 家 | ~500 家 + |
| **价格数据** | ❌ 无 | ⚠️ 估算 | ✅ 实时抓取 |
| **网评数据** | ❌ 无 | ⚠️ 基础评分 | ✅ 详细分析 |
| **地图可视化** | ❌ 无 | ✅ 高德链接 | ✅ 自定义地图 |
| **自动报告** | ✅ 基础版 | ✅ 标准版 | ✅ 深度版 |
| **定期监控** | ❌ 手动 | ⚠️ 半自动 | ✅ 全自动 |
| **API 成本** | 免费 | ~50 元/月 | ~200 元/月 |
| **部署难度** | ⭐ | ⭐⭐ | ⭐⭐⭐ |

### 方案选择建议

| 酒店类型 | 推荐方案 | 理由 |
|---------|:-------:|------|
| **单体酒店/预算有限** | 兜底版 | 零成本，快速上手 |
| **连锁酒店/区域管理** | 标准版 | 性价比高，数据准确 |
| **酒店集团/专业分析** | 进阶版 | 数据全面，功能完整 |
| **妙搭/ArkClaw 部署** | 标准版起步 | 平衡能力与部署难度 |

---

## 🔍 环境检测与引导

### 自动检测脚本

```bash
#!/bin/bash
# scripts/env_check.py

echo "======================================"
echo "酒店竞争分析 SKILL - 环境检测"
echo "======================================"

# 检测 Python
if command -v python3 &> /dev/null; then
    echo "✅ Python3: $(python3 --version)"
else
    echo "❌ Python3: 未安装"
    MISSING_DEPS+=("python3")
fi

# 检测 Node.js
if command -v node &> /dev/null; then
    echo "✅ Node.js: $(node --version)"
else
    echo "⚠️  Node.js: 未安装（可选，用于官方高德 Skill）"
fi

# 检测高德 API Key
if [ -f "config/amap_key.json" ]; then
    echo "✅ 高德 API Key: 已配置"
    AMAP_CONFIGURED=true
else
    echo "❌ 高德 API Key: 未配置"
    AMAP_CONFIGURED=false
fi

# 检测 Scrapling
if python3 -c "import scrapling" 2>/dev/null; then
    echo "✅ Scrapling: 已安装（可用于 OTA 价格抓取）"
    SCRAPLING_INSTALLED=true
else
    echo "⚠️  Scrapling: 未安装（可选，用于 OTA 价格抓取）"
    SCRAPLING_INSTALLED=false
fi

# 检测 Brave API（用于网络搜索）
if [ -n "$BRAVE_API_KEY" ]; then
    echo "✅ Brave API: 已配置（可用于网络搜索）"
    BRAVE_CONFIGURED=true
else
    echo "❌ Brave API: 未配置"
    BRAVE_CONFIGURED=false
fi

# 计算能力等级
SCORE=0
[ "$AMAP_CONFIGURED" = true ] && SCORE=$((SCORE + 40))
[ "$SCRAPLING_INSTALLED" = true ] && SCORE=$((SCORE + 30))
[ "$BRAVE_CONFIGURED" = true ] && SCORE=$((SCORE + 30))

echo ""
echo "======================================"
echo "能力等级评估"
echo "======================================"

if [ $SCORE -ge 80 ]; then
    echo "🎯 能力等级：进阶版 (Score: $SCORE/100)"
    echo "📊 可用功能：完整数据分析 + 实时价格 + 自动监控"
    RECOMMENDED_MODE="advanced"
elif [ $SCORE -ge 40 ]; then
    echo "🎯 能力等级：标准版 (Score: $SCORE/100)"
    echo "📊 可用功能：基础数据分析 + 地图可视化"
    RECOMMENDED_MODE="standard"
else
    echo "🎯 能力等级：兜底版 (Score: $SCORE/100)"
    echo "📊 可用功能：手动数据 + 基础报告"
    RECOMMENDED_MODE="basic"
fi

echo ""
echo "======================================"
echo "推荐配置方案"
echo "======================================"

case $RECOMMENDED_MODE in
    "advanced")
        echo "✅ 当前配置已支持进阶版功能"
        echo ""
        echo "建议配置（可选优化）:"
        echo "  1. 配置携程 API（获取实时价格）"
        echo "  2. 配置美团 API（获取网评数据）"
        echo "  3. 设置定时任务（自动监控）"
        ;;
    "standard")
        echo "⚠️  当前配置支持标准版功能"
        echo ""
        echo "升级到进阶版:"
        echo "  pip install scrapling"
        echo "  export BRAVE_API_KEY=your_key"
        echo ""
        echo "配置向导:"
        echo "  ./scripts/setup_wizard.sh"
        ;;
    "basic")
        echo "📝 当前为兜底版配置"
        echo ""
        echo "升级到标准版（推荐）:"
        echo "  1. 获取高德 API Key: https://lbs.amap.com/"
        echo "  2. 运行配置向导：./scripts/setup_wizard.sh"
        echo "  3. 或使用一键配置：./scripts/quick_setup.sh amap"
        echo ""
        echo "零成本使用:"
        echo "  可以直接运行基础分析功能"
        echo "  python3 scripts/hotel_analysis.py --hotel '酒店名称'"
        ;;
esac

echo ""
echo "======================================"
```

### 交互式配置向导

```bash
#!/bin/bash
# scripts/setup_wizard.sh

echo "🎯 酒店竞争分析 SKILL - 配置向导"
echo ""

# 步骤 1: 选择能力等级
echo "请选择您希望配置的能力等级:"
echo "  1) 兜底版 (免费，手动数据)"
echo "  2) 标准版 (推荐，需要高德 API Key)"
echo "  3) 进阶版 (完整，需要多个 API)"
echo "  4) 跳过（使用当前配置）"
read -p "请输入选项 (1-4): " MODE_CHOICE

case $MODE_CHOICE in
    1)
        echo ""
        echo "✅ 已选择：兜底版"
        echo "说明：无需配置 API，使用公开数据和手动输入"
        CONFIG_MODE="basic"
        ;;
    2)
        echo ""
        echo "✅ 已选择：标准版"
        echo "需要配置：高德地图 API Key"
        CONFIG_MODE="standard"
        ;;
    3)
        echo ""
        echo "✅ 已选择：进阶版"
        echo "需要配置：高德 API + Scrapling + Brave API"
        CONFIG_MODE="advanced"
        ;;
    4)
        echo ""
        echo "⏭️  跳过配置，使用当前设置"
        exit 0
        ;;
    *)
        echo "❌ 无效选项"
        exit 1
        ;;
esac

# 步骤 2: 配置高德 API Key（标准版和进阶版）
if [ "$CONFIG_MODE" = "standard" ] || [ "$CONFIG_MODE" = "advanced" ]; then
    echo ""
    echo "📍 配置高德地图 API Key"
    echo ""
    echo "获取方式:"
    echo "  1. 访问：https://lbs.amap.com/"
    echo "  2. 注册/登录账号"
    echo "  3. 进入控制台 → 应用管理 → 创建应用"
    echo "  4. 创建 Key，选择「Web 服务」类型"
    echo "  5. 复制 Key 并粘贴到下方"
    echo ""
    read -p "请输入高德 API Key: " AMAP_KEY
    
    if [ -n "$AMAP_KEY" ]; then
        mkdir -p config
        echo "{\"webServiceKey\": \"$AMAP_KEY\"}" > config/amap_key.json
        echo "✅ 高德 API Key 已保存"
    else
        echo "⚠️  未输入 Key，将跳过高德 API 配置"
    fi
fi

# 步骤 3: 安装 Scrapling（进阶版）
if [ "$CONFIG_MODE" = "advanced" ]; then
    echo ""
    echo "🕷️  安装 Scrapling（用于 OTA 价格抓取）"
    echo ""
    read -p "是否安装 Scrapling? (y/n): " INSTALL_SCRAPLING
    
    if [ "$INSTALL_SCRAPLING" = "y" ]; then
        pip install scrapling
        echo "✅ Scrapling 已安装"
    fi
    
    echo ""
    echo "🔍 配置 Brave API（用于网络搜索）"
    echo ""
    echo "获取方式:"
    echo "  访问：https://brave.com/search/api/"
    echo ""
    read -p "是否配置 Brave API? (y/n): " CONFIG_BRAVE
    
    if [ "$CONFIG_BRAVE" = "y" ]; then
        read -p "请输入 Brave API Key: " BRAVE_KEY
        echo "export BRAVE_API_KEY=$BRAVE_KEY" >> ~/.bashrc
        echo "✅ Brave API 已配置"
    fi
fi

# 步骤 4: 验证配置
echo ""
echo "======================================"
echo "配置验证"
echo "======================================"

python3 scripts/env_check.py

echo ""
echo "======================================"
echo "🎉 配置完成！"
echo "======================================"
echo ""
echo "下一步:"
echo "  1. 运行环境检测：python3 scripts/env_check.py"
echo "  2. 执行首次分析：python3 scripts/hotel_analysis.py --hotel '您的酒店名称'"
echo "  3. 查看使用文档：cat docs/usage.md"
echo ""
```

---

## 🛡️ 兜底方案

### 适用场景

- ✅ 零预算，不想申请 API
- ✅ 临时使用，快速验证
- ✅ 网络受限，无法调用外部 API
- ✅ 数据敏感，不希望外传

### 功能清单

| 功能 | 实现方式 | 数据源 |
|------|---------|--------|
| 竞争对手列表 | 手动输入/Excel 导入 | 用户提供 |
| 基础数据分析 | Python 本地分析 | 用户提供数据 |
| 报告生成 | Markdown 模板 | 自动生成 |
| 简单可视化 | ASCII 图表 | 本地生成 |

### 使用方法

#### 方式 1: 手动输入

```bash
# 创建竞争对手列表
python3 scripts/hotel_analysis.py \
  --mode basic \
  --hotel "天津瑞湾开元名都酒店" \
  --competitors "天津瑞湾开元大酒店,今天国际酒店,全季酒店" \
  --output "reports/basic_analysis.md"
```

#### 方式 2: Excel 导入

```bash
# 准备 Excel 文件（模板见 templates/competitors.xlsx）
# 包含字段：酒店名称、地址、距离、评分、价格区间

python3 scripts/hotel_analysis.py \
  --mode basic \
  --input "data/competitors.xlsx" \
  --output "reports/basic_analysis.md"
```

#### 方式 3: 公开数据抓取

```bash
# 使用免费公开数据（无需 API Key）
python3 scripts/hotel_analysis.py \
  --mode basic \
  --hotel "天津瑞湾开元名都酒店" \
  --auto-fetch \
  --output "reports/basic_analysis.md"
```

### 兜底版报告示例

```markdown
# 酒店竞争分析报告（兜底版）

## 目标酒店
- 名称：天津瑞湾开元名都酒店
- 地址：用户提供
- 类型：五星级

## 竞争对手（手动录入）

| 酒店名称 | 距离 | 评分 | 价格 |
|---------|------|------|------|
| 天津瑞湾开元大酒店 | 50 米 | 4.0 | 400-600 |
| 今天国际酒店 | 500 米 | 4.2 | 350-500 |
| 全季酒店 | 1000 米 | 4.5 | 280-400 |

## 基础分析

- 竞争对手数量：3 家
- 平均评分：4.2 分
- 价格区间：280-600 元

## 建议

1. 关注近距离竞争对手
2. 保持服务品质优势
3. 考虑价格策略调整

---
*报告由酒店竞争分析 SKILL 生成（兜底版）*
```

### 升级引导

当用户使用兜底版时，系统会提示：

```
💡 提示：您当前使用的是兜底版

升级标准版可获得：
  ✅ 自动搜索周边酒店（无需手动录入）
  ✅ 精准距离计算
  ✅ 地图可视化链接
  ✅ 更多数据维度

一键升级：
  ./scripts/quick_setup.sh amap

或访问：https://lbs.amap.com/ 获取免费 API Key
```

---

## 📍 标准方案

### 适用场景

- ✅ 单体酒店/区域管理
- ✅ 需要准确数据
- ✅ 有少量预算（~50 元/月）
- ✅ 妙搭/ArkClaw 标准部署

### 功能清单

| 功能 | 实现方式 | 数据源 |
|------|---------|--------|
| 周边酒店搜索 | 高德地图 API | 自动抓取 |
| 距离计算 | 高德 API | 精准计算 |
| 基础评分 | 高德 API | 实时获取 |
| 地图可视化 | 高德链接 | 自动生成 |
| 报告生成 | Markdown 模板 | 自动分析 |
| 定期监控 | Cron 定时任务 | 半自动 |

### 核心配置

```json
// config/standard_config.json
{
  "mode": "standard",
  "amap": {
    "enabled": true,
    "key_source": "config/amap_key.json",
    "daily_limit": 5000,
    "retry_times": 3
  },
  "search": {
    "default_radius": 3000,
    "max_radius": 10000,
    "poi_types": ["100000"],
    "page_size": 25
  },
  "output": {
    "format": "markdown",
    "include_map_links": true,
    "auto_save": true
  }
}
```

### 使用方法

```bash
# 基础搜索（3 公里）
python3 scripts/hotel_analysis.py \
  --mode standard \
  --hotel "天津瑞湾开元名都酒店" \
  --location "117.709941,39.001039"

# 自定义搜索范围
python3 scripts/hotel_analysis.py \
  --mode standard \
  --hotel "天津瑞湾开元名都酒店" \
  --location "117.709941,39.001039" \
  --radius 5000

# 批量分析（多酒店）
python3 scripts/hotel_analysis.py \
  --mode standard \
  --input "data/hotel_list.csv" \
  --output-dir "reports/batch/"
```

### 标准版报告特性

- ✅ 自动搜索周边酒店
- ✅ 精准距离计算
- ✅ 评分对比分析
- ✅ 地图可视化链接
- ✅ 基础竞争建议

### 升级引导

```
💡 提示：您当前使用的是标准版

升级进阶版可获得：
  ✅ 实时 OTA 价格抓取（携程/美团）
  ✅ 详细网评分析（关键词/情感）
  ✅ 自动定期监控（每日/每周）
  ✅ 自定义地图可视化

一键升级：
  ./scripts/quick_setup.sh advanced

或运行：
  pip install scrapling
  export BRAVE_API_KEY=your_key
```

---

## 🚀 进阶方案

### 适用场景

- ✅ 酒店集团/专业分析
- ✅ 需要全面数据
- ✅ 有充足预算（~200 元/月）
- ✅ 专业收益管理团队

### 功能清单

| 功能 | 实现方式 | 数据源 |
|------|---------|--------|
| 周边酒店搜索 | 高德地图 API | 自动抓取 |
| OTA 价格抓取 | Scrapling | 携程/美团/飞猪 |
| 网评详细分析 | NLP + Scrapling | 多平台评论 |
| 自定义地图 | Folium/Leaflet | 可视化展示 |
| 自动监控 | Cron + 告警 | 全自动 |
| 趋势预测 | 机器学习 | 历史数据分析 |

### 核心配置

```json
// config/advanced_config.json
{
  "mode": "advanced",
  "amap": {
    "enabled": true,
    "key_source": "config/amap_key.json"
  },
  "scrapling": {
    "enabled": true,
    "mode": "stealth",
    "timeout": 60,
    "retry_times": 3
  },
  "ota": {
    "ctrip": {
      "enabled": true,
      "update_interval": 3600
    },
    "meituan": {
      "enabled": true,
      "update_interval": 3600
    },
    "fliggy": {
      "enabled": false
    }
  },
  "review": {
    "enabled": true,
    "sentiment_analysis": true,
    "keyword_extraction": true,
    "platforms": ["ctrip", "meituan", "dianping"]
  },
  "monitoring": {
    "enabled": true,
    "schedule": "0 9 * * *",
    "alert_threshold": {
      "price_change": 0.1,
      "rating_drop": 0.2
    }
  }
}
```

### 使用方法

```bash
# 完整分析（所有功能）
python3 scripts/hotel_analysis.py \
  --mode advanced \
  --hotel "天津瑞湾开元名都酒店" \
  --location "117.709941,39.001039" \
  --radius 5000 \
  --fetch-ota-prices \
  --analyze-reviews \
  --output "reports/advanced_analysis.md"

# 仅抓取 OTA 价格
python3 scripts/ota_scraper.py \
  --hotels "data/competitor_list.csv" \
  --platforms ctrip,meituan \
  --output "data/ota_prices.json"

# 网评分析
python3 scripts/review_analyzer.py \
  --hotel "天津瑞湾开元名都酒店" \
  --platforms ctrip,meituan,dianping \
  --sentiment \
  --keywords \
  --output "reports/review_analysis.md"

# 设置自动监控
python3 scripts/setup_monitoring.py \
  --schedule "daily" \
  --alert-email "manager@hotel.com" \
  --alert-wechat "webhook_url"
```

### 进阶版报告特性

- ✅ 实时 OTA 价格对比
- ✅ 网评关键词分析
- ✅ 情感分析（正面/负面）
- ✅ 自定义地图可视化
- ✅ 趋势预测图表
- ✅ 自动告警通知

---

## 🏢 妙搭/ArkClaw 部署

### 部署场景分析

| 场景 | 特点 | 推荐方案 |
|------|------|---------|
| **妙搭 - 单体酒店** | 单点位、预算有限 | 标准版 |
| **妙搭 - 区域管理** | 多酒店、统一管理 | 标准版 + 中央配置 |
| **ArkClaw - 酒店集团** | 多点位、专业团队 | 进阶版 |
| **ArkClaw - 管理公司** | 跨地域、多品牌 | 进阶版 + 定制 |

### 妙搭部署方案

#### 1. 基础镜像

```dockerfile
# Dockerfile.miaoda
FROM openclaw/base:latest

# 安装 Python 依赖
RUN pip install requests pandas openpyxl

# 安装高德 Skill
COPY skills/amap-poi-search /workspace/skills/amap-poi-search
COPY skills/amap-lbs-skill /workspace/skills/amap-lbs-skill

# 复制酒店分析脚本
COPY scripts/ /workspace/scripts/
COPY config/ /workspace/config/

# 设置工作目录
WORKDIR /workspace

# 健康检查
HEALTHCHECK --interval=30s --timeout=10s --start-period=5s --retries=3 \
  CMD python3 scripts/health_check.py
```

#### 2. 配置文件模板

```yaml
# config/miaoda_config.yaml
# 妙搭标准部署配置

deployment:
  environment: miaoda
  version: "1.0"
  mode: standard  # basic/standard/advanced

hotel:
  # 酒店信息（每个部署实例填写自己的）
  name: "${HOTEL_NAME}"
  location:
    latitude: ${HOTEL_LAT}
    longitude: ${HOTEL_LNG}
  address: "${HOTEL_ADDRESS}"

competitor_search:
  # 竞争搜索配置
  radius: 3000  # 米
  max_results: 100
  poi_types:
    - "100000"  # 住宿服务

api_keys:
  # API 配置（通过环境变量注入）
  amap: "${AMAP_KEY}"
  brave: "${BRAVE_KEY:-}"  # 可选

output:
  # 输出配置
  format: markdown
  save_local: true
  upload_to_feishu: true
  feishu_webhook: "${FEISHU_WEBHOOK:-}"

schedule:
  # 定时任务配置
  enabled: true
  cron: "0 9 1 * *"  # 每月 1 号 9 点
  timezone: "Asia/Shanghai"
```

#### 3. 一键部署脚本

```bash
#!/bin/bash
# deploy_miaoda.sh

echo "🏨 妙搭 - 酒店竞争分析 SKILL 部署"
echo ""

# 步骤 1: 收集酒店信息
read -p "请输入酒店名称：" HOTEL_NAME
read -p "请输入酒店纬度：" HOTEL_LAT
read -p "请输入酒店经度：" HOTEL_LNG
read -p "请输入酒店地址：" HOTEL_ADDRESS

# 步骤 2: 配置 API Key
echo ""
echo "📍 配置高德 API Key"
echo "  如已有 Key 请直接输入"
echo "  如无 Key 请输入 'skip' 使用兜底版"
read -p "高德 API Key: " AMAP_KEY

# 步骤 3: 生成配置文件
cat > config/deployment.yaml << EOF
deployment:
  environment: miaoda
  mode: $([ -n "$AMAP_KEY" ] && [ "$AMAP_KEY" != "skip" ] && echo "standard" || echo "basic")

hotel:
  name: "$HOTEL_NAME"
  location:
    latitude: $HOTEL_LAT
    longitude: $HOTEL_LNG
  address: "$HOTEL_ADDRESS"

api_keys:
  amap: "$AMAP_KEY"
EOF

# 步骤 4: 构建镜像
echo ""
echo "🔨 构建 Docker 镜像..."
docker build -f Dockerfile.miaoda -t hotel-skill:miaoda .

# 步骤 5: 启动容器
echo ""
echo "🚀 启动服务..."
docker run -d \
  --name hotel-competitor \
  -v $(pwd)/data:/workspace/data \
  -v $(pwd)/reports:/workspace/reports \
  -e HOTEL_NAME="$HOTEL_NAME" \
  -e HOTEL_LAT="$HOTEL_LAT" \
  -e HOTEL_LNG="$HOTEL_LNG" \
  -e AMAP_KEY="$AMAP_KEY" \
  hotel-skill:miaoda

# 步骤 6: 验证部署
echo ""
echo "⏳ 等待服务启动..."
sleep 10

docker exec hotel-competitor python3 scripts/env_check.py

echo ""
echo "======================================"
echo "🎉 部署完成！"
echo "======================================"
echo ""
echo "酒店名称：$HOTEL_NAME"
echo "能力等级：$([ -n "$AMAP_KEY" ] && [ "$AMAP_KEY" != "skip" ] && echo "标准版" || echo "兜底版")"
echo ""
echo "下一步:"
echo "  1. 查看日志：docker logs -f hotel-competitor"
echo "  2. 执行分析：docker exec hotel-competitor python3 scripts/hotel_analysis.py --auto"
echo "  3. 查看报告：ls -lh reports/"
echo ""
```

### ArkClaw 部署方案

#### 1. 集群配置

```yaml
# config/arkclaw_cluster.yaml
# ArkClaw 酒店集团部署配置

cluster:
  name: "hotel-group-analysis"
  version: "1.0"
  mode: advanced

# 多酒店配置
hotels:
  - id: "hotel_001"
    name: "天津瑞湾开元名都酒店"
    location:
      latitude: 39.001039
      longitude: 117.709941
    config: standard

  - id: "hotel_002"
    name: "北京开元名都大酒店"
    location:
      latitude: 39.9042
      longitude: 116.4074
    config: advanced

  - id: "hotel_003"
    name: "上海开元名都大酒店"
    location:
      latitude: 31.2304
      longitude: 121.4737
    config: advanced

# 中央数据仓库
data_warehouse:
  enabled: true
  type: postgresql
  connection: "${DB_CONNECTION}"

# 统一 API 管理
api_gateway:
  enabled: true
  rate_limit: 1000  # 每小时请求数
  cache_enabled: true
  cache_ttl: 3600

# 集中监控
monitoring:
  enabled: true
  dashboard: grafana
  alert_channels:
    - email
    - wechat
    - feishu
```

#### 2. 集团级分析脚本

```python
#!/usr/bin/env python3
# scripts/group_analysis.py
"""
酒店集团竞争分析
- 多酒店批量分析
- 集团级数据汇总
- 跨城市对比
"""

import json
import pandas as pd
from pathlib import Path
from datetime import datetime

class HotelGroupAnalysis:
    def __init__(self, config_path="config/arkclaw_cluster.yaml"):
        self.config = self.load_config(config_path)
        self.results = []
    
    def analyze_all_hotels(self):
        """分析所有酒店"""
        for hotel in self.config['hotels']:
            print(f"分析：{hotel['name']}")
            result = self.analyze_single_hotel(hotel)
            self.results.append(result)
        
        # 生成集团报告
        self.generate_group_report()
    
    def analyze_single_hotel(self, hotel):
        """分析单个酒店"""
        # 调用基础分析脚本
        cmd = f"""
        python3 scripts/hotel_analysis.py \\
          --mode {hotel['config']} \\
          --hotel "{hotel['name']}" \\
          --location "{hotel['location']['longitude']},{hotel['location']['latitude']}" \\
          --output "reports/{hotel['id']}_analysis.md"
        """
        # 执行...
        return result
    
    def generate_group_report(self):
        """生成集团级报告"""
        report = []
        report.append("# 酒店集团竞争分析报告")
        report.append(f"**生成时间**: {datetime.now()}")
        report.append(f"**分析酒店**: {len(self.results)} 家")
        report.append("")
        
        # 汇总数据
        report.append("## 集团整体表现")
        # ...
        
        # 城市对比
        report.append("## 城市间对比")
        # ...
        
        # 保存报告
        with open("reports/group_analysis.md", 'w') as f:
            f.write('\n'.join(report))
```

---

## ❓ 常见问题

### Q1: 没有 API Key 能用吗？

**A**: 可以！使用兜底版，无需任何 API Key：

```bash
# 兜底版使用
python3 scripts/hotel_analysis.py --mode basic --hotel "酒店名称"
```

### Q2: 高德 API Key 免费吗？

**A**: 是的！高德提供每日 5000 次免费调用：
- 申请地址：https://lbs.amap.com/
- 个人/企业均可申请
- 标准版每月约需 100-200 次调用

### Q3: 妙搭/ArkClaw 部署有什么区别？

**A**: 
- **妙搭**: 单酒店部署，配置简单，适合单体酒店
- **ArkClaw**: 多酒店集群，统一管理，适合酒店集团

### Q4: 如何升级到更高版本？

**A**: 运行配置向导即可：

```bash
# 查看当前版本
python3 scripts/env_check.py

# 升级配置
./scripts/setup_wizard.sh
```

### Q5: 数据多久更新一次？

**A**: 
- **兜底版**: 手动更新
- **标准版**: 建议每月更新
- **进阶版**: 可设置每日/每周自动更新

### Q6: 可以分析海外酒店吗？

**A**: 
- 高德 API 主要覆盖中国大陆
- 海外酒店建议使用 Google Maps API
- 可扩展支持（需额外配置）

---

## 📞 技术支持

### 文档资源

- 📖 [使用手册](docs/usage.md)
- 📖 [API 参考](docs/api_reference.md)
- 📖 [部署指南](docs/deployment.md)
- 📖 [FAQ](docs/faq.md)

### 联系方式

- 💬 问题反馈：GitHub Issues
- 📧 技术咨询：support@hotel-skill.com
- 👥 用户社区：Discord/微信群

---

**版本**: 1.0.0  
**最后更新**: 2026-03-12  
**License**: MIT

*让每一家酒店都拥有专业的竞争分析能力*
