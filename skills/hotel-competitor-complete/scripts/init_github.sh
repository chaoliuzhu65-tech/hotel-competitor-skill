#!/bin/bash
# GitHub 仓库初始化脚本

set -e

echo "======================================"
echo "🚀 GitHub 仓库初始化"
echo "======================================"
echo ""

# 检查 git
if ! command -v git &> /dev/null; then
    echo "❌ 未检测到 git，请先安装"
    exit 1
fi

# 检查是否已有仓库
if [ -d ".git" ]; then
    echo "⚠️  检测到已有 git 仓库"
    read -p "是否重新初始化？(y/n): " REINIT
    if [ "$REINIT" = "y" ]; then
        rm -rf .git
        echo "✅ 已删除旧仓库"
    else
        echo "⏭️  跳过初始化"
        exit 0
    fi
fi

# 初始化 git 仓库
echo "📦 初始化 git 仓库..."
git init
echo "✅ Git 仓库初始化完成"

# 添加文件
echo ""
echo "📝 添加文件..."
git add .
echo "✅ 文件添加完成"

# 首次提交
echo ""
echo "💾 首次提交..."
git commit -m "Initial commit: Hotel Competitor Analysis SKILL v1.0.0

Features:
- Three-tier capability system (Basic/Standard/Advanced)
- Environment detection and guided configuration
- Miaoda/ArkClaw deployment support
- 6 real-world usage scenarios
- Complete documentation and examples

Tech Stack:
- Python 3.8+
- Amap API
- Scrapling (optional)
- Pandas, OpenPyXL

Documentation:
- README.md
- docs/overview.md
- docs/usage_examples.md
- docs/scenarios.md
- docs/video_script.md"

echo "✅ 首次提交完成"

# 显示下一步
echo ""
echo "======================================"
echo "🎉 仓库初始化完成！"
echo "======================================"
echo ""
echo "下一步:"
echo ""
echo "1. 创建 GitHub 仓库"
echo "   访问：https://github.com/new"
echo "   仓库名：hotel-competitor-skill"
echo "   可见性：Public（推荐）或 Private"
echo ""
echo "2. 关联远程仓库"
echo "   git remote add origin https://github.com/YOUR_USERNAME/hotel-competitor-skill.git"
echo ""
echo "3. 推送代码"
echo "   git branch -M main"
echo "   git push -u origin main"
echo ""
echo "4. 配置 ClawHub"
echo "   编辑 clawhub.json"
echo "   运行：clawhub publish"
echo ""
echo "5. 添加保护分支（推荐）"
echo "   GitHub Settings → Branches → Add branch protection rule"
echo "   Branch: main"
echo "   Require pull request reviews before merging"
echo ""

# 创建 GitHub 相关模板
echo "======================================"
echo "📋 创建 GitHub 模板..."
echo "======================================"
echo ""

# ISSUE_TEMPLATE
mkdir -p .github/ISSUE_TEMPLATE

cat > .github/ISSUE_TEMPLATE/bug_report.md << 'EOF'
---
name: 🐛 Bug 报告
about: 报告问题帮助我们改进
title: '[BUG] '
labels: bug
assignees: ''
---

**问题描述**
清晰简洁地描述问题。

**复现步骤**
```bash
# 执行的命令
python3 scripts/hotel_analysis.py --mode standard --hotel "xxx"
```

**预期行为**
原本应该发生什么。

**实际行为**
实际发生了什么。

**环境信息**
- Python 版本：
- 操作系统：
- 能力等级：兜底版/标准版/进阶版

**截图**
如有，添加截图帮助说明问题。

**其他信息**
添加任何其他相关信息。
EOF

cat > .github/ISSUE_TEMPLATE/feature_request.md << 'EOF'
---
name: ✨ 功能建议
about: 提出新功能建议
title: '[FEATURE] '
labels: enhancement
assignees: ''
---

**功能描述**
清晰简洁地描述建议的功能。

**使用场景**
这个功能会用在什么场景？

**实现建议**
如果有实现思路，请描述。

**替代方案**
是否考虑过其他替代方案？

**其他信息**
添加任何其他相关信息。
EOF

# PULL_REQUEST_TEMPLATE
cat > .github/PULL_REQUEST_TEMPLATE.md << 'EOF'
## 📝 变更说明

请简要描述此 PR 的变更内容。

## 🎯 相关 Issue

关联的 Issue 编号：#

## ✅ 检查清单

- [ ] 代码遵循项目规范
- [ ] 已添加必要的测试
- [ ] 文档已相应更新
- [ ] 无新的警告信息

## 🧪 测试

请描述如何测试这些变更：

```bash
# 测试命令
python3 scripts/hotel_analysis.py --mode xxx
```

## 📸 截图（如适用）

添加截图帮助理解变更。

## 📋 其他信息

任何其他相关信息。
EOF

echo "✅ GitHub 模板创建完成"

echo ""
echo "======================================"
echo "🎊 全部完成！"
echo "======================================"
echo ""
