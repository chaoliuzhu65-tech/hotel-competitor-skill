# 🔧 ClawHub 问题修复指南

## 遇到的问题

### 问题 1: `clawhub publish .` 报错 `--version must be valid semver`

**原因**: clawhub.json 中的 version 字段格式不正确或缺失

**解决方案**:

1. 检查 clawhub.json:
```bash
cat clawhub.json | grep version
```

2. 确保 version 是有效的语义化版本:
```json
{
  "version": "1.0.0"  // ✅ 正确
  "version": "1.0"    // ❌ 错误
  "version": "1"      // ❌ 错误
}
```

3. 如果缺失，添加 version 字段:
```bash
# 使用 jq 工具
jq '.version = "1.0.0"' clawhub.json > temp.json && mv temp.json clawhub.json

# 或手动编辑
vi clawhub.json
```

---

### 问题 2: `clawhub install https://github.com/...` 报错

**原因**: ClawHub 不支持直接从 git URL 安装

**正确的安装方式**:

#### 方式 1: 从 ClawHub 注册表安装（发布后）
```bash
clawhub install hotel-competitor-skill
```

#### 方式 2: 手动克隆（推荐用于测试）
```bash
git clone https://github.com/chaoliuzhu65-tech/hotel-competitor-skill.git
cd hotel-competitor-skill
pip install -r requirements.txt
python3 scripts/hotel_analysis.py --hotel "你的酒店名称"
```

#### 方式 3: 从本地安装（开发模式）
```bash
# 在 ClawHub 配置中添加本地路径
# 编辑 ~/.clawhub/config.json
{
  "localSkills": [
    "/path/to/hotel-competitor-skill"
  ]
}
```

---

### 问题 3: `clawhub install hotel-competitor-skill` 报错 `Skill not found`

**原因**: 技能尚未发布到 ClawHub 注册表

**解决方案**:

1. **先发布技能**:
```bash
# 确保已登录
clawhub login

# 验证登录
clawhub whoami

# 发布技能
clawhub publish .
```

2. **等待索引更新**（通常需要几分钟）

3. **验证发布**:
```bash
clawhub search hotel
clawhub list
```

---

## 📋 完整的发布流程

### 步骤 1: 准备发布

```bash
# 进入项目目录
cd /path/to/hotel-competitor-skill

# 检查必需文件
ls -la clawhub.json README.md LICENSE
```

### 步骤 2: 验证配置

```bash
# 检查 clawhub.json 格式
cat clawhub.json | python3 -m json.tool

# 检查 version 字段
cat clawhub.json | grep -A1 '"version"'

# 应该输出:
# "version": "1.0.0",
```

### 步骤 3: 登录 ClawHub

```bash
clawhub login
# 浏览器会自动打开，完成授权
```

### 步骤 4: 发布技能

```bash
clawhub publish .
```

### 步骤 5: 验证发布

```bash
# 搜索技能
clawhub search hotel competitor

# 查看已发布
clawhub list
```

---

## 🔍 常见错误排查

### 错误：`Error: --version must be valid semver`

**检查**:
```bash
cat clawhub.json | python3 -m json.tool | grep version
```

**修复**:
```json
{
  "name": "hotel-competitor-skill",
  "version": "1.0.0",  // 确保是这个格式
  ...
}
```

### 错误：`Error: Skill not found`

**原因**: 技能未发布或索引未更新

**解决**:
1. 确认已发布：`clawhub publish .`
2. 等待 5 分钟让索引更新
3. 尝试搜索：`clawhub search hotel`

### 错误：`Error: Missing required field: description`

**检查 clawhub.json 是否包含**:
```json
{
  "name": "...",
  "version": "...",
  "description": "...",  // 必需
  ...
}
```

### 错误：`Error: Not logged in`

**解决**:
```bash
clawhub login
clawhub whoami  # 验证登录状态
```

---

## ✅ 发布检查清单

发布前确认：

- [ ] clawhub.json 存在且格式正确
- [ ] version 字段是有效的 semver (如 1.0.0)
- [ ] description 字段存在
- [ ] README.md 存在
- [ ] LICENSE 文件存在
- [ ] 所有脚本可执行
- [ ] 已登录 ClawHub (`clawhub whoami`)

---

## 🚀 快速测试（不发布）

如果只是想测试功能，不需要发布：

```bash
# 1. 克隆仓库
git clone https://github.com/chaoliuzhu65-tech/hotel-competitor-skill.git
cd hotel-competitor-skill

# 2. 安装依赖
pip install -r requirements.txt

# 3. 运行测试
python3 scripts/env_check.py
python3 scripts/hotel_analysis.py --mode basic --hotel "测试酒店" --competitors "竞品 A，竞品 B"

# 4. 查看报告
cat reports/basic_analysis.md
```

---

## 📞 获取帮助

如果以上方法都不行：

1. **查看 ClawHub 日志**:
```bash
clawhub --verbose publish .
```

2. **检查 ClawHub 状态**:
```bash
clawhub status
```

3. **联系支持**:
- ClawHub 文档：https://clawhub.com/docs
- Discord: https://discord.gg/openclaw
- GitHub Issues: https://github.com/openclaw/hotel-competitor-skill/issues

---

**祝问题解决！** 🎉
