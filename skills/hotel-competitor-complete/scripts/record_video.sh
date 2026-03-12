#!/bin/bash
# 演示视频录制脚本 - 5 分钟精简版

set -e

echo "======================================"
echo "🎬 酒店竞争分析 SKILL - 演示视频录制"
echo "======================================"
echo ""

# 检查录制工具
if command -v obs &> /dev/null; then
    RECORDER="obs"
    echo "✅ 检测到 OBS Studio"
elif command -v ffmpeg &> /dev/null; then
    RECORDER="ffmpeg"
    echo "✅ 检测到 FFmpeg"
else
    echo "⚠️  未检测到录制工具，请安装 OBS Studio 或 FFmpeg"
    echo "安装 OBS: https://obsproject.com/"
    exit 1
fi

# 创建录制目录
mkdir -p videos/raw
mkdir -p videos/output

echo ""
echo "======================================"
echo "📹 录制准备"
echo "======================================"
echo ""
echo "请准备以下内容:"
echo "  1. 干净的桌面背景"
echo "  2. 关闭无关通知"
echo "  3. 调整终端字体大小（建议 16-18px）"
echo "  4. 准备麦克风"
echo ""
read -p "准备就绪后按回车开始..."

# 录制参数
RESOLUTION="1920x1080"
FPS="30"
AUDIO_DEVICE="default"

echo ""
echo "======================================"
echo "🎬 开始录制"
echo "======================================"
echo ""

# 场景 1: 环境检测 (0:50-1:10)
echo "📹 场景 1: 环境检测演示"
echo "命令：python3 scripts/env_check.py"
echo "提示：清晰展示输出结果，停留 3 秒"
echo ""
read -p "按回车开始录制场景 1..."

if [ "$RECORDER" = "obs" ]; then
    # OBS 录制（需要手动控制）
    echo "🔴 OBS 录制已启动，请开始演示..."
    echo "演示完成后，在 OBS 中点击'停止录制'"
    read -p "按回车继续下一个场景..."
else
    # FFmpeg 自动录制（30 秒）
    ffmpeg -f x11grab -video_size $RESOLUTION -framerate $FPS -i :0.0 \
           -f pulse -i default \
           -t 30 \
           -c:v libx264 -preset ultrafast -crf 23 \
           -c:a aac -b:a 128k \
           videos/raw/scene1_env_check.mp4
fi

# 场景 2: 兜底版分析 (1:10-2:00)
echo ""
echo "📹 场景 2: 兜底版分析演示"
echo "命令：python3 scripts/hotel_analysis.py --mode basic --hotel 'xxx' --competitors 'xxx'"
echo "提示：展示完整命令和报告生成"
echo ""
read -p "按回车开始录制场景 2..."

if [ "$RECORDER" = "obs" ]; then
    echo "🔴 OBS 录制已启动，请开始演示..."
    read -p "按回车继续下一个场景..."
else
    ffmpeg -f x11grab -video_size $RESOLUTION -framerate $FPS -i :0.0 \
           -f pulse -i default \
           -t 50 \
           -c:v libx264 -preset ultrafast -crf 23 \
           -c:a aac -b:a 128k \
           videos/raw/scene2_basic_analysis.mp4
fi

# 场景 3: 标准版演示 (2:00-3:00)
echo ""
echo "📹 场景 3: 标准版演示"
echo "命令：python3 scripts/hotel_analysis.py --mode standard --location 'xxx,xxx'"
echo "提示：展示地图链接打开过程"
echo ""
read -p "按回车开始录制场景 3..."

if [ "$RECORDER" = "obs" ]; then
    echo "🔴 OBS 录制已启动，请开始演示..."
    read -p "按回车继续下一个场景..."
else
    ffmpeg -f x11grab -video_size $RESOLUTION -framerate $FPS -i :0.0 \
           -f pulse -i default \
           -t 60 \
           -c:v libx264 -preset ultrafast -crf 23 \
           -c:a aac -b:a 128k \
           videos/raw/scene3_standard.mp4
fi

# 场景 4: 部署演示 (4:00-4:40)
echo ""
echo "📹 场景 4: 部署演示"
echo "命令：./scripts/deploy.sh"
echo "提示：展示交互式配置过程"
echo ""
read -p "按回车开始录制场景 4..."

if [ "$RECORDER" = "obs" ]; then
    echo "🔴 OBS 录制已启动，请开始演示..."
    read -p "按回车完成录制..."
else
    ffmpeg -f x11grab -video_size $RESOLUTION -framerate $FPS -i :0.0 \
           -f pulse -i default \
           -t 40 \
           -c:v libx264 -preset ultrafast -crf 23 \
           -c:a aac -b:a 128k \
           videos/raw/scene4_deploy.mp4
fi

echo ""
echo "======================================"
echo "✅ 录制完成！"
echo "======================================"
echo ""
echo "原始视频位置:"
ls -lh videos/raw/
echo ""
echo "下一步:"
echo "  1. 导入剪辑软件（Premiere/DaVinci/剪映）"
echo "  2. 添加转场效果"
echo "  3. 添加字幕"
echo "  4. 添加背景音乐"
echo "  5. 导出最终视频"
echo ""
echo "详细剪辑指南：docs/VIDEO_EDITING.md"
echo ""
