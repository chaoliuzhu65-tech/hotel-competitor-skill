#!/bin/bash
# 一键发布工具 - GitHub + ClawHub
# 用法：./scripts/one-click-publish.sh

set -e

echo "======================================"
echo "🚀 一键发布工具 - GitHub + ClawHub"
echo "======================================"
echo ""

# 配置
SKILL_NAME="hotel-competitor"
GITHUB_REPO="chaoliuzhu65-tech/hotel-competitor-skill"
CLAWHUB_SKILL_NAME="hotel-competitor"
VERSION="1.0.0"

# 颜色
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# 检查 Git
if ! command -v git &> /dev/null; then
    echo -e "${RED}❌ 未检测到 git，请先安装${NC}"
    exit 1
fi

# 检查 GitHub 凭证
echo "📋 步骤 1: 检查 GitHub 配置..."
if git config --global credential.helper &> /dev/null; then
    echo -e "${GREEN}✅ Git 凭证已配置${NC}"
else
    echo -e "${YELLOW}⚠️  Git 凭证未配置，推送时可能需要输入密码${NC}"
fi

# 创建 ClawHub 包
echo ""
echo "📦 步骤 2: 创建 ClawHub 技能包..."
SKILL_DIR="skills/${SKILL_NAME}-clawhub-ready"
mkdir -p "$SKILL_DIR"

# 生成 SKILL.md
cat > "${SKILL_DIR}/SKILL.md" << EOF
---
name: ${SKILL_NAME}
description: 酒店竞争分析 SKILL - 自动搜索周边酒店，生成竞争分析报告
version: ${VERSION}
author: OpenClaw Team
license: MIT-0
---

# ${SKILL_NAME}

自动搜索周边酒店，生成竞争分析报告。

## 🚀 快速使用

### 从 GitHub 获取完整代码

\`\`\`bash
git clone https://github.com/${GITHUB_REPO}.git
cd ${SKILL_NAME}
pip install -r requirements.txt
python3 scripts/hotel_analysis.py --hotel "你的酒店名称"
\`\`\`

## 📊 功能特性

- ✅ 自动搜索周边酒店（1-10 公里可配置）
- ✅ 生成竞争分析报告
- ✅ 三阶能力体系（兜底/标准/进阶）
- ✅ 地图可视化链接

## 📖 完整文档

**GitHub**: https://github.com/${GITHUB_REPO}

## ⚙️ 配置

需要高德 API Key（标准版/进阶版）：
1. 获取：https://lbs.amap.com/
2. 配置：参考 GitHub 仓库

## 📞 支持

- GitHub Issues: https://github.com/${GITHUB_REPO}/issues

## 📄 许可证

MIT-0
EOF

echo -e "${GREEN}✅ SKILL.md 已生成${NC}"

# 打包
cd skills
tar -czf "${SKILL_NAME}-for-clawhub.tar.gz" "${SKILL_NAME}-clawhub-ready"
cd ..

echo -e "${GREEN}✅ ClawHub 包已创建：skills/${SKILL_NAME}-for-clawhub.tar.gz${NC}"

# 提交到 Git
echo ""
echo "📤 步骤 3: 提交到 Git..."
git add -A
git commit -m "chore: 更新 ClawHub 技能包 v${VERSION}" || echo "⚠️  没有需要提交的文件"

# 推送到 GitHub
echo ""
echo "📤 步骤 4: 推送到 GitHub..."
git push origin main || {
    echo -e "${RED}❌ 推送失败，请检查网络和凭证${NC}"
    exit 1
}

echo -e "${GREEN}✅ 已推送到 GitHub${NC}"

# 输出 ClawHub 上传指南
echo ""
echo "======================================"
echo "📋 ClawHub 上传指南"
echo "======================================"
echo ""
echo "1. 访问：https://clawhub.ai/upload"
echo "2. 登录 GitHub 账号"
echo "3. 上传文件：skills/${SKILL_NAME}-for-clawhub.tar.gz"
echo "4. 填写信息："
echo "   - Name: ${SKILL_NAME}"
echo "   - Version: ${VERSION}"
echo "   - Description: 酒店竞争分析 SKILL"
echo "5. 点击 Publish"
echo ""
echo "📦 包位置：$(pwd)/skills/${SKILL_NAME}-for-clawhub.tar.gz"
echo "📊 GitHub:  https://github.com/${GITHUB_REPO}"
echo ""
echo -e "${GREEN}✅ 发布准备完成！${NC}"
