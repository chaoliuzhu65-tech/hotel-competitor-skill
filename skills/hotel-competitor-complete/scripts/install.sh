#!/bin/bash
# 酒店竞争分析 SKILL - ClawHub 安装脚本

set -e

echo "======================================"
echo "🏨 酒店竞争分析 SKILL - 安装向导"
echo "======================================"
echo ""

# 检测安装方式
if command -v clawhub &> /dev/null; then
    INSTALL_MODE="clawhub"
    echo "✅ 检测到 ClawHub CLI"
else
    INSTALL_MODE="manual"
    echo "⚠️  未检测到 ClawHub CLI，使用手动安装"
fi

echo ""
echo "======================================"
echo "📋 安装模式选择"
echo "======================================"
echo ""
echo "请选择安装模式:"
echo "  1) 快速安装（使用 ClawHub）"
echo "  2) 手动安装（下载源码）"
echo "  3) Docker 安装（容器化）"
echo ""
read -p "请输入选项 (1-3): " INSTALL_CHOICE

case $INSTALL_CHOICE in
    1)
        if [ "$INSTALL_MODE" = "clawhub" ]; then
            echo ""
            echo "📦 通过 ClawHub 安装..."
            clawhub install hotel-competitor-skill
            echo "✅ ClawHub 安装完成"
        else
            echo ""
            echo "❌ 未检测到 ClawHub CLI"
            echo "请先安装：npm install -g clawhub"
            echo "或选择其他安装方式"
            exit 1
        fi
        ;;
    2)
        echo ""
        echo "📥 下载源码..."
        
        # 检测 git
        if command -v git &> /dev/null; then
            git clone https://github.com/openclaw/hotel-competitor-skill.git
            cd hotel-competitor-skill
            echo "✅ 源码下载完成"
        else
            echo "⚠️  未检测到 git，请手动下载"
            echo "访问：https://github.com/openclaw/hotel-competitor-skill"
            exit 1
        fi
        ;;
    3)
        echo ""
        echo "🐳 Docker 安装..."
        
        if ! command -v docker &> /dev/null; then
            echo "❌ 未检测到 Docker，请先安装"
            exit 1
        fi
        
        docker pull openclaw/hotel-competitor-skill:latest
        echo "✅ Docker 镜像下载完成"
        ;;
    *)
        echo "❌ 无效选项"
        exit 1
        ;;
esac

echo ""
echo "======================================"
echo "🔧 安装后配置"
echo "======================================"
echo ""
read -p "是否运行环境检测？(y/n): " RUN_CHECK

if [ "$RUN_CHECK" = "y" ]; then
    if [ "$INSTALL_CHOICE" = "3" ]; then
        docker run --rm openclaw/hotel-competitor-skill:latest python3 scripts/env_check.py
    else
        python3 scripts/env_check.py
    fi
fi

echo ""
echo "======================================"
echo "🎉 安装完成！"
echo "======================================"
echo ""

# 根据安装方式给出下一步提示
case $INSTALL_CHOICE in
    1|2)
        echo "下一步:"
        echo "  1. 查看文档：cat README.md"
        echo "  2. 环境检测：python3 scripts/env_check.py"
        echo "  3. 配置向导：./scripts/setup_wizard.sh"
        echo "  4. 执行分析：python3 scripts/hotel_analysis.py --hotel '酒店名称'"
        ;;
    3)
        echo "下一步:"
        echo "  1. 查看文档：docker run --rm openclaw/hotel-competitor-skill cat README.md"
        echo "  2. 环境检测：docker run --rm openclaw/hotel-competitor-skill python3 scripts/env_check.py"
        echo "  3. 执行分析：docker run --rm -v \$(pwd)/reports:/workspace/reports openclaw/hotel-competitor-skill python3 scripts/hotel_analysis.py --auto"
        ;;
esac

echo ""
echo "文档:"
echo "  - 完整指南：README.md"
echo "  - 使用示例：docs/usage_examples.md"
echo "  - 场景集：docs/scenarios.md"
echo ""
echo "支持:"
echo "  - Issues: https://github.com/openclaw/hotel-competitor-skill/issues"
echo "  - Email: support@hotel-skill.com"
echo "  - Discord: https://discord.gg/openclaw"
echo ""
