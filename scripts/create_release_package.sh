#!/bin/bash
# 创建 ClawHub 发布包脚本

set -e

echo "======================================"
echo "📦 创建 ClawHub 发布包"
echo "======================================"
echo ""

# 配置
VERSION="1.0.0"
SKILL_NAME="hotel-competitor-skill"
RELEASE_DIR="release"
PACKAGE_NAME="${SKILL_NAME}-${VERSION}"

# 进入项目目录
cd "$(dirname "$0")/.."
PROJECT_ROOT=$(pwd)

echo "项目根目录：$PROJECT_ROOT"
echo "发布版本：$VERSION"
echo ""

# 创建发布目录
mkdir -p "$RELEASE_DIR"
echo "✅ 发布目录已创建：$RELEASE_DIR"

# 清理旧包
if [ -d "$RELEASE_DIR/$PACKAGE_NAME" ]; then
    echo "🗑️  清理旧版本..."
    rm -rf "$RELEASE_DIR/$PACKAGE_NAME"
fi

# 创建发布包目录结构
echo "📁 创建发布包结构..."
mkdir -p "$RELEASE_DIR/$PACKAGE_NAME/docs"
mkdir -p "$RELEASE_DIR/$PACKAGE_NAME/scripts"
mkdir -p "$RELEASE_DIR/$PACKAGE_NAME/skills"
mkdir -p "$RELEASE_DIR/$PACKAGE_NAME/config"

# 复制必需文件
echo "📋 复制必需文件..."

# 根目录文件
cp README.md "$RELEASE_DIR/$PACKAGE_NAME/"
cp clawhub.json "$RELEASE_DIR/$PACKAGE_NAME/"
cp LICENSE "$RELEASE_DIR/$PACKAGE_NAME/"
cp requirements.txt "$RELEASE_DIR/$PACKAGE_NAME/"
cp .gitignore "$RELEASE_DIR/$PACKAGE_NAME/"

# 文档目录（只复制必需文档）
cp docs/overview.md "$RELEASE_DIR/$PACKAGE_NAME/docs/"
cp docs/usage_examples.md "$RELEASE_DIR/$PACKAGE_NAME/docs/"
cp docs/scenarios.md "$RELEASE_DIR/$PACKAGE_NAME/docs/"

# 脚本目录
cp scripts/env_check.py "$RELEASE_DIR/$PACKAGE_NAME/scripts/"
cp scripts/hotel_analysis.py "$RELEASE_DIR/$PACKAGE_NAME/scripts/"
cp scripts/deploy.sh "$RELEASE_DIR/$PACKAGE_NAME/scripts/"
cp scripts/install.sh "$RELEASE_DIR/$PACKAGE_NAME/scripts/"

# 设置脚本可执行权限
chmod +x "$RELEASE_DIR/$PACKAGE_NAME/scripts/"*.sh

# 复制子技能目录（如果存在）
if [ -d "skills/amap-poi-search" ]; then
    cp -r skills/amap-poi-search "$RELEASE_DIR/$PACKAGE_NAME/skills/"
    echo "✅ 已复制 amap-poi-search 技能"
fi

if [ -d "skills/amap-lbs-skill" ]; then
    cp -r skills/amap-lbs-skill "$RELEASE_DIR/$PACKAGE_NAME/skills/"
    echo "✅ 已复制 amap-lbs-skill 技能"
fi

# 复制配置模板
if [ -f "config/miaoda_config.yaml" ]; then
    cp config/miaoda_config.yaml "$RELEASE_DIR/$PACKAGE_NAME/config/"
fi

if [ -f "config/arkclaw_cluster.yaml" ]; then
    cp config/arkclaw_cluster.yaml "$RELEASE_DIR/$PACKAGE_NAME/config/"
fi

# 创建发布说明文件
cat > "$RELEASE_DIR/$PACKAGE_NAME/PUBLISH_NOTES.md" << EOF
# 📤 发布说明

**技能名称**: $SKILL_NAME  
**版本**: $VERSION  
**发布日期**: $(date -Iseconds)

## 快速开始

### 安装后运行

```bash
# 环境检测
python3 scripts/env_check.py

# 运行分析（兜底版）
python3 scripts/hotel_analysis.py \\
  --mode basic \\
  --hotel "你的酒店名称" \\
  --competitors "竞品 A，竞品 B"

# 查看报告
cat reports/basic_analysis.md
```

### 配置标准版

1. 获取高德 API Key: https://lbs.amap.com/
2. 运行配置向导: \`./scripts/setup_wizard.sh\`
3. 执行分析: \`python3 scripts/hotel_analysis.py --mode standard --location "经度，纬度"\`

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
EOF

echo "✅ 发布说明已创建"

# 创建检查清单
cat > "$RELEASE_DIR/$PACKAGE_NAME/CHECKLIST.md" << EOF
# ✅ 发布前检查清单

## 文件检查
- [ ] README.md 存在
- [ ] clawhub.json 存在且格式正确
- [ ] LICENSE 存在
- [ ] requirements.txt 存在
- [ ] docs/overview.md 存在
- [ ] docs/usage_examples.md 存在

## 功能检查
- [ ] env_check.py 可运行
- [ ] hotel_analysis.py 可运行
- [ ] 兜底版测试通过
- [ ] 报告生成正常

## 配置检查
- [ ] version 是有效 semver (1.0.0)
- [ ] description 字段存在
- [ ] keywords 数组存在
- [ ] categories 数组存在

## 发布步骤
1. 登录 ClawHub: \`clawhub login\`
2. 验证登录：\`clawhub whoami\`
3. 发布技能：\`clawhub publish .\`
4. 验证发布：\`clawhub search hotel\`

---

**祝发布顺利！**
EOF

echo "✅ 检查清单已创建"

# 打包
echo "📦 打包发布包..."
cd "$RELEASE_DIR"
tar -czf "${PACKAGE_NAME}.tar.gz" "$PACKAGE_NAME"
cd ..

echo ""
echo "======================================"
echo "✅ 发布包创建完成！"
echo "======================================"
echo ""
echo "发布包位置:"
echo "  $RELEASE_DIR/${PACKAGE_NAME}.tar.gz"
echo ""
echo "发布包内容:"
ls -lh "$RELEASE_DIR/${PACKAGE_NAME}.tar.gz"
echo ""
echo "包内文件:"
tar -tzf "$RELEASE_DIR/${PACKAGE_NAME}.tar.gz" | tail -20
echo ""
echo "======================================"
echo "📤 下一步：发布到 ClawHub"
echo "======================================"
echo ""
echo "方式 1: 通过网站发布（推荐）"
echo "  1. 访问：https://clawhub.com"
echo "  2. 登录账号"
echo "  3. 进入创作者中心"
echo "  4. 上传：$RELEASE_DIR/${PACKAGE_NAME}.tar.gz"
echo "  5. 填写信息并提交"
echo ""
echo "方式 2: 通过 CLI 发布"
echo "  1. 登录：clawhub login"
echo "  2. 发布：clawhub publish ."
echo "  3. 验证：clawhub search hotel"
echo ""
echo "详细指南：docs/CLAWHUB_MANUAL_PUBLISH.md"
echo ""
