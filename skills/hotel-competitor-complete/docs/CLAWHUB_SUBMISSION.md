# 📤 ClawHub 提交准备清单

本文档指导你完成 ClawHub 提交流程。

---

## ✅ 提交前检查

### 必需文件

- [x] `clawhub.json` - ClawHub 配置文件
- [x] `README.md` - 项目说明文档
- [x] `LICENSE` - 开源许可证
- [x] `.gitignore` - Git 忽略文件

### 推荐文件

- [x] `requirements.txt` - Python 依赖
- [x] `docs/` - 详细文档目录
- [x] `scripts/` - 可执行脚本
- [x] `config/` - 配置模板

### 文档检查

- [x] README.md 包含：
  - 项目简介
  - 快速开始
  - 功能说明
  - 使用示例
  - 安装方法
  - 贡献指南

- [x] docs/ 目录包含：
  - overview.md - 体系说明
  - usage_examples.md - 使用示例
  - scenarios.md - 实战场景
  - video_script.md - 视频脚本

---

## 🚀 提交流程

### 步骤 1: 本地测试

```bash
# 1. 环境检测
python3 scripts/env_check.py

# 2. 运行兜底版示例
python3 scripts/hotel_analysis.py \
  --mode basic \
  --hotel "测试酒店" \
  --competitors "竞品 A，竞品 B"

# 3. 检查报告生成
cat reports/basic_analysis.md

# 4. 运行安装脚本测试
./scripts/install.sh --dry-run
```

### 步骤 2: 更新版本号

编辑 `clawhub.json`:

```json
{
  "name": "hotel-competitor-skill",
  "version": "1.0.0",  // 确保版本号正确
  ...
}
```

### 步骤 3: 提交到 GitHub

```bash
# 初始化仓库（如未初始化）
./scripts/init_github.sh

# 关联远程仓库
git remote add origin https://github.com/YOUR_USERNAME/hotel-competitor-skill.git

# 推送代码
git branch -M main
git push -u origin main
```

### 步骤 4: 提交到 ClawHub

```bash
# 确保已安装 ClawHub CLI
npm install -g clawhub

# 登录 ClawHub
clawhub login

# 发布技能
clawhub publish

# 或指定目录
clawhub publish ./hotel-competitor-skill
```

### 步骤 5: 验证发布

访问 ClawHub 页面验证：
https://clawhub.com/skills/hotel-competitor-skill

---

## 📋 ClawHub 配置说明

### clawhub.json 关键字段

```json
{
  "name": "hotel-competitor-skill",        // 技能名称（唯一）
  "version": "1.0.0",                      // 语义化版本号
  "description": "简短描述（<200 字符）",   // 用于列表展示
  "author": "作者名",                       // 作者信息
  "license": "MIT",                        // 开源许可证
  
  "keywords": [                            // 搜索关键词
    "hotel",
    "competitor-analysis",
    "openclaw-skill"
  ],
  
  "categories": [                          // 分类
    "business",
    "analysis"
  ],
  
  "skills": [                              // 包含的子技能
    {
      "name": "amap-poi-search",
      "path": "skills/amap-poi-search"
    }
  ],
  
  "dependencies": {                        // 依赖
    "python": ">=3.8",
    "packages": ["requests", "pandas"]
  },
  
  "capabilities": {                        // 能力定义
    "basic": { ... },
    "standard": { ... },
    "advanced": { ... }
  },
  
  "deployment": {                          // 部署配置
    "miaoda": { ... },
    "arkclaw": { ... }
  }
}
```

---

## 🔍 质量检查

### 代码质量

```bash
# 代码格式化
black scripts/

# 代码检查
flake8 scripts/

# 类型检查
mypy scripts/
```

### 文档质量

- [ ] 无拼写错误
- [ ] 命令可执行
- [ ] 截图清晰
- [ ] 链接有效

### 功能测试

- [ ] 兜底版功能正常
- [ ] 标准版功能正常（有 API Key）
- [ ] 进阶版功能正常（有所有依赖）
- [ ] 环境检测准确
- [ ] 部署脚本可用

---

## 📢 发布后推广

### 社区宣传

1. **OpenClaw Discord**
   - 发布到 #skills-showcase 频道
   - 回复用户问题

2. **微信群**
   - 分享到 OpenClaw 用户群
   - 提供使用指导

3. **社交媒体**
   - Twitter/X
   - LinkedIn
   - 知乎

### 文档推广

- 撰写使用教程
- 录制演示视频
- 举办线上分享

---

## 🔄 版本更新

### 更新流程

1. 更新 `clawhub.json` 版本号
2. 更新 `CHANGELOG.md`
3. 提交代码到 GitHub
4. 运行 `clawhub publish`

### 版本规范

遵循语义化版本（Semantic Versioning）:

- **MAJOR.MINOR.PATCH** (1.0.0)
- MAJOR: 不兼容的变更
- MINOR: 向后兼容的功能
- PATCH: 向后兼容的问题修复

### 示例

```bash
# 修复 bug
1.0.0 → 1.0.1

# 新增功能
1.0.1 → 1.1.0

# 重大变更
1.1.0 → 2.0.0
```

---

## 📞 问题排查

### 常见问题

**Q: clawhub publish 失败？**

A: 检查网络连接，确认已登录 ClawHub

**Q: 技能审核不通过？**

A: 查看审核意见，通常是文档或配置问题

**Q: 用户安装失败？**

A: 检查依赖声明是否完整，测试安装流程

### 获取帮助

- ClawHub 文档：https://clawhub.com/docs
- Discord 支持：https://discord.gg/openclaw
- GitHub Issues: https://github.com/openclaw/hotel-competitor-skill/issues

---

## ✅ 提交完成检查

- [ ] GitHub 仓库创建成功
- [ ] ClawHub 发布成功
- [ ] 技能页面可访问
- [ ] 安装测试通过
- [ ] 文档链接有效
- [ ] 示例代码可运行

---

**版本**: 1.0.0  
**最后更新**: 2026-03-12

*祝提交顺利！*
