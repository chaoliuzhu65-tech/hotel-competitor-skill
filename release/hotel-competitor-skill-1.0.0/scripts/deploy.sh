#!/bin/bash
# 酒店竞争分析 SKILL - 妙搭/ArkClaw 一键部署脚本

set -e

echo "======================================"
echo "🏨 酒店竞争分析 SKILL - 一键部署"
echo "======================================"
echo ""

# 检测部署环境
if command -v docker &> /dev/null; then
    DEPLOY_MODE="docker"
    echo "✅ 检测到 Docker，使用容器化部署"
elif command -v python3 &> /dev/null; then
    DEPLOY_MODE="native"
    echo "✅ 检测到 Python3，使用原生部署"
else
    echo "❌ 未找到 Docker 或 Python3，请先安装依赖"
    exit 1
fi

echo ""
echo "======================================"
echo "📋 部署信息收集"
echo "======================================"
echo ""

# 收集酒店信息
read -p "请输入酒店名称：" HOTEL_NAME
read -p "请输入酒店纬度（如 39.001039）：" HOTEL_LAT
read -p "请输入酒店经度（如 117.709941）：" HOTEL_LNG
read -p "请输入酒店地址：" HOTEL_ADDRESS

echo ""
echo "📍 配置高德 API Key"
echo "  获取地址：https://lbs.amap.com/"
echo "  如无 Key 请输入 'skip' 使用兜底版"
read -p "高德 API Key: " AMAP_KEY

# 确定能力等级
if [ -n "$AMAP_KEY" ] && [ "$AMAP_KEY" != "skip" ]; then
    CAPABILITY_MODE="standard"
    echo ""
    echo "✅ 已配置高德 API，使用标准版"
else
    CAPABILITY_MODE="basic"
    echo ""
    echo "⚠️  未配置高德 API，使用兜底版"
fi

echo ""
echo "======================================"
echo "🔧 开始部署"
echo "======================================"
echo ""

# 创建配置目录
mkdir -p config data reports

# 生成配置文件
cat > config/deployment.yaml << EOF
# 酒店竞争分析 SKILL - 部署配置
# 生成时间：$(date -Iseconds)

deployment:
  environment: ${DEPLOY_MODE}
  version: "1.0"
  mode: ${CAPABILITY_MODE}

hotel:
  name: "${HOTEL_NAME}"
  location:
    latitude: ${HOTEL_LAT}
    longitude: ${HOTEL_LNG}
  address: "${HOTEL_ADDRESS}"

api_keys:
  amap: "${AMAP_KEY}"

output:
  format: markdown
  save_local: true
  upload_to_feishu: false

schedule:
  enabled: false
  cron: "0 9 1 * *"
  timezone: "Asia/Shanghai"
EOF

echo "✅ 配置文件已生成：config/deployment.yaml"

# 根据部署模式执行不同操作
if [ "$DEPLOY_MODE" = "docker" ]; then
    echo ""
    echo "🐳 构建 Docker 镜像..."
    
    # 创建 Dockerfile
    cat > Dockerfile << 'EOF'
FROM python:3.9-slim

WORKDIR /workspace

# 安装依赖
RUN pip install requests pandas openpyxl pyyaml

# 复制脚本
COPY scripts/ /workspace/scripts/
COPY config/ /workspace/config/

# 设置环境变量
ENV PYTHONUNBUFFERED=1

# 健康检查
HEALTHCHECK --interval=30s --timeout=10s --start-period=5s --retries=3 \
  CMD python3 /workspace/scripts/env_check.py

CMD ["python3", "/workspace/scripts/hotel_analysis.py", "--auto"]
EOF
    
    docker build -t hotel-skill:${CAPABILITY_MODE} .
    
    echo ""
    echo "🚀 启动容器..."
    
    docker run -d \
      --name hotel-competitor \
      -v $(pwd)/data:/workspace/data \
      -v $(pwd)/reports:/workspace/reports \
      -e HOTEL_NAME="${HOTEL_NAME}" \
      -e HOTEL_LAT="${HOTEL_LAT}" \
      -e HOTEL_LNG="${HOTEL_LNG}" \
      -e AMAP_KEY="${AMAP_KEY}" \
      hotel-skill:${CAPABILITY_MODE}
    
    echo "✅ Docker 容器已启动"
    
else
    echo ""
    echo "📦 安装 Python 依赖..."
    pip install requests pandas openpyxl pyyaml
    
    echo "✅ 依赖已安装"
fi

# 验证部署
echo ""
echo "⏳ 验证部署..."
sleep 5

if [ "$DEPLOY_MODE" = "docker" ]; then
    docker exec hotel-competitor python3 /workspace/scripts/env_check.py
else
    python3 scripts/env_check.py
fi

echo ""
echo "======================================"
echo "🎉 部署完成！"
echo "======================================"
echo ""
echo "部署信息:"
echo "  酒店名称：${HOTEL_NAME}"
echo "  部署模式：${DEPLOY_MODE}"
echo "  能力等级：${CAPABILITY_MODE}"
echo ""
echo "下一步:"

if [ "$DEPLOY_MODE" = "docker" ]; then
    echo "  1. 查看日志：docker logs -f hotel-competitor"
    echo "  2. 执行分析：docker exec hotel-competitor python3 scripts/hotel_analysis.py --auto"
    echo "  3. 查看报告：ls -lh reports/"
else
    echo "  1. 执行分析：python3 scripts/hotel_analysis.py --auto"
    echo "  2. 查看报告：ls -lh reports/"
fi

echo ""
echo "升级提示:"
if [ "$CAPABILITY_MODE" = "basic" ]; then
    echo "  💡 当前为兜底版，升级标准版可获得自动搜索和地图可视化功能"
    echo "  升级命令：./scripts/setup_wizard.sh"
fi

echo ""
