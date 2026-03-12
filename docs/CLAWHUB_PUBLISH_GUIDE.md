# ClawHub 发布完全指南

## 🎯 关键发现

经过实际研究 ClawHub 官方平台，发现：

### ClawHub 技能包结构

**已发布技能（如 Weather）的真实结构**：
```
weather-skill/
└── SKILL.md          ← 只有这个文件！(1.1KB)
```

**不包含**：
- ❌ README.md
- ❌ LICENSE
- ❌ requirements.txt
- ❌ scripts/
- ❌ docs/

### 为什么？

ClawHub 的工作原理：
1. **上传**：只接收 SKILL.md
2. **存储**：只存储 SKILL.md
3. **安装**：`npx clawhub install xxx` 下载 SKILL.md 到本地
4. **执行**：OpenClaw 读取 SKILL.md 执行技能

---

## 📦 正确的技能包格式

### SKILL.md 必需字段

```yaml
---
name: hotel-competitor        # 必需 - 技能名称（唯一）
description: 简短描述          # 必需 - <200 字符
version: 1.0.0                # 必需 - 语义化版本
author: OpenClaw Team         # 必需 - 作者
license: MIT-0                # 必需 - 推荐 MIT-0（不是 MIT）
---
```

### SKILL.md 内容结构

```markdown
# 技能名称

简短描述。

## 🚀 快速使用

```bash
# 使用方式
```

## 📊 功能特性

- ✅ 功能 1
- ✅ 功能 2

## 📖 完整文档

**GitHub**: https://github.com/xxx/skill-repo

## ⚙️ 配置

配置说明。

## 📞 支持

- GitHub Issues: https://github.com/xxx/skill-repo/issues

## 📄 许可证

MIT-0
```

---

## 🚀 发布步骤

### 步骤 1: 准备 SKILL.md

确保包含：
- ✅ YAML front matter（5 个必填字段）
- ✅ 简洁的内容（<2KB）
- ✅ MIT-0 许可证
- ✅ GitHub 链接（完整代码）

### 步骤 2: 打包

```bash
# 创建文件夹
mkdir hotel-competitor-clawhub

# 只复制 SKILL.md
cp SKILL.md hotel-competitor-clawhub/

# 打包
tar -czf hotel-competitor-for-clawhub.tar.gz hotel-competitor-clawhub/
```

### 步骤 3: 上传到 ClawHub

1. **访问**: https://clawhub.ai/upload
2. **登录**: GitHub 账号
3. **上传**: `hotel-competitor-for-clawhub.tar.gz`
4. **填写信息**:
   - Name: `hotel-competitor`
   - Version: `1.0.0`
   - Description: 酒店竞争分析 SKILL
5. **点击**: Publish

---

## ✅ 检查清单

上传前确认：

- [ ] SKILL.md 包含 5 个必填字段
- [ ] 许可证是 MIT-0（不是 MIT）
- [ ] 文件大小 <2KB
- [ ] 只有 SKILL.md 一个文件
- [ ] 文件夹名称与技能名一致
- [ ] 包含 GitHub 链接（完整代码）

---

## ❌ 常见错误

### 错误 1: 文件太多
```
❌ 包含 README.md, scripts/, docs/ 等
✅ 只包含 SKILL.md
```

### 错误 2: 许可证错误
```
❌ license: MIT
✅ license: MIT-0
```

### 错误 3: SKILL.md 太复杂
```
❌ 包含复杂元数据（tags, homepage 等）
✅ 只包含 5 个必填字段
```

### 错误 4: 版本号未递增
```
❌ 更新时使用相同版本号
✅ 每次更新递增版本号（1.0.0 → 1.1.0）
```

---

## 🔧 一键发布脚本

使用 `scripts/one-click-publish.sh`：

```bash
chmod +x scripts/one-click-publish.sh
./scripts/one-click-publish.sh
```

自动完成：
1. ✅ 生成 SKILL.md
2. ✅ 打包技能包
3. ✅ 提交到 Git
4. ✅ 推送到 GitHub
5. ✅ 输出 ClawHub 上传指南

---

## 📊 GitHub vs ClawHub

| 平台 | 用途 | 包含内容 |
|------|------|---------|
| **GitHub** | 完整代码仓库 | 所有文件（scripts, docs, README 等） |
| **ClawHub** | 技能索引/发现 | 只有 SKILL.md |

**用户流程**：
```
ClawHub 发现技能
    ↓
查看 SKILL.md
    ↓
点击 GitHub 链接
    ↓
下载完整代码
    ↓
使用完整功能
```

---

## 🎯 最佳实践

1. **SKILL.md 保持简洁**（<2KB）
2. **使用 MIT-0 许可证**
3. **包含 GitHub 链接**（引导用户获取完整代码）
4. **版本递增**（每次更新递增版本号）
5. **测试后再发布**（本地测试 SKILL.md 格式）

---

## 📞 支持

- GitHub: https://github.com/chaoliuzhu65-tech/hotel-competitor-skill
- Issues: https://github.com/chaoliuzhu65-tech/hotel-competitor-skill/issues
